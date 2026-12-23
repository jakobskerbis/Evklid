/-
vir: content/lessons/FIZ-TEK-SS/gibalna-kolicina-in-trki.md
sha256: 4758607f4c68f7bf54e6a4cee4fd4acb32d4eee7928c5f1f9eed1971baee2579
Model: gibanje po premici; mase in hitrosti so realna števila v osnovnih enotah SI (kg, m/s, s, N, J), predznak hitrosti je smer.
`p m v` je gibalna količina, `Wk m v` kinetična energija, `Ohranitev` je ohranitev gibalne količine pred trkom in po njem,
`ProzniTrk` pa ohranitev gibalne količine in kinetične energije skupaj s tem, da se hitrosti zares spremenijo (brez tega pogoja
bi ohranitvenima zakonoma ustrezalo tudi »ni trka«). Newtonova zakona sta predpostavki izrekov o sunku in ohranitvi.
»≪« in »≫« v tabeli pomenita limito, ko gre večja masa čez vse meje; vektorji v ravnini so `EuclideanSpace ℝ (Fin 2)`.
Ni v Leanu: goli definiciji p = mv in koeficienta restitucije e (uporabljeni sta v izrekih), ime »zaprt sistem«, kam gre izgubljena
energija (zvok, segrevanje), da zakoni veljajo za resnična telesa, risba, simulacija, analogija z denarjem, razvrščeni odgovori kviza
(vrednosti deležev so dokazane iz razlage).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_SS.GibalnaKolicinaInTrki

open Filter Topology

/-- Gibalna količina telesa z maso `m` in hitrostjo `v` (s predznakom). -/
def p (m v : ℝ) : ℝ := m * v

/-- Kinetična energija telesa. -/
noncomputable def Wk (m v : ℝ) : ℝ := 1 / 2 * m * v ^ 2

/-- Vsota gibalnih količin dveh teles je po trku (`u₁`, `u₂`) enaka kot pred njim (`v₁`, `v₂`). -/
def Ohranitev (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) : Prop := p m₁ v₁ + p m₂ v₂ = p m₁ u₁ + p m₂ u₂

/-- Prožni trk: ohranita se gibalna količina in vsota kinetičnih energij, hitrosti pa se spremenijo. -/
def ProzniTrk (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) : Prop :=
  Ohranitev m₁ m₂ v₁ v₂ u₁ u₂ ∧ Wk m₁ v₁ + Wk m₂ v₂ = Wk m₁ u₁ + Wk m₂ u₂ ∧ ¬(u₁ = v₁ ∧ u₂ = v₂)

/-- Koeficient restitucije. -/
noncomputable def e (v₁ v₂ u₁ u₂ : ℝ) : ℝ := (u₂ - u₁) / (v₁ - v₂)

/-- Kvadratno enačbo za energijo nadomesti linearna enačba za relativno hitrost.
pomozno -/
theorem prozni_linearno {m₁ m₂ v₁ v₂ u₁ u₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) :
    ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂ ↔ v₁ ≠ v₂ ∧ Ohranitev m₁ m₂ v₁ v₂ u₁ u₂ ∧ v₁ - v₂ = u₂ - u₁ := by
  unfold ProzniTrk Ohranitev Wk p
  constructor
  · rintro ⟨hp, hE, hn⟩
    have h0 : m₁ * (v₁ - u₁) * (v₁ + u₁ - u₂ - v₂) = 0 := by
      linear_combination 2 * hE - (u₂ + v₂) * hp
    rcases mul_eq_zero.mp h0 with h | h
    · have hu : u₁ = v₁ := by
        rcases mul_eq_zero.mp h with h | h
        · exact absurd h h1.ne'
        · linarith
      refine absurd ⟨hu, ?_⟩ hn
      subst hu
      have : m₂ * (u₂ - v₂) = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · exact absurd h h2.ne'
      · linarith
    · refine ⟨fun hv => hn ?_, hp, by linarith⟩
      subst hv
      have hu : u₂ = u₁ := by linarith
      subst hu
      have : (m₁ + m₂) * (u₂ - v₁) = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · linarith
      · exact ⟨by linarith, by linarith⟩
  · rintro ⟨hv, hp, hr⟩
    refine ⟨hp, by linear_combination (u₂ + v₂) / 2 * hp + m₁ * (v₁ - u₁) / 2 * hr, ?_⟩
    rintro ⟨rfl, rfl⟩
    exact hv (by linarith)

/-- Hitrosti po prožnem trku za poljubni začetni hitrosti.
pomozno -/
theorem prozni_hitrosti {m₁ m₂ v₁ v₂ u₁ u₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) :
    ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂ ↔ v₁ ≠ v₂ ∧ u₁ = ((m₁ - m₂) * v₁ + 2 * m₂ * v₂) / (m₁ + m₂) ∧
      u₂ = (2 * m₁ * v₁ + (m₂ - m₁) * v₂) / (m₁ + m₂) := by
  rw [prozni_linearno h1 h2]
  have h : m₁ + m₂ ≠ 0 := by positivity
  unfold Ohranitev p
  refine and_congr_right fun _ => ?_
  rw [eq_div_iff h, eq_div_iff h]
  constructor
  · rintro ⟨hp, hr⟩
    exact ⟨by linear_combination -hp + m₂ * hr, by linear_combination -hp - m₁ * hr⟩
  · rintro ⟨ha, hb⟩
    refine ⟨mul_left_cancel₀ h ?_, mul_left_cancel₀ h ?_⟩
    · linear_combination -m₁ * ha - m₂ * hb
    · linear_combination ha - hb

/-! ## Uvod in razlaga -/

/-- Uvod: gibalni količini vpadne kroglice pred trkom in zadete po njem.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#uvod-paradoks
besedilo: »Prva kroglica je prinesla $0{,}10 \cdot 2{,}0 = 0{,}20\,\mathrm{kg\,m/s}$. Zadeta odnese $0{,}30 \cdot 1{,}0 = 0{,}30\,\mathrm{kg\,m/s}$, torej *več*« -/
theorem uvod_paradoks : p 0.10 2.0 = 0.20 ∧ p 0.30 1.0 = 0.30 ∧ p 0.10 2.0 < p 0.30 1.0 := by
  norm_num [p]

/-- Tabela: kovčka z masama 40 kg in 60 kg, ki se sprimeta (skupaj 100 kg).
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#tabela-gibalna
besedilo: »| vsota $m v$ | $60\,\mathrm{kg\,m/s}$ | $60\,\mathrm{kg\,m/s}$ |« -/
theorem tabela_gibalna : p 40 1.5 + p 60 0 = 60 ∧ p (40 + 60) 0.6 = 60 := by norm_num [p]

/-- Tabela: vsota kinetičnih energij pred trkom in po njem.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#tabela-energija
besedilo: »| vsota $\tfrac12 m v^2$ | $45\,\mathrm{J}$ | $18\,\mathrm{J}$ |« -/
theorem tabela_energija : Wk 40 1.5 + Wk 60 0 = 45 ∧ Wk (40 + 60) 0.6 = 18 := by norm_num [Wk]

/-- Vsota mv ostane, energija se zmanjša za 27 J.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kovcka-izguba
besedilo: »Prva vrstica se ni spremenila: $40 \cdot 1{,}5 = 60$ in $100 \cdot 0{,}6 = 60$. Druga se je zmanjšala za $27\,\mathrm{J}$« -/
theorem kovcka_izguba : p 40 1.5 = 60 ∧ p 100 0.6 = 60 ∧ Wk 40 1.5 + Wk 60 0 - Wk 100 0.6 = 27 := by
  norm_num [p, Wk]

/-- Iz 2. Newtonovega zakona F = ma pri a = Δv/Δt je sunek enak spremembi gibalne količine.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#sunek-newton
besedilo: »Po drugem Newtonovem zakonu, $F = ma = m\,\Delta v / \Delta t$, je enak spremembi gibalne količine« -/
theorem sunek_newton (F m a v u dt : ℝ) (hdt : 0 < dt) (hF : F = m * a) (ha : a = (u - v) / dt) :
    F = m * (u - v) / dt ∧ F * dt = p m u - p m v := by
  subst hF ha
  unfold p
  constructor
  · ring
  · field_simp

example := sunek_newton 200 0.05 4000 (-5) 3 0.002 (by norm_num) (by norm_num) (by norm_num)

/-- Tudi pri spremenljivi sili: `F` je povprečna sila med trkom, trenutna sila je po 2. Newtonovem zakonu m·a(t), pospešek je odvod hitrosti.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#sunek
besedilo: »$$F \Delta t = \Delta p$$« -/
theorem sunek (m dt F : ℝ) (v a f : ℝ → ℝ) (hdt : 0 < dt) (hv : ∀ t, HasDerivAt v (a t) t)
    (hf : ∀ t, f t = m * a t) (hc : Continuous f) (hF : F = (∫ t in (0 : ℝ)..dt, f t) / dt) :
    F * dt = p m (v dt) - p m (v 0) := by
  have h : ∀ t ∈ Set.uIcc 0 dt, HasDerivAt (fun t => p m (v t)) (f t) t := fun t _ => by
    rw [hf t]; exact (hv t).const_mul m
  rw [hF, intervalIntegral.integral_eq_sub_of_hasDerivAt h (hc.intervalIntegrable _ _)]
  field_simp

