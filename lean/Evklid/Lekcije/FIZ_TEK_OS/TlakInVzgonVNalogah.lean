/-
vir: content/lessons/FIZ-TEK-OS/tlak-in-vzgon-v-nalogah.md
sha256: c4b36c390feabb519bbb58e4881ffff1d488ba5664055ee8719c66b05843d018
Model: količine so realna števila v osnovnih enotah SI (m, m², m³, kg, kg/m³, N, Pa, N/kg; pri U-cevi in računih z njo v cm, kar razmerij ne spremeni),
enote so izpuščene. Hidrostatični tlak `tlak ρ g h` = ρgh je izpeljan iz teže stebra tekočine, deljene s ploščino. Sila na ploskev je tlak·ploščina, na navpično
steno integral tlaka po globini. `vzgon ρt g V` = ρt·g·V; za kvader je izpeljan iz razlike sil, za poljubno telo je Arhimedov zakon predpostavka (vzgon = teža
izpodrinjene tekočine). Plavanje: vzgon potopljenega dela = teža. Vezne posode: na isti višini v isti tekočini je tlak enak (zakon, predpostavka).
Mešanica alkohola in vode: prostornini se seštejeta (idealna mešanica). »≈«, »približno«, »skoraj« imajo mejo napake v izreku.
Ni v Leanu: Arhimedov zakon za telesa poljubne oblike (samo kvader), da zakoni veljajo za resnične tekočine, bolečina v ušesih, vzgon v zraku in stisljivost
plinov (brez števil), simulacija, analogija z navijači, strategija reševanja, risbe, izpis podatkov nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.TlakInVzgonVNalogah

/-- Hidrostatični tlak na globini h. -/
def tlak (ρ g h : ℝ) : ℝ := ρ * g * h

/-- Vzgon: teža tekočine z gostoto ρt in prostornino V. -/
def vzgon (ρt g V : ℝ) : ℝ := ρt * g * V

/-- Sila tekočine na navpično steno širine w med globinama a in b (vsota tlak·ploščina po trakovih). -/
noncomputable def silaStene (w ρ g a b : ℝ) : ℝ := w * ∫ h in a..b, tlak ρ g h

/-! ## Razlaga -/

/-- Razlaga: ploščina ploskve kocke s stranico 10 cm = 0,1 m je 0,01 m².
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#ploscina
besedilo: »Ploščina vsake ploskve je $S = 0{,}1\,\mathrm{m} \cdot 0{,}1\,\mathrm{m} = 0{,}01\,\mathrm{m^2}$« -/
theorem ploscina : (10 : ℝ) / 100 = 0.1 ∧ (0.1 : ℝ) * 0.1 = 0.01 := by norm_num

/-- Razlaga: steber s ploščino S > 0 in višino h ima prostornino S·h; iz m = ρV in teže G = mg sledita ρSh in ρgSh, teža na ploščino pa je ρgh.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#steber
besedilo: »Steber s ploščino $S$, višino $h$ in gostoto $\rho$ ima maso $\rho S h$ in težo $\rho g S h$. Ko težo delimo s $S$, ostane tlak $\rho g h$.« -/
theorem steber (ρ g S h V m G : ℝ) (hS : 0 < S) (hV : V = S * h) (hm : m = ρ * V) (hG : G = m * g) :
    m = ρ * S * h ∧ G = ρ * g * S * h ∧ G / S = tlak ρ g h := by
  subst hV hm hG
  refine ⟨by ring, by ring, ?_⟩
  rw [div_eq_iff hS.ne', tlak]; ring

example := steber 1000 10 0.01 0.2 0.002 2 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Tabela: na globini 0,2 m je tlak 2000 Pa, sila na 0,01 m² je 20 N.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#tabela-zgornja
besedilo: »| zgornja | $0{,}2\,\mathrm{m}$ | $2000\,\mathrm{Pa}$ | $20\,\mathrm{N}$ navzdol |« -/
theorem tabela_zgornja : tlak 1000 10 0.2 = 2000 ∧ tlak 1000 10 0.2 * 0.01 = 20 := by norm_num [tlak]

/-- Tabela: na globini 0,3 m je tlak 3000 Pa, sila na 0,01 m² je 30 N.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#tabela-spodnja
besedilo: »| spodnja | $0{,}3\,\mathrm{m}$ | $3000\,\mathrm{Pa}$ | $30\,\mathrm{N}$ navzgor |« -/
theorem tabela_spodnja : tlak 1000 10 0.3 = 3000 ∧ tlak 1000 10 0.3 * 0.01 = 30 := by norm_num [tlak]

/-- Sila na navpično steno je odvisna le od širine in globin.
pomozno -/
theorem stena (w ρ g a b : ℝ) : silaStene w ρ g a b = w * (ρ * g * ((b ^ 2 - a ^ 2) / 2)) := by
  simp only [silaStene, tlak]
  rw [intervalIntegral.integral_const_mul, integral_id]

/-- Tabela: stranske ploskve segajo od 0,2 do 0,3 m; na vsaki globini je tlak na obeh nasprotnih enak, vsaka dobi 25 N, nasprotno usmerjeni sili
(predznak +/−) se izničita.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#tabela-stranske
besedilo: »| stranske | od $0{,}2$ do $0{,}3\,\mathrm{m}$ | enako na nasprotnih | se izničijo |« -/
theorem tabela_stranske : silaStene 0.1 1000 10 0.2 0.3 = 25 ∧
    (silaStene 0.1 1000 10 0.2 0.3 + -silaStene 0.1 1000 10 0.2 0.3 = 0) ∧
    ∀ h, 0.2 ≤ h → h ≤ 0.3 → 2000 ≤ tlak 1000 10 h ∧ tlak 1000 10 h ≤ 3000 := by
  refine ⟨by rw [stena]; norm_num, by ring, fun h h₁ h₂ => ?_⟩
  simp only [tlak]; constructor <;> linarith

example := tabela_stranske.2.2 0.25 (by norm_num) (by norm_num)

/-- Razlaga: vodoravne sile na kocko se izničijo, navpična rezultanta je 30 N − 20 N = 10 N navzgor.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#rezultanta
besedilo: »Sila na ploskev je tlak krat ploščina. Na stranske ploskve voda pritiska enako z leve in z desne, zato se te sile izničijo. Ostane razlika navpičnih: $30\,\mathrm{N} - 20\,\mathrm{N} = 10\,\mathrm{N}$ navzgor. Tej sili rečemo **vzgon**.« -/
theorem rezultanta : silaStene 0.1 1000 10 0.2 0.3 - silaStene 0.1 1000 10 0.2 0.3 = 0 ∧
    tlak 1000 10 0.3 * 0.01 - tlak 1000 10 0.2 * 0.01 = 30 - 20 ∧ (30 : ℝ) - 20 = 10 := by
  refine ⟨sub_self _, ?_, ?_⟩ <;> norm_num [tlak]

/-- Razlaga: voda s prostornino kocke 0,001 m³ ima maso 1 kg in težo 10 N, kar je natanko razlika sil na kocko.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#izpodrinjena-voda
besedilo: »Prostornina kocke je $0{,}001\,\mathrm{m^3}$. Toliko vode kocka **izpodrine** (odrine s svojega mesta). Ta voda bi imela maso $1\,\mathrm{kg}$ in težo natanko $10\,\mathrm{N}$« -/
theorem izpodrinjena_voda : (0.1 : ℝ) ^ 3 = 0.001 ∧ (1000 : ℝ) * 0.001 = 1 ∧ (1 : ℝ) * 10 = 10 ∧ vzgon 1000 10 0.001 = 10 ∧
    tlak 1000 10 0.3 * 0.01 - tlak 1000 10 0.2 * 0.01 = vzgon 1000 10 0.001 := by norm_num [tlak, vzgon]

/-- Kvader z vodoravno ploskvijo S in višino c, zgornja ploskev na globini h: razlika sil je teža izpodrinjene tekočine.
pomozno -/
theorem kvader (ρt g S c h : ℝ) : tlak ρt g (h + c) * S - tlak ρt g h * S = vzgon ρt g (S * c) := by
  simp only [tlak, vzgon]; ring

/-- Premisli: na globinah 1,2 m in 1,3 m sta sili 120 N in 130 N, razlika je spet 10 N; pri vsakem kvadru je razlika odvisna le od višine c, ne od globine h.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#premisli-globlje
besedilo: »Ostane enak. Sila na zgornjo ploskev je zdaj $120\,\mathrm{N}$, na spodnjo $130\,\mathrm{N}$. Obe sta zrasli za enako, razlika je še vedno $10\,\mathrm{N}$. Vzgon je odvisen od razlike globin med ploskvama, ne od tega, kako globoko je telo.« -/
theorem premisli_globlje : tlak 1000 10 1.2 * 0.01 = 120 ∧ tlak 1000 10 1.3 * 0.01 = 130 ∧ (130 : ℝ) - 120 = 10 ∧
    ∀ ρt g S c h h', tlak ρt g (h + c) * S - tlak ρt g h * S = tlak ρt g (h' + c) * S - tlak ρt g h' * S := by
  refine ⟨by norm_num [tlak], by norm_num [tlak], by norm_num, fun ρt g S c h h' => ?_⟩
  rw [kvader, kvader]

