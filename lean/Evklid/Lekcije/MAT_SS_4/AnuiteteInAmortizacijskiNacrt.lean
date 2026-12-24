/-
vir: content/lessons/MAT-SS-4/anuitete-in-amortizacijski-nacrt.md
sha256: feaf0824ca8535fae75b2f65d3d91ab18aa27b1d7323ebb6292df47b9b00f611
Model: zneski so realna števila v evrih (enota je izpuščena), p je letna obrestna mera v odstotkih, `faktor p` = r = 1 + p/100.
`ostanek G₀ p a k` je dolg po k letih: na začetku G₀, vsako leto banka pripiše p % dolga, nato se odšteje obrok a. `obresti … k`
je znesek, ki ga banka pripiše v k-tem letu, `razdolznina … k` je zmanjšanje dolga v k-tem letu; obrazci o_k = D_{k−1}·p/100 in
R_k = a − o_k so zato dokazani, ne predpostavljeni. V izrekih o vrstici načrta leto k + 1 (k = 0, 1, …) ustreza letu k ≥ 1 v
lekciji. `leto a p D` je vrstica načrta, zaokroženega na cente (`cent` je zaokrožitev na dve decimalki). »≈« pomeni napako največ
pol enote zadnjega zapisanega mesta. Obrazci z r − 1 ali rⁿ − 1 v imenovalcu veljajo za p > 0 (r > 1) oziroma p ≠ 0 in n ≥ 1.
Ni v Leanu: besedne razlage in utemeljitve (premisli, »Kot zgodba« razen števil); vprašanji »Koliko je en obrok?« in »Zakaj
obresti niso …«; podatka »r = 1,05, n = 4« v receptu; uvodna stavka k tabelama načrtov; točkovanji; simulacija »Obrestno
obrestovanje skozi leta«; odčitavanje s stolpčnega prikaza (dokazane so le vrednosti stolpcev in obresti); pravilo »zadnjo
vrstico popravimo za cent ali dva« (navodilo za zaokroževanje, ne trditev); ponujeni odgovori v »Preveri se«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.AnuiteteInAmortizacijskiNacrt

open Finset

/-! ## Razlaga 1: poskus z ugibanjem (4000 €, 5 %, 4 leta) -/

/-- Obrestovalni faktor r = 1 + p/100 pri obrestni meri p %. -/
noncomputable def faktor (p : ℝ) : ℝ := 1 + p / 100

/-- Dolg po k letih: banka vsako leto pripiše p % dolga, nato se plača obrok a. -/
noncomputable def ostanek (G₀ p a : ℝ) : ℕ → ℝ
  | 0 => G₀
  | k + 1 => ostanek G₀ p a k + ostanek G₀ p a k * p / 100 - a

/-- Obresti v k-tem letu (k ≥ 1): kar banka pripiše, torej dolg pred plačilom obroka minus dolg na začetku leta. -/
noncomputable def obresti (G₀ p a : ℝ) (k : ℕ) : ℝ := (ostanek G₀ p a k + a) - ostanek G₀ p a (k - 1)

/-- Razdolžnina v k-tem letu (k ≥ 1): za koliko se dolg v tem letu zmanjša. -/
noncomputable def razdolznina (G₀ p a : ℝ) (k : ℕ) : ℝ := ostanek G₀ p a (k - 1) - ostanek G₀ p a k

/-- Zaokrožitev na cente. -/
def cent (x : ℚ) : ℚ := round (100 * x) / 100

/-- Vrstica načrta, zaokroženega na cente: iz dolga D na začetku leta dobimo (oₖ, Rₖ, Dₖ). -/
def leto (a p D : ℚ) : ℚ × ℚ × ℚ := (cent (D * p / 100), a - cent (D * p / 100), D - (a - cent (D * p / 100)))

/-- Korak: Dₖ₊₁ = Dₖ·r − a.
pomozno -/
theorem ostanek_korak (G₀ p a : ℝ) (k : ℕ) : ostanek G₀ p a (k + 1) = ostanek G₀ p a k * faktor p - a := by
  simp only [ostanek, faktor]; ring

/-- Dolg z vsoto: Dₖ = G₀rᵏ − Σ a·rⁱ.
pomozno -/
theorem ostanek_vsota (G₀ p a : ℝ) (k : ℕ) :
    ostanek G₀ p a k = G₀ * faktor p ^ k - ∑ i ∈ range k, a * faktor p ^ i := by
  rw [← mul_sum]
  induction k with
  | zero => simp [ostanek]
  | succ k ih => rw [ostanek_korak, ih, geom_sum_succ]; ring

/-- Zaprta oblika: Dₖ = G₀rᵏ − a(rᵏ − 1)/(r − 1) za p ≠ 0.
pomozno -/
theorem ostanek_zaprto (G₀ p a : ℝ) (hp : p ≠ 0) (k : ℕ) :
    ostanek G₀ p a k = G₀ * faktor p ^ k - a * ((faktor p ^ k - 1) / (faktor p - 1)) := by
  have hr : faktor p ≠ 1 := by unfold faktor; intro h; apply hp; linarith
  rw [ostanek_vsota, ← mul_sum, geom_sum_eq hr]

/-- Povzetek, pogoj ob formuli za anuiteto: pri p > 0 je r = 1 + p/100 > 1.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#faktor-vecji
besedilo: »(pri $p > 0$, torej $r > 1$)« -/
theorem faktor_vecji (p : ℝ) (hp : 0 < p) : 1 < faktor p := by unfold faktor; linarith [div_pos hp (by norm_num : (0:ℝ) < 100)]
example := faktor_vecji 5 (by norm_num)