example := sunek 2 1 6 (fun t => t * 3) (fun _ => 3) (fun _ => 6) (by norm_num)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (3 : ℝ)) (fun _ => by norm_num) continuous_const (by simp)

/-- Izpeljava iz 2. in 3. Newtonovega zakona: prvo telo deluje na drugo s silo F(t), drugo na prvo s silo −F(t), zunanjih sil ni.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#ohranitev
besedilo: »$$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$$« -/
theorem ohranitev (m₁ m₂ : ℝ) (v₁ v₂ a₁ a₂ F : ℝ → ℝ) (h1 : ∀ t, HasDerivAt v₁ (a₁ t) t)
    (h2 : ∀ t, HasDerivAt v₂ (a₂ t) t) (hF1 : ∀ t, -F t = m₁ * a₁ t) (hF2 : ∀ t, F t = m₂ * a₂ t) (t t' : ℝ) :
    m₁ * v₁ t + m₂ * v₂ t = m₁ * v₁ t' + m₂ * v₂ t' := by
  have hd : ∀ t, HasDerivAt (fun t => m₁ * v₁ t + m₂ * v₂ t) 0 t := fun t => by
    refine (((h1 t).const_mul m₁).add ((h2 t).const_mul m₂)).congr_deriv ?_
    linarith [hF1 t, hF2 t]
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t t'

example := ohranitev 1 2 (fun t => t * (-2)) (fun t => t * 1) (fun _ => -2) (fun _ => 1) (fun _ => 2)
  (fun t => by simpa using (hasDerivAt_id t).mul_const (-2 : ℝ)) (fun t => by simpa using (hasDerivAt_id t).mul_const (1 : ℝ))
  (fun _ => by norm_num) (fun _ => by norm_num) 0 1

/-- Prožna odbijača: edini hitrosti po trku sta −0,3 m/s in 1,2 m/s; primerjava s sprijemom (0,6 m/s).
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kovcka-odboj
besedilo: »Hitreje. Prvemu kovčku se hitrost pri odboju spremeni bolj kot pri sprijemu (celo obrne se), zato drugemu preda več gibalne količine. Iz formul spodaj dobiš $v_2' = \dfrac{2 \cdot 40}{100} \cdot 1{,}5 = 1{,}2\,\mathrm{m/s}$, prvi pa se zapelje nazaj z $0{,}3\,\mathrm{m/s}$.« -/
theorem kovcka_odboj (u₁ u₂ : ℝ) (h : ProzniTrk 40 60 1.5 0 u₁ u₂) :
    u₂ = 2 * 40 / 100 * 1.5 ∧ u₂ = 1.2 ∧ u₂ > 0.6 ∧ u₁ = -0.3 ∧ |u₁ - 1.5| > |0.6 - 1.5| ∧ p 60 u₂ > p 60 0.6 := by
  obtain ⟨-, h1, h2⟩ := (prozni_hitrosti (by norm_num) (by norm_num)).mp h
  norm_num at h1 h2
  subst h1 h2
  norm_num [p, abs_of_neg]

example := kovcka_odboj (-0.3) 1.2 ((prozni_hitrosti (by norm_num) (by norm_num)).mpr (by norm_num))

/-- Palica z maso 0,05 kg: sprememba hitrosti ob odboju in ob zaustavitvi, sprememba gibalne količine, povprečna sila iz FΔt = Δp.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#boben
besedilo: »Hitrost palice se spremeni od $+5$ do $-3\,\mathrm{m/s}$, torej za $8\,\mathrm{m/s}$, in ne le za $5\,\mathrm{m/s}$. Sprememba gibalne količine je $0{,}05 \cdot 8 = 0{,}40\,\mathrm{kg\,m/s}$ namesto $0{,}25\,\mathrm{kg\,m/s}$. Povprečna sila je $0{,}40 / 0{,}002 = 200\,\mathrm{N}$« -/
theorem boben (F : ℝ) (hF : F * 0.002 = |p 0.05 (-3) - p 0.05 5|) :
    |(-3 : ℝ) - 5| = 8 ∧ |(0 : ℝ) - 5| = 5 ∧ |p 0.05 (-3) - p 0.05 5| = 0.05 * 8 ∧ (0.05 * 8 : ℝ) = 0.40 ∧
      |p 0.05 0 - p 0.05 5| = 0.25 ∧ F = 0.40 / 0.002 ∧ F = 200 := by
  have h : |p 0.05 (-3) - p 0.05 5| = 0.4 := by norm_num [p, abs_of_neg]
  rw [h] at hF
  have hF' : F = 200 := by linarith
  subst hF'
  norm_num [p, abs_of_neg]

example := boben 200 (by norm_num [p, abs_of_neg])

/-- Ob ohranjeni gibalni količini se kinetična energija lahko ohrani ali pa ne.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#energija-ne-nujno
besedilo: »Kinetična energija $W_\mathrm{k} = \tfrac12 m v^2$ pa ne nujno.« -/
theorem energija_ne_nujno :
    (∃ m₁ m₂ v₁ v₂ u₁ u₂ : ℝ, 0 < m₁ ∧ 0 < m₂ ∧ Ohranitev m₁ m₂ v₁ v₂ u₁ u₂ ∧
      Wk m₁ v₁ + Wk m₂ v₂ ≠ Wk m₁ u₁ + Wk m₂ u₂) ∧ ∃ m₁ m₂ v₁ v₂ u₁ u₂ : ℝ, 0 < m₁ ∧ 0 < m₂ ∧
      ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂ :=
  ⟨⟨40, 60, 1.5, 0, 0.6, 0.6, by norm_num [Ohranitev, p, Wk]⟩, ⟨1, 1, 1, 0, 0, 1, by norm_num [ProzniTrk, Ohranitev, p, Wk]⟩⟩

/-- Pri dani gibalni količini je kinetična energija po trku vsaj tolikšna kot pri sprijemu, enaka je le pri sprijemu.
pomozno -/
theorem energija_najmanj {m₁ m₂ v₁ v₂ u₁ u₂ w : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (h : Ohranitev m₁ m₂ v₁ v₂ u₁ u₂)
    (hw : Ohranitev m₁ m₂ v₁ v₂ w w) :
    Wk m₁ w + Wk m₂ w ≤ Wk m₁ u₁ + Wk m₂ u₂ ∧ (Wk m₁ w + Wk m₂ w = Wk m₁ u₁ + Wk m₂ u₂ ↔ u₁ = u₂) := by
  unfold Ohranitev p at h hw
  have hs : 0 < m₁ + m₂ := by positivity
  have key : (m₁ + m₂) * (Wk m₁ u₁ + Wk m₂ u₂ - (Wk m₁ w + Wk m₂ w)) = 1 / 2 * m₁ * m₂ * (u₁ - u₂) ^ 2 := by
    unfold Wk
    have e : (m₁ + m₂) * w = m₁ * u₁ + m₂ * u₂ := by linarith
    linear_combination (-1 / 2) * ((m₁ + m₂) * w + (m₁ * u₁ + m₂ * u₂)) * e
  have hm : 0 < 1 / 2 * m₁ * m₂ := by positivity
  constructor
  · by_contra hc
    have : (m₁ + m₂) * (Wk m₁ u₁ + Wk m₂ u₂ - (Wk m₁ w + Wk m₂ w)) < 0 :=
      mul_neg_of_pos_of_neg hs (by linarith)
    nlinarith [mul_nonneg hm.le (sq_nonneg (u₁ - u₂))]
  · constructor
    · intro hE
      rw [hE, sub_self, mul_zero] at key
      have := (mul_eq_zero.mp key.symm).resolve_left hm.ne'
      exact sub_eq_zero.mp (pow_eq_zero_iff (by norm_num) |>.mp this)
    · rintro rfl
      rw [sub_self] at key
      have := (mul_eq_zero.mp (key.trans (by ring))).resolve_left hs.ne'
      linarith

/-- Med vsemi trki z isto gibalno količino je izguba največja pri skupni hitrosti `w` in nikjer drugje.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#sprijem-najvecja-izguba
besedilo: »**Popolnoma neprožni trk:** telesi se sprimeta in nadaljujeta s skupno hitrostjo. Izguba je največja možna.« -/
theorem sprijem_najvecja_izguba (m₁ m₂ v₁ v₂ u₁ u₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : Ohranitev m₁ m₂ v₁ v₂ u₁ u₂)
    (hw : Ohranitev m₁ m₂ v₁ v₂ w w) (hne : u₁ ≠ u₂) :
    Wk m₁ v₁ + Wk m₂ v₂ - (Wk m₁ u₁ + Wk m₂ u₂) < Wk m₁ v₁ + Wk m₂ v₂ - (Wk m₁ w + Wk m₂ w) := by
  obtain ⟨hle, heq⟩ := energija_najmanj h1 h2 h hw
  have := lt_of_le_of_ne hle (fun hc => hne (heq.mp hc))
  linarith

example := sprijem_najvecja_izguba 1 1 2 0 0 2 1 (by norm_num) (by norm_num) (by norm_num [Ohranitev, p])
  (by norm_num [Ohranitev, p]) (by norm_num)

/-- Skupna hitrost je edina rešitev ohranitvenega zakona.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#sprijem-hitrost
besedilo: »$$v' = \frac{m_1 v_1 + m_2 v_2}{m_1 + m_2}$$« -/
theorem sprijem_hitrost (m₁ m₂ v₁ v₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) :
    Ohranitev m₁ m₂ v₁ v₂ w w ↔ w = (m₁ * v₁ + m₂ * v₂) / (m₁ + m₂) := by
  rw [eq_div_iff (by positivity)]
  unfold Ohranitev p
  constructor <;> intro h <;> linarith

example := sprijem_hitrost 40 60 1.5 0 0.6 (by norm_num) (by norm_num)

/-- Pravilo sledi iz ohranitve gibalne količine in kinetične energije (hitrosti se spremenijo).
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#relativna-hitrost
besedilo: »$$v_1 - v_2 = v_2' - v_1'$$« -/
theorem relativna_hitrost (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂) :
    v₁ - v₂ = u₂ - u₁ := ((prozni_linearno h1 h2).mp h).2.2

example := relativna_hitrost 1 1 1 0 0 1 (by norm_num) (by norm_num) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Za telesi, ki trčita (v₁ ≠ v₂), sta sistema enakovredna.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#linearna-nadomesti
besedilo: »Ta linearna enačba skupaj z ohranitvijo gibalne količine nadomesti kvadratno enačbo za energijo.« -/
theorem linearna_nadomesti (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ v₂) :
    (Ohranitev m₁ m₂ v₁ v₂ u₁ u₂ ∧ Wk m₁ v₁ + Wk m₂ v₂ = Wk m₁ u₁ + Wk m₂ u₂ ∧ ¬(u₁ = v₁ ∧ u₂ = v₂)) ↔
      Ohranitev m₁ m₂ v₁ v₂ u₁ u₂ ∧ v₁ - v₂ = u₂ - u₁ :=
  (prozni_linearno h1 h2).trans (and_iff_right hv)

example := linearna_nadomesti 1 1 1 0 0 1 (by norm_num) (by norm_num) (by norm_num)

/-- Drugo telo miruje.
pomozno -/
theorem prozni_mirujoce {m₁ m₂ v₁ u₁ u₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (h : ProzniTrk m₁ m₂ v₁ 0 u₁ u₂) :
    u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₂ = 2 * m₁ / (m₁ + m₂) * v₁ := by
  obtain ⟨-, ha, hb⟩ := (prozni_hitrosti h1 h2).mp h
  exact ⟨by rw [ha]; ring, by rw [hb]; ring⟩

/-- Hitrost vpadnega telesa po prožnem trku z mirujočim.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#prozni-prva
besedilo: »$$v_1' = \frac{m_1 - m_2}{m_1 + m_2}\,v_1$$« -/
theorem prozni_prva (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : ProzniTrk m₁ m₂ v₁ 0 u₁ u₂) :
    u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ := (prozni_mirujoce h1 h2 h).1

example := prozni_prva 1 1 1 0 1 (by norm_num) (by norm_num) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Hitrost zadetega (prej mirujočega) telesa po prožnem trku.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#prozni-druga
besedilo: »$$v_2' = \frac{2 m_1}{m_1 + m_2}\,v_1$$« -/
theorem prozni_druga (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : ProzniTrk m₁ m₂ v₁ 0 u₁ u₂) :
    u₂ = 2 * m₁ / (m₁ + m₂) * v₁ := (prozni_mirujoce h1 h2 h).2

example := prozni_druga 1 1 1 0 1 (by norm_num) (by norm_num) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Kroglici iz uvoda: po prožnem trku ima prva negativno gibalno količino, vsota ostane 0,20.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#razresitev
besedilo: »**Razrešitev paradoksa.** Za kroglici iz uvoda: $v_1' = \frac{0{,}10 - 0{,}30}{0{,}40} \cdot 2{,}0 = -1{,}0\,\mathrm{m/s}$. Prva kroglica se odbije nazaj in ima gibalno količino $-0{,}10\,\mathrm{kg\,m/s}$. Vsota po trku je $-0{,}10 + 0{,}30 = 0{,}20\,\mathrm{kg\,m/s}$, točno kot prej. Zadeta kroglica lahko dobi več, ker vpadna »gre v minus«.« -/
theorem razresitev (u₁ u₂ : ℝ) (h : ProzniTrk 0.10 0.30 2.0 0 u₁ u₂) :
    u₁ = (0.10 - 0.30) / 0.40 * 2.0 ∧ u₁ = -1.0 ∧ p 0.10 u₁ = -0.10 ∧ p 0.30 u₂ = 0.30 ∧
      p 0.10 u₁ + p 0.30 u₂ = 0.20 ∧ p 0.10 u₁ + p 0.30 u₂ = p 0.10 2.0 ∧ p 0.10 2.0 < p 0.30 u₂ := by
  obtain ⟨ha, hb⟩ := prozni_mirujoce (by norm_num) (by norm_num) h
  norm_num at ha hb
  subst ha hb
  norm_num [p]

example := razresitev (-1) 1 (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Enaki masi, drugo telo miruje.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#enaki-masi
besedilo: »| $m_1 = m_2$ | obstane | $v_1$ |« -/
theorem enaki_masi (m v₁ u₁ u₂ : ℝ) (hm : 0 < m) (h : ProzniTrk m m v₁ 0 u₁ u₂) : u₁ = 0 ∧ u₂ = v₁ := by
  obtain ⟨ha, hb⟩ := prozni_mirujoce hm hm h
  refine ⟨by rw [ha]; simp, ?_⟩
  rw [hb]; field_simp; ring

example := enaki_masi 1 1 0 1 (by norm_num) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Limiti ulomkov z masama.
pomozno -/
theorem ulomek_limita (a : ℝ) (k : ℝ) : Tendsto (fun x : ℝ => (a + k * x) / (a + x)) atTop (𝓝 k) := by
  have h : Tendsto (fun x : ℝ => k + (a - k * a) * (a + x)⁻¹) atTop (𝓝 (k + (a - k * a) * 0)) :=
    ((tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left _ a tendsto_id)).const_mul _).const_add _
  rw [mul_zero, add_zero] at h
  refine h.congr' ?_
  filter_upwards [eventually_gt_atTop (-a)] with x hx
  have : a + x ≠ 0 := by linarith
  field_simp
  ring

/-- `u₁`, `u₂` sta hitrosti po prožnem trku pri masi zadetega telesa x; ko x raste čez vse meje, gre prva proti −v₁, druga proti 0.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#lazja-v-tezjo
besedilo: »| $m_1 \ll m_2$ | odbije se nazaj, skoraj $-v_1$ | skoraj miruje |« -/
theorem lazja_v_tezjo (m₁ v₁ : ℝ) (u₁ u₂ : ℝ → ℝ) (h1 : 0 < m₁)
    (h : ∀ x, 0 < x → ProzniTrk m₁ x v₁ 0 (u₁ x) (u₂ x)) :
    Tendsto u₁ atTop (𝓝 (-v₁)) ∧ Tendsto u₂ atTop (𝓝 0) := by
  constructor
  · have := (ulomek_limita m₁ (-1)).mul_const v₁
    rw [neg_one_mul] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    rw [(prozni_mirujoce h1 hx (h x hx)).1]; ring
  · have h0 : Tendsto (fun x : ℝ => 2 * m₁ * v₁ * (m₁ + x)⁻¹) atTop (𝓝 (2 * m₁ * v₁ * 0)) :=
      (tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left _ m₁ tendsto_id)).const_mul _
    rw [mul_zero] at h0
    refine h0.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    rw [(prozni_mirujoce h1 hx (h x hx)).2]; ring

example := lazja_v_tezjo 1 1 (fun x => ((1 - x) * 1 + 2 * x * 0) / (1 + x)) (fun x => (2 * 1 * 1 + (x - 1) * 0) / (1 + x))
  (by norm_num) (fun _ hx => (prozni_hitrosti (by norm_num) hx).mpr ⟨by norm_num, rfl, rfl⟩)

/-- `u₁`, `u₂` sta hitrosti po prožnem trku pri masi vpadnega telesa x; ko x raste čez vse meje, gre prva proti v₁, druga proti 2v₁.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#tezja-v-lazjo
besedilo: »| $m_1 \gg m_2$ | skoraj $v_1$ | skoraj $2 v_1$ |« -/
theorem tezja_v_lazjo (m₂ v₁ : ℝ) (u₁ u₂ : ℝ → ℝ) (h2 : 0 < m₂)
    (h : ∀ x, 0 < x → ProzniTrk x m₂ v₁ 0 (u₁ x) (u₂ x)) :
    Tendsto u₁ atTop (𝓝 v₁) ∧ Tendsto u₂ atTop (𝓝 (2 * v₁)) := by
  have h0 : Tendsto (fun x : ℝ => (m₂ + x)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_atTop_add_const_left _ m₂ tendsto_id)
  constructor
  · have := (h0.const_mul (-(2 * m₂ * v₁))).const_add v₁
    rw [mul_zero, add_zero] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    rw [(prozni_mirujoce hx h2 (h x hx)).1]
    field_simp
    ring
  · have := (h0.const_mul (-(2 * m₂ * v₁))).const_add (2 * v₁)
    rw [mul_zero, add_zero] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with x hx
    rw [(prozni_mirujoce hx h2 (h x hx)).2]
    field_simp
    ring

example := tezja_v_lazjo 1 1 (fun x => ((x - 1) * 1 + 2 * 1 * 0) / (x + 1)) (fun x => (2 * x * 1 + (1 - x) * 0) / (x + 1))
  (by norm_num) (fun _ hx => (prozni_hitrosti hx (by norm_num)).mpr ⟨by norm_num, rfl, rfl⟩)

/-- Prožni trk z m₁ = 1, v₁ = 4, m₂ = 3, v₂ = 0.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#simulacija
besedilo: »$p_2$ je $6\,\mathrm{kg\,m/s}$, več kot začetni $4\,\mathrm{kg\,m/s}$, $p_1$ pa je negativen. Stolpec »skupaj« ostane enak.« -/
theorem simulacija (u₁ u₂ : ℝ) (h : ProzniTrk 1 3 4 0 u₁ u₂) :
    p 3 u₂ = 6 ∧ p 1 4 + p 3 0 = 4 ∧ p 3 u₂ > 4 ∧ p 1 u₁ < 0 ∧ p 1 u₁ + p 3 u₂ = p 1 4 + p 3 0 := by
  obtain ⟨ha, hb⟩ := prozni_mirujoce (by norm_num) (by norm_num) h
  norm_num at ha hb
  subst ha hb
  norm_num [p]

example := simulacija (-2) 2 (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Ohranitev vektorske vsote je isto kot ohranitev obeh komponent.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#komponente
besedilo: »V ravnini velja ohranitev gibalne količine za vsako komponento posebej.« -/
theorem komponente (m₁ m₂ : ℝ) (v₁ v₂ u₁ u₂ : EuclideanSpace ℝ (Fin 2)) :
    m₁ • v₁ + m₂ • v₂ = m₁ • u₁ + m₂ • u₂ ↔
      Ohranitev m₁ m₂ (v₁ 0) (v₂ 0) (u₁ 0) (u₂ 0) ∧ Ohranitev m₁ m₂ (v₁ 1) (v₂ 1) (u₁ 1) (u₂ 1) := by
  constructor
  · intro h
    have h0 := congrArg (fun w : EuclideanSpace ℝ (Fin 2) => w 0) h
    have h1 := congrArg (fun w : EuclideanSpace ℝ (Fin 2) => w 1) h
    simpa [Ohranitev, p] using And.intro h0 h1
  · rintro ⟨h0, h1⟩
    ext i
    fin_cases i
    · simpa [Ohranitev, p] using h0
    · simpa [Ohranitev, p] using h1

/-! ## Rešeni primeri -/

/-- Primer 1: pred odrivom oba mirujeta.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer1-obrazec
besedilo: »$0 = m_1 v_1' + m_2 v_2'$« -/
theorem primer1_obrazec (m₁ m₂ u₁ u₂ : ℝ) : Ohranitev m₁ m₂ 0 0 u₁ u₂ ↔ 0 = m₁ * u₁ + m₂ * u₂ := by
  simp [Ohranitev, p]

/-- Primer 1: vsota gibalnih količin je nič natanko pri tej hitrosti.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer1-izrazimo
besedilo: »Po odrivu mora biti vsota spet nič: $v_1' = -\dfrac{m_2 v_2'}{m_1}$.« -/
theorem primer1_izrazimo (m₁ m₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) : m₁ * u₁ + m₂ * u₂ = 0 ↔ u₁ = -(m₂ * u₂ / m₁) := by
  rw [← neg_div, eq_div_iff h1.ne']
  constructor <;> intro h <;> linarith

example := primer1_izrazimo 55 15 (-0.6) 2.2 (by norm_num)

/-- Primer 1: pevka (55 kg) in zvočnik (15 kg, 2,2 m/s); predznaka hitrosti sta nasprotna.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer1-racun
besedilo: »$v_1' = -\dfrac{15 \cdot 2{,}2}{55} = -0{,}6\,\mathrm{m/s}$. Minus pomeni nasprotno smer od zvočnika.« -/
theorem primer1_racun (u₁ : ℝ) (h : Ohranitev 55 15 0 0 u₁ 2.2) :
    u₁ = -(15 * 2.2 / 55) ∧ u₁ = -0.6 ∧ u₁ * 2.2 < 0 := by
  have h' := (primer1_izrazimo 55 15 u₁ 2.2 (by norm_num)).mp ((primer1_obrazec _ _ _ _).mp h).symm
  rw [h']; norm_num

example := primer1_racun (-0.6) (by norm_num [Ohranitev, p])

/-- Primer 2: enačbi, ki veljata pri vsakem prožnem trku.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-obrazec
besedilo: »$m_1 v_1 + m_2 v_2 = m_1 v_1' + m_2 v_2'$ in $v_1 - v_2 = v_2' - v_1'$« -/
theorem primer2_obrazec (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂) :
    m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ ∧ v₁ - v₂ = u₂ - u₁ := ⟨h.1, ((prozni_linearno h1 h2).mp h).2.2⟩

example := primer2_obrazec 0.30 0.10 2 (-4) (-1) 5 (by norm_num) (by norm_num) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Primer 2: skupna gibalna količina pred trkom.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-pred
besedilo: »Gibalna količina pred trkom: $0{,}30 \cdot 2{,}0 + 0{,}10 \cdot (-4{,}0) = 0{,}20\,\mathrm{kg\,m/s}$.« -/
theorem primer2_pred : p 0.30 2.0 + p 0.10 (-4.0) = 0.20 := by norm_num [p]

/-- Primer 2: pravilo o relativni hitrosti da zvezo med hitrostma po trku.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-relativna
besedilo: »Relativna hitrost pred trkom je $2{,}0 - (-4{,}0) = 6{,}0\,\mathrm{m/s}$, zato je $v_2' = v_1' + 6{,}0\,\mathrm{m/s}$.« -/
theorem primer2_relativna (u₁ u₂ : ℝ) (h : ProzniTrk 0.30 0.10 2.0 (-4.0) u₁ u₂) :
    (2.0 - (-4.0) : ℝ) = 6.0 ∧ u₂ = u₁ + 6.0 := by
  have := ((prozni_linearno (by norm_num) (by norm_num)).mp h).2.2
  exact ⟨by norm_num, by linarith⟩

example := primer2_relativna (-1) 5 (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Primer 2: po vstavitvi u₂ = u₁ + 6,0 je ohranitev enakovredna u₁ = −1,0.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-enacba
besedilo: »Vstavimo v ohranitev: $0{,}30\,v_1' + 0{,}10\,(v_1' + 6{,}0) = 0{,}20$, torej $0{,}40\,v_1' = -0{,}40$ in $v_1' = -1{,}0\,\mathrm{m/s}$.« -/
theorem primer2_enacba (u₁ : ℝ) :
    (Ohranitev 0.30 0.10 2.0 (-4.0) u₁ (u₁ + 6.0) ↔ 0.30 * u₁ + 0.10 * (u₁ + 6.0) = 0.20) ∧
      (0.30 * u₁ + 0.10 * (u₁ + 6.0) = 0.20 ↔ 0.40 * u₁ = -0.40) ∧ (0.40 * u₁ = -0.40 ↔ u₁ = -1.0) := by
  unfold Ohranitev p
  refine ⟨?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2: hitrost lažje kroglice po trku.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-druga
besedilo: »Nato $v_2' = -1{,}0 + 6{,}0 = 5{,}0\,\mathrm{m/s}$.« -/
theorem primer2_druga (u₁ u₂ : ℝ) (h : u₂ = u₁ + 6.0) (h1 : u₁ = -1.0) : u₂ = -1.0 + 6.0 ∧ u₂ = 5.0 := by
  subst h1 h; norm_num

example := primer2_druga (-1.0) 5 (by norm_num) (by norm_num)

/-- Primer 2: vsota kinetičnih energij pred trkom in po njem.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-kontrola
besedilo: »Kontrola z energijo: pred trkom $0{,}6 + 0{,}8 = 1{,}4\,\mathrm{J}$, po trku $0{,}15 + 1{,}25 = 1{,}4\,\mathrm{J}$.« -/
theorem primer2_kontrola :
    Wk 0.30 2.0 = 0.6 ∧ Wk 0.10 (-4.0) = 0.8 ∧ Wk 0.30 2.0 + Wk 0.10 (-4.0) = 1.4 ∧ Wk 0.30 (-1.0) = 0.15 ∧
      Wk 0.10 5.0 = 1.25 ∧ Wk 0.30 (-1.0) + Wk 0.10 5.0 = 1.4 := by norm_num [Wk]

/-- Primer 2: podatki naloge natanko določajo hitrosti (desno je pozitivno).
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer2-odgovor
besedilo: »težja kroglica se odbije v levo z $1{,}0\,\mathrm{m/s}$, lažja odleti v desno s $5{,}0\,\mathrm{m/s}$.« -/
theorem primer2_odgovor (u₁ u₂ : ℝ) : ProzniTrk 0.30 0.10 2.0 (-4.0) u₁ u₂ ↔ u₁ = -1.0 ∧ u₂ = 5.0 := by
  rw [prozni_hitrosti (by norm_num) (by norm_num)]
  norm_num

/-- Primer 3: po trku se kinetična energija sprijetih teles pretvori v potencialno, med trkom se ohrani gibalna količina (gong miruje).
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer3-obrazec
besedilo: »Po trku: $V = \sqrt{2 g h}$. Med trkom: $m v = (m + M)\,V$« -/
theorem primer3_obrazec (m M v V g h : ℝ) (hm : 0 < m) (hM : 0 < M) (hV : 0 ≤ V)
    (hE : Wk (m + M) V = (m + M) * g * h) (hp : Ohranitev m M v 0 V V) :
    V = √(2 * g * h) ∧ m * v = (m + M) * V := by
  constructor
  · have h2 : (m + M) * (V ^ 2) = (m + M) * (2 * g * h) := by unfold Wk at hE; linarith
    rw [← mul_left_cancel₀ (by positivity) h2, Real.sqrt_sq hV]
  · unfold Ohranitev p at hp; linarith

example := primer3_obrazec 1 1 4 2 10 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Wk])
  (by norm_num [Ohranitev, p])

/-- Primer 3: hitrost gonga s kepo, zaokrožena na tri decimalke.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer3-hitrost-po-trku
besedilo: »$V = \sqrt{2 \cdot 9{,}81 \cdot 0{,}020} \approx 0{,}626\,\mathrm{m/s}$.« -/
theorem primer3_hitrost_po_trku : |√(2 * 9.81 * 0.020) - 0.626| < 0.0005 := by
  have h1 : (0.6256 : ℝ) < √(2 * 9.81 * 0.020) := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h2 : √(2 * 9.81 * 0.020) < (0.6265 : ℝ) := (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)
  rw [abs_lt]; constructor <;> linarith

/-- Primer 3: hitrost kepe (na celo število) in izgubljeni delež kinetične energije pri sprijemu z mirujočim gongom.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#primer3-hitrost-kepe
besedilo: »$v = \dfrac{m + M}{m}\,V = 40 \cdot 0{,}626\,\mathrm{m/s} \approx 25\,\mathrm{m/s}$. Pri trku se izgubi $\frac{M}{m + M} = 97{,}5\,\%$ kinetične energije« -/
theorem primer3_hitrost_kepe (v V : ℝ) (hV : V = √(2 * 9.81 * 0.020)) (hp : Ohranitev 0.050 1.95 v 0 V V) :
    v = (0.050 + 1.95) / 0.050 * V ∧ v = 40 * V ∧ |40 * 0.626 - 25| < (0.5 : ℝ) ∧ |v - 25| < 0.5 ∧
      (Wk 0.050 v - Wk (0.050 + 1.95) V) / Wk 0.050 v = 1.95 / (0.050 + 1.95) ∧
      (1.95 / (0.050 + 1.95) : ℝ) = 97.5 / 100 := by
  have hv : v = 40 * V := by unfold Ohranitev p at hp; linarith
  have hb := abs_lt.mp primer3_hitrost_po_trku
  rw [← hV] at hb
  have hV0 : V ≠ 0 := by intro h; rw [h] at hb; norm_num at hb
  subst hv
  refine ⟨by norm_num, rfl, by norm_num [abs_lt], ?_, ?_, by norm_num⟩
  · rw [abs_lt]; constructor <;> linarith [hb.1, hb.2]
  · unfold Wk; field_simp; norm_num

example := primer3_hitrost_kepe (40 * √(2 * 9.81 * 0.020)) _ rfl (by unfold Ohranitev p; ring)

/-! ## Pogoste napake -/

/-- Hitrosti nasprotnih smeri imata nasprotna predznaka.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#nasprotna-predznaka
besedilo: »Telesi, ki se gibljeta drugo proti drugemu, imata gibalni količini nasprotnih predznakov.« -/
theorem nasprotna_predznaka (m₁ m₂ v₁ v₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ * v₂ < 0) :
    p m₁ v₁ * p m₂ v₂ < 0 := by
  have : p m₁ v₁ * p m₂ v₂ = m₁ * m₂ * (v₁ * v₂) := by unfold p; ring
  rw [this]; exact mul_neg_of_pos_of_neg (by positivity) hv

example := nasprotna_predznaka 0.3 0.1 2 (-4) (by norm_num) (by norm_num) (by norm_num)

/-- Izguba kinetične energije pri znanem koeficientu restitucije.
pomozno -/
theorem izguba_splosno {m₁ m₂ v₁ v₂ u₁ u₂ : ℝ} (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ v₂)
    (h : Ohranitev m₁ m₂ v₁ v₂ u₁ u₂) :
    Wk m₁ v₁ + Wk m₂ v₂ - (Wk m₁ u₁ + Wk m₂ u₂) =
      1 / 2 * (m₁ * m₂ / (m₁ + m₂)) * (v₁ - v₂) ^ 2 * (1 - e v₁ v₂ u₁ u₂ ^ 2) := by
  have hs : m₁ + m₂ ≠ 0 := by positivity
  have hd : v₁ - v₂ ≠ 0 := sub_ne_zero.mpr hv
  have he : (v₁ - v₂) ^ 2 * (1 - e v₁ v₂ u₁ u₂ ^ 2) = (v₁ - v₂) ^ 2 - (u₂ - u₁) ^ 2 := by
    unfold e; field_simp
  rw [mul_assoc, he]
  unfold Ohranitev p at h
  unfold Wk
  field_simp
  linear_combination ((m₁ * v₁ + m₂ * v₂) + (m₁ * u₁ + m₂ * u₂)) * h

/-- Telesi z različnima hitrostma, ki se sprimeta, izgubita nekaj kinetične energije.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#sprijem-izgubi
besedilo: »Pri sprijemu se je vedno nekaj izgubi.« -/
theorem sprijem_izgubi (m₁ m₂ v₁ v₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ v₂) (h : Ohranitev m₁ m₂ v₁ v₂ w w) :
    Wk (m₁ + m₂) w < Wk m₁ v₁ + Wk m₂ v₂ := by
  have := izguba_splosno h1 h2 hv h
  have he : e v₁ v₂ w w = 0 := by simp [e]
  have hd : v₁ - v₂ ≠ 0 := sub_ne_zero.mpr hv
  have hpos : 0 < 1 / 2 * (m₁ * m₂ / (m₁ + m₂)) * (v₁ - v₂) ^ 2 := by positivity
  rw [he] at this
  have hw : Wk (m₁ + m₂) w = Wk m₁ w + Wk m₂ w := by unfold Wk; ring
  rw [hw]; linarith

example := sprijem_izgubi 40 60 1.5 0 0.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Ohranitev, p])