/-- Posplošitev 1: teža stebra na ploščino je v vsaki tekočini ρgh; k-krat večja globina da k-krat večji tlak.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#sorazmernost-tlaka
besedilo: »tlak raste premo sorazmerno z globino« -/
theorem sorazmernost_tlaka (ρ g S : ℝ) (hS : 0 < S) : (∀ h, ρ * (S * h) * g / S = ρ * g * h) ∧
    ∀ k h, tlak ρ g (k * h) = k * tlak ρ g h := by
  refine ⟨fun h => ?_, fun k h => by simp only [tlak]; ring⟩
  rw [div_eq_iff hS.ne']; ring

example := sorazmernost_tlaka 1000 10 0.01 (by norm_num)

/-- Razlaga: v ozki cevi (S₁) in širokem bazenu (S₂) je teža stebra na ploščino na isti globini enaka.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#oblika-posode
besedilo: »v ozki cevi in v širokem bazenu je na isti globini tlak enak« -/
theorem oblika_posode (ρ g h S₁ S₂ : ℝ) (h₁ : 0 < S₁) (h₂ : 0 < S₂) : ρ * (S₁ * h) * g / S₁ = ρ * (S₂ * h) * g / S₂ := by
  rw [(sorazmernost_tlaka ρ g S₁ h₁).1, (sorazmernost_tlaka ρ g S₂ h₂).1]

example := oblika_posode 1000 10 2 0.01 1000 (by norm_num) (by norm_num)

/-- Arhimedov zakon: vzgon je teža izpodrinjene tekočine (masa ρt·Vp), torej ρt·g·Vp; za kvader to sledi iz razlike sil.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#arhimed
besedilo: »$$F_\mathrm{vz} = \rho_\mathrm{t} g V_\mathrm{p}$$« -/
theorem arhimed (Fvz m ρt g Vp : ℝ) (hm : m = ρt * Vp) (hF : Fvz = m * g) : Fvz = ρt * g * Vp ∧
    ∀ S c h, Vp = S * c → tlak ρt g (h + c) * S - tlak ρt g h * S = Fvz := by
  have e : Fvz = ρt * g * Vp := by rw [hF, hm]; ring
  refine ⟨e, fun S c h hV => ?_⟩
  rw [kvader, e, hV, vzgon]

example := (arhimed 10 1 1000 10 0.001 (by norm_num) (by norm_num)).2 0.01 0.1 0.2 (by norm_num)

/-- Razlaga: kvader (S, višina c), ki ga spodnja ploskev potopljena do d: potopljeno je S·min(d, c); vzgon strogo raste do d = c, potem je stalen.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#vzgon-raste
besedilo: »Vzgon raste, dokler telo potapljaš; ko je pod gladino v celoti, se ne spreminja več.« -/
theorem vzgon_raste (ρt g S c : ℝ) (hρ : 0 < ρt) (hg : 0 < g) (hS : 0 < S) :
    (∀ d d', d < d' → d' ≤ c → vzgon ρt g (S * min d c) < vzgon ρt g (S * min d' c)) ∧
    ∀ d, c ≤ d → vzgon ρt g (S * min d c) = vzgon ρt g (S * c) := by
  constructor
  · intro d d' h h'
    rw [min_eq_left (h.le.trans h'), min_eq_left h', vzgon, vzgon]
    have : 0 < ρt * g := mul_pos hρ hg
    exact mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_left h hS) this
  · intro d h; rw [min_eq_right h]

example := (vzgon_raste 1000 10 0.01 0.1 (by norm_num) (by norm_num) (by norm_num)).1 0.02 0.05 (by norm_num) (by norm_num)
example := (vzgon_raste 1000 10 0.01 0.1 (by norm_num) (by norm_num) (by norm_num)).2 3 (by norm_num)

/-- Teža in vzgon telesa z isto prostornino se primerjata kot gostoti.
pomozno -/
theorem primerjava {ρ ρt g V : ℝ} (hg : 0 < g) (hV : 0 < V) : vzgon ρt g V < ρ * V * g ↔ ρt < ρ := by
  have h : 0 < g * V := mul_pos hg hV
  rw [vzgon, show ρt * g * V = ρt * (g * V) by ring, show ρ * V * g = ρ * (g * V) by ring, mul_lt_mul_iff_left₀ h]

/-- Posplošitev 3: v celoti potopljeno telo (m = ρV) ima težo večjo od vzgona natanko tedaj, ko je njegova gostota večja od gostote tekočine.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#potone
besedilo: »V celoti potopljeno telo potone, če je teža večja od vzgona. Ker v obeh silah nastopa ista prostornina, to pomeni: če je gostota telesa večja od gostote tekočine.« -/
theorem potone (ρ ρt g V m : ℝ) (hg : 0 < g) (hV : 0 < V) (hm : m = ρ * V) : vzgon ρt g V < m * g ↔ ρt < ρ := by
  rw [hm]; exact primerjava hg hV

example := potone 2700 1000 10 0.001 2.7 (by norm_num) (by norm_num) (by norm_num)

/-- Posplošitev 3: plavajoče telo miruje, vzgon potopljenega dela je enak teži mg z m = ρV.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#ravnovesje-plavanja
besedilo: »$$\rho_\mathrm{t} g V_\mathrm{p} = \rho g V$$« -/
theorem ravnovesje_plavanja (ρ ρt g V Vp m : ℝ) (hg : 0 < g) (hV : 0 < V) (ht : 0 < ρt) (hr : ρ < ρt) (hm : m = ρ * V) :
    vzgon ρt g V > m * g ∧ (vzgon ρt g Vp = m * g ↔ ρt * g * Vp = ρ * g * V) ∧ (ρt * g * Vp = ρ * g * V → Vp < V) := by
  subst hm
  have h : 0 < g * V := mul_pos hg hV
  refine ⟨?_, ?_, fun he => ?_⟩
  · simp only [vzgon]; nlinarith [mul_lt_mul_of_pos_right hr h]
  · rw [vzgon, show ρ * V * g = ρ * g * V by ring]
  · by_contra! hc
    nlinarith [mul_lt_mul_of_pos_right hr h, mul_le_mul_of_nonneg_left hc (mul_pos ht hg).le]