/-- Posojilo je po n letih odplačano natanko pri a = G₀·rⁿ(r − 1)/(rⁿ − 1).
pomozno -/
theorem odplacano (G₀ p a : ℝ) (n : ℕ) (hp : 0 < p) (hn : n ≠ 0) :
    ostanek G₀ p a n = 0 ↔ a = G₀ * (faktor p ^ n * (faktor p - 1) / (faktor p ^ n - 1)) := by
  have hr := faktor_vecji p hp
  have h1 : faktor p - 1 ≠ 0 := by linarith
  have h2 : faktor p ^ n - 1 ≠ 0 := by have := one_lt_pow₀ hr hn; linarith
  rw [ostanek_zaprto G₀ p a hp.ne', sub_eq_zero]
  constructor
  · intro h; field_simp at h ⊢; linarith
  · intro h; rw [h]; field_simp

/-- Uvod: štiri leta, 4000 €, 5 %. Pri vsakem obroku a, razen pri enem samem, po štirih letih ostane dolg (a je premajhen) ali pa
preplačamo (a je prevelik); že a = 4000 : 4 = 1000 pusti dolg.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#uvod-ugibanje
besedilo: »Če obrok ugibamo, po štirih letih ostane dolg ali pa preplačamo.« -/
theorem uvod_ugibanje : ∃ a₀ : ℝ, 1128 < a₀ ∧ a₀ < 1129 ∧ (∀ a, 0 < ostanek 4000 5 a 4 ↔ a < a₀) ∧
    (∀ a, ostanek 4000 5 a 4 < 0 ↔ a₀ < a) ∧ 0 < ostanek 4000 5 (4000 / 4) 4 := by
  refine ⟨4862.025 / 4.310125, by norm_num, by norm_num, fun a => ?_, fun a => ?_, by norm_num [ostanek]⟩
  · rw [lt_div_iff₀ (by norm_num)]; simp only [ostanek]; constructor <;> intro h <;> linarith
  · rw [div_lt_iff₀ (by norm_num)]; simp only [ostanek]; constructor <;> intro h <;> linarith

/-- Razlaga 1: vsako leto se dolg D najprej spremeni v D + 5 % D = 1,05·D, nato se odšteje obrok a.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ugibanje-korak
besedilo: »Ob koncu vsakega leta banka dolgu najprej pripiše obresti (pomnoži ga z $r = 1{,}05$: ves dolg in še $5\,\%$ zraven), nato krožek plača obrok.« -/
theorem ugibanje_korak (a : ℝ) (k : ℕ) : (∀ D : ℝ, D + D * 5 / 100 = D * 1.05) ∧
    ostanek 4000 5 a (k + 1) = ostanek 4000 5 a k * 1.05 - a := by
  refine ⟨fun D => by ring, ?_⟩
  rw [ostanek_korak]; norm_num [faktor]

/-- Razlaga 1: dolg po prvem letu pri obroku 1100 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ugibanje-d1
besedilo: »$$D_1 = 4000 \cdot 1{,}05 - 1100 = 3100$$« -/
theorem ugibanje_D1 : ostanek 4000 5 1100 1 = 4000 * 1.05 - 1100 ∧ (4000 : ℝ) * 1.05 - 1100 = 3100 := by
  norm_num [ostanek]

/-- Razlaga 1: dolg po drugem letu pri obroku 1100 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ugibanje-d2
besedilo: »$$D_2 = 3100 \cdot 1{,}05 - 1100 = 2155$$« -/
theorem ugibanje_D2 : ostanek 4000 5 1100 1 = 3100 ∧ ostanek 4000 5 1100 2 = 3100 * 1.05 - 1100 ∧
    (3100 : ℝ) * 1.05 - 1100 = 2155 := by
  norm_num [ostanek]

/-- Razlaga 1: pri obroku 1100 € je D₁ = 4000·1,05 − 1100 = 3100 in D₂ = 3100·1,05 − 1100 = 2155.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ugibanje-d1-d2
besedilo: »$$D_1 = 4000 \cdot 1{,}05 - 1100 = 3100$$ in po drugem letu $$D_2 = 3100 \cdot 1{,}05 - 1100 = 2155$$« -/
theorem ugibanje_D1_D2 : (4000 : ℝ) * 1.05 - 1100 = 3100 ∧ (3100 : ℝ) * 1.05 - 1100 = 2155 := by
  norm_num

/-- Razlaga 1, tabela: dolg po 4 letih ((((4000·1,05 − a)·1,05 − a)·1,05 − a)·1,05 − a) je pri
a = 1000 natanko 551,90, pri a = 1100 ≈ 120,89, pri a = 1150 ≈ −94,62 (preplačilo).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ugibanje-tabela
besedilo: »| $1000$ | $551{,}90$ | | $1100$ | $120{,}89$ | | $1150$ | $-94{,}62$ (preplačilo) |« -/
theorem ugibanje_tabela :
    (((4000 * (1.05 : ℝ) - 1000) * 1.05 - 1000) * 1.05 - 1000) * 1.05 - 1000 = 551.90 ∧
    |(((4000 * (1.05 : ℝ) - 1100) * 1.05 - 1100) * 1.05 - 1100) * 1.05 - 1100 - 120.89| < 0.005 ∧
    |(((4000 * (1.05 : ℝ) - 1150) * 1.05 - 1150) * 1.05 - 1150) * 1.05 - 1150 - (-94.62)| < 0.005 := by
  norm_num [abs_lt]

/-- Razlaga 1, premisli: ostanek pade za 120,89 + 94,62 = 215,51; obrok ≈ 1100 + 50·120,89/215,51 ≈ 1100 + 28 = 1128.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ugibanje-ocena
besedilo: »Bližje $1100$ €. Ko obrok povečamo za $50$ €, ostanek pade za $120{,}89 + 94{,}62 = 215{,}51$ €. Do ničle manjka $120{,}89$ €, kar je dobra polovica od $215{,}51$, zato je obrok približno $1100 + 28 = 1128$ €.« -/
theorem ugibanje_ocena : (120.89 : ℝ) + 94.62 = 215.51 ∧ |50 * (120.89 : ℝ) / 215.51 - 28| < 0.1 ∧
    (120.89 : ℝ) / 215.51 > 1 / 2 ∧ (1100 : ℝ) + 28 = 1128 := by norm_num [abs_lt]

/-! ## Razlaga 2: vzorec -/

/-- Razlaga 2, Povzetek, Ponovitev: pripis p % je za vsak znesek isto kot množenje z r natanko tedaj, ko je r = 1 + p/100.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#faktor
besedilo: »$r = 1 + \frac{p}{100}$« -/
theorem faktor_mnozenje (p r : ℝ) : (∀ x : ℝ, x + x * p / 100 = x * r) ↔ r = 1 + p / 100 := by
  constructor
  · intro h; have := h 1; linarith
  · rintro rfl x; ring

/-- Razlaga 2: D₁ = G₀r − a.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vzorec-d1
besedilo: »$$D_1 = G_0 r - a$$« -/
theorem vzorec_D1 (G₀ p a : ℝ) : ostanek G₀ p a 1 = G₀ * faktor p - a := ostanek_korak G₀ p a 0

/-- Razlaga 2: D₂ = (G₀r − a)r − a = G₀r² − ar − a.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vzorec-d2
besedilo: »$$D_2 = (G_0 r - a)\,r - a = G_0 r^2 - a r - a$$« -/
theorem vzorec_D2 (G₀ p a : ℝ) : ostanek G₀ p a 2 = (G₀ * faktor p - a) * faktor p - a ∧
    (G₀ * faktor p - a) * faktor p - a = G₀ * faktor p ^ 2 - a * faktor p - a :=
  ⟨by rw [ostanek_korak, vzorec_D1], by ring⟩

/-- Razlaga 2: D₃ = (G₀r² − ar − a)r − a = G₀r³ − ar² − ar − a.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vzorec-d3
besedilo: »$$D_3 = (G_0 r^2 - a r - a)\,r - a = G_0 r^3 - a r^2 - a r - a$$« -/
theorem vzorec_D3 (G₀ p a : ℝ) :
    ostanek G₀ p a 3 = (G₀ * faktor p ^ 2 - a * faktor p - a) * faktor p - a ∧
    (G₀ * faktor p ^ 2 - a * faktor p - a) * faktor p - a
      = G₀ * faktor p ^ 3 - a * faktor p ^ 2 - a * faktor p - a :=
  ⟨by rw [ostanek_korak, (vzorec_D2 G₀ p a).1, (vzorec_D2 G₀ p a).2], by ring⟩

/-- Razlaga 2: D₂ = (G₀r − a)r − a = G₀r² − ar − a in D₃ = (G₀r² − ar − a)r − a = G₀r³ − ar² − ar − a.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vzorec-d2-d3
besedilo: »$$D_2 = (G_0 r - a)\,r - a = G_0 r^2 - a r - a$$ $$D_3 = (G_0 r^2 - a r - a)\,r - a = G_0 r^3 - a r^2 - a r - a$$« -/
theorem vzorec_D2_D3 (G₀ r a : ℝ) : (G₀ * r - a) * r - a = G₀ * r ^ 2 - a * r - a ∧
    (G₀ * r ^ 2 - a * r - a) * r - a = G₀ * r ^ 3 - a * r ^ 2 - a * r - a := by
  constructor <;> ring

/-- Razlaga 2: če je D₀ = G₀ in Dₖ₊₁ = Dₖ·r − a, je Dₙ = G₀rⁿ − a(rⁿ⁻¹ + … + r + 1).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#dolg-vsota
besedilo: »$D_n = G_0 r^n - a\,(r^{n-1} + \dots + r + 1)$« -/
theorem dolg_vsota (D : ℕ → ℝ) (G₀ r a : ℝ) (h0 : D 0 = G₀) (h : ∀ k, D (k + 1) = D k * r - a)
    (n : ℕ) : D n = G₀ * r ^ n - a * ∑ i ∈ range n, r ^ i := by
  induction n with
  | zero => simp [h0]
  | succ k ih => rw [h k, ih, geom_sum_succ]; ring

/-- Predpostavke trditev `dolg_vsota` in `dolg` se dajo izpolniti (Dₖ = G₀rᵏ − a·Σ, G₀ = 4000, r = 1,05). -/
example : ∃ D : ℕ → ℝ, D 0 = 4000 ∧ ∀ k, D (k + 1) = D k * 1.05 - 1128 :=
  ⟨fun k => 4000 * 1.05 ^ k - 1128 * ∑ i ∈ range k, (1.05 : ℝ) ^ i, by simp,
    fun k => by simp only [geom_sum_succ, pow_succ]; ring⟩

/-- Predpostavke trditve `dolg_vsota` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ D : ℕ → ℝ, D 0 = 4000 ∧ ∀ k, D (k + 1) = D k * 1.05 - 1128 :=
    ⟨fun k => 4000 * 1.05 ^ k - 1128 * ∑ i ∈ range k, (1.05 : ℝ) ^ i, by simp,
      fun k => by simp only [geom_sum_succ, pow_succ]; ring⟩
  (fun _ => trivial) (dolg_vsota (D := w.choose) (h0 := w.choose_spec.1) (h := w.choose_spec.2))

/-- Razlaga 2 (in Povzetek, Primer 4): Dₙ = G₀rⁿ − a(rⁿ − 1)/(r − 1) za r ≠ 1.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#dolg
besedilo: »$$D_n = G_0 r^n - a \cdot \frac{r^n - 1}{r - 1}$$« -/
theorem dolg (D : ℕ → ℝ) (G₀ r a : ℝ) (hr : r ≠ 1) (h0 : D 0 = G₀) (h : ∀ k, D (k + 1) = D k * r - a)
    (n : ℕ) : D n = G₀ * r ^ n - a * ((r ^ n - 1) / (r - 1)) := by
  rw [dolg_vsota D G₀ r a h0 h n, geom_sum_eq hr]

/-- Predpostavka r ≠ 1 v trditvi `dolg` se da izpolniti (r = 1,05). -/
example : (1.05 : ℝ) ≠ 1 := by norm_num

/-! ## Razlaga 3–4: načelo ekvivalence glavnic in anuiteta -/

/-- Razlaga 3: preračun naprej in nazaj sta si inverzna: (G·rᵏ)/rᵏ = G za r ≠ 0.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#naprej-nazaj
besedilo: »Za $k$ let naprej v času preračunamo z množenjem z $r^k$, za $k$ let nazaj z deljenjem z $r^k$.« -/
theorem naprej_nazaj (G r : ℝ) (k : ℕ) (hr : r ≠ 0) : G * r ^ k / r ^ k = G := by
  field_simp

/-- Predpostavka trditve `naprej_nazaj` se da izpolniti. -/
example : (1.05 : ℝ) ≠ 0 := by norm_num

/-- Predpostavke trditve `naprej_nazaj` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1.05 : ℝ) ≠ 0 := by norm_num
  naprej_nazaj (hr := w)

/-- Vrednosti obrokov, plačanih ob koncu j-tega leta (j = 1, …, n), ob koncu n-tega leta: Σ a·rⁿ⁻ʲ = Σ a·rⁱ (i = 0, …, n − 1).
pomozno -/
theorem vsota_vrednosti (a r : ℝ) (n : ℕ) : ∑ j ∈ Icc 1 n, a * r ^ (n - j) = ∑ i ∈ range n, a * r ^ i :=
  sum_bij' (fun j _ => n - j) (fun i _ => n - i) (by simp; omega) (by simp; omega) (by simp; omega) (by simp; omega) (by simp)

/-- Razlaga 3: Dₙ = 0 natanko tedaj, ko je vrednost posojila ob koncu n-tega leta (G₀·rⁿ) enaka vsoti vrednosti obrokov ob istem
trenutku; obrok, plačan ob koncu j-tega leta (j = 1, …, n), je takrat vreden a·rⁿ⁻ʲ.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#odplacano-vrednosti
besedilo: »Posojilo je odplačano, ko je $D_n = 0$. Takrat je vrednost posojila ob koncu $n$-tega leta enaka vrednosti vseh obrokov ob istem trenutku:« -/
theorem odplacano_vrednosti (G₀ p a : ℝ) (n : ℕ) :
    ostanek G₀ p a n = 0 ↔ G₀ * faktor p ^ n = ∑ j ∈ Icc 1 n, a * faktor p ^ (n - j) := by
  rw [ostanek_vsota, sub_eq_zero, vsota_vrednosti]

/-- Razlaga 3, enačba: posojilo je odplačano (Dₙ = 0) natanko tedaj, ko je G₀·rⁿ = a(rⁿ − 1)/(r − 1) (p ≠ 0).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#enacba
besedilo: »$$G_0 \cdot r^n = a \cdot \frac{r^n - 1}{r - 1} \qquad \text{(enačba)}$$« -/
theorem enacba (G₀ p a : ℝ) (hp : p ≠ 0) (n : ℕ) :
    ostanek G₀ p a n = 0 ↔ G₀ * faktor p ^ n = a * ((faktor p ^ n - 1) / (faktor p - 1)) := by
  rw [ostanek_zaprto G₀ p a hp, sub_eq_zero]

/-- Predpostavke trditve `enacba` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := enacba 4000 5 1128 (by norm_num) 4

/-- Povzetek: a je tisti enak obrok ob koncu n obdobij, katerega vrednosti ob koncu zadnjega obdobja skupaj dajo vrednost posojila;
vsota teh vrednosti je a(rⁿ − 1)/(r − 1), zato G₀rⁿ = a(rⁿ − 1)/(r − 1) (p ≠ 0).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#enacba-povzetek
besedilo: »$$G_0 r^n = a \cdot \frac{r^n - 1}{r - 1}$$« -/
theorem enacba_povzetek (G₀ p a : ℝ) (hp : p ≠ 0) (n : ℕ) :
    ∑ j ∈ Icc 1 n, a * faktor p ^ (n - j) = a * ((faktor p ^ n - 1) / (faktor p - 1)) ∧
    (G₀ * faktor p ^ n = ∑ j ∈ Icc 1 n, a * faktor p ^ (n - j) ↔
      G₀ * faktor p ^ n = a * ((faktor p ^ n - 1) / (faktor p - 1))) := by
  have hr : faktor p ≠ 1 := by unfold faktor; intro h; apply hp; linarith
  have h : ∑ j ∈ Icc 1 n, a * faktor p ^ (n - j) = a * ((faktor p ^ n - 1) / (faktor p - 1)) := by
    rw [vsota_vrednosti, ← mul_sum, geom_sum_eq hr]
  exact ⟨h, by rw [h]⟩

/-- Predpostavke trditve `enacba_povzetek` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := enacba_povzetek 4000 5 1128 (by norm_num) 4