/-- Enaki masi: hitrosti v₁/2 ohranita gibalno količino, energijo pa prepolovita; pri prožnem trku prva obstane.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#polovicni-hitrosti
besedilo: »Če obe nadaljujeta z $v_1/2$, je gibalna količina sicer prava, kinetična energija pa le polovična. Pri enakih masah prva obstane, druga odnese vso hitrost.« -/
theorem polovicni_hitrosti (m v₁ : ℝ) (hm : 0 < m) :
    Ohranitev m m v₁ 0 (v₁ / 2) (v₁ / 2) ∧ Wk m (v₁ / 2) + Wk m (v₁ / 2) = 1 / 2 * (Wk m v₁ + Wk m 0) ∧
      ∀ u₁ u₂ : ℝ, ProzniTrk m m v₁ 0 u₁ u₂ → u₁ = 0 ∧ u₂ = v₁ :=
  ⟨by unfold Ohranitev p; ring, by unfold Wk; ring, fun u₁ u₂ h => enaki_masi m v₁ u₁ u₂ hm h⟩

example := (polovicni_hitrosti 1 1 (by norm_num)).2.2 0 1 (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Zadeto mirujoče telo dobi več, kot je prineslo vpadno, natanko tedaj, ko ima vpadno po trku negativno gibalno količino.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#zadeto-vec
besedilo: »Lahko, če se vpadno odbije nazaj in ima po trku negativno gibalno količino.« -/
theorem zadeto_vec (m₁ m₂ v₁ u₁ u₂ : ℝ) (h : Ohranitev m₁ m₂ v₁ 0 u₁ u₂) : p m₁ v₁ < p m₂ u₂ ↔ p m₁ u₁ < 0 := by
  unfold Ohranitev at h
  have h0 : p m₂ 0 = 0 := by simp [p]
  constructor <;> intro _ <;> linarith

example := zadeto_vec 0.1 0.3 2 (-1) 1 (by norm_num [Ohranitev, p])

/-- Kepa in gong: iz ohranitve gibalne količine pri trku in energije po njem sledi, da energijska enačba čez trk ne velja.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#energija-cez-trk
besedilo: »Pri kepi in gongu je napačno pisati $\tfrac12 m v^2 = (m + M) g h$.« -/
theorem energija_cez_trk (m M v V g h : ℝ) (hm : 0 < m) (hM : 0 < M) (hv : v ≠ 0)
    (hE : Wk (m + M) V = (m + M) * g * h) (hp : Ohranitev m M v 0 V V) : 1 / 2 * m * v ^ 2 ≠ (m + M) * g * h := by
  have := sprijem_izgubi m M v 0 V hm hM hv hp
  rw [hE] at this
  have h0 : Wk M 0 = 0 := by simp [Wk]
  rw [h0] at this
  unfold Wk at this
  linarith

example := energija_cez_trk 1 1 4 2 10 0.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Wk])
  (by norm_num [Ohranitev, p])

