/-
vir: content/lessons/MAT-OS-9/besedilne-naloge.md
sha256: af5175fc30b87a50998f0d7ebaea9785bc6d1f45ad91533105750c4da8b4ac82
Model: količine so realna števila brez enot (ml, h, km, km/h, kg, l so le v docstringih); decimalna števila so
točni ulomki v ℝ (0,7 = 7/10). Reševanje enačbe je veriga `calc` ekvivalenc (↔) z vmesnimi enačbami iz lekcije,
zato je dokazana celotna množica rešitev; preizkus je posebna veriga enakosti.
Zgodbe s stalno spremembo (infuzija, tablete, masa dojenčka) so zaporedje `po z k n`: začetna količina z, ki se vsako
uro/dan/mesec spremeni za k (pri porabi je k negativen); enačba iz lekcije je izpeljana iz tega zaporedja. Vozilo je
točka na premici z lego `lega x₀ v t` = x₀ + v·t (nasproti pelje z −v); srečanje in dohitevanje pomenita enaki legi,
opravljena pot je |sprememba lege|. Ura na uri so minute od polnoči (14.30 = 14·60 + 30).
Ni v Leanu: »kaj pomeni 40x« kot vprašanje (kviz 1), postopek v 7 korakih in vrstni red korakov (kviz 2); vrstica »je,
znaša, ostane: =« tabele prevajanja besed v znake (dogovor zapisa); simulacija »Gibanje: srečanje in dohitevanje« in graf;
»Pogoste napake« o opisu neznanke z enoto in preizkusu v besedilu (navodila; dokazano je, da napačni enačbi dasta drugo
rešitev); analogija z zdravnikom; »ali je rešitev smiselna« kot navodilo (dokazano je, da enačba z rešitvijo 4,5 nima
naravne rešitve); vprašanja in ponujeni odgovori v Preveri se.
Lean: x/0 = 0; formuli za čas srečanja in dohitevanja imata zato pogoj, da imenovalec ni 0.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.BesedilneNaloge

/-! ## Razlaga -/

/-- Količina po n korakih (urah, dneh, mesecih): začne se z z, v vsakem koraku se spremeni za k. -/
noncomputable def po (z k : ℝ) : ℕ → ℝ
  | 0 => z
  | n + 1 => po z k n + k

/-- Po n korakih je količina z + k·n.
pomozno – splošni obrazec, iz katerega sledijo enačbe za infuzijo, tablete in maso -/
theorem po_obrazec (z k : ℝ) (n : ℕ) : po z k n = z + k * n := by
  induction n with
  | zero => simp [po]
  | succ n ih => rw [po, ih]; push_cast; ring

/-- Lega vozila na cesti ob času t: začne v x₀ in vozi s stalno hitrostjo v (nasproti: −v). -/
noncomputable def lega (x₀ v t : ℝ) : ℝ := x₀ + v * t

/-- Razlaga (infuzija): v vrečki je na začetku 500 ml in vsako uro 40 ml manj. Po n urah ostane 180 ml natanko tedaj, ko
velja enačba 500 − 40n = 180, torej natanko pri n = 8.
trditev: MAT-OS-9/besedilne-naloge#infuzija-enacba
besedilo: »$$500 - 40x = 180$$« -/
theorem infuzija_enacba (n : ℕ) : (po 500 (-40) n = 180 ↔ (500:ℝ) - 40 * n = 180) ∧ (po 500 (-40) n = 180 ↔ n = 8) := by
  rw [po_obrazec]
  refine ⟨by constructor <;> intro h <;> linarith, fun h => ?_, fun h => by subst h; norm_num⟩
  have : (n:ℝ) = 8 := by linarith
  exact_mod_cast this

/-- Razlaga (infuzija): enačba 500 − 40x = 180 ima natanko rešitev x = 8, po korakih lekcije:
−40x = 180 − 500, −40x = −320, x = 8.
trditev: MAT-OS-9/besedilne-naloge#infuzija
besedilo: »Na obeh straneh odštejemo $500$: $-40x = 180 - 500$, torej $-40x = -320$ in $x = 8$.« -/
theorem infuzija (x : ℝ) : 500 - 40 * x = 180 ↔ x = 8 := by
  calc 500 - 40 * x = 180 ↔ -40 * x = 180 - 500 := by constructor <;> intro h <;> linarith
    _ ↔ -40 * x = -320 := by norm_num
    _ ↔ x = 8 := by constructor <;> intro h <;> linarith

/-- Razlaga (infuzija), preizkus: v 8 urah izteče 40 · 8 = 320 ml, ostane 500 − 320 = 180 ml.
trditev: MAT-OS-9/besedilne-naloge#infuzija-preizkus
besedilo: »v $8$ urah izteče $40 \cdot 8 = 320$ mililitrov, ostane $500 - 320 = 180$ mililitrov« -/
theorem infuzija_preizkus : (500 : ℝ) - 40 * 8 = 180 := by
  calc (500 : ℝ) - 40 * 8 = 500 - 320 := by norm_num
    _ = 180 := by norm_num

/-- Razlaga, Premisli 1 (babičine tablete): 20 − 2x = 6 ima natanko rešitev x = 7 (−2x = −14).
trditev: MAT-OS-9/besedilne-naloge#tablete
besedilo: »Rešitev: $-2x = -14$, $x = 7$.« -/
theorem tablete (x : ℝ) : 20 - 2 * x = 6 ↔ x = 7 := by
  calc 20 - 2 * x = 6 ↔ -2 * x = -14 := by constructor <;> intro h <;> linarith
    _ ↔ x = 7 := by constructor <;> intro h <;> linarith

/-- Razlaga, Premisli 1, preizkus: po 7 dneh ostane 20 − 14 = 6 tablet.
trditev: MAT-OS-9/besedilne-naloge#tablete-preizkus
besedilo: »Preizkus: po $7$ dneh ostane $20 - 14 = 6$ tablet.« -/
theorem tablete_preizkus : (20 : ℝ) - 2 * 7 = 20 - 14 ∧ (20 : ℝ) - 14 = 6 := by norm_num

