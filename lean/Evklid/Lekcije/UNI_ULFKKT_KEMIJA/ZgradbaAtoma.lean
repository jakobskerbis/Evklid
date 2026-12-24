/-
vir: content/lessons/UNI-ULFKKT-KEMIJA/zgradba-atoma.md
sha256: b38a5feeee639ad3ed9578cf1244a0485d3dd1c5a43742cf1416fa236172e7e8
Model: stanje elektrona je četverica (n, l, m_l, m_s) (`Kv`), dovoljena (`Dov`) po preglednici kvantnih števil lekcije. Paulijevo načelo je
predpostavka: različni elektroni imajo različne četverice (injektivna preslikava elektronov v stanja); `Najvec P k` pomeni, da je k največje število
elektronov z lastnostjo P. Vrstni red podlupin je urejenost po n + l, nato po n (`Prej`); `osnovno k` polni podlupine po tem vrstnem redu, vsako z največ
2(2l + 1) elektroni; konfiguracija je seznam (n, l, število elektronov) v vrstnem redu polnjenja (zato 4s pred 3d, zapis lekcije [Ar] 3d⁶ 4s² je ista
konfiguracija). Hundovo pravilo je predpostavka: število nesparjenih elektronov podlupine (`nesp`) je največje možno med razporeditvami v njene orbitale.
Kation (`odvzemi`) odda najprej elektrone z največjim n, med njimi z največjim l (pravilo lekcije: 4s pred 3d). Izjemi Cr in Cu sta podatka lekcije.
Vodik: E_n = −2,179·10⁻¹⁸/n² (J), h = 6,626·10⁻³⁴, c = 2,998·10⁸, foton ob prehodu nosi razliko energij ΔE = hc/λ; enote so SI in izpuščene.
»≈« in »=« pri zaokroženih vrednostih sta dokazana z mejo pol enote zadnjega zapisanega mesta.
Ni v Leanu: zakaj zakoni veljajo (Schrödingerjeva enačba in ločitev spremenljivk, izpeljava kvantnih števil in E_n, antisimetričnost, izmenjalna
energija, senčenje in Z_ef, energije podlupin, stabilnost d⁵ in d¹⁰, zakaj 4s odide pred 3d); načelo nedoločenosti in de Brogliejeva valovna dolžina;
da so spini nesparjenih elektronov vzporedni (dokazano je le njihovo število);
oblike orbital in da je vozlov res n − 1 (dokazana je le delitev na kotne in radialne); velikost jedra in atoma; magnetne lastnosti kot poskus (paramagneten
= ima nesparjene elektrone); barve, ognjemet, AAS, EPR; risbe; besedila nalog in vprašanja.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option maxRecDepth 4000

namespace Evklid.Lekcije.UNI_ULFKKT_KEMIJA.ZgradbaAtoma

/-- Kvantna števila elektrona (n, l, m_l, m_s). -/
abbrev Kv := ℕ × ℕ × ℤ × ℚ
/-- Dovoljene vrednosti iz preglednice: n ≥ 1, 0 ≤ l ≤ n − 1, −l ≤ m_l ≤ l, m_s = ±1/2. -/
abbrev Dov (q : Kv) : Prop := 1 ≤ q.1 ∧ q.2.1 ≤ q.1 - 1 ∧ (-(q.2.1 : ℤ) ≤ q.2.2.1 ∧ q.2.2.1 ≤ q.2.1) ∧ (q.2.2.2 = 1 / 2 ∨ q.2.2.2 = -1 / 2)
/-- Vrednosti m_l pri danem l (orbitale podlupine). -/
def ml (l : ℕ) : Finset ℤ := Finset.Icc (-(l : ℤ)) l
/-- Orbitale lupine n: pari (l, m_l). -/
def orbitale (n : ℕ) : Finset ((_ : ℕ) × ℤ) := (Finset.range n).sigma ml
/-- Vrednosti spinskega števila. -/
def spini : Finset ℚ := {1 / 2, -1 / 2}
/-- Največje število elektronov z dovoljenimi stanji in lastnostjo P, če imajo različni elektroni različne četverice (Paulijevo načelo). -/
def Najvec (P : Kv → Prop) (k : ℕ) : Prop :=
  IsGreatest {k : ℕ | ∃ q : Fin k → Kv, Function.Injective q ∧ ∀ e, Dov (q e) ∧ P (q e)} k

/-- Podlupina (n, l) pride pred (n', l'): manjši n + l, pri enakem manjši n. -/
abbrev Prej (x y : ℕ × ℕ) : Prop := x.1 + x.2 < y.1 + y.2 ∨ (x.1 + x.2 = y.1 + y.2 ∧ x.1 < y.1)
/-- 1s 2s 2p 3s 3p 4s 3d 4p 5s 4d 5p 6s 4f 5d 6p (l: 0 je s, 1 p, 2 d, 3 f). -/
def red : List (ℕ × ℕ) := [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1), (4, 0), (3, 2), (4, 1), (5, 0), (4, 2), (5, 1), (6, 0), (4, 3), (5, 2), (6, 1)]
/-- Konfiguracija: seznam (n, l, število elektronov). -/
abbrev Konf := List (ℕ × ℕ × ℕ)
/-- Največ elektronov v podlupini l. -/
def kap (l : ℕ) : ℕ := 2 * (2 * l + 1)
/-- Polnjenje podlupin po vrsti. -/
def polni : List (ℕ × ℕ) → ℕ → Konf
  | [], _ => []
  | x :: s, k => if k = 0 then [] else (x.1, x.2, min k (kap x.2)) :: polni s (k - kap x.2)
/-- Konfiguracija s k elektroni po izgradnem načelu. -/
def osnovno (k : ℕ) : Konf := polni red k
/-- Število elektronov. -/
def elektroni (c : Konf) : ℕ := (c.map fun x => x.2.2).sum
/-- Zunanja lupina. -/
def zunanja (c : Konf) : ℕ := (c.map fun x => x.1).foldr max 0
/-- Elektroni v zunanji lupini. -/
def valencni (c : Konf) : ℕ := ((c.filter fun x => x.1 = zunanja c).map fun x => x.2.2).sum
/-- Največje število nesparjenih elektronov (orbital z natanko enim elektronom) pri e elektronih v o orbitalah (Hundovo pravilo). -/
def nesp (o e : ℕ) : ℕ := ((Finset.univ : Finset (Fin o → Fin 3)).filter fun f => ∑ i, (f i : ℕ) = e).sup
  fun f => (Finset.univ.filter fun i => f i = 1).card
/-- Nesparjeni elektroni v konfiguraciji. -/
def nesparjeni (c : Konf) : ℕ := (c.map fun x => nesp (2 * x.2.1 + 1) x.2.2).sum
/-- Odvzem enega elektrona: iz podlupine z največjim n, pri enakem n z največjim l. -/
def odvzemi1 (c : Konf) : Konf :=
  let m := (c.map fun x => 10 * x.1 + x.2.1).foldr max 0
  (c.map fun x => if 10 * x.1 + x.2.1 = m then (x.1, x.2.1, x.2.2 - 1) else x).filter fun x => x.2.2 ≠ 0
/-- Odvzem k elektronov. -/
def odvzemi (c : Konf) (k : ℕ) : Konf := odvzemi1^[k] c

/-- Osnovna energija vodika 2,179·10⁻¹⁸ J. -/
noncomputable def E0 : ℝ := 2.179 * 10 ^ (-18 : ℤ)
/-- Planckova konstanta. -/
noncomputable def h : ℝ := 6.626 * 10 ^ (-34 : ℤ)
/-- Hitrost svetlobe. -/
noncomputable def c : ℝ := 2.998 * 10 ^ 8
/-- Energija n-tega nivoja vodika. -/
noncomputable def E (n : ℕ) : ℝ := -E0 / n ^ 2
/-- Foton z valovno dolžino lam ima energijo prehoda med nivojema n₂ in n₁ < n₂. -/
structure Foton (n₂ n₁ : ℕ) (lam : ℝ) : Prop where
  poz : 0 < lam
  energija : E n₂ - E n₁ = h * c / lam

/-! ## Pomožno -/

/-- pomozno -/
theorem najvec {A : Type*} {P : Kv → Prop} (T : Finset A) (φ : A → Kv) (hφ : Function.Injective φ) (H : ∀ x, (Dov x ∧ P x) ↔ ∃ a ∈ T, φ a = x) :
    Najvec P T.card := by
  classical
  constructor
  · refine ⟨fun i => φ (T.equivFin.symm i), fun i j e => ?_, fun i => (H _).2 ⟨_, (T.equivFin.symm i).2, rfl⟩⟩
    exact T.equivFin.symm.injective (Subtype.ext (hφ e))
  · rintro k ⟨q, hq, hk⟩
    have : (Finset.univ.image q) ⊆ T.image φ := fun x hx => by
      obtain ⟨e, -, rfl⟩ := Finset.mem_image.1 hx
      obtain ⟨a, ha, h⟩ := (H _).1 (hk e)
      exact Finset.mem_image.2 ⟨a, ha, h⟩
    have := Finset.card_le_card this
    rw [Finset.card_image_of_injective _ hq, Finset.card_univ, Fintype.card_fin] at this
    exact this.trans Finset.card_image_le

/-- pomozno -/
theorem mem_spini (s : ℚ) : s ∈ spini ↔ s = 1 / 2 ∨ s = -1 / 2 := by simp [spini]
/-- pomozno -/
theorem card_spini : spini.card = 2 := by decide +kernel
/-- pomozno -/
theorem mem_ml (l : ℕ) (m : ℤ) : m ∈ ml l ↔ -(l : ℤ) ≤ m ∧ m ≤ l := by simp [ml]
/-- pomozno -/
theorem card_ml (l : ℕ) : (ml l).card = 2 * l + 1 := by
  rw [ml, Int.card_Icc]; omega
/-- pomozno -/
theorem vsota_lihih (n : ℕ) : ∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2 := by
  induction n with
  | zero => rfl
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring
/-- pomozno -/
theorem card_orbitale (n : ℕ) : (orbitale n).card = n ^ 2 := by
  rw [orbitale, Finset.card_sigma, ← vsota_lihih]; exact Finset.sum_congr rfl fun l _ => card_ml l

/-- Lupina: natanko 2n² elektronov največ.
pomozno -/
theorem lupina_max {n : ℕ} (hn : 1 ≤ n) : Najvec (fun q => q.1 = n) (2 * n ^ 2) := by
  have := najvec (P := fun q => q.1 = n) (orbitale n ×ˢ spini) (fun a => (n, a.1.1, a.1.2, a.2))
    (by rintro ⟨⟨l, m⟩, s⟩ ⟨⟨l', m'⟩, s'⟩ e; simp only [Prod.mk.injEq] at e; obtain ⟨-, rfl, rfl, rfl⟩ := e; rfl) (by
      rintro ⟨n', l, m, s⟩
      constructor
      · rintro ⟨⟨h1, h2, h3, h4⟩, rfl⟩
        refine ⟨(⟨l, m⟩, s), ?_, rfl⟩
        simp only [orbitale, Finset.mem_product, Finset.mem_sigma, Finset.mem_range, mem_ml, mem_spini] at *
        exact ⟨⟨by omega, h3⟩, h4⟩
      · rintro ⟨⟨⟨l', m'⟩, s'⟩, h, e⟩
        simp only [Prod.mk.injEq] at e
        obtain ⟨rfl, rfl, rfl, rfl⟩ := e
        simp only [orbitale, Finset.mem_product, Finset.mem_sigma, Finset.mem_range, mem_ml, mem_spini] at h
        exact ⟨⟨hn, by simp only; omega, h.1.2, h.2⟩, rfl⟩)
  rwa [Finset.card_product, card_orbitale, card_spini, mul_comm] at this