/-! ## Povzetek -/

/-- Sunek iz 2. Newtonovega zakona; pri odboju (hitrost po trku −u) je po velikosti večji kot pri zaustavitvi.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#povzetek-sunek
besedilo: »Sunek sile: $F\Delta t = \Delta p$. Odboj da večji sunek kot zaustavitev.« -/
theorem povzetek_sunek (m v u dt : ℝ) (hm : 0 < m) (hv : 0 < v) (hu : 0 < u) (hdt : 0 < dt) :
    (∀ F w : ℝ, F = m * ((w - v) / dt) → F * dt = p m w - p m v) ∧ |p m 0 - p m v| < |p m (-u) - p m v| := by
  refine ⟨fun F w hF => (sunek_newton F m _ v w dt hdt hF rfl).2, ?_⟩
  have h1 : 0 < m * v := by positivity
  have h2 : 0 < m * u := by positivity
  unfold p
  rw [abs_of_neg (by linarith), abs_of_neg (by linarith)]
  linarith

example := (povzetek_sunek 0.05 5 3 0.002 (by norm_num) (by norm_num) (by norm_num) (by norm_num)).1 (-200) (-3) (by norm_num)

/-- Poljubno mnogo teles, ki delujejo le drugo na drugo: `F i j t` je sila telesa j na telo i, 3. Newtonov zakon da F i j = −F j i.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#povzetek-ohranitev
besedilo: »V zaprtem sistemu se vsota gibalnih količin ohrani pri vsakem trku, odrivu in razletu.« -/
theorem povzetek_ohranitev (n : ℕ) (m : Fin n → ℝ) (v a : Fin n → ℝ → ℝ) (F : Fin n → Fin n → ℝ → ℝ)
    (hv : ∀ i t, HasDerivAt (v i) (a i t) t) (h2 : ∀ i t, ∑ j, F i j t = m i * a i t)
    (h3 : ∀ i j t, F i j t = -F j i t) (t t' : ℝ) : ∑ i, p (m i) (v i t) = ∑ i, p (m i) (v i t') := by
  have h0 : ∀ t, ∑ i, m i * a i t = 0 := fun t => by
    have h : ∑ i, ∑ j, F i j t = -∑ i, ∑ j, F i j t := by
      calc ∑ i, ∑ j, F i j t = ∑ j, ∑ i, F i j t := Finset.sum_comm
        _ = ∑ j, ∑ i, -F j i t := Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => h3 i j t
        _ = _ := by simp only [Finset.sum_neg_distrib]
    simp only [← h2]
    linarith
  have hd : ∀ t, HasDerivAt (fun t => ∑ i, p (m i) (v i t)) 0 t := fun t => by
    rw [← h0 t]
    exact HasDerivAt.fun_sum fun i _ => (hv i t).const_mul (m i)
  exact is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t t'

