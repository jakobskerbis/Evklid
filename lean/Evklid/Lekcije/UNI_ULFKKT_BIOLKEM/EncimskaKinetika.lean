/-
vir: content/lessons/UNI-ULFKKT-BIOLKEM/encimska-kinetika.md
sha256: ab0534a92d879681bcd4b7444a6acaeb5b4efc10d3214f802a2ecb2e3e43e5de
Model: koncentracije, hitrosti in konstante so realna števila v enotah, ki jih navaja lekcija (mM, µM, µmol/min, µM/s); enote so izpuščene, pretvorbe so faktorji potenc 10.
`Shema` je shema E + S ⇌ ES → E + P v stacionarnem stanju: k₁[E][S] = (k₋₁ + k₂)[ES], bilanca encima [E]t = [E] + [ES] (prosta [S] je enaka dodani), v₀ = k₂[ES]. `Komp`, `Akomp`, `Mes`
dodajo vezavo inhibitorja na E, na ES oziroma na oba z ravnotežnima konstantama Kᵢ = [E][I]/[EI] in Kᵢ′ = [ES][I]/[ESI] (nekompetitivna: Kᵢ = Kᵢ′). To so predpostavke modela;
Michaelis-Mentenova enačba `mm V K S = V·S/(K + S)`, vloga K_M in V_max, dvojna recipročna oblika in navidezni konstanti so izpeljani. V_max = k₂[E]t je zgornja meja in limita hitrosti.
»≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; tudi zaokrožene vrednosti v Nalogi 1 so primerjane z natančnimi (1/60, 1/120 …).
Ni v Leanu: da resnični encimi sledijo shemi in da sta pogoja [P] ≈ 0 in [S] ≫ [E]t izpolnjena (predpostavki modela); definicije V_max, k_cat, K_M, α, α′ kot pojmov in njihove enote;
opis vrst inhibicije z besedami (kam se veže inhibitor), ireverzibilna inhibicija; meja difuzijskega trčenja (10⁸ do 10⁹, izmerjena); zveza med K_M in afiniteto z besedami; risba in
grafi (dokazani so preseki premic, limita in polovična hitrost); uporaba v stroki razen IC₅₀; nelinearna regresija; zgodovina; besedila nalog (podatki so v predpostavkah izrekov).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.UNI_ULFKKT_BIOLKEM.EncimskaKinetika

open Filter Topology

/-- Hiperbola V·S/(K + S). -/
noncomputable def mm (V K S : ℝ) : ℝ := V * S / (K + S)

/-- Michaelisova konstanta iz konstant hitrosti. -/
noncomputable def KM (k₁ kr k₂ : ℝ) : ℝ := (kr + k₂) / k₁

/-- Faktor inhibicije. -/
noncomputable def alfa (I Ki : ℝ) : ℝ := 1 + I / Ki

/-- Shema E + S ⇌ ES → E + P: vse konstante in koncentracije so pozitivne, veljajo stacionarnost ES, bilanca encima in v₀ = k₂[ES]. -/
structure Shema (k₁ kr k₂ Et S E ES v : ℝ) : Prop where
  k1 : 0 < k₁
  km : 0 < kr
  k2 : 0 < k₂
  et : 0 < Et
  s : 0 < S
  stac : k₁ * E * S = (kr + k₂) * ES
  bil : E + ES = Et
  hit : v = k₂ * ES

/-- Kompetitivni inhibitor: veže se le na prost encim. -/
structure Komp (k₁ kr k₂ Et S I Ki E ES EI v : ℝ) : Prop where
  k1 : 0 < k₁
  km : 0 < kr
  k2 : 0 < k₂
  et : 0 < Et
  s : 0 < S
  i : 0 < I
  ki : 0 < Ki
  ei : 0 < EI
  stac : k₁ * E * S = (kr + k₂) * ES
  vez : Ki = E * I / EI
  bil : Et = E + ES + EI
  hit : v = k₂ * ES