/-- pomozno -/
theorem podlupina_max {n l : ℕ} (hl : l < n) : Najvec (fun q => q.1 = n ∧ q.2.1 = l) (2 * (2 * l + 1)) := by
  have := najvec (P := fun q => q.1 = n ∧ q.2.1 = l) (ml l ×ˢ spini) (fun a => (n, l, a.1, a.2))
    (by rintro ⟨m, s⟩ ⟨m', s'⟩ e; simp only [Prod.mk.injEq] at e; obtain ⟨-, -, rfl, rfl⟩ := e; rfl) (by
      rintro ⟨n', l', m, s⟩
      constructor
      · rintro ⟨⟨h1, h2, h3, h4⟩, rfl, rfl⟩
        exact ⟨(m, s), Finset.mem_product.2 ⟨(mem_ml _ _).2 h3, (mem_spini _).2 h4⟩, rfl⟩
      · rintro ⟨⟨m', s'⟩, h, e⟩
        simp only [Prod.mk.injEq] at e
        obtain ⟨rfl, rfl, rfl, rfl⟩ := e
        simp only [Finset.mem_product, mem_ml, mem_spini] at h
        exact ⟨⟨by simp only; omega, by simp only; omega, h.1, h.2⟩, rfl, rfl⟩)
  rwa [Finset.card_product, card_ml, card_spini, mul_comm] at this

/-- pomozno -/
theorem orbitala_max {n l : ℕ} {m : ℤ} (hl : l < n) (hm : -(l : ℤ) ≤ m ∧ m ≤ l) : Najvec (fun q => q.1 = n ∧ q.2.1 = l ∧ q.2.2.1 = m) 2 := by
  have := najvec (P := fun q => q.1 = n ∧ q.2.1 = l ∧ q.2.2.1 = m) spini (fun s => (n, l, m, s))
    (by intro s s' e; simp only [Prod.mk.injEq] at e; exact e.2.2.2) (by
      rintro ⟨n', l', m', s⟩
      constructor
      · rintro ⟨⟨h1, h2, h3, h4⟩, rfl, rfl, rfl⟩
        exact ⟨s, (mem_spini _).2 h4, rfl⟩
      · rintro ⟨s', h, e⟩
        simp only [Prod.mk.injEq] at e
        obtain ⟨rfl, rfl, rfl, rfl⟩ := e
        exact ⟨⟨by simp only; omega, by simp only; omega, hm, (mem_spini _).1 h⟩, rfl, rfl, rfl⟩)
  rwa [card_spini] at this

/-- pomozno -/
theorem E0p : 0 < E0 := by unfold E0; positivity
/-- pomozno -/
theorem hcp : 0 < h * c := by unfold h c; positivity
/-- pomozno -/
theorem h0 : h ≠ 0 := by unfold h; positivity
/-- pomozno -/
theorem c0 : c ≠ 0 := by unfold c; positivity
/-- pomozno -/
theorem raz (n₂ n₁ : ℕ) : E n₂ - E n₁ = E0 * (1 / (n₁ : ℝ) ^ 2 - 1 / (n₂ : ℝ) ^ 2) := by unfold E; ring
/-- pomozno -/
theorem raz_poz {n₂ n₁ : ℕ} (h1 : 1 ≤ n₁) (h2 : n₁ < n₂) : 0 < E n₂ - E n₁ := by
  rw [raz]
  have a : (0 : ℝ) < n₁ := by exact_mod_cast h1
  have b : (n₁ : ℝ) < n₂ := by exact_mod_cast h2
  exact mul_pos E0p (sub_pos.2 (one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_left₀ b a.le two_ne_zero)))
/-- pomozno -/
theorem fot_iff {n₂ n₁ : ℕ} {lam : ℝ} (h1 : 1 ≤ n₁) (h2 : n₁ < n₂) : Foton n₂ n₁ lam ↔ lam = h * c / (E n₂ - E n₁) := by
  have p := raz_poz h1 h2
  constructor
  · rintro ⟨a, b⟩; rw [b]; have := h0; have := c0; field_simp
  · rintro rfl
    have := hcp; have := h0; have := c0
    exact ⟨by positivity, by field_simp⟩
/-- pomozno -/
theorem fot_je {n₂ n₁ : ℕ} (h1 : 1 ≤ n₁) (h2 : n₁ < n₂) : Foton n₂ n₁ (h * c / (E n₂ - E n₁)) := (fot_iff h1 h2).2 rfl

/-! ## Uvodni primer in svetloba -/

/-- Kisik z 8 elektroni: 1s² 2s² 2p⁴; v 2p sta največ dva (in po Hundu natanko dva) nesparjena elektrona.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kisik
besedilo: »Dva gresta v $1s$, dva v $2s$, preostali štirje v tri orbitale $2p$: $1s^2\,2s^2\,2p^4$. V $2p$ se trije elektroni najprej razporedijo vsak v svojo orbitalo, četrti se pari z enim od njih, zato ostaneta dva nesparjena« -/
theorem kisik : osnovno 8 = [(1, 0, 2), (2, 0, 2), (2, 1, 4)] ∧ elektroni (osnovno 8) = 8 ∧ nesp 3 4 = 2 ∧ nesparjeni (osnovno 8) = 2 := by decide +kernel

/-- Točka 2: pri frekvenci ν = c/λ je hν = hc/λ; prehod z višjega na nižji nivo sprosti pozitivno energijo.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#foton
besedilo: »Pri prehodu elektrona z višjega na nižji nivo se izseva foton z energijo $\Delta E = h\nu = hc/\lambda$« -/
theorem foton {lam ν : ℝ} (hl : 0 < lam) (hν : c = lam * ν) : h * ν = h * c / lam ∧ ∀ n₂ n₁ : ℕ, 1 ≤ n₁ → n₁ < n₂ → 0 < E n₂ - E n₁ :=
  ⟨by rw [hν]; field_simp, fun _ _ => raz_poz⟩

example := foton (lam := 1) (ν := c) one_pos (by ring)
example := (foton (lam := 1) (ν := c) one_pos (by ring)).2 3 2 (by norm_num) (by norm_num)

/-- Rydbergova enačba iz energij nivojev in hc/λ = ΔE; vrednost konstante R_H na štiri mesta.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#rydberg
besedilo: »$$\frac{1}{\lambda} = R_\mathrm{H}\left(\frac{1}{n_1^2} - \frac{1}{n_2^2}\right), \qquad R_\mathrm{H} = \frac{2{,}179 \cdot 10^{-18}\,\mathrm{J}}{hc} = 1{,}097 \cdot 10^{7}\,\mathrm{m^{-1}}.$$« -/
theorem rydberg {n₁ n₂ : ℕ} {lam RH : ℝ} (hR : RH = E0 / (h * c)) (f : Foton n₂ n₁ lam) :
    1 / lam = RH * (1 / (n₁ : ℝ) ^ 2 - 1 / (n₂ : ℝ) ^ 2) ∧ |RH - 1.097 * 10 ^ 7| < 0.0005 * 10 ^ 7 := by
  have e := f.energija
  have := f.poz; have := h0; have := c0
  constructor
  · rw [raz] at e
    rw [hR, div_mul_eq_mul_div, e]; field_simp
  · rw [hR, abs_lt]; unfold E0 h c; norm_num

example := rydberg rfl (fot_je (n₁ := 2) (n₂ := 3) (by norm_num) (by norm_num))

/-- Izpeljava in ionizacijska energija: energija prehoda z n = 1 na n₂ se pri n₂ → ∞ bliža 2,179·10⁻¹⁸ J.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#rydberg-izpeljava
besedilo: »$\Delta E = E_{n_2} - E_{n_1} = 2{,}179 \cdot 10^{-18}\,\mathrm{J}\,(1/n_1^2 - 1/n_2^2)$, in iz $\Delta E = hc/\lambda$ sledi $1/\lambda = \Delta E/(hc)$. Pri absorpciji je zveza enaka, le prehod gre z $n_1$ na $n_2$. Za $n_1 = 1$ in $n_2 \to \infty$ dobimo **ionizacijsko energijo** $2{,}179 \cdot 10^{-18}\,\mathrm{J}$ na atom.« -/
theorem rydberg_izpeljava : (∀ n₁ n₂ : ℕ, E n₂ - E n₁ = 2.179 * 10 ^ (-18 : ℤ) * (1 / (n₁ : ℝ) ^ 2 - 1 / (n₂ : ℝ) ^ 2)) ∧
    (∀ (n₁ n₂ : ℕ) lam, Foton n₂ n₁ lam → 1 / lam = (E n₂ - E n₁) / (h * c)) ∧
    Filter.Tendsto (fun n₂ : ℕ => E n₂ - E 1) Filter.atTop (nhds (2.179 * 10 ^ (-18 : ℤ))) := by
  refine ⟨fun n₁ n₂ => raz n₂ n₁, fun n₁ n₂ lam f => ?_, ?_⟩
  · have := f.poz; have := h0; have := c0
    rw [f.energija]; field_simp
  · have t : Filter.Tendsto (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) Filter.atTop (nhds 0) := by
      simpa using (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).pow 2
    have := (t.const_sub 1).const_mul E0
    simp only [sub_zero, mul_one] at this
    refine this.congr fun n => ?_
    rw [raz]; norm_num

example := rydberg_izpeljava.2.1 2 3 _ (fot_je (by norm_num) (by norm_num))

/-- Povzetek: energije vodika so negativne, z n naraščajo proti 0 in so torej ločene vrednosti.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#energije-povzetek
besedilo: »Energija elektrona je kvantizirana; za H je $E_n = -2{,}179 \cdot 10^{-18}\,\mathrm{J}/n^2$, foton ima $\Delta E = hc/\lambda$.« -/
theorem energije_povzetek : (∀ n : ℕ, E n = -(2.179 * 10 ^ (-18 : ℤ)) / (n : ℝ) ^ 2) ∧ (∀ n₁ n₂ : ℕ, 1 ≤ n₁ → n₁ < n₂ → E n₁ < E n₂ ∧ E n₂ < 0) ∧
    ∀ (n₁ n₂ : ℕ) lam, Foton n₂ n₁ lam → E n₂ - E n₁ = h * c / lam := by
  refine ⟨fun n => rfl, fun n₁ n₂ h1 h2 => ⟨by linarith [raz_poz h1 h2], ?_⟩, fun _ _ _ f => f.energija⟩
  have : (0 : ℝ) < n₂ := by exact_mod_cast (Nat.zero_lt_of_lt h2)
  unfold E; rw [neg_div]; have := E0p; exact neg_lt_zero.2 (by positivity)

example := energije_povzetek.2.1 1 2 (by norm_num) (by norm_num)
example := energije_povzetek.2.2 2 3 _ (fot_je (by norm_num) (by norm_num))

/-! ## Kvantna števila -/

