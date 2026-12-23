/-
vir: content/lessons/FIZ-SS-2/notranja-energija-in-toplota.md
sha256: 5f3d7bae7138f157517d9e3bfe9953a1e662c5708c7f54ff05aea025f712a4d0
Model: količine so realna števila v osnovnih enotah SI (J, kg, K), temperature t v °C, enote so izpuščene; `kJ`, `MJ` sta
faktorja. `Segr m c t₁ t₂` = mc(t₂ − t₁) je toplota za segrevanje brez faznega prehoda, `Preh m q` = mq toplota faznega
prehoda oziroma gorenja; obrazca sta izpeljana iz sorazmernosti z maso (in s spremembo temperature), kot v lekciji.
Zakoni v predpostavkah: ohranitev energije (ΔW = A + Q; v kalorimetru je vsota spremenjenih notranjih energij 0). Specifične
toplote so podatki lekcije: `cv` 4200, `cl` 2100, `cFe` 450, `qt` 334 000, `qi` 2 260 000. »≈« je dokazan z mejami na
zapisana mesta; t_k = 74,2 °C je v lekciji zapisan z »=«, dokazana je meja.
Ni v Leanu: izmerjene specifične toplote in sežigne toplote, kaj se dogaja z delci pri faznih prehodih, da temperatura med
faznim prehodom stoji, vpliv tlaka na vrelišče (izkustvo), razlika med pojmoma toplota in temperatura, prepoznavanje kovine,
risbe, simulacija, analogija s potjo (razen razmerij), izmerjena moč gorilnika.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.FIZ_SS_2.NotranjaEnergijaInToplota

/-- Toplota za segrevanje mase m s specifično toploto c od t₁ do t₂. -/
def Segr (m c t₁ t₂ : ℝ) : ℝ := m * c * (t₂ - t₁)
/-- Toplota, sorazmerna z maso: talilna, izparilna ali sežigna. -/
def Preh (m q : ℝ) : ℝ := m * q
/-- Kilojoule v joulih. -/
def kJ : ℝ := 1000
/-- Megajoule v joulih. -/
def MJ : ℝ := 1000000
/-- Specifična toplota vode. -/
def cv : ℝ := 4200
/-- Specifična toplota ledu. -/
def cl : ℝ := 2100
/-- Specifična toplota železa. -/
def cFe : ℝ := 450
/-- Specifična talilna toplota ledu. -/
def qt : ℝ := 334000
/-- Specifična izparilna toplota vode. -/
def qi : ℝ := 2260000

/-! ## Razlaga 1 do 3 -/

/-- 1. Dva kilograma, deset kelvinov, na kilogram in kelvin 4200 J.
trditev: FIZ-SS-2/notranja-energija-in-toplota#prvi-racun
besedilo: »$$Q = 2 \cdot 10 \cdot 4200\,\text{J} = 84\,000\,\text{J}$$« -/
theorem prvi_racun (t : ℝ) : Segr 2 cv t (t + 10) = 2 * 10 * 4200 ∧ Segr 2 cv t (t + 10) = 84000 := by
  unfold Segr cv; constructor <;> ring

/-- 1. Dvakratna masa in dvakratna sprememba temperature.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sorazmernost
besedilo: »Dvakrat več vode potrebuje dvakrat več energije, dvakrat večje segretje prav tako. Energija je sorazmerna z maso in s spremembo temperature.« -/
theorem sorazmernost (m c t d : ℝ) : Segr (2 * m) c t (t + d) = 2 * Segr m c t (t + d) ∧
    Segr m c t (t + 2 * d) = 2 * Segr m c t (t + d) ∧ ∀ a, Segr (a * m) c t (t + d) = a * Segr m c t (t + d) ∧
      Segr m c t (t + a * d) = a * Segr m c t (t + d) := by
  unfold Segr; exact ⟨by ring, by ring, fun a => ⟨by ring, by ring⟩⟩

/-- 2. Ohranitev energije: telo prejme delo A in toploto Q, notranja energija gre od W₁ do W₂. Brez dela je sprememba Q.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sprememba-notranje-energije
besedilo: »$$\Delta W_n = Q$$« -/
theorem sprememba (W₁ W₂ A Q : ℝ) (h : W₁ + A + Q = W₂) (hA : A = 0) : W₂ - W₁ = Q := by rw [← h, hA]; ring

example := sprememba 5 8 0 3 (by norm_num) rfl

/-- 3. Toplota Q(m, ΔT) je sorazmerna z maso in s spremembo temperature; c = Q(1, 1) je toplota za 1 kg in 1 K.
trditev: FIZ-SS-2/notranja-energija-in-toplota#toplota
besedilo: »$$Q = m\,c\,\Delta T$$« -/
theorem toplota (Q : ℝ → ℝ → ℝ) (c : ℝ) (hm : ∀ a m d, Q (a * m) d = a * Q m d) (hd : ∀ a m d, Q m (a * d) = a * Q m d)
    (hc : Q 1 1 = c) : ∀ m t₁ t₂, Q m (t₂ - t₁) = Segr m c t₁ t₂ := fun m t₁ t₂ => by
  have h1 := hm m 1 (t₂ - t₁)
  have h2 := hd (t₂ - t₁) 1 1
  rw [mul_one] at h1 h2
  rw [h1, h2, hc, Segr]; ring

example := toplota (fun m d => m * 4200 * d) 4200 (fun _ _ _ => by ring) (fun _ _ _ => by ring) (by norm_num)

/-- 3. Specifična toplota iz toplote, mase in spremembe temperature (m, ΔT ≠ 0).
trditev: FIZ-SS-2/notranja-energija-in-toplota#specificna-toplota
besedilo: »$$c = \frac{Q}{m\,\Delta T}$$« -/
theorem specificna (Q m c t₁ t₂ : ℝ) (hm : m ≠ 0) (ht : t₂ - t₁ ≠ 0) :
    Q = Segr m c t₁ t₂ ↔ c = Q / (m * (t₂ - t₁)) := by
  unfold Segr; rw [eq_div_iff (mul_ne_zero hm ht)]; constructor <;> intro h <;> linarith

example := specificna 84000 2 4200 0 10 (by norm_num) (by norm_num)

/-- 3. Predznak toplote pri segrevanju in ohlajanju (m, c > 0); razlika je v kelvinih (T = t + 273) ista kot v °C.
trditev: FIZ-SS-2/notranja-energija-in-toplota#predznak
besedilo: »Sprememba temperature je $\Delta T = t_2 - t_1$, končna minus začetna. Pri segrevanju je $Q > 0$, pri ohlajanju $Q < 0$: telo toploto oddaja. Razlika $1\,\text{K}$ je enaka razliki $1\,^\circ\text{C}$, zato pri $\Delta T$ stopinj ni treba pretvarjati v kelvine.« -/
theorem predznak (m c t₁ t₂ : ℝ) (hm : 0 < m) (hc : 0 < c) : (t₁ < t₂ ↔ 0 < Segr m c t₁ t₂) ∧
    (t₂ < t₁ ↔ Segr m c t₁ t₂ < 0) ∧ (t₂ + 273) - (t₁ + 273) = t₂ - t₁ := by
  have h := mul_pos hm hc
  unfold Segr
  refine ⟨?_, ?_, by ring⟩
  · rw [mul_pos_iff_of_pos_left h, sub_pos]
  · constructor
    · intro ht; exact mul_neg_of_pos_of_neg h (sub_neg.2 ht)
    · intro ht; exact sub_neg.1 ((pos_iff_neg_of_mul_neg ht).1 h)

example := predznak 1 4200 0 1 (by norm_num) (by norm_num)