/-- Gibanje s stalno hitrostjo v: če je hitrost poti s ves čas enaka v (odvod poti po času) in je s(0) = 0, je pot po
času t enaka s = v · t.
trditev: MAT-OS-9/besedilne-naloge#pot-hitrost-cas
besedilo: »Pri teh nalogah vedno velja: pot $=$ hitrost $\cdot$ čas, $s = v \cdot t$.« -/
theorem pot_hitrost_cas (s : ℝ → ℝ) (v : ℝ) (h0 : s 0 = 0) (h : ∀ t, HasDerivAt s v t) (t : ℝ) : s t = v * t := by
  have hd : ∀ x, HasDerivAt (fun u => s u - v * u) 0 x := fun x => by
    have h1 := (h x).sub ((hasDerivAt_id x).const_mul v)
    rw [mul_one, sub_self] at h1
    exact h1
  have := is_const_of_deriv_eq_zero (fun x => (hd x).differentiableAt) (fun x => (hd x).deriv) t 0
  simp only [h0, mul_zero, sub_zero] at this
  linarith

/-- Hitrost 60 km/h je odvod poti 60·t.
pomozno – predpostavka za zgled k `pot_hitrost_cas` -/
theorem hitrost_60 (t : ℝ) : HasDerivAt (fun u : ℝ => 60 * u) 60 t := by
  simpa using (hasDerivAt_id t).const_mul 60
/-- Predpostavke trditve `pot_hitrost_cas` se dajo izpolniti (60 km/h, pol ure). -/
example := pot_hitrost_cas (s := fun u : ℝ => 60 * u) 60 (by norm_num) hitrost_60 (1 / 2)

/-- Srečanje: prvo vozilo pelje iz kraja 0 s hitrostjo v₁, drugo iz kraja d nasproti s hitrostjo v₂. Ob času t sta na istem
mestu natanko tedaj, ko skupaj opravita vso razdaljo d, to je v₁t + v₂t = d.
trditev: MAT-OS-9/besedilne-naloge#srecanje
besedilo: »*Srečanje:* vozili peljeta drugo proti drugemu. Do srečanja skupaj prevozita vso razdaljo $d$ med krajema: $v_1 t + v_2 t = d$.« -/
theorem srecanje (v₁ v₂ d t : ℝ) (h1 : 0 < v₁) (h2 : 0 < v₂) (ht : 0 ≤ t) :
    |lega 0 v₁ t - 0| = v₁ * t ∧ |lega d (-v₂) t - d| = v₂ * t ∧
      (lega 0 v₁ t = lega d (-v₂) t ↔ |lega 0 v₁ t - 0| + |lega d (-v₂) t - d| = d) ∧
      (lega 0 v₁ t = lega d (-v₂) t ↔ v₁ * t + v₂ * t = d) := by
  have e1 : |lega 0 v₁ t - 0| = v₁ * t := by
    rw [lega, zero_add, sub_zero, abs_of_nonneg (by positivity)]
  have e2 : |lega d (-v₂) t - d| = v₂ * t := by
    rw [lega, show d + -v₂ * t - d = -(v₂ * t) by ring, abs_neg, abs_of_nonneg (by positivity)]
  have e : lega 0 v₁ t = lega d (-v₂) t ↔ v₁ * t + v₂ * t = d := by
    unfold lega; constructor <;> intro h <;> linarith
  exact ⟨e1, e2, by rw [e1, e2]; exact e, e⟩
/-- Predpostavke trditve `srecanje` se dajo izpolniti (60 in 90 km/h, 60 km, 0,4 h). -/
example := srecanje 60 90 60 (2 / 5) (by norm_num) (by norm_num) (by norm_num)

/-- Dohitevanje: hitrejši začne v 0, počasnejši v d (prednost d), oba peljeta v isto smer. Hitrejši ga ob času t dohiti
natanko tedaj, ko je opravil za d daljšo pot: v₁t = d + v₂t.
trditev: MAT-OS-9/besedilne-naloge#dohitevanje
besedilo: »*Dohitevanje:* hitrejši pelje za počasnejšim, ki ima prednost $d$. Ko ga dohiti, je prevozil za $d$ več kot počasnejši: $v_1 t = d + v_2 t$.« -/
theorem dohitevanje (v₁ v₂ d t : ℝ) (h1 : 0 < v₁) (h2 : 0 < v₂) (ht : 0 ≤ t) :
    (lega 0 v₁ t = lega d v₂ t ↔ |lega 0 v₁ t - 0| = d + |lega d v₂ t - d|) ∧
      (lega 0 v₁ t = lega d v₂ t ↔ v₁ * t = d + v₂ * t) := by
  have e1 : |lega 0 v₁ t - 0| = v₁ * t := by
    rw [lega, zero_add, sub_zero, abs_of_nonneg (by positivity)]
  have e2 : |lega d v₂ t - d| = v₂ * t := by
    rw [lega, show d + v₂ * t - d = v₂ * t by ring, abs_of_nonneg (by positivity)]
  have e : lega 0 v₁ t = lega d v₂ t ↔ v₁ * t = d + v₂ * t := by
    unfold lega; constructor <;> intro h <;> linarith
  exact ⟨by rw [e1, e2]; exact e, e⟩
/-- Predpostavke trditve `dohitevanje` se dajo izpolniti (60 in 40 km/h, prednost 20 km, 1 h). -/
example := dohitevanje 60 40 20 1 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga, Premisli 2 in Bolj natančno: pri dohitevanju z enakima hitrostma (d > 0) enačba v·t = d + v·t
nima rešitve (odštejemo v·t in ostane 0 = d).
trditev: MAT-OS-9/besedilne-naloge#dohitevanje-enaki-hitrosti
besedilo: »V enačbi odštejemo $v t$ na obeh straneh in ostane $0 = d$. To ne drži, ker je $d > 0$, zato enačba nima rešitve.« -/
theorem dohitevanje_enaki_hitrosti (v d : ℝ) (hd : 0 < d) : ¬ ∃ t : ℝ, v * t = d + v * t := by
  rintro ⟨t, ht⟩
  have h0 : (0 : ℝ) = d := by linarith
  linarith

/-- Predpostavka `dohitevanje_enaki_hitrosti` (d > 0) se da izpolniti. -/
example := dohitevanje_enaki_hitrosti 60 20 (by norm_num)