/-- Točka 5: podlupina z danim l ima 2l + 1 vrednosti m_l (s 1, p 3, d 5, f 7); lupina n ima n² orbital in največ 2n² elektronov.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#podlupine
besedilo: »Podlupina z danim $l$ ima $2l + 1$ orbital: ena $s$, tri $p$, pet $d$, sedem $f$. Lupina z glavnim kvantnim številom $n$ ima $n^2$ orbital in največ $2n^2$ elektronov.« -/
theorem podlupine : (∀ l, (ml l).card = 2 * l + 1) ∧ (ml 0).card = 1 ∧ (ml 1).card = 3 ∧ (ml 2).card = 5 ∧ (ml 3).card = 7 ∧
    ∀ n, 1 ≤ n → (orbitale n).card = n ^ 2 ∧ Najvec (fun q => q.1 = n) (2 * n ^ 2) := by
  refine ⟨card_ml, ?_, ?_, ?_, ?_, fun n hn => ⟨card_orbitale n, lupina_max hn⟩⟩ <;> rw [card_ml]

example := podlupine.2.2.2.2.2 3 (by norm_num)

/-- Dokaz: vsota po l = 0, …, n − 1 in Paulijevo načelo.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#lupina-dokaz
besedilo: »Orbitalo določa trojica $(n, l, m_l)$. Pri danem $l$ je $m_l \in \{-l, \dots, +l\}$, to je $2l + 1$ vrednosti. Pri danem $n$ je $l = 0, \dots, n-1$, zato je orbital $\sum_{l=0}^{n-1}(2l+1) = 2 \cdot \dfrac{(n-1)n}{2} + n = n^2$. Po Paulijevem načelu (razdelek 7) sta v vsaki orbitali največ dva elektrona, torej $2n^2$.« -/
theorem lupina_dokaz {n : ℕ} (hn : 1 ≤ n) : (∀ l, (ml l).card = 2 * l + 1) ∧ (orbitale n).card = ∑ l ∈ Finset.range n, (2 * l + 1) ∧
    ∑ l ∈ Finset.range n, (2 * l + 1) = 2 * ((n - 1) * n / 2) + n ∧ 2 * ((n - 1) * n / 2) + n = n ^ 2 ∧
    (∀ (l : ℕ) (m : ℤ), l < n → m ∈ ml l → Najvec (fun q => q.1 = n ∧ q.2.1 = l ∧ q.2.2.1 = m) 2) ∧ Najvec (fun q => q.1 = n) (2 * n ^ 2) := by
  have e : 2 * ((n - 1) * n / 2) + n = n ^ 2 := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [Nat.add_sub_cancel, Nat.two_mul_div_two_of_even (Nat.even_mul_succ_self k)]; ring
  exact ⟨card_ml, by rw [card_orbitale, vsota_lihih], by rw [vsota_lihih, e], e, fun l m hl hm => orbitala_max hl ((mem_ml l m).1 hm), lupina_max hn⟩

example := lupina_dokaz (n := 3) (by norm_num)
example := (lupina_dokaz (n := 3) (by norm_num)).2.2.2.2.1 2 1 (by norm_num) (by decide)

/-- Premisli: lupina n = 4.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#lupina-stiri
besedilo: »$l$ je $0$, $1$, $2$ ali $3$ (podlupine $4s$, $4p$, $4d$, $4f$), torej $1 + 3 + 5 + 7 = 16 = 4^2$ orbital in največ $2 \cdot 16 = 32$ elektronov.« -/
theorem lupina_stiri : (∀ q : Kv, Dov q → q.1 = 4 → q.2.1 ∈ [0, 1, 2, 3]) ∧ (orbitale 4).card = 1 + 3 + 5 + 7 ∧ 1 + 3 + 5 + 7 = 16 ∧ 16 = 4 ^ 2 ∧
    2 * 16 = 32 ∧ Najvec (fun q => q.1 = 4) 32 := by
  refine ⟨fun q hq h4 => ?_, by decide, rfl, rfl, rfl, lupina_max (n := 4) (by norm_num)⟩
  have := hq.2.1; rw [h4] at this
  simp only [List.mem_cons, List.not_mem_nil, or_false]; omega

example := lupina_stiri.1 (4, 2, 0, 1 / 2) (by decide +kernel) rfl

/-- Točka 6: če je vseh vozlov n − 1 in kotnih l (podatek lekcije), je radialnih n − l − 1; 2s ima enega, 3p enega radialnega in enega kotnega.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#vozli
besedilo: »od tega je $l$ kotnih in $n - l - 1$ radialnih. Orbitala $2s$ ima en radialni vozel, $3p$ en radialni in en kotni.« -/
theorem vozli : (∀ n l k r : ℕ, l < n → k = l → k + r = n - 1 → r = n - l - 1) ∧ 2 - 0 - 1 = 1 ∧ 3 - 1 - 1 = 1 := by
  refine ⟨fun n l k r _ _ _ => by omega, rfl, rfl⟩

example := vozli.1 3 1 1 1 (by norm_num) rfl rfl