/-- 3. Enaka masa in enaka toplota Q > 0: pesek (c = 800) se segreje za 5,25-krat toliko kot voda.
trditev: FIZ-SS-2/notranja-energija-in-toplota#pesek-in-voda
besedilo: »enaka masa peska se ob enaki prejeti toploti segreje več kot petkrat bolj kot voda.« -/
theorem pesek_voda (m Q dv dp : ℝ) (hm : 0 < m) (hQ : 0 < Q) (hv : Q = Segr m cv 0 dv) (hp : Q = Segr m 800 0 dp) :
    dp = 5.25 * dv ∧ 5 * dv < dp := by
  norm_num [Segr, cv] at *
  have h : dp = 21 / 4 * dv := mul_left_cancel₀ hm.ne' (by linarith)
  have : 0 < dv := by
    by_contra hc
    nlinarith [mul_nonneg hm.le (neg_nonneg.2 (not_lt.1 hc))]
  exact ⟨h, by linarith⟩

example := pesek_voda 1 4200 1 5.25 (by norm_num) (by norm_num) (by norm_num [Segr, cv]) (by norm_num [Segr])

/-- 3. Graf: 40 kJ za 1 kg vode in peska; trikratna masa, trikrat manjše segretje, razmerje ni odvisno od mase.
trditev: FIZ-SS-2/notranja-energija-in-toplota#graf-segrevanja
besedilo: »Na sliki je $m = 1\,\text{kg}$: pri $40\,\text{kJ}$ se voda segreje za $9{,}5\,\text{K}$, pesek za $50\,\text{K}$. V aplikaciji premikaj drsnik $m$ proti $3\,\text{kg}$ in opazuj obe premici. Pri trikrat večji masi je segretje trikrat manjše, razmerje med peskom in vodo pa ostane enako, ker je odvisno samo od $c$.« -/
theorem graf (m dv dp dv' dp' : ℝ) (hm : 0 < m) (hv : 40 * kJ = Segr m cv 0 dv) (hp : 40 * kJ = Segr m 800 0 dp)
    (hv' : 40 * kJ = Segr (3 * m) cv 0 dv') (hp' : 40 * kJ = Segr (3 * m) 800 0 dp') :
    (m = 1 → |dv - 9.5| < 0.05 ∧ dp = 50) ∧ dv' = dv / 3 ∧ dp' = dp / 3 ∧ dp / dv = cv / 800 ∧ dp' / dv' = cv / 800 := by
  have h0 : ∀ {d c x : ℝ}, 0 < x → 0 < c → 40 * kJ = Segr x c 0 d → d = 40 * kJ / (x * c) := fun hx hc h => by
    rw [eq_div_iff (mul_pos hx hc).ne']; unfold Segr at h; linarith
  have hc : (0 : ℝ) < cv := by norm_num [cv]
  rw [h0 hm hc hv, h0 hm (by norm_num) hp, h0 (by linarith) hc hv', h0 (by linarith) (by norm_num) hp']
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro rfl; norm_num [kJ, cv, abs_lt]
  all_goals norm_num [kJ, cv]; field_simp
  all_goals norm_num

example := (graf 1 (40000 / 4200) 50 (40000 / 12600) (50 / 3) (by norm_num) (by norm_num [kJ, Segr, cv])
  (by norm_num [kJ, Segr]) (by norm_num [kJ, Segr, cv]) (by norm_num [kJ, Segr])).1 rfl

/-- Premisli: 1 kg vode (80 °C) in 1 kg železa (20 °C). Voda ima približno 9-krat večjo specifično toploto; končna
temperatura je bliže 80.
trditev: FIZ-SS-2/notranja-energija-in-toplota#blize-vodi
besedilo: »Bliže $80\,^\circ\text{C}$. Železo prejme toliko toplote, kolikor je voda odda. Voda ima približno $9$-krat večjo $c$, zato se njena temperatura ob isti toploti spremeni veliko manj kot temperatura železa.« -/
theorem blize_vodi (tk : ℝ) (h : Segr 1 cv tk 80 = Segr 1 cFe 20 tk) :
    |tk - 80| < |tk - 20| ∧ |cv / cFe - 9| < 0.5 ∧ |tk - 20| = cv / cFe * |tk - 80| := by
  have e : tk = 2300 / 31 := by norm_num [Segr, cv, cFe] at h; linarith
  subst e; norm_num [cv, cFe, abs_lt, abs_of_pos, abs_of_neg]

example := blize_vodi (2300 / 31) (by norm_num [Segr, cv, cFe])

/-! ## Razlaga 4: toplotna bilanca -/

/-- 4. Ker energija ne uide, je vsota sprememb notranjih energij vode in železa 0; toplota, ki jo voda odda (−Q₁), je enaka
toploti, ki jo prejme železo.
trditev: FIZ-SS-2/notranja-energija-in-toplota#oddana-prejeta
besedilo: »$$Q_{\text{oddana}} = Q_{\text{prejeta}}$$« -/
theorem oddana_prejeta (W₁ W₁' W₂ W₂' Q₁ Q₂ : ℝ) (h : W₁ + W₂ = W₁' + W₂') (h₁ : W₁' - W₁ = Q₁) (h₂ : W₂' - W₂ = Q₂) :
    -Q₁ = Q₂ := by linarith

example := oddana_prejeta 5 3 1 3 (-2) 2 (by norm_num) (by norm_num) (by norm_num)

/-- 4. Bilanca vode in železa iz ohranitve energije: vsota prejetih toplot (s predznakom) je 0.
trditev: FIZ-SS-2/notranja-energija-in-toplota#bilanca
besedilo: »$$m_{\text{voda}}\,c_{\text{voda}}\,(t_{\text{voda}} - t_k) = m_{\text{Fe}}\,c_{\text{Fe}}\,(t_k - t_{\text{Fe}})$$« -/
theorem bilanca (mv c₁ tv mF c₂ tF tk : ℝ) :
    Segr mv c₁ tv tk + Segr mF c₂ tF tk = 0 ↔ mv * c₁ * (tv - tk) = mF * c₂ * (tk - tF) := by
  unfold Segr; constructor <;> intro h <;> linarith

/-- 4. Enačba bilance ima natanko eno rešitev: uteženo povprečje temperatur.
pomozno -/
theorem koncna {a b t₁ t₂ : ℝ} (h : 0 < a + b) (tk : ℝ) :
    a * (t₁ - tk) = b * (tk - t₂) ↔ tk = (a * t₁ + b * t₂) / (a + b) := by
  rw [eq_div_iff h.ne']; constructor <;> intro h <;> linarith

/-- 4. Vstavljeni podatki; obe strani sta pozitivni.
trditev: FIZ-SS-2/notranja-energija-in-toplota#bilanca-stevilke
besedilo: »Na obeh straneh je pozitivna toplota: od večje temperature odštejemo manjšo. S $c_{\text{voda}} = 4200\,\text{J/(kg\,K)}$ in $c_{\text{Fe}} = 450\,\text{J/(kg\,K)}$ za $1\,\text{kg}$ vsake snovi dobimo $4200\,(80 - t_k) = 450\,(t_k - 20)$.« -/
theorem bilanca_stevilke (tk : ℝ) : (Segr 1 cv tk 80 = Segr 1 cFe 20 tk ↔ 4200 * (80 - tk) = 450 * (tk - 20)) ∧
    (Segr 1 cv tk 80 = Segr 1 cFe 20 tk → 0 < Segr 1 cv tk 80 ∧ 0 < Segr 1 cFe 20 tk) := by
  norm_num [Segr, cv, cFe]
  intro h; constructor <;> linarith

example := (bilanca_stevilke (2300 / 31)).2 (by norm_num [Segr, cv, cFe])

/-- 4. Končna temperatura; 74,2 je zaokrožena vrednost.
trditev: FIZ-SS-2/notranja-energija-in-toplota#koncna-temperatura
besedilo: »$$t_k = \frac{4200 \cdot 80 + 450 \cdot 20}{4200 + 450}\,^\circ\text{C} = 74{,}2\,^\circ\text{C}$$« -/
theorem koncna_t (tk : ℝ) : (Segr 1 cv tk 80 = Segr 1 cFe 20 tk ↔ tk = (4200 * 80 + 450 * 20) / (4200 + 450)) ∧
    |((4200 * 80 + 450 * 20) / (4200 + 450) : ℝ) - 74.2| < 0.05 := by
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [(bilanca_stevilke tk).1, koncna (by norm_num)]

/-- 4. Spremembi temperature, toplota; z vodo namesto železa 50 °C, pri enakih m in c sredina.
trditev: FIZ-SS-2/notranja-energija-in-toplota#spremembi
besedilo: »Voda se ohladi le za $5{,}8\,\text{K}$, železo se segreje za $54{,}2\,\text{K}$, toplota pa je na obeh straneh približno $24\,\text{kJ}$. V simulaciji »Toplotna bilanca pri mešanju« spodaj nastavi $m_1 = 1\,\text{kg}$ vode z $80\,^\circ\text{C}$ in za drugo snov $1\,\text{kg}$ železa z $20\,^\circ\text{C}$. Nato železo zamenjaj z vodo: končna temperatura je $50\,^\circ\text{C}$, točno na sredini, ker sta $m$ in $c$ na obeh straneh enaka.« -/
theorem spremembi (tk : ℝ) (h : Segr 1 cv tk 80 = Segr 1 cFe 20 tk) : |80 - tk - 5.8| < 0.05 ∧ |tk - 20 - 54.2| < 0.05 ∧
    |Segr 1 cv tk 80 / kJ - 24| < 0.5 ∧ |Segr 1 cFe 20 tk / kJ - 24| < 0.5 ∧
      (∀ s, Segr 1 cv s 80 = Segr 1 cv 20 s ↔ s = 50) ∧
      ∀ m c t₁ t₂ s : ℝ, 0 < m → 0 < c → (Segr m c s t₁ = Segr m c t₂ s ↔ s = (t₁ + t₂) / 2) := by
  have e := (koncna_t tk).1.1 h
  subst e
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [Segr, cv, kJ, abs_lt],
    by norm_num [Segr, cFe, kJ, abs_lt], fun s => ?_, fun m c t₁ t₂ s hm hc => ?_⟩
  · unfold Segr cv; constructor <;> intro h <;> linarith
  · unfold Segr
    rw [mul_right_inj' (mul_pos hm hc).ne']; constructor <;> intro h <;> linarith

example := spremembi (2300 / 31) (by norm_num [Segr, cv, cFe])
example := (spremembi (2300 / 31) (by norm_num [Segr, cv, cFe])).2.2.2.2.2 1 4200 80 20 50 (by norm_num) (by norm_num)

/-! ## Razlaga 6 do 8 -/

/-- 6. Toplota za taljenje Q(m) je sorazmerna z maso; q_t = Q(1) je toplota za 1 kg.
besedilo-kratko: obrazec lekcije
trditev: FIZ-SS-2/notranja-energija-in-toplota#talilna-toplota
besedilo: »$$Q = m\,q_t$$« -/
theorem talilna (Q : ℝ → ℝ) (q : ℝ) (h : ∀ a m, Q (a * m) = a * Q m) (hq : Q 1 = q) : ∀ m, Q m = Preh m q := fun m => by
  have := h m 1; rw [mul_one, hq] at this; exact this

example := talilna (fun m => m * 334000) 334000 (fun _ _ => by ring) (by norm_num)

/-- 6. Isto za izparevanje; specifična toplota je Q/m za katerokoli maso m ≠ 0.
besedilo-kratko: obrazec lekcije
trditev: FIZ-SS-2/notranja-energija-in-toplota#izparilna-toplota
besedilo: »$$Q = m\,q_i$$« -/
theorem izparilna (Q : ℝ → ℝ) (h : ∀ a m, Q (a * m) = a * Q m) (m : ℝ) (hm : m ≠ 0) :
    Q m = Preh m (Q 1) ∧ Q m / m = Q 1 := by
  have e := talilna Q _ h rfl m
  exact ⟨e, by rw [e, Preh]; field_simp⟩

example := izparilna (fun m => m * 2260000) (fun _ _ => by ring) 2 (by norm_num)

/-- 6. Kilogram vode za 80 K.
trditev: FIZ-SS-2/notranja-energija-in-toplota#uganka
besedilo: »$$Q = 1 \cdot 4200 \cdot 80\,\text{J} = 336\,000\,\text{J}$$« -/
theorem uganka (t : ℝ) : Segr 1 cv t (t + 80) = 1 * 4200 * 80 ∧ Segr 1 cv t (t + 80) = 336000 := by
  unfold Segr cv; constructor <;> ring

/-- 6. Toplota za taljenje 1 kg (334 kJ) segreje 1 kg vode z 0 na približno 80 °C.
trditev: FIZ-SS-2/notranja-energija-in-toplota#uganka-odgovor
besedilo: »To je skoraj natanko enako. Ista energija bi vodo segrela z $0$ na približno $80\,^\circ\text{C}$.« -/
theorem uganka_odgovor (t : ℝ) (h : Segr 1 cv 0 t = Preh 1 qt) : |t - 80| < 0.5 ∧ |Preh 1 qt / Segr 1 cv 0 80 - 1| < 0.01 := by
  have e : t = 334000 / 4200 := by norm_num [Segr, cv, Preh, qt] at h ⊢; linarith
  subst e; norm_num [Segr, cv, Preh, qt, abs_lt]

example := uganka_odgovor (334000 / 4200) (by norm_num [Segr, cv, Preh, qt])

/-- Dovedena toplota do konca odsekov krivulje segrevanja za maso m ledu z −40 °C: tališče, konec taljenja, vrelišče, konec
vrenja. -/
def Kriv (m : ℝ) : Fin 4 → ℝ := ![Segr m cl (-40) 0, Segr m cl (-40) 0 + Preh m qt,
  Segr m cl (-40) 0 + Preh m qt + Segr m cv 0 100, Segr m cl (-40) 0 + Preh m qt + Segr m cv 0 100 + Preh m qi]

/-- 6. Krivulja segrevanja za 0,1 kg.
trditev: FIZ-SS-2/notranja-energija-in-toplota#krivulja
besedilo: »Pri $m = 0{,}1\,\text{kg}$ se led z $-40\,^\circ\text{C}$ segreje do tališča po $8{,}4\,\text{kJ}$, taljenje traja do $41{,}8\,\text{kJ}$, voda doseže $100\,^\circ\text{C}$ pri $83{,}8\,\text{kJ}$, vrenje pa se konča šele pri $309{,}8\,\text{kJ}$« -/
theorem krivulja : Kriv 0.1 0 = 8.4 * kJ ∧ Kriv 0.1 1 = 41.8 * kJ ∧ Kriv 0.1 2 = 83.8 * kJ ∧ Kriv 0.1 3 = 309.8 * kJ := by
  norm_num [Kriv, Segr, Preh, cl, cv, qt, qi, kJ, Matrix.vecHead, Matrix.vecTail]

/-- 6. Vsi odseki se z maso raztegnejo v istem razmerju; vrenje je pri vsaki masi 6,8-krat daljše od taljenja.
trditev: FIZ-SS-2/notranja-energija-in-toplota#krivulja-masa
besedilo: »vsi odseki se raztegnejo v istem razmerju; podnapis pokaže, da je vrenje vedno skoraj sedemkrat daljše od taljenja, ker je $q_i$ toliko večja od $q_t$.« -/
theorem krivulja_masa (a m : ℝ) (hm : 0 < m) : (∀ i, Kriv (a * m) i = a * Kriv m i) ∧
    Kriv m 3 - Kriv m 2 = Preh m qi ∧ Kriv m 1 - Kriv m 0 = Preh m qt ∧ Preh m qi / Preh m qt = qi / qt ∧
      |qi / qt - 6.8| < 0.05 ∧ qi / qt < 7 := by
  refine ⟨fun i => ?_, ?_, ?_, mul_div_mul_left _ _ hm.ne', by norm_num [qi, qt, abs_lt], by norm_num [qi, qt]⟩
  · fin_cases i <;> simp [Kriv, Segr, Preh] <;> ring
  · simp [Kriv]
  · simp [Kriv]

example := krivulja_masa 2 0.1 (by norm_num)

/-- 6. Naklon odseka je sprememba temperature na joule, 1/(mc): pri ledu (manjši c) je večji kot pri vodi.
trditev: FIZ-SS-2/notranja-energija-in-toplota#krivulja-naklon
besedilo: »led ima manjšo $c$ kot voda, zato se segreva hitreje in je njegov odsek strmejši.« -/
theorem krivulja_naklon (m Q a b : ℝ) (hm : 0 < m) (hQ : 0 < Q) (ha : Q = Segr m cl 0 a) (hb : Q = Segr m cv 0 b) :
    cl < cv ∧ a = 2 * b ∧ b < a := by
  norm_num [Segr, cl, cv] at *
  have h : a = 2 * b := mul_left_cancel₀ hm.ne' (by linarith)
  have : 0 < b := by
    by_contra hc
    nlinarith [mul_nonneg hm.le (neg_nonneg.2 (not_lt.1 hc))]
  exact ⟨h, by linarith⟩

example := krivulja_naklon 1 4200 2 1 (by norm_num) (by norm_num) (by norm_num [Segr, cl]) (by norm_num [Segr, cv])

/-- Premisli: gram pare in gram vode, ohlajena s 100 na 35 °C.
trditev: FIZ-SS-2/notranja-energija-in-toplota#para-ali-voda
besedilo: »Para. Ko se zgosti, odda $0{,}001 \cdot 2\,260\,000\,\text{J} = 2260\,\text{J}$, šele nato se kot voda ohlaja. Če se oboje ohladi na približno $35\,^\circ\text{C}$, voda odda $0{,}001 \cdot 4200 \cdot 65\,\text{J} = 273\,\text{J}$, para pa $2260\,\text{J} + 273\,\text{J} = 2533\,\text{J}$, približno devetkrat več.« -/
theorem para : Preh 0.001 qi = 2260 ∧ -Segr 0.001 cv 100 35 = 0.001 * 4200 * 65 ∧ -Segr 0.001 cv 100 35 = 273 ∧
    Preh 0.001 qi - Segr 0.001 cv 100 35 = 2533 ∧ |(2533 / 273 : ℝ) - 9| < 0.5 := by
  norm_num [Preh, Segr, cv, qi, abs_lt]

/-- 7. Toplota poti led – taljenje – voda, sestavljena iz sprememb notranje energije: W je notranja energija na mejah
odsekov, brez dela je sprememba na odseku enaka toploti odseka; vsota je razlika med koncem in začetkom.
trditev: FIZ-SS-2/notranja-energija-in-toplota#po-odsekih
besedilo: »**7. Račun po odsekih.** Če je med segrevanjem fazni prehod, račun razdelimo kot krivuljo: segrevanje v eni fazi ($Q = mc\Delta T$, s $c$ te faze), fazni prehod ($Q = mq_t$ ali $Q = mq_i$), spet segrevanje. Toplote vseh odsekov seštejemo.« -/
theorem po_odsekih (W : Fin 4 → ℝ) (m c₁ q c₂ t₁ t₀ t₂ : ℝ) (h₁ : W 1 - W 0 = Segr m c₁ t₁ t₀) (h₂ : W 2 - W 1 = Preh m q)
    (h₃ : W 3 - W 2 = Segr m c₂ t₀ t₂) :
    W 3 - W 0 = m * c₁ * (t₀ - t₁) + m * q + m * c₂ * (t₂ - t₀) := by
  unfold Segr Preh at *; linarith

example := po_odsekih (![0, 1, 3, 6]) 1 1 2 3 0 1 2 (by norm_num [Segr]) (by norm_num [Preh])
  (by norm_num [Segr, Matrix.vecHead, Matrix.vecTail])

/-- 8. Sproščena toplota Q(m) je sorazmerna z maso goriva; q je toplota na enoto mase.
besedilo-kratko: obrazec lekcije
trditev: FIZ-SS-2/notranja-energija-in-toplota#sezigna-toplota
besedilo: »$$Q = q\,m$$« -/
theorem sezigna (Q : ℝ → ℝ) (q m₀ : ℝ) (h : ∀ a m, Q (a * m) = a * Q m) (h0 : m₀ ≠ 0) (hq : q = Q m₀ / m₀) :
    ∀ m, Q m = q * m := fun m => by
  rw [hq, (izparilna Q h m₀ h0).2, mul_comm]; exact talilna Q _ h rfl m

example := sezigna (fun m => m * 46) 46 2 (fun _ _ => by ring) (by norm_num) (by norm_num)

/-- 8. Pri 1 kg goriva se sprosti ravno q; to velja za sorazmerno toploto Q(m) = qm in samo za ta q.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sezigna-na-kilogram
besedilo: »**Specifična sežigna toplota** $q$ (tudi kurilnost) pove, koliko toplote se sprosti, ko popolnoma zgori $1\,\text{kg}$ goriva.« -/
theorem na_kilogram (Q : ℝ → ℝ) (h : ∀ a m, Q (a * m) = a * Q m) (q : ℝ) : (∀ m, Q m = q * m) ↔ q = Q 1 := by
  refine ⟨fun e => by rw [e 1, mul_one], fun e m => ?_⟩
  rw [e, mul_comm]; exact talilna Q _ h rfl m

example := na_kilogram (fun m => m * 46) (fun _ _ => by ring) 46

/-! ## Rešeni primeri -/

/-- Primer 1, korak 2; razlika v °C je enaka razliki v K.
trditev: FIZ-SS-2/notranja-energija-in-toplota#pomivanje-razlika
besedilo: »Temperaturna razlika: $\Delta T = 70\,^\circ\text{C} - 20\,^\circ\text{C} = 50\,\text{K}$. Razliko lahko zapišemo v kelvinih, ker sta razliki v $^\circ\text{C}$ in K enaki.« -/
theorem pomivanje_razlika : (70 : ℝ) - 20 = 50 ∧ ∀ s t : ℝ, (t + 273) - (s + 273) = t - s :=
  ⟨by norm_num, fun _ _ => by ring⟩

/-- Primer 1, korak 3.
trditev: FIZ-SS-2/notranja-energija-in-toplota#pomivanje
besedilo: »Vstavimo: $Q = 2\,\text{kg} \cdot 4200\,\text{J/(kg\,K)} \cdot 50\,\text{K} = 420\,000\,\text{J}$.« -/
theorem pomivanje : Segr 2 4200 20 70 = 2 * 4200 * 50 ∧ Segr 2 4200 20 70 = 420000 := by norm_num [Segr]

/-- Primer 1, odgovor.
trditev: FIZ-SS-2/notranja-energija-in-toplota#pomivanje-odgovor
besedilo: »voda mora prejeti $420\,\text{kJ}$ toplote. $Q$ je pozitiven, kar ustreza segrevanju.« -/
theorem pomivanje_odgovor : Segr 2 4200 20 70 = 420 * kJ ∧ 0 < Segr 2 4200 20 70 ∧
    ∀ m c t₁ t₂ : ℝ, 0 < m → 0 < c → t₁ < t₂ → 0 < Segr m c t₁ t₂ :=
  ⟨by norm_num [Segr, kJ], by norm_num [Segr], fun m c t₁ t₂ hm hc h => (predznak m c t₁ t₂ hm hc).1.1 h⟩

example := pomivanje_odgovor.2.2 2 4200 20 70 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-SS-2/notranja-energija-in-toplota#zar-izrazimo
besedilo: »Iščemo $c$, zato enačbo $Q = mc\Delta T$ delimo z $m\,\Delta T$: $c = \dfrac{Q}{m\,\Delta T}$.« -/
theorem zar_izrazimo (Q m c d : ℝ) (hm : m ≠ 0) (hd : d ≠ 0) : Q = m * c * d ↔ c = Q / (m * d) := by
  rw [eq_div_iff (mul_ne_zero hm hd)]; constructor <;> intro h <;> linarith

example := zar_izrazimo 9000 0.5 450 40 (by norm_num) (by norm_num)

/-- Primer 2, korak 2 in njegova uporaba v bilanci plošče.
trditev: FIZ-SS-2/notranja-energija-in-toplota#zar-razlika
besedilo: »$\Delta T = 60\,^\circ\text{C} - 20\,^\circ\text{C} = 40\,\text{K}$.« -/
theorem zar_razlika : (60 : ℝ) - 20 = 40 ∧ ∀ c, Segr 0.50 c 20 60 = 0.50 * c * 40 :=
  ⟨by norm_num, fun c => by norm_num [Segr]⟩

/-- Primer 2, korak 3.
trditev: FIZ-SS-2/notranja-energija-in-toplota#zar
besedilo: »Vstavimo: $c = \dfrac{9000\,\text{J}}{0{,}50\,\text{kg} \cdot 40\,\text{K}} = 450\,\text{J/(kg\,K)}$.« -/
theorem zar (c : ℝ) : 9000 = Segr 0.50 c 20 60 ↔ c = 9000 / (0.50 * 40) ∧ (9000 / (0.50 * 40) : ℝ) = 450 := by
  norm_num [Segr]; constructor <;> intro h <;> linarith

/-- Primer 2, odgovor: specifična toplota je enaka vrednosti za železo iz lekcije.
trditev: FIZ-SS-2/notranja-energija-in-toplota#zar-odgovor
besedilo: »$c = 450\,\text{J/(kg\,K)}$, kar se ujema z železom.« -/
theorem zar_odgovor (c : ℝ) (h : 9000 = Segr 0.50 c 20 60) : c = 450 ∧ c = cFe := by
  have := (zar c).1 h; norm_num [cFe] at *; exact this

example := zar_odgovor 450 (by norm_num [Segr])

/-- Primer 3, korak 1.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sneg-segrevanje
besedilo: »**Segrevanje snega do $0\,^\circ\text{C}$**, s $c$ ledu: $\Delta T_1 = 10\,\text{K}$, $Q_1 = 1{,}0 \cdot 2100 \cdot 10\,\text{J} = 21\,000\,\text{J}$.« -/
theorem sneg_1 : (0 : ℝ) - (-10) = 10 ∧ Segr 1.0 cl (-10) 0 = 1.0 * 2100 * 10 ∧ Segr 1.0 cl (-10) 0 = 21000 := by
  norm_num [Segr, cl]

/-- Primer 3, korak 2.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sneg-taljenje
besedilo: »zato uporabimo $q_t$: $Q_2 = 1{,}0 \cdot 334\,000\,\text{J} = 334\,000\,\text{J}$.« -/
theorem sneg_2 : Preh 1.0 qt = 1.0 * 334000 ∧ Preh 1.0 qt = 334000 := by norm_num [Preh, qt]

/-- Primer 3, korak 3.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sneg-voda
besedilo: »zdaj s $c$ vode: $\Delta T_2 = 92\,\text{K}$, $Q_3 = 1{,}0 \cdot 4200 \cdot 92\,\text{J} = 386\,400\,\text{J}$.« -/
theorem sneg_3 : (92 : ℝ) - 0 = 92 ∧ Segr 1.0 cv 0 92 = 1.0 * 4200 * 92 ∧ Segr 1.0 cv 0 92 = 386400 := by
  norm_num [Segr, cv]

/-- Toplota za maso m snega z −10 °C, stopljeno in segreto do t. -/
def Sneg (m t : ℝ) : ℝ := Segr m cl (-10) 0 + Preh m qt + Segr m cv 0 t

/-- Primer 3, korak 4.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sneg-skupaj
besedilo: »**Skupaj:** $Q = 21\,000 + 334\,000 + 386\,400 = 741\,400\,\text{J}$.« -/
theorem sneg_4 : Sneg 1.0 92 = 21000 + 334000 + 386400 ∧ Sneg 1.0 92 = 741400 := by
  norm_num [Sneg, Segr, Preh, cl, cv, qt]

/-- Primer 3, korak 5: vrelišče ob morju 100 °C.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sneg-morje
besedilo: »**Ob morju** bi se voda grela še $8\,\text{K}$ dlje: $1{,}0 \cdot 4200 \cdot 8\,\text{J} = 33\,600\,\text{J}$ več.« -/
theorem sneg_5 : (100 : ℝ) - 92 = 8 ∧ Sneg 1.0 100 - Sneg 1.0 92 = 1.0 * 4200 * 8 ∧ Sneg 1.0 100 - Sneg 1.0 92 = 33600 := by
  norm_num [Sneg, Segr, Preh, cl, cv, qt]

/-- Primer 3, odgovor: čas τ pri moči 750 W je iz 750·τ = Q; »990 s« je na desetice, delež taljenja je 45 %.
trditev: FIZ-SS-2/notranja-energija-in-toplota#sneg-odgovor
besedilo: »planinec potrebuje približno $740\,\text{kJ}$, za $33{,}6\,\text{kJ}$ manj kot ob morju. Skoraj polovico energije pobere taljenje, čeprav se temperatura pri njem ne spremeni. Če gorilnik vodi preda recimo $750\,\text{J}$ na sekundo, traja to $741\,400\,\text{J} / 750\,\text{W} \approx 990\,\text{s}$, približno $16\,\text{min}$.« -/
theorem sneg_6 (τ : ℝ) (h : 750 * τ = Sneg 1.0 92) : |Sneg 1.0 92 / kJ - 740| < 5 ∧ Sneg 1.0 100 - Sneg 1.0 92 = 33.6 * kJ ∧
    0.45 < Preh 1.0 qt / Sneg 1.0 92 ∧ Preh 1.0 qt / Sneg 1.0 92 < 0.5 ∧ τ = 741400 / 750 ∧ |τ - 990| < 5 ∧
      |τ / 60 - 16| < 0.5 := by
  have e : τ = 741400 / 750 := by rw [sneg_4.2] at h; linarith
  subst e; norm_num [Sneg, Segr, Preh, cl, cv, qt, kJ, abs_lt]

example := sneg_6 (741400 / 750) (by norm_num [Sneg, Segr, Preh, cl, cv, qt])

/-- Primer 4, korak 2.
trditev: FIZ-SS-2/notranja-energija-in-toplota#torba-taljenje
besedilo: »Taljenje: $Q_1 = 0{,}50 \cdot 334\,000\,\text{J} = 167\,000\,\text{J}$.« -/
theorem torba_1 : Preh 0.50 qt = 0.50 * 334000 ∧ Preh 0.50 qt = 167000 := by norm_num [Preh, qt]

/-- Primer 4, rešitev; taljenje vzame več kot devet desetin toplote.
trditev: FIZ-SS-2/notranja-energija-in-toplota#torba
besedilo: »Segrevanje vode: $0{,}50 \cdot 4200 \cdot 8\,\text{J} = 16\,800\,\text{J}$. Skupaj $Q = 167\,000\,\text{J} + 16\,800\,\text{J} = 183\,800\,\text{J}$, približno $1{,}8 \cdot 10^5\,\text{J}$. Večino je led prejel za taljenje« -/
theorem torba : Segr 0.50 cv 0 8 = 0.50 * 4200 * 8 ∧ Segr 0.50 cv 0 8 = 16800 ∧
    Preh 0.50 qt + Segr 0.50 cv 0 8 = 183800 ∧ |Preh 0.50 qt + Segr 0.50 cv 0 8 - 1.8 * 10 ^ 5| < 0.05 * 10 ^ 5 ∧
      0.9 * (Preh 0.50 qt + Segr 0.50 cv 0 8) < Preh 0.50 qt := by
  norm_num [Segr, Preh, cv, qt, abs_lt]

/-- Primer 5, obrazci: v vodo gre delež η sproščene toplote, ta je q·m_g (η, q ≠ 0).
trditev: FIZ-SS-2/notranja-energija-in-toplota#plin-obrazci
besedilo: »$Q_{\text{voda}} = m_{\text{voda}}\,c\,\Delta T$, $Q_{\text{g}} = \dfrac{Q_{\text{voda}}}{\eta}$, iz $Q_{\text{g}} = q\,m_{\text{g}}$ sledi $m_{\text{g}} = \dfrac{Q_{\text{g}}}{q}$« -/
theorem plin_obrazci (Qv Qg mv c t₁ t₂ η q mg : ℝ) (hη : η ≠ 0) (hq : q ≠ 0) (h₁ : Qv = Segr mv c t₁ t₂)
    (h₂ : Qv = η * Qg) (h₃ : Qg = q * mg) : Qv = mv * c * (t₂ - t₁) ∧ Qg = Qv / η ∧ mg = Qg / q := by
  refine ⟨h₁, ?_, ?_⟩
  · rw [h₂]; field_simp
  · rw [h₃]; field_simp

example := plin_obrazci 6 12 1 2 0 3 0.5 4 3 (by norm_num) (by norm_num) (by norm_num [Segr]) (by norm_num) (by norm_num)

/-- Primer 5, korak 1.
trditev: FIZ-SS-2/notranja-energija-in-toplota#plin-voda
besedilo: »$Q_{\text{voda}} = 2{,}0\,\text{kg} \cdot 4200\,\text{J/(kg\,K)} \cdot 80\,\text{K} = 672\,000\,\text{J}$.« -/
theorem plin_voda : Segr 2.0 cv 20 100 = 2.0 * 4200 * 80 ∧ Segr 2.0 cv 20 100 = 672000 := by norm_num [Segr, cv]

/-- Primer 5, korak 2.
trditev: FIZ-SS-2/notranja-energija-in-toplota#plin-gorivo
besedilo: »V vodo gre le polovica, zato mora gorivo sprostiti dvakrat več: $Q_{\text{g}} = \dfrac{672\,000\,\text{J}}{0{,}50} = 1\,344\,000\,\text{J}$.« -/
theorem plin_gorivo (Qg : ℝ) (h : Segr 2.0 cv 20 100 = 0.50 * Qg) :
    Qg = 2 * Segr 2.0 cv 20 100 ∧ Qg = 672000 / 0.50 ∧ Qg = 1344000 := by
  norm_num [Segr, cv] at *; linarith

example := plin_gorivo 1344000 (by norm_num [Segr, cv])

/-- Primer 5, korak 3.
trditev: FIZ-SS-2/notranja-energija-in-toplota#plin-masa
besedilo: »Masa goriva: $m_{\text{g}} = \dfrac{1\,344\,000\,\text{J}}{46\,000\,000\,\text{J/kg}} \approx 0{,}029\,\text{kg}$.« -/
theorem plin_masa (mg : ℝ) (h : Segr 2.0 cv 20 100 = 0.50 * Preh mg (46 * MJ)) :
    mg = 1344000 / 46000000 ∧ |mg - 0.029| < 0.0005 := by
  have e : mg = 1344000 / 46000000 := by norm_num [Segr, cv, Preh, MJ] at *; linarith
  exact ⟨e, by rw [e]; norm_num [abs_lt]⟩

example := plin_masa (1344000 / 46000000) (by norm_num [Segr, cv, Preh, MJ])

/-- Primer 5, odgovor v gramih in število loncev s kartušo 230 g.
trditev: FIZ-SS-2/notranja-energija-in-toplota#plin-odgovor
besedilo: »zgori približno $29\,\text{g}$ butana. Kartuša z $230\,\text{g}$ butana zadošča za približno osem takih loncev.« -/
theorem plin_odgovor (mg : ℝ) (h : Segr 2.0 cv 20 100 = 0.50 * Preh mg (46 * MJ)) :
    |1000 * mg - 29| < 0.5 ∧ |230 / (1000 * mg) - 8| < 0.5 := by
  rw [(plin_masa mg h).1]; norm_num [abs_lt]

example := plin_odgovor (1344000 / 46000000) (by norm_num [Segr, cv, Preh, MJ])

/-! ## Pogoste napake in povzetek -/

/-- Napaka: pri faznem prehodu je t₂ = t₁ in obrazec za segrevanje da 0, toplota mq pa je pri m, q > 0 pozitivna.
trditev: FIZ-SS-2/notranja-energija-in-toplota#napaka-prehod
besedilo: »»Led se tali pri stalnih $0\,^\circ\text{C}$, torej je $\Delta T = 0$ in $Q = 0$.« Taljenje vseeno potrebuje energijo« -/
theorem napaka_prehod (m c q : ℝ) (hm : 0 < m) (hq : 0 < q) : Segr m c 0 0 = 0 ∧ 0 < Preh m q :=
  ⟨by simp [Segr], mul_pos hm hq⟩

example := napaka_prehod 1 2100 334000 (by norm_num) (by norm_num)

/-- Napaka: brez taljenja in s c vode za led dobiš 428 400 J namesto 741 400 J.
trditev: FIZ-SS-2/notranja-energija-in-toplota#napaka-odsek
besedilo: »»Od snega pri $-10\,^\circ\text{C}$ do vode pri $92\,^\circ\text{C}$ je $102\,\text{K}$, torej $Q = 1{,}0 \cdot 4200 \cdot 102\,\text{J}$.« Manjka taljenje, led pa ima drugo $c$ kot voda.« -/
theorem napaka_odsek : (92 : ℝ) - (-10) = 102 ∧ (1.0 * 4200 * 102 : ℝ) = 428400 ∧ (1.0 * 4200 * 102 : ℝ) ≠ Sneg 1.0 92 ∧
    cl ≠ cv ∧ Sneg 1.0 92 = 1.0 * 4200 * 102 + Preh 1.0 qt - 1.0 * (cv - cl) * 10 := by
  norm_num [Sneg, Segr, Preh, cl, cv, qt]

/-- Napaka: 250 namesto 0,25 kg da 1000-kratno toploto.
trditev: FIZ-SS-2/notranja-energija-in-toplota#napaka-grami
besedilo: »**Masa v gramih.** »$Q = 250 \cdot 4200 \cdot 20$« za $250\,\text{g}$ vode da $1000$-krat preveliko toploto, ker je $c$ podana na kilogram. Prav: najprej $250\,\text{g} = 0{,}25\,\text{kg}$.« -/
theorem napaka_grami : (250 / 1000 : ℝ) = 0.25 ∧ (250 * 4200 * 20 : ℝ) = 1000 * Segr 0.25 cv 0 20 ∧
    ∀ m c t₁ t₂, Segr (1000 * m) c t₁ t₂ = 1000 * Segr m c t₁ t₂ :=
  ⟨by norm_num, by norm_num [Segr, cv], fun m c t₁ t₂ => by unfold Segr; ring⟩

/-- Povzetek: segrevanje in ohlajanje; pri vodi segreje 1 kg za 1 K toplota 4200 J.
trditev: FIZ-SS-2/notranja-energija-in-toplota#povzetek-segrevanje
besedilo: »Segrevanje in ohlajanje: $Q = mc\Delta T$, $\Delta T = t_2 - t_1$« -/
theorem povzetek_segrevanje (m c t₁ t₂ d : ℝ) (hd : d = t₂ - t₁) : Segr m c t₁ t₂ = m * c * d ∧
    Segr m c t₂ t₁ = -(m * c * d) := by
  rw [hd]; unfold Segr; constructor <;> ring

example := povzetek_segrevanje 1 4200 20 70 50 (by norm_num)

/-- Povzetek: za maso m vode je taljenje m·334 kJ in izparevanje m·2260 kJ.
trditev: FIZ-SS-2/notranja-energija-in-toplota#povzetek-prehod
besedilo: »$Q = mq_t$ (taljenje) ali $Q = mq_i$ (izparevanje); za vodo $334\,\text{kJ/kg}$ in $2260\,\text{kJ/kg}$.« -/
theorem povzetek_prehod (m : ℝ) : Preh m qt = m * (334 * kJ) ∧ Preh m qi = m * (2260 * kJ) := by
  norm_num [Preh, qt, qi, kJ]

/-- Povzetek: specifična sežigna toplota iz toplote in mase (m ≠ 0); 1 kg butana sprosti 46 MJ.
trditev: FIZ-SS-2/notranja-energija-in-toplota#povzetek-gorenje
besedilo: »Gorenje: $Q = q\,m$; $q$ je specifična sežigna toplota (butan $46\,\text{MJ/kg}$).« -/
theorem povzetek_gorenje (Q q m : ℝ) (hm : m ≠ 0) : (Q = q * m ↔ q = Q / m) ∧ Preh 1 (46 * MJ) = 46000000 :=
  ⟨by rw [eq_div_iff hm]; exact eq_comm, by norm_num [Preh, MJ]⟩

example := povzetek_gorenje 46 46 1 (by norm_num)

/-- Analogija: planota vrenja proti planoti taljenja.
trditev: FIZ-SS-2/notranja-energija-in-toplota#analogija-planota
besedilo: »Planota pri vrenju je skoraj sedemkrat daljša od planote pri taljenju.« -/
theorem analogija_planota (m : ℝ) (hm : 0 < m) : 6.5 * Preh m qt < Preh m qi ∧ Preh m qi < 7 * Preh m qt := by
  norm_num [Preh, qt, qi]; constructor <;> linarith

example := analogija_planota 1 (by norm_num)

/-- Bolj natančno: če je c(t) na območju temperatur stalen, je m·∫c dt = mcΔT.
trditev: FIZ-SS-2/notranja-energija-in-toplota#stalna-specificna-toplota
besedilo: »**Kdaj velja $Q = mc\Delta T$?** Ko je $c$ v obravnavanem območju temperatur stalna« -/
theorem stalna_c (m c t₁ t₂ : ℝ) (f : ℝ → ℝ) (h : ∀ t ∈ Set.uIcc t₁ t₂, f t = c) :
    m * ∫ t in t₁..t₂, f t = m * c * (t₂ - t₁) := by
  rw [intervalIntegral.integral_congr (g := fun _ => c) h, intervalIntegral.integral_const, smul_eq_mul]; ring

example := stalna_c 1 4200 0 10 (fun _ => 4200) (fun _ _ => rfl)

/-! ## Preveri se -/

/-- Kviz 2: toplote za 1 kg v pravem vrstnem redu; led ima polovični c vode.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-razvrsti
besedilo: »Toplote: $21\,\text{kJ}$; $42\,\text{kJ}$; $334\,\text{kJ}$; $420\,\text{kJ}$; $2260\,\text{kJ}$. Led ima polovično $c$ vode, izparevanje pa potrebuje največ.« -/
theorem kviz_razvrsti : Segr 1 cl (-10) 0 = 21 * kJ ∧ Segr 1 cv 0 10 = 42 * kJ ∧ Preh 1 qt = 334 * kJ ∧
    Segr 1 cv 0 100 = 420 * kJ ∧ Preh 1 qi = 2260 * kJ ∧ Segr 1 cl (-10) 0 < Segr 1 cv 0 10 ∧
      Segr 1 cv 0 10 < Preh 1 qt ∧ Preh 1 qt < Segr 1 cv 0 100 ∧ Segr 1 cv 0 100 < Preh 1 qi ∧ cl = cv / 2 := by
  norm_num [Segr, Preh, cl, cv, qt, qi, kJ]

/-- Kviz 4, napaka: navadno povprečje 52,5; prava temperatura je bliže 90.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-povprecje
besedilo: »To je navadno povprečje obeh temperatur. Čaja je več kot vode, zato je končna temperatura bliže $90\,^\circ\text{C}$.« -/
theorem kviz_povprecje : ((90 + 15) / 2 : ℝ) = 52.5 ∧ |(60 : ℝ) - 90| < |(60 : ℝ) - 15| ∧ (0.20 : ℝ) < 0.30 := by
  norm_num [abs_of_pos, abs_of_neg]

/-- Kviz 4, napaka: zamenjani masi dasta 45; pravih 60 je bliže temperaturi čaja 90.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-zamenjani-masi
besedilo: »Mase si zamenjal. Več je vročega čaja ($0{,}30\,\text{kg}$), zato je končna temperatura bliže temperaturi čaja.« -/
theorem kviz_zamenjani (c tk : ℝ) (hc : 0 < c) : (Segr 0.20 c tk 90 = Segr 0.30 c 15 tk ↔ tk = 45) ∧
    (0.20 : ℝ) < 0.30 ∧ |(60 : ℝ) - 90| < |(60 : ℝ) - 15| := by
  refine ⟨?_, by norm_num, by norm_num [abs_of_pos, abs_of_neg]⟩
  have : ∀ x : ℝ, c * x = 0 ↔ x = 0 := fun x => by rw [mul_eq_zero, or_iff_right hc.ne']
  have h := this (tk - 45)
  norm_num [Segr]
  constructor
  · intro e; linarith [h.1 (by linarith)]
  · rintro rfl; ring

example := kviz_zamenjani 4200 45 (by norm_num)

/-- Kviz 4: čaj in dolita voda, skupni c > 0 se krajša.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-caj
besedilo: »$Q_{\text{oddana}} = Q_{\text{prejeta}}$: $0{,}30 \cdot c\,(90 - t_k) = 0{,}20 \cdot c\,(t_k - 15)$. $c$ se krajša: $t_k = \dfrac{0{,}30 \cdot 90 + 0{,}20 \cdot 15}{0{,}50}\,^\circ\text{C} = 60\,^\circ\text{C}$.« -/
theorem kviz_caj (c tk : ℝ) (hc : 0 < c) :
    (0.30 * c * (90 - tk) = 0.20 * c * (tk - 15) ↔ tk = (0.30 * 90 + 0.20 * 15) / 0.50) ∧
      ((0.30 * 90 + 0.20 * 15) / 0.50 : ℝ) = 60 := by
  refine ⟨?_, by norm_num⟩
  rw [show 0.30 * c * (90 - tk) = c * (0.30 * (90 - tk)) by ring, show 0.20 * c * (tk - 15) = c * (0.20 * (tk - 15)) by ring,
    mul_right_inj' hc.ne', koncna (by norm_num)]
  norm_num

example := kviz_caj 4200 60 (by norm_num)

/-- Kviz 5, napaka: 50 kJ je toplota za vso snov, na kilogram je dvakrat toliko.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-deli-z-maso
besedilo: »To je toplota za taljenje vse snovi. Deliti jo moraš še z maso $0{,}50\,\text{kg}$.« -/
theorem kviz_masa (q : ℝ) (h : 50 * kJ = Preh 0.50 q) : q = 50 * kJ / 0.50 ∧ q ≠ 50 * kJ := by
  have e : q = 100000 := by norm_num [Preh, kJ] at h; linarith
  subst e; norm_num [kJ]

example := kviz_masa 100000 (by norm_num [Preh, kJ])

/-- Kviz 5, napaka: 70/0,50 = 140.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-konec-odseka
besedilo: »Vzel si toploto na koncu vodoravnega odseka ($70\,\text{kJ}$). Za taljenje šteje samo razlika $70 - 20 = 50\,\text{kJ}$.« -/
theorem kviz_konec : (70 / 0.50 : ℝ) = 140 ∧ (70 - 20 : ℝ) = 50 := by norm_num

/-- Kviz 5, napaka: 80/0,50 = 160.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-taliscna-temperatura
besedilo: »Vzel si temperaturo tališča ($80$) namesto toplote. Na vodoravni osi odčitaj začetek in konec vodoravnega odseka.« -/
theorem kviz_talisce : (80 / 0.50 : ℝ) = 160 ∧ (160 : ℝ) ≠ (70 - 20) / 0.50 := by norm_num

/-- Kviz 5: talilna toplota z grafa.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-talilna
besedilo: »Taljenje je vodoravni odsek pri $80\,^\circ\text{C}$, od $20$ do $70\,\text{kJ}$, torej $Q = 50\,\text{kJ}$. Zato $q_t = \dfrac{50\,\text{kJ}}{0{,}50\,\text{kg}} = 100\,\text{kJ/kg}$.« -/
theorem kviz_talilna (q : ℝ) (h : (70 - 20) * kJ = Preh 0.50 q) :
    (70 - 20 : ℝ) = 50 ∧ q = 50 * kJ / 0.50 ∧ q = 100 * kJ := by
  have e : q = 100000 := by norm_num [Preh, kJ] at h; linarith
  subst e; norm_num [kJ]

example := kviz_talilna 100000 (by norm_num [Preh, kJ])

/-- Toplota za maso m ledu s −5 °C do vode z 20 °C. -/
def Led (m : ℝ) : ℝ := Segr m cl (-5) 0 + Preh m qt + Segr m cv 0 20

/-- Kviz 6, napaka brez taljenja (18,9 kJ).
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-brez-taljenja
besedilo: »Pozabil si taljenje. Pri $0\,^\circ\text{C}$ led prejme še $0{,}20 \cdot 334\,000\,\text{J} = 66\,800\,\text{J}$, čeprav se temperatura ne spremeni.« -/
theorem kviz_brez : Segr 0.20 cl (-5) 0 + Segr 0.20 cv 0 20 = 18.9 * kJ ∧ Preh 0.20 qt = 0.20 * 334000 ∧
    Preh 0.20 qt = 66800 ∧ Led 0.20 = 18.9 * kJ + 66800 := by
  norm_num [Led, Segr, Preh, cl, cv, qt, kJ]

/-- Kviz 6, napaka s samo enim računom (21 kJ).
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-samo-voda
besedilo: »Računal si samo $0{,}20 \cdot 4200 \cdot 25\,\text{J}$: brez taljenja in s $c$ vode tudi za led.« -/
theorem kviz_samo : (0.20 * 4200 * 25 : ℝ) = 21 * kJ ∧ Segr 0.20 cv (-5) 20 = 0.20 * 4200 * 25 ∧
    Segr 0.20 cv (-5) 20 ≠ Led 0.20 := by
  norm_num [Led, Segr, Preh, cl, cv, qt, kJ]

/-- Kviz 6, napaka s c vode za led (87,8 kJ).
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-led-kot-voda
besedilo: »Taljenje imaš, a si tudi led segreval s $c$ vode. Led ima $c = 2100\,\text{J/(kg\,K)}$.« -/
theorem kviz_led : Segr 0.20 cv (-5) 0 + Preh 0.20 qt + Segr 0.20 cv 0 20 = 87.8 * kJ ∧ cl = 2100 ∧
    (87.8 * kJ : ℝ) ≠ Led 0.20 := by
  norm_num [Led, Segr, Preh, cl, cv, qt, kJ]

/-- Kviz 6, pretvorba v kJ in napaka z grami.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-pretvorba
besedilo: »Če si računal pravilno v J, deli s 1000: $85\,700\,\text{J} = 85{,}7\,\text{kJ}$. Če pa si maso vstavil v gramih, si dobil 1000-krat preveč: $200\,\text{g} = 0{,}20\,\text{kg}$.« -/
theorem kviz_pretvorba : (85700 : ℝ) = 85.7 * kJ ∧ Led 0.20 = 85700 ∧ Led 200 = 1000 * Led 0.20 ∧ (200 / 1000 : ℝ) = 0.20 := by
  norm_num [Led, Segr, Preh, cl, cv, qt, kJ]

/-- Kviz 6: vsi odseki.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-led
besedilo: »Po odsekih: led do $0\,^\circ\text{C}$: $0{,}20 \cdot 2100 \cdot 5\,\text{J} = 2100\,\text{J}$; taljenje: $0{,}20 \cdot 334\,000\,\text{J} = 66\,800\,\text{J}$; voda do $20\,^\circ\text{C}$: $0{,}20 \cdot 4200 \cdot 20\,\text{J} = 16\,800\,\text{J}$. Skupaj $85\,700\,\text{J} = 85{,}7\,\text{kJ}$.« -/
theorem kviz_odseki : Segr 0.20 cl (-5) 0 = 0.20 * 2100 * 5 ∧ Segr 0.20 cl (-5) 0 = 2100 ∧
    Preh 0.20 qt = 0.20 * 334000 ∧ Preh 0.20 qt = 66800 ∧ Segr 0.20 cv 0 20 = 0.20 * 4200 * 20 ∧
      Segr 0.20 cv 0 20 = 16800 ∧ Led 0.20 = 85700 ∧ Led 0.20 = 85.7 * kJ := by
  norm_num [Led, Segr, Preh, cl, cv, qt, kJ]

/-- Kviz 7, napaka brez izkoristka.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-brez-izkoristka
besedilo: »Tako bi bilo, če bi vsa toplota šla v vodo.« -/
theorem kviz_brez_izk (m : ℝ) (h : Segr 10 cv 15 75 = Preh m (15 * MJ)) : |m - 0.17| < 0.005 ∧ m < 0.56 := by
  have e : m = 0.168 := by norm_num [Segr, cv, Preh, MJ] at *; linarith
  subst e; norm_num [abs_lt]

example := kviz_brez_izk 0.168 (by norm_num [Segr, cv, Preh, MJ])

/-- Kviz 7, napaka z množenjem.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-mnozil
besedilo: »Z izkoristkom si množil namesto delil. Sproščena toplota mora biti večja od toplote, ki jo prejme voda.« -/
theorem kviz_mnozil : |0.30 * Segr 10 cv 15 75 / (15 * MJ) - 0.05| < 0.005 ∧
    ∀ Qv Qg : ℝ, 0 < Qv → Qv = 0.30 * Qg → Qv < Qg := by
  refine ⟨by norm_num [Segr, cv, MJ, abs_lt], fun Qv Qg h e => ?_⟩
  norm_num at e; linarith

example := kviz_mnozil.2 3 10 (by norm_num) (by norm_num)

/-- Kviz 7: masa drv.
trditev: FIZ-SS-2/notranja-energija-in-toplota#kviz-drva
besedilo: »Voda prejme $Q_{\text{voda}} = 10 \cdot 4200 \cdot 60\,\text{J} = 2\,520\,000\,\text{J}$. Drva morajo sprostiti $Q_{\text{g}} = \dfrac{2\,520\,000\,\text{J}}{0{,}30} = 8\,400\,000\,\text{J}$, zato je $m_{\text{g}} = \dfrac{8{,}4 \cdot 10^6\,\text{J}}{1{,}5 \cdot 10^7\,\text{J/kg}} = 0{,}56\,\text{kg}$.« -/
theorem kviz_drva (Qg m : ℝ) (h₁ : Segr 10 cv 15 75 = 0.30 * Qg) (h₂ : Qg = Preh m (15 * MJ)) :
    Segr 10 cv 15 75 = 10 * 4200 * 60 ∧ Segr 10 cv 15 75 = 2520000 ∧ Qg = 2520000 / 0.30 ∧ Qg = 8400000 ∧
      m = 8.4 * 10 ^ 6 / (1.5 * 10 ^ 7) ∧ m = 0.56 := by
  have e : Segr 10 cv 15 75 = 2520000 := by norm_num [Segr, cv]
  have e₁ : Qg = 8400000 := by rw [e] at h₁; norm_num at h₁; linarith
  have e₂ : m = 0.56 := by rw [e₁] at h₂; norm_num [Preh, MJ] at h₂ ⊢; linarith
  rw [e, e₁, e₂]; norm_num

example := kviz_drva 8400000 0.56 (by norm_num [Segr, cv]) (by norm_num [Preh, MJ])

end Evklid.Lekcije.FIZ_SS_2.NotranjaEnergijaInToplota