/-- Bolj natančno: pri srečanju iz v₁t + v₂t = d izpostavimo t in dobimo t = d/(v₁ + v₂) (pogoj v₁ + v₂ ≠ 0;
v lekciji sta hitrosti pozitivni). Enačba ima natanko to rešitev.
trditev: MAT-OS-9/besedilne-naloge#cas-srecanja
besedilo: »Pri srečanju iz $v_1 t + v_2 t = d$ izpostavimo $t$: $t = \dfrac{d}{v_1 + v_2}$.« -/
theorem cas_srecanja (v₁ v₂ d t : ℝ) (hv : v₁ + v₂ ≠ 0) : v₁ * t + v₂ * t = d ↔ t = d / (v₁ + v₂) := by
  rw [eq_div_iff hv]
  constructor <;> intro h <;> linarith

/-- Predpostavka `cas_srecanja` se da izpolniti (v₁ = 60, v₂ = 90). -/
example := cas_srecanja 60 90 60 (2 / 5) (by norm_num)

/-- Bolj natančno: pri dohitevanju iz v₁t = d + v₂t dobimo t = d/(v₁ − v₂) (pogoj v₁ ≠ v₂, sicer bi delili
z nič). Enačba ima natanko to rešitev.
trditev: MAT-OS-9/besedilne-naloge#cas-dohitevanja
besedilo: »Pri dohitevanju iz $v_1 t = d + v_2 t$ dobimo $t = \dfrac{d}{v_1 - v_2}$.« -/
theorem cas_dohitevanja (v₁ v₂ d t : ℝ) (hv : v₁ ≠ v₂) : v₁ * t = d + v₂ * t ↔ t = d / (v₁ - v₂) := by
  have h : v₁ - v₂ ≠ 0 := sub_ne_zero.mpr hv
  rw [eq_div_iff h]
  constructor <;> intro h <;> linarith

/-- Predpostavka `cas_dohitevanja` se da izpolniti (v₁ = 60, v₂ = 40). -/
example := cas_dohitevanja 60 40 20 1 (by norm_num)

/-- Bolj natančno: »za dohitevanje je potrebno v₁ > v₂«: če je prednost d > 0 in hitrejši dohiti počasnejšega
v času t > 0 (v₁t = d + v₂t), je v₁ > v₂.
trditev: MAT-OS-9/besedilne-naloge#dohitevanje-potrebno
besedilo: »Formula pokaže, da je za dohitevanje potrebno $v_1 > v_2$.« -/
theorem dohitevanje_potrebno (v₁ v₂ d t : ℝ) (hd : 0 < d) (ht : 0 < t) (h : v₁ * t = d + v₂ * t) :
    v₂ < v₁ := by
  by_contra hc
  rw [not_lt] at hc
  have : v₁ * t ≤ v₂ * t := mul_le_mul_of_nonneg_right hc ht.le
  linarith

/-- Predpostavke `dohitevanje_potrebno` se dajo izpolniti (kviz 5: v₁ = 60, v₂ = 40, d = 20, t = 1). -/
example := dohitevanje_potrebno 60 40 20 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1: masa po n mesecih je masa ob rojstvu 3,4 plus vsota n mesečnih prirastkov po 0,7; končna masa je 7,6
natanko, ko je ta vsota enaka 7,6.
trditev: MAT-OS-9/besedilne-naloge#primer1-besede
besedilo: »masa ob rojstvu $+$ prirastek v $x$ mesecih $=$ končna masa:« -/
theorem primer1_besede (n : ℕ) :
    po (34 / 10) (7 / 10) n = 34 / 10 + ∑ _i ∈ Finset.range n, (7 / 10 : ℝ) ∧
      (po (34 / 10) (7 / 10) n = 76 / 10 ↔ (34 / 10 : ℝ) + ∑ _i ∈ Finset.range n, (7 / 10 : ℝ) = 76 / 10) := by
  have h : po (34 / 10) (7 / 10) n = 34 / 10 + ∑ _i ∈ Finset.range n, (7 / 10 : ℝ) := by
    rw [po_obrazec, Finset.sum_const, Finset.card_range, nsmul_eq_mul]; ring
  exact ⟨h, by rw [h]⟩

/-- Primer 1: masa se začne s 3,4 kg in vsak mesec zraste za 0,7 kg. Po n mesecih je 7,6 kg natanko, ko velja
3,4 + 0,7n = 7,6, torej natanko pri n = 6.
trditev: MAT-OS-9/besedilne-naloge#primer1-enacba
besedilo: »$3{,}4 + 0{,}7x = 7{,}6$« -/
theorem primer1_enacba (n : ℕ) :
    (po (34 / 10) (7 / 10) n = 76 / 10 ↔ (34 / 10 : ℝ) + 7 / 10 * n = 76 / 10) ∧
      (po (34 / 10) (7 / 10) n = 76 / 10 ↔ n = 6) := by
  rw [po_obrazec]
  refine ⟨Iff.rfl, fun h => ?_, fun h => by subst h; norm_num⟩
  have : (n:ℝ) = 6 := by linarith
  exact_mod_cast this

/-- Primer 1, korak 4: odštejemo 3,4 (na obeh straneh): enačba je enakovredna 0,7x = 4,2, ker je 7,6 − 3,4 = 4,2.
trditev: MAT-OS-9/besedilne-naloge#primer1-korak4
besedilo: »Odštejemo $3{,}4$: $0{,}7x = 4{,}2$, ker $7{,}6 - 3{,}4 = 4{,}2$.« -/
theorem primer1_korak4 (x : ℝ) :
    (34 / 10 + 7 / 10 * x = 76 / 10 ↔ 7 / 10 * x = 42 / 10) ∧ (76 : ℝ) / 10 - 34 / 10 = 42 / 10 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 1 (dojenček): 3,4 + 0,7x = 7,6 ima natanko rešitev x = 6: 0,7x = 4,2 (7,6 − 3,4 = 4,2), x = 6
(4,2 : 0,7 = 6).
trditev: MAT-OS-9/besedilne-naloge#primer1
besedilo: »Odgovor: dojenček je tehtal $7{,}6\,\mathrm{kg}$ po $6$ mesecih.« -/
theorem primer1 (x : ℝ) : 34 / 10 + 7 / 10 * x = 76 / 10 ↔ x = 6 := by
  calc 34 / 10 + 7 / 10 * x = 76 / 10 ↔ 7 / 10 * x = 42 / 10 := by constructor <;> intro h <;> linarith
    _ ↔ x = 6 := by constructor <;> intro h <;> linarith