/-- Točka 7, posledica Paulijevega načela: v orbitali sta največ dva elektrona; dva različna imata nasprotna spina.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#pauli
besedilo: »elektroni v isti orbitali imajo enake $n$, $l$, $m_l$, razlikujejo se lahko le v $m_s$, ki ima dve vrednosti; v eni orbitali sta torej največ dva elektrona, in to z nasprotnima spinoma.« -/
theorem pauli {n l : ℕ} {m : ℤ} (hl : l < n) (hm : -(l : ℤ) ≤ m ∧ m ≤ l) : Najvec (fun q => q.1 = n ∧ q.2.1 = l ∧ q.2.2.1 = m) 2 ∧
    ∀ s s' : ℚ, Dov (n, l, m, s) → Dov (n, l, m, s') → (n, l, m, s) ≠ (n, l, m, s') → s' = -s := by
  refine ⟨orbitala_max hl hm, fun s s' a b ne => ?_⟩
  have ne' : s ≠ s' := fun e => ne (by rw [e])
  rcases a.2.2.2 with a | a <;> rcases b.2.2.2 with b | b <;> simp only at a b <;> subst a b
  · exact absurd rfl ne'
  · norm_num
  · norm_num
  · exact absurd rfl ne'

example := pauli (n := 3) (l := 2) (m := 1) (by norm_num) (by norm_num)
example := (pauli (n := 3) (l := 2) (m := 1) (by norm_num) (by norm_num)).2 (1 / 2) (-1 / 2) (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Primer 2, obrazec: pogoji za l in m_l, število orbital in elektronov.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-obrazec
besedilo: »$l = 0, \dots, n-1$; $\quad m_l = -l, \dots, +l$ ($2l + 1$ vrednosti); $\quad$ število orbital $n^2$, največ $2n^2$ elektronov« -/
theorem primer2_obrazec {n : ℕ} (hn : 1 ≤ n) : (∀ l m, (⟨l, m⟩ : (_ : ℕ) × ℤ) ∈ orbitale n ↔ l ≤ n - 1 ∧ -(l : ℤ) ≤ m ∧ m ≤ l) ∧
    (∀ l, (ml l).card = 2 * l + 1) ∧ (orbitale n).card = n ^ 2 ∧ Najvec (fun q => q.1 = n) (2 * n ^ 2) := by
  refine ⟨fun l m => ?_, card_ml, card_orbitale n, lupina_max hn⟩
  rw [orbitale, Finset.mem_sigma, Finset.mem_range, mem_ml]
  exact and_congr (by simp only; omega) Iff.rfl

example := primer2_obrazec (n := 3) (by norm_num)

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-l
besedilo: »je lahko $0$, $1$ ali $2$ (podlupine $3s$, $3p$, $3d$).« -/
theorem primer2_l (l : ℕ) : (∃ m s, Dov (3, l, m, s)) ↔ l = 0 ∨ l = 1 ∨ l = 2 := by
  constructor
  · rintro ⟨m, s, h⟩; have := h.2.1; simp only at this; omega
  · intro h; exact ⟨0, 1 / 2, by norm_num, by simp only; omega, ⟨by simp only; omega, by simp only; omega⟩, Or.inl rfl⟩

/-- Primer 2, korak 2: vse vrednosti m_l za l = 0, 1, 2.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-ml
besedilo: »Za $l = 0$: $m_l = 0$ (ena orbitala). Za $l = 1$: $m_l = -1, 0, +1$ (tri orbitale). Za $l = 2$: $m_l = -2, -1, 0, +1, +2$ (pet orbital).« -/
theorem primer2_ml : ml 0 = {0} ∧ ml 1 = {-1, 0, 1} ∧ ml 2 = {-2, -1, 0, 1, 2} ∧ (ml 0).card = 1 ∧ (ml 1).card = 3 ∧ (ml 2).card = 5 := by decide

/-- Primer 2, korak 3.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-orbitale
besedilo: »Število orbital: $1 + 3 + 5 = 9 = 3^2$.« -/
theorem primer2_orbitale : (orbitale 3).card = (ml 0).card + (ml 1).card + (ml 2).card ∧ (orbitale 3).card = 1 + 3 + 5 ∧ 1 + 3 + 5 = 9 ∧ 9 = 3 ^ 2 := by
  decide

/-- Primer 2, korak 4.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-elektroni
besedilo: »Elektronov je največ $2 \cdot 9 = 18 = 2 \cdot 3^2$.« -/
theorem primer2_elektroni : Najvec (fun q => q.1 = 3) (2 * 9) ∧ 2 * 9 = 18 ∧ 18 = 2 * 3 ^ 2 := ⟨lupina_max (n := 3) (by norm_num), rfl, rfl⟩

/-- Primer 2, korak 5: pri vsakem n in m_s.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-meja
besedilo: »Pri $l = 2$ je $|m_l| \le 2$, zato $m_l = -3$ ni dovoljen.« -/
theorem primer2_meja : (∀ n m s, Dov (n, 2, m, s) → |m| ≤ 2) ∧ ∀ n s, ¬ Dov (n, 2, -3, s) := by
  refine ⟨fun n m s h => abs_le.2 h.2.2.1, fun n s h => ?_⟩
  have := h.2.2.1.1; norm_num at this

example := primer2_meja.1 3 1 (1 / 2) (by decide +kernel)

/-- Primer 2, odgovor.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer2-odgovor
besedilo: »Odgovor: lupina $n = 3$ ima podlupine $3s$, $3p$ in $3d$ z devetimi orbitalami in prostorom za $18$ elektronov; kombinacija $(3, 2, -3, +\tfrac12)$ ni dovoljena.« -/
theorem primer2_odgovor : (∀ l, l ∈ Finset.range 3 ↔ l = 0 ∨ l = 1 ∨ l = 2) ∧ (orbitale 3).card = 9 ∧ Najvec (fun q => q.1 = 3) 18 ∧
    ¬ Dov (3, 2, -3, 1 / 2) := by
  refine ⟨fun l => by rw [Finset.mem_range]; omega, by decide, lupina_max (n := 3) (by norm_num), primer2_meja.2 3 _⟩

/-- Pogoste napake: ni orbital 2d in 1p, spinsko število ni ±1.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#meje-stevil
besedilo: »$l$ je največ $n - 1$ (ni orbitale $2d$ ali $1p$), $m_l$ pa je med $-l$ in $+l$. Spinsko število ni $\pm 1$, ampak $\pm\tfrac12$.« -/
theorem meje_stevil : (∀ n l m s, Dov (n, l, m, s) → l ≤ n - 1 ∧ -(l : ℤ) ≤ m ∧ m ≤ l) ∧ (∀ m s, ¬ Dov (2, 2, m, s)) ∧ (∀ m s, ¬ Dov (1, 1, m, s)) ∧
    ∀ n l m, ¬ Dov (n, l, m, 1) ∧ ¬ Dov (n, l, m, -1) := by
  refine ⟨fun n l m s h => ⟨h.2.1, h.2.2.1⟩, fun m s h => ?_, fun m s h => ?_, fun n l m => ⟨fun h => ?_, fun h => ?_⟩⟩
  · have := h.2.1; norm_num at this
  · have := h.2.1; norm_num at this
  · have := h.2.2.2; norm_num at this
  · have := h.2.2.2; norm_num at this

example := meje_stevil.1 3 2 1 (1 / 2) (by decide +kernel)

/-- Pogoste napake: število orbital in elektronov v podlupinah d in f (v lupini, ki ju ima).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#d-in-f
besedilo: »Podlupina $d$ ima $5$ orbital in največ $10$ elektronov, podlupina $f$ $7$ orbital in $14$ elektronov.« -/
theorem d_in_f : (ml 2).card = 5 ∧ (ml 3).card = 7 ∧ ∀ n, (2 < n → Najvec (fun q => q.1 = n ∧ q.2.1 = 2) 10) ∧
    (3 < n → Najvec (fun q => q.1 = n ∧ q.2.1 = 3) 14) := ⟨by decide, by decide, fun _ => ⟨podlupina_max, podlupina_max⟩⟩

example := (d_in_f.2.2 4).1 (by norm_num)
example := (d_in_f.2.2 4).2 (by norm_num)

/-- Povzetek: pogoji za kvantna števila in kapaciteti podlupine in lupine.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kvantna-povzetek
besedilo: »Kvantna števila: $n \ge 1$, $0 \le l \le n-1$, $-l \le m_l \le l$, $m_s = \pm\tfrac12$; podlupina ima $2l + 1$ orbital, lupina $n^2$ orbital in $2n^2$ elektronov.« -/
theorem kvantna_povzetek : (∀ n l m s, Dov (n, l, m, s) ↔ 1 ≤ n ∧ l ≤ n - 1 ∧ (-(l : ℤ) ≤ m ∧ m ≤ l) ∧ (s = 1 / 2 ∨ s = -1 / 2)) ∧
    (∀ l, (ml l).card = 2 * l + 1) ∧ (∀ n, (orbitale n).card = n ^ 2) ∧ ∀ n, 1 ≤ n → Najvec (fun q => q.1 = n) (2 * n ^ 2) :=
  ⟨fun _ _ _ _ => Iff.rfl, card_ml, card_orbitale, fun _ => lupina_max⟩

example := kvantna_povzetek.2.2.2 5 (by norm_num)

/-! ## Vrstni red, konfiguracije in ioni -/

/-- Točka 7: seznam 1s, …, 6p je urejen po pravilu n + l in vsebuje vsako dovoljeno podlupino, ki je po tem pravilu pred 6p.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#vrstni-red
besedilo: »$$1s < 2s < 2p < 3s < 3p < 4s < 3d < 4p < 5s < 4d < 5p < 6s < 4f < 5d < 6p$$« -/
theorem vrstni_red : red.Pairwise Prej ∧ ∀ n l : ℕ, l < n → ((n, l) ∈ red ↔ (n, l) = (6, 1) ∨ Prej (n, l) (6, 1)) := by
  refine ⟨by decide, fun n l h => ?_⟩
  by_cases k : n < 8
  · interval_cases n <;> interval_cases l <;> decide
  · constructor
    · intro m
      have : ∀ x ∈ red, x.1 < 8 := by decide
      exact absurd (this _ m) k
    · rintro (e | e | e)
      · simp only [Prod.mk.injEq] at e; omega
      · simp only at e; omega
      · simp only at e; omega

example := vrstni_red.2 4 1 (by norm_num)

/-- Premisli: ogljik (6 elektronov) ima dva nesparjena elektrona.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#ogljik
besedilo: »Ogljik ima zato $2$ nesparjena elektrona.« -/
theorem ogljik : osnovno 6 = [(1, 0, 2), (2, 0, 2), (2, 1, 2)] ∧ nesparjeni (osnovno 6) = 2 := by decide +kernel

/-- Točka 8: kisik in železo (3d⁶ in 4s² nad argonom).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#zapis
besedilo: »Za kisik iz uvodnega primera ($Z = 8$): $1s^2\,2s^2\,2p^4$. Okrajšano zapišemo jedro kot konfiguracijo prejšnjega žlahtnega plina: železo je $[\mathrm{Ar}]\,3d^6\,4s^2$.« -/
theorem zapis : osnovno 8 = [(1, 0, 2), (2, 0, 2), (2, 1, 4)] ∧ osnovno 26 = osnovno 18 ++ [(4, 0, 2), (3, 2, 6)] ∧ elektroni (osnovno 18) = 18 := by decide

/-- Točka 9: Fe²⁺ po oddaji dveh elektronov je [Ar] 3d⁶ (ne 3d⁴ 4s²); Cl⁻ z 18 elektroni je [Ne] 3s² 3p⁶, enako kot argon.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#ioni
besedilo: »$\mathrm{Fe^{2+}}$ je $[\mathrm{Ar}]\,3d^6$, ne $[\mathrm{Ar}]\,3d^4\,4s^2$. Pri anionih elektrone dodajamo v najnižjo še ne polno podlupino: $\mathrm{Cl^-}$ je $[\mathrm{Ne}]\,3s^2\,3p^6$, izoelektronski z argonom.« -/
theorem ioni : odvzemi (osnovno 26) 2 = osnovno 18 ++ [(3, 2, 6)] ∧ odvzemi (osnovno 26) 2 ≠ osnovno 18 ++ [(4, 0, 2), (3, 2, 4)] ∧
    osnovno (17 + 1) = osnovno 10 ++ [(3, 0, 2), (3, 1, 6)] ∧ osnovno (17 + 1) = osnovno 18 := by decide

/-- Primer 1, obrazec: prvih pet podlupin po pravilu n + l; vsaka orbitala sprejme največ dva elektrona, zato podlupina s 2 in p 6.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer1-obrazec
besedilo: »$1s < 2s < 2p < 3s < 3p$, Paulijevo načelo (največ $2$ elektrona v orbitali)« -/
theorem primer1_obrazec : [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1)] = red.take 5 ∧ (red.take 5).Pairwise Prej ∧ (∀ n l : ℕ, ∀ m : ℤ, l < n → m ∈ ml l →
    Najvec (fun q => q.1 = n ∧ q.2.1 = l ∧ q.2.2.1 = m) 2) ∧ kap 0 = 2 ∧ kap 1 = 6 :=
  ⟨by decide, by decide, fun l _ m hl hm => orbitala_max hl ((mem_ml _ m).1 hm), by decide, by decide⟩

example := primer1_obrazec.2.2.1 3 1 0 (by norm_num) (by decide)

/-- Primer 1, korak 1: zaporedne skupne vsote 2, 4, 10, 12, 16.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer1-polnjenje
besedilo: »Razporejamo $16$ elektronov od najnižje energije navzgor, podlupino $s$ napolnimo z $2$, $p$ s $6$ elektroni (Paulijevo načelo): $1s^2$ ($2$), $2s^2$ ($4$), $2p^6$ ($10$), $3s^2$ ($12$), $3p^4$ ($16$).« -/
theorem primer1_polnjenje : osnovno 16 = [(1, 0, 2), (2, 0, 2), (2, 1, 6), (3, 0, 2), (3, 1, 4)] ∧ elektroni (osnovno 16) = 16 ∧
    (List.range 6).map (fun i => elektroni ((osnovno 16).take i)) = [0, 2, 4, 10, 12, 16] := by decide

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer1-konfiguracija
besedilo: »Konfiguracija: $1s^2\,2s^2\,2p^6\,3s^2\,3p^4$ oziroma $[\mathrm{Ne}]\,3s^2\,3p^4$.« -/
theorem primer1_konfiguracija : osnovno 16 = [(1, 0, 2), (2, 0, 2), (2, 1, 6), (3, 0, 2), (3, 1, 4)] ∧
    osnovno 16 = osnovno 10 ++ [(3, 0, 2), (3, 1, 4)] := by decide

/-- Primer 1, korak 3: 4 elektroni v treh orbitalah; pri največjem številu nesparjenih (2) je natanko ena orbitala polna in dve z enim elektronom.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer1-hund
besedilo: »Po Hundovem pravilu prvi trije elektroni $3p$ zasedejo vsak svojo orbitalo, četrti se pari s prvim: $3p\ [\uparrow\downarrow][\uparrow\ ][\uparrow\ ]$.« -/
theorem primer1_hund : nesp 3 4 = 2 ∧ ∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 4 → (Finset.univ.filter fun i => f i = 1).card = nesp 3 4 →
    (Finset.univ.filter fun i => f i = 2).card = 1 ∧ (Finset.univ.filter fun i => f i = 0).card = 0 := by decide +kernel

example := primer1_hund.2 (![2, 1, 1]) (by decide) (by decide +kernel)

/-- Primer 1, korak 4 (paramagneten = ima nesparjene elektrone).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer1-nesparjena
besedilo: »Nesparjena sta $2$ elektrona, zato je atom paramagneten.« -/
theorem primer1_nesparjena : nesparjeni (osnovno 16) = 2 ∧ 0 < nesparjeni (osnovno 16) := by decide +kernel

/-- Primer 1, odgovor: v zunanji lupini n = 3 je 2 + 4 = 6 elektronov.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer1-odgovor
besedilo: »Odgovor: žveplo ima konfiguracijo $[\mathrm{Ne}]\,3s^2\,3p^4$, šest valenčnih elektronov, od tega dva nesparjena; atom je paramagneten.« -/
theorem primer1_odgovor : osnovno 16 = osnovno 10 ++ [(3, 0, 2), (3, 1, 4)] ∧ zunanja (osnovno 16) = 3 ∧ valencni (osnovno 16) = 6 ∧
    nesparjeni (osnovno 16) = 2 := by decide +kernel

/-- Primer 3, obrazec: 3p, 4s, 3d po vrsti; podlupina 3d ima 5 orbital; prva dva elektrona železa odideta iz 4s.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-obrazec
besedilo: »$\dots\,3p < 4s < 3d$. Kationi prehodnih kovin najprej oddajo elektrone $4s$. Hundovo pravilo za $5$ orbital $3d$« -/
theorem primer3_obrazec : Prej (3, 1) (4, 0) ∧ Prej (4, 0) (3, 2) ∧ (red.drop 4).take 3 = [(3, 1), (4, 0), (3, 2)] ∧ (ml 2).card = 5 ∧
    odvzemi (osnovno 18 ++ [(4, 0, 2), (3, 2, 6)]) 2 = osnovno 18 ++ [(3, 2, 6)] := by decide

/-- Primer 3, korak 1: nevtralni atom ima Z elektronov, ion 3+ tri manj; 18 + 5 elektronov ima natanko pri Z = 26.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-element
besedilo: »Ion ima $18 + 5 = 23$ elektronov; ker ima naboj $3+$, ima atom $23 + 3 = 26$ elektronov, torej $Z = 26$: M je **železo**.« -/
theorem primer3_element {Z : ℕ} (hZ : 3 ≤ Z) : 18 + 5 = 23 ∧ elektroni (osnovno 18 ++ [(3, 2, 5)]) = 23 ∧ 23 + 3 = 26 ∧
    (Z - 3 = elektroni (osnovno 18 ++ [(3, 2, 5)]) ↔ Z = 26) := by
  have e : elektroni (osnovno 18 ++ [(3, 2, 5)]) = 23 := by decide
  rw [e]; omega

example := primer3_element (Z := 26) (by norm_num)

/-- Primer 3, korak 2.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-atom
besedilo: »Atom: $1s^2\,2s^2\,2p^6\,3s^2\,3p^6\,4s^2\,3d^6$, okrajšano $[\mathrm{Ar}]\,3d^6\,4s^2$ ($18 + 2 + 6 = 26$)« -/
theorem primer3_atom : osnovno 26 = [(1, 0, 2), (2, 0, 2), (2, 1, 6), (3, 0, 2), (3, 1, 6), (4, 0, 2), (3, 2, 6)] ∧
    osnovno 26 = osnovno 18 ++ [(4, 0, 2), (3, 2, 6)] ∧ 18 + 2 + 6 = 26 ∧ elektroni (osnovno 26) = 26 := by decide

/-- Primer 3, korak 3.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-dva
besedilo: »odvzamemo oba elektrona $4s$, ker je pri prehodnih kovinah $4s$ nad $3d$ in se izprazni prva: $[\mathrm{Ar}]\,3d^6$.« -/
theorem primer3_dva : odvzemi (osnovno 26) 1 = osnovno 18 ++ [(4, 0, 1), (3, 2, 6)] ∧ odvzemi (osnovno 26) 2 = osnovno 18 ++ [(3, 2, 6)] := by decide

/-- Primer 3, korak 4.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-tri
besedilo: »$\mathrm{Fe^{3+}}$: odvzamemo še en elektron $3d$: $[\mathrm{Ar}]\,3d^5$, kar se ujema s podatkom.« -/
theorem primer3_tri : odvzemi (osnovno 26) 3 = osnovno 18 ++ [(3, 2, 5)] ∧ odvzemi (osnovno 26) 3 = odvzemi (odvzemi (osnovno 26) 2) 1 := by decide

/-- Primer 3, korak 5: pri d⁶ je ena orbitala polna in štiri z enim elektronom, pri d⁵ vseh pet z enim.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-nesparjeni
besedilo: »Nesparjeni elektroni ($3d$ ima $5$ orbital): pri $d^6$ je zasedenost $[\uparrow\downarrow][\uparrow][\uparrow][\uparrow][\uparrow]$, torej $4$ nesparjeni (pri Fe in $\mathrm{Fe^{2+}}$); pri $d^5$ je vsaka orbitala zasedena z enim elektronom, torej $5$ nesparjenih.« -/
theorem primer3_nesparjeni : (ml 2).card = 5 ∧ nesp 5 6 = 4 ∧ nesp 5 5 = 5 ∧ nesparjeni (osnovno 26) = 4 ∧ nesparjeni (odvzemi (osnovno 26) 2) = 4 ∧
    nesparjeni (odvzemi (osnovno 26) 3) = 5 ∧ ∀ f : Fin 5 → Fin 3, ∑ i, (f i : ℕ) = 6 → (Finset.univ.filter fun i => f i = 1).card = 4 →
      (Finset.univ.filter fun i => f i = 2).card = 1 := by decide +kernel

example := primer3_nesparjeni.2.2.2.2.2.2 (![2, 1, 1, 1, 1]) (by decide) (by decide)

/-- Primer 3, korak 6: dovoljene vrednosti m_l za 3d; soelektron v isti orbitali ima nasprotni spin, npr. (3, 2, 2, −1/2) ob (3, 2, 2, 1/2).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-stevila
besedilo: »$n = 3$, $l = 2$, $m_l$ je ena od vrednosti $-2, \dots, +2$ (npr. $+2$, odvisno od tega, v katero orbitalo zapišemo par), $m_s$ pa je nasproten spinu ostalih petih, npr. $(3, 2, +2, -\tfrac12)$.« -/
theorem primer3_stevila : (∀ m : ℤ, Dov (3, 2, m, 1 / 2) ↔ -2 ≤ m ∧ m ≤ 2) ∧ Dov (3, 2, 2, -1 / 2) ∧
    ∀ (m : ℤ) (s : ℚ), Dov (3, 2, m, s) → (3, 2, m, s) ≠ ((3, 2, m, 1 / 2) : Kv) → s = -1 / 2 := by
  refine ⟨fun m => ⟨fun h => h.2.2.1, fun h => ⟨by norm_num, by norm_num, h, Or.inl rfl⟩⟩, by decide +kernel, fun m s h ne => ?_⟩
  exact h.2.2.2.resolve_left fun e => ne (by simp only at e; rw [e])

example := primer3_stevila.2.2 2 (-1 / 2) (by decide +kernel) (by decide +kernel)

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer3-odgovor
besedilo: »Fe $[\mathrm{Ar}]\,3d^6\,4s^2$ ($4$ nesparjeni), $\mathrm{Fe^{2+}}$ $[\mathrm{Ar}]\,3d^6$ ($4$), $\mathrm{Fe^{3+}}$ $[\mathrm{Ar}]\,3d^5$ ($5$); odcepi se elektron npr. $(3, 2, +2, -\tfrac12)$« -/
theorem primer3_odgovor : (osnovno 26 = osnovno 18 ++ [(4, 0, 2), (3, 2, 6)] ∧ nesparjeni (osnovno 26) = 4) ∧
    (odvzemi (osnovno 26) 2 = osnovno 18 ++ [(3, 2, 6)] ∧ nesparjeni (odvzemi (osnovno 26) 2) = 4) ∧
    (odvzemi (osnovno 26) 3 = osnovno 18 ++ [(3, 2, 5)] ∧ nesparjeni (odvzemi (osnovno 26) 3) = 5) ∧ Dov (3, 2, 2, -1 / 2) := by decide +kernel

/-- Primer 4, obrazec: 3d, 4p, 5s, 4d po pravilu n + l; do 4p je prostora za 36 elektronov.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer4-obrazec
besedilo: »$\dots\,3d < 4p < 5s < 4d$ (pravilo $n + l$); kripton ima $36$ elektronov« -/
theorem primer4_obrazec : [(3, 2), (4, 1), (5, 0), (4, 2)].Pairwise Prej ∧ (red.drop 6).take 4 = [(3, 2), (4, 1), (5, 0), (4, 2)] ∧
    ((red.take 8).map fun x => kap x.2).sum = 36 := by decide

/-- Primer 4, korak 1.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer4-kripton
besedilo: »Do kriptona ($[\mathrm{Kr}] = 1s^2 \dots 4p^6$) je razporejenih $36$ elektronov, ostaneta $38 - 36 = 2$.« -/
theorem primer4_kripton : elektroni (osnovno 36) = 36 ∧ (osnovno 36).getLast? = some (4, 1, 6) ∧ 38 - 36 = 2 := by decide

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer4-stroncij
besedilo: »Za $4p$ pride na vrsto $5s$, ker ima $n + l = 5$, podlupina $4d$ pa $n + l = 6$: atom je $[\mathrm{Kr}]\,5s^2$.« -/
theorem primer4_stroncij : 5 + 0 = 5 ∧ 4 + 2 = 6 ∧ Prej (5, 0) (4, 2) ∧ osnovno 38 = osnovno 36 ++ [(5, 0, 2)] := by decide

/-- Premisli po Primeru 4: atom nima nesparjenih elektronov, ion je kripton.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#primer4-ion
besedilo: »zato atom nima nesparjenih elektronov (je diamagneten). Pri nastanku iona $\mathrm{Sr^{2+}}$ atom odda prav ta dva zunanja elektrona, zato je ion $[\mathrm{Kr}]$, izoelektronski s kriptonom« -/
theorem primer4_ion : nesp 1 2 = 0 ∧ nesparjeni (osnovno 38) = 0 ∧ odvzemi (osnovno 38) 2 = osnovno 36 := by decide +kernel

/-- Pogoste napake: polnjenje da 4s pred 3d (20. elektron je v 4s, 21. v 3d), ionizacija železa najprej izprazni 4s.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#fe-ion
besedilo: »$\mathrm{Fe^{2+}}$ ni $[\mathrm{Ar}]\,3d^4\,4s^2$. Orbitala $4s$ se zapolni pred $3d$, pri ionizaciji pa se tudi prva izprazni.« -/
theorem fe_ion : odvzemi (osnovno 26) 2 ≠ osnovno 18 ++ [(4, 0, 2), (3, 2, 4)] ∧ osnovno 20 = osnovno 18 ++ [(4, 0, 2)] ∧
    osnovno 21 = osnovno 18 ++ [(4, 0, 2), (3, 2, 1)] ∧ odvzemi (osnovno 26) 2 = osnovno 18 ++ [(3, 2, 6)] := by decide

/-- Pogoste napake: pri 2p³ razporeditev s parom ima en nesparjen elektron, največ (3) jih je samo, če je v vsaki orbitali eden.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#dusik
besedilo: »Za dušik $2p^3$ ni $[\uparrow\downarrow][\uparrow][\ ]$, ampak $[\uparrow][\uparrow][\uparrow]$ s tremi nesparjenimi elektroni.« -/
theorem dusik : osnovno 7 = [(1, 0, 2), (2, 0, 2), (2, 1, 3)] ∧ (Finset.univ.filter fun i => (![2, 1, 0] : Fin 3 → Fin 3) i = 1).card = 1 ∧ nesp 3 3 = 3 ∧
    ∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 3 → ((Finset.univ.filter fun i => f i = 1).card = nesp 3 3 ↔ f = ![1, 1, 1]) := by decide +kernel

example := dusik.2.2.2 (![1, 1, 1]) (by decide)

/-- Povzetek: Cr in Cu imata (podatek lekcije) 3d⁵ 4s¹ in 3d¹⁰ 4s¹: število elektronov je pravo (24 in 29), pravilo n + l pa bi dalo 4s² 3d⁴ in 4s² 3d⁹.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#cr-cu
besedilo: »izjemi Cr $3d^5\,4s^1$ in Cu $3d^{10}\,4s^1$.« -/
theorem cr_cu : elektroni (osnovno 18 ++ [(3, 2, 5), (4, 0, 1)]) = 24 ∧ osnovno 24 = osnovno 18 ++ [(4, 0, 2), (3, 2, 4)] ∧
    elektroni (osnovno 18 ++ [(3, 2, 10), (4, 0, 1)]) = 29 ∧ osnovno 29 = osnovno 18 ++ [(4, 0, 2), (3, 2, 9)] := by decide

/-! ## Naloga 1: vodikov atom -/

/-- pomozno -/
theorem hc_je : h * c = 1.9864748 * 10 ^ (-25 : ℤ) := by unfold h c; norm_num
/-- pomozno -/
theorem lam_je {n₂ n₁ : ℕ} {lam : ℝ} (h1 : 1 ≤ n₁) (h2 : n₁ < n₂) (f : Foton n₂ n₁ lam) :
    lam = 1.9864748 / 2.179 * 10 ^ (-7 : ℤ) / (1 / (n₁ : ℝ) ^ 2 - 1 / (n₂ : ℝ) ^ 2) := by
  have a : (0 : ℝ) < n₁ := by exact_mod_cast h1
  have b : (n₁ : ℝ) < n₂ := by exact_mod_cast h2
  have p : 0 < 1 / (n₁ : ℝ) ^ 2 - 1 / (n₂ : ℝ) ^ 2 := sub_pos.2 (one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_left₀ b a.le two_ne_zero))
  rw [(fot_iff h1 h2).1 f, hc_je, raz, E0, div_mul_eq_div_div]; congr 1; norm_num