/-- Razlaga 4, Povzetek, Ponovitev: posojilo se z n obroki a natanko odplača (Dₙ = 0) ⟺ a = G₀·rⁿ(r − 1)/(rⁿ − 1) (p > 0, n ≥ 1).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#anuiteta-dolg
besedilo: »$a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$« -/
theorem anuiteta_dolg (G₀ p a : ℝ) (n : ℕ) (hp : 0 < p) (hn : n ≠ 0) :
    ostanek G₀ p a n = 0 ↔ a = G₀ * (faktor p ^ n * (faktor p - 1) / (faktor p ^ n - 1)) := odplacano G₀ p a n hp hn

/-- Predpostavke trditve `anuiteta_dolg` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := anuiteta_dolg 4000 5 1128 4 (by norm_num) (by norm_num)

/-- Formula primera 1: za vsako posojilo, p > 0 in n ≥ 1 obstaja natanko ena anuiteta (obrok, pri katerem je Dₙ = 0) in dana je z
obrazcem, v katerem je r = 1 + p/100.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#anuiteta-enolicna
besedilo: »$a = G_0 \cdot \dfrac{r^n (r - 1)}{r^n - 1}$, kjer je $r = 1 + \dfrac{p}{100}$« -/
theorem anuiteta_enolicna (G₀ p r : ℝ) (n : ℕ) (hp : 0 < p) (hn : n ≠ 0) (hr : r = 1 + p / 100) :
    (∃! a, ostanek G₀ p a n = 0) ∧ ostanek G₀ p (G₀ * (r ^ n * (r - 1) / (r ^ n - 1))) n = 0 := by
  subst hr
  exact ⟨⟨_, (odplacano G₀ p _ n hp hn).mpr rfl, fun y hy => (odplacano G₀ p y n hp hn).mp hy⟩,
    (odplacano G₀ p _ n hp hn).mpr rfl⟩

/-- Predpostavke trditve `anuiteta_enolicna` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := anuiteta_enolicna 2700 4 1.04 3 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 3–4: pri r > 1 in n ≥ 1 je posojilo odplačano (G₀rⁿ − a(rⁿ − 1)/(r − 1) = 0) natanko tedaj,
ko je G₀rⁿ = a(rⁿ − 1)/(r − 1) (enačba), in natanko tedaj, ko je a = G₀·rⁿ(r − 1)/(rⁿ − 1).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#anuiteta
besedilo: »Po načelu ekvivalence glavnic velja $G_0 r^n = a \cdot \frac{r^n - 1}{r - 1}$, od koder je $a = G_0 \cdot \frac{r^n (r - 1)}{r^n - 1}$.« -/
theorem anuiteta (G₀ r a : ℝ) (n : ℕ) (hr : 1 < r) (hn : n ≠ 0) :
    (G₀ * r ^ n - a * ((r ^ n - 1) / (r - 1)) = 0 ↔ G₀ * r ^ n = a * ((r ^ n - 1) / (r - 1))) ∧
    (G₀ * r ^ n = a * ((r ^ n - 1) / (r - 1)) ↔ a = G₀ * (r ^ n * (r - 1) / (r ^ n - 1))) := by
  have h1 : r - 1 ≠ 0 := by linarith
  have h2 : r ^ n - 1 ≠ 0 := by have := one_lt_pow₀ hr hn; linarith
  refine ⟨sub_eq_zero, ?_⟩
  constructor
  · intro h; field_simp at h ⊢; linarith
  · intro h; rw [h]; field_simp

/-- Predpostavke trditve `anuiteta` se dajo izpolniti (r = 1,05, n = 4). -/
example : (1 : ℝ) < 1.05 ∧ (4 : ℕ) ≠ 0 := by norm_num

/-- Predpostavke trditve `anuiteta` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) < 1.05 ∧ (4 : ℕ) ≠ 0 := by norm_num
  anuiteta (hr := w.1) (hn := w.2)

/-- Razlaga 3 in Primer 3: enačba na dan najema: G₀rⁿ = a(rⁿ − 1)/(r − 1) ⟺ G₀ = a(rⁿ − 1)/(rⁿ(r − 1)).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#dan-najema
besedilo: »Ekvivalenca glavnic na dan najema: $G_0 = a \cdot \dfrac{r^n - 1}{r^n (r - 1)}$« -/
theorem dan_najema (G₀ r a : ℝ) (n : ℕ) (hr : 1 < r) :
    G₀ * r ^ n = a * ((r ^ n - 1) / (r - 1)) ↔ G₀ = a * ((r ^ n - 1) / (r ^ n * (r - 1))) := by
  have h1 : r - 1 ≠ 0 := by linarith
  have h3 : r ^ n ≠ 0 := pow_ne_zero n (by linarith)
  constructor
  · intro h; field_simp at h ⊢; linarith
  · intro h; rw [h]; field_simp

/-- Predpostavka trditve `dan_najema` se da izpolniti (r = 1,06). -/
example : (1 : ℝ) < 1.06 := by norm_num

/-- Predpostavke trditve `dan_najema` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) < 1.06 := by norm_num
  dan_najema (hr := w)

/-- Razlaga 3: vsak obrok delimo z r tolikokrat, kolikor let je oddaljen od najema:
a/r + a/r² + … + a/rⁿ = a(rⁿ − 1)/(rⁿ(r − 1)), kar je G₀ iz trditve `dan_najema`.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vsota-nazaj
besedilo: »Isto enačbo lahko preračunamo na dan najema: vsak obrok delimo z $r$ tolikokrat, kolikor let je oddaljen od najema, in vsota je $G_0$.« -/
theorem vsota_nazaj (r a : ℝ) (hr : 1 < r) (n : ℕ) :
    ∑ i ∈ range n, a / r ^ (i + 1) = a * ((r ^ n - 1) / (r ^ n * (r - 1))) := by
  have h1 : r - 1 ≠ 0 := by linarith
  have h0 : r ≠ 0 := by linarith
  induction n with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ, ih]
    field_simp
    ring

/-- Predpostavka trditve `vsota_nazaj` se da izpolniti. -/
example : (1 : ℝ) < 1.1 := by norm_num

/-- Predpostavke trditve `vsota_nazaj` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) < 1.1 := by norm_num
  vsota_nazaj (hr := w)

/-- Razlaga 3: brez obrokov bi dolg narasel na 4000·1,05⁴ = 4862,025 ≈ 4862,03 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#brez-obrokov
besedilo: »Brez obrokov bi dolg narasel na $4000 \cdot 1{,}05^4 \approx 4862{,}03$ €: to je vrednost posojila ob koncu četrtega leta, s katero primerjamo vrednost vseh štirih obrokov ob koncu četrtega leta.« -/
theorem brez_obrokov : (4000 : ℝ) * 1.05 ^ 4 = 4862.025 ∧ |(4862.025 : ℝ) - 4862.03| ≤ 0.005 := by
  norm_num [abs_le]

/-- Razlaga 4: četrta potenca obrestovalnega faktorja pri 5 %.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#teleskop-potenca
besedilo: »Za teleskop je $r^4 = 1{,}05^4 = 1{,}21550625$« -/
theorem teleskop_potenca : faktor 5 = 1.05 ∧ (1.05 : ℝ) ^ 4 = 1.21550625 := by norm_num [faktor]

/-- Razlaga 4: 4000 € se pri 5 % v štirih letih natanko odplača ⟺ a = 4000·1,21550625·0,05/0,21550625, kar je ≈ 1128,05 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#teleskop-obrok
besedilo: »$$a = 4000 \cdot \frac{1{,}21550625 \cdot 0{,}05}{0{,}21550625} \approx 1128{,}05$$« -/
theorem teleskop_obrok (a : ℝ) :
    (ostanek 4000 5 a 4 = 0 ↔ a = 4000 * (1.21550625 * 0.05 / 0.21550625)) ∧
    |(4000 : ℝ) * (1.21550625 * 0.05 / 0.21550625) - 1128.05| < 0.005 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [odplacano 4000 5 a 4 (by norm_num) (by norm_num), show faktor 5 = 1.05 from teleskop_potenca.1]
  norm_num

/-- Razlaga 4: r⁴ = 1,05⁴ = 1,21550625 in a = 4000·1,21550625·0,05/0,21550625 ≈ 1128,05.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#teleskop-anuiteta
besedilo: »Za teleskop je $r^4 = 1{,}05^4 = 1{,}21550625$ in $$a = 4000 \cdot \frac{1{,}21550625 \cdot 0{,}05}{0{,}21550625} \approx 1128{,}05$$« -/
theorem teleskop_anuiteta : (1.05 : ℝ) ^ 4 = 1.21550625 ∧
    |(4000 : ℝ) * (1.21550625 * 0.05 / 0.21550625) - 1128.05| < 0.005 := by
  norm_num [abs_lt]

/-- Razlaga 4: 4·1128,05 = 4512,20 €, od tega 4512,20 − 4000 = 512,20 € obresti; premisli: ne 4000·0,05·4 = 800.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#teleskop-skupaj
besedilo: »Krožek plača $4 \cdot 1128{,}05 = 4512{,}20$ €, od tega $512{,}20$ € obresti.« -/
theorem teleskop_skupaj : 4 * (1128.05 : ℝ) = 4512.20 ∧ (4512.20 : ℝ) - 4000 = 512.20 ∧
    (4000 : ℝ) * 0.05 * 4 = 800 := by norm_num

/-! ## Razlaga 5: amortizacijski načrt -/

/-- Razlaga 5, Povzetek, Ponovitev: znesek, ki ga banka v letu pripiše, je oₖ = Dₖ₋₁·p/100.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#obresti-leta
besedilo: »$o_k = D_{k-1} \cdot \frac{p}{100}$,« -/
theorem obresti_leta (G₀ p a : ℝ) (k : ℕ) : obresti G₀ p a (k + 1) = ostanek G₀ p a k * (p / 100) := by
  simp only [obresti, ostanek, Nat.add_sub_cancel]; ring

/-- Razlaga 5: del anuitete, ki zmanjša dolg (zmanjšanje dolga v letu), je Rₖ = a − oₖ.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#razdolznina-leta
besedilo: »**razdolžnina** (del anuitete, ki zmanjša dolg): $R_k = a - o_k$« -/
theorem razdolznina_leta (G₀ p a : ℝ) (k : ℕ) :
    ostanek G₀ p a k - ostanek G₀ p a (k + 1) = a - obresti G₀ p a (k + 1) := by
  simp only [obresti, Nat.add_sub_cancel]; ring

/-- Povzetek, vrstica k: razdolžnina Rₖ = a − oₖ, anuiteta se torej razdeli na obresti in razdolžnino.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#razdolznina-povzetek
besedilo: »razdolžnina $R_k = a - o_k$« -/
theorem razdolznina_povzetek (G₀ p a : ℝ) (k : ℕ) : razdolznina G₀ p a (k + 1) = a - obresti G₀ p a (k + 1) ∧
    obresti G₀ p a (k + 1) + razdolznina G₀ p a (k + 1) = a := by
  simp only [razdolznina, obresti, Nat.add_sub_cancel]; constructor <;> ring