example := povzetek_ohranitev 2 (fun _ => 1) (fun i t => t * ![2, -2] i) (fun i _ => ![2, -2] i) (fun i j _ => ![![0, 2], ![-2, 0]] i j)
  (fun i t => by simpa using (hasDerivAt_id t).mul_const (![(2 : ℝ), -2] i)) (fun i _ => by fin_cases i <;> simp [Fin.sum_univ_two])
  (fun i j _ => by fin_cases i <;> fin_cases j <;> simp) 0 1

/-- Prožni trk: energija in relativna hitrost.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#povzetek-prozni
besedilo: »Prožni trk ohrani tudi kinetično energijo; hitrosti se spremenita, relativna hitrost pa se le obrne: $v_1 - v_2 = v_2' - v_1'$.« -/
theorem povzetek_prozni (m₁ m₂ v₁ v₂ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (h : Ohranitev m₁ m₂ v₁ v₂ u₁ u₂)
    (hu : ¬(u₁ = v₁ ∧ u₂ = v₂)) (hv : v₁ ≠ v₂) :
    Wk m₁ v₁ + Wk m₂ v₂ = Wk m₁ u₁ + Wk m₂ u₂ ↔ v₁ - v₂ = u₂ - u₁ :=
  ⟨fun hE => ((prozni_linearno h1 h2).mp ⟨h, hE, hu⟩).2.2, fun hr => ((prozni_linearno h1 h2).mpr ⟨hv, h, hr⟩).2.1⟩

example := povzetek_prozni 1 1 1 0 0 1 (by norm_num) (by norm_num) (by norm_num [Ohranitev, p]) (by norm_num) (by norm_num)

/-- Skupna hitrost po sprijemu in največja izguba med vsemi trki z isto gibalno količino.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#povzetek-neprozni
besedilo: »Popolnoma neprožni trk: $v' = \dfrac{m_1 v_1 + m_2 v_2}{m_1 + m_2}$, izguba kinetične energije je največja.« -/
theorem povzetek_neprozni (m₁ m₂ v₁ v₂ w : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hw : Ohranitev m₁ m₂ v₁ v₂ w w) :
    w = (m₁ * v₁ + m₂ * v₂) / (m₁ + m₂) ∧ ∀ u₁ u₂ : ℝ, Ohranitev m₁ m₂ v₁ v₂ u₁ u₂ →
      Wk m₁ v₁ + Wk m₂ v₂ - (Wk m₁ u₁ + Wk m₂ u₂) ≤ Wk m₁ v₁ + Wk m₂ v₂ - (Wk m₁ w + Wk m₂ w) :=
  ⟨(sprijem_hitrost m₁ m₂ v₁ v₂ w h1 h2).mp hw, fun u₁ u₂ h => by linarith [(energija_najmanj h1 h2 h hw).1]⟩

example := (povzetek_neprozni 1 1 2 0 1 (by norm_num) (by norm_num) (by norm_num [Ohranitev, p])).2 0 2
  (by norm_num [Ohranitev, p])

/-- Prožni trk z mirujočim telesom: hitrosti sta s podatki natanko določeni.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#povzetek-mirujoce
besedilo: »Pri $v_2 = 0$ in prožnem trku: $v_1' = \dfrac{m_1 - m_2}{m_1 + m_2}v_1$, $v_2' = \dfrac{2m_1}{m_1 + m_2}v_1$.« -/
theorem povzetek_mirujoce (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ 0) :
    ProzniTrk m₁ m₂ v₁ 0 u₁ u₂ ↔ u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₂ = 2 * m₁ / (m₁ + m₂) * v₁ := by
  refine ⟨prozni_mirujoce h1 h2, fun ⟨ha, hb⟩ => (prozni_hitrosti h1 h2).mpr ⟨hv, ?_, ?_⟩⟩
  · rw [ha]; ring
  · rw [hb]; ring

example := povzetek_mirujoce 0.1 0.3 2 (-1) 1 (by norm_num) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Koeficient restitucije pri prožnem trku, pri sprijemu in pri odboju žoge od mirujočih tal: smer navzgor je pozitivna, žoga prileti s hitrostjo −x in odleti z y; x in y določa ohranitev energije pri padcu in dvigu.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#restitucija
besedilo: »Pri prožnem trku je $e = 1$, pri sprijemu $e = 0$. Žoga, spuščena z višine $H$, ki odskoči do $h$, ima $e = \sqrt{h/H}$.« -/
theorem restitucija (g H h m x y : ℝ) (hg : 0 < g) (hm : 0 < m) (hx : 0 < x) (hy : 0 ≤ y)
    (h1 : m * g * H = Wk m x) (h2 : Wk m y = m * g * h) :
    (∀ m₁ m₂ v₁ v₂ u₁ u₂ : ℝ, 0 < m₁ → 0 < m₂ → ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂ → e v₁ v₂ u₁ u₂ = 1) ∧
      (∀ v₁ v₂ w : ℝ, e v₁ v₂ w w = 0) ∧ e (-x) 0 y 0 = √(h / H) := by
  refine ⟨fun m₁ m₂ v₁ v₂ u₁ u₂ a b c => ?_, fun v₁ v₂ w => by simp [e], ?_⟩
  · obtain ⟨hv, -, hr⟩ := (prozni_linearno a b).mp c
    unfold e
    rw [← hr, div_self (sub_ne_zero.mpr hv)]
  · unfold Wk at h1 h2
    have e1 : g * H = x ^ 2 / 2 := mul_left_cancel₀ hm.ne' (by linarith)
    have e2 : g * h = y ^ 2 / 2 := mul_left_cancel₀ hm.ne' (by linarith)
    have : h / H = (y / x) ^ 2 := by
      rw [← mul_div_mul_left h H hg.ne', e1, e2]; field_simp
    rw [this, Real.sqrt_sq (by positivity)]
    unfold e; rw [zero_sub, sub_zero, neg_div_neg_eq]

example := (restitucija 10 5 1.25 1 10 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [Wk]) (by norm_num [Wk])).1 1 1 1 0 0 1 (by norm_num) (by norm_num) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Hitrost težišča je odvod lege težišča (m₁x₁ + m₂x₂)/(m₁ + m₂), hitrosti teles sta odvoda njunih leg.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#tezisce
besedilo: »$$v_\mathrm{T} = \frac{m_1 v_1 + m_2 v_2}{m_1 + m_2}$$« -/
theorem tezisce (m₁ m₂ v₁ v₂ vT t : ℝ) (x₁ x₂ : ℝ → ℝ) (h1 : HasDerivAt x₁ v₁ t) (h2 : HasDerivAt x₂ v₂ t)
    (hT : HasDerivAt (fun t => (m₁ * x₁ t + m₂ * x₂ t) / (m₁ + m₂)) vT t) : vT = (m₁ * v₁ + m₂ * v₂) / (m₁ + m₂) :=
  hT.unique (((h1.const_mul m₁).add (h2.const_mul m₂)).div_const _)

example := tezisce 1 1 1 3 2 0 (fun t => t * 1) (fun t => t * 3) (by simpa using (hasDerivAt_id (0 : ℝ)).mul_const (1 : ℝ))
  (by simpa using (hasDerivAt_id (0 : ℝ)).mul_const (3 : ℝ))
  (((hasDerivAt_id (0 : ℝ)).mul_const (2 : ℝ)).congr_deriv (by norm_num) |>.congr_of_eventuallyEq (Filter.Eventually.of_forall fun t => by simp only [id]; ring))

/-- `T` je hitrost težišča; hitrosti v težiščnem sistemu so v − T. Kinetična energija je vsota energije gibanja težišča, ki je po trku enaka, in energije v težiščnem sistemu.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#tezisni-sistem
besedilo: »V tem sistemu je skupna gibalna količina nič. Pri prožnem trku telesi le obrneta hitrosti, pri sprijemu obe obstaneta. Del kinetične energije, ki je vezan na gibanje težišča, se pri nobenem trku ne izgubi.« -/
theorem tezisni_sistem (m₁ m₂ v₁ v₂ u₁ u₂ T : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hT : T = (m₁ * v₁ + m₂ * v₂) / (m₁ + m₂))
    (h : Ohranitev m₁ m₂ v₁ v₂ u₁ u₂) :
    p m₁ (v₁ - T) + p m₂ (v₂ - T) = 0 ∧
      (ProzniTrk m₁ m₂ v₁ v₂ u₁ u₂ → u₁ - T = -(v₁ - T) ∧ u₂ - T = -(v₂ - T)) ∧
      (u₁ = u₂ → u₁ - T = 0 ∧ u₂ - T = 0) ∧
      (m₁ * u₁ + m₂ * u₂) / (m₁ + m₂) = T ∧
      Wk m₁ v₁ + Wk m₂ v₂ = Wk (m₁ + m₂) T + (Wk m₁ (v₁ - T) + Wk m₂ (v₂ - T)) ∧
      Wk m₁ u₁ + Wk m₂ u₂ = Wk (m₁ + m₂) T + (Wk m₁ (u₁ - T) + Wk m₂ (u₂ - T)) := by
  have hs : m₁ + m₂ ≠ 0 := by positivity
  have hT' : (m₁ + m₂) * T = m₁ * v₁ + m₂ * v₂ := by rw [hT]; field_simp
  have h' : m₁ * v₁ + m₂ * v₂ = m₁ * u₁ + m₂ * u₂ := h
  refine ⟨by unfold p; linarith, fun hp => ?_, fun hu => ?_, by rw [← h', hT], ?_, ?_⟩
  · have hr := ((prozni_linearno h1 h2).mp hp).2.2
    constructor <;> apply mul_left_cancel₀ hs
    · linear_combination -2 * hT' + m₂ * hr - h'
    · linear_combination -2 * hT' - m₁ * hr - h'
  · subst hu
    have : (m₁ + m₂) * (u₁ - T) = 0 := by linarith
    have := (mul_eq_zero.mp this).resolve_left hs
    exact ⟨this, this⟩
  · unfold Wk; linear_combination -T * hT'
  · unfold Wk; linear_combination -T * (hT'.trans h')

example := (tezisni_sistem 1 1 1 0 0 1 (1 / 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Ohranitev, p])).2.1
  (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Izguba kinetične energije pri trku s koeficientom restitucije e in reducirano maso m₁m₂/(m₁ + m₂); sledi le iz ohranitve gibalne količine.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#izguba
besedilo: »$$\Delta W_\mathrm{k} = \tfrac12\, m_\mathrm{r}\,(v_1 - v_2)^2\,(1 - e^2)$$« -/
theorem izguba (m₁ m₂ v₁ v₂ u₁ u₂ mr : ℝ) (h1 : 0 < m₁) (h2 : 0 < m₂) (hv : v₁ ≠ v₂) (hmr : mr = m₁ * m₂ / (m₁ + m₂))
    (h : Ohranitev m₁ m₂ v₁ v₂ u₁ u₂) :
    Wk m₁ v₁ + Wk m₂ v₂ - (Wk m₁ u₁ + Wk m₂ u₂) = 1 / 2 * mr * (v₁ - v₂) ^ 2 * (1 - e v₁ v₂ u₁ u₂ ^ 2) := by
  rw [hmr]; exact izguba_splosno h1 h2 hv h

example := izguba 40 60 1.5 0 0.6 0.6 24 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Ohranitev, p])