/-- Korak 1: energija fotona z λ = 97,25 nm.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-foton
besedilo: »Energija fotona: $\Delta E = hc/\lambda = 6{,}626 \cdot 10^{-34} \cdot 2{,}998 \cdot 10^8/(97{,}25 \cdot 10^{-9})\,\mathrm{J} = 2{,}043 \cdot 10^{-18}\,\mathrm{J}$.« -/
theorem naloga1_foton : h * c / (97.25 * 10 ^ (-9 : ℤ)) = 6.626 * 10 ^ (-34 : ℤ) * 2.998 * 10 ^ 8 / (97.25 * 10 ^ (-9 : ℤ)) ∧
    |h * c / (97.25 * 10 ^ (-9 : ℤ)) - 2.043 * 10 ^ (-18 : ℤ)| < 0.0005 * 10 ^ (-18 : ℤ) := by
  unfold h c; refine ⟨by ring, ?_⟩
  rw [abs_lt]; norm_num

/-- Korak 2: 1/n² ≈ 0,062; med vsemi nivoji se energija prehoda z n = 1 na štiri mesta ujema z energijo fotona le pri n = 4.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-nivo
besedilo: »Iz $\Delta E = 2{,}179 \cdot 10^{-18}\,\mathrm{J}\,(1 - 1/n^2)$: $1/n^2 = 1 - 2{,}043/2{,}179 = 0{,}062$, $n^2 \approx 16$, torej $n = 4$.« -/
theorem naloga1_nivo : |(1 - 2.043 / 2.179 : ℝ) - 0.062| < 0.0005 ∧ |1 / (1 - 2.043 / 2.179 : ℝ) - 16| < 0.5 ∧
    ∀ n : ℕ, 1 ≤ n → (|(E n - E 1) - h * c / (97.25 * 10 ^ (-9 : ℤ))| < 0.0005 * 10 ^ (-18 : ℤ) ↔ n = 4) := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, fun n hn => ⟨fun g => ?_, ?_⟩⟩
  · rw [raz, hc_je, E0, abs_lt] at g
    have p : (0 : ℝ) < n := by exact_mod_cast hn
    rcases lt_trichotomy n 4 with k | k | k
    · have q : (n : ℝ) ≤ 3 := by exact_mod_cast Nat.lt_succ_iff.1 k
      have : 1 / (3 : ℝ) ^ 2 ≤ 1 / (n : ℝ) ^ 2 := one_div_le_one_div_of_le (by positivity) (pow_le_pow_left₀ p.le q 2)
      norm_num at g this; linarith [g.1]
    · exact k
    · have q : (5 : ℝ) ≤ n := by exact_mod_cast k
      have : 1 / (n : ℝ) ^ 2 ≤ 1 / (5 : ℝ) ^ 2 := one_div_le_one_div_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) q 2)
      norm_num at g this; linarith [g.2]
  · rintro rfl
    rw [raz, hc_je, E0, abs_lt]; norm_num