/-- Razlaga 5, Povzetek, Ponovitev: nov ostanek Dₖ = Dₖ₋₁ − Rₖ, kjer je Rₖ = a − Dₖ₋₁·p/100.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#nov-ostanek
besedilo: »$D_k = D_{k-1} - R_k$« -/
theorem nov_ostanek (G₀ p a : ℝ) (k : ℕ) :
    ostanek G₀ p a (k + 1) = ostanek G₀ p a k - razdolznina G₀ p a (k + 1) ∧
    razdolznina G₀ p a (k + 1) = a - ostanek G₀ p a k * (p / 100) := by
  simp only [razdolznina, ostanek, Nat.add_sub_cancel]; constructor <;> ring

/-- Razlaga 5: vrstica načrta z oₖ = Dₖ₋₁·p/100, Rₖ = a − oₖ da Dₖ = Dₖ₋₁ − Rₖ = Dₖ₋₁·r − a, r = 1 + p/100.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vrstica
besedilo: »$o_k = D_{k-1} \cdot \dfrac{p}{100}$, $R_k = a - o_k$, $D_k = D_{k-1} - R_k$« -/
theorem vrstica (Dp a p : ℝ) : Dp - (a - Dp * (p / 100)) = Dp * (1 + p / 100) - a := by ring

/-- Ustno vprašanje 3 (in Razlaga 5): pri Dₖ₊₁ = Dₖ·r − a je vsaka razdolžnina r-krat večja od prejšnje:
Rₖ₊₂ = Rₖ₊₁·r, kjer je Rₖ₊₁ = a − Dₖ(r − 1).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#razdolznina-geometrijska
besedilo: »Vsaka razdolžnina je za faktor $r$ večja od prejšnje« -/
theorem razdolznina_geometrijska (D : ℕ → ℝ) (r a : ℝ) (h : ∀ k, D (k + 1) = D k * r - a) (k : ℕ) :
    a - D (k + 1) * (r - 1) = (a - D k * (r - 1)) * r := by
  rw [h k]; ring

/-- Predpostavke trditve `razdolznina_geometrijska` se dajo izpolniti. -/
example : ∃ D : ℕ → ℝ, ∀ k, D (k + 1) = D k * 1.05 - 1128 :=
  ⟨fun k => 4000 * 1.05 ^ k - 1128 * ∑ i ∈ range k, (1.05 : ℝ) ^ i,
    fun k => by simp only [geom_sum_succ, pow_succ]; ring⟩

/-- Predpostavke trditve `razdolznina_geometrijska` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ D : ℕ → ℝ, ∀ k, D (k + 1) = D k * 1.05 - 1128 :=
    ⟨fun k => 4000 * 1.05 ^ k - 1128 * ∑ i ∈ range k, (1.05 : ℝ) ^ i,
      fun k => by simp only [geom_sum_succ, pow_succ]; ring⟩
  (fun _ => trivial) (razdolznina_geometrijska (D := w.choose) (h := w.choose_spec))

/-- Razlaga 5: vsota razdolžnin (Dₖ − Dₖ₊₁) v n letih je D₀ − Dₙ; ko je Dₙ = 0, je to ravno posojilo.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#vsota-razdolznin
besedilo: »Vsota razdolžnin je posojilo.« -/
theorem vsota_razdolznin (D : ℕ → ℝ) (n : ℕ) (hn : D n = 0) :
    ∑ k ∈ range n, (D k - D (k + 1)) = D 0 := by
  have : ∀ m, ∑ k ∈ range m, (D k - D (k + 1)) = D 0 - D m := by
    intro m
    induction m with
    | zero => simp
    | succ j ih => rw [sum_range_succ, ih]; ring
  rw [this, hn, sub_zero]

/-- Predpostavke trditve `vsota_razdolznin` se dajo izpolniti (D₀ = 1, D₁ = 0, n = 1). -/
example : ∃ D : ℕ → ℝ, D 1 = 0 := ⟨fun k => 1 - k, by norm_num⟩

/-- Predpostavke trditve `vsota_razdolznin` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ D : ℕ → ℝ, D 1 = 0 := ⟨fun k => 1 - k, by norm_num⟩
  (fun _ => trivial) (vsota_razdolznin (D := w.choose) (hn := w.choose_spec))

/-- Povzetek: pri anuiteti a = G₀·rⁿ(r − 1)/(rⁿ − 1) se zadnja vrstica načrta zapre z Dₙ = 0 (p > 0, n ≥ 1).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#zadnja-vrstica
besedilo: »Zadnja vrstica se zapre z $D_n = 0$.« -/
theorem zadnja_vrstica (G₀ p : ℝ) (n : ℕ) (hp : 0 < p) (hn : n ≠ 0) :
    ostanek G₀ p (G₀ * (faktor p ^ n * (faktor p - 1) / (faktor p ^ n - 1))) n = 0 :=
  (odplacano G₀ p _ n hp hn).mpr rfl

/-- Predpostavke trditve `zadnja_vrstica` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := zadnja_vrstica 4000 5 4 (by norm_num) (by norm_num)

/-- Ponovitev, postopek 5: pri anuiteti je Dₙ = 0 in vsota vseh n razdolžnin je posojilo; velja tudi obratno: če je vsota razdolžnin
enaka posojilu, je Dₙ = 0.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#preveri-nacrt
besedilo: »zadnja vrstica da $D_n = 0$, vsota razdolžnin je posojilo.« -/
theorem preveri_nacrt (G₀ p : ℝ) (n : ℕ) (hp : 0 < p) (hn : n ≠ 0) :
    (∀ a, ∑ k ∈ range n, razdolznina G₀ p a (k + 1) = G₀ ↔ ostanek G₀ p a n = 0) ∧
    ostanek G₀ p (G₀ * (faktor p ^ n * (faktor p - 1) / (faktor p ^ n - 1))) n = 0 := by
  refine ⟨fun a => ?_, zadnja_vrstica G₀ p n hp hn⟩
  have : ∀ m, ∑ k ∈ range m, razdolznina G₀ p a (k + 1) = G₀ - ostanek G₀ p a m := by
    intro m
    induction m with
    | zero => simp [ostanek]
    | succ j ih => rw [sum_range_succ, ih]; simp only [razdolznina, Nat.add_sub_cancel]; ring
  rw [this]; constructor <;> intro h <;> linarith

/-- Predpostavke trditve `preveri_nacrt` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := preveri_nacrt 4000 5 4 (by norm_num) (by norm_num)

/-- Razlaga 5: zadnja razdolžnina je enaka ostanku pred zadnjim letom: iz 0 = Dₙ₋₁ − Rₙ sledi Rₙ = Dₙ₋₁.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#zadnja-razdolznina
besedilo: »Zadnja razdolžnina je enaka ostanku pred zadnjim letom, zato se načrt zapre z $0$.« -/
theorem zadnja_razdolznina (Dp R : ℝ) : Dp - R = 0 ↔ R = Dp := by
  constructor <;> intro h <;> linarith

/-- Razlaga 5, tabela za teleskop (a = 1128,05, zaokroženo na cente): vrstice 1–4.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#nacrt-teleskop
besedilo: »| 1 | 200,00 | 928,05 | 3071,95 | | 2 | 153,60 | 974,45 | 2097,50 | | 3 | 104,88 | 1023,17 | 1074,33 | | 4 | 53,72 | 1074,33 | 0,00 |« -/
theorem nacrt_teleskop :
    (4000 : ℝ) * 0.05 = 200 ∧ (1128.05 : ℝ) - 200 = 928.05 ∧ (4000 : ℝ) - 928.05 = 3071.95 ∧
    |(3071.95 : ℝ) * 0.05 - 153.60| < 0.005 ∧ (1128.05 : ℝ) - 153.60 = 974.45 ∧
    (3071.95 : ℝ) - 974.45 = 2097.50 ∧
    |(2097.50 : ℝ) * 0.05 - 104.88| ≤ 0.005 ∧ (1128.05 : ℝ) - 104.88 = 1023.17 ∧
    (2097.50 : ℝ) - 1023.17 = 1074.33 ∧
    |(1074.33 : ℝ) * 0.05 - 53.72| < 0.005 ∧ (1128.05 : ℝ) - 53.72 = 1074.33 ∧ (1074.33 : ℝ) - 1074.33 = 0 := by
  norm_num [abs_lt, abs_le]

/-- Razlaga 5: 928,05·1,05 = 974,4525 in 928,05 + 974,45 + 1023,17 + 1074,33 = 4000.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#nacrt-teleskop-preizkus
besedilo: »$928{,}05 \cdot 1{,}05 = 974{,}4525$. Vsota razdolžnin je ravno posojilo: $928{,}05 + 974{,}45 + 1023{,}17 + 1074{,}33 = 4000$.« -/
theorem nacrt_teleskop_preizkus : (928.05 : ℝ) * 1.05 = 974.4525 ∧
    (928.05 : ℝ) + 974.45 + 1023.17 + 1074.33 = 4000 := by norm_num

/-- Razlaga 5 (varčevanje): če je S₀ = 0 in Sₖ₊₁ = Sₖ·r + a, je Sₙ = a(rⁿ − 1)/(r − 1) (r ≠ 1).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#varcevanje
besedilo: »kdor ob koncu vsakega leta vplača $a$, ima po $n$ letih $a \cdot \frac{r^n - 1}{r - 1}$« -/
theorem varcevanje (S : ℕ → ℝ) (r a : ℝ) (hr : r ≠ 1) (h0 : S 0 = 0) (h : ∀ k, S (k + 1) = S k * r + a)
    (n : ℕ) : S n = a * ((r ^ n - 1) / (r - 1)) := by
  rw [← geom_sum_eq hr]
  induction n with
  | zero => simp [h0]
  | succ k ih => rw [h k, ih, geom_sum_succ]; ring

/-- Predpostavke trditve `varcevanje` se dajo izpolniti. -/
example : (1.05 : ℝ) ≠ 1 ∧ ∃ S : ℕ → ℝ, S 0 = 0 ∧ ∀ k, S (k + 1) = S k * 1.05 + 100 :=
  ⟨by norm_num, fun k => 100 * ∑ i ∈ range k, (1.05 : ℝ) ^ i, by simp,
    fun k => by simp only [geom_sum_succ]; ring⟩

/-! ## Primer 1: anuiteta za ogled mrka -/

