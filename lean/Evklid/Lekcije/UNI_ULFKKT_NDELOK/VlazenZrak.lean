/-
vir: content/lessons/UNI-ULFKKT-NDELOK/vlazen-zrak.md
sha256: d2574670778c50907179c8cf46a518fda708c290041ed7a67bbe7947224bde63
Model: temperature so v °C, tlaki v Pa, energija v kJ na kg suhega zraka; vsebnost vlage je v kg/kg, v računih v g/kg zapisana s faktorjem 1000. `Zmes` je vlažen zrak: plinska enačba za paro in za
suh zrak v isti prostornini pri isti temperaturi ter Daltonov zakon (predpostavke modela); iz njih je izpeljana vsebnost vlage. `xv p pv` = 0,622 pv/(p − pv) (razmerje molskih mas zaokroženo na 0,622, kot v
lekciji), `en t x` je entalpija. Nasičeni parni tlak `ps` je strogo naraščajoča zvezna funkcija temperature z vrednostmi iz tabele lekcije (`Tab`; vmesnih vrednosti lekcija ne da, funkcija je
zapisana na vseh realnih številih). Relativna vlažnost je pv/ps(t). »≈« so meje na zapisana mesta, tudi za račune z zaokroženimi vmesnimi vrednostmi.
Ni v Leanu: vrednosti tabele (podatek), ukrivljenost obale in zato meglica pred ustmi, oblika črt na diagramu, da se para res kondenzira in da se temperatura pri vlaženju s paro skoraj ne spremeni,
približno 8 °C in 26 °C za rosišče (tabela ju ne določa natančno), ugodje, zgodba, analogija, uporaba v stroki, gole definicije, besedila nalog, ponujeni odgovori kviza.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

namespace Evklid.Lekcije.UNI_ULFKKT_NDELOK.VlazenZrak

open Set

/-! ## Orodje -/

/-- Vsebnost vlage iz skupnega in delnega tlaka pare. -/
noncomputable def xv (p pv : ℝ) : ℝ := 0.622 * pv / (p - pv)
/-- Entalpija vlažnega zraka na kilogram suhega zraka. -/
noncomputable def en (t x : ℝ) : ℝ := 1.005 * t + x * (2501 + 1.86 * t)
/-- Vlažen zrak kot zmes idealnih plinov: masi pare in suhega zraka v prostornini V pri temperaturi T. -/
structure Zmes (p V R T Mv Mz pv pz mv mz : ℝ) : Prop where
  V0 : 0 < V
  R0 : 0 < R
  T0 : 0 < T
  Mv0 : 0 < Mv
  Mz0 : 0 < Mz
  pv0 : 0 ≤ pv
  pz0 : 0 < pz
  para : pv * V = mv / Mv * R * T
  suh : pz * V = mz / Mz * R * T
  dalton : p = pz + pv
/-- Nasičeni parni tlak: strogo naraščajoča zvezna funkcija z vrednostmi iz tabele (pri 31 °C iz kviza). -/
structure Tab (ps : ℝ → ℝ) : Prop where
  mono : StrictMono ps
  zvezna : Continuous ps
  t0 : ps 0 = 611
  t5 : ps 5 = 872
  t10 : ps 10 = 1228
  t20 : ps 20 = 2339
  t22 : ps 22 = 2645
  t25 : ps 25 = 3169
  t30 : ps 30 = 4246
  t31 : ps 31 = 4495

/-- Zgled takega tlaka: linearna interpolacija tabele. -/
noncomputable def pT (t : ℝ) : ℝ := 611 + 261 / 5 * t + (95 / 5) * max 0 (t - 5) + (1111 / 10 - 356 / 5) * max 0 (t - 10) + (153 - 1111 / 10) * max 0 (t - 20) + (524 / 3 - 153) * max 0 (t - 22) +
  (1077 / 5 - 524 / 3) * max 0 (t - 25) + (249 - 1077 / 5) * max 0 (t - 30)
/-- pomozno -/
theorem tab : Tab pT := by
  refine ⟨?_, by unfold pT; fun_prop, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b h
    have m : ∀ c : ℝ, max 0 (a - c) ≤ max 0 (b - c) := fun c => max_le_max le_rfl (by linarith)
    have h1 := m 5; have h2 := m 10; have h3 := m 20; have h4 := m 22; have h5 := m 25; have h6 := m 30
    unfold pT
    linarith
  all_goals norm_num [pT, max_def]

/-- pomozno -/
theorem zg : Zmes 101325 1 8.314 300 18.02 28.96 1000 100325 (1000 * 18.02 / (8.314 * 300)) (100325 * 28.96 / (8.314 * 300)) := by constructor <;> norm_num
/-- pomozno -/
theorem mase {p V R T Mv Mz pv pz mv mz : ℝ} (z : Zmes p V R T Mv Mz pv pz mv mz) : mv = pv * V * Mv / (R * T) ∧ mz = pz * V * Mz / (R * T) ∧ 0 < mz := by
  obtain ⟨V0, R0, T0, Mv0, Mz0, pv0, pz0, h1, h2, -⟩ := z
  have e : mz = pz * V * Mz / (R * T) := by rw [h2]; field_simp
  exact ⟨by rw [h1]; field_simp, e, by rw [e]; positivity⟩
/-- pomozno -/
theorem vlaga {p V R T Mv Mz pv pz mv mz : ℝ} (z : Zmes p V R T Mv Mz pv pz mv mz) : mv / mz = Mv / Mz * (pv / pz) ∧ pz = p - pv := by
  obtain ⟨a, b, -⟩ := mase z
  obtain ⟨V0, R0, T0, Mv0, Mz0, pv0, pz0, h1, h2, h3⟩ := z
  exact ⟨by rw [a, b]; field_simp, by linarith⟩
/-- pomozno -/
theorem obrat {p x pv : ℝ} (h : pv < p) (hx : 0 ≤ x) : x = xv p pv ↔ pv = x * p / (0.622 + x) := by
  have h1 : p - pv ≠ 0 := by linarith
  have h2 : 0.622 + x ≠ 0 := by positivity
  rw [xv, eq_div_iff h1, eq_div_iff h2]
  constructor <;> intro e <;> linarith
/-- pomozno -/
theorem xmono {p a b : ℝ} (h0 : 0 ≤ a) (h : a < b) (hb : b < p) : xv p a < xv p b := by
  rw [xv, xv, div_lt_div_iff₀ (by linarith) (by linarith)]; nlinarith
/-- Rosišče med temperaturama z znanima tlakoma obstaja in je eno samo.
pomozno -/
theorem ros {ps : ℝ → ℝ} (T : Tab ps) {a b pv : ℝ} (hab : a ≤ b) (h1 : ps a < pv) (h2 : pv < ps b) : ∃ tr, (a < tr ∧ tr < b ∧ ps tr = pv) ∧ ∀ s, ps s = pv → s = tr := by
  obtain ⟨tr, h, e⟩ := intermediate_value_Ioo hab T.zvezna.continuousOn ⟨h1, h2⟩
  exact ⟨tr, ⟨h.1, h.2, e⟩, fun s hs => T.mono.injective (hs.trans e.symm)⟩

/-! ## Razlaga -/

/-- Zunanji zrak: 80 % nasičene vrednosti iz tabele in vrednost iz delnega tlaka 0,8 · 611 Pa.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#zunanji-zrak
besedilo: »V tabeli vidiš $x_s = 3{,}77\,\mathrm{g/kg}$, zato je v njem približno $0{,}8 \cdot 3{,}77 \approx 3{,}0$ grama pare na kilogram suhega zraka.« -/
theorem zunanji_zrak : |1000 * xv 101325 611 - 3.77| < 0.005 ∧ |(0.8 * 3.77 : ℝ) - 3.0| < 0.05 ∧ |1000 * xv 101325 (0.8 * 611) - 3.0| < 0.05 := by norm_num [xv, abs_lt]