/-- Akompetitivni inhibitor: veže se le na kompleks ES. -/
structure Akomp (k₁ kr k₂ Et S I Ki' E ES ESI v : ℝ) : Prop where
  k1 : 0 < k₁
  km : 0 < kr
  k2 : 0 < k₂
  et : 0 < Et
  s : 0 < S
  i : 0 < I
  ki : 0 < Ki'
  esi : 0 < ESI
  stac : k₁ * E * S = (kr + k₂) * ES
  vez : Ki' = ES * I / ESI
  bil : Et = E + ES + ESI
  hit : v = k₂ * ES

/-- Inhibitor, ki se veže na E (konstanta Ki) in na ES (konstanta Ki'); pri Ki = Ki' je nekompetitiven. -/
structure Mes (k₁ kr k₂ Et S I Ki Ki' E ES EI ESI v : ℝ) : Prop where
  k1 : 0 < k₁
  km : 0 < kr
  k2 : 0 < k₂
  et : 0 < Et
  s : 0 < S
  i : 0 < I
  ki : 0 < Ki
  ki' : 0 < Ki'
  ei : 0 < EI
  esi : 0 < ESI
  stac : k₁ * E * S = (kr + k₂) * ES
  vez : Ki = E * I / EI
  vez' : Ki' = ES * I / ESI
  bil : Et = E + ES + EI + ESI
  hit : v = k₂ * ES

/-! ## Pomožno -/

/-- pomozno -/
theorem KM_poz {k₁ kr k₂ : ℝ} (h1 : 0 < k₁) (h2 : 0 < kr) (h3 : 0 < k₂) : 0 < KM k₁ kr k₂ := by unfold KM; positivity

/-- Stacionarnost: [E] = K_M[ES]/[S].
pomozno -/
theorem prost {k₁ kr k₂ S E ES : ℝ} (h1 : 0 < k₁) (hs : 0 < S) (h : k₁ * E * S = (kr + k₂) * ES) : E = KM k₁ kr k₂ * ES / S := by
  rw [KM]; field_simp; linarith

/-- Splošni račun: iz Et = α·E + α'·ES in E = K·ES/S sledi hitrost.
pomozno -/
theorem splosno {k₂ Et S E ES K a a' : ℝ} (hs : 0 < S) (hK : 0 < K) (ha : 0 < a) (ha' : 0 < a') (hE : E = K * ES / S) (hb : Et = a * E + a' * ES) :
    k₂ * ES = k₂ * Et * S / (a * K + a' * S) := by
  have p : 0 < a * K + a' * S := by positivity
  rw [eq_div_iff p.ne', hb, hE]; field_simp

/-- pomozno -/
theorem komp_v {k₁ kr k₂ Et S I Ki E ES EI v : ℝ} (h : Komp k₁ kr k₂ Et S I Ki E ES EI v) : 1 < alfa I Ki ∧ EI = I / Ki * E ∧ Et = alfa I Ki * E + ES ∧
    v = mm (k₂ * Et) (alfa I Ki * KM k₁ kr k₂) S := by
  have p : 0 < I / Ki := div_pos h.i h.ki
  have e : EI = I / Ki * E := by have := h.vez; have := h.ei.ne'; have := h.ki.ne'; field_simp at *; linarith
  have b : Et = alfa I Ki * E + ES := by rw [h.bil, e, alfa]; ring
  have a : 1 < alfa I Ki := by unfold alfa; linarith
  refine ⟨a, e, b, ?_⟩
  rw [h.hit, splosno (Et := Et) (a := alfa I Ki) (a' := 1) h.s (KM_poz h.k1 h.km h.k2) (by linarith) one_pos (prost h.k1 h.s h.stac) (by rw [one_mul]; exact b), one_mul, mm]

/-- pomozno -/
theorem mes_v {k₁ kr k₂ Et S I Ki Ki' E ES EI ESI v : ℝ} (h : Mes k₁ kr k₂ Et S I Ki Ki' E ES EI ESI v) : 1 < alfa I Ki ∧ 1 < alfa I Ki' ∧
    v = k₂ * Et * S / (alfa I Ki * KM k₁ kr k₂ + alfa I Ki' * S) := by
  have p : 0 < I / Ki := div_pos h.i h.ki
  have p' : 0 < I / Ki' := div_pos h.i h.ki'
  have e : EI = I / Ki * E := by have := h.vez; have := h.ei.ne'; have := h.ki.ne'; field_simp at *; linarith
  have e' : ESI = I / Ki' * ES := by have := h.vez'; have := h.esi.ne'; have := h.ki'.ne'; field_simp at *; linarith
  have b : Et = alfa I Ki * E + alfa I Ki' * ES := by rw [h.bil, e, e', alfa, alfa]; ring
  have a : 1 < alfa I Ki := by unfold alfa; linarith
  have a' : 1 < alfa I Ki' := by unfold alfa; linarith
  exact ⟨a, a', by rw [h.hit, splosno h.s (KM_poz h.k1 h.km h.k2) (by linarith) (by linarith) (prost h.k1 h.s h.stac) b]⟩

/-- pomozno -/
theorem akomp_v {k₁ kr k₂ Et S I Ki' E ES ESI v : ℝ} (h : Akomp k₁ kr k₂ Et S I Ki' E ES ESI v) : 1 < alfa I Ki' ∧
    v = k₂ * Et * S / (KM k₁ kr k₂ + alfa I Ki' * S) := by
  have p' : 0 < I / Ki' := div_pos h.i h.ki
  have e' : ESI = I / Ki' * ES := by have := h.vez; have := h.esi.ne'; have := h.ki.ne'; field_simp at *; linarith
  have b : Et = 1 * E + alfa I Ki' * ES := by rw [h.bil, e', alfa]; ring
  have a' : 1 < alfa I Ki' := by unfold alfa; linarith
  exact ⟨a', by rw [h.hit, splosno h.s (KM_poz h.k1 h.km h.k2) one_pos (by linarith) (prost h.k1 h.s h.stac) b, one_mul]⟩

/-- pomozno -/
theorem nekomp_v {k₁ kr k₂ Et S I Ki E ES EI ESI v : ℝ} (h : Mes k₁ kr k₂ Et S I Ki Ki E ES EI ESI v) : 1 < alfa I Ki ∧ v = mm (k₂ * Et / alfa I Ki) (KM k₁ kr k₂) S := by
  have a := mes_v h
  have p : 0 < alfa I Ki := by linarith [a.1]
  have q := KM_poz h.k1 h.km h.k2
  have s := h.s
  refine ⟨a.1, ?_⟩
  rw [a.2.2, mm]; field_simp

/-- pomozno -/
theorem akomp_mm {k₁ kr k₂ Et S I Ki' E ES ESI v : ℝ} (h : Akomp k₁ kr k₂ Et S I Ki' E ES ESI v) :
    v = mm (k₂ * Et / alfa I Ki') (KM k₁ kr k₂ / alfa I Ki') S := by
  have a := akomp_v h
  have p : 0 < alfa I Ki' := by linarith [a.1]
  have q := KM_poz h.k1 h.km h.k2
  have s := h.s
  rw [a.2, mm]; field_simp

/-- Michaelis-Mentenova enačba iz sheme.
pomozno -/
theorem mm_iz {k₁ kr k₂ Et S E ES v : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) : ES = Et * S / (KM k₁ kr k₂ + S) ∧ v = mm (k₂ * Et) (KM k₁ kr k₂) S := by
  have q := KM_poz h.k1 h.km h.k2
  have s := h.s
  have e : ES = Et * S / (KM k₁ kr k₂ + S) := by
    have := splosno (k₂ := 1) (Et := Et) (a := 1) (a' := 1) h.s q one_pos one_pos (prost h.k1 h.s h.stac) (by rw [one_mul, one_mul]; exact h.bil.symm)
    simpa using this
  exact ⟨e, by rw [h.hit, e, mm]; ring⟩

/-- Priče za sheme: k₁ = kr = k₂ = 1 (K_M = 2).
pomozno -/
theorem shema_je : Shema 1 1 1 2 2 1 1 1 := by constructor <;> norm_num
/-- pomozno -/
theorem komp_je : Komp 1 1 1 3 2 1 1 1 1 1 1 := by constructor <;> norm_num
/-- pomozno -/
theorem akomp_je : Akomp 1 1 1 3 2 1 1 1 1 1 1 := by constructor <;> norm_num
/-- pomozno -/
theorem mes_je : Mes 1 1 1 4 2 1 1 1 1 1 1 1 1 := by constructor <;> norm_num

/-- pomozno -/
theorem KM111 : KM 1 1 1 = 2 := by norm_num [KM]

/-- Delež V je r/(1 + r) za r = S/K.
pomozno -/
theorem delez {V K S : ℝ} (hV : V ≠ 0) (hK : 0 < K) (hS : 0 ≤ S) : mm V K S / V = S / K / (1 + S / K) := by
  have : K + S ≠ 0 := by positivity
  rw [mm]; field_simp

/-- Polovična hitrost natanko pri S = K.
pomozno -/
theorem pol {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) : mm V K S = V / 2 ↔ S = K := by
  have p : 0 < K + S := by positivity
  rw [mm, div_eq_div_iff p.ne' two_ne_zero]
  constructor
  · intro h; have := mul_left_cancel₀ hV.ne' (show V * (S * 2) = V * (K + S) by linarith); linarith
  · rintro rfl; ring

/-- Hitrost je pod V in se mu od spodaj bliža.
pomozno -/
theorem pod {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) : mm V K S < V := by
  have p : 0 < K + S := by positivity
  rw [mm, div_lt_iff₀ p]; nlinarith [mul_pos hV hK]

/-- pomozno -/
theorem lim {V K : ℝ} (hK : 0 < K) : Tendsto (mm V K) atTop (𝓝 V) := by
  have h1 : Tendsto (fun S : ℝ => V - V * K / (K + S)) atTop (𝓝 (V - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ _ tendsto_id))
  rw [sub_zero] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with S hS
  have : K + S ≠ 0 := by positivity
  rw [mm]; field_simp; ring

/-- pomozno -/
theorem raste {V K S S' : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) (h : S < S') : mm V K S < mm V K S' := by
  have p : 0 < K + S := by positivity
  have q : 0 < K + S' := by linarith
  rw [mm, mm, div_lt_div_iff₀ p q]
  nlinarith [mul_pos (mul_pos hV hK) (sub_pos.2 h)]

/-- Obrnjena oblika.
pomozno -/
theorem obrni {V K S v : ℝ} (hK : 0 < K) (hS : 0 ≤ S) (hv : v < V) : mm V K S = v ↔ S = K * v / (V - v) := by
  have p : 0 < K + S := by positivity
  rw [mm, div_eq_iff p.ne', eq_div_iff (by linarith)]
  constructor <;> intro h <;> linarith

/-- Dvojna recipročna oblika.
pomozno -/
theorem lb {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 < S) : 1 / mm V K S = (K + S) / (V * S) ∧ (K + S) / (V * S) = K / V * (1 / S) + 1 / V := by
  constructor
  · rw [mm, one_div_div]
  · field_simp

/-- Dve meritvi določata V in K.
pomozno -/
theorem dve {V K S₁ S₂ v₁ v₂ : ℝ} (hV : 0 < V) (hK : 0 < K) (h1 : 0 < S₁) (h2 : 0 < S₂) (e1 : mm V K S₁ = v₁) (e2 : mm V K S₂ = v₂) :
    (1 / v₁ - 1 / v₂) = K / V * (1 / S₁ - 1 / S₂) ∧ 1 / v₁ - K / V * (1 / S₁) = 1 / V := by
  have a := (lb hV hK h1).1.trans (lb hV hK h1).2
  have b := (lb hV hK h2).1.trans (lb hV hK h2).2
  rw [e1] at a
  rw [e2] at b
  exact ⟨by rw [a, b]; ring, by rw [a]; ring⟩

/-! ## Tabela meritev in Michaelis-Mentenova enačba -/

/-- Za V_max = 120: hitrost pri [S] = 2 je polovična natanko tedaj, ko je K_M = 2; ta K_M da vse štiri hitrosti iz tabele (24, 60, 90, 108).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#tabela-km
besedilo: »Pri $[S] = 2\,\mathrm{mM}$ encim dela s polovično hitrostjo. To koncentracijo imenujemo $K_\mathrm{M}$; tu je $K_\mathrm{M} = 2\,\mathrm{mM}$.« -/
theorem tabela_km {K : ℝ} (hK : 0 < K) : (mm 120 K 2 = 120 / 2 ↔ K = 2) ∧ (K = 2 → mm 120 K 0.5 = 24 ∧ mm 120 K 2 = 60 ∧ mm 120 K 6 = 90 ∧ mm 120 K 18 = 108) := by
  refine ⟨by rw [pol (by norm_num) hK (by norm_num)]; exact eq_comm, ?_⟩
  rintro rfl; norm_num [mm]
example := (tabela_km (K := 2) (by norm_num)).2 rfl

/-- Splošno (za vsak V_max in K_M): za 90 % hitrosti je potrebna devetkratna koncentracija glede na 50 %.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#devetkrat
besedilo: »Od $50\,\%$ do $90\,\%$ hitrosti potrebuješ devetkrat več substrata.« -/
theorem devetkrat {V K S S' : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) (hS' : 0 ≤ S') (h : mm V K S = 0.50 * V) (h' : mm V K S' = 0.90 * V) : S' = 9 * S := by
  rw [obrni hK hS (by linarith)] at h
  rw [obrni hK hS' (by linarith)] at h'
  rw [h, h']; field_simp; norm_num
example := devetkrat (V := 120) (K := 2) (S := 2) (S' := 18) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [mm]) (by norm_num [mm])

/-- Delež V_max je r/(1 + r), kjer je r = [S]/K_M: pri r = 1, 3, 9 je 50 %, 75 %, 90 %.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#delez-razmerje
besedilo: »Delež $V_\mathrm{max}$ je odvisen le od razmerja $[S]/K_\mathrm{M}$ (drugi stolpec): pri razmerju $1$ je delež $50\,\%$, pri $3$ je $75\,\%$, pri $9$ je $90\,\%$.« -/
theorem delez_razmerje {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) : mm V K S / V = S / K / (1 + S / K) ∧ (S / K = 1 → mm V K S / V = 50 / 100) ∧
    (S / K = 3 → mm V K S / V = 75 / 100) ∧ (S / K = 9 → mm V K S / V = 90 / 100) := by
  have e := delez hV.ne' hK hS
  refine ⟨e, ?_, ?_, ?_⟩ <;> intro h <;> rw [e, h] <;> norm_num
example := (delez_razmerje (V := 120) (K := 2) (S := 6) (by norm_num) (by norm_num) (by norm_num)).2.2.1 (by norm_num)

/-- Michaelis-Mentenova enačba iz sheme v stacionarnem stanju, z V_max = k₂[E]t in K_M = (k₋₁ + k₂)/k₁ (`kr` je k₋₁).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#mm-enacba
besedilo: »$$v_0 = \frac{V_\mathrm{max}\,[S]}{K_\mathrm{M} + [S]}$$« -/
theorem mm_enacba {k₁ kr k₂ Et S E ES v V K : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (hV : V = k₂ * Et) (hK : K = (kr + k₂) / k₁) : v = V * S / (K + S) := by
  rw [hV, hK]; exact (mm_iz h).2
example := mm_enacba shema_je (V := 2) (K := 2) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#km-polovica
besedilo: »$K_\mathrm{M}$ je koncentracija substrata, pri kateri je $v_0 = \tfrac{1}{2}V_\mathrm{max}$.« -/
theorem km_polovica {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) : mm V K S = 1 / 2 * V ↔ S = K := by
  rw [show 1 / 2 * V = V / 2 by ring]; exact pol hV hK hS
example := km_polovica (V := 120) (K := 2) (S := 2) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#izpeljava-es
besedilo: »$$k_1([E]_\mathrm{t} - [ES])[S] = (k_{-1} + k_2)[ES] \;\Rightarrow\; [ES] = \frac{[E]_\mathrm{t}[S]}{K_\mathrm{M} + [S]}, \quad K_\mathrm{M} = \frac{k_{-1} + k_2}{k_1}$$« -/
theorem izpeljava_es {k₁ kr k₂ Et S ES K : ℝ} (h1 : 0 < k₁) (h2 : 0 < kr) (h3 : 0 < k₂) (hS : 0 < S) (hK : K = (kr + k₂) / k₁) :
    k₁ * (Et - ES) * S = (kr + k₂) * ES ↔ ES = Et * S / (K + S) := by
  have p : 0 < K + S := by rw [hK]; positivity
  have e : kr + k₂ = K * k₁ := by rw [hK]; field_simp
  rw [eq_div_iff p.ne', e]
  constructor
  · intro h; exact mul_left_cancel₀ h1.ne' (by linarith)
  · intro h; linear_combination (-k₁) * h
example := izpeljava_es (k₁ := 1) (kr := 1) (k₂ := 1) (Et := 2) (S := 2) (ES := 1) (K := 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost k₂[ES] je največ k₂[E]t, enaka pa natanko tedaj, ko je ves encim v ES; od tod MM-enačba in polovična hitrost pri [S] = K_M.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#izpeljava-vmax
besedilo: »Hitrost je $v_0 = k_2[ES]$; ko je ves encim v $ES$, je hitrost največja, $V_\mathrm{max} = k_2[E]_\mathrm{t}$. S tem dobimo Michaelis-Mentenovo enačbo. Pri $[S] = K_\mathrm{M}$ je $v_0 = V_\mathrm{max}K_\mathrm{M}/(2K_\mathrm{M}) = V_\mathrm{max}/2$, kar dokaže, da je konstanta iz izpeljave res koncentracija za polovično hitrost.« -/
theorem izpeljava_vmax {k₁ kr k₂ Et S E ES v V K : ℝ} (hE : 0 ≤ E) (h : Shema k₁ kr k₂ Et S E ES v) (hV : V = k₂ * Et) (hK : K = KM k₁ kr k₂) :
    v = k₂ * ES ∧ v ≤ V ∧ (v = V ↔ ES = Et) ∧ v = mm V K S ∧ (S = K → v = V * K / (2 * K) ∧ V * K / (2 * K) = V / 2) := by
  have q := KM_poz h.k1 h.km h.k2
  have m : v = mm V K S := by rw [hV, hK]; exact (mm_iz h).2
  have b := h.bil
  refine ⟨h.hit, ?_, ?_, m, fun e => ⟨by rw [m, e, mm, ← two_mul], ?_⟩⟩
  · rw [h.hit, hV]; exact mul_le_mul_of_nonneg_left (by linarith) h.k2.le
  · rw [h.hit, hV]; exact mul_right_inj' h.k2.ne'
  · rw [← hK] at q; field_simp
example := (izpeljava_vmax (V := 2) (K := 2) zero_le_one shema_je (by norm_num) KM111.symm).2.2.2.2 rfl

/-- Pri [S] = 99·K_M je delež 99/100; hitrost je pri vsaki končni [S] manjša od V_max, v limiti [S] → ∞ pa enaka V_max.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#delez-99
besedilo: »$99\,\%$: $\dfrac{99\,K_\mathrm{M}}{K_\mathrm{M} + 99\,K_\mathrm{M}} = \dfrac{99}{100}$. Do $V_\mathrm{max}$ encim pri končni $[S]$ nikoli ne pride, le približuje se ji.« -/
theorem delez_99 {V K : ℝ} (hV : 0 < V) (hK : 0 < K) : 99 * K / (K + 99 * K) = 99 / 100 ∧ mm V K (99 * K) / V = 99 / 100 ∧ (∀ S, 0 ≤ S → mm V K S < V) ∧ Tendsto (mm V K) atTop (𝓝 V) := by
  have e : 99 * K / (K + 99 * K) = 99 / 100 := by field_simp; norm_num
  refine ⟨e, ?_, fun S hS => pod hV hK hS, lim hK⟩
  rw [mm, mul_div_assoc, mul_div_cancel_left₀ _ hV.ne', e]
example := (delez_99 (V := 120) (K := 2) (by norm_num) (by norm_num)).2.2.1 3 (by norm_num)

/-- Relativno odstopanje približka (V/K)[S] je [S]/K_M, približka V pa K_M/([S] + K_M): prvo gre proti 0 pri majhni, drugo pri veliki koncentraciji.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#skrajna-primera
besedilo: »Pri $[S] \ll K_\mathrm{M}$ v imenovalcu ostane le $K_\mathrm{M}$: $v_0 \approx \dfrac{V_\mathrm{max}}{K_\mathrm{M}}[S]$. Hitrost je premo sorazmerna z $[S]$ (reakcija prvega reda). Pri $[S] \gg K_\mathrm{M}$ je $v_0 \approx V_\mathrm{max}$, neodvisno od $[S]$ (ničti red).« -/
theorem skrajna_primera {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 < S) : V / K * S - mm V K S = S / K * mm V K S ∧ V - mm V K S = K / (K + S) * V ∧
    Tendsto (fun x => mm V K x / (V / K * x)) (𝓝[>] 0) (𝓝 1) ∧ Tendsto (mm V K) atTop (𝓝 V) := by
  have p : K + S ≠ 0 := by positivity
  refine ⟨by rw [mm]; field_simp; ring, by rw [mm]; field_simp; ring, ?_, lim hK⟩
  have h : Tendsto (fun x : ℝ => K / (K + x)) (𝓝[>] 0) (𝓝 (K / (K + 0))) :=
    ((continuousAt_const.div (continuousAt_const.add continuousAt_id) (by simpa using hK.ne')).tendsto).mono_left nhdsWithin_le_nhds
  rw [add_zero, div_self hK.ne'] at h
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  have hx' : 0 < x := hx
  have : K + x ≠ 0 := by positivity
  rw [mm]; field_simp
example := skrajna_primera (V := 120) (K := 2) (S := 1) (by norm_num) (by norm_num) (by norm_num)

/-- Največja hitrost V je limita hitrosti pri naraščajoči [S]; po shemi je V = k₂[E]t, zato je k_cat = V/[E]t enaka k₂.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kcat
besedilo: »Pri naši shemi je $k_\mathrm{cat} = k_2$.« -/
theorem kcat {k₁ kr k₂ Et V : ℝ} {E ES v : ℝ → ℝ} (h : ∀ S, 0 < S → Shema k₁ kr k₂ Et S (E S) (ES S) (v S)) (hV : Tendsto v atTop (𝓝 V)) : V = k₂ * Et ∧ V / Et = k₂ := by
  have h1 := h 1 one_pos
  have q := KM_poz h1.k1 h1.km h1.k2
  have e : V = k₂ * Et := tendsto_nhds_unique hV ((lim q).congr' (by
    filter_upwards [eventually_gt_atTop 0] with S hS using ((mm_iz (h S hS)).2).symm))
  exact ⟨e, by rw [e, mul_div_cancel_right₀ _ h1.et.ne']⟩

/-- Priča za vse [S]: k₁ = kr = k₂ = 1, Et = 1.
pomozno -/
theorem kcat_je (S : ℝ) (hS : 0 < S) : Shema 1 1 1 1 S (2 / (2 + S)) (S / (2 + S)) (mm 1 2 S) := by
  have : 2 + S ≠ 0 := by positivity
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, hS, ?_, ?_, ?_⟩
  · field_simp; norm_num
  · field_simp
  · rw [mm]; ring
example := kcat kcat_je (lim (V := 1) (K := 2) (by norm_num))

/-! ## Dvojni recipročni diagram -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#obrat
besedilo: »$\dfrac{1}{v_0} = \dfrac{K_\mathrm{M} + [S]}{V_\mathrm{max}[S]}$« -/
theorem obrat {V K S v : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 < S) (h : v = mm V K S) : 1 / v = (K + S) / (V * S) := by rw [h]; exact (lb hV hK hS).1
example := obrat (V := 120) (K := 2) (S := 1) (by norm_num) (by norm_num) (by norm_num) rfl

/-- Lineweaver-Burkova oblika je enakovredna Michaelis-Mentenovi.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#lineweaver-burk
besedilo: »$$\frac{1}{v_0} = \frac{K_\mathrm{M}}{V_\mathrm{max}}\cdot\frac{1}{[S]} + \frac{1}{V_\mathrm{max}}$$« -/
theorem lineweaver_burk {V K S v : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 < S) : v = mm V K S ↔ 1 / v = K / V * (1 / S) + 1 / V := by
  rw [← (lb hV hK hS).2, ← (lb hV hK hS).1]
  exact ⟨fun h => by rw [h], fun h => by rw [← one_div_one_div v, h, one_div_one_div]⟩
example := lineweaver_burk (V := 120) (K := 2) (S := 1) (v := 40) (by norm_num) (by norm_num) (by norm_num)

/-- Premica y = (K/V)x + 1/V: pri x = 1/[S] da 1/v₀, na osi y ima vrednost 1/V, naklon K/V, ničlo pa samo pri x = −1/K.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#diagram
besedilo: »Točke ležijo na premici. Odsek na osi $y$ je $1/V_\mathrm{max}$, naklon je $K_\mathrm{M}/V_\mathrm{max}$, presečišče z osjo $x$ pa je pri $-1/K_\mathrm{M}$.« -/
theorem diagram {V K : ℝ} (hV : 0 < V) (hK : 0 < K) (y : ℝ → ℝ) (hy : ∀ x, y x = K / V * x + 1 / V) : (∀ S, 0 < S → 1 / mm V K S = y (1 / S)) ∧ y 0 = 1 / V ∧
    (∀ a b, a ≠ b → (y a - y b) / (a - b) = K / V) ∧ ∀ x, y x = 0 ↔ x = -1 / K := by
  refine ⟨fun S hS => by rw [hy]; exact (lb hV hK hS).1.trans (lb hV hK hS).2, by rw [hy]; ring, fun a b h => ?_, fun x => ?_⟩
  · rw [hy, hy, div_eq_iff (sub_ne_zero.2 h)]; ring
  · rw [hy, eq_div_iff hK.ne']; field_simp; constructor <;> intro h <;> linarith
example := (diagram (V := 120) (K := 2) (by norm_num) (by norm_num) _ (fun _ => rfl)).1 3 (by norm_num)

/-! ## Reverzibilna inhibicija -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#vrsta-kompetitivna
besedilo: »| kompetitivna | na prost $E$, v aktivno mesto | $\alpha K_\mathrm{M}$ (raste) | ostane |« -/
theorem vrsta_kompetitivna {k₁ kr k₂ Et S I Ki E ES EI v : ℝ} (h : Komp k₁ kr k₂ Et S I Ki E ES EI v) :
    v = mm (k₂ * Et) (alfa I Ki * KM k₁ kr k₂) S ∧ KM k₁ kr k₂ < alfa I Ki * KM k₁ kr k₂ := by
  have a := komp_v h
  exact ⟨a.2.2.2, lt_mul_of_one_lt_left (KM_poz h.k1 h.km h.k2) a.1⟩
example := vrsta_kompetitivna komp_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#vrsta-nekompetitivna
besedilo: »| nekompetitivna | na $E$ in $ES$ enako, drugje | ostane | $V_\mathrm{max}/\alpha$ (pada) |« -/
theorem vrsta_nekompetitivna {k₁ kr k₂ Et S I Ki E ES EI ESI v : ℝ} (h : Mes k₁ kr k₂ Et S I Ki Ki E ES EI ESI v) :
    v = mm (k₂ * Et / alfa I Ki) (KM k₁ kr k₂) S ∧ k₂ * Et / alfa I Ki < k₂ * Et := by
  have a := nekomp_v h
  exact ⟨a.2, div_lt_self (mul_pos h.k2 h.et) a.1⟩
example := vrsta_nekompetitivna mes_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#vrsta-akompetitivna
besedilo: »| akompetitivna | samo na $ES$ | $K_\mathrm{M}/\alpha'$ (pada) | $V_\mathrm{max}/\alpha'$ (pada) |« -/
theorem vrsta_akompetitivna {k₁ kr k₂ Et S I Ki' E ES ESI v : ℝ} (h : Akomp k₁ kr k₂ Et S I Ki' E ES ESI v) :
    v = mm (k₂ * Et / alfa I Ki') (KM k₁ kr k₂ / alfa I Ki') S ∧ KM k₁ kr k₂ / alfa I Ki' < KM k₁ kr k₂ ∧ k₂ * Et / alfa I Ki' < k₂ * Et :=
  ⟨akomp_mm h, div_lt_self (KM_poz h.k1 h.km h.k2) (akomp_v h).1, div_lt_self (mul_pos h.k2 h.et) (akomp_v h).1⟩
example := vrsta_akompetitivna akomp_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#komp-izpeljava
besedilo: »Bilanca encima je zdaj $[E]_\mathrm{t} = [E] + [ES] + [EI] = \alpha[E] + [ES]$. Stacionarno stanje za $ES$ še vedno da $[E] = K_\mathrm{M}[ES]/[S]$. Vstavimo: $[E]_\mathrm{t} = [ES]\left(\dfrac{\alpha K_\mathrm{M}}{[S]} + 1\right)$« -/
theorem komp_izpeljava {k₁ kr k₂ Et S I Ki E ES EI v : ℝ} (h : Komp k₁ kr k₂ Et S I Ki E ES EI v) : Et = E + ES + EI ∧ E + ES + EI = alfa I Ki * E + ES ∧
    E = KM k₁ kr k₂ * ES / S ∧ Et = ES * (alfa I Ki * KM k₁ kr k₂ / S + 1) := by
  have a := komp_v h
  have e := prost h.k1 h.s h.stac
  refine ⟨h.bil, h.bil.symm.trans a.2.2.1, e, ?_⟩
  rw [a.2.2.1]; nth_rewrite 1 [e]; ring
example := komp_izpeljava komp_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#komp-enacba
besedilo: »$$v_0 = k_2[ES] = \frac{V_\mathrm{max}[S]}{\alpha K_\mathrm{M} + [S]}$$« -/
theorem komp_enacba {k₁ kr k₂ Et S I Ki E ES EI v V α K : ℝ} (h : Komp k₁ kr k₂ Et S I Ki E ES EI v) (hV : V = k₂ * Et) (hα : α = alfa I Ki) (hK : K = KM k₁ kr k₂) :
    v = k₂ * ES ∧ k₂ * ES = V * S / (α * K + S) := by
  have a := (komp_v h).2.2.2
  exact ⟨h.hit, by rw [← h.hit, a, hV, hα, hK, mm]⟩
example := komp_enacba komp_je rfl rfl rfl

/-- Hitrost s kompetitivnim inhibitorjem je MM-hitrost s K_M, pomnoženo z α, in isto V_max; ko [S] raste čez vse meje, se bliža V_max.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#komp-limita
besedilo: »Inhibitor torej le pomnoži $K_\mathrm{M}$ z $\alpha$; pri $[S] \to \infty$ je $v_0 \to V_\mathrm{max}$.« -/
theorem komp_limita {V K a : ℝ} (hK : 0 < K) (ha : 0 < a) : (∀ S, V * S / (a * K + S) = mm V (a * K) S) ∧ Tendsto (fun S => V * S / (a * K + S)) atTop (𝓝 V) :=
  ⟨fun _ => rfl, lim (mul_pos ha hK)⟩
example := komp_limita (V := 1) (K := 2) (a := 3) (by norm_num) (by norm_num)

/-- Premici 1/v₀ brez inhibitorja in z njim (α > 1): pri kompetitivni imata skupno točko samo pri x = 0 (vrednost 1/V), pri nekompetitivni samo pri x = −1/K (vrednost 0),
pri akompetitivni imata enak naklon in nobene skupne točke.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#preseki
besedilo: »Pri kompetitivni se premice z inhibitorjem in brez njega sekajo na osi $y$ (enak $1/V_\mathrm{max}$). Pri nekompetitivni se sekajo na osi $x$ (enak $-1/K_\mathrm{M}$). Pri akompetitivni so vzporedne (enak naklon).« -/
theorem preseki {V K a : ℝ} (hV : 0 < V) (hK : 0 < K) (ha : 1 < a) :
    (∀ x, K / V * x + 1 / V = a * K / V * x + 1 / V ↔ x = 0) ∧
    (∀ x, K / V * x + 1 / V = K / (V / a) * x + 1 / (V / a) ↔ x = -1 / K) ∧ K / V * (-1 / K) + 1 / V = 0 ∧
    K / a / (V / a) = K / V ∧ ∀ x, K / V * x + 1 / V ≠ K / a / (V / a) * x + 1 / (V / a) := by
  have a0 : 0 < a := by linarith
  have e : K / a / (V / a) = K / V := by field_simp
  refine ⟨fun x => ?_, fun x => ?_, by field_simp; norm_num, e, fun x => ?_⟩
  · constructor
    · intro h
      have : (a - 1) * (K / V) * x = 0 := by linear_combination -h
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h (mul_pos (by linarith) (div_pos hK hV)).ne'
      · exact h
    · rintro rfl; ring
  · rw [eq_div_iff hK.ne']
    constructor
    · intro h
      have : (a - 1) * (1 / V) * (x * K + 1) = 0 := by field_simp at h ⊢; linarith
      rcases mul_eq_zero.1 this with h | h
      · exact absurd h (mul_pos (by linarith) (by positivity)).ne'
      · linarith
    · intro h; field_simp; linear_combination (1 - a) * h
  · rw [e]; intro h
    have : 1 / V = 1 / (V / a) := by linarith
    field_simp at this; linarith
example := preseki (V := 120) (K := 2) (a := 3) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 1 -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p1-obrazec
besedilo: »$v_0 = \dfrac{V_\mathrm{max}\,[S]}{K_\mathrm{M} + [S]}$« -/
theorem p1_obrazec {k₁ kr k₂ Et S E ES v V K : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (hV : V = k₂ * Et) (hK : K = KM k₁ kr k₂) : v = V * S / (K + S) := mm_enacba h hV hK
example := p1_obrazec shema_je rfl rfl

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p1-hitrost
besedilo: »$v_0 = \dfrac{120 \cdot 3}{5}\,\mu\mathrm{mol/min} = 72\,\mu\mathrm{mol/min}$.« -/
theorem p1_hitrost {V K S : ℝ} (hV : V = 120) (hK : K = 2) (hS : S = 3) : mm V K S = 120 * 3 / 5 ∧ mm V K S = 72 := by subst hV hK hS; norm_num [mm]
example := p1_hitrost rfl rfl rfl

/-- Splošno: [S] > K_M natanko tedaj, ko je v₀ > V_max/2; v primeru je 72 natanko 60 % od 120.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p1-smiselnost
besedilo: »$[S] > K_\mathrm{M}$, zato mora biti $v_0$ več kot polovica $V_\mathrm{max}$.« -/
theorem p1_smiselnost {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) : (K < S ↔ V / 2 < mm V K S) ∧ mm 120 2 3 = 60 / 100 * 120 := by
  have p : 0 < K + S := by positivity
  refine ⟨?_, by norm_num [mm]⟩
  rw [mm, div_lt_div_iff₀ two_pos p]
  constructor
  · intro h; nlinarith [mul_pos hV (sub_pos.2 h)]
  · intro h; by_contra k; push Not at k; nlinarith [mul_nonneg hV.le (sub_nonneg.2 k)]
example := p1_smiselnost (V := 120) (K := 2) (S := 3) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 2: K_M in V_max iz dveh meritev -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-obrazec
besedilo: »$\dfrac{1}{v_0} = \dfrac{K_\mathrm{M}}{V_\mathrm{max}}\cdot\dfrac{1}{[S]} + \dfrac{1}{V_\mathrm{max}}$« -/
theorem p2_obrazec {k₁ kr k₂ Et S E ES v V K : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (hV : V = k₂ * Et) (hK : K = KM k₁ kr k₂) : 1 / v = K / V * (1 / S) + 1 / V := by
  have q := KM_poz h.k1 h.km h.k2
  have p := mul_pos h.k2 h.et
  rw [(mm_iz h).2, hV, hK]; exact (lb p q h.s).1.trans (lb p q h.s).2
example := p2_obrazec shema_je rfl rfl

/-- Anini meritvi: v₀(1) = 50, v₀(4) = 80. -/
structure Ana (V K : ℝ) : Prop where
  v : 0 < V
  k : 0 < K
  prva : mm V K 1 = 50
  druga : mm V K 4 = 80

/-- pomozno -/
theorem ana_iff (V K : ℝ) : Ana V K ↔ V = 100 ∧ K = 1 := by
  constructor
  · intro h
    have a := h.prva
    have b := h.druga
    have p := h.k
    rw [mm, div_eq_iff (by positivity)] at a b
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> norm_num [mm]
/-- pomozno -/
theorem ana_je : Ana 100 1 := (ana_iff _ _).2 ⟨rfl, rfl⟩

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-reciprocne
besedilo: »Recipročne vrednosti: $1/[S]_1 = 1\,\mathrm{mM^{-1}}$, $1/v_1 = 0{,}02\,\mathrm{s/\mu M}$; $1/[S]_2 = 0{,}25\,\mathrm{mM^{-1}}$, $1/v_2 = 0{,}0125\,\mathrm{s/\mu M}$.« -/
theorem p2_reciprocne {V K : ℝ} (h : Ana V K) : (1 / 1 : ℝ) = 1 ∧ 1 / mm V K 1 = 0.02 ∧ (1 / 4 : ℝ) = 0.25 ∧ 1 / mm V K 4 = 0.0125 := by rw [h.prva, h.druga]; norm_num
example := p2_reciprocne ana_je

/-- Naklon premice skozi točki (1/[S], 1/v₀) je K_M/V_max; iz meritev je 0,01.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-naklon
besedilo: »Naklon premice skozi obe točki: $\dfrac{0{,}02 - 0{,}0125}{1 - 0{,}25} = \dfrac{0{,}0075}{0{,}75} = 0{,}01\,\mathrm{mM\cdot s/\mu M}$.« -/
theorem p2_naklon {V K : ℝ} (h : Ana V K) : K / V = (1 / mm V K 1 - 1 / mm V K 4) / (1 / 1 - 1 / 4) ∧ (1 / mm V K 1 - 1 / mm V K 4) / (1 / 1 - 1 / 4) = (0.02 - 0.0125) / (1 - 0.25) ∧
    ((0.02 - 0.0125) / (1 - 0.25) : ℝ) = 0.0075 / 0.75 ∧ (0.0075 / 0.75 : ℝ) = 0.01 := by
  have d := (dve h.v h.k one_pos four_pos rfl rfl).1
  refine ⟨?_, by rw [h.prva, h.druga]; norm_num, by norm_num, by norm_num⟩
  rw [d, mul_div_cancel_right₀ _ (by norm_num)]
example := p2_naklon ana_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-odsek
besedilo: »Odsek na osi $y$: $0{,}02 - 0{,}01 \cdot 1 = 0{,}01\,\mathrm{s/\mu M}$. To je $1/V_\mathrm{max}$, zato $V_\mathrm{max} = 100\,\mu\mathrm{M/s}$.« -/
theorem p2_odsek {V K : ℝ} (h : Ana V K) : 1 / V = 1 / mm V K 1 - K / V * (1 / 1) ∧ 1 / mm V K 1 - K / V * (1 / 1) = 0.02 - 0.01 * 1 ∧ (0.02 - 0.01 * 1 : ℝ) = 0.01 ∧ V = 100 := by
  have d := (dve h.v h.k one_pos four_pos rfl rfl).2
  have n := p2_naklon h
  refine ⟨d.symm, ?_, by norm_num, ((ana_iff _ _).1 h).1⟩
  rw [n.1, n.2.1, h.prva]; norm_num
example := p2_odsek ana_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-km
besedilo: »Naklon je $K_\mathrm{M}/V_\mathrm{max}$, zato $K_\mathrm{M} = 0{,}01 \cdot 100 = 1\,\mathrm{mM}$.« -/
theorem p2_km {V K : ℝ} (h : Ana V K) : K / V = 0.01 ∧ K = 0.01 * 100 ∧ K = 1 := by
  obtain ⟨rfl, rfl⟩ := (ana_iff _ _).1 h
  norm_num
example := p2_km ana_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-preizkus
besedilo: »Preverimo: pri $[S] = K_\mathrm{M} = 1\,\mathrm{mM}$ smo izmerili $50\,\mu\mathrm{M/s}$, kar je res polovica od $100\,\mu\mathrm{M/s}$.« -/
theorem p2_preizkus {V K : ℝ} (h : Ana V K) : K = 1 ∧ mm V K K = 50 ∧ (50 : ℝ) = 100 / 2 := by
  obtain ⟨rfl, rfl⟩ := (ana_iff _ _).1 h
  norm_num [mm]
example := p2_preizkus ana_je

/-- Meritvama ustreza natanko en par (V_max, K_M).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p2-odgovor
besedilo: »Odgovor: $V_\mathrm{max} = 100\,\mu\mathrm{M/s}$ in $K_\mathrm{M} = 1\,\mathrm{mM}$.« -/
theorem p2_odgovor (V K : ℝ) : Ana V K ↔ V = 100 ∧ K = 1 := ana_iff V K

/-! ## Primer 3: kompetitivni inhibitor -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-obrazec
besedilo: »$\alpha = 1 + \dfrac{[I]}{K_\mathrm{i}}$, $\quad v_0 = \dfrac{V_\mathrm{max}\,[S]}{\alpha K_\mathrm{M} + [S]}$« -/
theorem p3_obrazec {k₁ kr k₂ Et S I Ki E ES EI v V K α : ℝ} (h : Komp k₁ kr k₂ Et S I Ki E ES EI v) (hV : V = k₂ * Et) (hK : K = KM k₁ kr k₂) (hα : α = 1 + I / Ki) :
    v = V * S / (α * K + S) := by rw [h.hit]; exact (komp_enacba h hV hα hK).2
example := p3_obrazec komp_je rfl rfl rfl

/-- Obrnjena oblika (za 0 ≤ v₀ < V_max natanko ena koncentracija).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-obrnjena
besedilo: »Obrnjena oblika: $[S] = \dfrac{\alpha K_\mathrm{M}\,v_0}{V_\mathrm{max} - v_0}$« -/
theorem p3_obrnjena {V K α S v : ℝ} (hK : 0 < K) (hα : 0 < α) (hS : 0 ≤ S) (hv : v < V) : v = mm V (α * K) S ↔ S = α * K * v / (V - v) := by
  rw [eq_comm]; exact obrni (mul_pos hα hK) hS hv
example := p3_obrnjena (V := 120) (K := 2) (α := 3) (S := 9) (v := 72) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-alfa
besedilo: »Faktor: $\alpha = 1 + \dfrac{0{,}5}{0{,}25} = 3$.« -/
theorem p3_alfa {I Ki : ℝ} (hI : I = 0.5) (hK : Ki = 0.25) : alfa I Ki = 1 + 0.5 / 0.25 ∧ alfa I Ki = 3 := by subst hI hK; norm_num [alfa]
example := p3_alfa rfl rfl

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-navidezna
besedilo: »Navidezna $K_\mathrm{M}$: $\alpha K_\mathrm{M} = 3 \cdot 2 = 6\,\mathrm{mM}$.« -/
theorem p3_navidezna {I Ki K : ℝ} (hI : I = 0.5) (hK : Ki = 0.25) (h : K = 2) : alfa I Ki * K = 3 * 2 ∧ alfa I Ki * K = 6 := by rw [(p3_alfa hI hK).2, h]; norm_num
example := p3_navidezna rfl rfl rfl

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-hitrost
besedilo: »$v_0 = \dfrac{120 \cdot 3}{6 + 3}\,\mu\mathrm{mol/min} = 40\,\mu\mathrm{mol/min}$. Hitrost je padla z $72$ na $40\,\mu\mathrm{mol/min}$.« -/
theorem p3_hitrost {I Ki V K S : ℝ} (hI : I = 0.5) (hi : Ki = 0.25) (hV : V = 120) (hK : K = 2) (hS : S = 3) : mm V (alfa I Ki * K) S = 120 * 3 / (6 + 3) ∧
    mm V (alfa I Ki * K) S = 40 ∧ mm V K S = 72 := by rw [(p3_navidezna hI hi hK).2]; subst hV hK hS; norm_num [mm]
example := p3_hitrost rfl rfl rfl rfl rfl

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-izrazi
besedilo: »$v_0(\alpha K_\mathrm{M} + [S]) = V_\mathrm{max}[S]$, od tod $[S] = \dfrac{\alpha K_\mathrm{M}\,v_0}{V_\mathrm{max} - v_0}$.« -/
theorem p3_izrazi {V K α S v : ℝ} (hv : v < V) : v * (α * K + S) = V * S ↔ S = α * K * v / (V - v) := by
  rw [eq_div_iff (by linarith)]; constructor <;> intro h <;> linarith
example := p3_izrazi (V := 120) (K := 2) (α := 3) (S := 9) (v := 72) (by norm_num)

/-- Edina koncentracija, pri kateri je ob α·K_M = 6 hitrost 72, je 9.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-koncentracija
besedilo: »$[S] = \dfrac{6 \cdot 72}{120 - 72}\,\mathrm{mM} = 9\,\mathrm{mM}$.« -/
theorem p3_koncentracija {S : ℝ} (hS : 0 ≤ S) : (mm 120 6 S = 72 ↔ S = 6 * 72 / (120 - 72)) ∧ (6 * 72 / (120 - 72) : ℝ) = 9 := ⟨obrni (by norm_num) hS (by norm_num), by norm_num⟩
example := p3_koncentracija (S := 9) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-polovicna
besedilo: »Polovična hitrost: iz $36(\alpha K_\mathrm{M} + 3) = 120 \cdot 3$ sledi $\alpha K_\mathrm{M} + 3 = 10$, torej $\alpha K_\mathrm{M} = 7\,\mathrm{mM}$ in $\alpha = 3{,}5$.« -/
theorem p3_polovicna {α K : ℝ} (hK : K = 2) : 36 * (α * K + 3) = 120 * 3 ↔ α * K + 3 = 10 ∧ α * K = 7 ∧ α = 3.5 := by
  subst hK
  constructor
  · intro h; refine ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h, -, -⟩; linarith
example := p3_polovicna (α := 3.5) (K := 2) rfl

/-- Koncentracija inhibitorja, pri kateri hitrost pade na polovico, je Kᵢ(1 + [S]/K_M).
pomozno -/
theorem ic50 {V K S I Ki : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 < S) (hI : 0 ≤ I) (hi : 0 < Ki) : mm V (alfa I Ki * K) S = mm V K S / 2 ↔ I = Ki * (1 + S / K) := by
  have a : 0 < alfa I Ki := by unfold alfa; positivity
  have p : 0 < alfa I Ki * K + S := by positivity
  have q : 0 < K + S := by positivity
  have r : 0 < V * S := by positivity
  have e : mm V (alfa I Ki * K) S = mm V K S / 2 ↔ alfa I Ki * K + S = 2 * (K + S) := by
    rw [mm, mm, div_div, div_eq_div_iff p.ne' (by positivity)]
    constructor
    · intro h; exact mul_left_cancel₀ r.ne' (by linarith)
    · intro h; rw [h]; ring
  rw [e, alfa]; field_simp; constructor <;> intro h <;> linarith

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-inhibitor
besedilo: »Iz $\alpha = 1 + [I]/K_\mathrm{i}$: $[I] = (\alpha - 1)K_\mathrm{i} = 2{,}5 \cdot 0{,}25\,\mathrm{mM} = 0{,}625\,\mathrm{mM}$. To je $K_\mathrm{i}(1 + [S]/K_\mathrm{M})$: koncentracija za polovično zaviranje je odvisna od $[S]$.« -/
theorem p3_inhibitor {I Ki K S V : ℝ} (hI : 0 ≤ I) (hi : Ki = 0.25) (hK : K = 2) (hS : S = 3) (hV : V = 120) : (alfa I Ki = 3.5 ↔ I = (3.5 - 1) * Ki) ∧ ((3.5 - 1) * 0.25 : ℝ) = 2.5 * 0.25 ∧
    (2.5 * 0.25 : ℝ) = 0.625 ∧ (mm V (alfa I Ki * K) S = 36 ↔ I = 0.625) ∧ 0.625 = Ki * (1 + S / K) ∧ ∀ V' K' S' I' Ki' : ℝ, 0 < V' → 0 < K' → 0 < S' → 0 ≤ I' → 0 < Ki' →
      (mm V' (alfa I' Ki' * K') S' = mm V' K' S' / 2 ↔ I' = Ki' * (1 + S' / K')) := by
  subst hi hK hS hV
  have x := ic50 (V := 120) (K := 2) (S := 3) (I := I) (Ki := 0.25) (by norm_num) (by norm_num) (by norm_num) hI (by norm_num)
  rw [show mm 120 2 3 / 2 = 36 by norm_num [mm], show (0.25 * (1 + 3 / 2) : ℝ) = 0.625 by norm_num] at x
  refine ⟨?_, by norm_num, by norm_num, x, by norm_num, fun V' K' S' I' Ki' a b c d e => ic50 a b c d e⟩
  rw [alfa]; constructor <;> intro h
  · have := (div_eq_iff (by norm_num)).1 (eq_sub_of_add_eq' h); linarith
  · rw [h]; norm_num
example := (p3_inhibitor (I := 0.625) (by norm_num) rfl rfl rfl rfl).2.2.2.2.2 1 1 1 1 1 one_pos one_pos one_pos zero_le_one one_pos

/-- Ob kompetitivnem inhibitorju z α = 3 je hitrost pri [S] = 3 enaka 40; hitrost 72 (brez inhibitorja pri [S] = 3) doseže natanko pri [S] = 9 = 3·3 (splošno: α-krat večja [S]);
polovico prvotne hitrosti da [I] = 0,625 ≈ 0,63 (zaokroženo točno na polovici, zato meja z ≤).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p3-odgovor
besedilo: »Odgovor: z inhibitorjem je $v_0 = 40\,\mu\mathrm{mol/min}$. Za prvotnih $72\,\mu\mathrm{mol/min}$ potrebujemo $[S] = 9\,\mathrm{mM}$, trikrat več kot brez inhibitorja (kar je ravno $\alpha$). Hitrost se razpolovi pri $[I] \approx 0{,}63\,\mathrm{mM}$.« -/
theorem p3_odgovor {S I : ℝ} (hS : 0 ≤ S) (hI : 0 ≤ I) : mm 120 (alfa 0.5 0.25 * 2) 3 = 40 ∧ mm 120 2 3 = 72 ∧ (mm 120 (alfa 0.5 0.25 * 2) S = 72 ↔ S = 9) ∧ (9 : ℝ) = 3 * 3 ∧ alfa 0.5 0.25 = 3 ∧
    (∀ V K a x : ℝ, 0 < a → mm V (a * K) (a * x) = mm V K x) ∧ (mm 120 (alfa I 0.25 * 2) 3 = 72 / 2 ↔ I = 0.625) ∧ |(0.625 : ℝ) - 0.63| ≤ 0.005 := by
  have a : alfa 0.5 0.25 = 3 := (p3_alfa rfl rfl).2
  have c := p3_koncentracija hS
  have b := (p3_inhibitor hI rfl rfl rfl rfl (Ki := 0.25)).2.2.2.1
  rw [c.2] at c
  refine ⟨by rw [a]; norm_num [mm], by norm_num [mm], by rw [a, show (3 * 2 : ℝ) = 6 by norm_num]; exact c.1, by norm_num, a, fun V K x y h => ?_, by rw [show (72 / 2 : ℝ) = 36 by norm_num]; exact b,
    by rw [abs_le]; constructor <;> norm_num⟩
  rw [mm, mm, ← mul_add, mul_left_comm, mul_div_mul_left _ _ h.ne']
example := (p3_odgovor (S := 9) (I := 0.625) (by norm_num) (by norm_num)).2.2.2.2.2.1 120 2 3 3 (by norm_num)

/-! ## Primer 4: nekompetitivni inhibitor -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p4-obrazec
besedilo: »$\alpha = 1 + \dfrac{[I]}{K_\mathrm{i}}$, $\quad v_0 = \dfrac{(V_\mathrm{max}/\alpha)\,[S]}{K_\mathrm{M} + [S]}$« -/
theorem p4_obrazec {k₁ kr k₂ Et S I Ki E ES EI ESI v V K α : ℝ} (h : Mes k₁ kr k₂ Et S I Ki Ki E ES EI ESI v) (hV : V = k₂ * Et) (hK : K = KM k₁ kr k₂) (hα : α = 1 + I / Ki) :
    v = V / α * S / (K + S) := by rw [hV, hK, hα]; exact (nekomp_v h).2
example := p4_obrazec mes_je rfl rfl rfl

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p4-alfa
besedilo: »Ker je $[I] = K_\mathrm{i}$, je $\alpha = 1 + 1 = 2$.« -/
theorem p4_alfa {I Ki : ℝ} (h : Ki ≠ 0) (hI : I = Ki) : alfa I Ki = 1 + 1 ∧ alfa I Ki = 2 := by rw [alfa, hI, div_self h]; norm_num
example := p4_alfa one_ne_zero rfl

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p4-navidezna
besedilo: »Pri nekompetitivni inhibiciji $K_\mathrm{M}$ ostane $2\,\mathrm{mM}$, navidezna $V_\mathrm{max}$ pa je $120/2 = 60\,\mu\mathrm{mol/min}$.« -/
theorem p4_navidezna {k₁ kr k₂ Et S I Ki E ES EI ESI v : ℝ} (h : Mes k₁ kr k₂ Et S I Ki Ki E ES EI ESI v) (hI : I = Ki) (hV : k₂ * Et = 120) (hK : KM k₁ kr k₂ = 2) :
    v = mm (120 / 2) 2 S ∧ (120 / 2 : ℝ) = 60 := by
  have a := (nekomp_v h).2
  rw [hV, hK, (p4_alfa h.ki.ne' hI).2] at a
  exact ⟨a, by norm_num⟩

/-- Izpolnljivost: Et = 120, K_M = 2, [S] = 2.
pomozno -/
theorem p4_je : Mes 1 1 1 120 2 1 1 1 30 30 30 30 30 := by constructor <;> norm_num
example := p4_navidezna p4_je rfl (by norm_num) KM111

/-- Hitrost pri [S] = 3 je 36 = 72/2; pri trikratni [S] je približno 49, pri vsaki [S] pa pod 60 (limita je 60).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#p4-hitrost
besedilo: »$v_0 = 36\,\mu\mathrm{mol/min}$, natanko polovica od $72$. Potrojena $[S]$ bi hitrost le malo dvignila (na $\approx 49\,\mu\mathrm{mol/min}$), škode pa ne bi popravila: tudi pri zelo veliki $[S]$ bi encim dosegel le $60\,\mu\mathrm{mol/min}$.« -/
theorem p4_hitrost : mm 60 2 3 = 36 ∧ mm 60 2 3 = 72 / 2 ∧ mm 120 2 3 = 72 ∧ |mm 60 2 (3 * 3) - 49| < 0.5 ∧ (∀ S, 0 ≤ S → mm 60 2 S < 60) ∧ Tendsto (mm 60 2) atTop (𝓝 60) := by
  refine ⟨by norm_num [mm], by norm_num [mm], by norm_num [mm], by norm_num [mm, abs_lt], fun S hS => pod (by norm_num) (by norm_num) hS, lim (by norm_num)⟩
example := p4_hitrost.2.2.2.2.1 9 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#napaka-km
besedilo: »$K_\mathrm{M}$ ni hitrost, ampak koncentracija substrata, pri kateri je $v_0 = V_\mathrm{max}/2$.« -/
theorem napaka_km {k₁ kr k₂ Et S E ES v : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) : v = k₂ * Et / 2 ↔ S = KM k₁ kr k₂ := by
  rw [(mm_iz h).2]; exact pol (mul_pos h.k2 h.et) (KM_poz h.k1 h.km h.k2) h.s.le
example := napaka_km shema_je

/-- Ista reakcija (iste konstante hitrosti) z dvema količinama encima: spremeni se V_max = k₂[E]t, K_M je v obeh enačbah isti.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#napaka-encim
besedilo: »Količina encima spremeni le $V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$. $K_\mathrm{M}$ je lastnost para encim–substrat in je od $[E]_\mathrm{t}$ neodvisna.« -/
theorem napaka_encim {k₁ kr k₂ Et Et' S E ES v E' ES' v' : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (h' : Shema k₁ kr k₂ Et' S E' ES' v') :
    v = mm (k₂ * Et) (KM k₁ kr k₂) S ∧ v' = mm (k₂ * Et') (KM k₁ kr k₂) S ∧ (k₂ * Et = k₂ * Et' ↔ Et = Et') :=
  ⟨(mm_iz h).2, (mm_iz h').2, mul_right_inj' h.k2.ne'⟩

/-- Dvojna količina encima.
pomozno -/
theorem shema_je2 : Shema 1 1 1 4 2 2 2 2 := by constructor <;> norm_num
example := napaka_encim shema_je shema_je2

/-- Enačba, limita V_max in strogo naraščanje.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#povzetek-mm
besedilo: »Michaelis-Mentenova enačba: $v_0 = \dfrac{V_\mathrm{max}[S]}{K_\mathrm{M} + [S]}$; graf je hiperbola, ki se približuje $V_\mathrm{max}$.« -/
theorem povzetek_mm {k₁ kr k₂ Et S E ES v : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) : v = k₂ * Et * S / (KM k₁ kr k₂ + S) ∧ Tendsto (mm (k₂ * Et) (KM k₁ kr k₂)) atTop (𝓝 (k₂ * Et)) ∧
    ∀ x y, 0 ≤ x → x < y → mm (k₂ * Et) (KM k₁ kr k₂) x < mm (k₂ * Et) (KM k₁ kr k₂) y :=
  ⟨(mm_iz h).2, lim (KM_poz h.k1 h.km h.k2), fun _ _ hx hxy => raste (mul_pos h.k2 h.et) (KM_poz h.k1 h.km h.k2) hx hxy⟩
example := (povzetek_mm shema_je).2.2 1 2 zero_le_one one_lt_two

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#povzetek-km
besedilo: »$K_\mathrm{M}$ je $[S]$, pri kateri je $v_0 = V_\mathrm{max}/2$« -/
theorem povzetek_km {V K S : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 ≤ S) : mm V K S = V / 2 ↔ S = K := pol hV hK hS
example := povzetek_km (V := 120) (K := 2) (S := 2) (by norm_num) (by norm_num) (by norm_num)

/-- Premica dvojnega recipročnega diagrama: vrednost pri x = 0 in naklon.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#povzetek-diagram
besedilo: »Dvojni recipročni diagram: odsek na osi $y$ je $1/V_\mathrm{max}$, naklon $K_\mathrm{M}/V_\mathrm{max}$.« -/
theorem povzetek_diagram {V K : ℝ} (hV : 0 < V) (hK : 0 < K) : ∃ y : ℝ → ℝ, (∀ S, 0 < S → 1 / mm V K S = y (1 / S)) ∧ y 0 = 1 / V ∧ ∀ a b, y a - y b = K / V * (a - b) :=
  ⟨fun x => K / V * x + 1 / V, fun S hS => (lb hV hK hS).1.trans (lb hV hK hS).2, by ring, fun a b => by ring⟩
example := povzetek_diagram (V := 120) (K := 2) (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#povzetek-inhibicija
besedilo: »Kompetitivna: $K_\mathrm{M} \to \alpha K_\mathrm{M}$, $V_\mathrm{max}$ ostane. Nekompetitivna: $V_\mathrm{max} \to V_\mathrm{max}/\alpha$, $K_\mathrm{M}$ ostane. Akompetitivna: oba padeta za $\alpha'$.« -/
theorem povzetek_inhibicija {k₁ kr k₂ Et S I Ki E₁ ES₁ EI₁ v₁ E₂ ES₂ EI₂ ESI₂ v₂ Ki' E₃ ES₃ ESI₃ v₃ : ℝ} (h : Komp k₁ kr k₂ Et S I Ki E₁ ES₁ EI₁ v₁)
    (h' : Mes k₁ kr k₂ Et S I Ki Ki E₂ ES₂ EI₂ ESI₂ v₂) (h'' : Akomp k₁ kr k₂ Et S I Ki' E₃ ES₃ ESI₃ v₃) :
    v₁ = mm (k₂ * Et) (alfa I Ki * KM k₁ kr k₂) S ∧ v₂ = mm (k₂ * Et / alfa I Ki) (KM k₁ kr k₂) S ∧ v₃ = mm (k₂ * Et / alfa I Ki') (KM k₁ kr k₂ / alfa I Ki') S ∧ 1 < alfa I Ki' :=
  ⟨(komp_v h).2.2.2, (nekomp_v h').2, akomp_mm h'', (akomp_v h'').1⟩

/-- Priče z istimi konstantami in skupnim encimom 12.
pomozno -/
theorem inh_je : Komp 1 1 1 12 2 1 1 4 4 4 4 ∧ Mes 1 1 1 12 2 1 1 1 3 3 3 3 3 ∧ Akomp 1 1 1 12 2 1 1 4 4 4 4 := by refine ⟨?_, ?_, ?_⟩ <;> constructor <;> norm_num
example := povzetek_inhibicija inh_je.1 inh_je.2.1 inh_je.2.2

/-! ## Naloga 1 -/

/-- Meritve brez inhibitorja: v₀(2) = 60, v₀(6) = 90. -/
structure Brez (V K : ℝ) : Prop where
  v : 0 < V
  k : 0 < K
  prva : mm V K 2 = 60
  druga : mm V K 6 = 90
/-- Meritve z inhibitorjem: v₀(2) = 30, v₀(6) = 60; V in K sta navidezni konstanti. -/
structure Zinh (V K : ℝ) : Prop where
  v : 0 < V
  k : 0 < K
  prva : mm V K 2 = 30
  druga : mm V K 6 = 60

/-- pomozno -/
theorem brez_iff (V K : ℝ) : Brez V K ↔ V = 120 ∧ K = 2 := by
  constructor
  · intro h
    have a := h.prva
    have b := h.druga
    have p := h.k
    rw [mm, div_eq_iff (by positivity)] at a b
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> norm_num [mm]
/-- pomozno -/
theorem zinh_iff (V K : ℝ) : Zinh V K ↔ V = 120 ∧ K = 6 := by
  constructor
  · intro h
    have a := h.prva
    have b := h.druga
    have p := h.k
    rw [mm, div_eq_iff (by positivity)] at a b
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; constructor <;> norm_num [mm]
/-- pomozno -/
theorem brez_je : Brez 120 2 := (brez_iff _ _).2 ⟨rfl, rfl⟩
/-- pomozno -/
theorem zinh_je : Zinh 120 6 := (zinh_iff _ _).2 ⟨rfl, rfl⟩

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-tocki
besedilo: »točki $(1/[S],\,1/v_0) = (0{,}5;\ 0{,}016667)$« -/
theorem n1_tocki {V K : ℝ} (h : Brez V K) : (1 / 2 : ℝ) = 0.5 ∧ |1 / mm V K 2 - 0.016667| < 0.0000005 ∧ |(1 / 6 : ℝ) - 0.16667| < 0.000005 ∧ |1 / mm V K 6 - 0.011111| < 0.0000005 := by
  rw [h.prva, h.druga]; norm_num [abs_lt]
example := n1_tocki brez_je

/-- Naklon K_M/V_max = 1/60 in odsek 1/V_max = 1/120 iz obeh točk; od tod V_max = 120 in K_M = 2 (natančno). Količnik zaokroženih členov je 0,016668; odsek, V_max in K_M iz zaokroženih členov dajo zapisane vrednosti.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-naklon
besedilo: »Naklon $= \dfrac{0{,}016667 - 0{,}011111}{0{,}5 - 0{,}16667} \approx 0{,}016668$ (nezaokroženo $1/60 \approx 0{,}016667$); odsek $= 0{,}016667 - 0{,}016667 \cdot 0{,}5 \approx 0{,}008333$. Zato $V_\mathrm{max} = 1/0{,}008333 \approx 120\,\mu\mathrm{M/min}$ in $K_\mathrm{M} = 0{,}016667 \cdot 120 \approx 2{,}0\,\mathrm{mM}$.« -/
theorem n1_naklon {V K : ℝ} (h : Brez V K) : (1 / mm V K 2 - 1 / mm V K 6) / (1 / 2 - 1 / 6) = K / V ∧ |K / V - 0.016667| < 0.0000005 ∧ 1 / mm V K 2 - K / V * (1 / 2) = 1 / V ∧
    |1 / V - 0.008333| < 0.0000005 ∧ |((0.016667 - 0.011111) / (0.5 - 0.16667) : ℝ) - 0.016668| < 0.0000005 ∧ |(0.016667 - 0.016667 * 0.5 : ℝ) - 0.008333| ≤ 0.0000005 ∧
    V = 120 ∧ K = 2 ∧ |(1 / 0.008333 : ℝ) - 120| < 0.5 ∧ |(0.016667 * 120 : ℝ) - 2.0| < 0.05 := by
  have d := dve h.v h.k two_pos (show (0 : ℝ) < 6 by norm_num) rfl rfl
  obtain ⟨rfl, rfl⟩ := (brez_iff _ _).1 h
  refine ⟨by rw [d.1, mul_div_cancel_right₀ _ (by norm_num)], ?_, d.2, ?_, ?_, ?_, rfl, rfl, ?_, ?_⟩ <;> norm_num [abs_lt, abs_le]
example := n1_naklon brez_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-z-inhibitorjem
besedilo: »točki $(0{,}5;\ 0{,}033333)$ in $(0{,}16667;\ 0{,}016667)$; naklon $= \dfrac{0{,}016667}{0{,}33333} = 0{,}05$, odsek $= 0{,}033333 - 0{,}025 \approx 0{,}008333$.« -/
theorem n1_z_inhibitorjem {V K : ℝ} (h : Zinh V K) : (|1 / mm V K 2 - 0.033333| < 0.0000005 ∧ |1 / mm V K 6 - 0.016667| < 0.0000005) ∧ (1 / mm V K 2 - 1 / mm V K 6) / (1 / 2 - 1 / 6) = K / V ∧
    K / V = 0.05 ∧ |(0.016667 / 0.33333 : ℝ) - 0.05| < 0.005 ∧ 1 / mm V K 2 - K / V * (1 / 2) = 1 / V ∧ |1 / V - 0.008333| < 0.0000005 ∧ |(0.033333 - 0.025 : ℝ) - 0.008333| < 0.0000005 := by
  have d := dve h.v h.k two_pos (show (0 : ℝ) < 6 by norm_num) rfl rfl
  refine ⟨by rw [h.prva, h.druga]; norm_num [abs_lt], by rw [d.1, mul_div_cancel_right₀ _ (by norm_num)], ?_, by norm_num [abs_lt], d.2, ?_, by norm_num⟩
  all_goals obtain ⟨rfl, rfl⟩ := (zinh_iff _ _).1 h
  all_goals norm_num [abs_lt]
example := n1_z_inhibitorjem zinh_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-navidezno
besedilo: »Navidezno: $V_\mathrm{max} \approx 120\,\mu\mathrm{M/min}$ (enak odsek), $K_\mathrm{M}' = 0{,}05 \cdot 120 = 6{,}0\,\mathrm{mM}$.« -/
theorem n1_navidezno {V K V' K' : ℝ} (h : Brez V K) (h' : Zinh V' K') : V' = 120 ∧ 1 / V' = 1 / V ∧ K' = 0.05 * 120 ∧ K' = 6.0 := by
  obtain ⟨rfl, rfl⟩ := (brez_iff _ _).1 h
  obtain ⟨rfl, rfl⟩ := (zinh_iff _ _).1 h'
  norm_num
example := n1_navidezno brez_je zinh_je

/-- V_max ostane, K_M naraste; premici imata skupno točko samo pri x = 0. Med navideznima parama (αK, V), (K, V/α), (K/α, V/α) z α > 1 ustreza samo kompetitivni, z α = 3.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-vrsta
besedilo: »$V_\mathrm{max}$ ostane, $K_\mathrm{M}$ naraste: premici se sekata na osi $y$, inhibicija je kompetitivna. $\alpha = 6{,}0/2{,}0 = 3$.« -/
theorem n1_vrsta {V K V' K' : ℝ} (h : Brez V K) (h' : Zinh V' K') : V' = V ∧ K < K' ∧ (∀ x, K / V * x + 1 / V = K' / V' * x + 1 / V' ↔ x = 0) ∧
    (∀ a, 1 < a → (V' = V ∧ K' = a * K ↔ a = 3) ∧ ¬ (V' = V / a ∧ K' = K) ∧ ¬ (V' = V / a ∧ K' = K / a)) ∧ (6.0 / 2.0 : ℝ) = 3 := by
  obtain ⟨rfl, rfl⟩ := (brez_iff _ _).1 h
  obtain ⟨rfl, rfl⟩ := (zinh_iff _ _).1 h'
  refine ⟨rfl, by norm_num, fun x => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, fun a ha => ⟨⟨fun h => by linarith [h.2], fun h => by rw [h]; norm_num⟩, ?_, ?_⟩, by norm_num⟩
  · rintro ⟨-, h⟩; norm_num at h
  · rintro ⟨h, -⟩; rw [eq_div_iff (by linarith)] at h; linarith
example := (n1_vrsta brez_je zinh_je).2.2.2.1 3 (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-ki
besedilo: »$K_\mathrm{i} = \dfrac{[I]}{\alpha - 1} = \dfrac{0{,}40}{2}\,\mathrm{mM} = 0{,}20\,\mathrm{mM}$.« -/
theorem n1_ki {I Ki : ℝ} (hI : I = 0.40) (hi : 0 < Ki) (h : alfa I Ki = 3) : Ki = I / (3 - 1) ∧ I / (3 - 1) = 0.40 / 2 ∧ Ki = 0.20 := by
  have e : I = 2 * Ki := by rw [alfa, ← eq_sub_iff_add_eq', div_eq_iff hi.ne'] at h; linarith
  refine ⟨by rw [e]; ring, by rw [hI]; norm_num, by rw [hI] at e; linarith⟩
example := n1_ki (I := 0.40) (Ki := 0.20) rfl (by norm_num) (by norm_num [alfa])

/-- V enotah M in s: V_max = 120·10⁻⁶ M na 60 s, [E]t = 20·10⁻⁹ M, V_max = k_cat[E]t.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-kcat
besedilo: »$V_\mathrm{max} = 120\,\mu\mathrm{M/min} = 2{,}0\,\mu\mathrm{M/s}$, zato $k_\mathrm{cat} = \dfrac{2{,}0 \cdot 10^{-6}}{20 \cdot 10^{-9}}\,\mathrm{s^{-1}} = 100\,\mathrm{s^{-1}}$.« -/
theorem n1_kcat {V Et k : ℝ} (hV : V = 120 * 10 ^ (-6 : ℤ) / 60) (hE : Et = 20 * 10 ^ (-9 : ℤ)) (h : V = k * Et) : V = 2.0 * 10 ^ (-6 : ℤ) ∧ k = 2.0 * 10 ^ (-6 : ℤ) / (20 * 10 ^ (-9 : ℤ)) ∧ k = 100 := by
  rw [hV, hE] at h
  norm_num at h
  refine ⟨by rw [hV]; norm_num, ?_, by linarith⟩
  norm_num; linarith
example := n1_kcat (k := 100) rfl rfl (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-ucinkovitost
besedilo: »$k_\mathrm{cat}/K_\mathrm{M} = \dfrac{100\,\mathrm{s^{-1}}}{2{,}0 \cdot 10^{-3}\,\mathrm{M}} = 5{,}0 \cdot 10^{4}\,\mathrm{M^{-1}s^{-1}}$« -/
theorem n1_ucinkovitost {k K : ℝ} (hk : k = 100) (hK : K = 2.0 * 10 ^ (-3 : ℤ)) : k / K = 100 / (2.0 * 10 ^ (-3 : ℤ)) ∧ k / K = 5.0 * 10 ^ 4 := by subst hk hK; norm_num
example := n1_ucinkovitost rfl rfl

/-- Iz obeh parov meritev, [I] = 0,40 mM in [E]t = 20 nM: konstanti brez inhibitorja in z njim, Kᵢ iz K_M′ = αK_M, k_cat in učinkovitost.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n1-odgovor
besedilo: »Odgovor: $K_\mathrm{M} = 2{,}0\,\mathrm{mM}$, $V_\mathrm{max} = 120\,\mu\mathrm{M/min}$; z inhibitorjem $K_\mathrm{M}' = 6{,}0\,\mathrm{mM}$; kompetitivna inhibicija s $K_\mathrm{i} = 0{,}20\,\mathrm{mM}$; $k_\mathrm{cat} = 100\,\mathrm{s^{-1}}$, $k_\mathrm{cat}/K_\mathrm{M} = 5{,}0 \cdot 10^4\,\mathrm{M^{-1}s^{-1}}$.« -/
theorem n1_odgovor {V K V' K' Ki k : ℝ} (h : Brez V K) (h' : Zinh V' K') (hi : 0 < Ki) (hα : K' = alfa 0.40 Ki * K) (hk : V * 10 ^ (-6 : ℤ) / 60 = k * (20 * 10 ^ (-9 : ℤ))) :
    K = 2.0 ∧ V = 120 ∧ K' = 6.0 ∧ V' = V ∧ Ki = 0.20 ∧ k = 100 ∧ k / (K * 10 ^ (-3 : ℤ)) = 5.0 * 10 ^ 4 := by
  obtain ⟨rfl, rfl⟩ := (brez_iff _ _).1 h
  obtain ⟨rfl, rfl⟩ := (zinh_iff _ _).1 h'
  have e : k = 100 := (n1_kcat rfl rfl hk).2.2
  refine ⟨by norm_num, rfl, by norm_num, rfl, (n1_ki rfl hi (by linarith)).2.2, e, by rw [e]; norm_num⟩
example := n1_odgovor (Ki := 0.20) (k := 100) brez_je zinh_je (by norm_num) (by norm_num [alfa]) (by norm_num)

/-! ## Naloga 2: izpeljava -/

/-- Neto sprememba [ES] je nastajanje minus razpad; stacionarno stanje d[ES]/dt = 0 je natanko enakost obeh.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-stacionarnost
besedilo: »Stacionarnost: $k_1[E][S] = (k_{-1} + k_2)[ES]$.« -/
theorem n2_stacionarnost {k₁ kr k₂ E S t d : ℝ} {ES : ℝ → ℝ} (hd : HasDerivAt ES d t) (hz : d = k₁ * E * S - kr * ES t - k₂ * ES t) :
    HasDerivAt ES 0 t ↔ k₁ * E * S = (kr + k₂) * ES t := by
  constructor
  · intro h; have := hd.unique h; linarith
  · intro h; exact hd.congr_deriv (by linarith)
example := n2_stacionarnost (k₁ := 1) (kr := 1) (k₂ := 1) (E := 1) (S := 2) (t := 0) (ES := fun _ => 1) (hasDerivAt_const 0 1) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-bilanca
besedilo: »Bilanca encima: $[E] = [E]_\mathrm{t} - [ES]$. Vstavimo in uredimo: $[ES]\,(k_1[S] + k_{-1} + k_2) = k_1[E]_\mathrm{t}[S]$.« -/
theorem n2_bilanca {k₁ kr k₂ Et S E ES v : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) : E = Et - ES ∧ ES * (k₁ * S + kr + k₂) = k₁ * Et * S := by
  have b := h.bil
  have s := h.stac
  have e : E = Et - ES := by linarith
  exact ⟨e, by rw [e] at s; linarith⟩
example := n2_bilanca shema_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-es
besedilo: »Delimo s $k_1$: $[ES] = \dfrac{[E]_\mathrm{t}[S]}{K_\mathrm{M} + [S]}$ s $K_\mathrm{M} = \dfrac{k_{-1} + k_2}{k_1}$.« -/
theorem n2_es {k₁ kr k₂ Et S ES K : ℝ} (h1 : 0 < k₁) (h2 : 0 < kr) (h3 : 0 < k₂) (hS : 0 < S) (hK : K = (kr + k₂) / k₁) (h : ES * (k₁ * S + kr + k₂) = k₁ * Et * S) :
    ES = Et * S / (K + S) := (izpeljava_es h1 h2 h3 hS hK).1 (by linarith)
example := n2_es (k₁ := 1) (kr := 1) (k₂ := 1) (Et := 2) (S := 2) (ES := 1) (K := 2) one_pos one_pos one_pos two_pos (by norm_num) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-mm
besedilo: »$v_0 = k_2[ES]$; ko je ves encim v $ES$, je $v_0 = V_\mathrm{max} = k_2[E]_\mathrm{t}$, zato $v_0 = \dfrac{V_\mathrm{max}[S]}{K_\mathrm{M} + [S]}$.« -/
theorem n2_mm {k₁ kr k₂ Et S E ES v V : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (hV : V = k₂ * Et) : v = k₂ * ES ∧ (ES = Et → v = V) ∧ v = V * S / (KM k₁ kr k₂ + S) :=
  ⟨h.hit, fun e => by rw [h.hit, e, hV], by rw [hV]; exact (mm_iz h).2⟩

example := n2_mm (V := 2) shema_je (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-polovica
besedilo: »Pri $[S] = K_\mathrm{M}$: $v_0 = \dfrac{V_\mathrm{max}K_\mathrm{M}}{2K_\mathrm{M}} = \dfrac{V_\mathrm{max}}{2}$; ker $v_0$ z $[S]$ strogo narašča, je to edina taka koncentracija.« -/
theorem n2_polovica {V K : ℝ} (hV : 0 < V) (hK : 0 < K) : mm V K K = V * K / (2 * K) ∧ V * K / (2 * K) = V / 2 ∧ (∀ x y, 0 ≤ x → x < y → mm V K x < mm V K y) ∧
    ∀ S, 0 ≤ S → (mm V K S = V / 2 ↔ S = K) :=
  ⟨by rw [mm, two_mul], by field_simp, fun _ _ hx h => raste hV hK hx h, fun _ hS => pol hV hK hS⟩
example := (n2_polovica (V := 120) (K := 2) (by norm_num) (by norm_num)).2.2.1 1 2 zero_le_one one_lt_two

/-- K_d = k₋₁/k₁; v stacionarnem stanju je [E][S]/[ES] = K_M (in ne K_d), K_M = K_d + k₂/k₁ > K_d.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-kd
besedilo: »(v stacionarnem stanju je razmerje $[E][S]/[ES]$ enako $K_\mathrm{M}$, ne $K_\mathrm{d}$), torej $K_\mathrm{M} = K_\mathrm{d} + \dfrac{k_2}{k_1} > K_\mathrm{d}$.« -/
theorem n2_kd {k₁ kr k₂ Et S E ES v Kd : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (hES : 0 < ES) (hd : Kd = kr / k₁) : E * S / ES = KM k₁ kr k₂ ∧ E * S / ES ≠ Kd ∧ KM k₁ kr k₂ = Kd + k₂ / k₁ ∧ Kd < KM k₁ kr k₂ := by
  have a : E * S / ES = KM k₁ kr k₂ := by
    have := h.stac
    have := h.k1.ne'
    rw [KM]; field_simp; linarith
  have b : KM k₁ kr k₂ = Kd + k₂ / k₁ := by rw [hd, KM]; ring
  have c : Kd < KM k₁ kr k₂ := by rw [b]; linarith [div_pos h.k2 h.k1]
  exact ⟨a, by rw [a]; exact c.ne', b, c⟩
example := n2_kd (Kd := 1) shema_je one_pos (by norm_num)

/-- Relativna razlika med K_M in K_d je natanko k₂/k₋₁; za vsak ε je zato manjša od ε natanko tedaj, ko je k₂ < ε·k₋₁.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#n2-odgovor
besedilo: »$K_\mathrm{M} \approx K_\mathrm{d}$ le, kadar je $k_2 \ll k_{-1}$« -/
theorem n2_odgovor {k₁ kr k₂ : ℝ} (h1 : 0 < k₁) (h2 : 0 < kr) : (KM k₁ kr k₂ - kr / k₁) / (kr / k₁) = k₂ / kr ∧ ∀ ε, (KM k₁ kr k₂ - kr / k₁) / (kr / k₁) < ε ↔ k₂ < ε * kr := by
  have e : (KM k₁ kr k₂ - kr / k₁) / (kr / k₁) = k₂ / kr := by rw [KM]; field_simp; ring
  exact ⟨e, fun ε => by rw [e, div_lt_iff₀ h2]⟩
example := n2_odgovor (k₁ := 1) (kr := 1) (k₂ := 1) one_pos one_pos

/-! ## Uporaba in natančneje -/

/-- Koncentracija kompetitivnega inhibitorja, pri kateri hitrost pade na polovico hitrosti brez njega.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#ic50
besedilo: »Pri kompetitivnem inhibitorju velja $\mathrm{IC_{50}} = K_\mathrm{i}(1 + [S]/K_\mathrm{M})$« -/
theorem ic50_komp {V K S I Ki : ℝ} (hV : 0 < V) (hK : 0 < K) (hS : 0 < S) (hI : 0 ≤ I) (hi : 0 < Ki) : V * S / ((1 + I / Ki) * K + S) = 1 / 2 * (V * S / (K + S)) ↔ I = Ki * (1 + S / K) := by
  rw [show 1 / 2 * (V * S / (K + S)) = mm V K S / 2 by rw [mm]; ring]; exact ic50 hV hK hS hI hi
example := ic50_komp (V := 120) (K := 2) (S := 3) (I := 0.625) (Ki := 0.25) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- K_M se od k₋₁/k₁ = K_d razlikuje za k₂/k₁, to je za delež k₂/k₋₁ konstante K_d.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#ravnotezje
besedilo: »Le kadar je $k_2 \ll k_{-1}$, je $K_\mathrm{M} \approx k_{-1}/k_1 = K_\mathrm{d}$« -/
theorem ravnotezje {k₁ kr k₂ Kd E S ES : ℝ} (h1 : 0 < k₁) (h2 : 0 < kr) (hES : 0 < ES) (hr : k₁ * E * S = kr * ES) (hd : Kd = E * S / ES) : kr / k₁ = Kd ∧
    KM k₁ kr k₂ = Kd * (1 + k₂ / kr) ∧ ∀ ε, KM k₁ kr k₂ < (1 + ε) * Kd ↔ k₂ < ε * kr := by
  have a : kr / k₁ = Kd := by rw [hd, div_eq_div_iff h1.ne' hES.ne']; linarith
  have b : KM k₁ kr k₂ = Kd * (1 + k₂ / kr) := by rw [← a, KM]; field_simp
  have c : 0 < Kd := by rw [← a]; positivity
  refine ⟨a, b, fun ε => ?_⟩
  rw [b, mul_comm, mul_lt_mul_iff_left₀ c, add_lt_add_iff_left, div_lt_iff₀ h2]
example := ravnotezje (k₁ := 1) (kr := 2) (k₂ := 1) (E := 2) (S := 1) (ES := 1) one_pos two_pos one_pos (by norm_num) rfl

/-- S prosto koncentracijo encima [E] velja v₀ = (k₂/K_M)[E][S] natančno; pri majhni [S] je [E] ≈ [E]t, saj je [E] = [E]t·K_M/(K_M + [S]).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#ucinkovitost
besedilo: »Pri $[S] \ll K_\mathrm{M}$ je $v_0 = \dfrac{k_\mathrm{cat}}{K_\mathrm{M}}[E][S]$.« -/
theorem ucinkovitost {k₁ kr k₂ Et S E ES v : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) : v = k₂ / KM k₁ kr k₂ * E * S ∧ E = Et * (KM k₁ kr k₂ / (KM k₁ kr k₂ + S)) := by
  have q := KM_poz h.k1 h.km h.k2
  have s := h.s
  have e := prost h.k1 h.s h.stac
  refine ⟨by rw [h.hit]; nth_rewrite 1 [e]; field_simp, ?_⟩
  rw [e, (mm_iz h).1]; field_simp
example := ucinkovitost shema_je

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#splosna-inhibicija
besedilo: »$$v_0 = \frac{V_\mathrm{max}[S]}{\alpha K_\mathrm{M} + \alpha'[S]}$$« -/
theorem splosna_inhibicija {k₁ kr k₂ Et S I Ki Ki' E ES EI ESI v V K α α' : ℝ} (h : Mes k₁ kr k₂ Et S I Ki Ki' E ES EI ESI v) (hV : V = k₂ * Et) (hK : K = KM k₁ kr k₂) (hα : α = 1 + I / Ki)
    (hα' : α' = 1 + I / Ki') : v = V * S / (α * K + α' * S) := by rw [hV, hK, hα, hα']; exact (mes_v h).2.2
example := splosna_inhibicija mes_je rfl rfl rfl rfl

/-- V splošni enačbi da α′ = 1 kompetitivno, α = 1 akompetitivno in α = α′ nekompetitivno obliko.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#posebni-primeri
besedilo: »Posebni primeri: $\alpha' = 1$ kompetitivna, $\alpha = 1$ akompetitivna, $\alpha = \alpha'$ nekompetitivna.« -/
theorem posebni_primeri {V K S a : ℝ} (ha : 0 < a) (hK : 0 < K) (hS : 0 < S) : V * S / (a * K + 1 * S) = mm V (a * K) S ∧ V * S / (1 * K + a * S) = mm (V / a) (K / a) S ∧
    V * S / (a * K + a * S) = mm (V / a) K S := by
  refine ⟨by rw [one_mul, mm], by rw [mm]; field_simp, by rw [mm]; field_simp⟩
example := posebni_primeri (V := 120) (K := 2) (S := 3) (a := 2) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-km
besedilo: »Pri $[S] = K_\mathrm{M}$ je $v_0 = \dfrac{V_\mathrm{max}K_\mathrm{M}}{2K_\mathrm{M}} = \dfrac{V_\mathrm{max}}{2}$.« -/
theorem kviz_km {V K : ℝ} (hK : 0 < K) : mm V K K = V * K / (2 * K) ∧ V * K / (2 * K) = V / 2 := ⟨by rw [mm, two_mul], by field_simp⟩
example := kviz_km (V := 120) (K := 2) (by norm_num)

/-- Dvojna količina encima podvoji V_max = k₂[E]t in hitrost pri vsaki [S], K_M je isti.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-encim
besedilo: »$V_\mathrm{max} = k_\mathrm{cat}[E]_\mathrm{t}$ je premo sorazmerna s količino encima, $K_\mathrm{M}$ pa ne.« -/
theorem kviz_encim {k₁ kr k₂ Et S E ES v E' ES' v' f : ℝ} (h : Shema k₁ kr k₂ Et S E ES v) (h' : Shema k₁ kr k₂ (f * Et) S E' ES' v') : k₂ * (f * Et) = f * (k₂ * Et) ∧
    v = mm (k₂ * Et) (KM k₁ kr k₂) S ∧ v' = mm (f * (k₂ * Et)) (KM k₁ kr k₂) S ∧ v' = f * v := by
  have e : k₂ * (f * Et) = f * (k₂ * Et) := by ring
  have b := (mm_iz h').2
  rw [e] at b
  exact ⟨e, (mm_iz h).2, b, by rw [b, (mm_iz h).2, mm, mm]; ring⟩

/-- pomozno -/
theorem shema_je4 : Shema 1 1 1 (2 * 2) 2 2 2 2 := by constructor <;> norm_num
example := kviz_encim (f := 2) shema_je shema_je4

/-- Brez [S] v imenovalcu dobimo 240, kar je več od V_max = 80 in ni prava hitrost 60.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-imenovalec
besedilo: »To je $\dfrac{80 \cdot 12}{4}$: v imenovalcu manjka $[S]$. Pravilno je $K_\mathrm{M} + [S]$.« -/
theorem kviz_imenovalec : (80 * 12 / 4 : ℝ) = 240 ∧ mm 80 4 12 = 80 * 12 / (4 + 12) ∧ mm 80 4 12 ≠ 240 := by norm_num [mm]

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-polovica
besedilo: »$40$ je $V_\mathrm{max}/2$, kar velja le pri $[S] = K_\mathrm{M}$. Tu je $[S]$ trikrat večja.« -/
theorem kviz_polovica {S : ℝ} (hS : 0 ≤ S) : (40 : ℝ) = 80 / 2 ∧ (mm 80 4 S = 80 / 2 ↔ S = 4) ∧ (12 : ℝ) = 3 * 4 ∧ mm 80 4 12 ≠ 40 := ⟨by norm_num, pol (by norm_num) (by norm_num) hS, by norm_num, by norm_num [mm]⟩
example := kviz_polovica (S := 4) (by norm_num)

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-hitrost
besedilo: »$v_0 = \dfrac{80 \cdot 12}{4 + 12} = \dfrac{960}{16} = 60\,\mu\mathrm{mol/min}$.« -/
theorem kviz_hitrost {V K S : ℝ} (hV : V = 80) (hK : K = 4) (hS : S = 12) : mm V K S = 80 * 12 / (4 + 12) ∧ (80 * 12 / (4 + 12) : ℝ) = 960 / 16 ∧ (960 / 16 : ℝ) = 60 := by subst hV hK hS; norm_num [mm]
example := kviz_hitrost rfl rfl rfl

/-- Nekompetitivni inhibitor: navidezna V_max = V_max/α pade s 100 na 25 pri [I] = 0,6.
pomozno -/
theorem ki_pom {Ki : ℝ} (hi : 0 < Ki) (h : 100 / alfa 0.6 Ki = 25) : alfa 0.6 Ki = 4 ∧ 0.6 / Ki = 3 ∧ Ki = 0.2 := by
  have p : 0 < alfa 0.6 Ki := by unfold alfa; positivity
  have a : alfa 0.6 Ki = 4 := by rw [div_eq_iff p.ne'] at h; linarith
  have b : 0.6 / Ki = 3 := by rw [alfa] at a; linarith
  exact ⟨a, b, by rw [div_eq_iff hi.ne'] at b; linarith⟩

/-- trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-ki
besedilo: »$\alpha = \dfrac{100}{25} = 4$, torej $\dfrac{[I]}{K_\mathrm{i}} = 3$ in $K_\mathrm{i} = \dfrac{0{,}6\,\mathrm{mM}}{3} = 0{,}2\,\mathrm{mM}$.« -/
theorem kviz_ki {Ki : ℝ} (hi : 0 < Ki) (h : 100 / alfa 0.6 Ki = 25) : alfa 0.6 Ki = 100 / 25 ∧ alfa 0.6 Ki = 4 ∧ 0.6 / Ki = 3 ∧ Ki = 0.6 / 3 ∧ Ki = 0.2 := by
  have a := ki_pom hi h
  exact ⟨by rw [a.1]; norm_num, a.1, a.2.1, by rw [a.2.2]; norm_num, a.2.2⟩
example := kviz_ki (Ki := 0.2) (by norm_num) (by norm_num [alfa])

/-- Napačna pot [I]/α = 0,6/4 = 0,15 ni enaka Kᵢ = 0,2; prava zveza je [I]/Kᵢ = α − 1.
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-ki-napaka1
besedilo: »Tako dobiš, če vzameš $\alpha = 4$ in deliš $[I]/\alpha$. Velja pa $\alpha = 1 + [I]/K_\mathrm{i}$, zato je $[I]/K_\mathrm{i} = \alpha - 1$.« -/
theorem kviz_ki_napaka1 {Ki : ℝ} (hi : 0 < Ki) (h : 100 / alfa 0.6 Ki = 25) : alfa 0.6 Ki = 4 ∧ (0.6 / 4 : ℝ) = 0.15 ∧ Ki ≠ 0.15 ∧ 0.6 / Ki = alfa 0.6 Ki - 1 := by
  have a := ki_pom hi h
  exact ⟨a.1, by norm_num, by rw [a.2.2]; norm_num, by rw [alfa]; ring⟩
example := kviz_ki_napaka1 (Ki := 0.2) (by norm_num) (by norm_num [alfa])

/-- Napačna pot [I]·α = 2,4; pravilno je Kᵢ = [I]/(α − 1).
trditev: UNI-ULFKKT-BIOLKEM/encimska-kinetika#kviz-ki-napaka2
besedilo: »To je $[I] \cdot \alpha$. $K_\mathrm{i}$ dobiš z deljenjem: $K_\mathrm{i} = \dfrac{[I]}{\alpha - 1}$.« -/
theorem kviz_ki_napaka2 {Ki : ℝ} (hi : 0 < Ki) (h : 100 / alfa 0.6 Ki = 25) : 0.6 * alfa 0.6 Ki = 2.4 ∧ Ki ≠ 2.4 ∧ Ki = 0.6 / (alfa 0.6 Ki - 1) := by
  have a := ki_pom hi h
  exact ⟨by rw [a.1]; norm_num, by rw [a.2.2]; norm_num, by rw [a.1, a.2.2]; norm_num⟩
example := kviz_ki_napaka2 (Ki := 0.2) (by norm_num) (by norm_num [alfa])

end Evklid.Lekcije.UNI_ULFKKT_BIOLKEM.EncimskaKinetika
