/-
vir: content/lessons/KEM-SS-1/topnost-in-sestava-raztopin.md
sha256: 054f873b76c20f3faa2ffb690a14d0adf63a2b1d84b9677307d28f4f595b4beb
Model: količine so realna števila v enotah lekcije (mase v g ali kg, prostornine v L, masna koncentracija in gostota v g/L, množinska
koncentracija v mol/L, topnost `S` v g na 100 g vode); enote so izpuščene, pretvorbe (mL, mg, m³) so faktorji. `delez t r = t / r` je
masni delež. Nasičena raztopina ima na vsakih 100 g vode `S` g topljenca. Pri izparevanju se ohrani masa topljenca, pri mešanju se
seštejejo mase (predpostavki lekcije). Zaokrožene vrednosti (≈ 0,524 = 52,4 %; 0,265 = 26,5 %; 35,9; 0,614; 132,1;
34,0) so dokazane z mejo pol enote zadnjega zapisanega mesta. Vrednosti topnosti so vzete iz lekcije, med točkama diagrama je
krivulja nadomeščena z daljico; pri 80 g da tetiva 47,45 °C, meja 1 °C pri »približno 48 °C« je zaradi odčitka z grafa.
Ni v Leanu: izmerjene topnosti, hidratacija in zgradba raztopine, kakšna je prenasičena raztopina, prekristalizacija kot postopek,
zakaj so plini v topli vodi slabše topni, poskusi in zgodbe, risbe, imena spojin.
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.KEM_SS_1.TopnostInSestavaRaztopin

/-- Masni delež: masa topljenca `t`, deljena z maso raztopine `r`. -/
noncomputable def delez (t r : ℝ) : ℝ := t / r

/-- Masni delež zmesi raztopin z deležema `w₁`, `w₂` in masama `m₁`, `m₂`. -/
noncomputable def zmes (w₁ m₁ w₂ m₂ : ℝ) : ℝ := delez (w₁ * m₁ + w₂ * m₂) (m₁ + m₂)