/-- Zrak z delnim tlakom pare pv med 611 in 4495 Pa: natanko ena temperatura (med 0 in 31 °C) da φ = 1; nad njo je φ < 1, z ohlajanjem φ raste.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#rosisce
besedilo: »Pri neki temperaturi je posoda ravno polna in $\varphi = 100\,\%$« -/
theorem rosisce {ps : ℝ → ℝ} (T : Tab ps) (pv : ℝ) (h1 : 611 < pv) (h2 : pv < 4495) :
    ∃ tr, 0 < tr ∧ tr < 31 ∧ pv / ps tr = 1 ∧ (∀ s, 0 ≤ s → pv / ps s = 1 → s = tr) ∧ (∀ s, tr < s → pv / ps s < 1) ∧ ∀ s u, 0 ≤ s → s < u → pv / ps u < pv / ps s := by
  obtain ⟨tr, ⟨a, b, e⟩, u⟩ := ros T (a := 0) (b := 31) (by norm_num) (by rw [T.t0]; exact h1) (by rw [T.t31]; exact h2)
  have p : ∀ s, 0 ≤ s → 0 < ps s := fun s hs => by have := T.mono.monotone hs; rw [T.t0] at this; linarith
  refine ⟨tr, a, b, by rw [e]; exact div_self (by linarith), fun s hs h => u s ?_, fun s hs => ?_, fun s v hs h => ?_⟩
  · rw [div_eq_one_iff_eq (p s hs).ne'] at h; exact h.symm
  · rw [div_lt_one (p s (by linarith))]; rw [← e]; exact T.mono hs
  · exact div_lt_div_of_pos_left (by linarith) (p s hs) (T.mono h)

example := rosisce tab 1058 (by norm_num) (by norm_num)

/-- Med točkami z isto vsebnostjo vlage x (ista navpičnica) ima točka na krivulji φ = 1 najnižjo temperaturo.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#spodnja-krivulja
besedilo: »spodnja krivulja je $\varphi = 100\,\%$.« -/
theorem spodnja_krivulja {ps : ℝ → ℝ} (T : Tab ps) {p f t s : ℝ} (hf : f ≤ 1) (hs : 0 ≤ ps s) (h1 : f * ps s < p) (h2 : 1 * ps t < p) (h0 : 0 ≤ xv p (f * ps s))
    (h : xv p (f * ps s) = xv p (1 * ps t)) : t ≤ s := by
  have a := (obrat h1 h0).1 rfl
  have b := (obrat h2 (h ▸ h0)).1 h
  rw [← a, one_mul] at b
  exact T.mono.le_iff_le.1 (by nlinarith)

example := spodnja_krivulja tab (p := 101325) (f := 1) (t := 5) (s := 5) le_rfl (by rw [tab.t5]; norm_num) (by rw [tab.t5]; norm_num) (by rw [tab.t5]; norm_num) (by rw [tab.t5]; norm_num [xv]) rfl

/-- t₀ je temperatura točke obale nad x (x = x_s(t₀)). Točka (x, t) je pod obalo natanko tedaj, ko je x večji od največje vsebnosti pare x_s(t) pri tej temperaturi; presežek x − x_s(t) > 0 ni para.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#obmocje-megle
besedilo: »Krivulja $\varphi = 100\,\%$ je **obala**. Desno pod njo je **območje megle**: tam je del vode v kapljicah.« -/
theorem obmocje_megle {ps : ℝ → ℝ} (T : Tab ps) {p t t₀ : ℝ} (h0 : 0 ≤ t) (h0' : 0 ≤ t₀) (hp : ps t < p) (hp' : ps t₀ < p) : t < t₀ ↔ 0 < xv p (ps t₀) - xv p (ps t) := by
  have p0 : ∀ s, 0 ≤ s → 0 ≤ ps s := fun s hs => by have := T.mono.monotone hs; rw [T.t0] at this; linarith
  rw [sub_pos]
  constructor
  · exact fun h => xmono (p0 t h0) (T.mono h) hp'
  · intro h
    by_contra k
    rcases (not_lt.1 k).eq_or_lt with e | e
    · rw [e] at h; exact lt_irrefl _ h
    · exact absurd (xmono (p0 t₀ h0') (T.mono e) hp) (not_lt.2 h.le)

example := obmocje_megle tab (p := 101325) (t := 5) (t₀ := 20) (by norm_num) (by norm_num) (by rw [tab.t5]; norm_num) (by rw [tab.t20]; norm_num)

/-- pv in s sta delni in nasičeni tlak pare pri isti T; gostoti pare sledita iz plinske enačbe.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#gostoti
besedilo: »Za nenasičen zrak je $0 \le \varphi < 1$, za nasičen $\varphi = 1$. Ker je za idealni plin $\rho_v = p_v M_v/(RT)$ in $\rho_s = p_s M_v/(RT)$, je pri isti $T$ tudi $\varphi = \rho_v/\rho_s$ (do natančnosti modela idealnega plina).« -/
theorem gostoti (pv s Mv R T : ℝ) (h0 : 0 ≤ pv) (hs : 0 < s) (hM : 0 < Mv) (hR : 0 < R) (hT : 0 < T) : (pv < s ↔ 0 ≤ pv / s ∧ pv / s < 1) ∧ (pv = s ↔ pv / s = 1) ∧
    (∀ rv rs V mv ms : ℝ, 0 < V → pv * V = mv / Mv * R * T → s * V = ms / Mv * R * T → rv = mv / V → rs = ms / V → rv = pv * Mv / (R * T) ∧ rs = s * Mv / (R * T) ∧ pv / s = rv / rs) := by
  refine ⟨⟨fun h => ⟨by positivity, (div_lt_one hs).2 h⟩, fun h => (div_lt_one hs).1 h.2⟩, (div_eq_one_iff_eq hs.ne').symm, ?_⟩
  rintro rv rs V mv ms hV h1 h2 rfl rfl
  have a : mv / V = pv * Mv / (R * T) := by field_simp at h1 ⊢; linarith
  have b : ms / V = s * Mv / (R * T) := by field_simp at h2 ⊢; linarith
  exact ⟨a, b, by rw [a, b]; field_simp⟩

example := (gostoti 1000 2000 18 8 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2 (1000 * 18 / 2400) (2000 * 18 / 2400) 1 (1000 * 18 / 2400) (2000 * 18 / 2400)
  one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Trditev o vsebnosti vlage; razmerje molskih mas M_v/M_z je vzeto kot 0,622.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#vsebnost-vlage
besedilo: »$$x = 0{,}622 \, \frac{p_v}{p - p_v}.$$« -/
theorem vsebnost_vlage {p V R T Mv Mz pv pz mv mz : ℝ} (z : Zmes p V R T Mv Mz pv pz mv mz) (h : Mv / Mz = 0.622) : mv / mz = 0.622 * (pv / (p - pv)) := by
  obtain ⟨a, b⟩ := vlaga z
  rw [a, b, h]

example := vsebnost_vlage (p := 101325) (V := 1) (R := 8) (T := 300) (Mv := 0.622) (Mz := 1) (pv := 1000) (pz := 100325) (mv := 1000 * 0.622 / 2400) (mz := 100325 / 2400)
  (by constructor <;> norm_num) (by norm_num)

/-- Izpeljava z molskima masama 18,02 in 28,96, nasičen zrak in vseh sedem vrednosti četrtega stolpca tabele (g/kg).
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#izpeljava
besedilo: »Oba plina zavzemata isto prostornino $V$ pri isti $T$, zato je $m_v = p_v V M_v/(RT)$ in $m_z = p_z V M_z/(RT)$. Deliš in $V$, $R$, $T$ se pokrajšajo: $x = \dfrac{M_v}{M_z}\,\dfrac{p_v}{p_z}$. Vstaviš $p_z = p - p_v$ in $M_v/M_z = 18{,}02/28{,}96 \approx 0{,}622$. Za nasičen zrak je $x_s = 0{,}622\,p_s/(p - p_s)$; tako je izračunan četrti stolpec tabele.« -/
theorem izpeljava {p V R T pv pz mv mz : ℝ} (z : Zmes p V R T 18.02 28.96 pv pz mv mz) : mv = pv * V * 18.02 / (R * T) ∧ mz = pz * V * 28.96 / (R * T) ∧ mv / mz = 18.02 / 28.96 * (pv / pz) ∧
    pz = p - pv ∧ |(18.02 / 28.96 : ℝ) - 0.622| < 0.0005 ∧ |1000 * xv 101325 611 - 3.77| < 0.005 ∧ |1000 * xv 101325 872 - 5.40| < 0.005 ∧ |1000 * xv 101325 1228 - 7.63| < 0.005 ∧
    |1000 * xv 101325 2339 - 14.7| < 0.05 ∧ |1000 * xv 101325 2645 - 16.7| < 0.05 ∧ |1000 * xv 101325 3169 - 20.1| < 0.05 ∧ |1000 * xv 101325 4246 - 27.2| < 0.05 := by
  obtain ⟨a, b, -⟩ := mase z
  obtain ⟨c, d⟩ := vlaga z
  refine ⟨a, b, c, d, ?_⟩
  norm_num [xv, abs_lt]

example := izpeljava zg

/-- Dve stanji z istima p in x imata isti pv in zato isto rosišče, ne glede na temperaturi; večji x da višje rosišče.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#rosisce-stalno
besedilo: »Iz trditve sledi, da sta pri stalnih $p$ in $x$ tudi $p_v$ in s tem $t_r$ stalna: rosišče je odvisno od količine vode, ne od temperature zraka.« -/
theorem rosisce_stalno {ps : ℝ → ℝ} (T : Tab ps) {p a b s u : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha' : a < p) (hb' : b < p) (hs : ps s = a) (hu : ps u = b) :
    (xv p a = xv p b → a = b ∧ s = u) ∧ (xv p a < xv p b → s < u) := by
  have m : ∀ {a b : ℝ}, 0 ≤ b → a < p → b < a → xv p b < xv p a := fun h h' k => xmono h k h'
  constructor
  · intro h
    have e : a = b := by
      rcases lt_trichotomy a b with k | k | k
      · exact absurd h (m ha hb' k).ne
      · exact k
      · exact absurd h (m hb ha' k).ne'
    exact ⟨e, T.mono.injective (by rw [hs, hu, e])⟩
  · intro h
    rw [← T.mono.lt_iff_lt, hs, hu]
    by_contra k
    rcases (not_lt.1 k).eq_or_lt with e | e
    · rw [e] at h; exact lt_irrefl _ h
    · exact absurd (m hb ha' e) (not_lt.2 h.le)

example := (rosisce_stalno tab (p := 101325) (by norm_num) (by norm_num) (by norm_num) (by norm_num) tab.t5 tab.t10).2 (by norm_num [xv])
example := (rosisce_stalno tab (p := 101325) (by norm_num) (by norm_num) (by norm_num) (by norm_num) tab.t5 tab.t5).1 rfl

/-- Entalpija zmesi: suh zrak mz pri t, para mv, izparjena pri 0 °C in segreta na t; deljena z mz. Za ničlo sta vzeta suh zrak in kapljevita voda pri 0 °C.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#entalpija
besedilo: »$$h = 1{,}005\, t + x\,(2501 + 1{,}86\, t)$$« -/
theorem entalpija (H mz mv t : ℝ) (hz : mz ≠ 0) (h : H = mz * 1.005 * t + mv * (2501 + 1.86 * t)) : H / mz = 1.005 * t + mv / mz * (2501 + 1.86 * t) := by
  rw [h]; field_simp

example := entalpija (2 * 1.005 * 10 + 0.01 * (2501 + 1.86 * 10)) 2 0.01 10 (by norm_num) rfl

/-- Zrak v kabini.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#entalpija-kabina
besedilo: »Zrak v Anini kabini ima pri $22\,^\circ\mathrm{C}$ in $x = 0{,}00302$ entalpijo približno $29{,}8\,\mathrm{kJ/kg}$.« -/
theorem entalpija_kabina : |en 22 0.00302 - 29.8| < 0.05 := by norm_num [en, abs_lt]

/-- Ustaljeno stanje: masa vode m(t) in energija E(t) v napravi se ne spreminjata, spremembe pa so vtok − iztok (+ dodana voda oziroma toplota).
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#bilanci
besedilo: »Bilanca vode da $\dot m_w = \dot m_z\,(x_2 - x_1)$, energijska bilanca grelnika brez dodane vode pa $\dot Q = \dot m_z\,(h_2 - h_1)$.« -/
theorem bilanci (mz x₁ x₂ mw h₁ h₂ Q : ℝ) (m E : ℝ → ℝ) (hm : ∀ t, HasDerivAt m (mz * x₁ + mw - mz * x₂) t) (hE : ∀ t, HasDerivAt E (mz * h₁ + Q - mz * h₂) t)
    (sm : ∀ t, m t = m 0) (sE : ∀ t, E t = E 0) : mw = mz * (x₂ - x₁) ∧ Q = mz * (h₂ - h₁) := by
  have k : ∀ (g : ℝ → ℝ) (d : ℝ), (∀ t, HasDerivAt g d t) → (∀ t, g t = g 0) → d = 0 := fun g d h s => by
    have e : g = fun _ => g 0 := funext s
    exact (h 0).unique (by rw [e]; exact hasDerivAt_const 0 _)
  have a := k m _ hm sm; have b := k E _ hE sE
  constructor <;> linarith

example := bilanci 2 1 3 4 5 6 2 (fun _ => 0) (fun _ => 0) (fun t => by norm_num; exact hasDerivAt_const t _) (fun t => by norm_num; exact hasDerivAt_const t _) (fun _ => rfl) (fun _ => rfl)

/-- Mešanje brez toplote: bilance suhega zraka, vode in energije.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#mesanje
besedilo: »$$x_M = \frac{\dot m_1 x_1 + \dot m_2 x_2}{\dot m_1 + \dot m_2}, \qquad h_M = \frac{\dot m_1 h_1 + \dot m_2 h_2}{\dot m_1 + \dot m_2}.$$« -/
theorem mesanje (m₁ m₂ M x₁ x₂ xM h₁ h₂ hM : ℝ) (p1 : 0 < m₁) (p2 : 0 < m₂) (hm : M = m₁ + m₂) : (M * xM = m₁ * x₁ + m₂ * x₂ ∧ M * hM = m₁ * h₁ + m₂ * h₂) ↔
    xM = (m₁ * x₁ + m₂ * x₂) / (m₁ + m₂) ∧ hM = (m₁ * h₁ + m₂ * h₂) / (m₁ + m₂) := by
  subst hm
  have : m₁ + m₂ ≠ 0 := by positivity
  rw [eq_div_iff this, eq_div_iff this, mul_comm xM, mul_comm hM]

example := mesanje 1 2 3 1 4 3 1 4 3 one_pos two_pos (by norm_num)

/-- Pravilo vzvoda v ravnini diagrama (točke (x, h), evklidska razdalja): M leži na daljici 12, naklona do M in od M sta enaka, razdalji sta v razmerju ṁ₂ : ṁ₁.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#pravilo-vzvoda
besedilo: »Bilance suhega zraka, vode in energije so $\dot m_M = \dot m_1 + \dot m_2$, $\dot m_M x_M = \dot m_1 x_1 + \dot m_2 x_2$ in $\dot m_M h_M = \dot m_1 h_1 + \dot m_2 h_2$; deliš z $\dot m_M$. Iz obeh enačb sledi $\dot m_1 (x_M - x_1) = \dot m_2 (x_2 - x_M)$ in enako za $h$, zato ima daljica od $1$ do $M$ enak naklon kot od $M$ do $2$ (pri $x_1 = x_2$ je tudi $x_M = x_1$ in vse tri točke ležijo na isti navpičnici). Točka $M$ leži na daljici $12$ v $h$–$x$ diagramu in jo deli v razmerju $\overline{1M} : \overline{M2} = \dot m_2 : \dot m_1$ (pravilo vzvoda)« -/
theorem pravilo_vzvoda (m₁ m₂ M x₁ x₂ xM h₁ h₂ hM : ℝ) (p1 : 0 < m₁) (p2 : 0 < m₂) (hm : M = m₁ + m₂) (hx : M * xM = m₁ * x₁ + m₂ * x₂) (hh : M * hM = m₁ * h₁ + m₂ * h₂) :
    m₁ * (xM - x₁) = m₂ * (x₂ - xM) ∧ m₁ * (hM - h₁) = m₂ * (h₂ - hM) ∧ (x₁ ≠ x₂ → (hM - h₁) / (xM - x₁) = (h₂ - hM) / (x₂ - xM)) ∧ (x₁ = x₂ → xM = x₁) ∧
      (!₂[xM, hM] : EuclideanSpace ℝ (Fin 2)) ∈ segment ℝ !₂[x₁, h₁] !₂[x₂, h₂] ∧
      m₁ * dist (!₂[x₁, h₁] : EuclideanSpace ℝ (Fin 2)) !₂[xM, hM] = m₂ * dist (!₂[xM, hM] : EuclideanSpace ℝ (Fin 2)) !₂[x₂, h₂] := by
  subst hm
  have h0 : 0 < m₁ + m₂ := by positivity
  have a : m₁ * (xM - x₁) = m₂ * (x₂ - xM) := by linarith
  have b : m₁ * (hM - h₁) = m₂ * (h₂ - hM) := by linarith
  refine ⟨a, b, fun hne => ?_, fun e => ?_, ⟨m₁ / (m₁ + m₂), m₂ / (m₁ + m₂), by positivity, by positivity, by field_simp, ?_⟩, ?_⟩
  · have n1 : xM - x₁ ≠ 0 := fun e => hne (by rw [e, mul_zero] at a; have := (mul_eq_zero.1 a.symm).resolve_left p2.ne'; linarith)
    have n2 : x₂ - xM ≠ 0 := fun e => n1 (by rw [e, mul_zero] at a; exact (mul_eq_zero.1 a).resolve_left p1.ne')
    rw [div_eq_div_iff n1 n2]
    refine mul_left_cancel₀ (mul_pos p1 p2).ne' ?_
    linear_combination (m₂ * (x₂ - xM)) * b - (m₂ * (h₂ - hM)) * a
  · subst e; exact mul_left_cancel₀ h0.ne' (by linarith)
  · ext i; fin_cases i <;> simp <;> field_simp <;> linarith
  · have v : m₁ • ((!₂[x₁, h₁] : EuclideanSpace ℝ (Fin 2)) - !₂[xM, hM]) = m₂ • ((!₂[xM, hM] : EuclideanSpace ℝ (Fin 2)) - !₂[x₂, h₂]) := by
      ext i; fin_cases i <;> simp <;> linarith
    have := congrArg norm v
    rwa [norm_smul, norm_smul, Real.norm_of_nonneg p1.le, Real.norm_of_nonneg p2.le, ← dist_eq_norm, ← dist_eq_norm] at this

example := pravilo_vzvoda 1 2 3 1 4 3 2 5 4 one_pos two_pos (by norm_num) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Hotelska soba.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer1
besedilo: »$\varphi = \dfrac{8{,}65}{17{,}3} = 0{,}5$.« -/
theorem primer1 : (8.65 / 17.3 : ℝ) = 0.5 := by norm_num

/-- Segrevanje brez dodane vode: pv ostane isti, zato nova vlažnost sledi iz prve; vsebnost vlage iz pv je v obeh stanjih ista.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#segrevanje-obrazci
besedilo: »$p_v = \varphi_1 \, p_s(t_1)$, $\quad x = 0{,}622\,\dfrac{p_v}{p - p_v}$, $\quad \varphi_2 = \dfrac{p_v}{p_s(t_2)}$« -/
theorem segrevanje_obrazci (p pv s₁ s₂ f₁ : ℝ) (h1 : 0 < s₁) (hf : f₁ = pv / s₁) (V R T Mz mv mz pz : ℝ) (z : Zmes p V R T (0.622 * Mz) Mz pv pz mv mz) :
    pv = f₁ * s₁ ∧ mv / mz = 0.622 * (pv / (p - pv)) ∧ pv / s₂ = f₁ * s₁ / s₂ := by
  have e : pv = f₁ * s₁ := by rw [hf]; field_simp
  exact ⟨e, vsebnost_vlage z (by have := z.Mz0; field_simp), by rw [← e]⟩

example := segrevanje_obrazci 101325 1000 2000 4000 0.5 (by norm_num) (by norm_num) 1 8 300 1 (1000 * 0.622 / 2400) (100325 / 2400) 100325 (by constructor <;> norm_num)

/-- Delni tlak pare zunaj: φ = pv/611 = 0,80.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer2-tlak
besedilo: »Delni tlak pare zunaj: $p_v = 0{,}80 \cdot 611 = 488{,}8$ paskala.« -/
theorem primer2_tlak (pv : ℝ) : pv / 611 = 0.80 ↔ pv = 488.8 := by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Vsebnost vlage.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer2-vlaga
besedilo: »Vsebnost vlage: $x = 0{,}622 \cdot \dfrac{488{,}8}{101\,325 - 488{,}8} \approx 0{,}00302$, to je $3{,}02\,\mathrm{g/kg}$.« -/
theorem primer2_vlaga : xv 101325 488.8 = 0.622 * (488.8 / (101325 - 488.8)) ∧ |xv 101325 488.8 - 0.00302| < 0.000005 ∧ |1000 * xv 101325 488.8 - 3.02| < 0.005 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [xv, abs_lt]

/-- Relativna vlažnost po segrevanju.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer2-vlaznost
besedilo: »$\varphi_2 = \dfrac{488{,}8}{2645} \approx 0{,}185$.« -/
theorem primer2_vlaznost : |(488.8 / 2645 : ℝ) - 0.185| < 0.0005 := by norm_num [abs_lt]

/-- Zrak z 0 °C in 80 %, segret na 22 °C pri istem pv: x ostane 3,0 g/kg, φ pade na 18 %.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer2-odgovor
besedilo: »vsebnost vlage ostane $3{,}0\,\mathrm{g/kg}$, relativna vlažnost pa pade na približno $18\,\%$« -/
theorem primer2_odgovor {ps : ℝ → ℝ} (T : Tab ps) (pv : ℝ) (h : pv / ps 0 = 0.80) : |1000 * xv 101325 pv - 3.0| < 0.05 ∧ |pv / ps 22 - 0.18| < 0.005 ∧ pv / ps 22 < pv / ps 0 := by
  rw [T.t0] at h ⊢
  rw [T.t22]
  have := (primer2_tlak pv).1 h
  subst this
  norm_num [xv, abs_lt]

example := primer2_odgovor tab 488.8 (by rw [tab.t0]; norm_num)

/-- Obrazca primera 3: pv = φ₃ ps vstavljen v vsebnost vlage; dodana voda iz ustaljene bilance pri masnem toku ρV.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-obrazca
besedilo: »$x_3 = 0{,}622\,\dfrac{\varphi_3 p_s}{p - \varphi_3 p_s}$, $\quad m_w = \rho V \,(x_3 - x_1)$« -/
theorem primer3_obrazca (p s f pv r V x₁ x₃ mw : ℝ) (hs : 0 < s) (hf : f = pv / s) (m : ℝ → ℝ) (hm : ∀ t, HasDerivAt m (r * V * x₁ + mw - r * V * x₃) t) (sm : ∀ t, m t = m 0) :
    xv p pv = 0.622 * (f * s / (p - f * s)) ∧ mw = r * V * (x₃ - x₁) := by
  have e : f * s = pv := by rw [hf]; field_simp
  refine ⟨by rw [e, xv]; ring, ?_⟩
  exact (bilanci (r * V) x₁ x₃ mw 0 0 0 m (fun _ => 0) hm (fun t => by norm_num; exact hasDerivAt_const t _) sm fun _ => rfl).1

example := primer3_obrazca 101325 2000 0.5 1000 2 1 1 3 4 (by norm_num) (by norm_num) (fun _ => 0) (fun t => by norm_num; exact hasDerivAt_const t _) (fun _ => rfl)

/-- Moč grelnika brez dodane vode: pri istem x je razlika entalpij sorazmerna z razliko temperatur.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-moc
besedilo: »$h = 1{,}005\,t + x\,(2501 + 1{,}86\,t)$, $\quad \dot Q = \rho V\,(h_2 - h_1)$« -/
theorem primer3_moc (r V x t₁ t₂ Q : ℝ) (E : ℝ → ℝ) (hE : ∀ t, HasDerivAt E (r * V * en t₁ x + Q - r * V * en t₂ x) t) (sE : ∀ t, E t = E 0) :
    Q = r * V * (en t₂ x - en t₁ x) ∧ en t₂ x - en t₁ x = (1.005 + 1.86 * x) * (t₂ - t₁) :=
  ⟨(bilanci (r * V) 0 0 0 _ _ Q (fun _ => 0) E (fun t => by norm_num; exact hasDerivAt_const t _) hE (fun _ => rfl) sE).2, by rw [en, en]; ring⟩

example := primer3_moc 1 1 0 0 1 1.005 (fun _ => 0) (fun t => by norm_num [en]; exact hasDerivAt_const t _) (fun _ => rfl)

/-- Ciljni delni tlak.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-tlak
besedilo: »Ciljni delni tlak pare: $0{,}40 \cdot 2645 = 1058$ paskalov.« -/
theorem primer3_tlak (pv : ℝ) : pv / 2645 = 0.40 ↔ pv = 1058 := by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Ciljna vsebnost vlage.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-vlaga
besedilo: »Ciljna vsebnost vlage: $x_3 = 0{,}622 \cdot \dfrac{1058}{101\,325 - 1058} \approx 0{,}00656$, to je $6{,}56\,\mathrm{g/kg}$.« -/
theorem primer3_vlaga : xv 101325 1058 = 0.622 * (1058 / (101325 - 1058)) ∧ |xv 101325 1058 - 0.00656| < 0.000005 ∧ |1000 * xv 101325 1058 - 6.56| < 0.005 := by
  refine ⟨?_, ?_, ?_⟩ <;> norm_num [xv, abs_lt]

/-- Voda na kilogram suhega zraka, z zaokroženima vrednostma in iz delnih tlakov (razlika do 0,01 g).
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-razlika
besedilo: »Vsak kilogram suhega zraka potrebuje $6{,}56 - 3{,}02 = 3{,}54$ grama vode« -/
theorem primer3_razlika : (6.56 - 3.02 : ℝ) = 3.54 ∧ |1000 * (xv 101325 1058 - xv 101325 488.8) - 3.54| < 0.01 := by constructor <;> norm_num [xv, abs_lt]

/-- Masni tok.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-tok
besedilo: »Masni tok suhega zraka: $1{,}2 \cdot 300 = 360$ kilogramov na uro.« -/
theorem primer3_tok : (1.2 * 300 : ℝ) = 360 := by norm_num

/-- Voda na uro.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-voda
besedilo: »$m_w = 360 \cdot 3{,}54 = 1274{,}4$ grama na uro.« -/
theorem primer3_voda : (360 * 3.54 : ℝ) = 1274.4 ∧ (1.2 * 300 * (6.56 - 3.02) : ℝ) = 1274.4 := by norm_num

/-- Entalpija pred grelnikom; bilanca vode grelnika brez dodane vode da isti x.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-h1
besedilo: »Grelnik vode ne doda, zato zanj velja $\dot Q = \rho V\,(h_2 - h_1)$ pri $x = x_1 = 0{,}00302$. Pred grelnikom: $h_1 = 1{,}005 \cdot 0 + 0{,}00302 \cdot 2501 \approx 7{,}55\,\mathrm{kJ/kg}$.« -/
theorem primer3_h1 : (∀ mz x₁ x₂ : ℝ, mz ≠ 0 → (0 = mz * (x₂ - x₁) ↔ x₂ = x₁)) ∧ en 0 0.00302 = 1.005 * 0 + 0.00302 * 2501 ∧ |en 0 0.00302 - 7.55| < 0.005 := by
  refine ⟨fun mz a b h => ?_, by norm_num [en], by norm_num [en, abs_lt]⟩
  rw [eq_comm, mul_eq_zero, sub_eq_zero]; simp [h]

example := primer3_h1.1 360 1 1 (by norm_num)

/-- Entalpija za grelnikom.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-h2
besedilo: »Za grelnikom: $h_2 = 1{,}005 \cdot 22 + 0{,}00302 \cdot (2501 + 1{,}86 \cdot 22) \approx 22{,}11 + 7{,}68 = 29{,}79\,\mathrm{kJ/kg}$.« -/
theorem primer3_h2 : en 22 0.00302 = 1.005 * 22 + 0.00302 * (2501 + 1.86 * 22) ∧ (1.005 * 22 : ℝ) = 22.11 ∧ |(0.00302 * (2501 + 1.86 * 22) : ℝ) - 7.68| < 0.005 ∧ (22.11 + 7.68 : ℝ) = 29.79 ∧
    |en 22 0.00302 - 29.79| < 0.005 := by refine ⟨rfl, ?_, ?_, ?_, ?_⟩ <;> norm_num [en, abs_lt]

/-- Moč grelnika, z zaokroženima entalpijama in natanko pri x = 0,00302.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer3-toplota
besedilo: »$\dot Q = 360 \cdot (29{,}79 - 7{,}55) = 360 \cdot 22{,}24 \approx 8006\,\mathrm{kJ/h}$; deliš s $3600\,\mathrm{s/h}$ in dobiš $2{,}22\,\mathrm{kW}$.« -/
theorem primer3_toplota : (360 * (29.79 - 7.55) : ℝ) = 360 * 22.24 ∧ |(360 * 22.24 : ℝ) - 8006| < 0.5 ∧ |(8006 / 3600 : ℝ) - 2.22| < 0.005 ∧ |360 * (en 22 0.00302 - en 0 0.00302) / 3600 - 2.22| < 0.005 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [en, abs_lt]

/-- Steklo je hladnejše od rosišča tr natanko tedaj, ko je pv večji od nasičenega tlaka pri temperaturi stekla.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#rosenje
besedilo: »Steklo se orosi, če je $p_v > p_s(t_{\text{steklo}})$.« -/
theorem rosenje {ps : ℝ → ℝ} (T : Tab ps) (pv tr ts : ℝ) (h : ps tr = pv) : ts < tr ↔ pv > ps ts := by rw [← h]; exact T.mono.lt_iff_lt.symm

example := rosenje tab 1228 10 5 tab.t10

/-- Steklo pri 5 °C je pod rosiščem; edino rosišče leži med 5 in 10 °C.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#primer4
besedilo: »$1058\,\mathrm{Pa} > 872\,\mathrm{Pa}$, zato se steklo orosi. Rosišče je med $5$ in $10\,^\circ\mathrm{C}$ (pri $10\,^\circ\mathrm{C}$ je $p_s = 1228\,\mathrm{Pa}$)« -/
theorem primer4 {ps : ℝ → ℝ} (T : Tab ps) : (1058 : ℝ) > 872 ∧ ps 5 = 872 ∧ ps 10 = 1228 ∧ ∃ tr, (5 < tr ∧ tr < 10 ∧ ps tr = 1058) ∧ ∀ s, ps s = 1058 → s = tr :=
  ⟨by norm_num, T.t5, T.t10, ros T (by norm_num) (by rw [T.t5]; norm_num) (by rw [T.t10]; norm_num)⟩

example := primer4 tab

/-! ## Pogoste napake, povzetek, za izpit -/

/-- Segrevanje od t₁ do t₂ brez dodane vode: x je v obeh stanjih isti, φ strogo pade; zato ne more ostati 80 %.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#vlaznost-pade
besedilo: »Enaka ostane $x$; $\varphi$ pade, ker $p_s$ hitro narašča s temperaturo.« -/
theorem vlaznost_pade {ps : ℝ → ℝ} (T : Tab ps) {p pv pv' t₁ t₂ : ℝ} (h0 : 0 ≤ t₁) (h : t₁ < t₂) (hv : 0 < pv) (hp : pv < p) (hp' : pv' < p) (hx : xv p pv' = xv p pv) :
    pv' = pv ∧ pv' / ps t₂ < pv / ps t₁ ∧ (pv / ps t₁ = 0.8 → pv' / ps t₂ ≠ 0.8) := by
  have x0 : 0 ≤ xv p pv := div_nonneg (by linarith) (by linarith)
  have e : pv' = pv := ((obrat hp' (hx ▸ x0)).1 rfl).trans (by rw [hx]; exact ((obrat hp x0).1 rfl).symm)
  have q : 0 < ps t₁ := by have := T.mono.monotone h0; rw [T.t0] at this; linarith
  have k : pv' / ps t₂ < pv / ps t₁ := by rw [e]; exact div_lt_div_of_pos_left hv q (T.mono h)
  exact ⟨e, k, fun h8 => by rw [h8] at k; exact k.ne⟩

example := vlaznost_pade tab (p := 101325) (pv := 488.8) (pv' := 488.8) (t₁ := 0) (t₂ := 22) le_rfl (by norm_num) (by norm_num) (by norm_num) (by norm_num) rfl

/-- Razmerja iz tabele za korake 0–10, 10–20 in 20–30 °C so med 1,8 in 2,1.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#podvojitev
besedilo: »$p_s$ se na vsakih $10\,^\circ\mathrm{C}$ približno podvoji.« -/
theorem podvojitev {ps : ℝ → ℝ} (T : Tab ps) : (1.8 < ps 10 / ps 0 ∧ ps 10 / ps 0 < 2.1) ∧ (1.8 < ps 20 / ps 10 ∧ ps 20 / ps 10 < 2.1) ∧ (1.8 < ps 30 / ps 20 ∧ ps 30 / ps 20 < 2.1) := by
  rw [T.t0, T.t10, T.t20, T.t30]; norm_num

example := podvojitev tab

/-- Oba obrazca za isto zmes: x iz tlakov (M_v/M_z = 0,622), h iz entalpije H celotne zmesi.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#povzetek-obrazca
besedilo: »$x = 0{,}622\,p_v/(p - p_v)$; $h = 1{,}005\,t + x(2501 + 1{,}86\,t)$.« -/
theorem povzetek_obrazca {p V R T Mv Mz pv pz mv mz H t : ℝ} (z : Zmes p V R T Mv Mz pv pz mv mz) (h : Mv / Mz = 0.622) (hH : H = mz * 1.005 * t + mv * (2501 + 1.86 * t)) :
    mv / mz = 0.622 * pv / (p - pv) ∧ H / mz = 1.005 * t + 0.622 * pv / (p - pv) * (2501 + 1.86 * t) := by
  have e : mv / mz = 0.622 * pv / (p - pv) := by rw [vsebnost_vlage z h]; ring
  exact ⟨e, by rw [entalpija H mz mv t (mase z).2.2.ne' hH, e]⟩

example := povzetek_obrazca (p := 101325) (V := 1) (R := 8) (T := 300) (Mv := 0.622) (Mz := 1) (pv := 1000) (pz := 100325) (mv := 1000 * 0.622 / 2400) (mz := 100325 / 2400) (t := 27)
  (by constructor <;> norm_num) (by norm_num) rfl

/-- Napaka zaokroženega razmerja: natančna vsebnost vlage z M_v = 18,02 in M_z = 28,96 se od obrazca razlikuje za manj kot 0,04 % vrednosti obrazca (pv > 0).
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#izpeljava-izpit
besedilo: »izpeljavo $x = 0{,}622\,p_v/(p - p_v)$ iz Daltonovega zakona in plinske enačbe ter pogoje, pod katerimi velja (idealna plina, skupni tlak $p$)« -/
theorem izpeljava_izpit {p V R T pv pz mv mz : ℝ} (z : Zmes p V R T 18.02 28.96 pv pz mv mz) (h : 0 < pv) : mv / mz = 18.02 / 28.96 * (pv / (p - pv)) ∧
    |mv / mz - 0.622 * pv / (p - pv)| < 0.0004 * (0.622 * pv / (p - pv)) := by
  obtain ⟨a, b⟩ := vlaga z
  have q : 0 < pv / (p - pv) := by rw [← b]; exact div_pos h z.pz0
  rw [b] at a
  have e : 0.622 * pv / (p - pv) = 0.622 * (pv / (p - pv)) := by ring
  refine ⟨a, ?_⟩
  rw [a, e]
  generalize pv / (p - pv) = u at *
  rw [abs_lt]; constructor <;> norm_num <;> linarith

example := izpeljava_izpit zg (by norm_num)

/-- Členi: suh zrak, izparilna toplota pri 0 °C, segrevanje pare; ničla je suh zrak pri 0 °C.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#cleni
besedilo: »entalpijo $h = 1{,}005\,t + x(2501 + 1{,}86\,t)$: pomen vsakega člena in referenčno stanje;« -/
theorem cleni (t x : ℝ) : en t x = 1.005 * t + x * (2501 + 1.86 * t) ∧ en 0 0 = 0 ∧ en t 0 = 1.005 * t ∧ en 0 x = x * 2501 ∧ en t x - en 0 x - en t 0 = x * (1.86 * t) := by
  refine ⟨rfl, ?_, ?_, ?_, ?_⟩ <;> rw [en] <;> try simp only [en]
  all_goals ring

/-! ### Naloga 1 -/

/-- Obtočni zrak.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-obtocni
besedilo: »Obtočni zrak: $p_{v2} = 0{,}50 \cdot 2645 = 1322{,}5\,\mathrm{Pa}$ in $x_2 = 0{,}622 \cdot \dfrac{1322{,}5}{101\,325 - 1322{,}5} \approx 0{,}00823$, to je $8{,}23\,\mathrm{g/kg}$.« -/
theorem n1_obtocni : (0.50 * 2645 : ℝ) = 1322.5 ∧ xv 101325 1322.5 = 0.622 * (1322.5 / (101325 - 1322.5)) ∧ |xv 101325 1322.5 - 0.00823| < 0.000005 ∧ |1000 * xv 101325 1322.5 - 8.23| < 0.005 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [xv, abs_lt]

/-- Entalpija obtočnega zraka.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-h2
besedilo: »$h_2 = 1{,}005 \cdot 22 + 0{,}00823 \cdot (2501 + 1{,}86 \cdot 22) \approx 22{,}11 + 20{,}92 = 43{,}03\,\mathrm{kJ/kg}$.« -/
theorem n1_h2 : en 22 0.00823 = 1.005 * 22 + 0.00823 * (2501 + 1.86 * 22) ∧ (1.005 * 22 : ℝ) = 22.11 ∧ |(0.00823 * (2501 + 1.86 * 22) : ℝ) - 20.92| < 0.005 ∧ (22.11 + 20.92 : ℝ) = 43.03 ∧
    |en 22 0.00823 - 43.03| < 0.005 := by refine ⟨rfl, ?_, ?_, ?_, ?_⟩ <;> norm_num [en, abs_lt]

/-- Bilanca vode mešalnika.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-voda
besedilo: »Mešanje (bilanca vode): $x_M = \dfrac{2000 \cdot 3{,}02 + 6000 \cdot 8{,}23}{8000} = \dfrac{55\,420}{8000} \approx 6{,}93\,\mathrm{g/kg}$.« -/
theorem n1_voda (xM : ℝ) : ((2000 + 6000) * xM = 2000 * 3.02 + 6000 * 8.23 ↔ xM = (2000 * 3.02 + 6000 * 8.23) / 8000) ∧ ((2000 * 3.02 + 6000 * 8.23) / 8000 : ℝ) = 55420 / 8000 ∧
    |(55420 / 8000 : ℝ) - 6.93| < 0.005 := by
  refine ⟨?_, by norm_num, by norm_num [abs_lt]⟩
  rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Bilanca energije mešalnika.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-energija
besedilo: »Mešanje (bilanca energije): $h_M = \dfrac{2000 \cdot 7{,}55 + 6000 \cdot 43{,}03}{8000} = \dfrac{273\,280}{8000} = 34{,}16\,\mathrm{kJ/kg}$.« -/
theorem n1_energija (hM : ℝ) : ((2000 + 6000) * hM = 2000 * 7.55 + 6000 * 43.03 ↔ hM = (2000 * 7.55 + 6000 * 43.03) / 8000) ∧ ((2000 * 7.55 + 6000 * 43.03) / 8000 : ℝ) = 273280 / 8000 ∧
    (273280 / 8000 : ℝ) = 34.16 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem temp {x : ℝ} (hx : 0 ≤ x) (t h : ℝ) : en t x = h ↔ t = (h - 2501 * x) / (1.005 + 1.86 * x) := by
  rw [en, eq_div_iff (by positivity)]; constructor <;> intro e <;> linarith

/-- Temperatura mešanice: enačba za h, razrešena na t (x ≥ 0), in račun.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-temperatura
besedilo: »Temperaturo dobiš, ko enačbo za $h$ razrešiš na $t$ in vstaviš $x_M = 0{,}00693\,\mathrm{kg/kg}$: $t_M = \dfrac{h_M - 2501\,x_M}{1{,}005 + 1{,}86\,x_M} = \dfrac{34{,}16 - 17{,}33}{1{,}0179} \approx 16{,}5\,^\circ\mathrm{C}$.« -/
theorem n1_temperatura : (∀ t x h : ℝ, 0 ≤ x → (en t x = h ↔ t = (h - 2501 * x) / (1.005 + 1.86 * x))) ∧ |(2501 * 0.00693 : ℝ) - 17.33| < 0.005 ∧ |(1.005 + 1.86 * 0.00693 : ℝ) - 1.0179| < 0.00005 ∧
    |((34.16 - 17.33) / 1.0179 : ℝ) - 16.5| < 0.05 ∧ ∀ t, en t 0.00693 = 34.16 → |t - 16.5| < 0.05 := by
  refine ⟨fun t x h hx => temp hx t h, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt], fun t h => ?_⟩
  rw [(temp (by norm_num) t _).1 h]; norm_num [abs_lt]

example := n1_temperatura.1 16 0.00693 34 (by norm_num)
example := n1_temperatura.2.2.2.2 ((34.16 - 2501 * 0.00693) / (1.005 + 1.86 * 0.00693)) ((temp (by norm_num) _ _).2 rfl)

/-- Delni tlak pare iz vsebnosti vlage.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-tlak
besedilo: »Delni tlak pare v mešanici: iz $x = 0{,}622\,p_v/(p - p_v)$ sledi $p_v = \dfrac{x\,p}{0{,}622 + x} = \dfrac{0{,}00693 \cdot 101\,325}{0{,}62893} \approx 1116\,\mathrm{Pa}$.« -/
theorem n1_tlak : (∀ x p pv : ℝ, 0 ≤ x → pv < p → (x = 0.622 * pv / (p - pv) ↔ pv = x * p / (0.622 + x))) ∧ (0.622 + 0.00693 : ℝ) = 0.62893 ∧ |(0.00693 * 101325 / 0.62893 : ℝ) - 1116| < 0.5 :=
  ⟨fun _ _ _ hx h => obrat h hx, by norm_num, by norm_num [abs_lt]⟩

example := n1_tlak.1 0.01 101325 1000 (by norm_num) (by norm_num)

/-- Edino rosišče mešanice je med 5 in 10 °C, mešanica s 16,5 °C je nad njim in nenasičena, zato megle ni.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-megla
besedilo: »Ker je $p_s(10\,^\circ\mathrm{C}) = 1228\,\mathrm{Pa} > 1116\,\mathrm{Pa}$ in $p_s$ s temperaturo narašča, je rosišče pod $10\,^\circ\mathrm{C}$ (med $5$ in $10\,^\circ\mathrm{C}$), mešanica pa ima $16{,}5\,^\circ\mathrm{C}$. Megle ni.« -/
theorem n1_megla {ps : ℝ → ℝ} (T : Tab ps) : ps 10 = 1228 ∧ (1228 : ℝ) > 1116 ∧ (∃ tr, (5 < tr ∧ tr < 10 ∧ ps tr = 1116) ∧ (∀ s, ps s = 1116 → s = tr) ∧ tr < 16.5) ∧ 1116 / ps 16.5 < 1 := by
  obtain ⟨tr, a, b⟩ := ros T (a := 5) (b := 10) (pv := 1116) (by norm_num) (by rw [T.t5]; norm_num) (by rw [T.t10]; norm_num)
  have h := T.mono (show (10 : ℝ) < 16.5 by norm_num)
  rw [T.t10] at h
  exact ⟨T.t10, by norm_num, ⟨tr, a, b, by linarith [a.2.1]⟩, by rw [div_lt_one (by linarith)]; linarith⟩

example := n1_megla tab

/-- Entalpija za grelnikom.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-h4
besedilo: »Za grelnikom: $h_4 = 1{,}005 \cdot 22 + 0{,}00693 \cdot (2501 + 1{,}86 \cdot 22) \approx 22{,}11 + 17{,}62 = 39{,}73\,\mathrm{kJ/kg}$.« -/
theorem n1_h4 : en 22 0.00693 = 1.005 * 22 + 0.00693 * (2501 + 1.86 * 22) ∧ (1.005 * 22 : ℝ) = 22.11 ∧ |(0.00693 * (2501 + 1.86 * 22) : ℝ) - 17.62| < 0.005 ∧ (22.11 + 17.62 : ℝ) = 39.73 ∧
    |en 22 0.00693 - 39.73| < 0.005 := by refine ⟨rfl, ?_, ?_, ?_, ?_⟩ <;> norm_num [en, abs_lt]

/-- Moč grelnika.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-moc
besedilo: »$\dot Q = 8000 \cdot (39{,}73 - 34{,}16) = 44\,560\,\mathrm{kJ/h}$, kar je $44\,560/3600 \approx 12{,}4\,\mathrm{kW}$.« -/
theorem n1_moc : (8000 * (39.73 - 34.16) : ℝ) = 44560 ∧ |(44560 / 3600 : ℝ) - 12.4| < 0.05 := by norm_num [abs_lt]

/-- Relativna vlažnost za grelnikom.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n1-vlaznost
besedilo: »$\varphi_4 = \dfrac{1116}{2645} \approx 0{,}42$.« -/
theorem n1_vlaznost : |(1116 / 2645 : ℝ) - 0.42| < 0.005 := by norm_num [abs_lt]

/-! ### Naloga 2 -/

/-- Masi iz plinske enačbe in njuno razmerje.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n2-izpeljava
besedilo: »Za vsak plin velja $m_i = p_i V M_i/(RT)$, zato $x = \dfrac{M_v}{M_z} \cdot \dfrac{p_v}{p_z} = \dfrac{18{,}02}{28{,}96} \cdot \dfrac{p_v}{p - p_v} \approx 0{,}622\,\dfrac{p_v}{p - p_v}$.« -/
theorem n2_izpeljava {p V R T pv pz mv mz : ℝ} (z : Zmes p V R T 18.02 28.96 pv pz mv mz) : mv = pv * V * 18.02 / (R * T) ∧ mz = pz * V * 28.96 / (R * T) ∧ mv / mz = 18.02 / 28.96 * (pv / pz) ∧
    mv / mz = 18.02 / 28.96 * (pv / (p - pv)) ∧ |(18.02 / 28.96 : ℝ) - 0.622| < 0.0005 := by
  obtain ⟨a, b, -⟩ := mase z
  obtain ⟨c, d⟩ := vlaga z
  exact ⟨a, b, c, by rw [c, d], by norm_num [abs_lt]⟩

example := n2_izpeljava zg

/-- Pri stalnih x in p je stalen pv; ps(tr) = pv ima zato vedno isto rešitev.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n2-rosisce
besedilo: »Iz zveze v koraku 3, razrešene na $p_v = x\,p/(0{,}622 + x)$, sledi: pri stalnih $x$ in $p$ je stalen tudi $p_v$. Rosišče je določeno s $p_s(t_r) = p_v$, zato se ne spremeni.« -/
theorem n2_rosisce {ps : ℝ → ℝ} (T : Tab ps) {p x a b s u : ℝ} (hx : 0 ≤ x) (ha : a < p) (hb : b < p) (h1 : x = 0.622 * a / (p - a)) (h2 : x = 0.622 * b / (p - b)) (hs : ps s = a) (hu : ps u = b) :
    a = x * p / (0.622 + x) ∧ a = b ∧ s = u := by
  have e1 := (obrat ha hx).1 h1
  have e2 := (obrat hb hx).1 h2
  exact ⟨e1, e1.trans e2.symm, T.mono.injective (by rw [hs, hu, e1, e2])⟩

example := n2_rosisce tab (p := 101325) (x := 0.622 * 872 / (101325 - 872)) (by norm_num) (by norm_num) (by norm_num) rfl rfl tab.t5 tab.t5

/-- Pri stalnem pv > 0 je φ strogo padajoča funkcija temperature (za t ≥ 0).
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#n2-pada
besedilo: »$p_s(t)$ s temperaturo strogo narašča, $p_v$ pa je stalen, zato $\varphi = p_v/p_s(t)$ pada.« -/
theorem n2_pada {ps : ℝ → ℝ} (T : Tab ps) (pv : ℝ) (h : 0 < pv) : StrictMono ps ∧ StrictAntiOn (fun t => pv / ps t) (Ici 0) := by
  refine ⟨T.mono, fun a ha b _ hab => ?_⟩
  have q : 0 < ps a := by have := T.mono.monotone (mem_Ici.1 ha); rw [T.t0] at this; linarith
  exact div_lt_div_of_pos_left h q (T.mono hab)

example := n2_pada tab 1000 (by norm_num)

/-! ## Preveri se -/

/-- Kviz: relativna vlažnost iz absolutne; napačni poti (deljenje s 17,3 pri 20 °C, manjkajoči del) dasta 40 % in 70 %.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#kviz-vlaznost
besedilo: »$\varphi \approx \dfrac{\rho_v}{\rho_s} = \dfrac{6{,}9}{23{,}0} = 0{,}30$, torej $30\,\%$.« -/
theorem kviz_vlaznost : (6.9 / 23.0 : ℝ) = 0.30 ∧ |(6.9 / 17.3 : ℝ) - 0.40| < 0.005 ∧ (1 - 6.9 / 23.0 : ℝ) = 0.70 ∧ (6.9 / 17.3 : ℝ) ≠ 0.30 := by norm_num [abs_lt]

/-- Segrevanje: stanji z istim pv imata isti x, ps naraste, φ pade.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#kviz-navpicno
besedilo: »$x$ ostane enak, $p_s$ naraste, $\varphi = p_v/p_s$ pade.« -/
theorem kviz_navpicno {ps : ℝ → ℝ} (T : Tab ps) {V R Mv Mz pv p₁ p₂ mv mz T₁ T₂ t₁ t₂ : ℝ} (z₁ : Zmes p₁ V R T₁ Mv Mz pv (p₁ - pv) mv mz) (h : pv ≠ 0) (h0 : 0 ≤ t₁) (ht : t₁ < t₂)
    (V₂ mv₂ mz₂ : ℝ) (z₂ : Zmes p₂ V₂ R T₂ Mv Mz pv (p₂ - pv) mv₂ mz₂) (hp : p₁ = p₂) : mv₂ / mz₂ = mv / mz ∧ ps t₁ < ps t₂ ∧ pv / ps t₂ < pv / ps t₁ := by
  subst hp
  have q : 0 < pv := lt_of_le_of_ne z₁.pv0 h.symm
  exact ⟨by rw [(vlaga z₁).1, (vlaga z₂).1], T.mono ht, (n2_pada T pv q).2 (mem_Ici.2 h0) (mem_Ici.2 (by linarith)) ht⟩

/-- pomozno -/
theorem zg2 (T : ℝ) (h : 0 < T) : Zmes 101325 1 8 T 18 29 1000 (101325 - 1000) (1000 * 18 / (8 * T)) ((101325 - 1000) * 29 / (8 * T)) := by
  constructor <;> first | positivity | norm_num | skip
  all_goals (field_simp; norm_num)
example := kviz_navpicno tab (zg2 273 (by norm_num)) (by norm_num) le_rfl (show (0 : ℝ) < 22 by norm_num) 1 _ _ (zg2 295 (by norm_num)) rfl

/-- Pri φ = 0,8 je vsebnost vlage 80 % nasičene: razmerje je 0,799, odstopanje je pod 0,1 odstotne točke, ker je pv majhen v primerjavi s p.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#kviz-delez
besedilo: »pri $80\,\%$ je v zraku $80\,\%$ največje vsebnosti vlage $x_s = 3{,}77\,\mathrm{g/kg}$.« -/
theorem kviz_delez : |xv 101325 (0.8 * 611) / xv 101325 611 - 0.80| < 0.001 ∧ |1000 * xv 101325 611 - 3.77| < 0.005 := by constructor <;> norm_num [xv, abs_lt]

/-- Po segrevanju pri istem x: ocena 3,0/16,7 in natančna vrednost 488,8/2645 sta obe okoli 18 %, ne 80 %.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#kviz-po-segrevanju
besedilo: »Brez dodane vode ostane enaka $x$, ne $\varphi$. Pri $22\,^\circ\mathrm{C}$ je $x_s = 16{,}7\,\mathrm{g/kg}$, zato je $\varphi \approx 3{,}0/16{,}7 \approx 18\,\%$.« -/
theorem kviz_po_segrevanju : |1000 * xv 101325 2645 - 16.7| < 0.05 ∧ |(3.0 / 16.7 : ℝ) - 0.18| < 0.005 ∧ |(0.8 * 611 / 2645 : ℝ) - 0.18| < 0.005 ∧ (0.8 * 611 / 2645 : ℝ) ≠ 0.8 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [xv, abs_lt]

/-- Pri φ = 0,75 pri 31 °C zrak ni nasičen, ob površini z 22 °C pa je pv nad nasičenim tlakom; splošno je presežek pare pri površini s temperaturo s natanko tedaj, ko bi bil tam φ > 1.
trditev: UNI-ULFKKT-NDELOK/vlazen-zrak#kviz-kondenzacija
besedilo: »Kondenzacija se začne šele pri $\varphi = 100\,\%$ ob hladni površini, ne pri $75\,\%$.« -/
theorem kviz_kondenzacija {ps : ℝ → ℝ} (T : Tab ps) : (∀ pv s : ℝ, 0 ≤ s → (ps s < pv ↔ 1 < pv / ps s)) ∧ 0.75 * ps 31 < ps 31 ∧ |0.75 * ps 31 - 3371| < 0.5 ∧ ps 22 < 0.75 * ps 31 := by
  rw [T.t31, T.t22]
  refine ⟨fun pv s hs => ?_, by norm_num, by norm_num [abs_lt], by norm_num⟩
  have q : 0 < ps s := by have := T.mono.monotone hs; rw [T.t0] at this; linarith
  rw [lt_div_iff₀ q, one_mul]

example := (kviz_kondenzacija tab).1 3000 22 (by norm_num)

end Evklid.Lekcije.UNI_ULFKKT_NDELOK.VlazenZrak