/-- Kovčka z odra: reducirana masa, sprijem in ista izguba kot iz tabele.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#izguba-kovcka
besedilo: »Preverimo s kovčkoma z odra: $m_\mathrm{r} = 24\,\mathrm{kg}$, $e = 0$, izguba $\tfrac12 \cdot 24 \cdot 1{,}5^2 = 27\,\mathrm{J}$, kot v tabeli.« -/
theorem izguba_kovcka : (40 * 60 / (40 + 60) : ℝ) = 24 ∧ e 1.5 0 0.6 0.6 = 0 ∧ 1 / 2 * 24 * 1.5 ^ 2 = (27 : ℝ) ∧
    Wk 40 1.5 + Wk 60 0 - Wk (40 + 60) 0.6 = 27 := by norm_num [e, Wk]

/-- Enaki masi v ravnini, druga miruje, vpadna ima hitrost `v`; po prožnem trku sta hitrosti `a` in `b`. Če sta obe neničelni, je kot med njima π/2; pri čelnem trku (a in b na premici vektorja v) ena obmiruje.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#pravi-kot
besedilo: »Lepa posledica za ravnino: pri prožnem trku enakih mas, od katerih ena miruje, odletita kroglici pod pravim kotom, razen pri čelnem trku.« -/
theorem pravi_kot (m : ℝ) (v a b : EuclideanSpace ℝ (Fin 2)) (hm : 0 < m) (hv : v ≠ 0) (hp : m • v = m • a + m • b)
    (hE : 1 / 2 * m * ‖v‖ ^ 2 = 1 / 2 * m * ‖a‖ ^ 2 + 1 / 2 * m * ‖b‖ ^ 2) :
    InnerProductGeometry.angle a b = Real.pi / 2 ∧ (∀ s t : ℝ, a = s • v → b = t • v → a = 0 ∨ b = 0) := by
  have hv' : v = a + b := by
    rw [← smul_add] at hp; exact smul_right_injective _ hm.ne' hp
  have hE' : ‖v‖ ^ 2 = ‖a‖ ^ 2 + ‖b‖ ^ 2 := mul_left_cancel₀ (a := 1 / 2 * m) (by positivity) (by linarith)
  have hi : inner ℝ a b = 0 := by
    rw [hv', norm_add_sq_real] at hE'; linarith
  refine ⟨InnerProductGeometry.inner_eq_zero_iff_angle_eq_pi_div_two a b |>.mp hi, fun s t hs ht => ?_⟩
  rw [hs, ht, inner_smul_left, inner_smul_right, real_inner_self_eq_norm_sq] at hi
  have hn : ‖v‖ ^ 2 ≠ 0 := by positivity
  rcases mul_eq_zero.mp hi with h | h
  · left; rw [hs, show s = 0 by simpa using h, zero_smul]
  · right; rw [ht, (mul_eq_zero.mp h).resolve_right hn, zero_smul]

example := (pravi_kot 1 (!₂[1, 1]) (!₂[1, 0]) (!₂[0, 1]) (by norm_num) (fun h => by simpa using congrArg (fun w => w 0) h)
  (by ext i; fin_cases i <;> simp) (by simp [EuclideanSpace.norm_sq_eq]; norm_num)).1

/-! ## Preveri se -/

/-- Enaki masi, obe s polovično hitrostjo.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-polovicna
besedilo: »Gibalna količina bi bila prava, kinetična energija pa bi padla na polovico.« -/
theorem kviz_polovicna (m v : ℝ) : p m (v / 2) + p m (v / 2) = p m v + p m 0 ∧
    Wk m (v / 2) + Wk m (v / 2) = (Wk m v + Wk m 0) / 2 := by unfold p Wk; constructor <;> ring

/-- Prva se odbije z enako hitrostjo, druga miruje: vsota spremeni predznak, torej se (pri v ≠ 0) ne ohrani.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-obrnjena
besedilo: »Potem bi se obrnila gibalna količina sistema.« -/
theorem kviz_obrnjena (m v : ℝ) (hm : 0 < m) (hv : v ≠ 0) :
    p m (-v) + p m 0 = -(p m v + p m 0) ∧ ¬Ohranitev m m v 0 (-v) 0 := by
  constructor
  · unfold p; ring
  · unfold Ohranitev p
    intro h
    have : m * v = 0 := by linarith
    exact (mul_ne_zero hm.ne' hv) this

example := kviz_obrnjena 1 1 (by norm_num) (by norm_num)

/-- Enaki masi vstavljeni v obrazca za prožni trk z mirujočim telesom.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-nihalo
besedilo: »Iz $v_1' = \frac{m_1 - m_2}{m_1 + m_2} v_1$ pri $m_1 = m_2$ dobiš $v_1' = 0$ in $v_2' = v_1$.« -/
theorem kviz_nihalo (m₁ m₂ v₁ u₁ u₂ : ℝ) (h1 : 0 < m₁) (hm : m₁ = m₂) (h : ProzniTrk m₁ m₂ v₁ 0 u₁ u₂) :
    u₁ = (m₁ - m₂) / (m₁ + m₂) * v₁ ∧ u₁ = 0 ∧ u₂ = v₁ := by
  subst hm
  exact ⟨(prozni_mirujoce h1 h1 h).1, enaki_masi m₁ v₁ u₁ u₂ h1 h⟩

example := kviz_nihalo 1 1 1 0 1 (by norm_num) rfl (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Če bi prva obstala, bi zadeta dobila 1,5 m/s, kar ni prožni trk; pri m₁ < m₂ se vpadno telo vedno odbije nazaj.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-napaka-obstane
besedilo: »Predpostavil si, da prva obstane in odda vso gibalno količino. Pri $m_1 < m_2$ se prva odbije nazaj.« -/
theorem kviz_napaka_obstane :
    (∀ u₂ : ℝ, Ohranitev 0.20 0.40 3.0 0 0 u₂ ↔ u₂ = 1.5) ∧ ¬ProzniTrk 0.20 0.40 3.0 0 0 1.5 ∧
      ∀ m₁ m₂ v₁ u₁ u₂ : ℝ, 0 < m₁ → m₁ < m₂ → 0 < v₁ → ProzniTrk m₁ m₂ v₁ 0 u₁ u₂ → u₁ < 0 := by
  refine ⟨fun u₂ => by unfold Ohranitev p; constructor <;> intro h <;> linarith, by norm_num [ProzniTrk, Ohranitev, p, Wk],
    fun m₁ m₂ v₁ u₁ u₂ h1 h2 hv h => ?_⟩
  rw [(prozni_mirujoce h1 (h1.trans h2) h).1]
  exact mul_neg_of_neg_of_pos (div_neg_of_neg_of_pos (by linarith) (by linarith)) hv

example := kviz_napaka_obstane.2.2 0.1 0.3 2 (-1) 1 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- 1,0 m/s je skupna hitrost pri sprijemu in velikost hitrosti odbite prve kroglice, hitrost zadete pa je 2,0 m/s.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-napaka-sprijem
besedilo: »To je skupna hitrost pri sprijemu ali velikost hitrosti odbite prve kroglice, ne hitrost zadete.« -/
theorem kviz_napaka_sprijem (w u₁ u₂ : ℝ) (hw : Ohranitev 0.20 0.40 3.0 0 w w) (h : ProzniTrk 0.20 0.40 3.0 0 u₁ u₂) :
    w = 1.0 ∧ |u₁| = 1.0 ∧ u₂ ≠ 1.0 := by
  obtain ⟨ha, hb⟩ := prozni_mirujoce (by norm_num) (by norm_num) h
  norm_num at ha hb
  subst ha hb
  unfold Ohranitev p at hw
  exact ⟨by linarith, by norm_num, by norm_num⟩

example := kviz_napaka_sprijem 1 (-1) 2 (by norm_num [Ohranitev, p]) (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Prožni trk kroglic z masama 0,20 kg in 0,40 kg pri v₁ = 3,0 m/s.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-zadeta
besedilo: »$v_2' = \dfrac{2 m_1}{m_1 + m_2}\,v_1 = \dfrac{0{,}40}{0{,}60} \cdot 3{,}0 = 2{,}0\,\mathrm{m/s}$. Prva se odbije z $-1{,}0\,\mathrm{m/s}$.« -/
theorem kviz_zadeta (u₁ u₂ : ℝ) (h : ProzniTrk 0.20 0.40 3.0 0 u₁ u₂) :
    u₂ = 2 * 0.20 / (0.20 + 0.40) * 3.0 ∧ u₂ = 0.40 / 0.60 * 3.0 ∧ u₂ = 2.0 ∧ u₁ = -1.0 := by
  obtain ⟨ha, hb⟩ := prozni_mirujoce (by norm_num) (by norm_num) h
  rw [ha, hb]; norm_num

example := kviz_zadeta (-1) 2 (by norm_num [ProzniTrk, Ohranitev, p, Wk])

/-- Vsota velikosti 6 + 4 bi dala 10/3 ≈ 3,3 m/s; voziček, ki gre v levo, ima gibalno količino −4.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-velikosti
besedilo: »Seštel si velikosti gibalnih količin, $6 + 4$. Voziček, ki gre v levo, ima negativno gibalno količino.« -/
theorem kviz_velikosti : |p 2 3| + |p 1 (-4)| = 6 + 4 ∧ |((6 + 4) / (2 + 1) : ℝ) - 3.3| < 0.05 ∧ p 1 (-4) < 0 ∧
    ¬Ohranitev 2 1 3 (-4) ((6 + 4) / (2 + 1)) ((6 + 4) / (2 + 1)) := by
  norm_num [p, Ohranitev, abs_lt]

/-- Povprečje hitrosti je −0,5 m/s in ne ustreza ohranitvi gibalne količine.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-povprecje
besedilo: »Povprečil si hitrosti, $\frac{3 - 4}{2}$.« -/
theorem kviz_povprecje : ((3 + (-4)) / 2 : ℝ) = (3 - 4) / 2 ∧ ((3 - 4) / 2 : ℝ) = -0.5 ∧
    ¬Ohranitev 2 1 3 (-4) (-0.5) (-0.5) := by norm_num [p, Ohranitev]

/-- Velikosti gibalnih količin sta 6 in 4, zato vsota ni nič in vozička ne obstaneta.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-ne-obstaneta
besedilo: »Gibalni količini nista nasprotno enaki: $2 \cdot 3 = 6$, $1 \cdot 4 = 4\,\mathrm{kg\,m/s}$.« -/
theorem kviz_ne_obstaneta : p 2 3 = 6 ∧ |p 1 (-4)| = 1 * 4 ∧ |p 1 (-4)| = 4 ∧ p 2 3 ≠ -p 1 (-4) ∧ ¬Ohranitev 2 1 3 (-4) 0 0 := by
  norm_num [p, Ohranitev]

/-- Skupna hitrost po sprijemu; pozitivna vrednost pomeni desno.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-vozicka
besedilo: »Desno je pozitivno: $p = 2 \cdot 3 + 1 \cdot (-4) = 2\,\mathrm{kg\,m/s}$, $v' = \frac{2}{3}\,\mathrm{m/s} \approx 0{,}67\,\mathrm{m/s}$ v desno.« -/
theorem kviz_vozicka (w : ℝ) (h : Ohranitev 2 1 3 (-4) w w) :
    p 2 3 + p 1 (-4) = 2 ∧ w = 2 / 3 ∧ |w - 0.67| < 0.005 ∧ 0 < w := by
  have : w = 2 / 3 := by unfold Ohranitev p at h; linarith
  subst this
  norm_num [p, abs_lt]

example := kviz_vozicka (2 / 3) (by norm_num [Ohranitev, p])

/-- Izgubljeni delež kinetične energije: 0 pri prožnem trku, m₂/(m₁ + m₂) pri sprijemu z mirujočim telesom; vrednosti pri m₂ = m₁/4, m₁, 3m₁.
trditev: FIZ-TEK-SS/gibalna-kolicina-in-trki#kviz-delezi
besedilo: »Prožni trk ne izgubi nič. Pri sprijemu z mirujočim telesom je izgubljeni delež $\frac{m_2}{m_1 + m_2}$: $0{,}2$; $0{,}5$ in $0{,}75$.« -/
theorem kviz_delezi (m₁ v₁ : ℝ) (h1 : 0 < m₁) (hv : v₁ ≠ 0) :
    (∀ m₂ u₁ u₂ : ℝ, ProzniTrk m₁ m₂ v₁ 0 u₁ u₂ → Wk m₁ v₁ + Wk m₂ 0 - (Wk m₁ u₁ + Wk m₂ u₂) = 0) ∧
      (∀ m₂ w : ℝ, 0 < m₂ → Ohranitev m₁ m₂ v₁ 0 w w → (Wk m₁ v₁ - Wk (m₁ + m₂) w) / Wk m₁ v₁ = m₂ / (m₁ + m₂)) ∧
      m₁ / 4 / (m₁ + m₁ / 4) = 0.2 ∧ m₁ / (m₁ + m₁) = 0.5 ∧ 3 * m₁ / (m₁ + 3 * m₁) = 0.75 := by
  refine ⟨fun m₂ u₁ u₂ h => by linarith [h.2.1], fun m₂ w h2 h => ?_, ?_, ?_, ?_⟩
  · rw [(sprijem_hitrost m₁ m₂ v₁ 0 w h1 h2).mp h]
    unfold Wk; field_simp; ring
  all_goals field_simp; norm_num

example := (kviz_delezi 1 1 (by norm_num) (by norm_num)).2.1 1 (1 / 2) (by norm_num) (by norm_num [Ohranitev, p])

end Evklid.Lekcije.FIZ_TEK_SS.GibalnaKolicinaInTrki