/-- Predpostavke trditve `varcevanje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : (1.05 : ℝ) ≠ 1 ∧ ∃ S : ℕ → ℝ, S 0 = 0 ∧ ∀ k, S (k + 1) = S k * 1.05 + 100 :=
    ⟨by norm_num, fun k => 100 * ∑ i ∈ range k, (1.05 : ℝ) ^ i, by simp,
      fun k => by simp only [geom_sum_succ]; ring⟩
  (fun _ => trivial) (varcevanje (S := w.2.choose) (hr := w.1) (h0 := w.2.choose_spec.1) (h := w.2.choose_spec.2))

/-- Primer 1, korak 1: obrestovalni faktor pri 4 %.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer1-faktor
besedilo: »Obrestovalni faktor: $r = 1 + \dfrac{4}{100} = 1{,}04$.« -/
theorem primer1_faktor : faktor 4 = 1 + 4 / 100 ∧ 1 + (4 : ℝ) / 100 = 1.04 := by norm_num [faktor]

/-- Primer 1, korak 2: tretja potenca faktorja.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer1-potenca
besedilo: »Potenca: $1{,}04^3 = 1{,}124864$.« -/
theorem primer1_potenca : (1.04 : ℝ) ^ 3 = 1.124864 := by norm_num

/-- Primer 1, korak 4: tri anuitete skupaj so 2918,82 €, več od 2700 €; razlika 218,82 € je ravno vsota obresti iz načrta (primer 2).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer1-smiselnost
besedilo: »vse tri anuitete skupaj so $3 \cdot 972{,}94 = 2918{,}82$ €, malo več od posojila, razlika so obresti.« -/
theorem primer1_smiselnost : 3 * (972.94 : ℚ) = 2918.82 ∧ (2700 : ℚ) < 2918.82 ∧
    2918.82 - 2700 = (leto 972.94 4 2700).1 + (leto 972.94 4 1835.06).1 + (leto 972.94 4 935.52).1 := by
  norm_num [leto, cent, round_eq]

/-- Primer 1: r = 1 + 4/100 = 1,04; 1,04³ = 1,124864; a = 2700·1,124864·0,04/0,124864 ≈ 972,94;
3·972,94 = 2918,82.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer1
besedilo: »$a = 2700 \cdot \dfrac{1{,}124864 \cdot 0{,}04}{0{,}124864} \approx 972{,}94$« -/
theorem primer1 : 1 + (4 : ℝ) / 100 = 1.04 ∧ (1.04 : ℝ) ^ 3 = 1.124864 ∧
    |(2700 : ℝ) * (1.124864 * 0.04 / 0.124864) - 972.94| < 0.005 ∧ 3 * (972.94 : ℝ) = 2918.82 := by
  norm_num [abs_lt]

/-! ## Primer 2: amortizacijski načrt -/

/-- Primer 2, korak 1: prva vrstica načrta iz dolga 2700 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer2-leto1
besedilo: »Prvo leto: $o_1 = 2700 \cdot 0{,}04 = 108$, $R_1 = 972{,}94 - 108 = 864{,}94$, $D_1 = 2700 - 864{,}94 = 1835{,}06$.« -/
theorem primer2_leto1 : leto 972.94 4 2700 = (108, 864.94, 1835.06) ∧ (2700 : ℚ) * 0.04 = 108 ∧
    (972.94 : ℚ) - 108 = 864.94 ∧ (2700 : ℚ) - 864.94 = 1835.06 := by
  norm_num [leto, cent, round_eq]

/-- Primer 2, korak 2: druga vrstica načrta iz dolga 1835,06 €; obresti so zaokrožene na cent.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer2-leto2
besedilo: »Drugo leto: $o_2 = 1835{,}06 \cdot 0{,}04 \approx 73{,}40$, $R_2 = 972{,}94 - 73{,}40 = 899{,}54$, $D_2 = 1835{,}06 - 899{,}54 = 935{,}52$.« -/
theorem primer2_leto2 : leto 972.94 4 1835.06 = (73.40, 899.54, 935.52) ∧
    |(1835.06 : ℚ) * 0.04 - 73.40| < 0.005 ∧ (972.94 : ℚ) - 73.40 = 899.54 ∧ (1835.06 : ℚ) - 899.54 = 935.52 := by
  norm_num [leto, cent, round_eq, abs_lt]

/-- Primer 2, korak 3: tretja vrstica načrta iz dolga 935,52 €; razdolžnina je enaka D₂, zato je D₃ = 0.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer2-leto3
besedilo: »Tretje leto: $o_3 = 935{,}52 \cdot 0{,}04 \approx 37{,}42$, $R_3 = 972{,}94 - 37{,}42 = 935{,}52$. To je ravno $D_2$, zato je $D_3 = 0$.« -/
theorem primer2_leto3 : leto 972.94 4 935.52 = (37.42, 935.52, 0) ∧
    |(935.52 : ℚ) * 0.04 - 37.42| < 0.005 ∧ (972.94 : ℚ) - 37.42 = 935.52 := by
  norm_num [leto, cent, round_eq, abs_lt]

/-- Primer 2, koraki 1–3: o₁ = 108, R₁ = 864,94, D₁ = 1835,06; o₂ ≈ 73,40, R₂ = 899,54, D₂ = 935,52;
o₃ ≈ 37,42, R₃ = 935,52 = D₂, D₃ = 0.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer2
besedilo: »| 108,00 | 864,94 | 1835,06 | | 73,40 | 899,54 | 935,52 | | 37,42 | 935,52 | 0,00 |« -/
theorem primer2 :
    (2700 : ℝ) * 0.04 = 108 ∧ (972.94 : ℝ) - 108 = 864.94 ∧ (2700 : ℝ) - 864.94 = 1835.06 ∧
    |(1835.06 : ℝ) * 0.04 - 73.40| < 0.005 ∧ (972.94 : ℝ) - 73.40 = 899.54 ∧
    (1835.06 : ℝ) - 899.54 = 935.52 ∧
    |(935.52 : ℝ) * 0.04 - 37.42| < 0.005 ∧ (972.94 : ℝ) - 37.42 = 935.52 ∧ (935.52 : ℝ) - 935.52 = 0 := by
  norm_num [abs_lt]

/-- Primer 2, odgovor: tri zaporedne vrstice načrta (vsaka začne z ostankom prejšnje) od 2700 € pripeljejo natanko do 0 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer2-odgovor
besedilo: »dolg se po treh letih zapre natanko z $0$.« -/
theorem primer2_odgovor :
    (leto 972.94 4 (leto 972.94 4 (leto 972.94 4 2700).2.2).2.2).2.2 = 0 := by
  rw [primer2_leto1.1, primer2_leto2.1, primer2_leto3.1]

/-- Primer 2, korak 4: 864,94 + 899,54 + 935,52 = 2700; 108 + 73,40 + 37,42 = 218,82 = 2918,82 − 2700.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer2-preizkus
besedilo: »Preizkus: razdolžnine skupaj dajo posojilo, $864{,}94 + 899{,}54 + 935{,}52 = 2700$; obresti $108 + 73{,}40 + 37{,}42 = 218{,}82$ se ujemajo s primerom 1, kjer je $2918{,}82 - 2700 = 218{,}82$.« -/
theorem primer2_preizkus : (864.94 : ℝ) + 899.54 + 935.52 = 2700 ∧ (108 : ℝ) + 73.40 + 37.42 = 218.82 ∧
    (2918.82 : ℝ) - 2700 = 218.82 := by norm_num

/-! ## Primer 3: koliko si društvo lahko izposodi -/

/-- Primer 3, korak 1: obrestovalni faktor pri 6 % in njegova peta potenca.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer3-potenca
besedilo: »Obrestovalni faktor je $r = 1{,}06$; njegova peta potenca je $1{,}06^5 = 1{,}3382255776$.« -/
theorem primer3_potenca : faktor 6 = 1.06 ∧ (1.06 : ℝ) ^ 5 = 1.3382255776 := by norm_num [faktor]

/-- Primer 3, korak 2: posojilo G, ki ga pri 6 % natanko odplača pet anuitet po 1500 €, je 1500·0,3382255776/(1,3382255776·0,06)
≈ 6318,55 €; to je hkrati vsota anuitet, preračunanih na dan najema.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer3-posojilo
besedilo: »Anuitete preračunamo na dan najema, ker tam stoji posojilo: $G_0 = 1500 \cdot \dfrac{0{,}3382255776}{1{,}3382255776 \cdot 0{,}06} \approx 6318{,}55$.« -/
theorem primer3_posojilo (G : ℝ) :
    (ostanek G 6 1500 5 = 0 ↔ G = 1500 * (0.3382255776 / (1.3382255776 * 0.06))) ∧
    ∑ i ∈ range 5, 1500 / (1.06 : ℝ) ^ (i + 1) = 1500 * (0.3382255776 / (1.3382255776 * 0.06)) ∧
    |(1500 : ℝ) * (0.3382255776 / (1.3382255776 * 0.06)) - 6318.55| < 0.005 := by
  refine ⟨?_, by norm_num [sum_range_succ], by norm_num [abs_lt]⟩
  simp only [ostanek]; constructor <;> intro h <;> linarith

/-- Primer 3, korak 3: lastni delež je cena minus posojilo; tudi z nezaokroženim posojilom je ≈ 181,45 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer3-delez
besedilo: »Lastni delež: $6500 - 6318{,}55 = 181{,}45$.« -/
theorem primer3_delez : (6500 : ℝ) - 6318.55 = 181.45 ∧
    |6500 - 1500 * (0.3382255776 / (1.3382255776 * 0.06)) - (181.45 : ℝ)| < 0.005 := by
  norm_num [abs_lt]

/-- Primer 3, korak 4: pet anuitet je 7500 € > 6318,55 €, razlika 1181,45 € so (do centa) vse obresti petih let.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer3-smiselnost
besedilo: »anuitete skupaj dajo $5 \cdot 1500 = 7500$ €, kar je več od $6318{,}55$ €; razlika so obresti.« -/
theorem primer3_smiselnost : 5 * (1500 : ℝ) = 7500 ∧ (6318.55 : ℝ) < 7500 ∧
    |∑ k ∈ range 5, obresti 6318.55 6 1500 (k + 1) - (7500 - 6318.55)| < 0.01 := by
  norm_num [sum_range_succ, obresti, ostanek, abs_lt]

/-- Primer 3: 1,06⁵ = 1,3382255776; G₀ = 1500·0,3382255776/(1,3382255776·0,06) ≈ 6318,55;
6500 − 6318,55 = 181,45; 5·1500 = 7500 > 6318,55.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer3
besedilo: »Odgovor: društvo lahko najame največ $6318{,}55$ € in mora iz svojega dodati $181{,}45$ €.« -/
theorem primer3 : (1.06 : ℝ) ^ 5 = 1.3382255776 ∧
    |(1500 : ℝ) * (0.3382255776 / (1.3382255776 * 0.06)) - 6318.55| < 0.005 ∧
    (6500 : ℝ) - 6318.55 = 181.45 ∧ 5 * (1500 : ℝ) = 7500 ∧ (6318.55 : ℝ) < 7500 := by
  norm_num [abs_lt]

/-! ## Primer 4: preostanek naenkrat -/

/-- Primer 4, podatek: anuiteta za 3200 €, 6 %, 5 let je 3200·1,06⁵·0,06/(1,06⁵ − 1) ≈ 759,67.
pomozno -/
theorem primer4_anuiteta : |(3200 : ℝ) * (1.06 ^ 5 * 0.06 / (1.06 ^ 5 - 1)) - 759.67| < 0.005 := by
  norm_num [abs_lt]

/-- Primer 4, formula (tudi Povzetek in Ponovitev): dolg po k letih je posojilo, obrestovano k let, minus vrednost k plačanih anuitet
(p ≠ 0).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ostanek-formula
besedilo: »$D_k = G_0 r^k - a \cdot \frac{r^k - 1}{r - 1}$« -/
theorem ostanek_formula (G₀ p a : ℝ) (hp : p ≠ 0) (k : ℕ) :
    ostanek G₀ p a k = G₀ * faktor p ^ k - a * ((faktor p ^ k - 1) / (faktor p - 1)) := ostanek_zaprto G₀ p a hp k

/-- Predpostavke trditve `ostanek_formula` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := ostanek_formula 3200 6 759.67 (by norm_num) 3

/-- Primer 4, formula z dolgom kot zaporedjem: vsako zaporedje D₀ = G₀, Dₖ₊₁ = Dₖ·r − a (r ≠ 1) je dano s tem obrazcem.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ostanek-zaporedje
besedilo: »$D_k = G_0 r^k - a \cdot \dfrac{r^k - 1}{r - 1}$« -/
theorem ostanek_zaporedje (D : ℕ → ℝ) (G₀ r a : ℝ) (hr : r ≠ 1) :
    (D 0 = G₀ ∧ ∀ k, D (k + 1) = D k * r - a) ↔ ∀ k, D k = G₀ * r ^ k - a * ((r ^ k - 1) / (r - 1)) := by
  constructor
  · rintro ⟨h0, h⟩ k; exact dolg D G₀ r a hr h0 h k
  · intro h
    have h1 : r - 1 ≠ 0 := sub_ne_zero.mpr hr
    refine ⟨by simp [h], fun k => ?_⟩
    rw [h, h]; field_simp; ring

/-- Predpostavke trditve `ostanek_zaporedje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := ostanek_zaporedje (fun _ => 0) 3200 1.06 759.67 (by norm_num)