/-- Primer 1, korak 4 in 5: 7,6 − 3,4 = 4,2 in 4,2 : 0,7 = 6.
trditev: MAT-OS-9/besedilne-naloge#primer1-racuna
besedilo: »ker $4{,}2 : 0{,}7 = 6$« -/
theorem primer1_racuna : (76 : ℝ) / 10 - 34 / 10 = 42 / 10 ∧ (42 : ℝ) / 10 / (7 / 10) = 6 := by norm_num

/-- Primer 1, preizkus: 3,4 + 0,7 · 6 = 7,6.
trditev: MAT-OS-9/besedilne-naloge#primer1-preizkus
besedilo: »Preizkus v besedilu: $3{,}4 + 0{,}7 \cdot 6 = 7{,}6$.« -/
theorem primer1_preizkus : (34 : ℝ) / 10 + 7 / 10 * 6 = 76 / 10 := by norm_num

/-- Primer 2: jutranji del j je tretjina, popoldanski p četrtina vse tekočine x, večerni v je 1 liter; deli skupaj dajo
celoto natanko, ko velja x/3 + x/4 + 1 = x. Edina možnost je x = 2,4, j = 0,8, p = 0,6.
trditev: MAT-OS-9/besedilne-naloge#primer2-enacba
besedilo: »$\dfrac{x}{3} + \dfrac{x}{4} + 1 = x$« -/
theorem primer2_enacba (x : ℝ) :
    ((∃ j p v : ℝ, j = x / 3 ∧ p = x / 4 ∧ v = 1 ∧ j + p + v = x) ↔ x / 3 + x / 4 + 1 = x) ∧
      ∀ j p v : ℝ, (j = x / 3 ∧ p = x / 4 ∧ v = 1 ∧ j + p + v = x) ↔
        (x = 24 / 10 ∧ j = 8 / 10 ∧ p = 6 / 10 ∧ v = 1) := by
  refine ⟨⟨?_, fun h => ⟨_, _, _, rfl, rfl, rfl, h⟩⟩, fun j p v => ⟨?_, ?_⟩⟩
  · rintro ⟨j, p, v, rfl, rfl, rfl, h⟩; exact h
  · rintro ⟨h1, h2, h3, h4⟩
    refine ⟨?_, ?_, ?_, h3⟩ <;> linarith
  · rintro ⟨rfl, rfl, rfl, rfl⟩; norm_num

/-- Primer 2, korak 4: 4x + 3x = 7x; enačba 4x + 3x + 12 = 12x je enakovredna 7x + 12 = 12x in ta (odštejemo 7x)
enačbi 12 = 5x.
trditev: MAT-OS-9/besedilne-naloge#primer2-korak4
besedilo: »Seštejemo $4x + 3x = 7x$ in dobimo $7x + 12 = 12x$. Na obeh straneh odštejemo $7x$: $12 = 5x$.« -/
theorem primer2_korak4 (x : ℝ) : 4 * x + 3 * x = 7 * x ∧ (4 * x + 3 * x + 12 = 12 * x ↔ 7 * x + 12 = 12 * x) ∧
    (7 * x + 12 = 12 * x ↔ 12 = 5 * x) :=
  ⟨by ring, by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith⟩

/-- Primer 2, korak 5: 12 = 5x natanko pri x = 2,4, ker je 12 : 5 = 2,4.
trditev: MAT-OS-9/besedilne-naloge#primer2-korak5
besedilo: »Delimo s $5$: $x = 2{,}4$, ker $12 : 5 = 2{,}4$.« -/
theorem primer2_korak5 (x : ℝ) : (12 = 5 * x ↔ x = 24 / 10) ∧ (12 : ℝ) / 5 = 24 / 10 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 2 (tekočina): x/3 + x/4 + 1 = x ima natanko rešitev x = 2,4, po korakih: množenje z 12 da
4x + 3x + 12 = 12x, nato 7x + 12 = 12x, 12 = 5x in x = 2,4 (12 : 5 = 2,4).
trditev: MAT-OS-9/besedilne-naloge#primer2
besedilo: »Odgovor: bolnik je ta dan popil $2{,}4\,\mathrm{l}$ tekočine.« -/
theorem primer2 (x : ℝ) : x / 3 + x / 4 + 1 = x ↔ x = 24 / 10 := by
  calc x / 3 + x / 4 + 1 = x ↔ 4 * x + 3 * x + 12 = 12 * x := by constructor <;> intro h <;> linarith
    _ ↔ 7 * x + 12 = 12 * x := by constructor <;> intro h <;> linarith
    _ ↔ 12 = 5 * x := by constructor <;> intro h <;> linarith
    _ ↔ x = 24 / 10 := by constructor <;> intro h <;> linarith

/-- Primer 2, korak 3: najmanjši skupni večkratnik imenovalcev 3 in 4 je 12.
trditev: MAT-OS-9/besedilne-naloge#primer2-nsv
besedilo: »Najmanjši skupni večkratnik imenovalcev $3$ in $4$ je $12$.« -/
theorem primer2_nsv : Nat.lcm 3 4 = 12 := by decide

/-- Primer 2, preizkus: 2,4 : 3 = 0,8, 2,4 : 4 = 0,6 in 0,8 + 0,6 + 1 = 2,4.
trditev: MAT-OS-9/besedilne-naloge#primer2-preizkus
besedilo: »zjutraj $2{,}4 : 3 = 0{,}8$ litra, popoldne $2{,}4 : 4 = 0{,}6$ litra, zvečer $1$ liter. Skupaj $0{,}8 + 0{,}6 + 1 = 2{,}4$.« -/
theorem primer2_preizkus :
    (24 : ℝ) / 10 / 3 = 8 / 10 ∧ (24 : ℝ) / 10 / 4 = 6 / 10 ∧ (8 : ℝ) / 10 + 6 / 10 + 1 = 24 / 10 := by
  norm_num

/-- Primer 3 (obrazec), splošno z zamikom z: prvo vozilo odpelje iz kraja 0 ob času 0, drugo iz kraja d nasproti ob času z.
Ob času t (0 ≤ z ≤ t) sta na istem mestu natanko, ko je pot prvega + pot drugega = d; pot je hitrost · čas vožnje.
trditev: MAT-OS-9/besedilne-naloge#primer3-obrazec
besedilo: »$s = v \cdot t$; pri srečanju: pot avta $+$ pot reševalcev $= d$« -/
theorem primer3_obrazec (v₁ v₂ d z t : ℝ) (h1 : 0 < v₁) (h2 : 0 < v₂) (hz : 0 ≤ z) (ht : z ≤ t) :
    |lega 0 v₁ t - 0| = v₁ * t ∧ |lega d (-v₂) (t - z) - d| = v₂ * (t - z) ∧
      (lega 0 v₁ t = lega d (-v₂) (t - z) ↔ |lega 0 v₁ t - 0| + |lega d (-v₂) (t - z) - d| = d) := by
  have e1 := (srecanje v₁ v₂ d t h1 h2 (hz.trans ht)).1
  have e2 := (srecanje v₁ v₂ d (t - z) h1 h2 (sub_nonneg.mpr ht)).2.1
  refine ⟨e1, e2, ?_⟩
  rw [e1, e2]
  unfold lega
  constructor <;> intro h <;> linarith
