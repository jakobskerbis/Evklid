/-
vir: content/lessons/FIZ-OS-9/newtonovi-zakoni.md
sha256: 943b75332fd89a42fc7fb53500285df16cdf13bf703e276838fcd84ae796926e
Model: vektorski del je v prostoru `E` (trirazsežni evklidski prostor): lega r, hitrost v = r′, rezultanta F(t); 2. Newtonov
zakon v obliki v′ = F/m (m > 0) je struktura `Gibanje`; 1. zakon je iz nje izpeljan, 3. zakon pa iz ohranitve skupne gibalne
količine osamljenega para teles. Naloge so v eni razsežnosti: sile in pospeški so realna števila s predznakom (naprej oziroma
navzgor pozitivno), 2. zakon je predpostavka `m * a = vsota sil`. g = 10. Količine so v osnovnih enotah SI, enote so izpuščene,
razen kjer trditev govori o enotah.
Ni v Leanu: da zakoni veljajo za resnična telesa (izkušnja), razlage uganke, pasu, čolna, rakete, drona brez zraka in trka (opis),
meje lepenja in trenja, risanje puščic, simulacija, razlika med pojmoma masa in teža, navodila za reševanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.NewtonoviZakoni

/-- Prostor vektorjev (lega, hitrost, sila). -/
abbrev E := EuclideanSpace ℝ (Fin 3)

/-- Gibanje telesa z maso m pod vplivom rezultante F: hitrost je odvod lege, 2. Newtonov zakon v′ = F/m. -/
structure Gibanje (r v F : ℝ → E) (m : ℝ) : Prop where
  masa : 0 < m
  hitrost : ∀ t, HasDerivAt r (v t) t
  newton : ∀ t, HasDerivAt v (m⁻¹ • F t) t