example := naloga1_nivo.2.2 4 (by norm_num)

/-- Prehodi med nivoji 1, 2, 3, 4 z višjega (prvi) na nižjega (drugi). -/
def prehodi : Finset (ℕ × ℕ) := (Finset.Icc 1 4 ×ˢ Finset.Icc 1 4).filter fun x => x.2 < x.1

/-- Korak 3: šest prehodov, vsi z različnimi energijami (sorazmernimi z 1/n₁² − 1/n₂²), torej šest črt.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-crte
besedilo: »Z nivoja $4$ so mogoči prehodi med vsakim parom nivojev $1$–$4$: $\binom{4}{2} = 6$ črt ($4\to3$, $4\to2$, $4\to1$, $3\to2$, $3\to1$, $2\to1$).« -/
theorem naloga1_crte : prehodi = {(4, 3), (4, 2), (4, 1), (3, 2), (3, 1), (2, 1)} ∧ prehodi.card = Nat.choose 4 2 ∧ Nat.choose 4 2 = 6 ∧
    (∀ x : ℕ × ℕ, E x.1 - E x.2 = E0 * ((1 / (x.2 : ℚ) ^ 2 - 1 / (x.1 : ℚ) ^ 2 : ℚ) : ℝ)) ∧
    (prehodi.image fun x => (1 / (x.2 : ℚ) ^ 2 - 1 / (x.1 : ℚ) ^ 2 : ℚ)).card = 6 := by
  refine ⟨by decide, by decide, by decide, fun x => ?_, by decide +kernel⟩
  rw [raz]; push_cast; ring

/-- Korak 4: prehodi na n = 1 so pod 122 nm, 4 → 3 je pri 1875 nm; med 400 in 700 nm sta natanko prehoda na n = 2.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-vidni
besedilo: »Prehodi na $n = 1$ imajo $\Delta E \ge 1{,}634 \cdot 10^{-18}\,\mathrm{J}$ ($\lambda \le 122\,\mathrm{nm}$, ultravijolično), $4 \to 3$ pa $\lambda = 1875\,\mathrm{nm}$ (infrardeče); vidni sta le črti na $n = 2$.« -/
theorem naloga1_vidni : (∀ n : ℕ, 1 < n → ∀ lam, Foton n 1 lam → 1.634 * 10 ^ (-18 : ℤ) ≤ E n - E 1 ∧ lam ≤ 122 * 10 ^ (-9 : ℤ)) ∧
    (∀ lam, Foton 4 3 lam → |lam - 1875 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ)) ∧
    ∀ x ∈ prehodi, ∀ lam, Foton x.1 x.2 lam → (400 * 10 ^ (-9 : ℤ) ≤ lam ∧ lam ≤ 700 * 10 ^ (-9 : ℤ) ↔ x.2 = 2) := by
  refine ⟨fun n hn lam f => ?_, fun lam f => ?_, fun x hx lam f => ?_⟩
  · have q : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have k : 1 / (n : ℝ) ^ 2 ≤ 1 / (2 : ℝ) ^ 2 := one_div_le_one_div_of_le (by norm_num) (pow_le_pow_left₀ (by norm_num) q 2)
    have e : 1.634 * 10 ^ (-18 : ℤ) ≤ E n - E 1 := by rw [raz, E0]; norm_num at k ⊢; linarith
    refine ⟨e, ?_⟩
    rw [(fot_iff le_rfl hn).1 f, div_le_iff₀ (raz_poz le_rfl hn), hc_je]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left e (by positivity))
    norm_num
  · rw [lam_je (by norm_num) (by norm_num) f, abs_lt]; norm_num
  · rw [naloga1_crte.1] at hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> rw [lam_je (by norm_num) (by norm_num) f] <;> norm_num

example := naloga1_vidni.1 2 (by norm_num) _ (fot_je (by norm_num) (by norm_num))
example := naloga1_vidni.2.1 _ (fot_je (by norm_num) (by norm_num))
example := naloga1_vidni.2.2 (3, 2) (by decide) _ (fot_je (by norm_num) (by norm_num))

/-- Korak 5.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-modra
besedilo: »$4 \to 2$: $\Delta E = 2{,}179 \cdot 10^{-18}\,(\tfrac14 - \tfrac1{16})\,\mathrm{J} = 4{,}086 \cdot 10^{-19}\,\mathrm{J}$, $\lambda = 1{,}986 \cdot 10^{-25}/4{,}086 \cdot 10^{-19}\,\mathrm{m} = 486\,\mathrm{nm}$ (modrozelena).« -/
theorem naloga1_modra {lam : ℝ} (f : Foton 4 2 lam) : E 4 - E 2 = 2.179 * 10 ^ (-18 : ℤ) * (1 / 4 - 1 / 16) ∧
    |E 4 - E 2 - 4.086 * 10 ^ (-19 : ℤ)| < 0.0005 * 10 ^ (-19 : ℤ) ∧
    |1.986 * 10 ^ (-25 : ℤ) / (4.086 * 10 ^ (-19 : ℤ)) - 486 * 10 ^ (-9 : ℤ)| < (0.5 * 10 ^ (-9 : ℤ) : ℝ) ∧
    |lam - 486 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) := by
  rw [lam_je (by norm_num) (by norm_num) f, raz, E0]; simp only [abs_lt]; norm_num

example := naloga1_modra (fot_je (by norm_num) (by norm_num))

/-- Korak 6.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-rdeca
besedilo: »$3 \to 2$: $\Delta E = 3{,}026 \cdot 10^{-19}\,\mathrm{J}$, $\lambda = 656\,\mathrm{nm}$ (rdeča).« -/
theorem naloga1_rdeca {lam : ℝ} (f : Foton 3 2 lam) :
    |E 3 - E 2 - 3.026 * 10 ^ (-19 : ℤ)| < 0.0005 * 10 ^ (-19 : ℤ) ∧ |lam - 656 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) := by
  rw [lam_je (by norm_num) (by norm_num) f, raz, E0]; simp only [abs_lt]; norm_num

example := naloga1_rdeca (fot_je (by norm_num) (by norm_num))