/-- Primer 4, korak 1: tretja potenca faktorja pri 6 %.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer4-potenca
besedilo: »Obrestovalni faktor je $r = 1{,}06$; tri leta obrestovanja dajo $1{,}06^3 = 1{,}191016$.« -/
theorem primer4_potenca : faktor 6 = 1.06 ∧ (1.06 : ℝ) ^ 3 = 1.191016 := by norm_num [faktor]

/-- Primer 4, korak 2: posojilo na koncu 3. leta (tri leta obrestovanja brez odplačevanja).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer4-posojilo
besedilo: »Posojilo, preračunano na konec 3. leta: $3200 \cdot 1{,}191016 = 3811{,}2512$.« -/
theorem primer4_posojilo : ostanek 3200 6 0 3 = 3200 * 1.191016 ∧ (3200 : ℝ) * 1.191016 = 3811.2512 := by
  norm_num [ostanek]

/-- Primer 4: 1,06³ = 1,191016; 3200·1,191016 = 3811,2512; 759,67·0,191016/0,06 ≈ 2418,4854;
D₃ = 3811,2512 − 2418,4854 ≈ 1392,77.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer4
besedilo: »$D_3 = 3811{,}2512 - 2418{,}4854 \approx 1392{,}77$ €.« -/
theorem primer4 : (1.06 : ℝ) ^ 3 = 1.191016 ∧ (3200 : ℝ) * 1.191016 = 3811.2512 ∧
    |(759.67 : ℝ) * (0.191016 / 0.06) - 2418.4854| < 0.00005 ∧
    |(3811.2512 : ℝ) - 2418.4854 - 1392.77| < 0.005 := by
  norm_num [abs_lt]

/-- Primer 4, premisli (preizkus): 759,67/1,06 ≈ 716,67, 759,67/1,06² ≈ 676,10, 716,67 + 676,10 = 1392,77.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#primer4-preizkus
besedilo: »Preizkus: $\dfrac{759{,}67}{1{,}06} + \dfrac{759{,}67}{1{,}06^2} \approx 716{,}67 + 676{,}10 = 1392{,}77$ €.« -/
theorem primer4_preizkus : |(759.67 : ℝ) / 1.06 - 716.67| < 0.005 ∧ |(759.67 : ℝ) / 1.06 ^ 2 - 676.10| < 0.005 ∧
    (716.67 : ℝ) + 676.10 = 1392.77 := by
  norm_num [abs_lt]

/-! ## Pogoste napake -/

/-- Pogoste napake: 4000·0,05·4 = 800, a pri pravi anuiteti dolg vsako leto pade, zato so vse obresti skupaj (vsako leto od ostanka)
le ≈ 512,20 € (na 2 centa), ne 800 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#napaka-celo-posojilo
besedilo: »Kdor računa $4000 \cdot 0{,}05 \cdot 4 = 800$ €, misli na navadno obrestovanje in pozabi, da se dolg vsako leto zmanjša. Obresti računaj vsako leto od ostanka $D_{k-1}$.« -/
theorem napaka_celo_posojilo : (4000 : ℝ) * 0.05 * 4 = 800 ∧ ∀ a, ostanek 4000 5 a 4 = 0 →
    (∀ k < 4, ostanek 4000 5 a (k + 1) < ostanek 4000 5 a k) ∧
    |∑ k ∈ range 4, ostanek 4000 5 a k * (5 / 100) - 512.20| < 0.02 ∧
    ∑ k ∈ range 4, ostanek 4000 5 a k * (5 / 100) ≠ 800 := by
  refine ⟨by norm_num, fun a h => ?_⟩
  have ha := ((teleskop_obrok a).1.mp h)
  subst ha
  refine ⟨fun k hk => ?_, ?_, ?_⟩
  · interval_cases k <;> norm_num [ostanek]
  · norm_num [ostanek, sum_range_succ, abs_lt]
  · norm_num [ostanek, sum_range_succ]

/-- Predpostavke trditve `napaka_celo_posojilo` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := napaka_celo_posojilo.2 (4000 * (1.21550625 * 0.05 / 0.21550625)) ((teleskop_obrok _).1.mpr rfl)

/-- Pogoste napake: pri enakih razdolžninah 1000 € je dolg po k letih 4000 − 1000k in obrok 1000 + 5 % dolga; prvi je 1200 €, naslednji
padajo. Pri anuiteti a (Dₙ = 0 po štirih letih) pa razdolžnine vsako leto rastejo.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#napaka-enake-razdolznine
besedilo: »$\frac{4000}{4} + 200 = 1200$ € je prvi obrok pri enakih *razdolžninah* (vsako leto vrneš enak del dolga, tu $1000$ €, in zraven obresti), kjer obroki iz leta v leto padajo. Pri anuitetah so obroki enaki, razdolžnine pa rastejo« -/
theorem napaka_enake_razdolznine :
    ((4000 : ℝ) / 4 + 200 = 1200 ∧ (4000 : ℝ) / 4 = 1000 ∧ (4000 : ℝ) / 4 + (4000 - 1000 * 0) * 5 / 100 = 1200 ∧
      StrictAnti fun k : ℕ => (4000 : ℝ) / 4 + (4000 - 1000 * k) * 5 / 100) ∧
    ∀ a, ostanek 4000 5 a 4 = 0 → ∀ k < 3, razdolznina 4000 5 a (k + 1) < razdolznina 4000 5 a (k + 2) := by
  refine ⟨⟨by norm_num, by norm_num, by norm_num, fun x y h => ?_⟩, fun a h k hk => ?_⟩
  · have : (x : ℝ) < y := by exact_mod_cast h
    simp only; linarith
  · have ha := ((teleskop_obrok a).1.mp h)
    subst ha
    interval_cases k <;> norm_num [razdolznina, ostanek]

/-- Predpostavke trditve `napaka_enake_razdolznine` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := napaka_enake_razdolznine.2 (4000 * (1.21550625 * 0.05 / 0.21550625)) ((teleskop_obrok _).1.mpr rfl) 0
  (by norm_num)

/-- Pogoste napake: 4000·0,05·4 = 800; 4000/4 + 200 = 1200; z 1,05⁴ ≈ 1,22 je a = 4000·1,22·0,05/0,22 ≈ 1109,09.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#napake
besedilo: »Z $1{,}05^4 \approx 1{,}22$ dobiš $a \approx 1109{,}09$ € namesto $1128{,}05$ €.« -/
theorem napake : (4000 : ℝ) * 0.05 * 4 = 800 ∧ (4000 : ℝ) / 4 + 200 = 1200 ∧
    |(4000 : ℝ) * 1.22 * 0.05 / 0.22 - 1109.09| < 0.005 := by
  norm_num [abs_lt]

/-! ## Drugače: korak za korakom in kot zgodba -/

/-- Povzetek: znesek x danes je enakovreden znesku y čez k let (y nastane iz x s k pripisi p %) ⟺ y = x·rᵏ ⟺ x = y : rᵏ (p > −100).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#naprej-nazaj-povzetek
besedilo: »Naprej jo preračunamo z $\cdot r^k$, nazaj z $: r^k$, kjer je $r = 1 + \frac{p}{100}$.« -/
theorem naprej_nazaj_povzetek (p x y : ℝ) (k : ℕ) (hp : -100 < p) :
    (ostanek x p 0 k = y ↔ y = x * (1 + p / 100) ^ k) ∧ (ostanek x p 0 k = y ↔ x = y / (1 + p / 100) ^ k) := by
  have h : ostanek x p 0 k = x * (1 + p / 100) ^ k := by rw [ostanek_vsota]; simp [faktor]
  have hr : (1 + p / 100) ^ k ≠ 0 := pow_ne_zero k (by linarith)
  rw [h]
  exact ⟨eq_comm, (eq_div_iff hr).symm⟩

/-- Predpostavke trditve `naprej_nazaj_povzetek` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := naprej_nazaj_povzetek 5 4000 4862.025 4 (by norm_num)

/-- Drugače, korak 3: posojilo 4000 € je konec četrtega leta vredno 4000·1,21550625 = 4862,025 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#recept-posojilo
besedilo: »posojilo je vredno $4000 \cdot 1{,}21550625 = 4862{,}025$ €.« -/
theorem recept_posojilo : ostanek 4000 5 0 4 = 4000 * 1.21550625 ∧ (4000 : ℝ) * 1.21550625 = 4862.025 := by
  norm_num [ostanek]

/-- Drugače, korak 4: vrednost štirih obrokov a ob koncu četrtega leta je a·0,21550625/0,05 = 4,310125a.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#recept-obroki
besedilo: »Vrednost obrokov ob istem trenutku: $a \cdot \frac{0{,}21550625}{0{,}05} = 4{,}310125\,a$.« -/
theorem recept_obroki (a : ℝ) : ∑ j ∈ Icc 1 4, a * (1.05 : ℝ) ^ (4 - j) = a * (0.21550625 / 0.05) ∧
    a * (0.21550625 / 0.05) = 4.310125 * a := by
  constructor
  · rw [show Icc 1 4 = ({1, 2, 3, 4} : Finset ℕ) from rfl]; norm_num; ring
  · norm_num; ring

/-- Drugače, koraki 3–5: 4000·1,21550625 = 4862,025; 0,21550625/0,05 = 4,310125; 4862,025/4,310125 ≈ 1128,05.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#recept
besedilo: »$a = \frac{4862{,}025}{4{,}310125} \approx 1128{,}05$« -/
theorem recept : (4000 : ℝ) * 1.21550625 = 4862.025 ∧ (0.21550625 : ℝ) / 0.05 = 4.310125 ∧
    |(4862.025 : ℝ) / 4.310125 - 1128.05| < 0.005 := by
  norm_num [abs_lt]