/-- pomozno -/
theorem dolocena {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {f g f' : ℝ → V} (hf : ∀ t, HasDerivAt f (f' t) t)
    (hg : ∀ t, HasDerivAt g (f' t) t) (h0 : f 0 = g 0) (t : ℝ) : f t = g t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, sub_self] at this
  exact sub_eq_zero.1 this

/-- Hitrost s stalnim pospeškom a.
pomozno -/
theorem hitrost_t {v : ℝ → ℝ} {a : ℝ} (hv : ∀ t, HasDerivAt v a t) (t : ℝ) : v t = v 0 + a * t :=
  dolocena (g := fun t => v 0 + a * t) hv
    (fun t => by simpa using ((hasDerivAt_id t).const_mul a).const_add (v 0)) (by simp) t

/-- pomozno -/
theorem linearna (a t : ℝ) : HasDerivAt (fun t => a * t) a t := by simpa using (hasDerivAt_id t).const_mul a

/-- Enakomerno gibanje ustreza zakonoma brez sile.
pomozno -/
theorem zgled (m : ℝ) (hm : 0 < m) (c : E) : Gibanje (fun t => t • c) (fun _ => c) (fun _ => 0) m :=
  ⟨hm, fun t => by simpa using (hasDerivAt_id t).smul_const c, fun t => by simpa using hasDerivAt_const t c⟩

/-- Stalna sila m·a iz mirovanja ustreza zakonoma.
pomozno -/
theorem zgled_sila (m : ℝ) (hm : 0 < m) (a : E) : Gibanje (fun t => (t ^ 2 / 2) • a) (fun t => t • a) (fun _ => m • a) m := by
  refine ⟨hm, fun t => ?_, fun t => ?_⟩
  · have h : HasDerivAt (fun t : ℝ => t ^ 2 / 2) t t := by simpa using ((hasDerivAt_id t).pow 2).div_const 2
    exact h.smul_const a
  · rw [smul_smul, inv_mul_cancel₀ hm.ne']
    exact (hasDerivAt_id t).smul_const a

/-! ## Razlaga: prvi zakon -/

/-- 1. zakon iz 2. zakona: brez rezultante je hitrost ves čas enaka (po velikosti in smeri) in lega je r(0) + t·v(0); telo, ki na
začetku miruje, ostane na mestu.
trditev: FIZ-OS-9/newtonovi-zakoni#prvi-zakon
besedilo: »če je rezultanta sil na telo nič, telo miruje ali se giblje enakomerno po premici.« -/
theorem prvi_zakon (r v F : ℝ → E) (m : ℝ) (h : Gibanje r v F m) (hF : ∀ t, F t = 0) :
    (∀ t, v t = v 0) ∧ (∀ t, r t = r 0 + t • v 0) ∧ (v 0 = 0 → ∀ t, r t = r 0) := by
  have hv : ∀ t, v t = v 0 := dolocena (g := fun _ => v 0) h.newton
    (fun t => by rw [hF, smul_zero]; exact hasDerivAt_const t _) rfl
  have hr : ∀ t, r t = r 0 + t • v 0 := dolocena (g := fun t => r 0 + t • v 0) h.hitrost
    (fun t => by rw [hv t]; simpa using ((hasDerivAt_id t).smul_const (v 0)).const_add (r 0)) (by simp)
  exact ⟨hv, hr, fun h0 t => by rw [hr, h0]; simp⟩

example := (prvi_zakon _ _ _ 2 (zgled 2 (by norm_num) 0) (fun _ => rfl)).2.2 rfl

/-- 1. zakon, obrat: pri stalni hitrosti je rezultanta nič, za spremembo hitrosti je potrebna neničelna.
trditev: FIZ-OS-9/newtonovi-zakoni#stalna-hitrost
besedilo: »Za gibanje s stalno hitrostjo rezultanta ni potrebna. Potrebna je šele za **spremembo** velikosti ali smeri hitrosti.« -/
theorem stalna_hitrost (r v F : ℝ → E) (m : ℝ) (h : Gibanje r v F m) :
    (∀ t, F t = 0) ↔ ∀ t s, v t = v s := by
  constructor
  · intro hF t s
    have hv := (prvi_zakon r v F m h hF).1
    rw [hv t, hv s]
  · intro hc t
    have hv : v = fun _ => v 0 := funext fun t => hc t 0
    have h1 := h.newton t
    rw [hv] at h1
    have h2 := h1.unique (hasDerivAt_const t (v 0))
    exact (smul_eq_zero.1 h2).resolve_left (inv_ne_zero h.masa.ne')

example := stalna_hitrost _ _ _ 2 (zgled 2 (by norm_num) (EuclideanSpace.single 0 3))

/-- Sonda brez rezultante: velikost in smer hitrosti ostaneta enaki, gibanje je enakomerno premo.
trditev: FIZ-OS-9/newtonovi-zakoni#sonda
besedilo: »Ostane enaka po velikosti in smeri.« -/
theorem sonda (r v F : ℝ → E) (m : ℝ) (h : Gibanje r v F m) (hF : ∀ t, F t = 0) (t : ℝ) : ‖v t‖ = ‖v 0‖ ∧ v t = v 0 := by
  have := (prvi_zakon r v F m h hF).1 t
  exact ⟨by rw [this], this⟩

example := sonda _ _ _ 2 (zgled 2 (by norm_num) (EuclideanSpace.single 0 3)) (fun _ => rfl) 1

/-! ## Drugi zakon -/

/-- Pospešek 2 pomeni, da hitrost v vsaki sekundi naraste za 2.
trditev: FIZ-OS-9/newtonovi-zakoni#pomen-pospeska
besedilo: »Pospešek $2\,\mathrm{m/s^2}$ pomeni, da hitrost vsako sekundo naraste za $2\,\mathrm{m/s}$.« -/
theorem pomen_pospeska (v : ℝ → ℝ) (hv : ∀ t, HasDerivAt v 2 t) (t : ℝ) : v (t + 1) - v t = 2 := by
  rw [hitrost_t hv (t + 1), hitrost_t hv t]; ring

example := pomen_pospeska (fun t => 2 * t) (linearna 2) 3

/-- 2. zakon: k-krat večja rezultanta da k-krat večji pospešek, k-krat večja masa k-krat manjšega.
trditev: FIZ-OS-9/newtonovi-zakoni#sorazmernost
besedilo: »pospešek je premo sorazmeren z rezultanto in obratno sorazmeren z maso:« -/
theorem sorazmernost (m F a : ℝ) (hm : 0 < m) (h : m * a = F) (k b c : ℝ) (hk : 0 < k) (hb : m * b = k * F)
    (hc : k * m * c = F) : b = k * a ∧ c = a / k := by
  constructor
  · apply mul_left_cancel₀ hm.ne'; rw [hb, ← h]; ring
  · rw [eq_div_iff hk.ne']; apply mul_left_cancel₀ hm.ne'; rw [h, ← hc]; ring

example := sorazmernost 2 10 5 (by norm_num) (by norm_num) 2 10 2.5 (by norm_num) (by norm_num) (by norm_num)

/-- 2. zakon, oblika za pospešek (m ≠ 0).
trditev: FIZ-OS-9/newtonovi-zakoni#drugi-zakon-a
besedilo: »$$a = \frac{F}{m}$$« -/
theorem drugi_zakon_a (F m a : ℝ) (hm : m ≠ 0) (h : m * a = F) : a = F / m := by rw [← h]; field_simp

example := drugi_zakon_a 10 2 5 (by norm_num) (by norm_num)

/-- 2. zakon, oblika za silo: enakovredna obliki a = F/m (m ≠ 0).
besedilo-kratko: osamljena enačba lekcije
trditev: FIZ-OS-9/newtonovi-zakoni#drugi-zakon-f
besedilo: »$$F = m \cdot a$$« -/
theorem drugi_zakon_f (F m a : ℝ) (hm : m ≠ 0) : a = F / m ↔ F = m * a := by
  rw [eq_div_iff hm, mul_comm, eq_comm]

example := drugi_zakon_f 10 2 5 (by norm_num)

/-- Pospešek ima smer rezultante (in je nič le, kadar je ta nič); N = kg·m/s²; 1 N da 1 kg pospešek 1 m/s².
trditev: FIZ-OS-9/newtonovi-zakoni#smer-in-enota
besedilo: »Pospešek ima **smer rezultante**. Od tod izhaja enota sile: $1\,\mathrm{N} = 1\,\mathrm{kg \cdot m/s^2}$. Sila $1\,\mathrm{N}$ da telesu z maso $1\,\mathrm{kg}$ pospešek $1\,\mathrm{m/s^2}$.« -/
theorem smer_in_enota (m : ℝ) (F a : E) (hm : 0 < m) (h : F = m • a) (kg met s N a₁ : ℝ) (hkg : 0 < kg)
    (hN : N = kg * (met / s ^ 2)) (h₁ : 1 * kg * a₁ = 1 * N) :
    SameRay ℝ F a ∧ (a = 0 ↔ F = 0) ∧ 1 * N = 1 * (kg * met / s ^ 2) ∧ a₁ = 1 * (met / s ^ 2) := by
  refine ⟨by rw [h]; exact SameRay.sameRay_pos_smul_left a hm, by rw [h, smul_eq_zero]; simp [hm.ne'], by rw [hN]; ring, ?_⟩
  rw [hN] at h₁
  apply mul_left_cancel₀ hkg.ne'
  linarith

example := smer_in_enota 2 ((2 : ℝ) • EuclideanSpace.single 0 5) (EuclideanSpace.single 0 5) (by norm_num) rfl 1 1 1 1 1
  (by norm_num) (by norm_num) (by norm_num)

/-- Tabela: pospešek a z m·a = F v štirih vrsticah.
trditev: FIZ-OS-9/newtonovi-zakoni#tabela
besedilo: »| $2\,\mathrm{kg}$ | $10\,\mathrm{N}$ | $5\,\mathrm{m/s^2}$ | | $2\,\mathrm{kg}$ | $20\,\mathrm{N}$ | $10\,\mathrm{m/s^2}$ | | $4\,\mathrm{kg}$ | $20\,\mathrm{N}$ | $5\,\mathrm{m/s^2}$ | | $4\,\mathrm{kg}$ | $0\,\mathrm{N}$ | $0\,\mathrm{m/s^2}$ |« -/
theorem tabela (a : ℝ) : (2 * a = 10 ↔ a = 5) ∧ (2 * a = 20 ↔ a = 10) ∧ (4 * a = 20 ↔ a = 5) ∧ (4 * a = 0 ↔ a = 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Tabela: podvojena sila podvoji pospešek, podvojena masa ga prepolovi; splošno (m ≠ 0) in v vrsticah tabele.
trditev: FIZ-OS-9/newtonovi-zakoni#tabela-vrstice
besedilo: »Iz prve v drugo vrstico se sila podvoji in pospešek tudi. Iz druge v tretjo se podvoji masa, pospešek se prepolovi.« -/
theorem tabela_vrstice (F m : ℝ) (hm : m ≠ 0) : 2 * F / m = 2 * (F / m) ∧ F / (2 * m) = F / m / 2 ∧
    (20 / 2 : ℝ) = 2 * (10 / 2) ∧ (20 / 4 : ℝ) = 20 / 2 / 2 := by
  refine ⟨by ring, by field_simp, by norm_num, by norm_num⟩

example := tabela_vrstice 10 2 (by norm_num)

/-- Simulacija: pri 10 N in 5 kg ter pri podvojenih obeh je pospešek 2, hitrost raste po premici z enako strmino.
trditev: FIZ-OS-9/newtonovi-zakoni#simulacija
besedilo: »premica na grafu hitrosti je obakrat enako strma, pospešek je $2\,\mathrm{m/s^2}$.« -/
theorem simulacija (v w : ℝ → ℝ) (a b : ℝ) (h : 5 * a = 10) (h' : 2 * 5 * b = 2 * 10) (hv : ∀ t, HasDerivAt v a t)
    (hw : ∀ t, HasDerivAt w b t) : a = 2 ∧ b = 2 ∧ (∀ t, v t = v 0 + 2 * t) ∧ ∀ t, w t = w 0 + 2 * t := by
  have ha : a = 2 := by linarith
  have hb : b = 2 := by linarith
  subst ha; subst hb
  exact ⟨rfl, rfl, hitrost_t hv, hitrost_t hw⟩

example := simulacija (fun t => 2 * t) (fun t => 2 * t) 2 2 (by norm_num) (by norm_num) (linearna 2) (linearna 2)

/-- Teža: če je sila Zemlje edina sila in telo pada s težnim pospeškom g, je ta sila m·g.
trditev: FIZ-OS-9/newtonovi-zakoni#teza
besedilo: »$$F_g = m \cdot g$$« -/
theorem teza (Fg m a g : ℝ) (h : m * a = Fg) (ha : a = g) : Fg = m * g := by rw [← h, ha]

example := teza 20 2 10 10 (by norm_num) rfl

/-- 10 N/kg = 10 m/s²; telefon z maso 0,2 kg ima težo 2 N.
trditev: FIZ-OS-9/newtonovi-zakoni#teza-telefona
besedilo: »$g \approx 10\,\mathrm{N/kg} = 10\,\mathrm{m/s^2}$« -/
theorem teza_telefona (kg met s N : ℝ) (hkg : 0 < kg) (hN : N = kg * (met / s ^ 2)) :
    10 * (N / kg) = 10 * (met / s ^ 2) ∧ 0.2 * kg * (10 * (N / kg)) = 2 * N := by
  rw [hN]
  have e : kg * (met / s ^ 2) / kg = met / s ^ 2 := by field_simp
  rw [e]
  exact ⟨rfl, by norm_num; ring⟩

example := teza_telefona 1 1 1 1 (by norm_num) (by norm_num)

/-! ## Tretji zakon -/

/-- 3. zakon iz ohranitve gibalne količine: telesi delujeta le drugo na drugo (F₂₁ na prvo, F₁₂ na drugo; 2. zakon), skupna gibalna
količina je stalna, zato sta sili ves čas nasprotno enaki.
trditev: FIZ-OS-9/newtonovi-zakoni#tretji-zakon
besedilo: »$$\vec F_{1\to 2} = -\vec F_{2\to 1}$$« -/
theorem tretji_zakon (v₁ v₂ F₁₂ F₂₁ : ℝ → E) (m₁ m₂ : ℝ) (C : E) (h₁ : ∀ t, HasDerivAt (fun t => m₁ • v₁ t) (F₂₁ t) t)
    (h₂ : ∀ t, HasDerivAt (fun t => m₂ • v₂ t) (F₁₂ t) t) (hC : ∀ t, m₁ • v₁ t + m₂ • v₂ t = C) (t : ℝ) :
    F₁₂ t = -F₂₁ t := by
  have h := (h₁ t).add (h₂ t)
  have e : ((fun t => m₁ • v₁ t) + fun t => m₂ • v₂ t) = fun _ => C := funext hC
  rw [e] at h
  exact eq_neg_of_add_eq_zero_right (h.unique (hasDerivAt_const t C))

example (e : E) := tretji_zakon (fun t => t • (-e)) (fun t => t • e) (fun _ => e) (fun _ => -e) 1 1 0
  (fun t => by simp only [one_smul]; simpa only [id, one_smul] using (hasDerivAt_id t).smul_const (-e))
  (fun t => by simp only [one_smul]; simpa only [id, one_smul] using (hasDerivAt_id t).smul_const e) (by simp) 1

/-! ## Primer 1 -/

/-- Obrazec: iz m·v′ = F je pospešek F/m (m ≠ 0) in za toliko se v vsaki sekundi spremeni hitrost.
trditev: FIZ-OS-9/newtonovi-zakoni#p1-obrazec
besedilo: »Drugi Newtonov zakon: $a = \dfrac{F}{m}$« -/
theorem p1_obrazec (v : ℝ → ℝ) (F m a : ℝ) (hm : m ≠ 0) (hv : ∀ t, HasDerivAt v a t) (h : m * a = F) :
    a = F / m ∧ ∀ t, v (t + 1) - v t = F / m := by
  have e := drugi_zakon_a F m a hm h
  refine ⟨e, fun t => ?_⟩
  rw [hitrost_t hv (t + 1), hitrost_t hv t, ← e]; ring

example := p1_obrazec (fun t => 5 * t) 10 2 5 (by norm_num) (linearna 5) (by norm_num)

/-- Primer 1: rezultanta 2 na maso 0,5.
trditev: FIZ-OS-9/newtonovi-zakoni#p1-racun
besedilo: »$a = \dfrac{2\,\mathrm{N}}{0{,}5\,\mathrm{kg}} = 4\,\mathrm{m/s^2}$.« -/
theorem p1_racun (a : ℝ) : 0.5 * a = 2 ↔ a = 2 / 0.5 ∧ (2 / 0.5 : ℝ) = 4 := by
  constructor
  · intro h; exact ⟨by linarith, by norm_num⟩
  · rintro ⟨h, _⟩; rw [h]; norm_num

/-- Primer 1, odgovor: pospešek 4 v smeri rezultante, vsako sekundo za 4 hitrejši.
trditev: FIZ-OS-9/newtonovi-zakoni#p1-odgovor
besedilo: »avtek pospešuje s $4\,\mathrm{m/s^2}$ v smeri rezultante; vsako sekundo je za $4\,\mathrm{m/s}$ hitrejši.« -/
theorem p1_odgovor (v : ℝ → ℝ) (a : ℝ) (hv : ∀ t, HasDerivAt v a t) (h : 0.5 * a = 2) :
    a = 4 ∧ 0 < a * 2 ∧ ∀ t, v (t + 1) - v t = 4 := by
  have ha : a = 4 := by linarith
  subst ha
  exact ⟨rfl, by norm_num, fun t => by rw [hitrost_t hv (t + 1), hitrost_t hv t]; ring⟩

example := p1_odgovor (fun t => 4 * t) 4 (linearna 4) (by norm_num)

/-! ## Primer 2 -/

/-- Obrazec: sila propelerjev navzgor in teža navzdol; pospešek je rezultanta, deljena z maso (m ≠ 0).
trditev: FIZ-OS-9/newtonovi-zakoni#p2-obrazec
besedilo: »$F_g = m \cdot g$, rezultanta $F = F_p - F_g$, nato $a = \dfrac{F}{m}$« -/
theorem p2_obrazec (Fp Fg F m g a : ℝ) (hm : m ≠ 0) (hg : Fg = m * g) (hF : F = Fp + -Fg) (h : m * a = F) :
    F = Fp - Fg ∧ a = F / m ∧ a = (Fp - m * g) / m := by
  have e := drugi_zakon_a F m a hm h
  exact ⟨by rw [hF]; ring, e, by rw [e, hF, hg]; ring⟩

example := p2_obrazec 24 15 9 1.5 10 6 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: teža je sila, ki bi dronu dala pospešek 10 navzdol.
trditev: FIZ-OS-9/newtonovi-zakoni#p2-teza
besedilo: »$F_g = 1{,}5 \cdot 10 = 15\,\mathrm{N}$.« -/
theorem p2_teza (Fg a : ℝ) (h : 1.5 * a = -Fg) (ha : a = -10) : Fg = 1.5 * 10 ∧ (1.5 * 10 : ℝ) = 15 :=
  ⟨by rw [ha] at h; linarith, by norm_num⟩

example := p2_teza 15 (-10) (by norm_num) rfl

/-- Primer 2, korak 2: rezultanta je razlika in kaže navzgor.
trditev: FIZ-OS-9/newtonovi-zakoni#p2-rezultanta
besedilo: »Sili sta nasprotni, zato ju odštejemo: $F = 24\,\mathrm{N} - 15\,\mathrm{N} = 9\,\mathrm{N}$ navzgor.« -/
theorem p2_rezultanta (F Fg : ℝ) (hg : Fg = 1.5 * 10) (hF : F = 24 + -Fg) : F = 24 - 15 ∧ (24 - 15 : ℝ) = 9 ∧ 0 < F := by
  rw [hF, hg]; norm_num

example := p2_rezultanta 9 15 (by norm_num) (by norm_num)

/-- Primer 2, korak 3: pospešek.
trditev: FIZ-OS-9/newtonovi-zakoni#p2-pospesek
besedilo: »$a = \dfrac{9\,\mathrm{N}}{1{,}5\,\mathrm{kg}} = 6\,\mathrm{m/s^2}$.« -/
theorem p2_pospesek (a : ℝ) : 1.5 * a = 24 - 1.5 * 10 ↔ a = 9 / 1.5 ∧ (9 / 1.5 : ℝ) = 6 := by
  constructor
  · intro h; exact ⟨by linarith, by norm_num⟩
  · rintro ⟨h, _⟩; rw [h]; norm_num

/-- Primer 2, odgovor: pospešek 6 navzgor; pri sili natanko 15 je hitrost stalna (nič: lebdi; pozitivna: se dviga).
trditev: FIZ-OS-9/newtonovi-zakoni#p2-odgovor
besedilo: »dron pospešuje navzgor s $6\,\mathrm{m/s^2}$. Če bi propelerji dajali natanko $15\,\mathrm{N}$, bi dron lebdel ali se dvigal s stalno hitrostjo.« -/
theorem p2_odgovor (v : ℝ → ℝ) (Fp a : ℝ) (hv : ∀ t, HasDerivAt v a t) (h : 1.5 * a = Fp - 1.5 * 10) :
    (Fp = 24 → a = 6) ∧ (Fp = 15 ↔ a = 0) ∧ (Fp = 15 → ∀ t, v t = v 0) := by
  refine ⟨fun e => by linarith, ⟨fun e => by linarith, fun e => by rw [e] at h; linarith⟩, fun e t => ?_⟩
  have ha : a = 0 := by linarith
  rw [hitrost_t hv, ha]; ring

example := p2_odgovor (fun t => 6 * t) 24 6 (linearna 6) (by norm_num)

/-! ## Primer 3 -/

/-- Obrazec: sila motorja iz rezultante m·a in zaviralne sile.
trditev: FIZ-OS-9/newtonovi-zakoni#p3-obrazec
besedilo: »Rezultanta iz drugega zakona: $F = m \cdot a$; ker je $F = F_m - F_u$, je $F_m = F + F_u$« -/
theorem p3_obrazec (F Fm Fu m a : ℝ) (h2 : m * a = F) (hF : F = Fm - Fu) : F = m * a ∧ Fm = F + Fu ∧ Fm = m * a + Fu := by
  refine ⟨h2.symm, by linarith, by linarith⟩

example := p3_obrazec 2400 2800 400 1200 2 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: rezultanta.
trditev: FIZ-OS-9/newtonovi-zakoni#p3-rezultanta
besedilo: »Najprej rezultanta, ker jo določa pospešek: $F = 1200 \cdot 2 = 2400\,\mathrm{N}$.« -/
theorem p3_rezultanta (F m a : ℝ) (h2 : m * a = F) (hm : m = 1200) (ha : a = 2) : F = 1200 * 2 ∧ (1200 * 2 : ℝ) = 2400 := by
  rw [← h2, hm, ha]; norm_num

example := p3_rezultanta 2400 1200 2 (by norm_num) rfl rfl

/-- Primer 3, korak 2: sila motorja.
trditev: FIZ-OS-9/newtonovi-zakoni#p3-motor
besedilo: »Motor mora dati rezultanto in še premagati zaviranje: $F_m = 2400\,\mathrm{N} + 400\,\mathrm{N} = 2800\,\mathrm{N}$.« -/
theorem p3_motor (Fm : ℝ) : 1200 * 2 = Fm - 400 ↔ Fm = 2400 + 400 ∧ (2400 + 400 : ℝ) = 2800 := by
  constructor
  · intro h; exact ⟨by linarith, by norm_num⟩
  · rintro ⟨h, _⟩; rw [h]; norm_num

/-- Primer 3, korak 4: da telefon (0,2 kg) pospešuje z 2, je potrebna sila 0,4 naprej.
trditev: FIZ-OS-9/newtonovi-zakoni#p3-telefon
besedilo: »telefonu z maso $0{,}2\,\mathrm{kg}$ mora nosilec dati silo $0{,}2 \cdot 2 = 0{,}4\,\mathrm{N}$ naprej« -/
theorem p3_telefon (F a : ℝ) (h : 0.2 * a = F) (ha : a = 2) : F = 0.2 * 2 ∧ (0.2 * 2 : ℝ) = 0.4 ∧ 0 < F := by
  rw [← h, ha]; norm_num

example := p3_telefon 0.4 2 (by norm_num) rfl

/-! ## Primer 4 -/

/-- Obrazec: na prvega deluje −F, po 3. zakonu na drugega F; velikosti pospeškov sta F/m₁ in F/m₂.
trditev: FIZ-OS-9/newtonovi-zakoni#p4-obrazec
besedilo: »zakon: na drugega deluje enako velika sila; nato $a_1 = \dfrac{F}{m_1}$ in $a_2 = \dfrac{F}{m_2}$« -/
theorem p4_obrazec (F F₁ F₂ m₁ m₂ a₁ a₂ : ℝ) (hF : 0 < F) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hs : F₁ = -F) (h3 : F₂ = -F₁)
    (n₁ : m₁ * a₁ = F₁) (n₂ : m₂ * a₂ = F₂) : |F₂| = |F₁| ∧ |a₁| = F / m₁ ∧ |a₂| = F / m₂ := by
  have e₁ := drugi_zakon_a F₁ m₁ a₁ h₁.ne' n₁
  have e₂ := drugi_zakon_a F₂ m₂ a₂ h₂.ne' n₂
  refine ⟨by rw [h3, abs_neg], ?_, ?_⟩
  · rw [e₁, abs_div, hs, abs_neg, abs_of_pos hF, abs_of_pos h₁]
  · rw [e₂, abs_div, h3, hs, neg_neg, abs_of_pos hF, abs_of_pos h₂]

example := p4_obrazec 2.4 (-2.4) 2.4 0.4 0.8 (-6) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Primer 4, korak 1: nasprotna sila enake velikosti.
trditev: FIZ-OS-9/newtonovi-zakoni#p4-sila
besedilo: »Po 3. zakonu je tudi sila na drugega robotka $2{,}4\,\mathrm{N}$, le v nasprotno smer.« -/
theorem p4_sila (F₁ F₂ : ℝ) (h : F₁ = -2.4) (h3 : F₂ = -F₁) : |F₂| = 2.4 ∧ F₁ * F₂ < 0 := by
  rw [h3, h]; norm_num [abs_of_pos]

example := p4_sila (-2.4) 2.4 rfl (by norm_num)

/-- Primer 4: pospeška sta po velikosti 6 in 3, nasprotna; lažji dobi dvakrat večjega.
trditev: FIZ-OS-9/newtonovi-zakoni#p4-pospeska
besedilo: »$a_1 = 6\,\mathrm{m/s^2}$ in $a_2 = 3\,\mathrm{m/s^2}$, v nasprotnih smereh. Sili sta enaki, lažji robotek pa dobi dvakrat večji pospešek.« -/
theorem p4_pospeska (F₁ F₂ a₁ a₂ : ℝ) (h : F₁ = -2.4) (h3 : F₂ = -F₁) (n₁ : 0.4 * a₁ = F₁) (n₂ : 0.8 * a₂ = F₂) :
    |a₁| = 6 ∧ |a₂| = 3 ∧ a₁ * a₂ < 0 ∧ |F₁| = |F₂| ∧ |a₁| = 2 * |a₂| := by
  have e₁ : a₁ = -6 := by linarith
  have e₂ : a₂ = 3 := by linarith
  rw [h3, abs_neg, e₁, e₂]
  norm_num [abs_of_pos]

example := p4_pospeska (-2.4) 2.4 (-6) 3 rfl (by norm_num) (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka »brez sile ni gibanja«: škatla se giblje s stalno hitrostjo natanko tedaj, ko sta vlečna sila in trenje enaki.
trditev: FIZ-OS-9/newtonovi-zakoni#n-brez-sile
besedilo: »Za stalno hitrost rezultanta ni potrebna. Če se škatla giblje enakomerno, sta vlečna sila in trenje enako veliki.« -/
theorem n_brez_sile (v : ℝ → ℝ) (m a V T : ℝ) (hm : m ≠ 0) (hv : ∀ t, HasDerivAt v a t) (h : m * a = V - T) :
    (∀ t, v t = v 0) ↔ V = T := by
  constructor
  · intro hc
    have h1 := hitrost_t hv 1
    rw [hc 1] at h1
    have ha : a = 0 := by linarith
    rw [ha] at h; linarith
  · intro e t
    have ha : a = 0 := by
      rw [e, sub_self] at h
      exact (mul_eq_zero.1 h).resolve_left hm
    rw [hitrost_t hv, ha]; ring

example := n_brez_sile (fun t => 2 * t) 5 2 30 20 (by norm_num) (linearna 2) (by norm_num)

/-- Napaka »ena sila namesto rezultante«: od vlečne sile V se odšteje trenje T, od sile propelerjev P teža mg; brez tega je
pospešek napačen (T ≠ 0 oziroma g ≠ 0).
trditev: FIZ-OS-9/newtonovi-zakoni#n-rezultanta
besedilo: »**Ena sila namesto rezultante.** V $F = m \cdot a$ gre rezultanta: od vlečne sile odštej trenje, od sile propelerjev težo.« -/
theorem n_rezultanta (m V T a P g b : ℝ) (hm : 0 < m) (hT : T ≠ 0) (hg : g ≠ 0) (h : m * a = V + -T) (h' : m * b = P + -(m * g)) :
    m * a = V - T ∧ a = (V - T) / m ∧ m * a ≠ V ∧ m * b = P - m * g ∧ b = (P - m * g) / m ∧ m * b ≠ P := by
  refine ⟨by linarith, by rw [eq_div_iff hm.ne']; linarith, ?_, by linarith, by rw [eq_div_iff hm.ne']; linarith, ?_⟩
  · intro e; exact hT (by linarith)
  · intro e
    have : m * g = 0 := by linarith
    exact (mul_ne_zero hm.ne' hg) this

example := n_rezultanta 2 30 10 10 30 10 5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napaka »večje telo deluje z večjo silo«: sili para sta enako veliki, pri različnih masah in F ≠ 0 pa sta pospeška različna.
trditev: FIZ-OS-9/newtonovi-zakoni#n-vecje-telo
besedilo: »Po 3. zakonu sta sili para vedno enako veliki. Različna sta le pospeška, ker imata telesi različni masi.« -/
theorem n_vecje_telo (F₁ F₂ m₁ m₂ a₁ a₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hm : m₁ ≠ m₂) (h3 : F₂ = -F₁) (hF : F₁ ≠ 0)
    (n₁ : m₁ * a₁ = F₁) (n₂ : m₂ * a₂ = F₂) : |F₁| = |F₂| ∧ |a₁| ≠ |a₂| := by
  refine ⟨by rw [h3, abs_neg], fun e => ?_⟩
  have e₁ : m₁ * |a₁| = |F₁| := by rw [← n₁, abs_mul, abs_of_pos h₁]
  have e₂ : m₂ * |a₂| = |F₁| := by rw [← abs_neg F₁, ← h3, ← n₂, abs_mul, abs_of_pos h₂]
  have ha : |a₂| ≠ 0 := by
    intro h0
    rw [h0, mul_zero] at e₂
    exact hF (abs_eq_zero.1 e₂.symm)
  rw [e, ← e₂] at e₁
  exact hm (mul_right_cancel₀ ha e₁)

example := n_vecje_telo (-2.4) 2.4 0.4 0.8 (-6) 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Napaka masa/teža: masa 50 ima težo 500.
trditev: FIZ-OS-9/newtonovi-zakoni#n-masa-teza
besedilo: »Teža je sila: $F_g = m \cdot g = 500\,\mathrm{N}$« -/
theorem n_masa_teza (Fg m g : ℝ) (h : Fg = m * g) (hm : m = 50) (hg : g = 10) : Fg = 500 := by rw [h, hm, hg]; norm_num

example := n_masa_teza 500 50 10 (by norm_num) rfl rfl

/-! ## Povzetek -/

/-- Povzetek 2. zakona: iz v′ = F/m sledi F = m·a, a je v smeri F; N = kg·m/s².
trditev: FIZ-OS-9/newtonovi-zakoni#povzetek-drugi
besedilo: »**2. zakon:** $F = m \cdot a$, pospešek ima smer rezultante; $1\,\mathrm{N} = 1\,\mathrm{kg \cdot m/s^2}$.« -/
theorem povzetek_drugi (r v F : ℝ → E) (m : ℝ) (h : Gibanje r v F m) (t kg met s N : ℝ) (hN : N = kg * (met / s ^ 2)) :
    F t = m • deriv v t ∧ SameRay ℝ (F t) (deriv v t) ∧ 1 * N = 1 * (kg * met / s ^ 2) := by
  have e : F t = m • deriv v t := by rw [(h.newton t).deriv, smul_smul, mul_inv_cancel₀ h.masa.ne', one_smul]
  exact ⟨e, by rw [e]; exact SameRay.sameRay_pos_smul_left _ h.masa, by rw [hN]; ring⟩

example := povzetek_drugi _ _ _ 2 (zgled_sila 2 (by norm_num) (EuclideanSpace.single 0 5)) 1 1 1 1 1 (by norm_num)

/-- Povzetek: teža pada z g = 10 (m ≠ 0) je m·g, teža na enoto mase je 10.
trditev: FIZ-OS-9/newtonovi-zakoni#povzetek-teza
besedilo: »$F_g = m \cdot g$, $g \approx 10\,\mathrm{N/kg}$« -/
theorem povzetek_teza (Fg m a g : ℝ) (hm : m ≠ 0) (h : m * a = Fg) (ha : a = g) (hg : g = 10) : Fg = m * g ∧ Fg / m = 10 := by
  have e := teza Fg m a g h ha
  refine ⟨e, ?_⟩
  rw [e, hg]; field_simp

example := povzetek_teza 20 2 10 10 (by norm_num) (by norm_num) rfl rfl

/-- Povzetek 3. zakona: sili para sta nasprotno enaki; telesi z masama m₁, m₂ dobita vsako svoj pospešek, ki pri F ≠ 0 ni nič.
trditev: FIZ-OS-9/newtonovi-zakoni#povzetek-tretji
besedilo: »**3. zakon (zakon o vzajemnem učinku):** sili para sta enako veliki, nasprotni in delujeta na različni telesi, zato se ne izničita.« -/
theorem povzetek_tretji (F₁ F₂ a₁ a₂ : E) (m₁ m₂ : ℝ) (h3 : F₂ = -F₁) (hF : F₁ ≠ 0) (n₁ : m₁ • a₁ = F₁)
    (n₂ : m₂ • a₂ = F₂) : ‖F₁‖ = ‖F₂‖ ∧ a₁ ≠ 0 ∧ a₂ ≠ 0 := by
  refine ⟨by rw [h3, norm_neg], ?_, ?_⟩
  · rintro rfl; exact hF (by rw [← n₁, smul_zero])
  · rintro rfl
    rw [smul_zero, h3] at n₂
    exact hF (neg_eq_zero.1 n₂.symm)

example := povzetek_tretji (EuclideanSpace.single 0 1) (-EuclideanSpace.single 0 1) (EuclideanSpace.single 0 1)
  (-EuclideanSpace.single 0 1) 1 1 rfl (by simp) (by simp) (by simp)

/-- Povzetek za naloge: pospešek je vsota vseh sil na telo, deljena z maso (m ≠ 0).
trditev: FIZ-OS-9/newtonovi-zakoni#povzetek-naloge
besedilo: »Pri nalogi: vse sile na telo, nato rezultanta, nato $a = F/m$.« -/
theorem povzetek_naloge {ι : Type*} [Fintype ι] (sila : ι → ℝ) (F m a : ℝ) (hm : m ≠ 0) (hF : F = ∑ i, sila i) :
    m * a = ∑ i, sila i ↔ a = F / m := by rw [hF, eq_div_iff hm, mul_comm]

example := povzetek_naloge (![24, -15]) 9 1.5 6 (by norm_num) (by simp; norm_num)

/-! ## Drugače -/

/-- Na sliki: V > T: rezultanta in pospešek v desno; V = T: stalna hitrost (ali mirovanje, če je začetna hitrost nič).
trditev: FIZ-OS-9/newtonovi-zakoni#slika
besedilo: »Če je desna puščica daljša od leve, kaže rezultanta desno in škatla pospešuje desno. Če sta enako dolgi, se škatla giblje s stalno hitrostjo ali miruje.« -/
theorem slika (v : ℝ → ℝ) (m a V T : ℝ) (hm : 0 < m) (hv : ∀ t, HasDerivAt v a t) (h : m * a = V - T) :
    (T < V → 0 < V - T ∧ 0 < a) ∧ (V = T → (∀ t, v t = v 0) ∧ (v 0 = 0 → ∀ t, v t = 0)) := by
  refine ⟨fun e => ⟨by linarith, ?_⟩, fun e => ?_⟩
  · exact pos_of_mul_pos_right (by rw [h]; linarith) hm.le
  · have hc := (n_brez_sile v m a V T hm.ne' hv h).2 e
    exact ⟨hc, fun h0 t => by rw [hc, h0]⟩

example := (slika (fun t => 2 * t) 5 2 30 20 (by norm_num) (linearna 2) (by norm_num)).1 (by norm_num)

/-- Voziček: za enak pospešek a > 0 potrebuje večja masa večjo silo.
trditev: FIZ-OS-9/newtonovi-zakoni#vozicek
besedilo: »prazen pospešiš z majhno silo, poln potrebuje večjo za enak pospešek. To je $F = m \cdot a$.« -/
theorem vozicek (m M a F G : ℝ) (hm : m < M) (ha : 0 < a) (h : F = m * a) (h' : G = M * a) : F < G := by
  rw [h, h']; exact mul_lt_mul_of_pos_right hm ha

example := vozicek 10 40 1 10 40 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: pri stalni hitrosti je rezultanta nič.
trditev: FIZ-OS-9/newtonovi-zakoni#k2-stalna
besedilo: »Pri stalni hitrosti je rezultanta nič.« -/
theorem k2_stalna (r v F : ℝ → E) (m : ℝ) (h : Gibanje r v F m) (hc : ∀ t s, v t = v s) (t : ℝ) : F t = 0 :=
  (stalna_hitrost r v F m h).2 hc t

example := k2_stalna _ _ _ 2 (zgled 2 (by norm_num) (EuclideanSpace.single 0 3)) (fun _ _ => rfl) 1

/-- Kviz 2: pospešek je rezultanta, deljena z maso, in ima njeno smer.
trditev: FIZ-OS-9/newtonovi-zakoni#k2
besedilo: »Iz $F = m \cdot a$: pospešek je rezultanta, deljena z maso, in kaže v smer rezultante.« -/
theorem k2 (F a : E) (m : ℝ) (hm : 0 < m) (h : F = m • a) : a = m⁻¹ • F ∧ SameRay ℝ F a :=
  ⟨by rw [h, smul_smul, inv_mul_cancel₀ hm.ne', one_smul], by rw [h]; exact SameRay.sameRay_pos_smul_left a hm⟩

example := k2 ((2 : ℝ) • EuclideanSpace.single 0 5) (EuclideanSpace.single 0 5) 2 (by norm_num) rfl

/-- Kviz 3: brez zaviranja bi dobil 100/20 = 5, pravi pospešek pa ni 5.
trditev: FIZ-OS-9/newtonovi-zakoni#k3-brez-zaviranja
besedilo: »Pozabil si na zaviranje. V $a = F/m$ vstavimo rezultanto, ne le sile motorja.« -/
theorem k3_brez_zaviranja (a : ℝ) (h : 20 * a = 100 - 40) : (100 / 20 : ℝ) = 5 ∧ a ≠ 5 ∧ a = (100 - 40) / 20 := by
  have ha : a = 3 := by linarith
  rw [ha]; norm_num

example := k3_brez_zaviranja 3 (by norm_num)

/-- Kviz 3: seštevek sil bi dal 7; zaviralna sila je −40, zato se odšteje.
trditev: FIZ-OS-9/newtonovi-zakoni#k3-sestevek
besedilo: »Sili si seštel. Zaviralna sila kaže nazaj, zato jo odštejemo.« -/
theorem k3_sestevek (a : ℝ) (h : 20 * a = 100 + -40) : ((100 + 40) / 20 : ℝ) = 7 ∧ a ≠ 7 ∧ (100 + -40 : ℝ) = 100 - 40 := by
  have ha : a = 3 := by linarith
  rw [ha]; norm_num

example := k3_sestevek 3 (by norm_num)

/-- Kviz 3: 60 · 20 = 1200 ni pospešek; ta je 60/20.
trditev: FIZ-OS-9/newtonovi-zakoni#k3-mnozenje
besedilo: »Rezultanto si pomnožil z maso. Pospešek dobiš z deljenjem.« -/
theorem k3_mnozenje (a : ℝ) (h : 20 * a = 100 - 40) : ((100 - 40) * 20 : ℝ) = 1200 ∧ a ≠ 1200 ∧ a = (100 - 40) / 20 := by
  have ha : a = 3 := by linarith
  rw [ha]; norm_num

example := k3_mnozenje 3 (by norm_num)

/-- Kviz 3: rezultanta in pospešek robota.
trditev: FIZ-OS-9/newtonovi-zakoni#k3
besedilo: »$F = 100\,\mathrm{N} - 40\,\mathrm{N} = 60\,\mathrm{N}$, $a = \dfrac{60\,\mathrm{N}}{20\,\mathrm{kg}} = 3\,\mathrm{m/s^2}$.« -/
theorem k3 (F a : ℝ) (hF : F = 100 + -40) (h : 20 * a = F) :
    F = 100 - 40 ∧ (100 - 40 : ℝ) = 60 ∧ a = 60 / 20 ∧ (60 / 20 : ℝ) = 3 := by
  refine ⟨by linarith, by norm_num, by linarith, by norm_num⟩

example := k3 60 3 (by norm_num) (by norm_num)

/-- Kviz 4: brez teže bi dobil 30/2 = 15; pravi pospešek je iz rezultante 30 − 2·10.
trditev: FIZ-OS-9/newtonovi-zakoni#k4-teza
besedilo: »Na dron deluje tudi teža navzdol. V drugi zakon gre rezultanta.« -/
theorem k4_teza (a : ℝ) (h : 2 * a = 30 - 2 * 10) : (30 / 2 : ℝ) = 15 ∧ a ≠ 15 ∧ 2 * a ≠ 30 := by
  have ha : a = 5 := by linarith
  rw [ha]; norm_num

example := k4_teza 5 (by norm_num)

/-- Kviz 4: iz F = m·a sledi a = F/m; množenje 30 · 2 = 60 ne da pravega pospeška.
trditev: FIZ-OS-9/newtonovi-zakoni#k4-mnozenje
besedilo: »Iz $F = m \cdot a$ sledi $a = F/m$, torej delimo.« -/
theorem k4_mnozenje (F m a b : ℝ) (hm : m ≠ 0) (h : F = m * a) (hb : 2 * b = 30 - 2 * 10) :
    a = F / m ∧ (30 * 2 : ℝ) = 60 ∧ b ≠ 60 := by
  refine ⟨drugi_zakon_a F m a hm h.symm, by norm_num, fun e => by rw [e] at hb; norm_num at hb⟩

example := k4_mnozenje 10 2 5 5 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: 20 N je teža mase 2 kg in nastopa v rezultanti; deljenje z 20 namesto z 2 da napačen pospešek.
trditev: FIZ-OS-9/newtonovi-zakoni#k4-newtoni
besedilo: »V $a = F/m$ je masa v kilogramih. V newtonih je teža, ki jo potrebuješ za rezultanto.« -/
theorem k4_newtoni (Fg a : ℝ) (hg : Fg = 2 * 10) (h : 2 * a = 30 - Fg) :
    Fg = 20 ∧ a = (30 - Fg) / 2 ∧ a ≠ (30 - Fg) / Fg ∧ a ≠ 30 / Fg := by
  have h1 : Fg = 20 := by linarith
  have ha : a = 5 := by linarith
  rw [ha, h1]; norm_num

example := k4_newtoni 20 5 (by norm_num) (by norm_num)

/-- Kviz 4: teža, rezultanta in pospešek drona, navzgor.
trditev: FIZ-OS-9/newtonovi-zakoni#k4
besedilo: »$F_g = 2 \cdot 10 = 20\,\mathrm{N}$, $F = 30\,\mathrm{N} - 20\,\mathrm{N} = 10\,\mathrm{N}$, $a = \dfrac{10\,\mathrm{N}}{2\,\mathrm{kg}} = 5\,\mathrm{m/s^2}$ navzgor.« -/
theorem k4 (Fg F a : ℝ) (hg : Fg = 2 * 10) (hF : F = 30 + -Fg) (h : 2 * a = F) :
    (Fg = 2 * 10 ∧ (2 * 10 : ℝ) = 20) ∧ (F = 30 - 20 ∧ (30 - 20 : ℝ) = 10) ∧ a = 10 / 2 ∧ (10 / 2 : ℝ) = 5 ∧ 0 < a := by
  refine ⟨⟨hg, by norm_num⟩, ⟨by linarith, by norm_num⟩, by linarith, by norm_num, by linarith⟩

example := k4 20 10 5 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 5: sili para na različni telesi; pri F ≠ 0 dobi vsako svoj neničelni pospešek F/m.
trditev: FIZ-OS-9/newtonovi-zakoni#k5-ne-iznicita
besedilo: »Sili delujeta na različni vozili, zato se ne izničita: vsako vozilo dobi svoj pospešek.« -/
theorem k5_ne_iznicita (F₁ F₂ m₁ m₂ a₁ a₂ : ℝ) (h₁ : 0 < m₁) (h₂ : 0 < m₂) (hF : F₁ ≠ 0) (h3 : F₂ = -F₁) (n₁ : m₁ * a₁ = F₁)
    (n₂ : m₂ * a₂ = F₂) : a₁ = F₁ / m₁ ∧ a₂ = F₂ / m₂ ∧ a₁ ≠ 0 ∧ a₂ ≠ 0 := by
  refine ⟨drugi_zakon_a _ _ _ h₁.ne' n₁, drugi_zakon_a _ _ _ h₂.ne' n₂, ?_, ?_⟩
  · rintro rfl; exact hF (by linarith)
  · rintro rfl; exact hF (by linarith)

example := k5_ne_iznicita 1000 (-1000) 1000 10000 1 (-0.1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Kviz 5: sili enako veliki, avto z manjšo maso ima (F ≠ 0) večji pospešek.
trditev: FIZ-OS-9/newtonovi-zakoni#k5
besedilo: »Po 3. zakonu sta sili enako veliki. Po $a = F/m$ ima lažji avto večji pospešek« -/
theorem k5 (F₁ F₂ m₁ m₂ a₁ a₂ : ℝ) (h₁ : 0 < m₁) (hm : m₁ < m₂) (hF : F₁ ≠ 0) (h3 : F₂ = -F₁) (n₁ : m₁ * a₁ = F₁)
    (n₂ : m₂ * a₂ = F₂) : |F₁| = |F₂| ∧ |a₂| < |a₁| := by
  have h₂ := h₁.trans hm
  refine ⟨by rw [h3, abs_neg], ?_⟩
  rw [drugi_zakon_a _ _ _ h₁.ne' n₁, drugi_zakon_a _ _ _ h₂.ne' n₂, h3, abs_div, abs_div, abs_neg, abs_of_pos h₁, abs_of_pos h₂]
  exact div_lt_div_of_pos_left (abs_pos.2 hF) h₁ hm

example := k5 1000 (-1000) 1000 10000 1 (-0.1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_OS_9.NewtonoviZakoni