example := (ravnovesje_plavanja 100 1000 10 0.003 0.0003 0.3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2.2
  (by norm_num)

/-- Posplošitev 3: iz enakosti vzgona in teže je delež potopljene prostornine razmerje gostot.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#delez
besedilo: »$$\frac{V_\mathrm{p}}{V} = \frac{\rho}{\rho_\mathrm{t}}$$« -/
theorem delez (ρ ρt g V Vp : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (ht : ρt ≠ 0) : ρt * g * Vp = ρ * g * V ↔ Vp / V = ρ / ρt := by
  rw [div_eq_div_iff hV ht]
  constructor
  · intro h; apply mul_left_cancel₀ hg; linear_combination h
  · intro h; linear_combination g * h

example := delez 100 1000 10 0.003 0.0003 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: 920/1030 ≈ 0,89; pod gladino je skoraj devet desetin ledene gore (malo manj kot 0,9).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#ledena-gora
besedilo: »Led z gostoto $920\,\mathrm{kg/m^3}$ v morju z gostoto $1030\,\mathrm{kg/m^3}$: $\dfrac{920}{1030} \approx 0{,}89$. Ledena gora ima skoraj devet desetin pod gladino.« -/
theorem ledena_gora (g V Vp : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (h : 1030 * g * Vp = 920 * g * V) :
    Vp / V = 920 / 1030 ∧ |(920 / 1030 : ℝ) - 0.89| < 0.005 ∧ (920 / 1030 : ℝ) < 0.9 ∧ (0.9 : ℝ) - 920 / 1030 < 0.01 :=
  ⟨(delez 920 1030 g V Vp hg hV (by norm_num)).mp h, by norm_num [abs_lt], by norm_num, by norm_num⟩

example := ledena_gora 10 1030 920 (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: v alkoholu (790) je teža ledu večja od vzgona; gostota idealne mešanice iz A alkohola in W vode z W raste; led se dvigne natanko
tedaj, ko gostota preseže 920.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#led-v-alkoholu
besedilo: »Najprej potone. Tudi ko je led v celoti potopljen, izpodrine alkohol z manjšo težo, kot je teža ledu, ker je gostota alkohola manjša od gostote ledu. Z dolivanjem vode gostota mešanice raste; ko preseže $920\,\mathrm{kg/m^3}$, je vzgon večji od teže in led splava.« -/
theorem led_v_alkoholu (g V A : ℝ) (hg : 0 < g) (hV : 0 < V) (hA : 0 < A) :
    vzgon 790 g V < 920 * V * g ∧
    (∀ W W' : ℝ, 0 ≤ W → W < W' → (790 * A + 1000 * W) / (A + W) < (790 * A + 1000 * W') / (A + W')) ∧
    ∀ ρ, 920 < ρ ↔ 920 * V * g < vzgon ρ g V := by
  refine ⟨(primerjava hg hV).mpr (by norm_num), fun W W' h0 h => ?_, fun ρ => ?_⟩
  · rw [div_lt_div_iff₀ (by positivity) (by linarith)]
    nlinarith [mul_lt_mul_of_pos_left h hA]
  · have h : 0 < g * V := mul_pos hg hV
    rw [vzgon, show ρ * g * V = ρ * (g * V) by ring, show 920 * V * g = 920 * (g * V) by ring, mul_lt_mul_iff_left₀ h]

example := (led_v_alkoholu 10 0.001 1 (by norm_num) (by norm_num) (by norm_num)).2.1 1 2 (by norm_num) (by norm_num)

/-- Posplošitev 4: v vseh krakih ista tekočina in enak tlak v isti točki spodaj: gladine h₁, h₂, … so enako visoke (za poljubno mnogo krakov).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#vezne-posode
besedilo: »Če je v vseh krakih ena tekočina, so gladine na isti višini, ne glede na obliko krakov.« -/
theorem vezne_posode (n : ℕ) (h : Fin n → ℝ) (ρ g p : ℝ) (hρ : 0 < ρ) (hg : 0 < g) (hp : ∀ i, tlak ρ g (h i) = p) (i j : Fin n) :
    h i = h j := by
  have e := (hp i).trans (hp j).symm
  simp only [tlak] at e
  exact mul_left_cancel₀ (mul_pos hρ hg).ne' e

example := vezne_posode 2 (fun _ => 0.1) 1000 10 1000 (by norm_num) (by norm_num) (fun _ => by norm_num [tlak]) 0 1

/-- Posplošitev 4: tlaka obeh stebrov nad mejo (ob enakem zračnem tlaku p₀) sta enaka natanko tedaj, ko je ρ₁h₁ = ρ₂h₂; g se krajša.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#dve-tekocini
besedilo: »$$\rho_1 h_1 = \rho_2 h_2$$« -/
theorem dve_tekocini (ρ₁ ρ₂ g h₁ h₂ p₀ : ℝ) (hg : g ≠ 0) :
    (ρ₁ * g * h₁ = ρ₂ * g * h₂ ↔ ρ₁ * h₁ = ρ₂ * h₂) ∧
    (p₀ + tlak ρ₁ g h₁ = p₀ + tlak ρ₂ g h₂ ↔ ρ₁ * h₁ = ρ₂ * h₂) := by
  have h : ρ₁ * g * h₁ = ρ₂ * g * h₂ ↔ ρ₁ * h₁ = ρ₂ * h₂ := by
    constructor
    · intro h; apply mul_left_cancel₀ hg; linear_combination h
    · intro h; linear_combination g * h
  exact ⟨h, by rw [add_right_inj]; exact h⟩

example := dve_tekocini 800 1000 10 0.1 0.08 100000 (by norm_num)

/-- Posplošitev 4: pod mejo je v obeh krakih voda, zato je pri enakem tlaku v globini d pod mejo tlak tudi na ravnini meje v obeh krakih enak; iz
enakosti ρ₁gh₁ = ρ₂gh₂ se g ≠ 0 krajša.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#ravnina-meje
besedilo: »Pod njo je v obeh krakih voda, zato je tlak na tej ravnini v obeh krakih enak. Iz $\rho_1 g h_1 = \rho_2 g h_2$ se $g$ krajša:« -/
theorem ravnina_meje (pL pD ρv ρ₁ ρ₂ g d h₁ h₂ : ℝ) (hg : g ≠ 0) (h : pL + tlak ρv g d = pD + tlak ρv g d) :
    pL = pD ∧ (ρ₁ * g * h₁ = ρ₂ * g * h₂ ↔ ρ₁ * h₁ = ρ₂ * h₂) :=
  ⟨add_right_cancel h, (dve_tekocini ρ₁ ρ₂ g h₁ h₂ 0 hg).1⟩

example := ravnina_meje 800 800 1000 800 1000 10 0.1 0.1 0.08 (by norm_num) rfl

/-- Razlaga: pri ρ₁h₁ = ρ₂h₂ (vse pozitivno) stoji redkejša tekočina višje, in obratno.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#redkejsa-visje
besedilo: »Redkejša tekočina stoji višje.« -/
theorem redkejsa_visje (ρ₁ ρ₂ h₁ h₂ : ℝ) (r₁ : 0 < ρ₁) (r₂ : 0 < ρ₂) (k₁ : 0 < h₁) (k₂ : 0 < h₂) (h : ρ₁ * h₁ = ρ₂ * h₂) :
    ρ₁ < ρ₂ ↔ h₂ < h₁ := by
  constructor
  · intro hr; by_contra! hc
    nlinarith [mul_lt_mul_of_pos_right hr k₁, mul_le_mul_of_nonneg_left hc r₂.le]
  · intro hh; by_contra! hc
    nlinarith [mul_lt_mul_of_pos_left hh r₁, mul_le_mul_of_nonneg_right hc k₂.le]

example := redkejsa_visje 800 1000 10 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1 (obrazec): teža stebra tekočine nad ploskvijo S > 0 je F = p·S, kjer je p = ρgh.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer1-obrazec
besedilo: »$p = \rho g h$, nato $F = p \cdot S$« -/
theorem primer1_obrazec (ρ g h S F p : ℝ) (hS : 0 < S) (hF : F = ρ * (S * h) * g) (hp : p = F / S) : p = ρ * g * h ∧ F = p * S := by
  constructor
  · rw [hp, hF]; exact (sorazmernost_tlaka ρ g S hS).1 h
  · rw [hp, div_mul_cancel₀ _ hS.ne']

example := primer1_obrazec 1000 10 4 0.00005 2 40000 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: tlak na globini 4 m je 40 000 Pa = 40 kPa.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer1-tlak
besedilo: »Tlak na dnu: $p = 1000 \cdot 10 \cdot 4 = 40\,000\,\mathrm{Pa}$, kar je $40\,\mathrm{kPa}$.« -/
theorem primer1_tlak : tlak 1000 10 4 = 1000 * 10 * 4 ∧ (1000 : ℝ) * 10 * 4 = 40000 ∧ (40000 : ℝ) = 40 * 1000 := by norm_num [tlak]

/-- Primer 1, korak 2: 1 cm = 1/100 m, zato je 0,5 cm² = 0,00005 m².
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer1-ploscina
besedilo: »Ploščino pretvorimo v kvadratne metre, ker je paskal newton na kvadratni meter: $0{,}5\,\mathrm{cm^2} = 0{,}00005\,\mathrm{m^2}$.« -/
theorem primer1_ploscina : (0.5 : ℝ) * (1 / 100) ^ 2 = 0.00005 := by norm_num

/-- Primer 1, korak 3: sila na bobnič je 2 N.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer1-sila
besedilo: »Sila: $F = 40\,000 \cdot 0{,}00005 = 2\,\mathrm{N}$.« -/
theorem primer1_sila : tlak 1000 10 4 * 0.00005 = 40000 * 0.00005 ∧ (40000 : ℝ) * 0.00005 = 2 := by norm_num [tlak]

/-- Primer 1, odgovor: 40 kPa in 2 N, kar je teža 200 g pri g = 10 N/kg.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer1-odgovor
besedilo: »Odgovor: tlak na dnu je $40\,\mathrm{kPa}$; na bobnič voda pritiska s silo $2\,\mathrm{N}$, kot bi nanj položil $200\,\mathrm{g}$.« -/
theorem primer1_odgovor : tlak 1000 10 4 = 40 * 1000 ∧ tlak 1000 10 4 * (0.5 * (1 / 100) ^ 2) = 2 ∧ (200 / 1000 : ℝ) * 10 = 2 := by
  norm_num [tlak]

/-! ## Primer 2 -/

/-- Primer 2 (obrazec): delež pod gladino za prosto plavajočo desko z maso m = ρV in sila roke F, ki s težo uravnovesi vzgon cele deske.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer2-obrazec
besedilo: »$\dfrac{V_\mathrm{p}}{V} = \dfrac{\rho}{\rho_\mathrm{t}}$; ko je deska vsa pod vodo: $F = \rho_\mathrm{t} g V - mg$« -/
theorem primer2_obrazec (ρ ρt g V Vp m F : ℝ) (hg : g ≠ 0) (hV : V ≠ 0) (ht : ρt ≠ 0) (hm : m = ρ * V)
    (hp : vzgon ρt g Vp = m * g) (hF : F + m * g = vzgon ρt g V) : Vp / V = ρ / ρt ∧ F = ρt * g * V - m * g := by
  constructor
  · rw [← delez ρ ρt g V Vp hg hV ht]; rw [vzgon, hm] at hp; linear_combination hp
  · rw [vzgon] at hF; linarith

example := primer2_obrazec 100 1000 10 0.003 0.0003 0.3 27 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [vzgon]) (by norm_num [vzgon])

/-- Primer 2, korak 1: gostota deske je 0,3/0,003 = 100 kg/m³.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer2-gostota
besedilo: »Gostota deske: $\rho = \dfrac{0{,}3}{0{,}003} = 100\,\mathrm{kg/m^3}$.« -/
theorem primer2_gostota (ρ : ℝ) : (0.3 = ρ * 0.003 ↔ ρ = 0.3 / 0.003) ∧ (0.3 : ℝ) / 0.003 = 100 := by
  refine ⟨?_, by norm_num⟩
  rw [eq_div_iff (by norm_num)]; exact eq_comm

/-- Primer 2, korak 2: delež je 100/1000 = 0,1; od 3 dm³ je pod vodo 0,3 dm³.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer2-delez
besedilo: »Delež pod vodo: $\dfrac{100}{1000} = 0{,}1$, torej desetina deske ($0{,}3\,\mathrm{dm^3}$).« -/
theorem primer2_delez (Vp : ℝ) : (1000 * 10 * Vp = 100 * 10 * 0.003 ↔ Vp / 0.003 = 100 / 1000) ∧ (100 : ℝ) / 1000 = 0.1 ∧
    (0.1 : ℝ) = 1 / 10 ∧ (0.1 : ℝ) * 3 = 0.3 :=
  ⟨delez 100 1000 10 0.003 Vp (by norm_num) (by norm_num) (by norm_num), by norm_num, by norm_num, by norm_num⟩

/-- Primer 2, korak 3: vzgon cele deske je 30 N (3 dm³ = 0,003 m³).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer2-vzgon
besedilo: »Ko je deska vsa pod vodo, je vzgon $F_\mathrm{vz} = 1000 \cdot 10 \cdot 0{,}003 = 30\,\mathrm{N}$.« -/
theorem primer2_vzgon : (3 : ℝ) * (1 / 10) ^ 3 = 0.003 ∧ vzgon 1000 10 0.003 = 1000 * 10 * 0.003 ∧ (1000 : ℝ) * 10 * 0.003 = 30 := by
  norm_num [vzgon]

/-- Primer 2, korak 4: teža je 3 N, sila roke pa iz ravnovesja teža + F = vzgon natanko 27 N.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer2-sila
besedilo: »Teža deske je $F_g = 0{,}3 \cdot 10 = 3\,\mathrm{N}$. Roka mora dodati razliko, ker morata teža in sila roke skupaj uravnovesiti vzgon: $F = 30 - 3 = 27\,\mathrm{N}$.« -/
theorem primer2_sila (F : ℝ) : (0.3 : ℝ) * 10 = 3 ∧ (0.3 * 10 + F = vzgon 1000 10 0.003 ↔ F = 30 - 3) ∧ (30 : ℝ) - 3 = 27 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  simp only [vzgon]; constructor <;> intro h <;> linarith

/-- Primer 2, odgovor: ravnovesje proste deske velja natanko pri Vp = desetina prostornine, sila za celo potopitev je 27 N.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer2-odgovor
besedilo: »Odgovor: prosto plavajoča deska ima pod vodo desetino prostornine; v celoti jo potopiš s silo $27\,\mathrm{N}$.« -/
theorem primer2_odgovor (Vp F : ℝ) : (vzgon 1000 10 Vp = 0.3 * 10 ↔ Vp = 0.003 / 10) ∧
    (0.3 * 10 + F = vzgon 1000 10 0.003 ↔ F = 27) := by
  simp only [vzgon]; constructor <;> constructor <;> intro h <;> linarith

/-! ## Primer 3 -/

/-- Primer 3 (obrazec): enak skupni tlak na višini meje (p₀ + ρ₁gh₁ = p₀ + ρ₂gh₂) da ρ₁h₁ = ρ₂h₂.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer3-obrazec
besedilo: »Na višini meje: $\rho_1 h_1 = \rho_2 h_2$« -/
theorem primer3_obrazec (ρ₁ ρ₂ g h₁ h₂ p₀ : ℝ) (hg : g ≠ 0) (h : p₀ + tlak ρ₁ g h₁ = p₀ + tlak ρ₂ g h₂) : ρ₁ * h₁ = ρ₂ * h₂ :=
  (dve_tekocini ρ₁ ρ₂ g h₁ h₂ p₀ hg).2.mp h

example := primer3_obrazec 800 1000 10 0.1 0.08 100000 (by norm_num) (by norm_num [tlak])

/-- Primer 3, korak 1: pod mejo je v obeh krakih voda: če je tlak d pod mejo enak (skupno dno), je enak tudi na meji.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer3-meja
besedilo: »Pod mejo olje–voda je v obeh krakih voda, zato je tlak na višini meje v obeh krakih enak.« -/
theorem primer3_meja (pL pD g d : ℝ) : pL + tlak 1000 g d = pD + tlak 1000 g d ↔ pL = pD := add_left_inj _

/-- Primer 3, korak 2: 800·10 = 1000·h₂ natanko za h₂ = 8 (cm).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer3-visina
besedilo: »Višina vode nad mejo v levem kraku: $h_2 = \dfrac{800 \cdot 10}{1000} = 8\,\mathrm{cm}$.« -/
theorem primer3_visina (h₂ : ℝ) : (800 * 10 = 1000 * h₂ ↔ h₂ = 800 * 10 / 1000) ∧ (800 * 10 / 1000 : ℝ) = 8 := by
  refine ⟨?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 3: voda se preseli (enak presek S: S·x levo = S·y desno), zato je razlika med levo gladino (z + x) in mejo (z − y) enaka 2x; ta je 8
natanko za x = 4.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer3-dvig
besedilo: »Meja v desnem kraku se spusti za $x$, gladina v levem se dvigne za enako $x$, ker je presek enak in se voda samo preseli. Gladina vode levo je zato $2x$ nad mejo, to pa je ravno $h_2$: $2x = 8\,\mathrm{cm}$, od koder $x = 4\,\mathrm{cm}$.« -/
theorem primer3_dvig (S x y z : ℝ) (hS : 0 < S) (h : S * x = S * y) :
    y = x ∧ (z + x) - (z - y) = 2 * x ∧ (2 * x = 8 ↔ x = 4) := by
  have e : y = x := (mul_left_cancel₀ hS.ne' h).symm
  refine ⟨e, by rw [e]; ring, ?_⟩
  constructor <;> intro h <;> linarith

example := primer3_dvig 2 4 4 14 (by norm_num) (by norm_num)

/-- Primer 3, korak 4: gladini nad mejo sta 10 cm in 8 cm, razlika je 2 cm.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer3-razlika
besedilo: »Razlika gladin: $\Delta h = h_1 - h_2 = 10 - 8 = 2\,\mathrm{cm}$.« -/
theorem primer3_razlika (h₂ : ℝ) (h : 800 * 10 = 1000 * h₂) : 10 - h₂ = 10 - 8 ∧ (10 : ℝ) - 8 = 2 :=
  ⟨by linarith, by norm_num⟩

example := primer3_razlika 8 (by norm_num)

/-- Primer 3, odgovor: iz enakih tlakov in stalne prostornine vode je x = 4 in razlika gladin 2 (cm).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer3-odgovor
besedilo: »Odgovor: voda v levem kraku se dvigne za $4\,\mathrm{cm}$; gladina olja je $2\,\mathrm{cm}$ višje od gladine vode.« -/
theorem primer3_odgovor (x h₂ : ℝ) : (800 * 10 = 1000 * h₂ ∧ h₂ = 2 * x) ↔ x = 4 ∧ h₂ = 8 ∧ 10 - h₂ = 2 := by
  constructor
  · rintro ⟨a, b⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨rfl, rfl, _⟩; norm_num

/-! ## Primer 4 -/

/-- Primer 4 (obrazec): pri plavanju ρt·g·Vp = mg natanko tedaj, ko je Vp = m/ρt.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer4-obrazec
besedilo: »Plavanje: $\rho_\mathrm{t} g V_\mathrm{p} = mg$, torej $V_\mathrm{p} = \dfrac{m}{\rho_\mathrm{t}}$« -/
theorem primer4_obrazec (ρt g Vp m : ℝ) (hg : g ≠ 0) (ht : ρt ≠ 0) : ρt * g * Vp = m * g ↔ Vp = m / ρt := by
  rw [eq_div_iff ht]
  constructor
  · intro h; apply mul_left_cancel₀ hg; linear_combination h
  · intro h; linear_combination g * h

example := primer4_obrazec 1000 10 0.09 90 (by norm_num) (by norm_num)

/-- Primer 4, korak 1: vzgon je enak skupni teži kajakaša (70 kg) in kajaka (20 kg); g ≠ 0 se krajša.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer4-g
besedilo: »Kajak plava, zato je vzgon enak skupni teži; $g$ se na obeh straneh krajša.« -/
theorem primer4_g (ρt g Vp : ℝ) (hg : g ≠ 0) : vzgon ρt g Vp = 70 * g + 20 * g ↔ ρt * Vp = 70 + 20 := by
  rw [vzgon]
  constructor
  · intro h; apply mul_left_cancel₀ hg; linear_combination h
  · intro h; linear_combination g * h

example := primer4_g 1000 10 0.09 (by norm_num)

/-- Primer 4, korak 2: v reki je pod gladino 90/1000 = 0,09 m³ = 90 L (1 L = 1/1000 m³).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer4-reka
besedilo: »V reki: $V_\mathrm{p} = \dfrac{90}{1000} = 0{,}09\,\mathrm{m^3} = 90\,\mathrm{L}$.« -/
theorem primer4_reka (Vp : ℝ) : (vzgon 1000 10 Vp = 90 * 10 ↔ Vp = 90 / 1000) ∧ (90 / 1000 : ℝ) = 0.09 ∧
    (0.09 : ℝ) = 90 * (1 / 1000) :=
  ⟨primer4_obrazec 1000 10 Vp 90 (by norm_num) (by norm_num), by norm_num, by norm_num⟩

/-- Primer 4, rešitev: na morju 90/1030 ≈ 0,087 m³ ≈ 87 L, okoli 3 L manj kot v reki; splošno gostejša voda pomeni manjšo potopljeno prostornino.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#primer4-morje
besedilo: »$V_\mathrm{p} = \dfrac{90}{1030} \approx 0{,}087\,\mathrm{m^3}$, približno $87\,\mathrm{L}$. Kajak je na morju za okoli $3\,\mathrm{L}$ manj potopljen, ker gostejša voda da enak vzgon z manjšo izpodrinjeno prostornino.« -/
theorem primer4_morje (Vp : ℝ) : (vzgon 1030 10 Vp = 90 * 10 ↔ Vp = 90 / 1030) ∧ |(90 / 1030 : ℝ) - 0.087| < 0.0005 ∧
    |(90 / 1030 : ℝ) * 1000 - 87| < 0.5 ∧ |(90 / 1000 - 90 / 1030 : ℝ) * 1000 - 3| < 0.5 ∧
    ∀ m ρ ρ' : ℝ, 0 < m → 0 < ρ → ρ < ρ' → m / ρ' < m / ρ :=
  ⟨primer4_obrazec 1030 10 Vp 90 (by norm_num) (by norm_num), by norm_num [abs_lt], by norm_num [abs_lt], by norm_num [abs_lt],
    fun _ _ _ hm hr h => div_lt_div_of_pos_left hm hr h⟩

example := (primer4_morje 0).2.2.2.2 90 1000 1030 (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake: teža stebra na ploščino je ρgh ne glede na ploščino S (količino vode); pri dani gostoti in g enaka globina pomeni enak tlak.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#napaka-vec-vode
besedilo: »Tlak je odvisen le od globine in gostote: $p = \rho g h$« -/
theorem napaka_vec_vode (ρ g h : ℝ) : (∀ S : ℝ, 0 < S → ρ * (S * h) * g / S = ρ * g * h) ∧ tlak ρ g h = ρ * g * h :=
  ⟨fun S hS => (sorazmernost_tlaka ρ g S hS).1 h, rfl⟩

example := (napaka_vec_vode 1000 10 2).1 5 (by norm_num)

/-- Pogoste napake: če se kvader spusti za x > 0, tlaka na obeh ploskvah zrasteta za isto ρgx, vzgon ostane enak.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#napaka-globlje
besedilo: »Tlak z globino res raste, a na zgornjo in spodnjo ploskev enako. Ko je telo v celoti pod vodo, je vzgon na vsaki globini enak.« -/
theorem napaka_globlje (ρt g S c h x : ℝ) (hρ : 0 < ρt) (hg : 0 < g) (hx : 0 < x) :
    tlak ρt g (h + x) - tlak ρt g h = ρt * g * x ∧ tlak ρt g (h + x + c) - tlak ρt g (h + c) = ρt * g * x ∧ 0 < ρt * g * x ∧
    tlak ρt g (h + x + c) * S - tlak ρt g (h + x) * S = tlak ρt g (h + c) * S - tlak ρt g h * S := by
  refine ⟨by simp only [tlak]; ring, by simp only [tlak]; ring, by positivity, by rw [kvader, kvader]⟩

example := napaka_globlje 1000 10 0.01 0.1 0.2 1 (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: potopljeni kocki enake velikosti a (gostoti ρs svinca in ρl lesa) dobita enak vzgon, čeprav sta teži različni; teža odloči, ali
telo potone (teža > vzgon).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#napaka-tezje
besedilo: »Svinčena in lesena kocka enake velikosti, obe v celoti pod vodo, dobita enak vzgon. Teža le odloči, ali telo potone.« -/
theorem napaka_tezje (ρs ρl ρt g a Fs Fl : ℝ) (hg : 0 < g) (ha : 0 < a) (hs : ρt < ρs) (hl : ρl < ρt)
    (h₁ : Fs = vzgon ρt g (a ^ 3)) (h₂ : Fl = vzgon ρt g (a ^ 3)) :
    Fs = Fl ∧ Fs < ρs * a ^ 3 * g ∧ ρl * a ^ 3 * g < Fl := by
  refine ⟨h₁.trans h₂.symm, by rw [h₁]; exact (primerjava hg (by positivity)).mpr hs, ?_⟩
  have h : 0 < g * a ^ 3 := by positivity
  rw [h₂, vzgon]; nlinarith [mul_lt_mul_of_pos_right hl h]

example := napaka_tezje 11300 600 1000 10 0.1 10 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [vzgon])
  (by norm_num [vzgon])

/-- Pogoste napake: pri telesu, redkejšem od tekočine, je ρt·g·V s celo prostornino večje od teže, ravnovesja torej ni; enakost velja natanko
pri potopljenem delu Vp = m/ρt.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#napaka-cela-prostornina
besedilo: »Kdor pri plavajoči deski vstavi celo $V$ v $\rho_\mathrm{t} g V$, dobi vzgon, ki je večji od teže, in telo, ki ne bi smelo mirovati. Popravek: pri plavanju vstavi $V_\mathrm{p}$ in izenači vzgon s težo.« -/
theorem napaka_cela_prostornina (ρ ρt g V m : ℝ) (hg : 0 < g) (hV : 0 < V) (ht : 0 < ρt) (hr : ρ < ρt) (hm : m = ρ * V) :
    m * g < ρt * g * V ∧ ρt * g * V ≠ m * g ∧ ∀ Vp, vzgon ρt g Vp = m * g ↔ Vp = m / ρt := by
  have h := (ravnovesje_plavanja ρ ρt g V V m hg hV ht hr hm).1
  exact ⟨h, h.ne', fun Vp => primer4_obrazec ρt g Vp m hg.ne' ht.ne'⟩

example := napaka_cela_prostornina 100 1000 10 0.003 0.3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: pri ρ₁h₁ = ρ₂h₂ (pozitivne količine) sta gladini enaki natanko pri enaki gostoti; redkejša tekočina stoji višje.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#napaka-enaki-gladini
besedilo: »Gladini sta enaki le, če je v krakih ista tekočina. Z oljem in vodo izenačiš $\rho_1 h_1 = \rho_2 h_2$ na višini meje; redkejša tekočina stoji višje.« -/
theorem napaka_enaki_gladini (ρ₁ ρ₂ h₁ h₂ : ℝ) (r₁ : 0 < ρ₁) (r₂ : 0 < ρ₂) (k₁ : 0 < h₁) (k₂ : 0 < h₂) (h : ρ₁ * h₁ = ρ₂ * h₂) :
    (h₁ = h₂ ↔ ρ₁ = ρ₂) ∧ (ρ₁ < ρ₂ ↔ h₂ < h₁) := by
  refine ⟨⟨fun e => ?_, fun e => ?_⟩, redkejsa_visje ρ₁ ρ₂ h₁ h₂ r₁ r₂ k₁ k₂ h⟩
  · rw [e] at h; exact mul_right_cancel₀ k₂.ne' h
  · rw [e] at h; exact mul_left_cancel₀ r₂.ne' h

example := napaka_enaki_gladini 800 1000 10 8 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: tlak ρgh; steber s poljubnim presekom S (oblika posode) da isto vrednost.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#povzetek-tlak
besedilo: »Hidrostatični tlak: $p = \rho g h$; odvisen le od gostote tekočine in globine, ne od oblike posode.« -/
theorem povzetek_tlak (ρ g h S : ℝ) (hS : 0 < S) : tlak ρ g h = ρ * g * h ∧ ρ * (S * h) * g / S = tlak ρ g h :=
  ⟨rfl, (sorazmernost_tlaka ρ g S hS).1 h⟩

example := povzetek_tlak 1000 10 2 5 (by norm_num)

/-- Povzetek: vzgon je teža izpodrinjene tekočine ρt·Vp·g; za v celoti potopljen kvader je razlika sil pri vseh globinah h enaka temu.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#povzetek-vzgon
besedilo: »Vzgon (Arhimedov zakon): $F_\mathrm{vz} = \rho_\mathrm{t} g V_\mathrm{p}$, teža izpodrinjene tekočine; pri v celoti potopljenem telesu neodvisen od globine.« -/
theorem povzetek_vzgon (Fvz ρt g Vp : ℝ) (h : Fvz = (ρt * Vp) * g) : Fvz = ρt * g * Vp ∧
    ∀ S c h, Vp = S * c → tlak ρt g (h + c) * S - tlak ρt g h * S = Fvz := arhimed Fvz _ ρt g Vp rfl h

example := (povzetek_vzgon 10 1000 10 0.001 (by norm_num)).2 0.01 0.1 5 (by norm_num)

/-- Povzetek: potopljeno telo sili navzgor natanko pri ρ < ρt; pri plavanju je delež pod gladino ρ/ρt (in je manjši od 1).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#povzetek-plavanje
besedilo: »Telo plava, če je njegova gostota manjša od gostote tekočine; delež pod gladino je $\dfrac{\rho}{\rho_\mathrm{t}}$.« -/
theorem povzetek_plavanje (ρ ρt g V : ℝ) (hg : 0 < g) (hV : 0 < V) (ht : 0 < ρt) : (ρ * V * g < vzgon ρt g V ↔ ρ < ρt) ∧
    (∀ Vp, vzgon ρt g Vp = ρ * V * g ↔ Vp / V = ρ / ρt) ∧ (ρ < ρt ↔ ρ / ρt < 1) := by
  have h : 0 < g * V := mul_pos hg hV
  refine ⟨?_, fun Vp => ?_, by rw [div_lt_one ht]⟩
  · rw [vzgon, show ρt * g * V = ρt * (g * V) by ring, show ρ * V * g = ρ * (g * V) by ring, mul_lt_mul_iff_left₀ h]
  · rw [← delez ρ ρt g V Vp hg.ne' hV.ne' ht.ne', vzgon, show ρ * V * g = ρ * g * V by ring]

example := povzetek_plavanje 100 1000 10 0.003 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: sila F, ki s težo uravnovesi vzgon v celoti potopljenega telesa, je vzgon − teža (pri plavajočem telesu, ρ < ρt, pozitivna).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#povzetek-sila
besedilo: »Sila, s katero v celoti potopiš plavajoče telo, je vzgon minus teža.« -/
theorem povzetek_sila (F ρ ρt g V : ℝ) (hg : 0 < g) (hV : 0 < V) (ht : 0 < ρt) (hr : ρ < ρt) :
    (F + ρ * V * g = vzgon ρt g V ↔ F = vzgon ρt g V - ρ * V * g) ∧ 0 < vzgon ρt g V - ρ * V * g :=
  ⟨eq_sub_iff_add_eq.symm, sub_pos.mpr (((povzetek_plavanje ρ ρt g V hg hV ht).1).mpr hr)⟩

example := povzetek_sila 27 100 1000 10 0.003 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: ista tekočina (ρ, g > 0): enaka tlaka natanko pri enakih gladinah; dve tekočini: ρ₁h₁ = ρ₂h₂ od meje navzgor.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#povzetek-vezne
besedilo: »Vezne posode: ena tekočina, enake gladine; dve tekočini, $\rho_1 h_1 = \rho_2 h_2$ od meje navzgor.« -/
theorem povzetek_vezne (ρ ρ₁ ρ₂ g h₁ h₂ : ℝ) (hρ : 0 < ρ) (hg : 0 < g) : (tlak ρ g h₁ = tlak ρ g h₂ ↔ h₁ = h₂) ∧
    (tlak ρ₁ g h₁ = tlak ρ₂ g h₂ ↔ ρ₁ * h₁ = ρ₂ * h₂) :=
  ⟨by simp only [tlak]; exact mul_right_inj' (mul_pos hρ hg).ne', (dve_tekocini ρ₁ ρ₂ g h₁ h₂ 0 hg.ne').1⟩

example := povzetek_vezne 1000 800 1000 10 10 8 (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Z analogijo: spodnja sila (globina h + c) je večja od zgornje; enaka okrepitev x obeh pusti prednost enako: težo izpodrinjene vode.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#analogija-vrv
besedilo: »Spodnja ekipa (voda pod telesom) je vedno nekoliko močnejša od zgornje, ker stoji globlje. Če obe ekipi dobita enako okrepitev (telo spustiš globlje), zmaga spodnja z isto prednostjo kot prej. Prednost je točno teža izpodrinjene vode.« -/
theorem analogija_vrv (g S c h x : ℝ) (hg : 0 < g) (hS : 0 < S) (hc : 0 < c) :
    tlak 1000 g h * S < tlak 1000 g (h + c) * S ∧
    (tlak 1000 g (h + c) * S + x) - (tlak 1000 g h * S + x) = tlak 1000 g (h + c) * S - tlak 1000 g h * S ∧
    tlak 1000 g (h + c) * S - tlak 1000 g h * S = 1000 * (S * c) * g := by
  have e : tlak 1000 g (h + c) * S - tlak 1000 g h * S = 1000 * (S * c) * g := by simp only [tlak]; ring
  have p : 0 < 1000 * (S * c) * g := by positivity
  exact ⟨by linarith, by ring, e⟩

example := analogija_vrv 10 0.01 0.1 0.2 100 (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: na 10 m je hidrostatični tlak 100 000 Pa, skupni (p₀ = 100 kPa) dvakratnik p₀; p₀ se v enačbi za vezni posodi krajša.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#zracni-tlak
besedilo: »Na globini $10\,\mathrm{m}$ v vodi je hidrostatični tlak $1000 \cdot 10 \cdot 10 = 100\,000\,\mathrm{Pa}$, torej je skupni tlak tam dvakrat večji kot na gladini. V nalogah z veznimi posodami se $p_0$ krajša, ker deluje na obe odprti gladini enako.« -/
theorem zracni_tlak : tlak 1000 10 10 = 1000 * 10 * 10 ∧ (1000 : ℝ) * 10 * 10 = 100000 ∧
    100 * 1000 + tlak 1000 10 10 = 2 * (100 * 1000) ∧
    ∀ p₀ p₁ p₂ : ℝ, p₀ + p₁ = p₀ + p₂ ↔ p₁ = p₂ := by
  refine ⟨rfl, by norm_num, by norm_num [tlak], fun p₀ p₁ p₂ => add_right_inj p₀⟩

/-! ## Preveri se -/

/-- Kviz 1, napačno: pri prostem plavanju je vzgon enak teži; v celoti pod vodo je pri žogi (ρ < ρt) večji od teže.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz1-teza
besedilo: »To velja le, ko žoga prosto plava. Pod vodo je vzgon večji od teže« -/
theorem kviz1_teza (ρ ρt g V Vp : ℝ) (hg : 0 < g) (hV : 0 < V) (ht : 0 < ρt) (hr : ρ < ρt) :
    (vzgon ρt g Vp = ρ * V * g ↔ Vp / V = ρ / ρt) ∧ ρ * V * g < vzgon ρt g V := by
  have h := povzetek_plavanje ρ ρt g V hg hV ht
  exact ⟨h.2.1 Vp, h.1.mpr hr⟩

example := kviz1_teza 100 1000 10 0.004 0.0004 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 1, napačno: pri spustu za x zrasteta sili na zgornjo in spodnjo ploskev enako, razlika ostane (kvader).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz1-globlje
besedilo: »Ko je žoga v celoti pod vodo, z globino zrastejo sile na zgornjo in spodnjo stran enako, razlika ostane enaka.« -/
theorem kviz1_globlje (g S c h x : ℝ) :
    tlak 1000 g (h + x) * S - tlak 1000 g h * S = tlak 1000 g (h + x + c) * S - tlak 1000 g (h + c) * S ∧
    tlak 1000 g (h + x + c) * S - tlak 1000 g (h + x) * S = tlak 1000 g (h + c) * S - tlak 1000 g h * S := by
  simp only [tlak]; constructor <;> ring

/-- Kviz 1: vzgon je teža (masa ρt·Vp krat g) izpodrinjene vode.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz1
besedilo: »Arhimedov zakon: $F_\mathrm{vz} = \rho_\mathrm{t} g V_\mathrm{p}$, teža izpodrinjene vode.« -/
theorem kviz1 (Fvz m ρt g Vp : ℝ) (hm : m = ρt * Vp) : Fvz = m * g ↔ Fvz = ρt * g * Vp := by
  rw [hm, show ρt * Vp * g = ρt * g * Vp by ring]

example := kviz1 10 1 1000 10 0.001 (by norm_num)

/-- Kviz 2: tlaki so 10 000, 20 000, 20 600 in 27 200 Pa v naraščajočem redu; vrstni red določa ρh (g > 0), ne sama globina (2,5 m > 0,2 m).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz2
besedilo: »Tlaki so $10\,000$, $20\,000$, $20\,600$ in $27\,200\,\mathrm{Pa}$. Šteje produkt $\rho h$, ne samo globina.« -/
theorem kviz2 : tlak 1000 10 1 = 10000 ∧ tlak 800 10 2.5 = 20000 ∧ tlak 1030 10 2 = 20600 ∧ tlak 13600 10 0.2 = 27200 ∧
    (10000 : ℝ) < 20000 ∧ (20000 : ℝ) < 20600 ∧ (20600 : ℝ) < 27200 ∧ (0.2 : ℝ) < 2.5 ∧
    ∀ ρ ρ' g h h' : ℝ, 0 < g → (tlak ρ g h < tlak ρ' g h' ↔ ρ * h < ρ' * h') := by
  refine ⟨by norm_num [tlak], by norm_num [tlak], by norm_num [tlak], by norm_num [tlak], by norm_num, by norm_num, by norm_num,
    by norm_num, fun ρ ρ' g h h' hg => ?_⟩
  rw [tlak, tlak, show ρ * g * h = ρ * h * g by ring, show ρ' * g * h' = ρ' * h' * g by ring, mul_lt_mul_iff_left₀ hg]

example := kviz2.2.2.2.2.2.2.2.2 1000 800 10 1 2.5 (by norm_num)

/-- Kviz 3, napačno: led (920 < 1000) z maso m deloma gleda iz vode, staljen pa zavzame prostornino m/1000, manjšo od m/920.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz3-prostor
besedilo: »Del ledu res gleda iz vode, a stopljen led zavzame manj prostora kot led.« -/
theorem kviz3_prostor (m g Vp : ℝ) (hm : 0 < m) (hg : g ≠ 0) (h : vzgon 1000 g Vp = m * g) : Vp < m / 920 ∧ m / 1000 < m / 920 := by
  have e := (primer4_obrazec 1000 g Vp m hg (by norm_num)).mp h
  have : m / 1000 < m / 920 := div_lt_div_of_pos_left hm (by norm_num) (by norm_num)
  exact ⟨by rw [e]; exact this, this⟩

example := kviz3_prostor 1 10 0.001 (by norm_num) (by norm_num) (by norm_num [vzgon])

/-- Kviz 3, napačno: teža izpodrinjene vode je pri plavajočem telesu natanko enaka teži telesa.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz3-teza
besedilo: »Plavajoči led izpodrine točno toliko vode, kolikor sam tehta, ne manj.« -/
theorem kviz3_teza (m g Vp : ℝ) (hg : g ≠ 0) (h : vzgon 1000 g Vp = m * g) : (1000 * Vp) * g = m * g ∧ 1000 * Vp = m := by
  rw [vzgon] at h
  have e : (1000 * Vp) * g = m * g := by linear_combination h
  exact ⟨e, mul_right_cancel₀ hg e⟩

example := kviz3_teza 1 10 0.001 (by norm_num) (by norm_num [vzgon])

/-- Kviz 3: izpodrinjena voda ima maso ledu m, voda iz stopljenega ledu (masa m) zavzame natanko izpodrinjeno prostornino, zato je gladina enaka: če je bila
prostornina pod gladino V + Vp, je po taljenju V + m/ρ enaka.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz3
besedilo: »Plavajoči led izpodrine vodo z enako maso, kot jo ima sam. Ko se stopi, nastane natanko toliko vode, kolikor je je prej izpodrinil, zato zapolni prav to prostornino.« -/
theorem kviz3 (m ρ g V Vp : ℝ) (hg : g ≠ 0) (hρ : ρ ≠ 0) (h : vzgon ρ g Vp = m * g) :
    ρ * Vp = m ∧ m / ρ = Vp ∧ V + m / ρ = V + Vp := by
  have e := (primer4_obrazec ρ g Vp m hg hρ).mp h
  exact ⟨by rw [e, mul_div_cancel₀ _ hρ], e.symm, by rw [e]⟩

example := kviz3 1 1000 10 0.2 0.001 (by norm_num) (by norm_num) (by norm_num [vzgon])

/-- Kviz 4, napačno: obrnjeno razmerje 1000·12/9 da približno 1333, več od gostote vode; prava je manjša, ker tekočina stoji višje (12 > 9).
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz4-obrnjeno
besedilo: »Razmerje si obrnil. Redkejša tekočina stoji višje, zato mora biti njena gostota manjša od gostote vode.« -/
theorem kviz4_obrnjeno (ρ : ℝ) (h : ρ * 12 = 1000 * 9) : |(1000 * 12 / 9 : ℝ) - 1333| < 0.5 ∧ (9 : ℝ) < 12 ∧ ρ < 1000 ∧
    ρ ≠ 1000 * 12 / 9 := by
  refine ⟨by norm_num [abs_lt], by norm_num, by linarith, fun h0 => ?_⟩
  rw [h0] at h; norm_num at h

example := kviz4_obrnjeno 750 (by norm_num)

/-- Kviz 4: enaka tlaka na meji (g ≠ 0) dasta ρ·12 = 1000·9, torej natanko ρ = 750.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz4
besedilo: »Na višini meje: $\rho \cdot 12 = 1000 \cdot 9$, torej $\rho = 750\,\mathrm{kg/m^3}$.« -/
theorem kviz4 (ρ g : ℝ) (hg : g ≠ 0) : (tlak ρ g 12 = tlak 1000 g 9 ↔ ρ * 12 = 1000 * 9) ∧ (ρ * 12 = 1000 * 9 ↔ ρ = 750) := by
  refine ⟨(dve_tekocini ρ 1000 g 12 9 0 hg).1, ?_⟩
  constructor <;> intro h <;> linarith

example := kviz4 750 10 (by norm_num)

/-- Kviz 5, napačno: 2 kg je masa vode, ki jo izpodrine cel plovec (2 dm³ = 0,002 m³); tovor je manjši, ker del vzgona nosi plovec.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz5-voda
besedilo: »To je masa vode, ki jo izpodrine cel plovec. Del vzgona porabi plovec za svojo težo.« -/
theorem kviz5_voda (m : ℝ) (h : (600 * 0.002 + m) * 10 = vzgon 1000 10 0.002) : (2 : ℝ) * (1 / 10) ^ 3 = 0.002 ∧
    (1000 : ℝ) * 0.002 = 2 ∧ m = 2 - 600 * 0.002 ∧ m < 2 := by
  simp only [vzgon] at h
  refine ⟨by norm_num, by norm_num, by linarith, by linarith⟩

example := kviz5_voda 0.8 (by norm_num [vzgon])

/-- Kviz 5, napačno: 1,2 kg je masa plovca, tovor je 0,8 kg.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz5-plovec
besedilo: »To je masa plovca, ne tovora.« -/
theorem kviz5_plovec (m : ℝ) (h : (600 * 0.002 + m) * 10 = vzgon 1000 10 0.002) : (600 : ℝ) * 0.002 = 1.2 ∧ m ≠ 1.2 := by
  simp only [vzgon] at h
  refine ⟨by norm_num, fun h0 => ?_⟩
  rw [h0] at h; norm_num at h

example := kviz5_plovec 0.8 (by norm_num [vzgon])

/-- Kviz 5: plovec s tovorom m plava (teža ≤ vzgon celega plovca) natanko za m ≤ 2 − 1,2 = 0,8; pri enakosti je ravno ves pod vodo.
trditev: FIZ-TEK-OS/tlak-in-vzgon-v-nalogah#kviz5
besedilo: »Ko je plovec ravno ves pod vodo, je vzgon enak teži $2\,\mathrm{kg}$ vode. Plovec ima maso $1{,}2\,\mathrm{kg}$, za tovor ostane $2 - 1{,}2 = 0{,}8\,\mathrm{kg}$.« -/
theorem kviz5 (m : ℝ) : vzgon 1000 10 0.002 = 2 * 10 ∧ (600 : ℝ) * 0.002 = 1.2 ∧
    ((600 * 0.002 + m) * 10 = vzgon 1000 10 0.002 ↔ m = 2 - 1.2) ∧ (2 : ℝ) - 1.2 = 0.8 ∧
    ((600 * 0.002 + m) * 10 ≤ vzgon 1000 10 0.002 ↔ m ≤ 0.8) := by
  refine ⟨by norm_num [vzgon], by norm_num, ?_, by norm_num, ?_⟩ <;> simp only [vzgon] <;> constructor <;> intro h <;> linarith

end Evklid.Lekcije.FIZ_TEK_OS.TlakInVzgonVNalogah