/-- Predpostavke trditve `primer3_obrazec` se dajo izpolniti (podatki Primera 3: zamik 1/6 h, srečanje po 1/2 h). -/
example := primer3_obrazec 60 90 60 (1 / 6) (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 1: 10 min = 1/6 h (10/60 = 1/6).
trditev: MAT-OS-9/besedilne-naloge#primer3-zamik
besedilo: »$10\,\mathrm{min} = \dfrac{1}{6}\,\mathrm{h}$« -/
theorem primer3_zamik : (10 : ℝ) / 60 = 1 / 6 := by norm_num

/-- Primer 3, korak 3: avto (60 km/h od vasi) in reševalci (90 km/h iz 60 km oddaljene bolnišnice, 1/6 h pozneje) sta ob času
t na istem mestu natanko, ko velja 60t + 90(t − 1/6) = 60; to je natanko pri t = 1/2, 30 km od vasi.
trditev: MAT-OS-9/besedilne-naloge#primer3-enacba
besedilo: »Skupaj prevozita vso razdaljo: $60t + 90\left(t - \dfrac{1}{6}\right) = 60$.« -/
theorem primer3_enacba (t : ℝ) :
    (lega 0 60 t = lega 60 (-90) (t - 1 / 6) ↔ 60 * t + 90 * (t - 1 / 6) = 60) ∧
      (lega 0 60 t = lega 60 (-90) (t - 1 / 6) ↔ t = 1 / 2) ∧ lega 0 60 (1 / 2) = 30 := by
  unfold lega
  refine ⟨?_, ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3 (reševalci naproti): 60t + 90(t − 1/6) = 60 ima natanko rešitev t = 0,5, po korakih:
60t + 90t − 15 = 60 (90 · 1/6 = 15), 150t = 75, t = 0,5.
trditev: MAT-OS-9/besedilne-naloge#primer3
besedilo: »$60t + 90t - 15 = 60$, torej $150t = 75$ in $t = 0{,}5$.« -/
theorem primer3 (t : ℝ) : 60 * t + 90 * (t - 1 / 6) = 60 ↔ t = 1 / 2 := by
  calc 60 * t + 90 * (t - 1 / 6) = 60 ↔ 60 * t + 90 * t - 15 = 60 := by
        constructor <;> intro h <;> linarith
    _ ↔ 150 * t = 75 := by constructor <;> intro h <;> linarith
    _ ↔ t = 1 / 2 := by constructor <;> intro h <;> linarith

/-- Primer 3, korak 4 in 5: 90 · 1/6 = 15; avto vozi 0,5 h = 30 min in prevozi 60 · 0,5 = 30 km.
trditev: MAT-OS-9/besedilne-naloge#primer3-racuna
besedilo: »Do tam avto prevozi $60 \cdot 0{,}5 = 30$ kilometrov.« -/
theorem primer3_racuna : (90 : ℝ) * (1 / 6) = 15 ∧ (1 : ℝ) / 2 * 60 = 30 ∧ (60 : ℝ) * (1 / 2) = 30 := by
  norm_num

/-- Smiselnost rešitve t = 0,5: je vsaj 1/6, zato reševalci vozijo nenegativen čas t − 1/6 ≥ 0.
pomozno – lekcija pogoja t ≥ 1/6 ne zapiše (le splošno »čas in razdalja nenegativna«) -/
theorem primer3_smiselno : (1 : ℝ) / 6 ≤ 1 / 2 ∧ (0 : ℝ) ≤ 1 / 2 - 1 / 6 := by norm_num

/-- Primer 3, preizkus: reševalci vozijo 0,5 − 1/6 = 1/3 h (= 20 min), prevozijo 90 · 1/3 = 30 km,
skupaj 30 + 30 = 60.
trditev: MAT-OS-9/besedilne-naloge#primer3-preizkus
besedilo: »reševalci vozijo $20$ minut, to je $\dfrac{1}{3}$ ure, in prevozijo $90 \cdot \dfrac{1}{3} = 30$ kilometrov. Skupaj $30 + 30 = 60$.« -/
theorem primer3_preizkus :
    (1 : ℝ) / 2 - 1 / 6 = 1 / 3 ∧ (1 : ℝ) / 3 * 60 = 20 ∧ (90 : ℝ) * (1 / 3) = 30 ∧ (30 : ℝ) + 30 = 60 := by
  norm_num

/-- Primer 4: Ana začne z 38 tabletami in vzame 3 na dan, Bor s 24 in vzame 1 na dan. Po n dneh imata enako natanko, ko
velja 38 − 3n = 24 − n, torej natanko pri n = 7 (vsak ima 17).
trditev: MAT-OS-9/besedilne-naloge#primer4-enacba
besedilo: »$38 - 3x = 24 - x$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem primer4_enacba (n : ℕ) :
    (po 38 (-3) n = po 24 (-1) n ↔ (38:ℝ) - 3 * n = 24 - n) ∧ (po 38 (-3) n = po 24 (-1) n ↔ n = 7) ∧
      po 38 (-3) 7 = 17 ∧ po 24 (-1) 7 = 17 := by
  simp only [po_obrazec]
  refine ⟨by constructor <;> intro h <;> linarith, ⟨fun h => ?_, fun h => by subst h; norm_num⟩, by norm_num, by norm_num⟩
  have : (n:ℝ) = 7 := by linarith
  exact_mod_cast this

/-- Primer 4 (dve škatli tablet), Premisli: 38 − 3x = 24 − x ima natanko rešitev x = 7 (14 = 2x).
trditev: MAT-OS-9/besedilne-naloge#primer4
besedilo: »Prištejemo $3x$ in odštejemo $24$: $14 = 2x$, torej $x = 7$.« -/
theorem primer4 (x : ℝ) : 38 - 3 * x = 24 - x ↔ x = 7 := by
  calc 38 - 3 * x = 24 - x ↔ 14 = 2 * x := by constructor <;> intro h <;> linarith
    _ ↔ x = 7 := by constructor <;> intro h <;> linarith

/-- Primer 4, preizkus: Ana ima 38 − 21 = 17, Bor 24 − 7 = 17 tablet.
trditev: MAT-OS-9/besedilne-naloge#primer4-preizkus
besedilo: »Preizkus: Ana ima $38 - 21 = 17$ tablet, Bor $24 - 7 = 17$ tablet.« -/
theorem primer4_preizkus : (38 : ℝ) - 3 * 7 = 38 - 21 ∧ (38 : ℝ) - 21 = 17 ∧ (24 : ℝ) - 7 = 17 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (mešane enote): napačna enačba 60t + 90(t − 10) = 60 ima rešitev t = 6,4, ne 0,5.
pomozno – lekcija rešitve napačne enačbe (t = 6,4) ne navede, le »rezultat nima smisla« -/
theorem napaka_enote (t : ℝ) : 60 * t + 90 * (t - 10) = 60 ↔ t = 64 / 10 := by
  constructor <;> intro h <;> linarith

/-- Pogoste napake (besedo za besedo): odštevanje ni zamenljivo (a − b = b − a le pri a = b). Enačba 40n − 500 = 180 da
n = 17, v vrečki pa po n urah ostane 500 − 40n, kar je 180 pri n = 8 in ne pri n = 17.
trditev: MAT-OS-9/besedilne-naloge#napaka-besedo-za-besedo
besedilo: »»Vsako uro izteče $40\,\mathrm{ml}$, začetno je $500\,\mathrm{ml}$, ostane $180\,\mathrm{ml}$« učenec prepiše kot $40x - 500 = 180$, ker si sledijo v tem vrstnem redu. Odštevanje pa ni zamenljivo.« -/
theorem napaka_besedo_za_besedo :
    (∀ a b : ℝ, a - b = b - a ↔ a = b) ∧ (∀ n : ℕ, po 500 (-40) n = 500 - 40 * n) ∧
      (∀ n : ℕ, (40:ℝ) * n - 500 = 180 ↔ n = 17) ∧ po 500 (-40) 8 = 180 ∧ po 500 (-40) 17 ≠ 180 := by
  simp only [po_obrazec]
  refine ⟨fun a b => ⟨fun h => by linarith, fun h => by rw [h]⟩, fun n => by ring,
    fun n => ⟨fun h => ?_, fun h => by subst h; norm_num⟩, by norm_num, by norm_num⟩
  have : (n:ℝ) = 17 := by linarith
  exact_mod_cast this

/-- Pogoste napake (seštete hitrosti): pri dohitevanju je razdalja med voziloma ob času t enaka d − (v₁ − v₂)t, manjša se torej
za razliko hitrosti; d − (v₁ + v₂)t je napačno pri vsakem t > 0. Enačba v₁t = d + v₂t je enakovredna (v₁ − v₂)t = d.
trditev: MAT-OS-9/besedilne-naloge#napaka-razlika-hitrosti
besedilo: »Pri dohitevanju pa vozita v isto smer in se razdalja manjša le za razliko hitrosti. Popravek: nariši skico in zapiši pot vsakega posebej; enačba $v_1 t = d + v_2 t$ sama da razliko.« -/
theorem napaka_razlika_hitrosti (v₁ v₂ d t : ℝ) (h2 : 0 < v₂) (ht : 0 < t) :
    lega d v₂ t - lega 0 v₁ t = d - (v₁ - v₂) * t ∧ lega d v₂ t - lega 0 v₁ t ≠ d - (v₁ + v₂) * t ∧
      (v₁ * t = d + v₂ * t ↔ (v₁ - v₂) * t = d) := by
  unfold lega
  have := mul_pos h2 ht
  refine ⟨by ring, fun h => by linarith, ?_⟩
  constructor <;> intro h <;> linarith
/-- Predpostavke trditve `napaka_razlika_hitrosti` se dajo izpolniti (60 in 40 km/h, prednost 20 km, 1 h). -/
example := napaka_razlika_hitrosti 60 40 20 1 (by norm_num) (by norm_num)

/-- Pogoste napake (odgovor je samo število): rešitev enačbe je t = 0,5 ure; ura srečanja je 14.00 plus t, v minutah od polnoči
14·60 + 60t = 14·60 + 30, torej 14 ur in 30 minut (14.30).
trditev: MAT-OS-9/besedilne-naloge#napaka-samo-stevilo
besedilo: »V Primeru 3 je rešitev enačbe $t = 0{,}5$, vprašanje pa je »ob kateri uri«. Popravek: preberi vprašanje še enkrat in odgovori nanj, $14.30$.« -/
theorem napaka_samo_stevilo (t : ℝ) (m : ℕ) (h : 60 * t + 90 * (t - 1 / 6) = 60) (hm : (m:ℝ) = 14 * 60 + 60 * t) :
    t = 1 / 2 ∧ m / 60 = 14 ∧ m % 60 = 30 := by
  have ht : t = 1 / 2 := by linarith
  have : (m:ℝ) = 870 := by rw [hm, ht]; norm_num
  have : m = 870 := by exact_mod_cast this
  subst this
  exact ⟨ht, by norm_num, by norm_num⟩
/-- Predpostavke trditve `napaka_samo_stevilo` se dajo izpolniti (t = 1/2, 870 minut od polnoči). -/
example := napaka_samo_stevilo (1 / 2) 870 (by norm_num) (by norm_num)

/-- Pogoste napake (besedo za besedo): napačna enačba 40x − 500 = 180 ima rešitev x = 17, zato pravi odgovor
x = 8 te enačbe ne reši.
pomozno – lekcija rešitve napačne enačbe 40x − 500 = 180 (x = 17) ne navede -/
theorem napaka_vrstni_red (x : ℝ) : 40 * x - 500 = 180 ↔ x = 17 := by
  constructor <;> intro h <;> linarith

/-- Pogoste napake (besedo za besedo): x = 8 ne reši 40x − 500 = 180.
pomozno – lekcija ne zapiše, da x = 8 ne reši napačne enačbe -/
theorem napaka_vrstni_red_8 : (40 : ℝ) * 8 - 500 ≠ 180 := by norm_num

/-- Pogoste napake (seštete hitrosti pri dohitevanju, kviz 5): napačna enačba (60 + 40)t = 20 da t = 0,2,
pravilna 60t = 40(t + 0,5) pa t = 1 (`kviz5`).
pomozno – lekcija napačne enačbe (60 + 40)t = 20 in njene rešitve 0,2 ne zapiše (ne v napakah ne v razlagi kviza 5) -/
theorem napaka_sestete (t : ℝ) : (60 + 40) * t = 20 ↔ t = 2 / 10 := by
  constructor <;> intro h <;> linarith

/-! ## Povzetek -/

/-- Povzetek, trije vzorci: (1) če je vsak kos i s količino f i v natanko enem delu g i, je vsota delov enaka celoti;
(2) začetek − poraba = ostanek po n korakih; (3) nasproti vozeči vozili se srečata natanko, ko je pot + pot = razdalja.
trditev: MAT-OS-9/besedilne-naloge#povzetek-dva-nacina
besedilo: »Enačba nastane, ko isto količino zapišemo na dva načina: deli $=$ celota, začetek $-$ poraba $=$ ostanek, pot $+$ pot $=$ razdalja.« -/
theorem povzetek_dva_nacina :
    (∀ (n k : ℕ) (f : Fin n → ℝ) (g : Fin n → Fin k), ∑ j, ∑ i with g i = j, f i = ∑ i, f i) ∧
      (∀ (z k : ℝ) (n : ℕ), z - k * n = po z (-k) n) ∧
      (∀ v₁ v₂ d t : ℝ, lega 0 v₁ t = lega d (-v₂) t ↔ v₁ * t + v₂ * t = d) := by
  refine ⟨fun n k f g => Finset.sum_fiberwise _ g f, fun z k n => by rw [po_obrazec]; ring, fun v₁ v₂ d t => ?_⟩
  unfold lega
  constructor <;> intro h <;> linarith

/-- Povzetek (gibanje): opravljena pot je |sprememba lege| = v·t; srečanje: v₁t + v₂t = d; dohitevanje: v₁t = d + v₂t
(oboje iz enakosti leg ob času t).
trditev: MAT-OS-9/besedilne-naloge#povzetek-gibanje
besedilo: »Gibanje: $s = v \cdot t$. Srečanje: $v_1 t + v_2 t = d$. Dohitevanje: $v_1 t = d + v_2 t$« -/
theorem povzetek_gibanje (x₀ v v₁ v₂ d t : ℝ) (hv : 0 ≤ v) (ht : 0 ≤ t) :
    |lega x₀ v t - x₀| = v * t ∧ (lega 0 v₁ t = lega d (-v₂) t ↔ v₁ * t + v₂ * t = d) ∧
      (lega 0 v₁ t = lega d v₂ t ↔ v₁ * t = d + v₂ * t) := by
  unfold lega
  refine ⟨by rw [add_sub_cancel_left, abs_of_nonneg (by positivity)], ?_, ?_⟩ <;>
    constructor <;> intro h <;> linarith
/-- Predpostavke trditve `povzetek_gibanje` se dajo izpolniti (v = 60, t = 1/2). -/
example := povzetek_gibanje 0 60 60 90 60 (1 / 2) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Bolj natančno: premici y = −3x + 38 in y = −x + 24 (Primer 4) se sekata natanko v točki (7, 17).
trditev: MAT-OS-9/besedilne-naloge#presecisce
besedilo: »Rešitev enačbe $x = 7$ je abscisa presečišča premic $(7, 17)$.« -/
theorem presecisce (x y : ℝ) : (y = -3 * x + 38 ∧ y = -x + 24) ↔ (x = 7 ∧ y = 17) := by
  constructor
  · rintro ⟨h1, h2⟩
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- Bolj natančno: pri različnih smernih koeficientih (k₁ ≠ k₂) ima enačba k₁x + n₁ = k₂x + n₂ natanko eno
rešitev.
trditev: MAT-OS-9/besedilne-naloge#ena-resitev
besedilo: »**eno rešitev**, ko imata premici različna smerna koeficienta in se sekata« -/
theorem ena_resitev (k₁ n₁ k₂ n₂ : ℝ) (hk : k₁ ≠ k₂) : ∃! x : ℝ, k₁ * x + n₁ = k₂ * x + n₂ := by
  have h : k₁ - k₂ ≠ 0 := sub_ne_zero.mpr hk
  refine ⟨(n₂ - n₁) / (k₁ - k₂), ?_, ?_⟩
  · field_simp
    ring
  · intro y hy
    rw [eq_div_iff h]
    linarith

/-- Predpostavka `ena_resitev` se da izpolniti (k₁ = −3, k₂ = −1). -/
example := ena_resitev (-3) 38 (-1) 24 (by norm_num)

/-- Bolj natančno: vzporedni premici (k₁ = k₂, n₁ ≠ n₂): enačba k₁x + n₁ = k₂x + n₂ nima rešitve.
trditev: MAT-OS-9/besedilne-naloge#nobene-resitve
besedilo: »**nobene rešitve**, ko sta premici vzporedni ($k_1 = k_2$, $n_1 \ne n_2$)« -/
theorem nobene_resitve (k₁ n₁ k₂ n₂ : ℝ) (hk : k₁ = k₂) (hn : n₁ ≠ n₂) :
    ¬ ∃ x : ℝ, k₁ * x + n₁ = k₂ * x + n₂ := by
  rintro ⟨x, hx⟩
  subst hk
  exact hn (by linarith)

/-- Predpostavke `nobene_resitve` se dajo izpolniti (k₁ = k₂ = 2, n₁ = 0, n₂ = 1). -/
example := nobene_resitve 2 0 2 1 rfl (by norm_num)

/-- Bolj natančno: sovpadajoči premici (k₁ = k₂, n₁ = n₂): vsak x je rešitev.
trditev: MAT-OS-9/besedilne-naloge#neskoncno-resitev
besedilo: »**neskončno mnogo rešitev**, ko premici sovpadata« -/
theorem neskoncno_resitev (k₁ n₁ k₂ n₂ : ℝ) (hk : k₁ = k₂) (hn : n₁ = n₂) :
    ∀ x : ℝ, k₁ * x + n₁ = k₂ * x + n₂ := by
  intro x
  rw [hk, hn]

/-- Predpostavke `neskoncno_resitev` se dajo izpolniti. -/
example := neskoncno_resitev 2 5 2 5 rfl rfl

/-- Bolj natančno: rešitev enačbe še ni rešitev naloge. Zgled: 20 tablet, 2 na dan, kdaj jih ostane 11? Enačba 20 − 2x = 11 ima
rešitev x = 4,5, a 4,5 ni naravno število dni in po nobenem številu dni n ne ostane natanko 11 tablet.
trditev: MAT-OS-9/besedilne-naloge#resitev-naloge
besedilo: »Rešitev enačbe še ni nujno rešitev naloge.« -/
theorem resitev_naloge : (∀ x : ℝ, 20 - 2 * x = 11 ↔ x = 45 / 10) ∧ (∀ n : ℕ, (n:ℝ) ≠ 45 / 10) ∧
    ∀ n : ℕ, po 20 (-2) n ≠ 11 := by
  have h : ∀ n : ℕ, (n:ℝ) ≠ 45 / 10 := fun n hn => by
    have h2 : (2 * n : ℝ) = 9 := by linarith
    have : 2 * n = 9 := by exact_mod_cast h2
    omega
  refine ⟨fun x => by constructor <;> intro h <;> linarith, h, fun n hn => h n ?_⟩
  rw [po_obrazec] at hn
  linarith

/-! ## Preveri se -/

/-- Preveri se, vprašanje 3: brez zamika je 60t + 90t = 60 natanko pri t = 0,4 h (150t = 60); to je 24 min,
manj kot 30 min (prej kot v Primeru 3).
trditev: MAT-OS-9/besedilne-naloge#kviz3
besedilo: »Brez zamika je $150t = 60$, $t = 0{,}4\,\mathrm{h}« -/
theorem kviz3 (t : ℝ) : 60 * t + 90 * t = 60 ↔ t = 4 / 10 := by
  calc 60 * t + 90 * t = 60 ↔ 150 * t = 60 := by constructor <;> intro h <;> linarith
    _ ↔ t = 4 / 10 := by constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 3: 0,4 h = 24 min < 30 min.
trditev: MAT-OS-9/besedilne-naloge#kviz3-minute
besedilo: »$t = 0{,}4\,\mathrm{h} = 24\,\mathrm{min}$, kar je manj kot $30$ minut.« -/
theorem kviz3_minute : (4 : ℝ) / 10 * 60 = 24 ∧ (24 : ℝ) < 30 := by norm_num

/-- Preveri se, vprašanje 3, napačni odgovor »ob isti uri«: če bi se srečala pri t = 0,5 h, bi reševalci vozili
0,5 h namesto 1/3 h (10 min = 1/6 h dlje), prevozili 90 · 0,5 = 45 km, to je 15 km več kot 30 km, skupaj pa
30 + 45 = 75 km, več kot 60 km.
trditev: MAT-OS-9/besedilne-naloge#kviz3-napaka
besedilo: »če bi se srečala ob isti uri, bi reševalci vozili $10$ minut dlje, prevozili $15\,\mathrm{km}$ več in skupaj bi prevozila več kot $60\,\mathrm{km}$.« -/
theorem kviz3_napaka : (1 : ℝ) / 2 - 1 / 3 = 1 / 6 ∧ (90 : ℝ) * (1 / 2) = 45 ∧ (45 : ℝ) - 30 = 15 ∧
    (60 : ℝ) * (1 / 2) + 90 * (1 / 2) = 75 ∧ (60 : ℝ) < 75 := by norm_num

/-- Preveri se, vprašanje 4: 1000 − 125x = 250 ima natanko rešitev x = 6 (−125x = −750).
trditev: MAT-OS-9/besedilne-naloge#kviz4
besedilo: »$1000 - 125x = 250$, $-125x = -750$, $x = 6$.« -/
theorem kviz4 (x : ℝ) : 1000 - 125 * x = 250 ↔ x = 6 := by
  calc 1000 - 125 * x = 250 ↔ -125 * x = -750 := by constructor <;> intro h <;> linarith
    _ ↔ x = 6 := by constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 4: preizkus 1000 − 125 · 6 = 250; napačni odgovori 8, 2 in 10 so
1000 : 125, 250 : 125 in (1000 + 250) : 125.
trditev: MAT-OS-9/besedilne-naloge#kviz4-racuni
besedilo: »Preizkus: $1000 - 125 \cdot 6 = 250$.« -/
theorem kviz4_racuni : (1000 : ℝ) - 125 * 6 = 250 ∧ (1000 : ℝ) / 125 = 8 ∧ (250 : ℝ) / 125 = 2 ∧
    ((1000 : ℝ) + 250) / 125 = 10 := by norm_num

/-- Preveri se, vprašanje 5 (kurir): 60t = 40(t + 0,5) ima natanko rešitev t = 1 (20t = 20).
trditev: MAT-OS-9/besedilne-naloge#kviz5
besedilo: »$60t = 40(t + 0{,}5)$; $20t = 20$; $t = 1\,\mathrm{h}$.« -/
theorem kviz5 (t : ℝ) : 60 * t = 40 * (t + 1 / 2) ↔ t = 1 := by
  calc 60 * t = 40 * (t + 1 / 2) ↔ 20 * t = 20 := by constructor <;> intro h <;> linarith
    _ ↔ t = 1 := by constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 5: takrat sta oba 60 km od bolnišnice (60 · 1 = 40 · 1,5 = 60); kurir vozi 1,5 h.
trditev: MAT-OS-9/besedilne-naloge#kviz5-preizkus
besedilo: »Oba sta takrat $60\,\mathrm{km}$ od bolnišnice.« -/
theorem kviz5_preizkus : (60 : ℝ) * 1 = 60 ∧ (40 : ℝ) * (1 + 1 / 2) = 60 := by norm_num

/-- Preveri se, vprašanje 5, napačna odgovora: pri dohitevanju se razdalja manjša za 60 − 40 = 20 (km/h);
čas vožnje kurirja je t + 0,5 = 1 + 0,5 = 1,5 (h).
trditev: MAT-OS-9/besedilne-naloge#kviz5-napake
besedilo: »Pri dohitevanju se razdalja manjša le za razliko $60 - 40 = 20\,\mathrm{km/h}$.« -/
theorem kviz5_napake : (60 : ℝ) - 40 = 20 ∧ (1 : ℝ) + 1 / 2 = 3 / 2 := by norm_num

end Evklid.Lekcije.MAT_OS_9.BesedilneNaloge