/-- Masni delež in masa topljenca.
pomozno -/
theorem delez_iff (w t r : ℝ) (hr : 0 < r) : w = delez t r ↔ t = w * r := by
  rw [delez, eq_div_iff hr.ne', eq_comm]

/-! ## Razlaga -/

/-- Pri 60 °C je v 100 g vode 110 g KNO₃, pri 20 °C 31,6 g: izloči se 78,4 g; pri NaCl (37,3 g in 36,0 g) malo več kot 1 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#izlocanje
besedilo: »Pri $60\,^\circ\mathrm{C}$ je raztopljenih $110\,\mathrm{g}$, pri $20\,^\circ\mathrm{C}$ ostane raztopljenih le $31{,}6\,\mathrm{g}$. Izloči se $110\,\mathrm{g} - 31{,}6\,\mathrm{g} = 78{,}4\,\mathrm{g}$ kristalov. Pri $\mathrm{NaCl}$ bi se izločilo le dober gram.« -/
theorem izlocanje (k n : ℝ) (hk : 31.6 + k = 110) (hn : 36 + n = 37.3) :
    k = 110 - 31.6 ∧ k = 78.4 ∧ 1 < n ∧ n < 1.5 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

example := izlocanje 78.4 1.3 (by norm_num) (by norm_num)

/-- Raztopina s `t` g topljenca v `v` g vode je nasičena pri topnosti `S`: `t / v = S / 100`. Njen delež je `S / (S + 100)`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#nasicena-delez
besedilo: »$$w = \frac{S}{S + 100\,\mathrm{g}}$$« -/
theorem nasicena_delez (S t v : ℝ) (hS : 0 ≤ S) (hv : 0 < v) (h : t / v = S / 100) : delez t (t + v) = S / (S + 100) := by
  have ht : t = S / 100 * v := by rw [← h]; field_simp
  rw [delez, ht]
  have : S + 100 ≠ 0 := by positivity
  field_simp

example := nasicena_delez 36 90 250 (by norm_num) (by norm_num) (by norm_num)

/-- KNO₃ pri 60 °C: delež je 110/210, na tri decimalke 0,524 oziroma 52,4 %.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kno3-delez
besedilo: »Topnost lahko odčitaš z diagrama. Pri $60\,^\circ\mathrm{C}$ je topnost $\mathrm{KNO_3}$ $110\,\mathrm{g}$, zato ima nasičena raztopina $w = \dfrac{110}{210} \approx 0{,}524 = 52{,}4\,\%$.« -/
theorem kno3_delez (w : ℝ) (h : w = delez 110 (110 + 100)) :
    w = 110 / 210 ∧ |w - 0.524| ≤ 0.0005 ∧ |100 * w - 52.4| ≤ 0.05 := by
  subst h
  refine ⟨by norm_num [delez], ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [delez]

example := kno3_delez (110 / 210) (by norm_num [delez])

/-- Prejeta in oddana toplota: raztopina z maso `m` in specifično toploto `c` se segreje za `ΔT`, kjer je `m c ΔT` razlika
hidratacijske in mrežne energije; segreje se natanko tedaj, ko je hidratacijska večja, ohladi, ko je mrežna večja.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#energijski-racun
besedilo: »Če se pri hidrataciji sprosti več energije, kot je porabi razbijanje kristala, se raztopina segreje, kot pri $\mathrm{NaOH}$. Če je razbijanje porabi več, se raztopina ohladi, kot pri $\mathrm{NH_4NO_3}$ v hladilnih vrečkah« -/
theorem energijski_racun (m c ΔT mrezna hidratacijska : ℝ) (hm : 0 < m) (hc : 0 < c)
    (h : m * c * ΔT = hidratacijska - mrezna) :
    (0 < ΔT ↔ mrezna < hidratacijska) ∧ (ΔT < 0 ↔ hidratacijska < mrezna) := by
  have hk : 0 < m * c := by positivity
  constructor
  · rw [← sub_pos (b := mrezna), ← h, mul_pos_iff_of_pos_left hk]
  · constructor
    · intro hT
      have := mul_neg_of_pos_of_neg hk hT
      linarith
    · intro hh
      by_contra hn
      have := mul_nonneg hk.le (not_lt.1 hn)
      linarith

example := energijski_racun 0.1 4200 10 800 5000 (by norm_num) (by norm_num) (by norm_num)

/-- CaCl₂: raztopina je električno nevtralna, zato je ionov z nabojem 1− dvakrat več kot ionov z nabojem 2+.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kloridni-ioni
besedilo: »V raztopini $\mathrm{CaCl_2}$ je kloridnih ionov dvakrat več kot kalcijevih.« -/
theorem kloridni_ioni (ca cl : ℕ) : (2 : ℤ) * ca + (-1) * cl = 0 ↔ cl = 2 * ca := by omega

/-- Masna koncentracija: če je v vsakem litru `γ` g topljenca, je v `V` litrih `m = γ V`, torej `γ = m / V`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#masna-koncentracija
besedilo: »$$\gamma = \frac{m_\mathrm{t}}{V}$$« -/
theorem masna_koncentracija (γ m V : ℝ) (hV : 0 < V) : γ = m / V ↔ m = γ * V := by rw [eq_div_iff hV.ne', eq_comm]

example := masna_koncentracija 35.9 35.9 1 (by norm_num)

/-- Iz `n = m / M`, `c = n / V` in `γ = m / V` sledi `c = γ / M`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#c-iz-gama
besedilo: »obe se nanašata na liter raztopine, razlikujeta se le v tem, ali topljenec štejemo v gramih ali v molih. Zato je $c = \gamma / M$.« -/
theorem c_iz_gama (c γ n m M V : ℝ) (hn : n = m / M) (hc : c = n / V) (hγ : γ = m / V) : c = γ / M := by
  rw [hc, hγ, hn, div_div, div_div, mul_comm]

example := c_iz_gama 0.5 20 1 40 40 2 (by norm_num) (by norm_num) (by norm_num)

/-- Liter raztopine ima maso `ρ · 1`, delež `w` je topljenec (`w ρ`).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#masa-litra
besedilo: »Liter raztopine ima maso $\rho \cdot 1\,\mathrm{L}$, od tega je delež $w$ topljenec:« -/
theorem masa_litra (w ρ r t : ℝ) (hρ : 0 < ρ) (hr : ρ = r / 1) (hw : w = delez t r) : r = ρ * 1 ∧ t = w * r ∧ t = w * ρ := by
  have h : r = ρ := by rw [hr, div_one]
  subst h
  have := (delez_iff w t r hρ).1 hw
  exact ⟨by ring, this, this⟩

example := masa_litra 0.035 1000 1000 35 (by norm_num) (by norm_num) (by norm_num [delez])

/-- Iz `w = m_t / m`, `ρ = m / V` in `γ = m_t / V` sledi `γ = w ρ`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#gama-iz-gostote
besedilo: »$$\gamma = w \cdot \rho$$« -/
theorem gama_iz_gostote (γ w ρ mt m V : ℝ) (hm : 0 < m) (hw : w = mt / m) (hρ : ρ = m / V) (hγ : γ = mt / V) :
    γ = w * ρ := by
  rw [hw, hρ, hγ]; field_simp

example := gama_iz_gostote 35 0.035 1000 35 1000 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Še množina `n = m_t / M`: `c = n / V = w ρ / M`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#c-iz-gostote
besedilo: »$$c = \frac{w \cdot \rho}{M}$$« -/
theorem c_iz_gostote (c n w ρ mt m M V : ℝ) (hm : 0 < m) (hw : w = mt / m) (hρ : ρ = m / V) (hn : n = mt / M) (hc : c = n / V) :
    c = w * ρ / M := by
  rw [← gama_iz_gostote _ w ρ mt m V hm hw hρ rfl]
  exact c_iz_gama c _ n mt M V hn hc rfl

example := c_iz_gostote 0.5 0.5 0.02 1000 20 1000 40 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Mililiter v litrih. -/
noncomputable def mL : ℝ := 1 / 1000

/-- 1,025 g na mililiter je 1025 g na liter.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#gostota-enota
besedilo: »Gostoto vstavi v $\mathrm{g/L}$: $1{,}025\,\mathrm{g/mL} = 1025\,\mathrm{g/L}$.« -/
theorem gostota_enota : 1.025 / mL = 1025 := by norm_num [mL]

/-- Izparevanje: ista masa topljenca `t` in manjša masa raztopine da `w₁ m₁ = w₂ m₂` in večji delež.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#izparevanje
besedilo: »Ko voda izhlapi, topljenec ostane: $w_1 m_1 = w_2 m_2$. To je isto pravilo kot pri redčenju, le da je zdaj $m_2$ manjša in $w_2$ večji.« -/
theorem izparevanje (t m₁ m₂ w₁ w₂ : ℝ) (ht : 0 < t) (h₂ : 0 < m₂) (hm : m₂ < m₁) (hw₁ : w₁ = delez t m₁)
    (hw₂ : w₂ = delez t m₂) : w₁ * m₁ = w₂ * m₂ ∧ w₁ < w₂ := by
  refine ⟨?_, ?_⟩
  · rw [← (delez_iff w₁ t m₁ (h₂.trans hm)).1 hw₁, ← (delez_iff w₂ t m₂ h₂).1 hw₂]
  · rw [hw₁, hw₂]; exact div_lt_div_of_pos_left ht h₂ hm

example := izparevanje 35 1000 350 0.035 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [delez])
  (by norm_num [delez])

/-- Mešanje: topljenca je `t₁ + t₂`, raztopine `m₁ + m₂`, zato je `w` obteženo povprečje deležev.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#mesanje
besedilo: »$$w = \frac{w_1 m_1 + w_2 m_2}{m_1 + m_2}$$« -/
theorem mesanje (t₁ t₂ m₁ m₂ w₁ w₂ w : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hw₁ : w₁ = delez t₁ m₁) (hw₂ : w₂ = delez t₂ m₂)
    (hw : w = delez (t₁ + t₂) (m₁ + m₂)) : w = (w₁ * m₁ + w₂ * m₂) / (m₁ + m₂) := by
  rw [hw, (delez_iff w₁ t₁ m₁ h₁).1 hw₁, (delez_iff w₂ t₂ m₂ h₂).1 hw₂, delez]

example := mesanje 75 10 300 200 0.25 0.05 0.17 (by norm_num) (by norm_num) (by norm_num [delez]) (by norm_num [delez])
  (by norm_num [delez])

/-- Povprečje deležev je delež zmesi natanko tedaj, ko sta masi enaki (ali pa sta že deleža enaka).
pomozno -/
theorem povprecje (w₁ m₁ w₂ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    zmes w₁ m₁ w₂ m₂ = (w₁ + w₂) / 2 ↔ m₁ = m₂ ∨ w₁ = w₂ := by
  have h : m₁ + m₂ ≠ 0 := by positivity
  rw [zmes, delez, div_eq_div_iff h two_ne_zero]
  constructor
  · intro h
    have : (m₁ - m₂) * (w₁ - w₂) = 0 := by linear_combination h
    rcases mul_eq_zero.1 this with h | h
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)
  · rintro (rfl | rfl) <;> ring

/-- Čista voda ima delež 0, čista sol 1 = 100 %; pri različnih deležih je povprečje pravilno natanko pri enakih masah.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#povprecje-delezev
besedilo: »Čista voda ima $w = 0$, dodana trdna sol pa je kot »raztopina« z $w = 100\,\%$. Odstotkov ne seštevaš. Povprečje različnih odstotkov je pravilno le, kadar sta masi raztopin enaki.« -/
theorem povprecje_delezev (m w₁ w₂ m₁ m₂ : ℝ) (hm : 0 < m) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hw : w₁ ≠ w₂) :
    delez 0 m = 0 ∧ delez m m = 100 / 100 ∧ (zmes w₁ m₁ w₂ m₂ = (w₁ + w₂) / 2 ↔ m₁ = m₂) := by
  refine ⟨by simp [delez], by rw [delez, div_self hm.ne']; norm_num, ?_⟩
  rw [povprecje w₁ m₁ w₂ m₂ h₁ h₂]
  exact ⟨fun h => h.resolve_right hw, Or.inl⟩

example := povprecje_delezev 1 0.25 0.05 300 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Henryjev zakon (topnost plina je sorazmerna s tlakom, `S = k p`): dvojni tlak da dvojno topnost, večji tlak večjo.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#henryjev-zakon
besedilo: »Večji tlak plina nad vodo topnost **poveča**: pri dvakrat večjem tlaku plina se raztopi približno dvakrat več plina.« -/
theorem henryjev_zakon (S : ℝ → ℝ) (k : ℝ) (hk : 0 < k) (h : ∀ p, S p = k * p) :
    (∀ p, S (2 * p) = 2 * S p) ∧ ∀ p q, p < q → S p < S q := by
  refine ⟨fun p => by rw [h, h]; ring, fun p q hpq => by rw [h, h]; exact mul_lt_mul_of_pos_left hpq hk⟩

example := (henryjev_zakon (fun p => 3 * p) 3 (by norm_num) fun _ => rfl).2 1 2 (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1, obrazec: delež nasičene raztopine; največja masa soli `t` je sorazmerna z maso vode `v`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer1-obrazec
besedilo: »$w = \dfrac{S}{S + 100\,\mathrm{g}}$; največja masa soli je sorazmerna z maso vode.« -/
theorem primer1_obrazec (S : ℝ) (hS : 0 ≤ S) (sol : ℝ → ℝ) (h : ∀ v, 0 < v → sol v / v = S / 100) :
    (∀ v, 0 < v → delez (sol v) (sol v + v) = S / (S + 100)) ∧ ∀ v k, 0 < v → 0 < k → sol (k * v) = k * sol v := by
  have hs : ∀ v, 0 < v → sol v = S / 100 * v := fun v hv => by rw [← h v hv]; field_simp
  refine ⟨fun v hv => nasicena_delez S _ v hS hv (h v hv), fun v k hv hk => ?_⟩
  rw [hs v hv, hs _ (by positivity)]; ring

example := (primer1_obrazec 36 (by norm_num) (fun v => 36 / 100 * v) fun v hv => by field_simp).2 100 2.5 (by norm_num)
  (by norm_num)

/-- Primer 1, korak 1: masa nasičene raztopine iz 100 g vode je 136 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer1-masa
besedilo: »Masa nasičene raztopine iz $100\,\mathrm{g}$ vode: $36{,}0\,\mathrm{g} + 100\,\mathrm{g} = 136\,\mathrm{g}$, ker tudi sol prispeva k masi raztopine.« -/
theorem primer1_masa (r : ℝ) (h : r = 36.0 + 100) : r = 136 := by rw [h]; norm_num

example := primer1_masa 136 (by norm_num)

/-- Primer 1, korak 2: delež je 36,0/136, na tri decimalke 0,265 oziroma 26,5 %.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer1-delez
besedilo: »$$w = \frac{36{,}0}{136} \approx 0{,}265 = 26{,}5\,\%$$« -/
theorem primer1_delez (w : ℝ) (h : w = delez 36.0 (36.0 + 100)) :
    w = 36.0 / 136 ∧ |w - 0.265| ≤ 0.0005 ∧ |100 * w - 26.5| ≤ 0.05 := by
  subst h
  refine ⟨by norm_num [delez], ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [delez]

example := primer1_delez (36 / 136) (by norm_num [delez])

/-- Primer 1, korak 3: 250 g vode je 2,5-krat 100 g, zato se raztopi 2,5 · 36,0 = 90,0 g soli.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer1-masa-soli
besedilo: »Vode je $2{,}5$-krat več kot $100\,\mathrm{g}$, zato raztopi $2{,}5$-krat več soli: $m_\mathrm{t} = 2{,}5 \cdot 36{,}0\,\mathrm{g} = 90{,}0\,\mathrm{g}$.« -/
theorem primer1_masa_soli (t : ℝ) (h : t / 250 = 36.0 / 100) : (250 : ℝ) = 2.5 * 100 ∧ t = 2.5 * 36.0 ∧ t = 90.0 := by
  refine ⟨by norm_num, ?_, ?_⟩ <;> linarith

example := primer1_masa_soli 90 (by norm_num)

/-- Primer 1, odgovor: delež nasičene raztopine iz 250 g vode je (na desetinko odstotka) 26,5 %, soli je 90,0 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer1-odgovor
besedilo: »nasičena raztopina $\mathrm{NaCl}$ ima pri $20\,^\circ\mathrm{C}$ masni delež $26{,}5\,\%$; v $250\,\mathrm{g}$ vode se raztopi največ $90{,}0\,\mathrm{g}$ soli.« -/
theorem primer1_odgovor (t : ℝ) (h : t / 250 = 36.0 / 100) : |100 * delez t (t + 250) - 26.5| ≤ 0.05 ∧ t = 90.0 := by
  have ht := (primer1_masa_soli t h).2.2
  refine ⟨?_, ht⟩
  rw [ht, abs_le]; constructor <;> norm_num [delez]

example := primer1_odgovor 90 (by norm_num)

/-- Primer 2, obrazec: `γ = w ρ`, nato `c = γ / M`; oboje iz mase topljenca `m_t`, mase `m` in prostornine `V` raztopine.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer2-obrazec
besedilo: »$\gamma = w \cdot \rho$, nato $c = \dfrac{\gamma}{M}$« -/
theorem primer2_obrazec (mt m V M : ℝ) (hm : 0 < m) : mt / V = delez mt m * (m / V) ∧ mt / M / V = mt / V / M :=
  ⟨gama_iz_gostote _ _ _ mt m V hm rfl rfl rfl, by rw [div_right_comm]⟩

example := primer2_obrazec 35 1000 1 58.44 (by norm_num)

/-- Primer 2, korak 1: masa enega litra (1000 mL) morske vode z gostoto 1,025 g/mL je 1025 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer2-gostota
besedilo: »Liter morske vode ima maso $1025\,\mathrm{g}$, zato gostoto pišemo v $\mathrm{g/L}$.« -/
theorem primer2_gostota (m : ℝ) (h : 1.025 = m / 1000) : m = 1025 := by norm_num at h; linarith

example := primer2_gostota 1025 (by norm_num)

/-- Primer 2, korak 2: 0,035 · 1025 = 35,875, na desetinko 35,9.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer2-gama
besedilo: »$$\gamma = 0{,}035 \cdot 1025 \approx 35{,}9\,\mathrm{g/L}$$« -/
theorem primer2_gama (γ : ℝ) (h : γ = 3.5 / 100 * (1.025 / mL)) : γ = 0.035 * 1025 ∧ |γ - 35.9| ≤ 0.05 := by
  subst h
  refine ⟨by norm_num [mL], ?_⟩
  rw [abs_le]; constructor <;> norm_num [mL]

example := primer2_gama 35.875 (by norm_num [mL])

/-- Primer 2, korak 3: 35,9/58,44 je na tri decimalke 0,614; enako da nezaokrožena masna koncentracija.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer2-c
besedilo: »$$c = \frac{35{,}9}{58{,}44} \approx 0{,}614\,\mathrm{mol/L}$$« -/
theorem primer2_c : |(35.9 / 58.44 : ℝ) - 0.614| ≤ 0.0005 ∧ |(0.035 * 1025 / 58.44 : ℝ) - 0.614| ≤ 0.0005 := by
  constructor <;> rw [abs_le] <;> constructor <;> norm_num

/-- Primer 2, odgovor: 35,9 g/L in 0,614 mol/L (na zapisana mesta).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer2-odgovor
besedilo: »v morski vodi je $35{,}9\,\mathrm{g/L}$ oziroma $0{,}614\,\mathrm{mol/L}$ $\mathrm{NaCl}$.« -/
theorem primer2_odgovor (γ c : ℝ) (h : γ = 3.5 / 100 * (1.025 / mL)) (hc : c = γ / 58.44) :
    |γ - 35.9| ≤ 0.05 ∧ |c - 0.614| ≤ 0.0005 := by
  obtain ⟨h1, h2⟩ := primer2_gama γ h
  exact ⟨h2, by rw [hc, h1]; exact primer2_c.2⟩

example := primer2_odgovor 35.875 (35.875 / 58.44) (by norm_num [mL]) rfl

/-- Primer 3, obrazec: sol ostane, izhlapela voda `v` je razlika mas `m₁ - m₂`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer3-obrazec
besedilo: »$w_1 m_1 = w_2 m_2$; izhlapela voda je $m_1 - m_2$.« -/
theorem primer3_obrazec (t m₁ m₂ v w₁ w₂ : ℝ) (h₂ : 0 < m₂) (hv : 0 < v) (hm : m₁ = m₂ + v) (hw₁ : w₁ = delez t m₁)
    (hw₂ : w₂ = delez t m₂) : w₁ * m₁ = w₂ * m₂ ∧ v = m₁ - m₂ := by
  refine ⟨?_, by linarith⟩
  rw [← (delez_iff w₁ t m₁ (by linarith)).1 hw₁, ← (delez_iff w₂ t m₂ h₂).1 hw₂]

example := primer3_obrazec 35 1000 350 650 0.035 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [delez])
  (by norm_num [delez])

/-- Primer 3, korak 1: soli je 35 kg.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer3-sol
besedilo: »Sol ne izhlapi, zato se njena masa ohrani: $m_\mathrm{t} = 0{,}035 \cdot 1000\,\mathrm{kg} = 35\,\mathrm{kg}$.« -/
theorem primer3_sol (t : ℝ) (h : 3.5 / 100 = delez t 1000) : t = 0.035 * 1000 ∧ t = 35 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  constructor <;> linarith

example := primer3_sol 35 (by norm_num [delez])

/-- Primer 3, korak 2: raztopina s 35 kg soli je nasičena pri masi 35/0,265, na desetinko 132,1 kg.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer3-masa
besedilo: »$$m_2 = \frac{35\,\mathrm{kg}}{0{,}265} \approx 132{,}1\,\mathrm{kg}$$« -/
theorem primer3_masa (m₂ : ℝ) (hm : 0 < m₂) (h : 0.265 = delez 35 m₂) : m₂ = 35 / 0.265 ∧ |m₂ - 132.1| ≤ 0.05 := by
  rw [delez_iff _ _ _ hm] at h
  have h1 : m₂ = 35 / 0.265 := by rw [eq_div_iff (by norm_num)]; linarith
  refine ⟨h1, ?_⟩
  rw [h1, abs_le]; constructor <;> norm_num

example := primer3_masa (35 / 0.265) (by norm_num) (by norm_num [delez])

/-- Primer 3, korak 3: 1000 - 132,1 = 867,9.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer3-voda
besedilo: »Razlika je izhlapela voda: $1000 - 132{,}1 = 867{,}9$, torej $867{,}9\,\mathrm{kg}$.« -/
theorem primer3_voda : (1000 - 132.1 : ℝ) = 867.9 ∧ |(1000 - 35 / 0.265 : ℝ) - 867.9| ≤ 0.05 := by
  refine ⟨by norm_num, ?_⟩
  rw [abs_le]; constructor <;> norm_num

/-- Primer 3, odgovor: izhlapela voda `v` je približno 868 kg, kar je malo manj kot 87 % mase morske vode.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer3-odgovor
besedilo: »izhlapeti mora približno $868\,\mathrm{kg}$ vode, skoraj $87\,\%$ mase morske vode.« -/
theorem primer3_odgovor (v : ℝ) (h : 0.035 * 1000 = 0.265 * (1000 - v)) :
    |v - 868| ≤ 0.5 ∧ v / 1000 < 87 / 100 ∧ 86.5 / 100 < v / 1000 := by
  have h1 : v = 1000 - 35 / 0.265 := by norm_num at h ⊢; linarith
  rw [h1, abs_le]; norm_num

example := primer3_odgovor (1000 - 35 / 0.265) (by norm_num)

/-- Primer 4, obrazec: delež zmesi je edini `w`, pri katerem ima zmes `m₁ + m₂` toliko topljenca kot obe raztopini skupaj.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer4-obrazec
besedilo: »$w = \dfrac{w_1 m_1 + w_2 m_2}{m_1 + m_2}$« -/
theorem primer4_obrazec (w w₁ m₁ w₂ m₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) :
    w = (w₁ * m₁ + w₂ * m₂) / (m₁ + m₂) ↔ w * (m₁ + m₂) = w₁ * m₁ + w₂ * m₂ := by
  rw [eq_div_iff (by positivity)]

example := primer4_obrazec 0.17 0.25 300 0.05 200 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: v 300 kg slanice s 25 % je 75 kg soli.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer4-prva
besedilo: »Sol v prvi slanici: $0{,}25 \cdot 300\,\mathrm{kg} = 75\,\mathrm{kg}$.« -/
theorem primer4_prva (t : ℝ) (h : 25 / 100 = delez t 300) : t = 0.25 * 300 ∧ t = 75 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  constructor <;> linarith

example := primer4_prva 75 (by norm_num [delez])

/-- Primer 4, korak 2: v 200 kg slanice s 5 % je 10 kg soli.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer4-druga
besedilo: »Sol v drugi slanici: $0{,}05 \cdot 200\,\mathrm{kg} = 10\,\mathrm{kg}$.« -/
theorem primer4_druga (t : ℝ) (h : 5 / 100 = delez t 200) : t = 0.05 * 200 ∧ t = 10 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  constructor <;> linarith

example := primer4_druga 10 (by norm_num [delez])

/-- Primer 4: delež zmesi je 85/500 = 0,17 = 17 %.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer4-zmes
besedilo: »$$w = \frac{85\,\mathrm{kg}}{500\,\mathrm{kg}} = 0{,}17 = 17\,\%$$« -/
theorem primer4_zmes : zmes 0.25 300 0.05 200 = 85 / 500 ∧ zmes 0.25 300 0.05 200 = 0.17 ∧ (0.17 : ℝ) = 17 / 100 := by
  norm_num [zmes, delez]

/-- Primer 4: 17 % je bliže 25 % kot 5 %, ker je močnejše slanice več; 15 % bi dobili natanko pri enakih masah.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#primer4-blizje
besedilo: »Bližje je $25\,\%$, ker je močnejše slanice več. Povprečje $15\,\%$ bi veljalo le pri enakih masah.« -/
theorem primer4_blizje : |zmes 0.25 300 0.05 200 - 0.25| < |zmes 0.25 300 0.05 200 - 0.05| ∧ (200 : ℝ) < 300 ∧
    ∀ m₁ m₂ : ℝ, 0 < m₁ → 0 < m₂ → (zmes 0.25 m₁ 0.05 m₂ = 15 / 100 ↔ m₁ = m₂) := by
  refine ⟨by rw [primer4_zmes.2.1]; norm_num [abs_of_neg, abs_of_pos], by norm_num, fun m₁ m₂ h₁ h₂ => ?_⟩
  have h := (povprecje_delezev 1 0.25 0.05 m₁ m₂ one_pos h₁ h₂ (by norm_num)).2.2
  rw [← h]; norm_num

example := primer4_blizje.2.2 200 200 (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Delež nasičene raztopine je približno 26,5 % in ne 36 %; `S` je iz deleža `100 w / (1 - w)`, kar ni `100 w`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#napaka-topnost
besedilo: »Topnost se nanaša na $100\,\mathrm{g}$ vode, masni delež na raztopino, ki ima $136\,\mathrm{g}$. Pravilno: $w = 26{,}5\,\%$. Obratno iz $w$ ne dobiš topnosti, če ga samo pomnožiš s $100$.« -/
theorem napaka_topnost (S w : ℝ) (hS : 0 < S) (hw : w = S / (S + 100)) :
    (36 + 100 : ℝ) = 136 ∧ |100 * delez 36 (36 + 100) - 26.5| ≤ 0.05 ∧ delez 36 (36 + 100) ≠ 36 / 100 ∧
      S = 100 * w / (1 - w) ∧ 100 * w < S := by
  have h0 : S + 100 ≠ 0 := by positivity
  refine ⟨by norm_num, ?_, by norm_num [delez], ?_, ?_⟩
  · rw [abs_le]; constructor <;> norm_num [delez]
  · have : 1 - w = 100 / (S + 100) := by rw [hw]; field_simp; ring
    rw [this, hw]; field_simp
  · rw [hw, ← mul_div_assoc, div_lt_iff₀ (by positivity)]; nlinarith

example := napaka_topnost 100 0.5 (by norm_num) (by norm_num)

/-- 300 kg s 25 % in 200 kg s 5 % ne da 15 % (povprečje) in ne 30 % (vsota).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#napaka-povprecje
besedilo: »$300\,\mathrm{kg}$ $25\,\%$ in $200\,\mathrm{kg}$ $5\,\%$ slanice ne dasta $15\,\%$ ali $30\,\%$. Seštej mase topljenca in mase raztopin, šele nato deli.« -/
theorem napaka_povprecje : ((25 + 5) / 2 : ℝ) = 15 ∧ (25 + 5 : ℝ) = 30 ∧ zmes 0.25 300 0.05 200 ≠ 15 / 100 ∧
    zmes 0.25 300 0.05 200 ≠ 30 / 100 ∧ zmes 0.25 300 0.05 200 = (0.25 * 300 + 0.05 * 200) / (300 + 200) := by
  norm_num [zmes, delez]

/-- Dodamo `d` soli v raztopino s `t` topljenca in maso `r`: pravi delež je `(t + d)/(r + d)`; brez `d` v imenovalcu je prevelik.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#napaka-dodana-sol
besedilo: »Ko v raztopino streseš trdno sol, se poveča masa topljenca in tudi masa raztopine. Če prišteješ sol samo v števec, je rezultat prevelik.« -/
theorem napaka_dodana_sol (t r d : ℝ) (ht : 0 ≤ t) (hr : 0 < r) (hd : 0 < d) :
    t < t + d ∧ r < r + d ∧ delez (t + d) (r + d) < delez (t + d) r :=
  ⟨by linarith, by linarith, div_lt_div_of_pos_left (by positivity) hr (by linarith)⟩

example := napaka_dodana_sol 40 400 50 (by norm_num) (by norm_num) (by norm_num)

/-- Gostota v g/mL da tisočkrat premajhno koncentracijo: 0,000614 namesto 0,614 (na zapisana mesta).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#napaka-gostota
besedilo: »Z gostoto v $\mathrm{g/mL}$ dobiš tisočkrat premajhno koncentracijo ($0{,}000614$ namesto $0{,}614\,\mathrm{mol/L}$). Pred računom gostoto pretvori v $\mathrm{g/L}$.« -/
theorem napaka_gostota : (∀ w ρ M : ℝ, w * ρ / M = w * (ρ / mL) / M / 1000) ∧
    |(0.035 * 1.025 / 58.44 : ℝ) - 0.000614| ≤ 0.0000005 ∧ |0.035 * (1.025 / mL) / 58.44 - 0.614| ≤ 0.0005 := by
  refine ⟨fun w ρ M => by rw [mL]; ring, ?_, ?_⟩ <;> rw [abs_le] <;> constructor <;> norm_num [mL]

/-! ## Povzetek -/

/-- Iz deleža nasičene raztopine dobimo topnost nazaj: `w = S/(S + 100)` natanko tedaj, ko je `S (1 - w) = 100 w`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#povzetek-delez
besedilo: »$$w = \frac{S}{S + 100\,\mathrm{g}}$$« -/
theorem povzetek_delez (S w : ℝ) (hS : 0 ≤ S) : w = S / (S + 100) ↔ S * (1 - w) = 100 * w := by
  rw [eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := povzetek_delez 36 (36 / 136) (by norm_num)

/-- Pretvorbi z gostoto (v g/L): `γ = w ρ` in `c = γ / M`.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#povzetek-pretvorbe
besedilo: »$$\gamma = w \cdot \rho \qquad c = \frac{\gamma}{M}$$« -/
theorem povzetek_pretvorbe (γ c w ρ mt m M V : ℝ) (hm : 0 < m) (hw : w = mt / m) (hρ : ρ = m / V) (hγ : γ = mt / V)
    (hc : c = mt / M / V) : γ = w * ρ ∧ c = γ / M :=
  ⟨gama_iz_gostote γ w ρ mt m V hm hw hρ hγ, c_iz_gama c γ (mt / M) mt M V rfl hc hγ⟩

example := povzetek_pretvorbe 20 0.5 0.02 1000 20 1000 40 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Preveri se -/

/-- Pri 60 °C se raztopi do 110 g, kar je več kot 80 g; do nasičenja manjka 30 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-nenasicena
besedilo: »Pri $60\,^\circ\mathrm{C}$ je topnost $110\,\mathrm{g}$, več kot $80\,\mathrm{g}$: raztopina je takrat še nenasičena.« -/
theorem kviz_nenasicena (S : ℝ) (h : S = 110) : 80 < S ∧ delez 80 (80 + 100) < delez S (S + 100) := by
  subst h; norm_num [delez]

example := kviz_nenasicena 110 rfl

/-- Pri 20 °C je topnost 31,6 g (okoli 32 g), manj kot 80 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-dvajset
besedilo: »Pri $20\,^\circ\mathrm{C}$ je topnost le okoli $32\,\mathrm{g}$« -/
theorem kviz_dvajset (S : ℝ) (h : S = 31.6) : |S - 32| ≤ 0.5 ∧ S < 80 := by
  subst h; norm_num [abs_le]

example := kviz_dvajset 31.6 rfl

/-- Daljica diagrama med (40, 63,9) in (50, 85,5) doseže 80 g pri približno 48 °C (na stopinjo natančno).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-presecisce
besedilo: »Kristali se začnejo izločati, ko raztopina postane nasičena: tam, kjer vodoravnica pri $80\,\mathrm{g}$ seka krivuljo, to je pri približno $48\,^\circ\mathrm{C}$.« -/
theorem kviz_presecisce (t : ℝ) (h : 63.9 + (85.5 - 63.9) / (50 - 40) * (t - 40) = 80) :
    |t - 48| ≤ 1 ∧ 40 < t ∧ t < 50 ∧ ∀ s, t < s → 80 < 63.9 + (85.5 - 63.9) / (50 - 40) * (s - 40) := by
  norm_num at h ⊢
  refine ⟨?_, by linarith, by linarith, fun s hs => by linarith⟩
  rw [abs_le]; constructor <;> linarith

example := (kviz_presecisce (40 + 16.1 / 2.16) (by norm_num)).2.2.2 60 (by norm_num)

/-- 7400 je v gramih: 3,7 mg/L · 2 000 000 L = 7 400 000 mg = 7,4 kg (1 kg = 10⁶ mg, 1 g = 10³ mg).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-grami
besedilo: »To so grami. $3{,}7\,\mathrm{mg/L} \cdot 2\,000\,000\,\mathrm{L} = 7\,400\,000\,\mathrm{mg} = 7{,}4\,\mathrm{kg}$.« -/
theorem kviz_grami : (3.7 * 2000000 : ℝ) = 7400000 ∧ (7400000 / 10 ^ 6 : ℝ) = 7.4 ∧ (7400000 / 10 ^ 3 : ℝ) = 7400 := by
  norm_num

/-- 22,6 kg je masa vsega kisika pri 10 °C; uide le razlika topnosti.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-vsa-topnost
besedilo: »Uporabil si vso topnost pri $10\,^\circ\mathrm{C}$. Uide le razlika med topnostma.« -/
theorem kviz_vsa_topnost : (11.3 * (2000 * 1000) / 10 ^ 6 : ℝ) = 22.6 ∧
    ((11.3 - 7.6) * (2000 * 1000) / 10 ^ 6 : ℝ) ≠ 22.6 := by norm_num

/-- Kubični meter (10³ dm³ = 10³ L) je 1000 L; z 1 L bi dobili 0,0074.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-kubicni-meter
besedilo: »$1\,\mathrm{m^3}$ je $1000\,\mathrm{L}$, ne $1\,\mathrm{L}$.« -/
theorem kviz_kubicni_meter : (10 ^ 3 : ℝ) = 1000 ∧ (10 ^ 3 : ℝ) ≠ 1 ∧ ((11.3 - 7.6) * (2000 * 1) / 10 ^ 6 : ℝ) = 0.0074 := by
  norm_num

/-- Iz vsakega litra uide 11,3 - 7,6 = 3,7 mg, iz 2000 m³ skupaj 7 400 000 mg = 7,4 kg.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-kisik
besedilo: »Uide razlika: $11{,}3 - 7{,}6 = 3{,}7\,\mathrm{mg}$ na liter. $2000\,\mathrm{m^3} = 2\,000\,000\,\mathrm{L}$, torej $7\,400\,000\,\mathrm{mg} = 7{,}4\,\mathrm{kg}$ kisika.« -/
theorem kviz_kisik (x : ℝ) (h : 7.6 + x = 11.3) : x = 11.3 - 7.6 ∧ x = 3.7 ∧ (2000 * 1000 : ℝ) = 2000000 ∧
    x * (2000 * 1000) = 7400000 ∧ (7400000 / 10 ^ 6 : ℝ) = 7.4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num at h ⊢ <;> linarith

example := kviz_kisik 3.7 (by norm_num)

/-- Topnost kisika po preglednici (0, 10, 20, 30 °C), v mg na liter. -/
noncomputable def kisik : Fin 4 → ℝ := ![14.6, 11.3, 9.1, 7.6]

/-- V preglednici topnost kisika z višjo temperaturo ves čas pada; pri 30 °C je 7,6 mg, pri 10 °C 11,3 mg.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-topnost-plina
besedilo: »pri $30\,^\circ\mathrm{C}$ je v litru vode le $7{,}6\,\mathrm{mg}$ kisika, pri $10\,^\circ\mathrm{C}$ pa $11{,}3\,\mathrm{mg}$.« -/
theorem kviz_topnost_plina : StrictAnti kisik ∧ kisik 3 = 7.6 ∧ kisik 1 = 11.3 ∧ kisik 3 < kisik 1 := by
  refine ⟨?_, rfl, rfl, by norm_num [kisik]⟩
  rw [Fin.strictAnti_iff_succ_lt]
  intro i
  fin_cases i <;> norm_num [kisik]

/-- 25,4 g je soli v 100 g raztopine; v 100 g vode je je več.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-kcl-delez
besedilo: »To je masni delež, preračunan na $100\,\mathrm{g}$ raztopine, ne na $100\,\mathrm{g}$ vode.« -/
theorem kviz_kcl_delez (S : ℝ) (h : S / 100 = 25.4 / (100 - 25.4)) : delez 25.4 100 = 25.4 / 100 ∧ 25.4 < S := by
  refine ⟨rfl, ?_⟩
  norm_num at h ⊢; linarith

example := kviz_kcl_delez (2540 / 74.6) (by norm_num)

/-- 74,6 g je voda v 100 g raztopine; topnost KCl je drugačna.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-kcl-voda
besedilo: »To je masa vode v $100\,\mathrm{g}$ raztopine. Topnost je masa soli na $100\,\mathrm{g}$ vode.« -/
theorem kviz_kcl_voda (v S : ℝ) (hv : 25.4 + v = 100) (h : S / 100 = 25.4 / v) : v = 74.6 ∧ S ≠ 74.6 := by
  have h1 : v = 74.6 := by norm_num at hv ⊢; linarith
  subst h1
  refine ⟨rfl, fun h2 => ?_⟩
  rw [h2] at h; norm_num at h

example := kviz_kcl_voda 74.6 (2540 / 74.6) (by norm_num) (by norm_num)

/-- Iz deleža 25,4 % je topnost KCl 25,4/74,6 · 100, na desetinko 34,0 g.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-kcl
besedilo: »V $100\,\mathrm{g}$ raztopine je $25{,}4\,\mathrm{g}$ $\mathrm{KCl}$ in $74{,}6\,\mathrm{g}$ vode. Na $100\,\mathrm{g}$ vode: $S = \dfrac{25{,}4}{74{,}6} \cdot 100\,\mathrm{g} \approx 34{,}0\,\mathrm{g}$.« -/
theorem kviz_kcl (v S : ℝ) (hv : 25.4 + v = 100) (h : S / 100 = 25.4 / v) :
    v = 74.6 ∧ S = 25.4 / 74.6 * 100 ∧ |S - 34.0| ≤ 0.05 := by
  have h1 := (kviz_kcl_voda v S hv h).1
  subst h1
  have h2 : S = 25.4 / 74.6 * 100 := by linarith
  refine ⟨rfl, h2, ?_⟩
  rw [h2, abs_le]; constructor <;> norm_num

example := kviz_kcl 74.6 (2540 / 74.6) (by norm_num) (by norm_num)

/-- 22,5 % je 90/400: sol ni prišteta k masi raztopine, ki je 450 kg.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-slanica-imenovalec
besedilo: »Sol si prištel k topljencu, ne pa tudi k masi raztopine. Nova masa raztopine je $450\,\mathrm{kg}$.« -/
theorem kviz_slanica_imenovalec : (90 / 400 : ℝ) = 22.5 / 100 ∧ (400 + 50 : ℝ) = 450 ∧ delez 90 (400 + 50) ≠ 22.5 / 100 := by
  norm_num [delez]

/-- 11,1 % je (na desetinko) samo dodana sol, 50/450; 10 % od 400 kg je 40 kg prejšnje soli.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-slanica-prejsnja
besedilo: »Upošteval si samo dodano sol in pozabil na $40\,\mathrm{kg}$ soli, ki je bila v slanici že prej.« -/
theorem kviz_slanica_prejsnja : |(100 * (50 / 450) : ℝ) - 11.1| ≤ 0.05 ∧ (10 / 100 * 400 : ℝ) = 40 ∧
    delez (40 + 50) (400 + 50) ≠ 50 / 450 := by
  refine ⟨?_, by norm_num, by norm_num [delez]⟩
  rw [abs_le]; constructor <;> norm_num

/-- Slanica: soli 40 + 50 = 90 kg, raztopine 450 kg, delež 20 %.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-slanica
besedilo: »Soli je $40\,\mathrm{kg} + 50\,\mathrm{kg} = 90\,\mathrm{kg}$, slanice $400\,\mathrm{kg} + 50\,\mathrm{kg} = 450\,\mathrm{kg}$. $w = \dfrac{90}{450} = 0{,}20 = 20\,\%$.« -/
theorem kviz_slanica (t : ℝ) (h : 10 / 100 = delez t 400) :
    t + 50 = 40 + 50 ∧ t + 50 = 90 ∧ (400 + 50 : ℝ) = 450 ∧ delez (t + 50) (400 + 50) = 90 / 450 ∧
      delez (t + 50) (400 + 50) = 0.20 ∧ (0.20 : ℝ) = 20 / 100 := by
  rw [delez_iff _ _ _ (by norm_num)] at h
  have ht : t = 40 := by linarith
  subst ht; norm_num [delez]

example := kviz_slanica 40 (by norm_num [delez])

/-- Na⁺ in Cl⁻: v nevtralni raztopini je kationov in anionov enako.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-nacl
besedilo: »Ion $\mathrm{Na^+}$ ima naboj $1+$, kationov in anionov pa bi bilo enako.« -/
theorem kviz_nacl (k a : ℕ) : (1 : ℤ) * k + (-1) * a = 0 ↔ k = a := by omega

/-- Na₂SO₄: ioni z nabojema 1+ in 2−, kationov je dvakrat več kot anionov; na sliki (3 kationi, 6 anionov) je obratno.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-na2so4
besedilo: »Tu bi bilo kationov dvakrat več kot anionov, kation bi imel naboj $1+$, anion $2-$. Na sliki je obratno.« -/
theorem kviz_na2so4 : (∀ k a : ℕ, (1 : ℤ) * k + (-2) * a = 0 ↔ k = 2 * a) ∧ ¬ (3 = 2 * 6) ∧ 6 = 2 * 3 := by
  refine ⟨fun k a => by omega, by decide, rfl⟩

/-- AlCl₃: na vsak kation z nabojem 3+ pridejo trije anioni; na sliki sta dva (6 : 3).
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-alcl3
besedilo: »Ion $\mathrm{Al^{3+}}$ ima naboj $3+$, na vsak kation pa bi prišli trije anioni. Na sliki sta dva.« -/
theorem kviz_alcl3 : (∀ k a : ℕ, (3 : ℤ) * k + (-1) * a = 0 ↔ a = 3 * k) ∧ 6 = 2 * 3 ∧ ¬ (6 = 3 * 3) := by
  refine ⟨fun k a => by omega, rfl, by decide⟩

/-- 3 kationi 2+ in 6 anionov 1−: razmerje 1 : 2, vsota nabojev 0; tako razmerje dajo ioni Mg²⁺ in Cl⁻ v vsaki nevtralni raztopini.
trditev: KEM-SS-1/topnost-in-sestava-raztopin#kviz-mgcl2
besedilo: »Na sliki so $3$ kationi z nabojem $2+$ in $6$ anionov z nabojem $1-$: razmerje $1 : 2$, vsota nabojev $3 \cdot 2 - 6 \cdot 1 = 0$. To ustreza ionom $\mathrm{Mg^{2+}}$ in $\mathrm{Cl^-}$, torej $\mathrm{MgCl_2}$. Ioni so posamični in razpršeni, ker jih je voda hidratirala.« -/
theorem kviz_mgcl2 : (3 * 2 - 6 * 1 : ℤ) = 0 ∧ (3 / 6 : ℚ) = 1 / 2 ∧
    ∀ mg cl : ℕ, (2 : ℤ) * mg + (-1) * cl = 0 ↔ cl = 2 * mg := by
  refine ⟨by norm_num, by norm_num, fun mg cl => by omega⟩

end Evklid.Lekcije.KEM_SS_1.TopnostInSestavaRaztopin
