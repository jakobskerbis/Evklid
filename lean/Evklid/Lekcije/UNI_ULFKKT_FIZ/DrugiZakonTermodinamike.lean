/-
vir: content/lessons/UNI-ULFKKT-FIZ/drugi-zakon-termodinamike.md
sha256: ccb9ea61b1228c4ed2ee648d43cdf2293cb5b6c6887115c5b313f247a899ea73
Model: količine so realna števila v osnovnih enotah SI (kJ je faktor 1000 v izreku), temperature v kelvinih, `R` = 8,314.
Ciklična naprava med toplim (T₁) in hladnim (T₂) rezervoarjem je trojica (q₁, q₂, w): toplota, vzeta toplemu, toplota, vzeta hladnemu, in oddano delo
(negativno število pomeni nasprotno smer). `M` je množica naprav, ki jih narava dovoli; `Svet M`: velja prvi zakon w = q₁ + q₂, dve napravi smeta teči skupaj, cikel se
sme povečati za faktor c > 0. `Clausius M` in `Kelvin M` sta obliki drugega zakona, obe predpostavki, ne dokazani. `Povratna`: tudi obrnjena naprava je v M.
`Okolje M T₁ T₂`: Svet, Clausiusova oblika in povratni Carnotov cikel idealnega plina (`Carnot`: izotermi z delom ∫p dV, adiabati TV^(κ−1) = konst.) med temperaturama T₁ > T₂ > 0.
Iz tega je izpeljana Clausiusova neenakost za cikel (`neenakost`), iz nje vse meje. Zgled takega sveta je `svet` (primeri).
Entropija: ΔS je integral prejete toplote, deljene s temperaturo, po povratni poti. »≈« je dokazan z mejo na zapisana mesta.
Ni v Leanu: da drugi zakon velja v naravi; opisi povratnosti in smeri procesov (tabela, kava, črnilo); da je S funkcija stanja za poljuben sistem (dokazano za idealni plin
po vsaki poti); Clausiusova neenakost za cikle z več kot dvema rezervoarjema (predpostavka v razdelku »Bolj natančno«); Boltzmannova formula sama; izkoristki resničnih elektrarn;
diagram T(S); besedila nalog, navodila in odgovori, ki samo ponovijo prejšnje korake.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFKKT_FIZ.DrugiZakonTermodinamike

open Real

/-! ## Naprave in drugi zakon -/

/-- Splošna plinska konstanta. -/
noncomputable def R : ℝ := 8.314
/-- pomozno -/
theorem R_poz : 0 < R := by norm_num [R]

/-- Množica dovoljenih cikličnih naprav (q₁, q₂, w) med dvema rezervoarjema. -/
structure Svet (M : Set (ℝ × ℝ × ℝ)) : Prop where
  energija : ∀ q₁ q₂ w, (q₁, q₂, w) ∈ M → w = q₁ + q₂
  skupaj : ∀ q₁ q₂ w r₁ r₂ v, (q₁, q₂, w) ∈ M → (r₁, r₂, v) ∈ M → (q₁ + r₁, q₂ + r₂, w + v) ∈ M
  razteg : ∀ c q₁ q₂ w, 0 < c → (q₁, q₂, w) ∈ M → (c * q₁, c * q₂, c * w) ∈ M
/-- Clausiusova oblika: ni naprave, ki bi brez dovedenega dela prenesla toploto Q > 0 s hladnega na topli rezervoar. -/
def Clausius (M : Set (ℝ × ℝ × ℝ)) : Prop := ¬∃ Q > 0, (-Q, Q, 0) ∈ M
/-- Kelvin-Planckova oblika: ni naprave, ki bi toploto Q > 0 iz enega samega rezervoarja v celoti pretvorila v delo. -/
def Kelvin (M : Set (ℝ × ℝ × ℝ)) : Prop := ¬∃ Q > 0, (Q, 0, Q) ∈ M ∨ (0, Q, Q) ∈ M
/-- Naprava je povratna: tudi obrnjena je dovoljena. -/
def Povratna (M : Set (ℝ × ℝ × ℝ)) (q₁ q₂ w : ℝ) : Prop := (q₁, q₂, w) ∈ M ∧ (-q₁, -q₂, -w) ∈ M

/-- Carnotov cikel n molov idealnega plina: izoterma T₁ od V₁ do V₂ (plin prejme Q₁, enako delu ∫p dV), adiabata do V₃, izoterma T₂ od V₃ do V₄
(plin odda Q₂), adiabata nazaj do V₁. -/
structure Carnot (n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂ : ℝ) : Prop where
  hn : 0 < n
  hκ : 1 < κ
  hT₂ : 0 < T₂
  hT : T₂ < T₁
  hV₁ : 0 < V₁
  hV : V₁ < V₂
  hV₃ : 0 < V₃
  hV₄ : 0 < V₄
  topla : Q₁ = ∫ V in V₁..V₂, n * R * T₁ / V
  hladna : Q₂ = -∫ V in V₃..V₄, n * R * T₂ / V
  adi₂₃ : T₁ * V₂ ^ (κ - 1) = T₂ * V₃ ^ (κ - 1)
  adi₄₁ : T₁ * V₁ ^ (κ - 1) = T₂ * V₄ ^ (κ - 1)

/-- Svet, v katerem velja Clausiusova oblika in je med T₁ in T₂ dovoljen povratni Carnotov cikel idealnega plina. -/
structure Okolje (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) : Prop where
  s : Svet M
  c : Clausius M
  carnot : ∃ n κ V₁ V₂ V₃ V₄ Q₁ Q₂, Carnot n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂ ∧ Povratna M Q₁ (-Q₂) (Q₁ - Q₂)