/-- Kot zgodba: 4000 € se napihne za 4000·0,05 = 200 €; od 1128,05 € gre 928,05 € za dolg.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#zgodba
besedilo: »Od Majinega denarja jih $200$ gre za obresti, ostalih $928{,}05$ € pa res zmanjša dolg.« -/
theorem zgodba : (4000 : ℝ) * 0.05 = 200 ∧ (1128.05 : ℝ) - 200 = 928.05 := by norm_num

/-! ## Za maturo -/

/-- Matura 1, korak 1: obresti v 5. letu; dolg 6300 € (po 4. letu) je začetek, 5. leto je prvo leto računa.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura1-obresti
besedilo: »Obresti v 5. letu se računajo od dolga na začetku leta: $o_5 = 6300 \cdot \dfrac{10}{100} = 630$, torej $630$ €.« -/
theorem matura1_obresti : obresti 6300 10 3630 1 = 6300 * (10 / 100) ∧ (6300 : ℝ) * (10 / 100) = 630 := by
  norm_num [obresti, ostanek]

/-- Matura 1, korak 2: razdolžnina v 5. letu (za toliko se zmanjša dolg 6300 €).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura1-razdolznina
besedilo: »Razdolžnina: $R_5 = a - o_5 = 3630 - 630 = 3000$, torej $3000$ €.« -/
theorem matura1_razdolznina : razdolznina 6300 10 3630 1 = 3630 - 630 ∧ (3630 : ℝ) - 630 = 3000 := by
  norm_num [razdolznina, ostanek]

/-- Matura 1, korak 3: ostanek dolga po 5. letu.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura1-ostanek
besedilo: »Ostanek dolga: $D_5 = D_4 - R_5 = 6300 - 3000 = 3300$, torej $3300$ €.« -/
theorem matura1_ostanek : ostanek 6300 10 3630 1 = 6300 - 3000 ∧ (6300 : ℝ) - 3000 = 3300 := by
  norm_num [ostanek]

/-- Matura 1, korak 4: v 6. letu so obresti 330 €, razdolžnina 3300 € je enaka ostanku, zato je dolg po 6. anuiteti 0.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura1-preizkus
besedilo: »Preizkus: v 6. letu so obresti $3300 \cdot 0{,}1 = 330$ €, razdolžnina $3630 - 330 = 3300$ € pa je ravno ostanek, zato se dolg s 6. anuiteto zapre.« -/
theorem matura1_preizkus : obresti 6300 10 3630 2 = 3300 * 0.1 ∧ (3300 : ℝ) * 0.1 = 330 ∧
    razdolznina 6300 10 3630 2 = 3630 - 330 ∧ (3630 : ℝ) - 330 = 3300 ∧ ostanek 6300 10 3630 1 = 3300 ∧
    ostanek 6300 10 3630 2 = 0 := by
  norm_num [obresti, razdolznina, ostanek]

/-- Matura 1: o₅ = 6300·10/100 = 630; R₅ = 3630 − 630 = 3000; D₅ = 6300 − 3000 = 3300;
preizkus 3300·0,1 = 330, 3630 − 330 = 3300 (6. anuiteta zapre dolg).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura1
besedilo: »Odgovor: v 5. letu so obresti $630$ €, razdolžnina $3000$ €, po 5. letu ostane $3300$ € dolga.« -/
theorem matura1 : (6300 : ℝ) * 10 / 100 = 630 ∧ (3630 : ℝ) - 630 = 3000 ∧ (6300 : ℝ) - 3000 = 3300 ∧
    (3300 : ℝ) * 0.1 = 330 ∧ (3630 : ℝ) - 330 = 3300 := by norm_num

/-- Matura 2 a), korak 1: obrestovalni faktor pri 4,5 % in njegova peta potenca na osem decimalk.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2a-potenca
besedilo: »Obrestovalni faktor je $r = 1{,}045$, potenca $r^5 = 1{,}045^5 \approx 1{,}24618194$« -/
theorem matura2a_potenca : faktor 4.5 = 1.045 ∧ |(1.045 : ℝ) ^ 5 - 1.24618194| < 0.000000005 := by
  norm_num [faktor, abs_lt]

/-- Matura 2 a): 1,045⁵ ≈ 1,24618194; a = 15 000·1,24618194·0,045/0,24618194 ≈ 3416,87 (tudi z nezaokroženo
potenco).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2a
besedilo: »$a = 15\,000 \cdot \dfrac{1{,}24618194 \cdot 0{,}045}{0{,}24618194} \approx 3416{,}87$« -/
theorem matura2a : |(1.045 : ℝ) ^ 5 - 1.24618194| < 0.000000005 ∧
    |(15000 : ℝ) * (1.24618194 * 0.045 / 0.24618194) - 3416.87| < 0.005 ∧
    |(15000 : ℝ) * (1.045 ^ 5 * 0.045 / (1.045 ^ 5 - 1)) - 3416.87| < 0.005 := by
  norm_num [abs_lt]

/-- Matura 2 b): prva vrstica načrta za 15 000 € pri 4,5 % in anuiteti 3416,87 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2b-leto1
besedilo: »b) 1. leto: $o_1 = 15\,000 \cdot 0{,}045 = 675$; $R_1 = 3416{,}87 - 675 = 2741{,}87$; $D_1 = 15\,000 - 2741{,}87 = 12\,258{,}13$.« -/
theorem matura2b_leto1 : leto 3416.87 4.5 15000 = (675, 2741.87, 12258.13) ∧ (15000 : ℚ) * 0.045 = 675 ∧
    (3416.87 : ℚ) - 675 = 2741.87 ∧ (15000 : ℚ) - 2741.87 = 12258.13 := by
  norm_num [leto, cent, round_eq]

/-- Matura 2 b): druga vrstica načrta iz dolga 12 258,13 €; obresti so zaokrožene na cent.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2b-leto2
besedilo: »b) 2. leto: $o_2 = 12\,258{,}13 \cdot 0{,}045 \approx 551{,}62$; $R_2 = 3416{,}87 - 551{,}62 = 2865{,}25$; $D_2 = 12\,258{,}13 - 2865{,}25 = 9392{,}88$.« -/
theorem matura2b_leto2 : leto 3416.87 4.5 12258.13 = (551.62, 2865.25, 9392.88) ∧
    |(12258.13 : ℚ) * 0.045 - 551.62| < 0.005 ∧ (3416.87 : ℚ) - 551.62 = 2865.25 ∧
    (12258.13 : ℚ) - 2865.25 = 9392.88 := by
  norm_num [leto, cent, round_eq, abs_lt]

/-- Matura 2 b): o₁ = 675, R₁ = 2741,87, D₁ = 12 258,13; o₂ ≈ 551,62, R₂ = 2865,25, D₂ = 9392,88.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2b
besedilo: »| $o_k$ | 675,00 | 551,62 | | $R_k$ | 2741,87 | 2865,25 | | $D_k$ | 12 258,13 | 9392,88 |« -/
theorem matura2b : (15000 : ℝ) * 0.045 = 675 ∧ (3416.87 : ℝ) - 675 = 2741.87 ∧
    (15000 : ℝ) - 2741.87 = 12258.13 ∧ |(12258.13 : ℝ) * 0.045 - 551.62| < 0.005 ∧
    (3416.87 : ℝ) - 551.62 = 2865.25 ∧ (12258.13 : ℝ) - 2865.25 = 9392.88 := by
  norm_num [abs_lt]

/-- Matura 2 c): brez plačila v 1. letu dolg naraste na 15 675 €; ob koncu 6. leta je dolg iz 15 000 € po petih anuitetah a, plačanih ob
koncu 2., …, 6. leta, za vsak a enak dolgu, ki po petih letih ostane od posojila 15 675 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2c-odlog
besedilo: »c) Do konca 1. leta se posojilo le obrestuje in naraste na $15\,000 \cdot 1{,}045 = 15\,675$ €. Od tega trenutka naprej je položaj enak kot pri posojilu $15\,675$ € s petimi anuitetami, ki se začnejo leto pozneje.« -/
theorem matura2c_odlog (a : ℝ) : ostanek 15000 4.5 0 1 = 15000 * 1.045 ∧ (15000 : ℝ) * 1.045 = 15675 ∧
    15000 * 1.045 ^ 6 - ∑ j ∈ Icc 2 6, a * (1.045 : ℝ) ^ (6 - j) = ostanek 15675 4.5 a 5 := by
  refine ⟨by norm_num [ostanek], by norm_num, ?_⟩
  rw [show Icc 2 6 = ({2, 3, 4, 5, 6} : Finset ℕ) from rfl]
  norm_num [ostanek]; ring