/-- Največja valovna dolžina, katere foton ima vsaj energijo −E₄.
pomozno -/
theorem ion4 : IsGreatest {lam : ℝ | 0 < lam ∧ 0 - E 4 ≤ h * c / lam} (h * c / (0 - E 4)) ∧
    |h * c / (0 - E 4) - 1.459 * 10 ^ (-6 : ℤ)| < 0.0005 * 10 ^ (-6 : ℤ) ∧ h * c / (0 - E 4) < 1459 * 10 ^ (-9 : ℤ) := by
  have p : 0 < 0 - E 4 := by unfold E E0; norm_num
  have q := hcp
  refine ⟨⟨⟨by positivity, (div_div_cancel₀ q.ne').ge⟩, fun l hl => ?_⟩, ?_, ?_⟩
  · have := (le_div_iff₀ hl.1).1 hl.2
    rw [le_div_iff₀ p]; linarith
  · rw [hc_je, abs_lt]; unfold E E0; norm_num
  · rw [hc_je]; unfold E E0; norm_num

/-- Korak 7: ionizacija z nivoja 4; daljša valovna dolžina ne zadošča.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-ionizacija
besedilo: »Ionizacija z $n = 4$: $\Delta E = 2{,}179 \cdot 10^{-18}/16\,\mathrm{J} = 1{,}3619 \cdot 10^{-19}\,\mathrm{J}$, $\lambda_\mathrm{max} = 1{,}9865 \cdot 10^{-25}/1{,}3619 \cdot 10^{-19}\,\mathrm{m} = 1{,}459 \cdot 10^{-6}\,\mathrm{m}$; daljša valovna dolžina ima premalo energije.« -/
theorem naloga1_ionizacija : 0 - E 4 = 2.179 * 10 ^ (-18 : ℤ) / 16 ∧ |0 - E 4 - 1.3619 * 10 ^ (-19 : ℤ)| < 0.00005 * 10 ^ (-19 : ℤ) ∧
    |1.9865 * 10 ^ (-25 : ℤ) / (1.3619 * 10 ^ (-19 : ℤ)) - 1.459 * 10 ^ (-6 : ℤ)| < (0.0005 * 10 ^ (-6 : ℤ) : ℝ) ∧
    ∃ L, IsGreatest {lam : ℝ | 0 < lam ∧ 0 - E 4 ≤ h * c / lam} L ∧ |L - 1.459 * 10 ^ (-6 : ℤ)| < 0.0005 * 10 ^ (-6 : ℤ) := by
  refine ⟨by unfold E E0; norm_num, by unfold E E0; rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, _, ion4.1, ion4.2.1⟩

/-- Odgovor: nivo 4, 6 črt, vidni 486 nm in 656 nm; ionizacija do 1459 nm (na cel nm).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga1-odgovor
besedilo: »Odgovor: elektron preide na $n = 4$; mogočih je $6$ črt, vidni sta $486\,\mathrm{nm}$ in $656\,\mathrm{nm}$; ionizira še svetloba z $\lambda \le 1459\,\mathrm{nm}$.« -/
theorem naloga1_odgovor {lam₁ lam₂ : ℝ} (f₁ : Foton 4 2 lam₁) (f₂ : Foton 3 2 lam₂) : prehodi.card = 6 ∧
    |lam₁ - 486 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) ∧ |lam₂ - 656 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) ∧
    (∀ n : ℕ, 1 ≤ n → (|(E n - E 1) - h * c / (97.25 * 10 ^ (-9 : ℤ))| < 0.0005 * 10 ^ (-18 : ℤ) ↔ n = 4)) ∧
    ∃ L, |L - 1459 * 10 ^ (-9 : ℤ)| < 0.5 * 10 ^ (-9 : ℤ) ∧ ∀ lam : ℝ, 0 < lam → (0 - E 4 ≤ h * c / lam ↔ lam ≤ L) := by
  refine ⟨by decide, (naloga1_modra f₁).2.2.2, (naloga1_rdeca f₂).2, naloga1_nivo.2.2, h * c / (0 - E 4), ?_, fun l hl => ?_⟩
  · have := abs_lt.1 ion4.2.1
    norm_num at this ⊢; rw [abs_lt]; constructor <;> linarith [this.1, this.2]
  · have p : 0 < 0 - E 4 := by unfold E E0; norm_num
    rw [le_div_iff₀ hl, le_div_iff₀ p, mul_comm]

example := naloga1_odgovor (fot_je (by norm_num) (by norm_num)) (fot_je (by norm_num) (by norm_num))

/-! ## Naloga 2 -/

/-- Korak 2: orbitale podlupine in vrednosti l v lupini.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga2-podlupina
besedilo: »Pri danem $l$ je $m_l = -l, \dots, +l$, to je $2l + 1$ orbital; pri danem $n$ je $l = 0, \dots, n-1$.« -/
theorem naloga2_podlupina {n : ℕ} (hn : 1 ≤ n) : (∀ l, (ml l).card = 2 * l + 1) ∧ ∀ l, (∃ m s, Dov (n, l, m, s)) ↔ l ≤ n - 1 := by
  refine ⟨card_ml, fun l => ⟨fun ⟨_, _, h⟩ => h.2.1, fun h => ⟨0, 1 / 2, hn, h, ⟨by simp only; omega, by simp only; omega⟩, Or.inl rfl⟩⟩⟩

example := naloga2_podlupina (n := 3) (by norm_num)

/-- Korak 3.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga2-vsota
besedilo: »Orbital v lupini: $\sum_{l=0}^{n-1}(2l + 1) = n(n-1) + n = n^2$.« -/
theorem naloga2_vsota {n : ℕ} (hn : 1 ≤ n) : (orbitale n).card = ∑ l ∈ Finset.range n, (2 * l + 1) ∧
    ∑ l ∈ Finset.range n, (2 * l + 1) = n * (n - 1) + n ∧ n * (n - 1) + n = n ^ 2 := by
  have e : n * (n - 1) + n = n ^ 2 := by
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [Nat.add_sub_cancel]; ring
  exact ⟨by rw [card_orbitale, vsota_lihih], by rw [vsota_lihih, e], e⟩

example := naloga2_vsota (n := 3) (by norm_num)

/-- Korak 4: v orbitali dva, v lupini 2n².
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga2-elektroni
besedilo: »V vsaki orbitali sta $n$, $l$, $m_l$ določeni, $m_s = \pm\tfrac12$ ima dve vrednosti, zato po Paulijevem načelu največ $2$ elektrona; lupina sprejme $2n^2$ elektronov.« -/
theorem naloga2_elektroni {n : ℕ} (hn : 1 ≤ n) : spini.card = 2 ∧ (∀ (l : ℕ) (m : ℤ), l < n → m ∈ ml l →
    Najvec (fun q => q.1 = n ∧ q.2.1 = l ∧ q.2.2.1 = m) 2) ∧ Najvec (fun q => q.1 = n) (2 * n ^ 2) :=
  ⟨card_spini, fun l m hl hm => orbitala_max hl ((mem_ml l m).1 hm), lupina_max hn⟩

example := naloga2_elektroni (n := 4) (by norm_num)
example := (naloga2_elektroni (n := 4) (by norm_num)).2.1 2 (-2) (by norm_num) (by decide)

/-- Korak 5.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga2-3f
besedilo: »Za $f$ je $l = 3$, pri $n = 3$ pa je $l \le 2$, zato orbitala $3f$ ne obstaja.« -/
theorem naloga2_3f : (∀ l m s, Dov (3, l, m, s) → l ≤ 2) ∧ ∀ m s, ¬ Dov (3, 3, m, s) :=
  ⟨fun _ _ _ h => h.2.1, fun m s h => by have := h.2.1; norm_num at this⟩

example := naloga2_3f.1 1 0 (1 / 2) (by decide +kernel)

/-- pomozno -/
theorem stiri_max : Najvec (fun q => q.1 = 4 ∧ q.2.2.1 = -2) 4 := by
  have := najvec (P := fun q => q.1 = 4 ∧ q.2.2.1 = -2) (({2, 3} : Finset ℕ) ×ˢ spini) (fun a => (4, a.1, -2, a.2))
    (by rintro ⟨m, s⟩ ⟨m', s'⟩ e; simp only [Prod.mk.injEq] at e; obtain ⟨-, rfl, -, rfl⟩ := e; rfl) (by
      rintro ⟨n', l, m, s⟩
      constructor
      · rintro ⟨⟨h1, h2, h3, h4⟩, rfl, rfl⟩
        refine ⟨(l, s), Finset.mem_product.2 ⟨?_, (mem_spini _).2 h4⟩, rfl⟩
        simp only at h2 h3
        simp only [Finset.mem_insert, Finset.mem_singleton]; omega
      · rintro ⟨⟨l', s'⟩, h, e⟩
        simp only [Prod.mk.injEq] at e
        obtain ⟨rfl, rfl, rfl, rfl⟩ := e
        simp only [Finset.mem_product, Finset.mem_insert, Finset.mem_singleton, mem_spini] at h
        exact ⟨⟨by norm_num, by simp only; omega, ⟨by simp only; omega, by simp only; omega⟩, h.2⟩, rfl, rfl⟩)
  rw [Finset.card_product, card_spini] at this; exact this

/-- Korak 6: m_l = −2 imata pri n = 4 le l = 2 in l = 3.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga2-ml2
besedilo: »$m_l = -2$ zahteva $l \ge 2$; pri $n = 4$ sta to $l = 2$ ($4d$) in $l = 3$ ($4f$): dve orbitali, v vsaki največ dva elektrona.« -/
theorem naloga2_ml2 : (∀ n l s, Dov (n, l, -2, s) → 2 ≤ l) ∧ (∀ l, (∃ s, Dov (4, l, -2, s)) ↔ l = 2 ∨ l = 3) ∧
    (∀ l, l = 2 ∨ l = 3 → Najvec (fun q => q.1 = 4 ∧ q.2.1 = l ∧ q.2.2.1 = -2) 2) := by
  refine ⟨fun n l s h => ?_, fun l => ⟨?_, fun h => ⟨1 / 2, by norm_num, by simp only; omega, ⟨by simp only; omega, by simp only; omega⟩, Or.inl rfl⟩⟩,
    fun l h => orbitala_max (by omega) (by omega)⟩
  · have := h.2.2.1.1; simp only at this; omega
  · rintro ⟨s, h⟩; have a := h.2.2.1.1; have b := h.2.1; simp only at a b; omega

example := naloga2_ml2.1 4 3 (1 / 2) (by decide +kernel)
example := naloga2_ml2.2.2 2 (Or.inl rfl)

/-- Odgovor.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#naloga2-odgovor
besedilo: »Odgovor: lupina sprejme $2n^2$ elektronov; $3f$ ne obstaja; elektronov z $n = 4$ in $m_l = -2$ je lahko največ $4$.« -/
theorem naloga2_odgovor : (∀ n, 1 ≤ n → Najvec (fun q => q.1 = n) (2 * n ^ 2)) ∧ (∀ m s, ¬ Dov (3, 3, m, s)) ∧
    Najvec (fun q => q.1 = 4 ∧ q.2.2.1 = -2) 4 := ⟨fun _ => lupina_max, naloga2_3f.2, stiri_max⟩

example := naloga2_odgovor.1 2 (by norm_num)

/-! ## Ionizacijska energija in natančnejši obrazec -/

/-- Korak 1: energija, ki elektron z nivoja 1 dvigne na 0.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#ionizacija-atom
besedilo: »**Ionizacija** pomeni prehod z $n = 1$ na $n = \infty$: $\Delta E = 0 - E_1 = 2{,}179 \cdot 10^{-18}\,\mathrm{J}$ na atom.« -/
theorem ionizacija_atom : 0 - E 1 = 2.179 * 10 ^ (-18 : ℤ) ∧ Filter.Tendsto E Filter.atTop (nhds 0) := by
  refine ⟨by unfold E E0; norm_num, ?_⟩
  have t : Filter.Tendsto (fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ 2) Filter.atTop (nhds 0) := by
    simpa using (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).pow 2
  have := t.const_mul (-E0)
  rw [mul_zero] at this
  exact this.congr fun n => by unfold E; ring

/-- Korak 2: na mol (v J in kJ).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#ionizacija-mol
besedilo: »$2{,}179 \cdot 10^{-18}\,\mathrm{J} \cdot 6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}} = 1{,}312 \cdot 10^{6}\,\mathrm{J/mol} = 1312\,\mathrm{kJ/mol}$« -/
theorem ionizacija_mol : |(0 - E 1) * (6.022 * 10 ^ 23) - 1.312 * 10 ^ 6| < 0.0005 * 10 ^ 6 ∧
    |(0 - E 1) * (6.022 * 10 ^ 23) / 1000 - 1312| < 0.5 := by
  rw [ionizacija_atom.1]; simp only [abs_lt]; norm_num