/-- pomozno -/
theorem vst {M : Set (ℝ × ℝ × ℝ)} {a b c a' b' c' : ℝ} (h : (a, b, c) ∈ M) (h1 : a = a') (h2 : b = b') (h3 : c = c') : (a', b', c') ∈ M := by
  subst h1 h2 h3; exact h
/-- pomozno -/
theorem int_ln (c a b : ℝ) (ha : 0 < a) (hb : 0 < b) : ∫ V in a..b, c / V = c * log (b / a) := by
  simp only [div_eq_mul_inv]
  rw [intervalIntegral.integral_const_mul, integral_inv_of_pos ha hb, div_eq_mul_inv]
/-- pomozno -/
theorem carnot_e {n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂ : ℝ} (h : Carnot n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂) :
    Q₁ = n * R * T₁ * log (V₂ / V₁) ∧ Q₂ = n * R * T₂ * log (V₃ / V₄) ∧ V₂ / V₁ = V₃ / V₄ ∧ 0 < Q₁ ∧ Q₂ / Q₁ = T₂ / T₁ := by
  have hV2 := h.hV₁.trans h.hV
  have hT1 := h.hT₂.trans h.hT
  have k : κ - 1 ≠ 0 := by have := h.hκ; linarith
  have a : Q₁ = n * R * T₁ * log (V₂ / V₁) := by rw [h.topla, int_ln _ _ _ h.hV₁ hV2]
  have b : Q₂ = n * R * T₂ * log (V₃ / V₄) := by
    rw [h.hladna, int_ln _ _ _ h.hV₃ h.hV₄, ← inv_div V₃ V₄, log_inv]; ring
  have p1 := rpow_pos_of_pos h.hV₁ (κ - 1)
  have p4 := rpow_pos_of_pos h.hV₄ (κ - 1)
  have c : V₂ / V₁ = V₃ / V₄ := by
    have q2 : 0 ≤ V₂ / V₁ := (div_pos hV2 h.hV₁).le
    have q3 : 0 ≤ V₃ / V₄ := (div_pos h.hV₃ h.hV₄).le
    refine (rpow_left_inj q2 q3 k).1 ?_
    rw [div_rpow hV2.le h.hV₁.le, div_rpow h.hV₃.le h.hV₄.le, div_eq_div_iff p1.ne' p4.ne']
    refine mul_left_cancel₀ (mul_ne_zero hT1.ne' h.hT₂.ne') ?_
    have e1 := h.adi₂₃
    have e2 := h.adi₄₁
    calc T₁ * T₂ * (V₂ ^ (κ - 1) * V₄ ^ (κ - 1)) = T₁ * V₂ ^ (κ - 1) * (T₂ * V₄ ^ (κ - 1)) := by ring
      _ = T₂ * V₃ ^ (κ - 1) * (T₁ * V₁ ^ (κ - 1)) := by rw [e1, e2]
      _ = T₁ * T₂ * (V₃ ^ (κ - 1) * V₁ ^ (κ - 1)) := by ring
  have l : 0 < log (V₂ / V₁) := log_pos ((one_lt_div h.hV₁).2 h.hV)
  have hR := R_poz
  have hn := h.hn
  refine ⟨a, b, c, by rw [a]; positivity, ?_⟩
  rw [a, b, ← c]; field_simp
/-- Enota Carnotovega cikla: vzame T₁, odda T₂ (v obe smeri).
pomozno -/
theorem enota {M : Set (ℝ × ℝ × ℝ)} {T₁ T₂ : ℝ} (h : Okolje M T₁ T₂) : 0 < T₂ ∧ T₂ < T₁ ∧ Povratna M T₁ (-T₂) (T₁ - T₂) := by
  obtain ⟨n, κ, V₁, V₂, V₃, V₄, Q₁, Q₂, c, d, d'⟩ := h.carnot
  obtain ⟨-, -, -, q, r⟩ := carnot_e c
  have hT1 := c.hT₂.trans c.hT
  have k : 0 < T₁ / Q₁ := by positivity
  have e : Q₂ = T₂ / T₁ * Q₁ := by rw [← r]; field_simp
  refine ⟨c.hT₂, c.hT, vst (h.s.razteg _ _ _ _ k d) ?_ ?_ ?_, vst (h.s.razteg _ _ _ _ k d') ?_ ?_ ?_⟩ <;> (try rw [e]) <;> field_simp
/-- Clausiusova neenakost za cikel med dvema rezervoarjema: q₁/T₁ + q₂/T₂ ≤ 0 za vsako dovoljeno napravo.
pomozno -/
theorem neenakost {M : Set (ℝ × ℝ × ℝ)} {T₁ T₂ q₁ q₂ w : ℝ} (h : Okolje M T₁ T₂) (d : (q₁, q₂, w) ∈ M) : q₁ / T₁ + q₂ / T₂ ≤ 0 := by
  obtain ⟨h2, hT, c, c'⟩ := enota h
  have h1 := h2.trans hT
  have h3 := sub_pos.2 hT
  by_contra hh; push Not at hh
  have e := h.s.energija _ _ _ d
  have z : 0 < q₂ + w * T₂ / (T₁ - T₂) := by
    have : q₂ + w * T₂ / (T₁ - T₂) = T₁ * T₂ * (q₁ / T₁ + q₂ / T₂) / (T₁ - T₂) := by rw [e]; field_simp; ring
    rw [this]; positivity
  have g : q₁ - w * T₁ / (T₁ - T₂) = -(q₂ + w * T₂ / (T₁ - T₂)) := by rw [e]; field_simp; ring
  refine h.c ⟨_, z, ?_⟩
  rcases lt_trichotomy w 0 with hw | hw | hw
  · have k : 0 < -w / (T₁ - T₂) := div_pos (by linarith) h3
    refine vst (h.s.skupaj _ _ _ _ _ _ d (h.s.razteg _ _ _ _ k c)) ?_ ?_ ?_
    · rw [← g]; ring
    · ring
    · field_simp; ring
  · refine vst d ?_ ?_ hw
    · rw [← g, hw]; ring
    · rw [hw]; ring
  · have k : 0 < w / (T₁ - T₂) := div_pos hw h3
    refine vst (h.s.skupaj _ _ _ _ _ _ d (h.s.razteg _ _ _ _ k c')) ?_ ?_ ?_
    · rw [← g]; ring
    · ring
    · field_simp; ring

/-- Zgled sveta: prvi zakon in q₁/T₁ + q₂/T₂ ≤ 0. -/
def svet (T₁ T₂ : ℝ) : Set (ℝ × ℝ × ℝ) := {d | d.2.2 = d.1 + d.2.1 ∧ d.1 / T₁ + d.2.1 / T₂ ≤ 0}
/-- pomozno -/
theorem svet_m (T₁ T₂ q₁ q₂ w : ℝ) (h : w = q₁ + q₂) (h' : q₁ / T₁ + q₂ / T₂ ≤ 0) : (q₁, q₂, w) ∈ svet T₁ T₂ := ⟨h, h'⟩
/-- pomozno -/
theorem svet_s (T₁ T₂ : ℝ) : Svet (svet T₁ T₂) := by
  refine ⟨fun _ _ _ h => h.1, fun q₁ q₂ w r₁ r₂ v h g => svet_m _ _ _ _ _ ?_ ?_, fun c q₁ q₂ w hc h => svet_m _ _ _ _ _ ?_ ?_⟩
  · have a := h.1; have b := g.1; simp only at a b; rw [a, b]; ring
  · have a := h.2; have b := g.2; simp only at a b; rw [add_div, add_div]; linarith
  · have a := h.1; simp only at a; rw [a]; ring
  · have a := h.2; simp only at a
    rw [mul_div_assoc, mul_div_assoc, ← mul_add]; exact mul_nonpos_of_nonneg_of_nonpos hc.le a
/-- pomozno -/
theorem svet_c (T₁ T₂ : ℝ) (h2 : 0 < T₂) (h : T₂ < T₁) : Clausius (svet T₁ T₂) := by
  rintro ⟨Q, hQ, -, b⟩
  simp only at b
  have := div_lt_div_of_pos_left hQ h2 h
  rw [neg_div] at b; linarith
/-- Carnotov cikel s κ = 2 med T₁ > T₂ > 0.
pomozno -/
theorem carnot_p (T₁ T₂ : ℝ) (h2 : 0 < T₂) (h : T₂ < T₁) : Carnot 1 2 T₁ T₂ 1 2 (2 * T₁ / T₂) (T₁ / T₂)
    (∫ V in (1 : ℝ)..2, 1 * R * T₁ / V) (-∫ V in (2 * T₁ / T₂)..(T₁ / T₂), 1 * R * T₂ / V) := by
  have h1 := h2.trans h
  refine ⟨one_pos, one_lt_two, h2, h, one_pos, one_lt_two, by positivity, by positivity, rfl, rfl, ?_, ?_⟩ <;>
    rw [show (2 - 1 : ℝ) = 1 by norm_num, rpow_one, rpow_one] <;> field_simp
/-- pomozno -/
theorem okolje_p (T₁ T₂ : ℝ) (h2 : 0 < T₂) (h : T₂ < T₁) : Okolje (svet T₁ T₂) T₁ T₂ := by
  have h1 := h2.trans h
  have c := carnot_p T₁ T₂ h2 h
  obtain ⟨-, -, -, q, r⟩ := carnot_e c
  refine ⟨svet_s _ _, svet_c _ _ h2 h, _, _, _, _, _, _, _, _, c, ?_⟩
  generalize (∫ V in (1 : ℝ)..2, 1 * R * T₁ / V) = a at *
  generalize (-∫ V in (2 * T₁ / T₂)..(T₁ / T₂), 1 * R * T₂ / V) = b at *
  have e : b / T₂ = a / T₁ := by rw [div_eq_div_iff q.ne' h1.ne'] at r; rw [div_eq_div_iff h2.ne' h1.ne']; linarith
  refine ⟨svet_m _ _ _ _ _ (by ring) ?_, svet_m _ _ _ _ _ (by ring) ?_⟩
  · rw [neg_div, e]; linarith
  · rw [neg_neg, neg_div, e]; linarith
/-- Izkoristek dovoljenega stroja (prejme Q₁ > 0, odda Q₂) je največ 1 − T₂/T₁.
pomozno -/
theorem meja {M : Set (ℝ × ℝ × ℝ)} {T₁ T₂ Q₁ Q₂ A : ℝ} (h : Okolje M T₁ T₂) (hQ : 0 < Q₁) (d : (Q₁, -Q₂, A) ∈ M) :
    A = Q₁ - Q₂ ∧ A / Q₁ = 1 - Q₂ / Q₁ ∧ A / Q₁ ≤ 1 - T₂ / T₁ := by
  obtain ⟨h2, hT, -⟩ := enota h
  have h1 := h2.trans hT
  have n := neenakost h d
  have e : A = Q₁ - Q₂ := by have := h.s.energija _ _ _ d; linarith
  have e' : A / Q₁ = 1 - Q₂ / Q₁ := by rw [e, sub_div, div_self hQ.ne']
  refine ⟨e, e', ?_⟩
  rw [e']
  have : T₂ / T₁ ≤ Q₂ / Q₁ := by
    rw [neg_div] at n
    have n : Q₁ / T₁ ≤ Q₂ / T₂ := by linarith
    rw [div_le_div_iff₀ h1 h2] at n
    rw [div_le_div_iff₀ h1 hQ]; linarith
  linarith

/-! ## Uvod in razlaga -/

/-- Uvod: med 308 K in 293 K noben stroj nima izkoristka nad 1 − 293/308, kar je okoli 5 %; ta vrednost je dosežena.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telefon
besedilo: »tudi idealen bi med tema temperaturama dal največ $1 - 293/308 \approx 5\,\%$« -/
theorem telefon (M : Set (ℝ × ℝ × ℝ)) (h : Okolje M 308 293) : (∀ Q₁ Q₂ A, 0 < Q₁ → (Q₁, -Q₂, A) ∈ M → A / Q₁ ≤ 1 - 293 / 308) ∧
    (∃ Q₁ Q₂ A, 0 < Q₁ ∧ (Q₁, -Q₂, A) ∈ M ∧ A / Q₁ = 1 - 293 / 308) ∧ |(1 - 293 / 308 : ℝ) - 0.05| < 0.005 :=
  ⟨fun _ _ _ hQ d => (meja h hQ d).2.2, ⟨308, 293, 308 - 293, by norm_num, (enota h).2.2.1, by norm_num⟩, by norm_num [abs_lt]⟩
example := telefon _ (okolje_p 308 293 (by norm_num) (by norm_num))
example := (telefon _ (okolje_p 308 293 (by norm_num) (by norm_num))).1 308 300 8 (by norm_num) (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Razlaga 2: stroj K (vzame Q toplemu, vse v delo) in hladilnik (vzame Q₂ hladnemu, prejme delo Q, toplemu odda Q₂ + Q) skupaj: topli rezervoar prejme Q₂,
delo je 0, Clausiusova oblika je kršena.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kelvin-krsi-clausiusa
besedilo: »Denimo, da stroj K krši Kelvin-Planckovo obliko: iz toplega rezervoarja prejme toploto $Q$ in jo v celoti spremeni v delo $A' = Q$. S tem delom poganjamo hladilnik, ki iz hladnega rezervoarja odvzame $Q_2$ in toplemu odda $Q_2 + Q$. Topli rezervoar skupno prejme $Q_2 + Q - Q = Q_2$, zato skupna naprava brez dovedenega dela prenese toploto $Q_2$ s hladnega na topli rezervoar, kar krši Clausiusovo obliko.« -/
theorem kelvin_krsi (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (Q Q₂ A' : ℝ) (h2 : 0 < Q₂) (hK : (Q, 0, A') ∈ M)
    (hH : (-(Q₂ + Q), Q₂, -A') ∈ M) : A' = Q ∧ Q₂ + Q - Q = Q₂ ∧ (-Q₂, Q₂, 0) ∈ M ∧ ¬Clausius M := by
  have g : (-Q₂, Q₂, 0) ∈ M := vst (hS.skupaj _ _ _ _ _ _ hK hH) (by ring) (by ring) (by ring)
  exact ⟨by linarith [hS.energija _ _ _ hK], by ring, g, fun c => c ⟨Q₂, h2, g⟩⟩

/-- Svet brez drugega zakona: samo ohranitev energije. -/
def brez : Set (ℝ × ℝ × ℝ) := {d | d.2.2 = d.1 + d.2.1}
/-- pomozno -/
theorem brez_m (a b c : ℝ) (h : c = a + b) : (a, b, c) ∈ brez := h
/-- pomozno -/
theorem brez_s : Svet brez := by
  refine ⟨fun _ _ _ h => h, fun _ _ _ _ _ _ h g => brez_m _ _ _ ?_, fun _ _ _ _ _ h => brez_m _ _ _ ?_⟩
  · have a : _ = _ := h; have b : _ = _ := g; simp only at a b; rw [a, b]; ring
  · have a : _ = _ := h; simp only at a; rw [a]; ring
example := kelvin_krsi brez brez_s 3 2 3 two_pos (brez_m _ _ _ (by norm_num)) (brez_m _ _ _ (by norm_num))
/-- Razlaga 3: izkoristek iz prvega zakona za cikel (sprememba energije delovne snovi 0 = Q₁ − Q₂ − A').
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#izkoristek
besedilo: »$$\eta = \frac{A'}{Q_1} = 1 - \frac{Q_2}{Q_1}.$$« -/
theorem izkoristek (Q₁ Q₂ A' W : ℝ) (hQ : 0 < Q₁) (h : W - W = (Q₁ - Q₂) - A') : A' = Q₁ - Q₂ ∧ A' / Q₁ = 1 - Q₂ / Q₁ := by
  have e : A' = Q₁ - Q₂ := by linarith
  exact ⟨e, by rw [e, sub_div, div_self hQ.ne']⟩
example := izkoristek 5 3 2 7 (by norm_num) (by norm_num)
/-- Razlaga 3: delo cikla je razlika velikosti toplot.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#delo-cikla
besedilo: »opravi pa delo $A' = Q_1 - Q_2$ (prvi zakon za cikel)« -/
theorem delo_cikla (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (Q₁ Q₂ A' : ℝ) (h : (Q₁, -Q₂, A') ∈ M) : A' = Q₁ - Q₂ := by
  have := hS.energija _ _ _ h; linarith
example := delo_cikla _ (svet_s 2 1) 2 1 1 (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Razlaga 3: po Kelvin-Planckovi obliki stroj, ki prejme Q₁ > 0 in hladnemu ne jemlje toplote (Q₂ ≥ 0), odda Q₂ > 0, zato je η < 1.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#izkoristek-pod-ena
besedilo: »Po Kelvin-Planckovi obliki je $Q_2 > 0$ in zato vedno $\eta < 1$.« -/
theorem pod_ena (M : Set (ℝ × ℝ × ℝ)) (hK : Kelvin M) (Q₁ Q₂ : ℝ) (h1 : 0 < Q₁) (h2 : 0 ≤ Q₂) (d : (Q₁, -Q₂, Q₁ - Q₂) ∈ M) :
    0 < Q₂ ∧ (Q₁ - Q₂) / Q₁ < 1 := by
  have p : 0 < Q₂ := by
    refine lt_of_le_of_ne h2 fun e => hK ⟨Q₁, h1, Or.inl ?_⟩
    exact vst d rfl (by rw [← e, neg_zero]) (by rw [← e, sub_zero])
  exact ⟨p, by rw [div_lt_one h1]; linarith⟩
/-- Če obstajata kak hladilnik (vzame a hladnemu, porabi delo b) in kak stroj (odda a hladnemu, da delo b), sta obliki enakovredni.
pomozno -/
theorem obliki {M : Set (ℝ × ℝ × ℝ)} (hS : Svet M) (hH : ∃ a > 0, ∃ b > 0, (-(a + b), a, -b) ∈ M)
    (hE : ∃ a > 0, ∃ b > 0, (a + b, -a, b) ∈ M) : Clausius M ↔ Kelvin M := by
  obtain ⟨a, ha, b, hb, h⟩ := hH
  obtain ⟨c, hc, d, hd, e⟩ := hE
  constructor
  · rintro hC ⟨Q, hQ, k | k⟩
    · have := hS.skupaj _ _ _ _ _ _ k (hS.razteg (Q / b) _ _ _ (by positivity) h)
      exact hC ⟨Q / b * a, by positivity, vst this (by field_simp; ring) (by ring) (by field_simp; ring)⟩
    · have := hS.skupaj _ _ _ _ _ _ k (hS.razteg (Q / b) _ _ _ (by positivity) h)
      exact hC ⟨Q + Q / b * a, by positivity, vst this (by field_simp; ring) (by ring) (by field_simp; ring)⟩
  · rintro hK ⟨Q, hQ, k⟩
    have := hS.skupaj _ _ _ _ _ _ k (hS.razteg (Q / c) _ _ _ (by positivity) e)
    exact hK ⟨Q / c * d, by positivity, Or.inl (vst this (by field_simp; ring) (by field_simp; ring) (by ring))⟩
/-- pomozno -/
theorem okolje_k {M : Set (ℝ × ℝ × ℝ)} {T₁ T₂ : ℝ} (h : Okolje M T₁ T₂) : Kelvin M := by
  obtain ⟨h2, hT, c, c'⟩ := enota h
  exact (obliki h.s ⟨T₂, h2, T₁ - T₂, sub_pos.2 hT, vst c' (by ring) (by ring) rfl⟩ ⟨T₂, h2, T₁ - T₂, sub_pos.2 hT, vst c (by ring) rfl rfl⟩).1 h.c
/-- pomozno -/
theorem ok21 : Okolje (svet 2 1) 2 1 := okolje_p 2 1 one_pos one_lt_two
example := pod_ena _ (okolje_k ok21) 2 1 two_pos zero_le_one (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Razlaga 4: izpeljava za idealni plin.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#carnot-izpeljava
besedilo: »Na izotermah se notranja energija idealnega plina ne spremeni, zato $Q_1 = nRT_1\ln(V_2/V_1)$ in $Q_2 = nRT_2\ln(V_3/V_4)$. Na adiabatah velja $TV^{\kappa-1} = \text{konst.}$: $T_1V_2^{\kappa-1} = T_2V_3^{\kappa-1}$ in $T_1V_1^{\kappa-1} = T_2V_4^{\kappa-1}$. Deljenje enačb da $V_2/V_1 = V_3/V_4$, zato $Q_2/Q_1 = T_2/T_1$ in« -/
theorem carnot_izpeljava (n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂ : ℝ) (h : Carnot n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂) :
    Q₁ = n * R * T₁ * log (V₂ / V₁) ∧ Q₂ = n * R * T₂ * log (V₃ / V₄) ∧ T₁ * V₂ ^ (κ - 1) = T₂ * V₃ ^ (κ - 1) ∧
      T₁ * V₁ ^ (κ - 1) = T₂ * V₄ ^ (κ - 1) ∧ V₂ / V₁ = V₃ / V₄ ∧ Q₂ / Q₁ = T₂ / T₁ := by
  obtain ⟨a, b, c, -, d⟩ := carnot_e h
  exact ⟨a, b, h.adi₂₃, h.adi₄₁, c, d⟩
example := carnot_izpeljava _ _ _ _ _ _ _ _ _ _ (carnot_p 2 1 one_pos one_lt_two)
/-- Razlaga 4: izkoristek Carnotovega cikla.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#carnotov-izkoristek
besedilo: »$$\eta_C = 1 - \frac{T_2}{T_1}.$$« -/
theorem carnotov_izkoristek (n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂ : ℝ) (h : Carnot n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂) :
    (Q₁ - Q₂) / Q₁ = 1 - T₂ / T₁ := by
  obtain ⟨-, -, -, q, d⟩ := carnot_e h
  rw [sub_div, div_self q.ne', d]
example := carnotov_izkoristek _ _ _ _ _ _ _ _ _ _ (carnot_p 2 1 one_pos one_lt_two)
/-- Stroj z večjim izkoristkom od povratnega krši Clausiusovo obliko: stroja z istim delom A' in izkoristkoma x > c > 0.
pomozno -/
theorem krsitev {M : Set (ℝ × ℝ × ℝ)} (hS : Svet M) {A' x c : ℝ} (hA : 0 < A') (hc : 0 < c) (hx : c < x)
    (X : (A' / x, -(A' / x - A'), A') ∈ M) (C : (-(A' / c), A' / c - A', -A') ∈ M) :
    A' / x < A' / c ∧ (-(A' / c - A' / x), A' / c - A' / x, 0) ∈ M ∧ ¬Clausius M := by
  have q : A' / x < A' / c := div_lt_div_of_pos_left hA hc hx
  have g : (-(A' / c - A' / x), A' / c - A' / x, 0) ∈ M := vst (hS.skupaj _ _ _ _ _ _ X C) (by ring) (by ring) (by ring)
  exact ⟨q, g, fun k => k ⟨_, sub_pos.2 q, g⟩⟩
/-- Dva stroja (prejmeta Q > 0, dasta delo > 0), drugi povraten: prvi nima večjega izkoristka.
pomozno -/
theorem primerjava {M : Set (ℝ × ℝ × ℝ)} (hS : Svet M) (hC : Clausius M) {Q₁ Q₂ A P₁ P₂ B : ℝ} (h1 : 0 < Q₁) (hA : 0 < A)
    (X : (Q₁, -Q₂, A) ∈ M) (g1 : 0 < P₁) (hB : 0 < B) (C : Povratna M P₁ (-P₂) B) : A / Q₁ ≤ B / P₁ := by
  by_contra hh; push Not at hh
  have e := hS.energija _ _ _ X
  have e' := hS.energija _ _ _ C.1
  refine (krsitev hS hA (div_pos hB g1) hh (vst X ?_ ?_ rfl) (vst (hS.razteg (A / B) _ _ _ (div_pos hA hB) C.2) ?_ ?_ ?_)).2.2 hC
  · field_simp
  · have : Q₂ = Q₁ - A := by linarith
    rw [this]; field_simp
  · field_simp
  · have : P₂ = P₁ - B := by linarith
    rw [this]; field_simp
  · field_simp

/-- Carnotov izrek: C povraten → η_X ≤ η_C; povratna oba → enaka; z idealnim plinom kot povratnim strojem med T₁ > T₂ je skupna vrednost 1 − T₂/T₁.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#carnotov-izrek
besedilo: »naj stroja X in C delujeta med istima rezervoarjema s temperaturama $T_1 > T_2$. Če je C povraten, potem je $\eta_X \le \eta_C$; če sta povratna oba, je $\eta_X = \eta_C = 1 - T_2/T_1$, ne glede na delovno snov.« -/
theorem carnotov_izrek (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) (h : Okolje M T₁ T₂) (Q₁ Q₂ A P₁ P₂ B : ℝ) (h1 : 0 < Q₁) (hA : 0 < A)
    (X : (Q₁, -Q₂, A) ∈ M) (g1 : 0 < P₁) (hB : 0 < B) (C : Povratna M P₁ (-P₂) B) :
    A / Q₁ ≤ B / P₁ ∧ (Povratna M Q₁ (-Q₂) A → A / Q₁ = B / P₁ ∧ B / P₁ = 1 - T₂ / T₁) := by
  refine ⟨primerjava h.s h.c h1 hA X g1 hB C, fun Y => ?_⟩
  obtain ⟨h2, hT, c⟩ := enota h
  have t1 := h2.trans hT
  have t : (T₁ - T₂) / T₁ = 1 - T₂ / T₁ := by rw [sub_div, div_self t1.ne']
  exact ⟨le_antisymm (primerjava h.s h.c h1 hA X g1 hB C) (primerjava h.s h.c g1 hB C.1 h1 hA Y), by
    rw [← t]; exact le_antisymm (primerjava h.s h.c g1 hB C.1 t1 (sub_pos.2 hT) c) (primerjava h.s h.c t1 (sub_pos.2 hT) c.1 g1 hB C)⟩
/-- pomozno -/
theorem pov21 : Povratna (svet 2 1) 2 (-1) 1 := vst_p (enota ok21).2.2
where
  /-- pomozno -/
  vst_p (h : Povratna (svet 2 1) 2 (-1) (2 - 1)) : Povratna (svet 2 1) 2 (-1) 1 := by norm_num at h ⊢; exact h
example := carnotov_izrek _ 2 1 ok21 2 1 1 2 1 1 two_pos one_pos pov21.1 two_pos one_pos pov21
example := (carnotov_izrek _ 2 1 ok21 2 1 1 2 1 1 two_pos one_pos pov21.1 two_pos one_pos pov21).2 pov21

/-- Dokaz Carnotovega izreka: ηₓ > η_C bi dal Q₁C > Q₁X in napravo, ki brez dela prenese Q₁C − Q₁X > 0 s hladnega na topli rezervoar; velja torej ηₓ ≤ η_C.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#carnotov-izrek-dokaz
besedilo: »Denimo, da je $\eta_X > \eta_C$. Stroja naj v ciklu opravita enako delo $A'$; X prejme toploto $Q_{1X} = A'/\eta_X$, C pa $Q_{1C} = A'/\eta_C > Q_{1X}$. Z delom stroja X poganjamo C obratno, kot hladilnik. Skupna naprava ne prejme dela, toplemu rezervoarju pa odda toploto $Q_{1C} - Q_{1X} > 0$, ki jo po prvem zakonu vzame hladnemu. To krši Clausiusovo obliko, zato $\eta_X \le \eta_C$.« -/
theorem carnotov_dokaz (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (A' x c : ℝ) (hA : 0 < A') (hx : 0 < x) (hc : 0 < c)
    (X : (A' / x, -(A' / x - A'), A') ∈ M) (C : (-(A' / c), A' / c - A', -A') ∈ M) :
    (c < x → 0 < A' / c - A' / x ∧ (-(A' / c - A' / x), A' / c - A' / x, 0) ∈ M ∧ ¬Clausius M) ∧ (Clausius M → x ≤ c) ∧
      A' / (A' / x) = x := by
  refine ⟨fun h => ?_, fun h => ?_, by field_simp⟩
  · obtain ⟨a, b⟩ := krsitev hS hA hc h X C
    exact ⟨sub_pos.2 a, b⟩
  · by_contra hh; push Not at hh
    exact (krsitev hS hA hc hh X C).2.2 h
example := carnotov_dokaz brez brez_s 1 (3 / 4) (1 / 2) one_pos (by norm_num) (by norm_num) (brez_m _ _ _ (by norm_num)) (brez_m _ _ _ (by norm_num))
example := (carnotov_dokaz brez brez_s 1 (3 / 4) (1 / 2) one_pos (by norm_num) (by norm_num) (brez_m _ _ _ (by norm_num)) (brez_m _ _ _ (by norm_num))).1 (by norm_num)
example := (carnotov_dokaz (svet 2 1) (svet_s 2 1) 1 (1 / 2) (1 / 2) one_pos (by norm_num) (by norm_num) (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
  (svet_m _ _ _ _ _ (by norm_num) (by norm_num))).2.1 ok21.c
/-- Premisli: splošno (0 < d < T₂ < T₁) ohlajanje hladnega za d poveča izkoristek bolj kot segrevanje toplega za d; številke za 600 K, 300 K in 100 K.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#ohladiti-ali-segreti
besedilo: »Ohladiti hladnega: $1 - 200/600 \approx 67\,\%$, segreti toplega pa le $1 - 300/700 \approx 57\,\%$. Izkoristek je odvisen od razmerja $T_2/T_1$« -/
theorem ohladiti (T₁ T₂ d : ℝ) (hd : 0 < d) (h : d < T₂) (hT : T₂ < T₁) : 1 - T₂ / (T₁ + d) < 1 - (T₂ - d) / T₁ ∧
    |(1 - 200 / 600 : ℝ) - 0.67| < 0.005 ∧ |(1 - 300 / 700 : ℝ) - 0.57| < 0.005 ∧ (300 - 100 : ℝ) = 200 ∧ (600 + 100 : ℝ) = 700 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num, by norm_num⟩
  have : (T₂ - d) / T₁ < T₂ / (T₁ + d) := by
    rw [div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith
  linarith
example := ohladiti 600 300 100 (by norm_num) (by norm_num) (by norm_num)
/-- Razlaga 5: obrnjeni cikel (−Q₁, Q₂, −A): toplemu odda vsoto odvzete toplote in dela.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-bilanca
besedilo: »stroj z dovedenim delom $A$ črpa toploto $Q_2$ iz hladnega in odda $Q_1 = Q_2 + A$ toplemu rezervoarju.« -/
theorem hladilnik_bilanca (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (Q₁ Q₂ A : ℝ) (h : (-Q₁, Q₂, -A) ∈ M) : Q₁ = Q₂ + A := by
  have := hS.energija _ _ _ h; linarith
example := hladilnik_bilanca _ (svet_s 2 1) 2 1 1 (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Meji za hladilno in grelno število vsake dovoljene naprave z dovedenim delom A > 0.
pomozno -/
theorem stevili {M : Set (ℝ × ℝ × ℝ)} {T₁ T₂ Q₁ Q₂ A : ℝ} (h : Okolje M T₁ T₂) (hA : 0 < A) (d : (-Q₁, Q₂, -A) ∈ M) :
    Q₂ / A ≤ T₂ / (T₁ - T₂) ∧ Q₁ / A ≤ T₁ / (T₁ - T₂) := by
  obtain ⟨h2, hT, -⟩ := enota h
  have h1 := h2.trans hT
  have n := neenakost h d
  have e := hladilnik_bilanca M h.s Q₁ Q₂ A d
  rw [neg_div] at n
  have n : Q₂ / T₂ ≤ Q₁ / T₁ := by linarith
  rw [div_le_div_iff₀ h2 h1] at n
  rw [div_le_div_iff₀ hA (sub_pos.2 hT), div_le_div_iff₀ hA (sub_pos.2 hT)]
  constructor <;> nlinarith
/-- Razlaga 5: največje hladilno število je T₂/(T₁ − T₂) (doseže ga obrnjeni Carnotov cikel).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilno-stevilo
besedilo: »**Hladilno število** hladilnika: $\varepsilon_h = Q_2/A$, največ $\dfrac{T_2}{T_1 - T_2}$.« -/
theorem hladilno_stevilo (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) (h : Okolje M T₁ T₂) :
    IsGreatest {e | ∃ Q₁ Q₂ A, 0 < A ∧ (-Q₁, Q₂, -A) ∈ M ∧ e = Q₂ / A} (T₂ / (T₁ - T₂)) := by
  obtain ⟨-, hT, -, c⟩ := enota h
  refine ⟨⟨T₁, T₂, T₁ - T₂, sub_pos.2 hT, vst c rfl (neg_neg _) rfl, rfl⟩, ?_⟩
  rintro _ ⟨Q₁, Q₂, A, hA, d, rfl⟩
  exact (stevili h hA d).1
example := hladilno_stevilo _ _ _ ok21
/-- Razlaga 5: največje grelno število je T₁/(T₁ − T₂).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#grelno-stevilo
besedilo: »**Grelno število** toplotne črpalke: $\varepsilon_g = Q_1/A$, največ $\dfrac{T_1}{T_1 - T_2}$.« -/
theorem grelno_stevilo (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) (h : Okolje M T₁ T₂) :
    IsGreatest {e | ∃ Q₁ Q₂ A, 0 < A ∧ (-Q₁, Q₂, -A) ∈ M ∧ e = Q₁ / A} (T₁ / (T₁ - T₂)) := by
  obtain ⟨-, hT, -, c⟩ := enota h
  refine ⟨⟨T₁, T₂, T₁ - T₂, sub_pos.2 hT, vst c rfl (neg_neg _) rfl, rfl⟩, ?_⟩
  rintro _ ⟨Q₁, Q₂, A, hA, d, rfl⟩
  exact (stevili h hA d).2
example := grelno_stevilo _ _ _ ok21
/-- Razlaga 5: povratni cikel s Q₂/Q₁ = T₂/T₁ (A = Q₁ − Q₂ > 0); grelno število je za 1 večje od hladilnega in zato vedno večje od 1.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#najvecji-stevili
besedilo: »da povratni (obrnjeni Carnotov) cikel, za katerega velja $Q_2/Q_1 = T_2/T_1$: $\varepsilon_h = \dfrac{Q_2}{Q_1 - Q_2} = \dfrac{T_2}{T_1 - T_2}$ in $\varepsilon_g = \dfrac{Q_1}{A} = \varepsilon_h + 1$. Obe števili sta lahko večji od $1$: z $1\,\mathrm{kJ}$ dela lahko v hišo prečrpamo več kot $1\,\mathrm{kJ}$ toplote.« -/
theorem najvecji (T₁ T₂ Q₁ Q₂ A : ℝ) (h2 : 0 < T₂) (hT : T₂ < T₁) (hQ : 0 < Q₁) (hr : Q₂ / Q₁ = T₂ / T₁) (hA : A = Q₁ - Q₂) :
    Q₂ / A = Q₂ / (Q₁ - Q₂) ∧ Q₂ / (Q₁ - Q₂) = T₂ / (T₁ - T₂) ∧ Q₁ / A = Q₂ / A + 1 ∧ Q₁ / A = T₁ / (T₁ - T₂) ∧ 1 < Q₁ / A ∧
      (T₁ < 2 * T₂ → 1 < Q₂ / A) := by
  have h1 := h2.trans hT
  have e : Q₂ = T₂ / T₁ * Q₁ := by rw [← hr]; field_simp
  have k := sub_pos.2 hT
  have a : A = (T₁ - T₂) * (Q₁ / T₁) := by rw [hA, e]; field_simp
  have q : 0 < Q₁ / T₁ := by positivity
  have x : Q₂ / A = T₂ / (T₁ - T₂) := by rw [a, e]; field_simp
  have y : Q₁ / A = T₁ / (T₁ - T₂) := by rw [a]; field_simp
  refine ⟨by rw [hA], by rw [← hA, x], ?_, y, ?_, fun h => ?_⟩
  · rw [x, y]; field_simp; ring
  · rw [y, one_lt_div k]; linarith
  · rw [x, one_lt_div k]; linarith
example := najvecji 300 280 300 280 20 (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num)
example := (najvecji 300 280 300 280 20 (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num)).2.2.2.2.2 (by norm_num)

/-! ## Entropija -/
/-- Razlaga 6: pri Carnotovem ciklu je vsota prejetih toplot, deljenih s temperaturo, nič.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#carnot-entropija
besedilo: »Pri Carnotovem ciklu iz $Q_2/Q_1 = T_2/T_1$ sledi $Q_1/T_1 - Q_2/T_2 = 0$. Količina »prejeta toplota, deljena s temperaturo« se v povratnem ciklu sešteje v nič.« -/
theorem carnot_entropija (n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂ : ℝ) (h : Carnot n κ T₁ T₂ V₁ V₂ V₃ V₄ Q₁ Q₂) : Q₂ / Q₁ = T₂ / T₁ ∧ Q₁ / T₁ - Q₂ / T₂ = 0 := by
  obtain ⟨-, -, -, q, d⟩ := carnot_e h
  have h2 := h.hT₂
  have h1 := h2.trans h.hT
  refine ⟨d, ?_⟩
  rw [div_eq_div_iff q.ne' h1.ne'] at d
  rw [sub_eq_zero, div_eq_div_iff h1.ne' h2.ne']; linarith
example := carnot_entropija _ _ _ _ _ _ _ _ _ _ (carnot_p 2 1 one_pos one_lt_two)
/-- Razlaga 6: izotermna sprememba (T stalna): toplota priteka s hitrostjo q(s), skupaj Q.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#izotermna-entropija
besedilo: »**izotermna sprememba** (taljenje, izparevanje, izotermno razširjanje): $\Delta S = Q/T$,« -/
theorem izotermna_entropija (q : ℝ → ℝ) (T a b Q : ℝ) (hQ : Q = ∫ s in a..b, q s) : ∫ s in a..b, q s / T = Q / T := by
  rw [intervalIntegral.integral_div, hQ]
example := izotermna_entropija (fun _ => 1) 300 0 1 _ rfl
/-- Razlaga 6: segrevanje z δQ = mc dT (T₁, T₂ > 0), enako za n molov z molsko kapaciteto C.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#segrevanje-entropija
besedilo: »$\delta Q_{\text{rev}} = mc\,\mathrm{d}T$, zato $\Delta S = \int_{T_1}^{T_2}\dfrac{mc\,\mathrm{d}T}{T} = mc\ln\dfrac{T_2}{T_1}$ (oziroma $nC\ln\frac{T_2}{T_1}$),« -/
theorem segrevanje (m c n C T₁ T₂ : ℝ) (h1 : 0 < T₁) (h2 : 0 < T₂) : ∫ T in T₁..T₂, m * c / T = m * c * log (T₂ / T₁) ∧
    ∫ T in T₁..T₂, n * C / T = n * C * log (T₂ / T₁) := ⟨int_ln _ _ _ h1 h2, int_ln _ _ _ h1 h2⟩
example := segrevanje 1 2 3 4 300 400 (by norm_num) (by norm_num)
/-- Razlaga 6, idealni plin: po vsaki gladki povratni poti (T(s), V(s)) s prejeto toploto nC_V T' + p V', p = nRT/V; izid je odvisen le od krajišč.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#plin-entropija
besedilo: »po prvem zakonu je $\delta Q_{\text{rev}} = nC_V\,\mathrm{d}T + p\,\mathrm{d}V$ s $p = nRT/V$; deljenje s $T$ in integriranje da $\Delta S = nC_V\ln\dfrac{T_2}{T_1} + nR\ln\dfrac{V_2}{V_1}$.« -/
theorem plin_entropija (n cV a b : ℝ) (T V T' V' : ℝ → ℝ) (hT : ∀ s ∈ Set.uIcc a b, 0 < T s) (hV : ∀ s ∈ Set.uIcc a b, 0 < V s)
    (dT : ∀ s ∈ Set.uIcc a b, HasDerivAt T (T' s) s) (dV : ∀ s ∈ Set.uIcc a b, HasDerivAt V (V' s) s)
    (cT : ContinuousOn T' (Set.uIcc a b)) (cV' : ContinuousOn V' (Set.uIcc a b)) :
    ∫ s in a..b, (n * cV * T' s + n * R * T s / V s * V' s) / T s = n * cV * log (T b / T a) + n * R * log (V b / V a) := by
  have a1 : a ∈ Set.uIcc a b := Set.left_mem_uIcc
  have b1 : b ∈ Set.uIcc a b := Set.right_mem_uIcc
  have k1 : ContinuousOn T (Set.uIcc a b) := fun s hs => (dT s hs).continuousAt.continuousWithinAt
  have k2 : ContinuousOn V (Set.uIcc a b) := fun s hs => (dV s hs).continuousAt.continuousWithinAt
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun s => n * cV * log (T s) + n * R * log (V s))]
  · rw [log_div (hT b b1).ne' (hT a a1).ne', log_div (hV b b1).ne' (hV a a1).ne']; ring
  · intro s hs
    have h1 := (hT s hs).ne'
    have h2 := (hV s hs).ne'
    refine ((((dT s hs).log h1).const_mul (n * cV)).add (((dV s hs).log h2).const_mul (n * R))).congr_deriv ?_
    field_simp
  · refine ContinuousOn.intervalIntegrable (((continuousOn_const.mul cT).add (((continuousOn_const.mul k1).div k2 ?_).mul cV')).div k1 ?_)
    · exact fun s hs => (hV s hs).ne'
    · exact fun s hs => (hT s hs).ne'
/-- pomozno -/
theorem poz01 (s : ℝ) (hs : s ∈ Set.uIcc (0 : ℝ) 1) : 0 < s + 1 := by
  rw [Set.uIcc_of_le zero_le_one] at hs; linarith [hs.1]
example := plin_entropija 1 20 0 1 (fun s => s + 1) (fun s => s + 1) (fun _ => 1) (fun _ => 1) poz01 poz01
  (fun s _ => (hasDerivAt_id' s).add_const 1) (fun s _ => (hasDerivAt_id' s).add_const 1) continuousOn_const continuousOn_const

/-- Clausiusova neenakost za krog iz poti 1 → 2 (s ∈ [0, 1]) in povratne poti 2 → 1 (s ∈ [1, 2]), kjer sistem prejema toploto s hitrostjo q(s) pri temperaturi T(s):
ΔS = −∫ po povratni poti 2 → 1.
pomozno -/
theorem krog_neenakost (q T : ℝ → ℝ) (dS : ℝ) (i1 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 0 1)
    (i2 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 1 2) (h : ∫ s in (0 : ℝ)..2, q s / T s ≤ 0)
    (hS : dS = -∫ s in (1 : ℝ)..2, q s / T s) : ∫ s in (0 : ℝ)..1, q s / T s ≤ dS := by
  rw [← intervalIntegral.integral_add_adjacent_intervals i1 i2] at h
  linarith
/-- Razlaga 7: izoliran sistem (na poti 1 → 2 je q = 0); ob njej povratna pot nazaj, za krog velja Clausiusova neenakost.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#izoliran-sistem
besedilo: »$$\Delta S_{\text{izol}} \ge 0,$$« -/
theorem izoliran (q T : ℝ → ℝ) (dS : ℝ) (h0 : ∀ s ∈ Set.uIcc (0 : ℝ) 1, q s = 0)
    (i2 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 1 2) (h : ∫ s in (0 : ℝ)..2, q s / T s ≤ 0)
    (hS : dS = -∫ s in (1 : ℝ)..2, q s / T s) : 0 ≤ dS := by
  have e : Set.EqOn (fun s => q s / T s) (fun _ => 0) (Set.uIcc 0 1) := fun s hs => by simp [h0 s hs]
  have i1 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 0 1 :=
    (intervalIntegrable_congr (e.mono Set.uIoc_subset_uIcc)).2 intervalIntegrable_const
  have := krog_neenakost q T dS i1 i2 h hS
  rwa [intervalIntegral.integral_congr e, intervalIntegral.integral_const, smul_zero] at this

/-- Toplota −max(s − 1, 0): na prvi polovici kroga nič, na drugi oddana. -/
noncomputable def qz (s : ℝ) : ℝ := -max (s - 1) 0
/-- pomozno -/
theorem qz_c : Continuous fun s => qz s / 1 := by unfold qz; fun_prop
/-- pomozno -/
theorem qz_0 (s : ℝ) (hs : s ∈ Set.uIcc (0 : ℝ) 1) : qz s = 0 := by
  rw [Set.uIcc_of_le zero_le_one] at hs
  rw [qz, max_eq_right (by linarith [hs.2]), neg_zero]
/-- pomozno -/
theorem qz_n : ∫ s in (0 : ℝ)..2, qz s / 1 ≤ 0 := by
  have : 0 ≤ ∫ s in (0 : ℝ)..2, max (s - 1) 0 := intervalIntegral.integral_nonneg (by norm_num) fun s _ => le_max_right _ _
  simp only [div_one, qz, intervalIntegral.integral_neg]; linarith
example := izoliran qz (fun _ => 1) _ qz_0 (qz_c.intervalIntegrable _ _) qz_n rfl
/-- Razlaga 7: v izoliranem sistemu (sistem dS₁ in okolica dS₂) se entropija dela lahko zmanjša le, če se drugi vsaj za toliko poveča; pri prehodu toplote Q > 0 s
telesa pri T₁ na telo pri T₂ < T₁ skupna entropija naraste.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#prehod-toplote
besedilo: »Pri prehodu toplote $Q$ s telesa pri $T_1$ na telo pri $T_2 < T_1$ je $\Delta S = Q/T_2 - Q/T_1 > 0$« -/
theorem prehod_toplote (Q T₁ T₂ : ℝ) (hQ : 0 < Q) (h2 : 0 < T₂) (hT : T₂ < T₁) :
    (∀ dS₁ dS₂ : ℝ, 0 ≤ dS₁ + dS₂ → dS₁ < 0 → -dS₁ ≤ dS₂) ∧ -(Q / T₁) + Q / T₂ = Q / T₂ - Q / T₁ ∧ 0 < Q / T₂ - Q / T₁ :=
  ⟨fun _ _ h _ => by linarith, by ring, sub_pos.2 (div_lt_div_of_pos_left hQ h2 hT)⟩
example := prehod_toplote 1000 300 280 (by norm_num) (by norm_num) (by norm_num)
example := (prehod_toplote 1000 300 280 (by norm_num) (by norm_num) (by norm_num)).1 (-1) 2 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/
/-- Primer 1, obrazci za dovoljen stroj med T₁ in T₂; rezervoarja izmenjata toploto pri stalni temperaturi, njuna skupna entropija ne pade.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stroj-obrazci
besedilo: »$A' = Q_1 - Q_2$, $\eta = \dfrac{A'}{Q_1}$, $\eta_C = 1 - \dfrac{T_2}{T_1}$, $\Delta S = -\dfrac{Q_1}{T_1} + \dfrac{Q_2}{T_2}$« -/
theorem stroj_obrazci (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ Q₁ Q₂ A' : ℝ) (h : Okolje M T₁ T₂) (hQ : 0 < Q₁) (d : (Q₁, -Q₂, A') ∈ M) :
    A' = Q₁ - Q₂ ∧ A' / Q₁ ≤ 1 - T₂ / T₁ ∧ 0 ≤ -(Q₁ / T₁) + Q₂ / T₂ := by
  have n := neenakost h d
  rw [neg_div] at n
  exact ⟨(meja h hQ d).1, (meja h hQ d).2.2, by linarith⟩
example := stroj_obrazci _ 2 1 2 1 1 ok21 two_pos pov21.1
/-- Primer 1: delo iz prvega zakona za cikel (vrednosti v kJ).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stroj-delo
besedilo: »Delovna snov se po ciklu vrne v začetno stanje, zato je po prvem zakonu delo razlika toplot: $A' = 2{,}0\,\mathrm{kJ} - 1{,}4\,\mathrm{kJ} = 0{,}60\,\mathrm{kJ}$.« -/
theorem stroj_delo (W A' : ℝ) (h : W - W = (2.0 - 1.4) - A') : A' = 2.0 - 1.4 ∧ A' = 0.60 := by
  have : A' = 2.0 - 1.4 := by linarith
  exact ⟨this, by rw [this]; norm_num⟩
example := stroj_delo 5 0.6 (by norm_num)
/-- Primer 1: izkoristek.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stroj-izkoristek
besedilo: »Izkoristek je delež prejete toplote, ki postane delo: $\eta = 0{,}60/2{,}0 = 0{,}30 = 30\,\%$.« -/
theorem stroj_izkoristek (W A' : ℝ) (h : W - W = (2.0 - 1.4) - A') : A' / 2.0 = 0.60 / 2.0 ∧ A' / 2.0 = 0.30 ∧ (0.30 : ℝ) = 30 / 100 := by
  rw [(stroj_delo W A' h).2]; norm_num
example := stroj_izkoristek 5 0.6 (by norm_num)
/-- Primer 1: Carnotov izkoristek 0,50; stroj je pod mejo, zato ni povraten (povraten bi ga imel natanko 0,50).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stroj-carnot
besedilo: »$\eta_C = 1 - 300/600 = 0{,}50 = 50\,\%$. Stroj torej ne krši drugega zakona, je pa nepovraten.« -/
theorem stroj_carnot (M : Set (ℝ × ℝ × ℝ)) (h : Okolje M 600 300) : (1 - 300 / 600 : ℝ) = 0.50 ∧ (0.50 : ℝ) = 50 / 100 ∧
    (0.30 : ℝ) < 1 - 300 / 600 ∧ ¬Povratna M 2.0 (-1.4) 0.60 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun p => ?_⟩
  obtain ⟨h2, hT, c⟩ := enota h
  have := ((carnotov_izrek M 600 300 h 2.0 1.4 0.60 600 300 (600 - 300) (by norm_num) (by norm_num) p.1 (by norm_num) (by norm_num) c).2 p).1
  norm_num at this
example := stroj_carnot _ (okolje_p 600 300 (by norm_num) (by norm_num))
/-- Primer 1: entropiji, ki ju izgubi topli in pridobi hladni rezervoar (izotermno Q/T).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stroj-rezervoarja
besedilo: »Topli rezervoar izgubi entropijo $2000\,\mathrm{J}/600\,\mathrm{K} \approx 3{,}33\,\mathrm{J/K}$, hladni jo pridobi $1400\,\mathrm{J}/300\,\mathrm{K} \approx 4{,}67\,\mathrm{J/K}$« -/
theorem stroj_rezervoarja : |(2000 / 600 : ℝ) - 3.33| < 0.005 ∧ |(1400 / 300 : ℝ) - 4.67| < 0.005 := by norm_num [abs_lt]
/-- Primer 1: skupna sprememba entropije; toploti sta podatka v kJ (natančna vrednost 4/3, zato 1,33, čeprav vsota zaokroženih da 1,34).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stroj-entropija
besedilo: »$\Delta S = -3{,}33\,\mathrm{J/K} + 4{,}67\,\mathrm{J/K} \approx +1{,}33\,\mathrm{J/K}$ (računano z nezaokroženima vrednostma).« -/
theorem stroj_entropija (Q₁ Q₂ dS : ℝ) (h1 : Q₁ = 2.0 * 1000) (h2 : Q₂ = 1.4 * 1000) (h : dS = -(Q₁ / 600) + Q₂ / 300) :
    dS = 4 / 3 ∧ |dS - 1.33| < 0.005 ∧ |(-3.33 + 4.67 : ℝ) - 1.33| < 0.015 := by
  have e : dS = 4 / 3 := by rw [h, h1, h2]; norm_num
  rw [e]; norm_num [abs_lt]
example := stroj_entropija _ _ _ rfl rfl rfl
/-- Meji za naravni logaritem s tremi členi vrste za artanh, x = (y − 1)/(y + 1).
pomozno -/
theorem ln_meja (y x lo hi : ℝ) (hy : 1 ≤ y) (hx : x = (y - 1) / (y + 1)) (a : lo < 2 * (x + x ^ 3 / 3 + x ^ 5 / 5))
    (b : 2 * (x + x ^ 3 / 3 + x ^ 5 / 5 + x ^ 7 / (1 - x ^ 2)) < hi) : lo < log y ∧ log y < hi := by
  have p : 0 < y + 1 := by linarith
  have x0 : 0 ≤ x := by rw [hx]; exact div_nonneg (by linarith) p.le
  have x1 : x < 1 := by rw [hx, div_lt_one p]; linarith
  have e : (1 + x) / (1 - x) = y := by
    have h1 : 1 - x ≠ 0 := by linarith
    rw [div_eq_iff h1, hx]; field_simp; ring
  have l := sum_range_le_log_div x0 x1 3
  have u := log_div_le_sum_range_add x0 x1 3
  rw [e] at l u
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at l u
  norm_num at l u
  constructor <;> linarith
/-- pomozno -/
theorem lnA : 0.070663 < log (293.15 / 273.15) ∧ log (293.15 / 273.15) < 0.070664 :=
  ln_meja _ _ _ _ (by norm_num) rfl (by norm_num) (by norm_num)
/-- Primer 2, obrazca: taljenje pri stalni T₀ in segrevanje od T₀ do T₂.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#led-obrazca
besedilo: »Taljenje (izotermno): $\Delta S_1 = \dfrac{mq_t}{T_0}$. Segrevanje: $\Delta S_2 = mc\ln\dfrac{T_2}{T_0}$.« -/
theorem led_obrazca (q : ℝ → ℝ) (m qt c T₀ T₂ : ℝ) (h0 : 0 < T₀) (h2 : 0 < T₂) (hq : ∫ s in (0 : ℝ)..1, q s = m * qt) :
    ∫ s in (0 : ℝ)..1, q s / T₀ = m * qt / T₀ ∧ ∫ T in T₀..T₂, m * c / T = m * c * log (T₂ / T₀) :=
  ⟨izotermna_entropija q T₀ 0 1 _ hq.symm, int_ln _ _ _ h0 h2⟩
example := led_obrazca (fun _ => 2 * 3) 2 3 4 273 293 (by norm_num) (by norm_num) (by simp)
/-- Primer 2: toplota za taljenje (kJ).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#led-toplota
besedilo: »Toplota za taljenje: $Q_1 = 0{,}50\,\mathrm{kg} \cdot 334\,\mathrm{kJ/kg} = 167\,\mathrm{kJ}$.« -/
theorem led_toplota : (0.50 * 334 : ℝ) = 167 := by norm_num
/-- Primer 2: entropija pri taljenju pol kilograma ledu pri 273,15 K.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#led-taljenje
besedilo: »$\Delta S_1 = 167\,000\,\mathrm{J}/273{,}15\,\mathrm{K} \approx 611\,\mathrm{J/K}$.« -/
theorem led_taljenje : 0.50 * (334 * 1000) / 273.15 = (167000 / 273.15 : ℝ) ∧ |(167000 / 273.15 : ℝ) - 611| < 0.5 := by norm_num [abs_lt]
/-- Primer 2: entropija pri segrevanju vode do 293,15 K.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#led-segrevanje
besedilo: »$\Delta S_2 = 0{,}50 \cdot 4186 \cdot \ln(293{,}15/273{,}15)\,\mathrm{J/K} = 2093 \cdot 0{,}0707\,\mathrm{J/K} \approx 148\,\mathrm{J/K}$.« -/
theorem led_segrevanje : ∫ T in (273.15 : ℝ)..293.15, 0.50 * 4186 / T = 0.50 * 4186 * log (293.15 / 273.15) ∧ (0.50 * 4186 : ℝ) = 2093 ∧
    |log (293.15 / 273.15) - 0.0707| < 0.00005 ∧ |(2093 * 0.0707 : ℝ) - 148| < 0.5 ∧ |0.50 * 4186 * log (293.15 / 273.15) - 148| < 0.5 := by
  obtain ⟨l, u⟩ := lnA
  refine ⟨int_ln _ _ _ (by norm_num) (by norm_num), by norm_num, ?_, by norm_num [abs_lt], ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- Primer 2: skupna sprememba.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#led-skupaj
besedilo: »$\Delta S = 611\,\mathrm{J/K} + 148\,\mathrm{J/K} \approx 759\,\mathrm{J/K}$.« -/
theorem led_skupaj : (611 + 148 : ℝ) = 759 ∧
    |0.50 * (334 * 1000) / 273.15 + (∫ T in (273.15 : ℝ)..293.15, 0.50 * 4186 / T) - 759| < 0.5 := by
  obtain ⟨l, u⟩ := lnA
  have a : |0.50 * (334 * 1000) / 273.15 - (611.386 : ℝ)| < 0.001 := by norm_num [abs_lt]
  rw [abs_lt] at a
  refine ⟨by norm_num, ?_⟩
  rw [led_segrevanje.1, abs_lt]; constructor <;> linarith [a.1, a.2]
/-- Primer 3, enačba toplotnega ravnovesja in entropija vseh treh delov po povratnih poteh.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-obrazci
besedilo: »$m_1c(T_1 - T_k) = m_2q_t + m_2c(T_k - T_0)$; $\Delta S = m_1c\ln\dfrac{T_k}{T_1} + \dfrac{m_2q_t}{T_0} + m_2c\ln\dfrac{T_k}{T_0}$« -/
theorem mesanje_obrazci (m₁ m₂ c qt T₁ T₀ Tk Qo Qp : ℝ) (h1 : 0 < T₁) (h0 : 0 < T₀) (hk : 0 < Tk) (hQo : Qo = ∫ _ in Tk..T₁, m₁ * c)
    (hQp : Qp = m₂ * qt + ∫ _ in T₀..Tk, m₂ * c) (h : Qo = Qp) : m₁ * c * (T₁ - Tk) = m₂ * qt + m₂ * c * (Tk - T₀) ∧
      (∫ T in T₁..Tk, m₁ * c / T) + m₂ * qt / T₀ + ∫ T in T₀..Tk, m₂ * c / T =
        m₁ * c * log (Tk / T₁) + m₂ * qt / T₀ + m₂ * c * log (Tk / T₀) := by
  rw [hQo, hQp, intervalIntegral.integral_const, intervalIntegral.integral_const, smul_eq_mul, smul_eq_mul] at h
  exact ⟨by linarith, by rw [int_ln _ _ _ h1 hk, int_ln _ _ _ h0 hk]⟩
example := mesanje_obrazci 1 1 1 10 310 270 285 _ _ (by norm_num) (by norm_num) (by norm_num) rfl rfl (by norm_num)

/-- Podatki naloge: 1,0 kg vode pri 353,15 K in 0,20 kg ledu pri 273,15 K v izolirani posodi; T_k je končna temperatura. -/
def Mesanje (Tk : ℝ) : Prop := 1.0 * 4186 * (353.15 - Tk) = 0.20 * 334000 + 0.20 * 4186 * (Tk - 273.15)
/-- pomozno -/
theorem mes {Tk : ℝ} (h : Mesanje Tk) : Tk = (4186 * 353.15 - 66800 + 837.2 * 273.15) / (1.20 * 4186) := by
  unfold Mesanje at h; norm_num at h ⊢; linarith
/-- pomozno -/
theorem mes_p : Mesanje ((4186 * 353.15 - 66800 + 837.2 * 273.15) / (1.20 * 4186)) := by unfold Mesanje; norm_num
/-- Primer 3: toplota taljenja je manjša od toplote, ki bi jo voda oddala do 0 °C, zato je T_k > T₀.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-led-se-stali
besedilo: »Za taljenje je treba $m_2q_t = 0{,}20 \cdot 334\,\mathrm{kJ} = 66{,}8\,\mathrm{kJ}$, topla voda pa bi pri ohladitvi na $0\,^\circ\mathrm{C}$ oddala $1{,}0 \cdot 4186 \cdot 80\,\mathrm{J} \approx 335\,\mathrm{kJ}$. Led se stali ves in $T_k > T_0$.« -/
theorem mesanje_led (Tk : ℝ) (h : Mesanje Tk) : (0.20 * 334 : ℝ) = 66.8 ∧ |(1.0 * 4186 * 80 : ℝ) - 335 * 1000| < 0.5 * 1000 ∧
    (0.20 * 334000 : ℝ) < 1.0 * 4186 * (353.15 - 273.15) ∧ 273.15 < Tk := by
  refine ⟨by norm_num, by norm_num [abs_lt], by norm_num, by rw [mes h]; norm_num⟩
example := mesanje_led _ mes_p
/-- Primer 3: končna temperatura, splošno in v številkah.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-temperatura
besedilo: »Iz enačbe toplotnega ravnovesja izrazimo $T_k = \dfrac{m_1cT_1 - m_2q_t + m_2cT_0}{(m_1 + m_2)c}$ in vstavimo: $T_k = \dfrac{4186 \cdot 353{,}15 - 66\,800 + 837{,}2 \cdot 273{,}15}{1{,}20 \cdot 4186}\,\mathrm{K} \approx 326{,}5\,\mathrm{K}$ ($53{,}4\,^\circ\mathrm{C}$).« -/
theorem mesanje_temperatura : (∀ m₁ m₂ c qt T₁ T₀ Tk : ℝ, 0 < m₁ → 0 < m₂ → 0 < c → (m₁ * c * (T₁ - Tk) = m₂ * qt + m₂ * c * (Tk - T₀) ↔
      Tk = (m₁ * c * T₁ - m₂ * qt + m₂ * c * T₀) / ((m₁ + m₂) * c))) ∧ ∀ Tk, Mesanje Tk →
      Tk = (4186 * 353.15 - 66800 + 837.2 * 273.15) / (1.20 * 4186) ∧ |Tk - 326.5| < 0.05 ∧ |Tk - 273.15 - 53.4| < 0.05 := by
  refine ⟨fun m₁ m₂ c qt T₁ T₀ Tk h1 h2 hc => ?_, fun Tk h => ⟨mes h, ?_, ?_⟩⟩
  · rw [eq_div_iff (by positivity)]; constructor <;> intro h <;> linarith
  · rw [mes h]; norm_num [abs_lt]
  · rw [mes h]; norm_num [abs_lt]
example := mesanje_temperatura.1 1 1 1 10 310 270 285 one_pos one_pos one_pos
example := mesanje_temperatura.2 _ mes_p
/-- pomozno -/
theorem lnB {Tk : ℝ} (h : |Tk - 326.519| < 0.0011) : -0.078409 < log (Tk / 353.15) ∧ log (Tk / 353.15) < -0.078398 ∧
    0.178460 < log (Tk / 273.15) ∧ log (Tk / 273.15) < 0.178476 := by
  rw [abs_lt] at h
  have p : 0 < Tk := by linarith [h.1]
  have m : ∀ a b c : ℝ, 0 < a → a < b → 0 < c → log (a / c) < log (b / c) := fun a b c ha hab hc => log_lt_log (by positivity) (by gcongr)
  have a := ln_meja (353.15 / 326.5178) _ 0.0783985 0.078409 (by norm_num) rfl (by norm_num) (by norm_num)
  have b := ln_meja (353.15 / 326.5202) _ 0.078398 0.078409 (by norm_num) rfl (by norm_num) (by norm_num)
  have c := ln_meja (326.5178 / 273.15) _ 0.178460 0.178476 (by norm_num) rfl (by norm_num) (by norm_num)
  have d := ln_meja (326.5202 / 273.15) _ 0.178460 0.178476 (by norm_num) rfl (by norm_num) (by norm_num)
  have a' := m 326.5178 Tk 353.15 (by norm_num) (by linarith [h.1]) (by norm_num)
  have b' := m Tk 326.5202 353.15 p (by linarith [h.2]) (by norm_num)
  have c' := m 326.5178 Tk 273.15 (by norm_num) (by linarith [h.1]) (by norm_num)
  have d' := m Tk 326.5202 273.15 p (by linarith [h.2]) (by norm_num)
  rw [← inv_div 353.15 326.5178, log_inv] at a'
  rw [← inv_div 353.15 326.5202, log_inv] at b'
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith [a.1, a.2, b.1, b.2, c.1, c.2, d.1, d.2]
/-- pomozno -/
theorem mes_b {Tk : ℝ} (h : Mesanje Tk) : |Tk - 326.519| < 0.0011 := by rw [mes h]; norm_num [abs_lt]
/-- Ožji meji za logaritma pri natančni T_k.
pomozno -/
theorem lnC {Tk : ℝ} (h : Mesanje Tk) : -0.0784069 < log (Tk / 353.15) ∧ log (Tk / 353.15) < -0.0784065 ∧ 0.1784648 < log (Tk / 273.15) ∧ log (Tk / 273.15) < 0.1784654 := by
  have a := ln_meja (353.15 / Tk) _ 0.0784065 0.0784069 (by rw [mes h]; norm_num) rfl (by rw [mes h]; norm_num) (by rw [mes h]; norm_num)
  have b := ln_meja (Tk / 273.15) _ 0.1784648 0.1784654 (by rw [mes h]; norm_num) rfl (by rw [mes h]; norm_num) (by rw [mes h]; norm_num)
  rw [← inv_div Tk 353.15, log_inv] at a
  exact ⟨by linarith [a.2], by linarith [a.1], b.1, b.2⟩
/-- Primer 3: topla voda se ohladi (z zaokroženo in z natančno T_k).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-voda
besedilo: »$\Delta S_1 = 4186 \cdot \ln(326{,}52/353{,}15)\,\mathrm{J/K} \approx -328{,}2\,\mathrm{J/K}$.« -/
theorem mesanje_voda (Tk : ℝ) (h : Mesanje Tk) : ∫ T in (353.15 : ℝ)..Tk, 1.0 * 4186 / T = 1.0 * 4186 * log (Tk / 353.15) ∧
    |4186 * log (326.52 / 353.15) - (-328.2)| < 0.05 ∧ |1.0 * 4186 * log (Tk / 353.15) - (-328.2)| < 0.05 := by
  obtain ⟨a, b, -⟩ := lnB (Tk := 326.52) (by norm_num [abs_lt])
  obtain ⟨a', b', -⟩ := lnB (mes_b h)
  refine ⟨int_ln _ _ _ (by norm_num) (by rw [mes h]; norm_num), ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := mesanje_voda _ mes_p
/-- Primer 3: taljenje.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-taljenje
besedilo: »Taljenje poteka pri stalni $T_0$: $\Delta S_2 = 66\,800\,\mathrm{J}/273{,}15\,\mathrm{K} \approx 244{,}6\,\mathrm{J/K}$.« -/
theorem mesanje_taljenje : (0.20 * 334000 / 273.15 : ℝ) = 66800 / 273.15 ∧ |(66800 / 273.15 : ℝ) - 244.6| < 0.05 := by norm_num [abs_lt]
/-- Primer 3: staljena voda se segreje.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-staljena
besedilo: »$\Delta S_3 = 0{,}20 \cdot 4186 \cdot \ln(326{,}52/273{,}15)\,\mathrm{J/K} \approx 149{,}4\,\mathrm{J/K}$.« -/
theorem mesanje_staljena (Tk : ℝ) (h : Mesanje Tk) : ∫ T in (273.15 : ℝ)..Tk, 0.20 * 4186 / T = 0.20 * 4186 * log (Tk / 273.15) ∧
    |0.20 * 4186 * log (326.52 / 273.15) - 149.4| < 0.05 ∧ |0.20 * 4186 * log (Tk / 273.15) - 149.4| < 0.05 := by
  obtain ⟨-, -, a, b⟩ := lnB (Tk := 326.52) (by norm_num [abs_lt])
  obtain ⟨-, -, a', b'⟩ := lnB (mes_b h)
  refine ⟨int_ln _ _ _ (by norm_num) (by rw [mes h]; norm_num), ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := mesanje_staljena _ mes_p
/-- Primer 3: skupna sprememba entropije; led s staljeno vodo pridobi več, kot topla voda izgubi.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-skupaj
besedilo: »Skupaj: $\Delta S = -328{,}2 + 244{,}6 + 149{,}4 \approx +65{,}8\,\mathrm{J/K}$. Led prejema toploto pri nižji temperaturi, kot jo topla voda oddaja, zato njegova entropija naraste bolj, kot entropija vode pade.« -/
theorem mesanje_skupaj (Tk : ℝ) (h : Mesanje Tk) : |(-328.2 + 244.6 + 149.4 : ℝ) - 65.8| < 0.05 ∧
    |1.0 * 4186 * log (Tk / 353.15) + 0.20 * 334000 / 273.15 + 0.20 * 4186 * log (Tk / 273.15) - 65.8| < 0.05 ∧
    -(1.0 * 4186 * log (Tk / 353.15)) < 0.20 * 334000 / 273.15 + 0.20 * 4186 * log (Tk / 273.15) := by
  have a := abs_lt.1 (mesanje_voda Tk h).2.2
  have b := abs_lt.1 (mesanje_staljena Tk h).2.2
  have c : (244.554 : ℝ) < 0.20 * 334000 / 273.15 ∧ (0.20 * 334000 / 273.15 : ℝ) < 244.555 := by norm_num
  refine ⟨by norm_num [abs_lt], ?_, by linarith [a.1, b.1, c.1]⟩
  obtain ⟨a, b, a', b'⟩ := lnC h
  rw [abs_lt]; constructor <;> linarith [c.1, c.2]
example := mesanje_skupaj _ mes_p
/-- Primer 3, odgovor: na cele stopinje in cele J/K; entropija izoliranega sistema je narasla.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#mesanje-odgovor
besedilo: »končna temperatura je približno $53\,^\circ\mathrm{C}$, skupna entropija pa se poveča za približno $66\,\mathrm{J/K}$. Ker je $\Delta S > 0$ v izoliranem sistemu« -/
theorem mesanje_odgovor (Tk : ℝ) (h : Mesanje Tk) : |Tk - 273.15 - 53| < 0.5 ∧
    |1.0 * 4186 * log (Tk / 353.15) + 0.20 * 334000 / 273.15 + 0.20 * 4186 * log (Tk / 273.15) - 66| < 0.5 ∧
    0 < 1.0 * 4186 * log (Tk / 353.15) + 0.20 * 334000 / 273.15 + 0.20 * 4186 * log (Tk / 273.15) := by
  have a := abs_lt.1 (mesanje_skupaj Tk h).2.1
  refine ⟨by rw [mes h]; norm_num [abs_lt], ?_, by linarith [a.1]⟩
  rw [abs_lt]; constructor <;> linarith [a.1, a.2]
example := mesanje_odgovor _ mes_p
/-- Primer 4, obrazec: soba pri T₁ odda Q (prejme −Q), zrak pri T₂ prejme Q, obakrat pri stalni temperaturi.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stena-obrazec
besedilo: »$\Delta S = -\dfrac{Q}{T_1} + \dfrac{Q}{T_2}$« -/
theorem stena_obrazec (q : ℝ → ℝ) (Q T₁ T₂ : ℝ) (hQ : Q = ∫ s in (0 : ℝ)..1, q s) :
    (∫ s in (0 : ℝ)..1, -q s / T₁) + ∫ s in (0 : ℝ)..1, q s / T₂ = -(Q / T₁) + Q / T₂ := by
  rw [izotermna_entropija q T₂ 0 1 Q hQ, izotermna_entropija (fun s => -q s) T₁ 0 1 (-Q) (by rw [intervalIntegral.integral_neg, hQ]), neg_div]
example := stena_obrazec (fun _ => 1000) 1000 293.15 268.15 (by simp)
/-- Primer 4: soba.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stena-soba
besedilo: »$\Delta S_1 = -1000\,\mathrm{J}/293{,}15\,\mathrm{K} \approx -3{,}41\,\mathrm{J/K}$.« -/
theorem stena_soba : |-(1000 / 293.15 : ℝ) - (-3.41)| < 0.005 := by norm_num [abs_lt]
/-- Primer 4: zunanji zrak, vsota in njen predznak za vsak prehod Q > 0 s toplejšega na hladnejše.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#stena-izid
besedilo: »$\Delta S_2 = 1000\,\mathrm{J}/268{,}15\,\mathrm{K} \approx 3{,}73\,\mathrm{J/K}$, skupaj $\Delta S \approx -3{,}41 + 3{,}73 = +0{,}32\,\mathrm{J/K}$. Skupna entropija naraste, ker zunanji zrak toploto prejme pri nižji temperaturi« -/
theorem stena_izid : |(1000 / 268.15 : ℝ) - 3.73| < 0.005 ∧ (-3.41 + 3.73 : ℝ) = 0.32 ∧ |(-(1000 / 293.15) + 1000 / 268.15 : ℝ) - 0.32| < 0.005 ∧
    ∀ Q T₁ T₂ : ℝ, 0 < Q → 0 < T₂ → T₂ < T₁ → 0 < -(Q / T₁) + Q / T₂ := by
  refine ⟨by norm_num [abs_lt], by norm_num, by norm_num [abs_lt], fun Q T₁ T₂ hQ h2 hT => ?_⟩
  have := (prehod_toplote Q T₁ T₂ hQ h2 hT).2; linarith [this.1, this.2]
example := stena_izid.2.2.2 1000 293.15 268.15 (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake -/
/-- Napaka: s stopinjami Celzija bi dobili 80 % namesto okoli 21 %.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#napaka-celzij
besedilo: »Med $100\,^\circ\mathrm{C}$ in $20\,^\circ\mathrm{C}$ je $\eta_C = 1 - 293/373 \approx 21\,\%$, ne $80\,\%$.« -/
theorem napaka_celzij : |(1 - 293 / 373 : ℝ) - 0.21| < 0.005 ∧ (1 - 20 / 100 : ℝ) = 0.80 ∧ (1 - 293 / 373 : ℝ) ≠ 0.80 ∧
    (100 + 273 : ℝ) = 373 ∧ (20 + 273 : ℝ) = 293 := by norm_num [abs_lt]
/-- Napaka: pri T₂ > 0 je izkoristek vsakega stroja pod 1; 1 − T₂/T₁ = 1 le za T₂ = 0.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#napaka-sto-odstotkov
besedilo: »Tudi idealen stroj mora del toplote oddati hladnemu rezervoarju; $\eta = 1$ bi zahteval $T_2 = 0\,\mathrm{K}$.« -/
theorem napaka_sto (T₁ T₂ : ℝ) (h1 : 0 < T₁) : (1 - T₂ / T₁ = 1 ↔ T₂ = 0) ∧
    ∀ M : Set (ℝ × ℝ × ℝ), Okolje M T₁ T₂ → ∀ Q₁ Q₂ A, 0 < Q₁ → (Q₁, -Q₂, A) ∈ M → 0 < Q₂ ∧ A / Q₁ < 1 := by
  refine ⟨by rw [sub_eq_self, div_eq_zero_iff]; simp [h1.ne'], fun M h Q₁ Q₂ A hQ d => ?_⟩
  obtain ⟨h2, -⟩ := enota h
  have m := meja h hQ d
  have p : 0 < T₂ / T₁ := by positivity
  have q : 0 < Q₂ / Q₁ := by linarith [m.2.1, m.2.2]
  exact ⟨(div_pos_iff_of_pos_right hQ).1 q, by linarith [m.2.2]⟩
example := napaka_sto 2 1 two_pos
example := (napaka_sto 2 1 two_pos).2 _ ok21 2 1 1 two_pos pov21.1
/-- Napaka: pri segrevanju (T₁ ≠ T₂) je ΔS = mc ln(T₂/T₁) in ne Q/T₂ ali Q/T₁ s Q = mc(T₂ − T₁).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#napaka-delitev
besedilo: »Pri segrevanju je treba integrirati: $\Delta S = mc\ln(T_2/T_1)$.« -/
theorem napaka_delitev (m c T₁ T₂ : ℝ) (hm : 0 < m) (hc : 0 < c) (h1 : 0 < T₁) (hT : T₁ < T₂) :
    ∫ T in T₁..T₂, m * c / T = m * c * log (T₂ / T₁) ∧ m * c * (T₂ - T₁) / T₂ < m * c * log (T₂ / T₁) ∧
      m * c * log (T₂ / T₁) < m * c * (T₂ - T₁) / T₁ := by
  have h2 := h1.trans hT
  have k : 0 < m * c := by positivity
  have r : 1 < T₂ / T₁ := (one_lt_div h1).2 hT
  refine ⟨int_ln _ _ _ h1 h2, ?_, ?_⟩ <;> rw [mul_div_assoc] <;> refine mul_lt_mul_of_pos_left ?_ k
  · have a := log_lt_sub_one_of_pos (show 0 < T₁ / T₂ by positivity) (by rw [Ne, div_eq_one_iff_eq h2.ne']; exact hT.ne)
    rw [← inv_div T₂ T₁, log_inv, inv_div] at a
    rw [sub_div, div_self h2.ne']; linarith
  · have a := log_lt_sub_one_of_pos (show 0 < T₂ / T₁ by positivity) r.ne'
    rw [sub_div, div_self h1.ne']; linarith
example := napaka_delitev 1 4186 273 293 one_pos (by norm_num) (by norm_num) (by norm_num)
/-- Napaka: prosta ekspanzija (dejanska toplota 0, T stalna) od V₁ do V₂ > V₁: po povratni izotermi, ki prejme ∫p dV, je ΔS > 0.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#napaka-ekspanzija
besedilo: »Pri prosti ekspanziji plina je $Q = 0$, entropija pa vseeno naraste; $\Delta S$ izračunaš po zamišljeni povratni poti (izotermno razširjanje).« -/
theorem napaka_ekspanzija (n T V₁ V₂ : ℝ) (hn : 0 < n) (hT : 0 < T) (h1 : 0 < V₁) (hV : V₁ < V₂) :
    (∫ V in V₁..V₂, n * R * T / V) / T = n * R * log (V₂ / V₁) ∧ 0 / T < (∫ V in V₁..V₂, n * R * T / V) / T := by
  have hR := R_poz
  have e : (∫ V in V₁..V₂, n * R * T / V) / T = n * R * log (V₂ / V₁) := by rw [int_ln _ _ _ h1 (h1.trans hV)]; field_simp
  have := log_pos ((one_lt_div h1).2 hV)
  exact ⟨e, by rw [e, zero_div]; positivity⟩
example := napaka_ekspanzija 1 300 1 2 one_pos (by norm_num) one_pos (by norm_num)

/-! ## Povzetek -/
/-- Povzetek: stroj.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#povzetek-stroj
besedilo: »Toplotni stroj: $A' = Q_1 - Q_2$, $\eta = 1 - Q_2/Q_1 \le \eta_C = 1 - T_2/T_1$.« -/
theorem povzetek_stroj (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ Q₁ Q₂ A' : ℝ) (h : Okolje M T₁ T₂) (hQ : 0 < Q₁) (d : (Q₁, -Q₂, A') ∈ M) :
    A' = Q₁ - Q₂ ∧ A' / Q₁ = 1 - Q₂ / Q₁ ∧ 1 - Q₂ / Q₁ ≤ 1 - T₂ / T₁ := by
  obtain ⟨a, b, c⟩ := meja h hQ d
  exact ⟨a, b, by rw [← b]; exact c⟩
example := povzetek_stroj _ 2 1 2 1 1 ok21 two_pos pov21.1
/-- Povzetek: hladilnik in toplotna črpalka.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#povzetek-hladilnik
besedilo: »Hladilnik $\varepsilon_h = Q_2/A \le T_2/(T_1 - T_2)$; toplotna črpalka $\varepsilon_g = Q_1/A \le T_1/(T_1 - T_2)$.« -/
theorem povzetek_hladilnik (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ Q₁ Q₂ A : ℝ) (h : Okolje M T₁ T₂) (hA : 0 < A) (d : (-Q₁, Q₂, -A) ∈ M) :
    Q₂ / A ≤ T₂ / (T₁ - T₂) ∧ Q₁ / A ≤ T₁ / (T₁ - T₂) := stevili h hA d
example := povzetek_hladilnik _ 2 1 2 1 1 ok21 one_pos (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Povzetek: entropija izotermno in pri segrevanju; za idealni plin sta po dveh gladkih poteh z istima krajiščema integrala enaka.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#povzetek-entropija
besedilo: »Entropija: $\Delta S = \int\delta Q_{\text{rev}}/T$; izotermno $Q/T$, segrevanje $mc\ln(T_2/T_1)$; funkcija stanja.« -/
theorem povzetek_entropija : (∀ (q : ℝ → ℝ) (T a b Q : ℝ), Q = ∫ s in a..b, q s → ∫ s in a..b, q s / T = Q / T) ∧
    (∀ m c T₁ T₂ : ℝ, 0 < T₁ → 0 < T₂ → ∫ T in T₁..T₂, m * c / T = m * c * log (T₂ / T₁)) ∧
    ∀ (n cV : ℝ) (T V U W : ℝ → ℝ), ContDiff ℝ 1 T → ContDiff ℝ 1 V → ContDiff ℝ 1 U → ContDiff ℝ 1 W → (∀ s, 0 < T s) → (∀ s, 0 < V s) →
      (∀ s, 0 < U s) → (∀ s, 0 < W s) → T 0 = U 0 → T 1 = U 1 → V 0 = W 0 → V 1 = W 1 →
      ∫ s in (0 : ℝ)..1, (n * cV * deriv T s + n * R * T s / V s * deriv V s) / T s =
        ∫ s in (0 : ℝ)..1, (n * cV * deriv U s + n * R * U s / W s * deriv W s) / U s := by
  refine ⟨izotermna_entropija, fun m c T₁ T₂ => int_ln _ _ _, fun n cV T V U W a b c d a' b' c' d' e1 e2 e3 e4 => ?_⟩
  have k : ∀ T V : ℝ → ℝ, ContDiff ℝ 1 T → ContDiff ℝ 1 V → (∀ s, 0 < T s) → (∀ s, 0 < V s) →
      ∫ s in (0 : ℝ)..1, (n * cV * deriv T s + n * R * T s / V s * deriv V s) / T s = n * cV * log (T 1 / T 0) + n * R * log (V 1 / V 0) :=
    fun T V h1 h2 p1 p2 => plin_entropija n cV 0 1 T V _ _ (fun s _ => p1 s) (fun s _ => p2 s)
      (fun s _ => (h1.differentiable one_ne_zero s).hasDerivAt) (fun s _ => (h2.differentiable one_ne_zero s).hasDerivAt)
      (h1.continuous_deriv le_rfl).continuousOn (h2.continuous_deriv le_rfl).continuousOn
  rw [k T V a b a' b', k U W c d c' d', e1, e2, e3, e4]
example := povzetek_entropija.1 (fun _ => 1) 300 0 1 _ rfl
example := povzetek_entropija.2.1 1 4186 273 293 (by norm_num) (by norm_num)
example := povzetek_entropija.2.2 1 20 (fun s => exp s) (fun s => exp s) (fun s => exp s) (fun s => exp s) contDiff_exp contDiff_exp contDiff_exp
  contDiff_exp exp_pos exp_pos exp_pos exp_pos rfl rfl rfl rfl

/-! ## Naloga 1: povratni stroj med dvema telesoma -/
/-- pomozno -/
theorem tk : (√(353.15 * 293.15)) ^ 2 = (353.15 * 293.15 : ℝ) := sq_sqrt (by norm_num)
/-- pomozno -/
theorem tk_m : 321.7544 < √(353.15 * 293.15 : ℝ) ∧ √(353.15 * 293.15 : ℝ) < 321.7545 :=
  ⟨(lt_sqrt (by norm_num)).2 (by norm_num), (sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- Naloga 1: začetni in končni Carnotov izkoristek med telesoma.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-izkoristek
besedilo: »Carnotovega izkoristka ne smemo uporabiti naravnost, ker se temperaturi teles med delovanjem spreminjata (na začetku je $\eta_C = 1 - 293{,}15/353{,}15 \approx 17\,\%$, na koncu nič).« -/
theorem telesi_izkoristek : |(1 - 293.15 / 353.15 : ℝ) - 0.17| < 0.005 ∧ ∀ T : ℝ, 0 < T → 1 - T / T = 0 :=
  ⟨by norm_num [abs_lt], fun T hT => by rw [div_self hT.ne', sub_self]⟩
example := telesi_izkoristek.2 300 (by norm_num)
/-- Naloga 1: skupna entropija obeh teles se ne spremeni natanko tedaj, ko je T_k² = T₁T₂ (temperature > 0).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-entropija
besedilo: »$mc\ln\dfrac{T_k}{T_1} + mc\ln\dfrac{T_k}{T_2} = 0$, torej $T_k^2 = T_1T_2$.« -/
theorem telesi_entropija (m c T₁ T₂ Tk : ℝ) (hm : 0 < m) (hc : 0 < c) (h1 : 0 < T₁) (h2 : 0 < T₂) (hk : 0 < Tk) :
    (∫ T in T₁..Tk, m * c / T) + (∫ T in T₂..Tk, m * c / T) = m * c * log (Tk / T₁) + m * c * log (Tk / T₂) ∧
    (m * c * log (Tk / T₁) + m * c * log (Tk / T₂) = 0 ↔ Tk ^ 2 = T₁ * T₂) := by
  refine ⟨by rw [int_ln _ _ _ h1 hk, int_ln _ _ _ h2 hk], ?_⟩
  rw [← mul_add, ← log_mul (by positivity) (by positivity), mul_eq_zero_iff_left (by positivity), show Tk / T₁ * (Tk / T₂) = Tk ^ 2 / (T₁ * T₂) by field_simp]
  constructor
  · intro h
    have := eq_one_of_pos_of_log_eq_zero (by positivity) h
    rwa [div_eq_one_iff_eq (by positivity)] at this
  · intro h; rw [h, div_self (by positivity), log_one]
example := telesi_entropija 1 4186 400 100 200 one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
/-- Naloga 1: končna temperatura iz pogoja za entropijo pri 353,15 K in 293,15 K. -/
def Telesi (Tk : ℝ) : Prop := 0 < Tk ∧ 1.0 * 4186 * log (Tk / 353.15) + 1.0 * 4186 * log (Tk / 293.15) = 0
/-- pomozno -/
theorem tel {Tk : ℝ} (h : Telesi Tk) : Tk = √(353.15 * 293.15) := by
  have := (telesi_entropija 1.0 4186 353.15 293.15 Tk (by norm_num) (by norm_num) (by norm_num) (by norm_num) h.1).2.1 h.2
  rw [← this, sqrt_sq h.1.le]
/-- pomozno -/
theorem tel_p : Telesi √(353.15 * 293.15) :=
  ⟨sqrt_pos.2 (by norm_num), (telesi_entropija 1.0 4186 353.15 293.15 _ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (sqrt_pos.2 (by norm_num))).2.2 tk⟩
/-- Naloga 1: končna temperatura.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-temperatura
besedilo: »$T_k = \sqrt{353{,}15 \cdot 293{,}15}\,\mathrm{K} \approx 321{,}75\,\mathrm{K}$ ($48{,}6\,^\circ\mathrm{C}$).« -/
theorem telesi_temperatura (Tk : ℝ) (h : Telesi Tk) : Tk = √(353.15 * 293.15) ∧ |Tk - 321.75| < 0.005 ∧ |Tk - 273.15 - 48.6| < 0.05 := by
  obtain ⟨l, u⟩ := tk_m
  refine ⟨tel h, ?_, ?_⟩ <;> rw [tel h, abs_lt] <;> constructor <;> linarith
example := telesi_temperatura _ tel_p
/-- Naloga 1: toploti (z zaokroženima razlikama in natančno).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-toploti
besedilo: »$Q_1 = mc(T_1 - T_k) = 4186 \cdot 31{,}40\,\mathrm{J} \approx 131{,}4\,\mathrm{kJ}$, hladno prejme $Q_2 = mc(T_k - T_2) = 4186 \cdot 28{,}60\,\mathrm{J} \approx 119{,}7\,\mathrm{kJ}$.« -/
theorem telesi_toploti (Tk : ℝ) (h : Telesi Tk) : |(4186 * 31.40 : ℝ) - 131.4 * 1000| < 0.05 * 1000 ∧ |353.15 - Tk - 31.40| < 0.005 ∧
    |1.0 * 4186 * (353.15 - Tk) - 131.4 * 1000| < 0.05 * 1000 ∧ |(4186 * 28.60 : ℝ) - 119.7 * 1000| < 0.05 * 1000 ∧
    |Tk - 293.15 - 28.60| < 0.005 ∧ |1.0 * 4186 * (Tk - 293.15) - 119.7 * 1000| < 0.05 * 1000 := by
  obtain ⟨l, u⟩ := tk_m
  refine ⟨by norm_num [abs_lt], ?_, ?_, by norm_num [abs_lt], ?_, ?_⟩ <;> rw [tel h, abs_lt] <;> constructor <;> linarith
example := telesi_toploti _ tel_p
/-- Naloga 1: delo je razlika toplot, skupni izkoristek.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-delo
besedilo: »je delo $A' = Q_1 - Q_2 \approx 11{,}7\,\mathrm{kJ}$, skupni izkoristek pa $11{,}7/131{,}4 \approx 8{,}9\,\%$.« -/
theorem telesi_delo (Tk Q₁ Q₂ A W : ℝ) (h : Telesi Tk) (h1 : Q₁ = 1.0 * 4186 * (353.15 - Tk)) (h2 : Q₂ = 1.0 * 4186 * (Tk - 293.15))
    (hA : W - W = (Q₁ - Q₂) - A) : A = Q₁ - Q₂ ∧ |A - 11.7 * 1000| < 0.05 * 1000 ∧ |(11.7 / 131.4 : ℝ) - 0.089| < 0.0005 ∧ |A / Q₁ - 0.089| < 0.0005 := by
  obtain ⟨l, u⟩ := tk_m
  have e : A = Q₁ - Q₂ := by linarith
  have e1 := h1
  rw [tel h] at h1 h2
  have q : 131421 < Q₁ ∧ Q₁ < 131422 := by rw [h1]; constructor <;> linarith
  have a : 11683 < A ∧ A < 11684 := by rw [e, h1, h2]; constructor <;> linarith
  refine ⟨e, ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_lt]; constructor <;> linarith [a.1, a.2]
  · have p : 0 < Q₁ := by linarith [q.1]
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]; constructor <;> linarith [a.1, a.2, q.1, q.2]
example := telesi_delo _ _ _ _ 0 tel_p rfl rfl (by rw [sub_self, sub_self])
/-- Naloga 1: 11,7 kJ je največje delo. Na koncu imata telesi skupno temperaturo T; predpostavka je drugi zakon (skupna entropija teles se ne zmanjša). Delo
mc(T₁ − T) − mc(T − T₂) je tedaj največ mc(T₁ + T₂ − 2√(T₁T₂)); povratni stroj (T = T_k, 48,6 °C) to vrednost doseže.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-najvecje-delo
besedilo: »s povratnim strojem je končna temperatura $48{,}6\,^\circ\mathrm{C}$ in največje delo okoli $11{,}7\,\mathrm{kJ}$« -/
theorem telesi_najvecje_delo : (∀ m c T₁ T₂ T : ℝ, 0 < m → 0 < c → 0 < T₁ → 0 < T₂ → 0 < T → 0 ≤ m * c * log (T / T₁) + m * c * log (T / T₂) →
      m * c * (T₁ - T) - m * c * (T - T₂) = m * c * (T₁ + T₂ - 2 * T) ∧ m * c * (T₁ + T₂ - 2 * T) ≤ m * c * (T₁ + T₂ - 2 * √(T₁ * T₂))) ∧
    ∀ Tk, Telesi Tk → |Tk - 273.15 - 48.6| < 0.05 ∧
      1.0 * 4186 * (353.15 + 293.15 - 2 * Tk) = 1.0 * 4186 * (353.15 + 293.15 - 2 * √(353.15 * 293.15)) ∧
      |1.0 * 4186 * (353.15 + 293.15 - 2 * Tk) - 11.7 * 1000| < 0.05 * 1000 := by
  refine ⟨fun m c T₁ T₂ T hm hc h1 h2 hT h => ⟨by ring, ?_⟩, fun Tk h => ⟨(telesi_temperatura Tk h).2.2, by rw [tel h], ?_⟩⟩
  · have k : 0 < m * c := by positivity
    rw [← mul_add, ← log_mul (by positivity) (by positivity), show T / T₁ * (T / T₂) = T ^ 2 / (T₁ * T₂) by field_simp] at h
    have g := (log_nonneg_iff (by positivity)).1 (nonneg_of_mul_nonneg_right h k)
    rw [one_le_div (by positivity)] at g
    have := (sqrt_le_left hT.le).2 g
    exact mul_le_mul_of_nonneg_left (by linarith) k.le
  · obtain ⟨l, u⟩ := tk_m
    rw [tel h, abs_lt]; constructor <;> linarith
example := telesi_najvecje_delo.1 1 4186 353.15 293.15 353.15 one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by rw [div_self (by norm_num), log_one, mul_zero, zero_add]; exact mul_nonneg (by norm_num) (log_nonneg (by norm_num)))
example := telesi_najvecje_delo.2 _ tel_p
/-- Naloga 1, neposredno mešanje: T iz enačbe oddane in prejete toplote, prirast entropije in razlika notranje energije glede na povratni stroj.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#telesi-mesanje
besedilo: »končna temperatura je $50\,^\circ\mathrm{C}$, entropija pa naraste za $4186 \cdot \ln(323{,}15/353{,}15) + 4186 \cdot \ln(323{,}15/293{,}15) \approx 36{,}2\,\mathrm{J/K}$. Neizkoriščenih $11{,}7\,\mathrm{kJ}$ ostane v vodi kot notranja energija: $2 \cdot 4186 \cdot (323{,}15 - 321{,}75)\,\mathrm{J} \approx 11{,}7\,\mathrm{kJ}$.« -/
theorem telesi_mesanje (T Tk : ℝ) (h : 1.0 * 4186 * (353.15 - T) = 1.0 * 4186 * (T - 293.15)) (hk : Telesi Tk) : T - 273.15 = 50 ∧
    |4186 * log (T / 353.15) + 4186 * log (T / 293.15) - 36.2| < 0.05 ∧ |(2 * 4186 * (323.15 - 321.75) : ℝ) - 11.7 * 1000| < 0.05 * 1000 ∧
    |2 * 4186 * (T - Tk) - 11.7 * 1000| < 0.05 * 1000 := by
  obtain ⟨l, u⟩ := tk_m
  have t : T = 323.15 := by norm_num at h ⊢; linarith
  have m := ln_meja (323.15 ^ 2 / (353.15 * 293.15)) _ 0.0086555 0.0086565 (by norm_num) rfl (by norm_num) (by norm_num)
  have e : log (T / 353.15) + log (T / 293.15) = log (323.15 ^ 2 / (353.15 * 293.15)) := by
    rw [t, ← log_mul (by norm_num) (by norm_num)]; congr 1; norm_num
  refine ⟨by rw [t]; norm_num, ?_, by norm_num [abs_lt], ?_⟩
  · rw [← mul_add, e, abs_lt]; constructor <;> linarith [m.1, m.2]
  · rw [t, tel hk, abs_lt]; constructor <;> linarith
example := telesi_mesanje 323.15 _ (by norm_num) tel_p

/-! ## Naloga 2 -/
/-- Naloga 2: navaden stroj ob napravi D odda hladnemu ravno Q₂ in opravi Q₁ − Q₂.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#naloga-stroj
besedilo: »Ob njej deluje navaden toplotni stroj, ki iz toplega rezervoarja prejme $Q_1$, hladnemu odda ravno $Q_2$ in opravi delo $A' = Q_1 - Q_2$.« -/
theorem naloga_stroj (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (P₁ P₂ B Q₂ : ℝ) (hP : 0 < P₂) (hQ : 0 < Q₂) (h : (P₁, -P₂, B) ∈ M) :
    ∃ Q₁ A', (Q₁, -Q₂, A') ∈ M ∧ A' = Q₁ - Q₂ := by
  have g := vst (hS.razteg (Q₂ / P₂) _ _ _ (by positivity) h) rfl (show _ = -Q₂ by field_simp) rfl
  exact ⟨_, _, g, by have := hS.energija _ _ _ g; linarith⟩
example := naloga_stroj _ (svet_s 2 1) 2 1 1 3 one_pos (by norm_num) pov21.1
/-- Naloga 2: D (prenese Q₂ brez dela) in stroj skupaj: hladni rezervoar brez spremembe, topli izgubi Q₁ − Q₂, vse v delo; Kelvin-Planckova oblika je kršena.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#naloga-krsitev
besedilo: »Hladni rezervoar skupno ne izgubi ne pridobi ničesar, topli izgubi $Q_1 - Q_2$, ta toplota pa se v celoti pretvori v delo. Skupna naprava jemlje toploto enemu rezervoarju in jo v celoti pretvarja v delo, kar krši Kelvin-Planckovo obliko.« -/
theorem naloga_krsitev (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (Q₁ Q₂ : ℝ) (h : Q₂ < Q₁) (D : (-Q₂, Q₂, 0) ∈ M) (S : (Q₁, -Q₂, Q₁ - Q₂) ∈ M) :
    Q₂ + -Q₂ = 0 ∧ (Q₁ - Q₂, 0, Q₁ - Q₂) ∈ M ∧ ¬Kelvin M := by
  have g : (Q₁ - Q₂, 0, Q₁ - Q₂) ∈ M := vst (hS.skupaj _ _ _ _ _ _ D S) (by ring) (by ring) (by ring)
  exact ⟨by ring, g, fun k => k ⟨_, sub_pos.2 h, Or.inl g⟩⟩
example := naloga_krsitev brez brez_s 3 2 (by norm_num) (brez_m _ _ _ (by norm_num)) (brez_m _ _ _ (by norm_num))
/-- Naloga 2: Carnotov izrek (T₁ > T₂): noben stroj nima večjega izkoristka od povratnega, povratna imata enakega.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#naloga-carnotov-izrek
besedilo: »med istima rezervoarjema s temperaturama $T_1 > T_2$ noben stroj nima večjega izkoristka od povratnega, vsi povratni stroji pa imajo enak izkoristek.« -/
theorem naloga_carnot (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) (h : Okolje M T₁ T₂) (P₁ P₂ B : ℝ) (g1 : 0 < P₁) (hB : 0 < B) (C : Povratna M P₁ (-P₂) B) :
    T₂ < T₁ ∧ (∀ Q₁ Q₂ A, 0 < Q₁ → 0 < A → (Q₁, -Q₂, A) ∈ M → A / Q₁ ≤ B / P₁) ∧
      ∀ Q₁ Q₂ A, 0 < Q₁ → 0 < A → Povratna M Q₁ (-Q₂) A → A / Q₁ = B / P₁ :=
  ⟨(enota h).2.1, fun _ _ _ h1 hA X => primerjava h.s h.c h1 hA X g1 hB C,
    fun Q₁ Q₂ A h1 hA X => ((carnotov_izrek M T₁ T₂ h Q₁ Q₂ A P₁ P₂ B h1 hA X.1 g1 hB C).2 X).1⟩
example := naloga_carnot _ 2 1 ok21 2 1 1 two_pos one_pos pov21
example := (naloga_carnot _ 2 1 ok21 2 1 1 two_pos one_pos pov21).2.1 2 1 1 two_pos one_pos pov21.1
example := (naloga_carnot _ 2 1 ok21 2 1 1 two_pos one_pos pov21).2.2 2 1 1 two_pos one_pos pov21
/-- Naloga 2: vsak povratni stroj ima izkoristek 1 − T₂/T₁.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#naloga-vsaka-snov
besedilo: »Ker imajo vsi povratni stroji med istima rezervoarjema enak izkoristek, je ta enak izkoristku Carnotovega cikla z idealnim plinom, $1 - T_2/T_1$, ne glede na snov.« -/
theorem naloga_snov (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) (h : Okolje M T₁ T₂) (Q₁ Q₂ A : ℝ) (h1 : 0 < Q₁) (hA : 0 < A) (X : Povratna M Q₁ (-Q₂) A) :
    A / Q₁ = 1 - T₂ / T₁ := by
  have := (carnotov_izrek M T₁ T₂ h Q₁ Q₂ A Q₁ Q₂ A h1 hA X.1 h1 hA X).2 X
  rw [this.2]
example := naloga_snov _ 2 1 ok21 2 1 1 two_pos one_pos pov21
/-- Naloga 2, odgovor: obliki sta enakovredni (obstajata kak hladilnik in kak stroj), 1 − T₂/T₁ pa je največji izkoristek med dovoljenimi stroji.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#naloga-odgovor
besedilo: »Odgovor: obliki sta enakovredni (iz kršitve vsake sledi kršitev druge), $\eta_C = 1 - T_2/T_1$ pa je univerzalna zgornja meja za vse stroje med danima rezervoarjema.« -/
theorem naloga_odgovor (M : Set (ℝ × ℝ × ℝ)) : (Svet M → (∃ a > 0, ∃ b > 0, (-(a + b), a, -b) ∈ M) → (∃ a > 0, ∃ b > 0, (a + b, -a, b) ∈ M) →
      (Clausius M ↔ Kelvin M)) ∧
    ∀ T₁ T₂, Okolje M T₁ T₂ → IsGreatest {e | ∃ Q₁ Q₂ A, 0 < Q₁ ∧ (Q₁, -Q₂, A) ∈ M ∧ e = A / Q₁} (1 - T₂ / T₁) := by
  refine ⟨fun a b c => obliki a b c, fun T₁ T₂ h => ⟨?_, ?_⟩⟩
  · obtain ⟨h2, hT, c⟩ := enota h
    have h1 := h2.trans hT
    exact ⟨T₁, T₂, T₁ - T₂, h1, c.1, by rw [sub_div, div_self h1.ne']⟩
  · rintro _ ⟨Q₁, Q₂, A, hQ, d, rfl⟩
    exact (meja h hQ d).2.2
example := (naloga_odgovor (svet 2 1)).1 (svet_s 2 1) ⟨1, one_pos, 1, one_pos, svet_m _ _ _ _ _ (by norm_num) (by norm_num)⟩
  ⟨1, one_pos, 1, one_pos, svet_m _ _ _ _ _ (by norm_num) (by norm_num)⟩
example := (naloga_odgovor (svet 2 1)).2 2 1 ok21

/-! ## Drugače -/
/-- Na sliki: stroj odda delo Q₁ − Q₂ in vedno Q₂ > 0; pri hladilniku gre v topli rezervoar Q₂ + A.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#slika-slap
besedilo: »toplota »pade« s toplega rezervoarja $T_1$ na hladnega $T_2$ in spotoma da delo $A' = Q_1 - Q_2$, del $Q_2$ pa mora vedno priteči na spodnji nivo. Pri hladilniku puščice obrnemo: delo $A$ vstopi, $Q_2$ teče iz hladnega rezervoarja, $Q_1 = Q_2 + A$ pa v toplega.« -/
theorem slika_slap (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ : ℝ) (h : Okolje M T₁ T₂) : (∀ Q₁ Q₂ A', 0 < Q₁ → (Q₁, -Q₂, A') ∈ M → A' = Q₁ - Q₂ ∧ 0 < Q₂) ∧
    ∀ Q₁ Q₂ A, (-Q₁, Q₂, -A) ∈ M → Q₁ = Q₂ + A :=
  ⟨fun Q₁ Q₂ A' hQ d => ⟨(meja h hQ d).1, ((napaka_sto T₁ T₂ ((enota h).1.trans (enota h).2.1)).2 M h Q₁ Q₂ A' hQ d).1⟩,
    fun Q₁ Q₂ A d => hladilnik_bilanca M h.s Q₁ Q₂ A d⟩
example := (slika_slap _ 2 1 ok21).1 2 1 1 two_pos pov21.1
example := (slika_slap _ 2 1 ok21).2 2 1 1 (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Uporaba: termoelektrarna med 823 K in 303 K.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#termoelektrarna
besedilo: »Carnotov izkoristek je $1 - 303/823 \approx 63\,\%$« -/
theorem termoelektrarna (M : Set (ℝ × ℝ × ℝ)) (h : Okolje M 823 303) : (∀ Q₁ Q₂ A, 0 < Q₁ → (Q₁, -Q₂, A) ∈ M → A / Q₁ ≤ 1 - 303 / 823) ∧
    |(1 - 303 / 823 : ℝ) - 0.63| < 0.005 := ⟨fun _ _ _ hQ d => (meja h hQ d).2.2, by norm_num [abs_lt]⟩
example := termoelektrarna _ (okolje_p 823 303 (by norm_num) (by norm_num))
example := (termoelektrarna _ (okolje_p 823 303 (by norm_num) (by norm_num))).1 2 1 1 two_pos (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Uporaba: pri stalnih p in T okolica prejme toploto −ΔH, njena entropija se spremeni za −ΔH/T; skupna entropija naraste natanko pri ΔG < 0. Endotermna reakcija
(ΔH > 0) z ΔS > 0 zato poteče natanko nad T = ΔH/ΔS.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#spontanost
besedilo: »Pri stalnih $p$ in $T$ je porast skupne entropije enakovreden pogoju, da se Gibbsova prosta entalpija zmanjša, $\Delta G = \Delta H - T\Delta S < 0$, zato endotermne reakcije z velikim porastom entropije potečejo pri višjih temperaturah.« -/
theorem spontanost (dH dS T : ℝ) (hT : 0 < T) : (0 < dS + -dH / T ↔ dH - T * dS < 0) ∧ (0 < dH → 0 < dS → (dH - T * dS < 0 ↔ dH / dS < T)) := by
  refine ⟨?_, fun _ h2 => ?_⟩
  · rw [show dS + -dH / T = -(dH - T * dS) / T by field_simp; ring, div_pos_iff_of_pos_right hT, neg_pos]
  · rw [div_lt_iff₀ h2, sub_neg]
example := spontanost 100 1 300 (by norm_num)
example := (spontanost 100 1 300 (by norm_num)).2 (by norm_num) one_pos
/-- Uporaba, ločevanje zraka: vsak plin (n = x_i mol) se izotermno razširi z x_iV na V; T·ΔS je delo ločitve pri 298 K.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#locevanje-zraka
besedilo: »Ker se vsak plin pri mešanju izotermno razširi z $x_iV$ na $V$, je to $-RT\sum x_i\ln x_i \approx 1{,}27\,\mathrm{kJ}$« -/
theorem locevanje (V : ℝ) (hV : 0 < V) : (∀ x T : ℝ, 0 < x → ∫ v in (x * V)..V, x * R * T / v = -(R * T * (x * log x))) ∧
    |-(R * 298 * (0.21 * log 0.21 + 0.79 * log 0.79)) - 1.27 * 1000| < 0.005 * 1000 := by
  refine ⟨fun x T hx => ?_, ?_⟩
  · rw [int_ln _ _ _ (by positivity) hV, show V / (x * V) = x⁻¹ by field_simp, log_inv]; ring
  · have a := ln_meja 1.05 _ 0.04879 0.0488 (by norm_num) rfl (by norm_num) (by norm_num)
    have b := ln_meja (1 / 0.79) _ 0.2357 0.23573 (by norm_num) rfl (by norm_num) (by norm_num)
    have e1 : log 0.21 = log 1.05 - log 5 := by rw [← log_div (by norm_num) (by norm_num)]; norm_num
    have e2 : log 0.79 = -log (1 / 0.79) := by rw [one_div, log_inv, neg_neg]
    have h5 := log_five_gt_d9
    have h5' := log_five_lt_d9
    rw [e1, e2, R, abs_lt]; constructor <;> norm_num <;> linarith [a.1, a.2, b.1, b.2]
example := locevanje 1 one_pos
example := (locevanje 1 one_pos).1 0.21 298 (by norm_num)
/-- Korak 1: temperaturi 5 °C in 25 °C.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-kelvini
besedilo: »$T_2 = 278{,}15\,\mathrm{K}$, $T_1 = 298{,}15\,\mathrm{K}$.« -/
theorem hladilnik_kelvini : (5 + 273.15 : ℝ) = 278.15 ∧ (25 + 273.15 : ℝ) = 298.15 := by norm_num
/-- Korak 2: porabljena moč iz hladilnega števila Q₂/P = 3,0 pri 150 W.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-moc
besedilo: »**Porabljena moč:** $P = \dot{Q}_2/\varepsilon_h = 150\,\mathrm{W}/3{,}0 = 50\,\mathrm{W}$.« -/
theorem hladilnik_moc (P : ℝ) (hP : 0 < P) (h : 150 / P = 3.0) : P = 150 / 3.0 ∧ P = 50 := by
  rw [div_eq_iff hP.ne'] at h
  constructor <;> norm_num at h ⊢ <;> linarith
example := hladilnik_moc 50 (by norm_num) (by norm_num)
/-- Korak 3: toplota v kuhinjo; hladilnik jo segreva (odda več, kot odvzame).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-kuhinja
besedilo: »**Toplota v kuhinjo:** $\dot{Q}_1 = \dot{Q}_2 + P = 150\,\mathrm{W} + 50\,\mathrm{W} = 200\,\mathrm{W}$. Hladilnik kuhinjo segreva.« -/
theorem hladilnik_kuhinja (M : Set (ℝ × ℝ × ℝ)) (hS : Svet M) (Q₁ P : ℝ) (hP : 0 < P) (h : 150 / P = 3.0) (d : (-Q₁, 150, -P) ∈ M) :
    Q₁ = 150 + P ∧ Q₁ = 150 + 50 ∧ Q₁ = 200 ∧ 0 < Q₁ - 150 := by
  have e := hladilnik_bilanca M hS _ _ _ d
  have p := (hladilnik_moc P hP h).2
  rw [e, p]; norm_num
example := hladilnik_kuhinja _ (svet_s 298.15 278.15) 200 50 (by norm_num) (by norm_num) (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Korak 4: idealno hladilno število med 278,15 K in 298,15 K.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-idealni
besedilo: »**Idealno hladilno število:** $\varepsilon_{h,C} = 278{,}15/(298{,}15 - 278{,}15) \approx 13{,}9$.« -/
theorem hladilnik_idealni (M : Set (ℝ × ℝ × ℝ)) (h : Okolje M 298.15 278.15) :
    IsGreatest {e | ∃ Q₁ Q₂ A, 0 < A ∧ (-Q₁, Q₂, -A) ∈ M ∧ e = Q₂ / A} (278.15 / (298.15 - 278.15)) ∧ |(278.15 / (298.15 - 278.15) : ℝ) - 13.9| < 0.05 :=
  ⟨hladilno_stevilo M _ _ h, by norm_num [abs_lt]⟩
example := hladilnik_idealni _ (okolje_p 298.15 278.15 (by norm_num) (by norm_num))
/-- Korak 5: najmanjša moč za 150 W odvzete toplote (vsaka dovoljena naprava porabi vsaj toliko).
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-najmanj
besedilo: »**Najmanjša moč:** $P_{\min} = 150\,\mathrm{W}/13{,}9 \approx 10{,}8\,\mathrm{W}$.« -/
theorem hladilnik_najmanj (M : Set (ℝ × ℝ × ℝ)) (h : Okolje M 298.15 278.15) :
    (∀ Q₁ P, 0 < P → (-Q₁, 150, -P) ∈ M → 150 / (278.15 / (298.15 - 278.15)) ≤ P) ∧ |(150 / 13.9 : ℝ) - 10.8| < 0.05 ∧
      |(150 / (278.15 / (298.15 - 278.15)) : ℝ) - 10.8| < 0.05 := by
  refine ⟨fun Q₁ P hP d => ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  have := (stevili h hP d).1
  rw [div_le_iff₀ hP] at this
  rw [div_le_iff₀ (by norm_num)]; linarith
example := hladilnik_najmanj _ (okolje_p 298.15 278.15 (by norm_num) (by norm_num))
example := (hladilnik_najmanj _ (okolje_p 298.15 278.15 (by norm_num) (by norm_num))).1 200 50 (by norm_num) (svet_m _ _ _ _ _ (by norm_num) (by norm_num))
/-- Korak 6: 50 W je skoraj petkrat (4,6-krat) več od najmanjše moči.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#hladilnik-petkrat
besedilo: »resnični hladilnik porabi skoraj petkrat več moči od idealnega« -/
theorem hladilnik_petkrat : |(50 / (150 / (278.15 / (298.15 - 278.15))) : ℝ) - 4.6| < 0.05 ∧ (50 / (150 / (278.15 / (298.15 - 278.15))) : ℝ) < 5 := by
  norm_num [abs_lt]
/-- Bolj natančno: iz neenakosti za krog (nepovratna pot 1 → 2, povratna 2 → 1) sledi neenakost za ΔS.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#clausiusova-neenakost
besedilo: »$$\Delta S = S_2 - S_1 \ge \int_1^2\frac{\delta Q}{T},$$« -/
theorem clausiusova (q T : ℝ → ℝ) (dS : ℝ) (i1 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 0 1)
    (i2 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 1 2) (h : ∫ s in (0 : ℝ)..2, q s / T s ≤ 0)
    (hS : dS = -∫ s in (1 : ℝ)..2, q s / T s) : ∫ s in (0 : ℝ)..1, q s / T s ≤ dS := krog_neenakost q T dS i1 i2 h hS
example := clausiusova qz (fun _ => 1) _ (qz_c.intervalIntegrable _ _) (qz_c.intervalIntegrable _ _) qz_n rfl
/-- Bolj natančno: Clausiusova neenakost za cikel naprave z dvema rezervoarjema, izpeljana iz Clausiusove oblike; pri povratni napravi enačaj.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#clausius-dva-rezervoarja
besedilo: »Za vsak cikel velja $\oint\frac{\delta Q}{T} \le 0$, kjer je $T$ temperatura rezervoarja, s katerim sistem izmenjuje toploto; enačaj velja za povratne cikle« -/
theorem clausius_dva (M : Set (ℝ × ℝ × ℝ)) (T₁ T₂ q₁ q₂ w : ℝ) (h : Okolje M T₁ T₂) (d : (q₁, q₂, w) ∈ M) :
    q₁ / T₁ + q₂ / T₂ ≤ 0 ∧ (Povratna M q₁ q₂ w → q₁ / T₁ + q₂ / T₂ = 0) := by
  refine ⟨neenakost h d, fun p => le_antisymm (neenakost h d) ?_⟩
  have := neenakost h p.2
  rw [neg_div, neg_div] at this; linarith
example := clausius_dva _ 2 1 2 (-1) 1 ok21 pov21.1
example := (clausius_dva _ 2 1 2 (-1) 1 ok21 pov21.1).2 pov21
/-- Bolj natančno: izoliran sistem.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#izoliran-natancno
besedilo: »za izoliran sistem ($\delta Q = 0$) pa $\Delta S \ge 0$.« -/
theorem izoliran_natancno (q T : ℝ → ℝ) (dS : ℝ) (h0 : ∀ s ∈ Set.uIcc (0 : ℝ) 1, q s = 0)
    (i2 : IntervalIntegrable (fun s => q s / T s) MeasureTheory.volume 1 2) (h : ∫ s in (0 : ℝ)..2, q s / T s ≤ 0)
    (hS : dS = -∫ s in (1 : ℝ)..2, q s / T s) : 0 ≤ dS := izoliran q T dS h0 i2 h hS
example := izoliran_natancno qz (fun _ => 1) _ qz_0 (qz_c.intervalIntegrable _ _) qz_n rfl
/-- Bolj natančno: prosta ekspanzija na dvakratno prostornino; ΔS po povratni izotermi in iz S = k_B ln Ω z Ω' = 2^N Ω, kjer je Nk_B = nR.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#prosta-ekspanzija
besedilo: »Pri prosti ekspanziji na dvakratno prostornino je $\Delta S = nR\ln 2$, čeprav je $Q = 0$. Statistično ima vsaka od $N$ molekul dvakrat več prostora, $\Omega$ se poveča za faktor $2^N$ in $\Delta S = Nk_B\ln 2 = nR\ln 2$.« -/
theorem prosta_ekspanzija (n T V Om kB : ℝ) (N : ℕ) (hT : 0 < T) (hV : 0 < V) (hO : 0 < Om) (hN : N * kB = n * R) :
    (∫ v in V..(2 * V), n * R * T / v) / T = n * R * log 2 ∧ kB * log (2 ^ N * Om) - kB * log Om = N * kB * log 2 ∧
      N * kB * log 2 = n * R * log 2 := by
  refine ⟨?_, ?_, by rw [hN]⟩
  · rw [int_ln _ _ _ hV (by positivity), mul_div_cancel_right₀ _ hV.ne']; field_simp
  · rw [log_mul (by positivity) hO.ne', log_pow]; ring
example := prosta_ekspanzija 1 300 1 5 (R / 2) 2 (by norm_num) one_pos (by norm_num) (by push_cast; ring)

/-! ## Preveri se -/
/-- Vprašanje 1, napačna pot 75 %: razmerje T₂/T₁, ne izkoristek.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz1-razmerje
besedilo: »To je razmerje $T_2/T_1$; izkoristek je $1 - T_2/T_1$.« -/
theorem kviz1_razmerje : (300 / 400 : ℝ) = 0.75 ∧ (1 - 300 / 400 : ℝ) ≠ 0.75 ∧ ∀ T₁ T₂ : ℝ, 0 < T₁ → (T₁ - T₂) / T₁ = 1 - T₂ / T₁ :=
  ⟨by norm_num, by norm_num, fun T₁ T₂ h => by rw [sub_div, div_self h.ne']⟩
example := kviz1_razmerje.2.2 400 300 (by norm_num)
/-- Vprašanje 1, napačna pot 33 %: razlika, deljena z nižjo temperaturo.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz1-nizja
besedilo: »Razliko temperatur si delil z nižjo temperaturo $T_2$; deliti jo moraš z višjo, $T_1$.« -/
theorem kviz1_nizja : |((400 - 300) / 300 : ℝ) - 0.33| < 0.005 ∧ ((400 - 300) / 400 : ℝ) = 0.25 ∧ ((400 - 300) / 300 : ℝ) ≠ (400 - 300) / 400 := by
  norm_num [abs_lt]
/-- Vprašanje 1.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz1-izid
besedilo: »$\eta_C = 1 - 300/400 = 0{,}25$. $75\,\%$ je razmerje $T_2/T_1$, $33\,\%$ pa dobiš, če deliš razliko temperatur z nižjo temperaturo.« -/
theorem kviz1_izid (n κ V₁ V₂ V₃ V₄ Q₁ Q₂ : ℝ) (h : Carnot n κ 400 300 V₁ V₂ V₃ V₄ Q₁ Q₂) : (Q₁ - Q₂) / Q₁ = 1 - 300 / 400 ∧ (1 - 300 / 400 : ℝ) = 0.25 ∧
    (300 / 400 : ℝ) = 0.75 ∧ |((400 - 300) / 300 : ℝ) - 0.33| < 0.005 :=
  ⟨carnotov_izkoristek n κ _ _ V₁ V₂ V₃ V₄ Q₁ Q₂ h, by norm_num, by norm_num, by norm_num [abs_lt]⟩
example := kviz1_izid _ _ _ _ _ _ _ _ (carnot_p 400 300 (by norm_num) (by norm_num))
/-- Vprašanje 2, napačna pot 7,8: hladilno število med 308,15 K in 273,15 K je za 1 manjše od grelnega.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz2-hladilno
besedilo: »To je idealno hladilno število $T_2/(T_1 - T_2)$; grelno število ima v števcu višjo temperaturo $T_1$.« -/
theorem kviz2_hladilno : |(273.15 / (308.15 - 273.15) : ℝ) - 7.8| < 0.05 ∧ (308.15 / (308.15 - 273.15) : ℝ) = 273.15 / (308.15 - 273.15) + 1 := by
  norm_num [abs_lt]
/-- Vprašanje 2: največje grelno število med 35 °C in 0 °C.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz2-izid
besedilo: »$\varepsilon_g = T_1/(T_1 - T_2) = 308{,}15/35 \approx 8{,}8$. $7{,}8$ je idealno hladilno število $T_2/(T_1 - T_2)$ za isti temperaturi.« -/
theorem kviz2_izid (M : Set (ℝ × ℝ × ℝ)) (h : Okolje M (35 + 273.15) (0 + 273.15)) :
    IsGreatest {e | ∃ Q₁ Q₂ A, 0 < A ∧ (-Q₁, Q₂, -A) ∈ M ∧ e = Q₁ / A} (308.15 / 35) ∧ |(308.15 / 35 : ℝ) - 8.8| < 0.05 ∧
      |(273.15 / 35 : ℝ) - 7.8| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  have := grelno_stevilo M _ _ h
  rwa [show ((35 + 273.15) / (35 + 273.15 - (0 + 273.15)) : ℝ) = 308.15 / 35 by norm_num] at this
example := kviz2_izid _ (okolje_p (35 + 273.15) (0 + 273.15) (by norm_num) (by norm_num))
/-- Vprašanje 3, napačna pot 0: pri stalni T plin prejme Q = ∫p dV = nRT ln 2, zato je ΔS > 0.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz3-nic
besedilo: »Temperatura je res stalna, a plin pri izotermnem razširjanju prejme toploto $Q = nRT\ln 2$, zato je $\Delta S = Q/T > 0$.« -/
theorem kviz3_nic (n T V Q : ℝ) (hn : 0 < n) (hT : 0 < T) (hV : 0 < V) (hQ : Q = ∫ v in V..(2 * V), n * R * T / v) : Q = n * R * T * log 2 ∧ 0 < Q / T := by
  have hR := R_poz
  have e : Q = n * R * T * log 2 := by rw [hQ, int_ln _ _ _ hV (by positivity), mul_div_cancel_right₀ _ hV.ne']
  have := log_pos (one_lt_two (α := ℝ))
  exact ⟨e, by rw [e]; positivity⟩
example := kviz3_nic 1 300 1 _ one_pos (by norm_num) one_pos rfl
/-- Vprašanje 3, napačna pot 8,31: samo nR brez faktorja ln 2.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz3-brez-logaritma
besedilo: »To je le $nR$; pozabil si na faktor $\ln(V_2/V_1) = \ln 2 \approx 0{,}693$.« -/
theorem kviz3_brez (V : ℝ) (hV : 0 < V) : |1.0 * R - 8.31| < 0.005 ∧ log (2 * V / V) = log 2 ∧ |log 2 - 0.693| < 0.0005 ∧ 1.0 * R * log 2 ≠ 1.0 * R := by
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  refine ⟨by norm_num [R, abs_lt], by rw [mul_div_cancel_right₀ _ hV.ne'], by rw [abs_lt]; constructor <;> linarith, fun h => ?_⟩
  norm_num [R] at h; linarith
example := kviz3_brez 1 one_pos
/-- Vprašanje 3: 1,0 mol, V₂ = 2V₁, ΔS je toplota povratne izoterme, deljena s T.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz3-izid
besedilo: »$\Delta S = nR\ln(V_2/V_1) = 8{,}314 \cdot \ln 2\,\mathrm{J/K} \approx 5{,}76\,\mathrm{J/K}$. Enako velja za prosto ekspanzijo, saj je entropija funkcija stanja.« -/
theorem kviz3_izid (T V₁ V₂ : ℝ) (hT : 0 < T) (h1 : 0 < V₁) (h2 : V₂ = 2 * V₁) :
    (∫ v in V₁..V₂, 1.0 * R * T / v) / T = 1.0 * R * log (V₂ / V₁) ∧ 1.0 * R * log (V₂ / V₁) = 8.314 * log 2 ∧
      |1.0 * R * log (V₂ / V₁) - 5.76| < 0.005 := by
  have a := log_two_gt_d9
  have b := log_two_lt_d9
  have e : 1.0 * R * log (V₂ / V₁) = 8.314 * log 2 := by rw [h2, mul_div_cancel_right₀ _ h1.ne']; norm_num [R]
  refine ⟨by rw [int_ln _ _ _ h1 (by rw [h2]; positivity)]; field_simp, e, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith
example := kviz3_izid 300 1 2 (by norm_num) one_pos (by norm_num)
/-- Vprašanje 4, hladilnik s številom 4 (1 kJ dela, 4 kJ toplote): med 298,15 K in 278,15 K je pod idealnim številom, ki je okoli 14.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz4-hladilnik
besedilo: »Hladilno število $4$ je dovoljeno: drugi zakon zahteva le, da hladilniku dovajamo delo, prečrpana toplota pa je lahko večja od dela (za običajen hladilnik je idealno hladilno število okoli $14$).« -/
theorem kviz4_hladilnik : (4 / 1 : ℝ) = 4 ∧ (4 : ℝ) < 278.15 / (298.15 - 278.15) ∧ |(278.15 / (298.15 - 278.15) : ℝ) - 14| < 0.5 ∧
    (-5, 4, -1) ∈ svet 298.15 278.15 ∧ Clausius (svet 298.15 278.15) :=
  ⟨by norm_num, by norm_num, by norm_num [abs_lt], svet_m _ _ _ _ _ (by norm_num) (by norm_num), svet_c _ _ (by norm_num) (by norm_num)⟩
/-- Vprašanje 4: stroj s 30 % med 600 K in 300 K je pod mejo 50 % in ga Clausiusova oblika dopušča.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz4-stroj
besedilo: »Carnotov izkoristek med tema temperaturama je $50\,\%$; stroj s $30\,\%$ je pod to mejo, torej mogoč.« -/
theorem kviz4_stroj : (1 - 300 / 600 : ℝ) = 0.50 ∧ (0.30 : ℝ) < 0.50 ∧ (100, -70, 30) ∈ svet 600 300 ∧ (30 / 100 : ℝ) = 0.30 ∧ Clausius (svet 600 300) :=
  ⟨by norm_num, by norm_num, svet_m _ _ _ _ _ (by norm_num) (by norm_num), by norm_num, svet_c _ _ (by norm_num) (by norm_num)⟩
/-- Vprašanje 4: naprava, ki toploto Q > 0 enega rezervoarja v celoti pretvori v delo, krši Kelvin-Planckovo obliko; drugi dve napravi sta dovoljeni.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz4-izid
besedilo: »Stroj, ki toploto iz enega samega rezervoarja v celoti pretvarja v delo, krši Kelvin-Planckovo obliko. Hladilno število $4$ in izkoristek $30\,\% < 50\,\%$ sta dovoljena.« -/
theorem kviz4_izid : (∀ (M : Set (ℝ × ℝ × ℝ)) (Q : ℝ), 0 < Q → (Q, 0, Q) ∈ M ∨ (0, Q, Q) ∈ M → ¬Kelvin M) ∧ (0.30 : ℝ) < 1 - 300 / 600 ∧
    (-5, 4, -1) ∈ svet 298.15 278.15 ∧ Kelvin (svet 298.15 278.15) ∧ (100, -70, 30) ∈ svet 600 300 ∧ Kelvin (svet 600 300) :=
  ⟨fun _ Q hQ d k => k ⟨Q, hQ, d⟩, by norm_num, kviz4_hladilnik.2.2.2.1, okolje_k (okolje_p _ _ (by norm_num) (by norm_num)), kviz4_stroj.2.2.1,
    okolje_k (okolje_p _ _ (by norm_num) (by norm_num))⟩
example := kviz4_izid.1 brez 1 one_pos (Or.inr (brez_m _ _ _ (by norm_num)))
/-- Vprašanje 5, napačna pot »podvoji se«: izkoristek je odvisen le od razmerja T₂/T₁ (skupni faktor k se krajša) in je pod 1.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz5-podvoji
besedilo: »Izkoristek ni sorazmeren s temperaturo (in ne more preseči $1$); odvisen je le od razmerja $T_2/T_1$.« -/
theorem kviz5_podvoji (T₁ T₂ k : ℝ) (h1 : 0 < T₁) (h2 : 0 < T₂) (hk : 0 < k) : 1 - k * T₂ / (k * T₁) = 1 - T₂ / T₁ ∧ 1 - T₂ / T₁ < 1 := by
  have : 0 < T₂ / T₁ := by positivity
  exact ⟨by rw [mul_div_mul_left _ _ hk.ne'], by linarith⟩
example := kviz5_podvoji 400 300 2 (by norm_num) (by norm_num) (by norm_num)
/-- Vprašanje 5, napačna pot z razliko: pri istem T₁ večja razlika pomaga, tu pa se podvoji tudi T₁.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz5-razlika
besedilo: »Večja razlika pomaga le pri isti $T_1$; tu se podvoji tudi $T_1$, zato je $(T_1 - T_2)/T_1 = 200/800 = 100/400$.« -/
theorem kviz5_razlika : (∀ T₁ T₂ T₂' : ℝ, 0 < T₁ → T₁ - T₂ < T₁ - T₂' → (T₁ - T₂) / T₁ < (T₁ - T₂') / T₁) ∧
    ((800 - 600) / 800 : ℝ) = 200 / 800 ∧ (200 / 800 : ℝ) = 100 / 400 :=
  ⟨fun T₁ T₂ T₂' h h' => by gcongr, by norm_num, by norm_num⟩
example := kviz5_razlika.1 400 300 200 (by norm_num) (by norm_num)
/-- Vprašanje 5.
trditev: UNI-ULFKKT-FIZ/drugi-zakon-termodinamike#kviz5-izid
besedilo: »$\eta_C = 1 - 600/800 = 1 - 300/400 = 25\,\%$: razmerje $T_2/T_1$ se ne spremeni, zato se ne spremeni niti izkoristek.« -/
theorem kviz5_izid : (1 - 600 / 800 : ℝ) = 1 - 300 / 400 ∧ (1 - 300 / 400 : ℝ) = 25 / 100 ∧
    ∀ T₁ T₂ : ℝ, 2 * T₂ / (2 * T₁) = T₂ / T₁ := ⟨by norm_num, by norm_num, fun _ _ => mul_div_mul_left _ _ two_ne_zero⟩

end Evklid.Lekcije.UNI_ULFKKT_FIZ.DrugiZakonTermodinamike