/-- Ustno vprašanje 1: znesek x po k pripisih p % je x·rᵏ; znesek, ki po k pripisih naraste na x, je x/rᵏ; r = 1 + p/100 (p > −100).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ustno1-preracun
besedilo: »Za $k$ obdobij naprej znesek pomnožimo z $r^k$, za $k$ obdobij nazaj ga delimo z $r^k$, kjer je $r = 1 + \frac{p}{100}$.« -/
theorem ustno1_preracun (p x : ℝ) (k : ℕ) (hp : -100 < p) :
    (fun y : ℝ => y + y * p / 100)^[k] x = x * (1 + p / 100) ^ k ∧
    ∀ z, (fun y : ℝ => y + y * p / 100)^[k] z = x ↔ z = x / (1 + p / 100) ^ k := by
  have h : ∀ x : ℝ, (fun y : ℝ => y + y * p / 100)^[k] x = x * (1 + p / 100) ^ k := by
    induction k with
    | zero => simp
    | succ k ih => intro x; rw [Function.iterate_succ_apply', ih]; ring
  have hr : (1 + p / 100) ^ k ≠ 0 := pow_ne_zero k (by linarith)
  exact ⟨h x, fun z => by rw [h z]; exact (eq_div_iff hr).symm⟩

/-- Predpostavke trditve `ustno1_preracun` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := ustno1_preracun 5 4000 4 (by norm_num)

/-- Ustno vprašanje 3, celoten dokaz: oₖ = Dₖ₋₁·p/100 = Dₖ₋₁(r − 1); Rₖ₊₁ − Rₖ = oₖ − oₖ₊₁ = (Dₖ₋₁ − Dₖ)(r − 1) = Rₖ(r − 1), zato
Rₖ₊₁ = Rₖ·r in razdolžnine so geometrijsko zaporedje: Rₖ₊₁ = R₁·rᵏ.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#ustno3-dokaz
besedilo: »Razdolžnina v $k$-tem obdobju je $R_k = a - o_k$, obresti pa so $o_k = D_{k-1} \cdot \frac{p}{100} = D_{k-1}\,(r - 1)$. Ker je anuiteta vedno enaka, je $R_{k+1} - R_k = o_k - o_{k+1} = (D_{k-1} - D_k)(r - 1)$. Razlika zaporednih ostankov $D_{k-1} - D_k$ je ravno razdolžnina $R_k$, zato je $R_{k+1} - R_k = R_k\,(r - 1)$. Od tod sledi $R_{k+1} = R_k \cdot r$« -/
theorem ustno3_dokaz (G₀ p a : ℝ) (k : ℕ) :
    razdolznina G₀ p a (k + 1) = a - obresti G₀ p a (k + 1) ∧
    obresti G₀ p a (k + 1) = ostanek G₀ p a k * (p / 100) ∧
    ostanek G₀ p a k * (p / 100) = ostanek G₀ p a k * (faktor p - 1) ∧
    razdolznina G₀ p a (k + 2) - razdolznina G₀ p a (k + 1) = obresti G₀ p a (k + 1) - obresti G₀ p a (k + 2) ∧
    obresti G₀ p a (k + 1) - obresti G₀ p a (k + 2) = (ostanek G₀ p a k - ostanek G₀ p a (k + 1)) * (faktor p - 1) ∧
    ostanek G₀ p a k - ostanek G₀ p a (k + 1) = razdolznina G₀ p a (k + 1) ∧
    razdolznina G₀ p a (k + 2) - razdolznina G₀ p a (k + 1) = razdolznina G₀ p a (k + 1) * (faktor p - 1) ∧
    razdolznina G₀ p a (k + 2) = razdolznina G₀ p a (k + 1) * faktor p ∧
    razdolznina G₀ p a (k + 1) = razdolznina G₀ p a 1 * faktor p ^ k := by
  have hR : ∀ j, razdolznina G₀ p a (j + 2) = razdolznina G₀ p a (j + 1) * faktor p := fun j => by
    simp only [razdolznina, ostanek, faktor, Nat.add_sub_cancel, show j + 2 - 1 = j + 1 from rfl]; ring
  refine ⟨(razdolznina_povzetek G₀ p a k).1, obresti_leta G₀ p a k, by simp only [faktor]; ring, ?_, ?_, rfl,
    by rw [hR]; ring, hR k, ?_⟩
  · rw [(razdolznina_povzetek G₀ p a k).1, (razdolznina_povzetek G₀ p a (k + 1)).1]; ring
  · rw [obresti_leta, obresti_leta]; simp only [faktor]; ring
  · induction k with
    | zero => simp
    | succ k ih => rw [hR, ih, pow_succ]; ring

/-- Matura 2 c): 15 000·1,045 = 15 675; a' = 15 675·1,24618194·0,045/0,24618194 ≈ 3570,63;
to je a·1,045 (točno, za katerikoli faktor q), in 3416,87·1,045 ≈ 3570,63.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#matura2c
besedilo: »c) Po načelu ekvivalence glavnic je $a' = 15\,675 \cdot \dfrac{1{,}24618194 \cdot 0{,}045}{0{,}24618194} \approx 3570{,}63$, torej $3570{,}63$ € (to je $a \cdot 1{,}045$).« -/
theorem matura2c : (15000 : ℝ) * 1.045 = 15675 ∧
    |(15675 : ℝ) * (1.24618194 * 0.045 / 0.24618194) - 3570.63| < 0.005 ∧
    (∀ q : ℝ, (15675 : ℝ) * q = (15000 * q) * 1.045) ∧ |(3416.87 : ℝ) * 1.045 - 3570.63| < 0.005 := by
  refine ⟨by norm_num, by norm_num [abs_lt], fun q => by ring, by norm_num [abs_lt]⟩

/-! ## Preveri se -/

/-- Preveri se 2: če anuiteta presega obresti prvega leta (a > G₀·p/100, p > 0), obresti oₖ in dolg iz leta v leto padajo, razdolžnina
Rₖ = a − oₖ pa raste, in sicer za faktor r.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz2-razlaga
besedilo: »$R_k = a - o_k$: $a$ je stalna, $o_k$ pada skupaj z dolgom, zato $R_k$ raste (za faktor $r$).« -/
theorem kviz2_razlaga (G₀ p a : ℝ) (hp : 0 < p) (ha : G₀ * (p / 100) < a) (k : ℕ) :
    razdolznina G₀ p a (k + 1) = a - obresti G₀ p a (k + 1) ∧
    ostanek G₀ p a (k + 1) < ostanek G₀ p a k ∧ obresti G₀ p a (k + 2) < obresti G₀ p a (k + 1) ∧
    razdolznina G₀ p a (k + 1) < razdolznina G₀ p a (k + 2) ∧
    razdolznina G₀ p a (k + 2) = razdolznina G₀ p a (k + 1) * faktor p := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := ustno3_dokaz G₀ p a k
  have hr := faktor_vecji p hp
  have hR1 : 0 < razdolznina G₀ p a 1 := by
    rw [(razdolznina_povzetek G₀ p a 0).1, obresti_leta]; simpa [ostanek] using ha
  have hR : 0 < razdolznina G₀ p a (k + 1) := by rw [h9]; positivity
  have h10 : 0 < razdolznina G₀ p a (k + 1) * (faktor p - 1) := mul_pos hR (by linarith)
  exact ⟨h1, by linarith, by linarith, by linarith, h8⟩

/-- Predpostavke trditve `kviz2_razlaga` se dajo izpolniti: izrek, uporabljen na primeru. -/
example := kviz2_razlaga 4000 5 1128.05 (by norm_num) (by norm_num) 0

/-- Preveri se 3 (stolpci): pri 6000 €, 6 %, 5 letih je ostanek po letih ≈ 4936, 3807, 2611, 1344, 0 €;
po 2. letu natančno ≈ 3807,38 €. Tu je a = 6000·1,06⁵·0,06/(1,06⁵ − 1) in Dₖ = 6000·1,06ᵏ − a(1,06ᵏ − 1)/0,06.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz3-stolpci
besedilo: »Po 2. letu ostane približno $3800$ € (natančno $3807{,}38$ €)« -/
theorem kviz3_stolpci :
    let a : ℝ := 6000 * (1.06 ^ 5 * 0.06 / (1.06 ^ 5 - 1))
    |6000 * 1.06 - a - 4936| < 0.5 ∧
    |6000 * 1.06 ^ 2 - a * ((1.06 ^ 2 - 1) / 0.06) - 3807.38| < 0.005 ∧
    |6000 * 1.06 ^ 3 - a * ((1.06 ^ 3 - 1) / 0.06) - 2611| < 0.5 ∧
    |6000 * 1.06 ^ 4 - a * ((1.06 ^ 4 - 1) / 0.06) - 1344| < 0.5 ∧
    6000 * 1.06 ^ 5 - a * ((1.06 ^ 5 - 1) / 0.06) = 0 := by
  intro a
  simp only [a]
  norm_num [abs_lt]

/-- Preveri se 3: obresti 3. leta 3800·0,06 = 228 € (natančno 3807,38·0,06 ≈ 228,44); napačna odgovora:
6000·0,06 = 360 (1. leto) in 4936·0,06 ≈ 296 (2. leto).
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz3-obresti
besedilo: »obresti 3. leta so $3800 \cdot 0{,}06 = 228$ € (natančno $228{,}44$ €)« -/
theorem kviz3_obresti : (3800 : ℝ) * 0.06 = 228 ∧ |(3807.38 : ℝ) * 0.06 - 228.44| < 0.005 ∧
    (6000 : ℝ) * 0.06 = 360 ∧ |(4936 : ℝ) * 0.06 - 296| < 0.5 := by
  norm_num [abs_lt]

/-- Preveri se 4: 1210/1,1 + 1210/1,21 = 1100 + 1000 = 2100 €; napačni: 2·1210 = 2420,
2·1210/1,1 = 2200, 2·1210/1,21 = 2000; 1,1² = 1,21.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz4
besedilo: »$\frac{1210}{1{,}1} + \frac{1210}{1{,}21} = 1100 + 1000 = 2100$« -/
theorem kviz4 : (1210 : ℝ) / 1.1 + 1210 / 1.21 = 1100 + 1000 ∧ (1100 : ℝ) + 1000 = 2100 ∧
    (1.1 : ℝ) ^ 2 = 1.21 ∧ 2 * (1210 : ℝ) = 2420 ∧ 2 * ((1210 : ℝ) / 1.1) = 2200 ∧
    2 * ((1210 : ℝ) / 1.21) = 2000 := by norm_num

/-- Preveri se 4, napačen odgovor 2200: oba obroka deljena z 1,1; drugega je treba deliti z 1,1² = 1,21, prava vrednost je 2100 €.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz4-napaka-2200
besedilo: »Oba obroka si delil z $1{,}1$. Drugi je plačan dve leti po najemu, zato ga deli z $1{,}1^2 = 1{,}21$.« -/
theorem kviz4_napaka_2200 : (1210 : ℝ) / 1.1 + 1210 / 1.1 = 2200 ∧ (1.1 : ℝ) ^ 2 = 1.21 ∧
    (1210 : ℝ) / 1.1 + 1210 / 1.1 ^ 2 = 2100 ∧ (2200 : ℝ) ≠ 2100 := by norm_num

/-- Preveri se 4 (tudi kot rešitev enačbe): posojilo G₀ z dvema anuitetama 1210 € pri 10 % je natanko
2100 €: G₀·1,1² − 1210·1,1 − 1210 = 0 ⟺ G₀ = 2100.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz4-enacba
besedilo: »$\frac{1210}{1{,}1} + \frac{1210}{1{,}21} = 1100 + 1000 = 2100$ €.« -/
theorem kviz4_enacba (G₀ : ℝ) : G₀ * 1.1 ^ 2 - 1210 * 1.1 - 1210 = 0 ↔ G₀ = 2100 := by
  constructor
  · intro h; norm_num at h; linarith
  · rintro rfl; norm_num

/-- Preveri se 5: 1100/1,05 + 1100/1,05² + 1100/1,05³ ≈ 2995,57 < 3000 (B je ugodnejši), 3·1100 = 3300.
trditev: MAT-SS-4/anuitete-in-amortizacijski-nacrt#kviz5
besedilo: »$\frac{1100}{1{,}05} + \frac{1100}{1{,}05^2} + \frac{1100}{1{,}05^3} \approx 2995{,}57$ € $< 3000$ €; razlika je majhna, a B je ugodnejši.« -/
theorem kviz5 : |(1100 : ℝ) / 1.05 + 1100 / 1.05 ^ 2 + 1100 / 1.05 ^ 3 - 2995.57| < 0.005 ∧
    (1100 : ℝ) / 1.05 + 1100 / 1.05 ^ 2 + 1100 / 1.05 ^ 3 < 3000 ∧ 3 * (1100 : ℝ) = 3300 := by
  norm_num [abs_lt]

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/

/-- Predpostavke trditve `dolg` se dajo izpolniti: izrek, uporabljen na primeru. -/
example : True :=
  have w : ∃ D : ℕ → ℝ, D 0 = 4000 ∧ ∀ k, D (k + 1) = D k * 1.05 - 1128 :=
    ⟨fun k => 4000 * 1.05 ^ k - 1128 * ∑ i ∈ range k, (1.05 : ℝ) ^ i, by simp,
      fun k => by simp only [geom_sum_succ, pow_succ]; ring⟩
  (fun _ => trivial) (dolg (D := w.choose) (hr := (by norm_num : (1.05:ℝ) ≠ 1)) (h0 := w.choose_spec.1) (h := w.choose_spec.2))

end Evklid.Lekcije.MAT_SS_4.AnuiteteInAmortizacijskiNacrt