/-- Obrazec −m_e e⁴Z²/(8ε₀²h²n²) z Z = 1 in konstantami iz lekcije (9,109·10⁻³¹, 1,602·10⁻¹⁹, 8,854·10⁻¹²) da na štiri mesta −2,179·10⁻¹⁸/n².
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#bohr
besedilo: »kar za $Z = 1$ da $-2{,}179 \cdot 10^{-18}\,\mathrm{J}/n^2$.« -/
theorem bohr {n : ℕ} (hn : 1 ≤ n) : ∃ K : ℝ, |K - 2.179 * 10 ^ (-18 : ℤ)| < 0.0005 * 10 ^ (-18 : ℤ) ∧
    -(9.109 * 10 ^ (-31 : ℤ) * (1.602 * 10 ^ (-19 : ℤ)) ^ 4 * 1 ^ 2) / (8 * (8.854 * 10 ^ (-12 : ℤ)) ^ 2 * h ^ 2 * (n : ℝ) ^ 2) = -K / (n : ℝ) ^ 2 := by
  have p : (0 : ℝ) < n := by exact_mod_cast hn
  refine ⟨9.109 * 10 ^ (-31 : ℤ) * (1.602 * 10 ^ (-19 : ℤ)) ^ 4 / (8 * (8.854 * 10 ^ (-12 : ℤ)) ^ 2 * h ^ 2), ?_, ?_⟩
  · unfold h; rw [abs_lt]; norm_num
  · have : h ≠ 0 := by unfold h; positivity
    field_simp

example := bohr (n := 2) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: sedem orbital f, v vsaki dva elektrona, torej sedem ni največ.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-sedem
besedilo: »Sedem je število orbital $f$; v vsako gresta dva elektrona.« -/
theorem kviz_sedem : (ml 3).card = 7 ∧ Najvec (fun q => q.1 = 4 ∧ q.2.1 = 3) (2 * 7) ∧ ¬ Najvec (fun q => q.1 = 4 ∧ q.2.1 = 3) 7 := by
  refine ⟨by decide, podlupina_max (by norm_num), fun h => ?_⟩
  have := h.unique (podlupina_max (n := 4) (l := 3) (by norm_num)); omega

/-- Kviz 1: deset velja za l = 2.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-deset
besedilo: »Deset elektronov sprejme podlupina $d$ ($l = 2$); za $f$ je $l = 3$.« -/
theorem kviz_deset : (∀ n, 2 < n → Najvec (fun q => q.1 = n ∧ q.2.1 = 2) 10) ∧ ¬ Najvec (fun q => q.1 = 4 ∧ q.2.1 = 3) 10 := by
  refine ⟨fun n h => podlupina_max h, fun h => ?_⟩
  have := h.unique (podlupina_max (n := 4) (l := 3) (by norm_num)); omega

example := kviz_deset.1 3 (by norm_num)

/-- Kviz 1: pravilni odgovor.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-f
besedilo: »Za $f$ je $l = 3$, zato je $2l + 1 = 7$ orbital, v vsaki dva elektrona: $14$. Sedem je število orbital, deset pa velja za podlupino $d$.« -/
theorem kviz_f : 2 * 3 + 1 = 7 ∧ (ml 3).card = 7 ∧ Najvec (fun q => q.1 = 4 ∧ q.2.1 = 3) 14 ∧ Najvec (fun q => q.1 = 4 ∧ q.2.1 = 2) 10 :=
  ⟨rfl, by decide, podlupina_max (by norm_num), podlupina_max (by norm_num)⟩

/-- Kviz 2: (2, 1, −1, +1/2).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-2p
besedilo: »Ta je dovoljena: $l = 1 \le n - 1$ in $m_l = -1$ je med $-1$ in $+1$ (orbitala $2p$).« -/
theorem kviz_2p : Dov (2, 1, -1, 1 / 2) ∧ 1 ≤ 2 - 1 ∧ (-1 : ℤ) ∈ ml 1 ∧ ml 1 = {-1, 0, 1} := by decide +kernel

/-- Kviz 2: (3, 2, 2, −1/2); vrednost m_l = l je vedno dovoljena.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-3d
besedilo: »Ta je dovoljena: pri $l = 2$ sme biti $m_l$ do $+2$ (orbitala $3d$); meja za $m_l$ je $l$, ne $l - 1$.« -/
theorem kviz_3d : Dov (3, 2, 2, -1 / 2) ∧ (∀ m, m ∈ ml 2 ↔ -2 ≤ m ∧ m ≤ 2) ∧ ∀ l : ℕ, (l : ℤ) ∈ ml l :=
  ⟨by decide +kernel, fun m => mem_ml 2 m, fun l => (mem_ml l l).2 ⟨by omega, le_refl _⟩⟩

/-- Kviz 2: pri n = 2 sta le l = 0 in l = 1.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-2d
besedilo: »Stransko kvantno število je največ $n - 1$. Pri $n = 2$ je $l$ lahko le $0$ ali $1$, zato orbitale $2d$ ni.« -/
theorem kviz_2d : (∀ l, (∃ m s, Dov (2, l, m, s)) ↔ l = 0 ∨ l = 1) ∧ (∀ m s, ¬ Dov (2, 2, m, s)) ∧ ¬ Dov (2, 2, 0, 1 / 2) := by
  refine ⟨fun l => ?_, meje_stevil.2.1, meje_stevil.2.1 _ _⟩
  rw [(naloga2_podlupina (n := 2) (by norm_num)).2 l]; omega

/-- Kviz 3: pravilo n + l da za 24 elektronov 4s² 3d⁴, konfiguracija kroma pa ima en elektron v 3d namesto v 4s.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-krom-pravilo
besedilo: »To da pravilo $n + l$, krom pa je izjema: en elektron preide iz $4s$ v $3d$« -/
theorem kviz_krom_pravilo : osnovno 24 = osnovno 18 ++ [(4, 0, 2), (3, 2, 4)] ∧ osnovno 24 ≠ osnovno 18 ++ [(4, 0, 1), (3, 2, 5)] ∧
    2 - 1 = 1 ∧ 4 + 1 = 5 := by decide

/-- Kviz 3: [Ar] 3d⁶ ima res 24 elektronov.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-krom-brez-4s
besedilo: »Število elektronov se ujema, a $4s$ v atomu ni prazna; konfiguracija brez $4s$ velja za ione, ne za nevtralen atom.« -/
theorem kviz_krom_brez_4s : elektroni (osnovno 18 ++ [(3, 2, 6)]) = 24 ∧ elektroni (osnovno 18 ++ [(3, 2, 5), (4, 0, 1)]) = 24 := by decide

/-- Kviz 3: 3d⁵ 4s¹ ima šest nesparjenih elektronov (3d⁴ 4s² štiri).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-krom
besedilo: »konfiguracija s polzasedeno podlupino $3d^5$ in šestimi nesparjenimi elektroni« -/
theorem kviz_krom : 2 * 5 = kap 2 ∧ nesparjeni (osnovno 18 ++ [(3, 2, 5), (4, 0, 1)]) = 6 ∧ nesparjeni (osnovno 24) = 4 := by decide +kernel

/-- Kviz 4: razporeditev s parom ima en nesparjen elektron in ni razporeditev z največ nesparjenimi.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-dusik-par
besedilo: »Tako je, če prva dva elektrona $2p$ sparimo v eni orbitali ($[\uparrow\downarrow][\uparrow][\ ]$); po Hundovem pravilu gre najprej po en elektron v vsako orbitalo.« -/
theorem kviz_dusik_par : (Finset.univ.filter fun i => (![2, 1, 0] : Fin 3 → Fin 3) i = 1).card = 1 ∧ nesp 3 3 ≠ 1 := by decide +kernel

/-- Kviz 4: 2p⁴ ima dva nesparjena; pri treh elektronih z največ nesparjenimi v nobeni orbitali ni para.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-dusik-dva
besedilo: »Dva nesparjena ima kisik ($2p^4$); pri $2p^3$ so tri orbitale in trije elektroni, zato para ni.« -/
theorem kviz_dusik_dva : nesparjeni (osnovno 8) = 2 ∧ (ml 1).card = 3 ∧ ∀ f : Fin 3 → Fin 3, ∑ i, (f i : ℕ) = 3 →
    (Finset.univ.filter fun i => f i = 1).card = nesp 3 3 → ∀ i, f i ≠ 2 := by decide +kernel

example := kviz_dusik_dva.2.2 (![1, 1, 1]) (by decide) (by decide +kernel)

/-- Kviz 4: pravilni odgovor.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-dusik
besedilo: »Po Hundovem pravilu trije elektroni $2p$ zasedejo vsak svojo orbitalo z vzporednimi spini, zato so vsi trije nesparjeni.« -/
theorem kviz_dusik : osnovno 7 = [(1, 0, 2), (2, 0, 2), (2, 1, 3)] ∧ nesparjeni (osnovno 7) = 3 := by decide +kernel

/-- Kviz 5, korak (1): ion z nabojem 2+ ima dva elektrona manj.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-mangan-ion
besedilo: »Ta je pravilen: kation z nabojem $2+$ ima dva elektrona manj kot atom.« -/
theorem kviz_mangan_ion : elektroni (osnovno 25) = 25 ∧ elektroni (odvzemi (osnovno 25) 2) = 25 - 2 := by decide

/-- Kviz 5, korak (2).
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-mangan-atom
besedilo: »Ta je pravilen: mangan ni izjema kot krom, pravilo $n + l$ da $3d^5\,4s^2$.« -/
theorem kviz_mangan_atom : osnovno 25 = osnovno 18 ++ [(4, 0, 2), (3, 2, 5)] := by decide

/-- Kviz 5, korak (4): iz 3d³ (4s²) sledijo trije nesparjeni, a to ni konfiguracija iona.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-mangan-napaka
besedilo: »Iz $3d^3$ res sledijo $3$ nesparjeni; napaka je prej, v napačni konfiguraciji iona.« -/
theorem kviz_mangan_napaka : nesparjeni (osnovno 18 ++ [(3, 2, 3), (4, 0, 2)]) = 3 ∧ nesp 5 3 = 3 ∧
    (3, 2, 3) ∉ odvzemi (osnovno 25) 2 := by decide +kernel

/-- Kviz 5: Mn²⁺ je [Ar] 3d⁵ s petimi nesparjenimi elektroni, zato je izid 3 napačen.
trditev: UNI-ULFKKT-KEMIJA/zgradba-atoma#kviz-mangan
besedilo: »Kation prehodne kovine najprej odda elektrone $4s$, zato je $\mathrm{Mn^{2+}}$ $[\mathrm{Ar}]\,3d^5$ s petimi nesparjenimi elektroni. Korak (4) računa pravilno, a iz napačne konfiguracije, zato je tudi njegov rezultat napačen.« -/
theorem kviz_mangan : odvzemi (osnovno 25) 2 = osnovno 18 ++ [(3, 2, 5)] ∧ nesparjeni (odvzemi (osnovno 25) 2) = 5 ∧
    nesparjeni (odvzemi (osnovno 25) 2) ≠ nesparjeni (osnovno 18 ++ [(3, 2, 3), (4, 0, 2)]) := by decide +kernel

end Evklid.Lekcije.UNI_ULFKKT_KEMIJA.ZgradbaAtoma
