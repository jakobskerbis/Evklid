/-
vir: content/lessons/FIZ-SS-1/enakomerno-pospeseno-gibanje.md
sha256: 80ecceebdec21794a5fc593997b4835c58481125faf5ab0458b4650391fd1d31
Model: gibanje po premici opišeta funkciji časa x (lega) in v (hitrost). `Giblje x v a v₀` pove natanko definicije: hitrost je
odvod lege, pospešek (odvod hitrosti) je ves čas a, v(0) = v₀. Enačbi v = v₀ + a·t in s = v₀·t + a·t²/2 sta iz tega
izpeljani z odvodom (`Giblje.v_enacba`, `Giblje.s_enacba`), vsi računi pa iz njiju. `premik x t` = x(t) − x(0) je s iz enačb
lekcije (do obrata enak prepotovani poti, `premik_je_pot`), prepotovana pot je `prevozeno v t` = ∫|v|. Ploščina pod grafom je
integral. Ana: a = 2, v₀ = 0; Bor: a = 0, v₀ = 4. `vzorec` pokaže, da za vsaka a in v₀ takšno gibanje obstaja. Količine so
realna števila v m, s, m/s, m/s²; enote so izpuščene, 1 km/h = 1000/3600 m/s (`kmh`). »≈« je dokazan z mejami.
Ni v Leanu: izmerjeni podatki o avtih, krvi, telefonu in resničnih pospeških (vhodni podatki računov), privzetek stalnega
pospeška za resnična telesa, risbe, navodila za aplikacijo in simulacijo, primerjava z rastjo otroka, opis tangente kot
»premice, ki se krivulje le dotakne« (uporabljen je odvod), razlaga z zelo ozkimi pasovi (dokazan je integral), postopek
reševanja in izbira enačbe, reakcijska pot kot opis, preglednica z imeni grafov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.EnakomernoPospesenoGibanje

/-- Premo gibanje s stalnim pospeškom a in začetno hitrostjo v₀: v je odvod lege x, a je odvod v. -/
structure Giblje (x v : ℝ → ℝ) (a v₀ : ℝ) : Prop where
  hitrost : ∀ t, HasDerivAt x (v t) t
  pospesek : ∀ t, HasDerivAt v a t
  zacetna : v 0 = v₀

/-- Premik v času t. -/
def premik (x : ℝ → ℝ) (t : ℝ) : ℝ := x t - x 0

/-- Prepotovana pot v času t: integral velikosti hitrosti. -/
noncomputable def prevozeno (v : ℝ → ℝ) (t : ℝ) : ℝ := ∫ u in (0 : ℝ)..t, |v u|

/-- Hitrost x km/h v m/s. -/
noncomputable def kmh (x : ℝ) : ℝ := x * 1000 / 3600

/-- pomozno -/
theorem dolocena {f g f' : ℝ → ℝ} (hf : ∀ t, HasDerivAt f (f' t) t) (hg : ∀ t, HasDerivAt g (f' t) t)
    (h0 : f 0 = g 0) (t : ℝ) : f t = g t := by
  have hd : ∀ t, HasDerivAt (fun x => f x - g x) 0 t := fun t => by
    have h := (hf t).sub (hg t)
    rw [sub_self] at h
    exact h
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [h0, sub_self] at this
  linarith

/-- pomozno -/
theorem odvod_v (a v₀ t : ℝ) : HasDerivAt (fun t => v₀ + a * t) a t := by
  simpa using ((hasDerivAt_id t).const_mul a).const_add v₀

/-- pomozno -/
theorem odvod_x (c a v₀ t : ℝ) : HasDerivAt (fun t => c + v₀ * t + a * t ^ 2 / 2) (v₀ + a * t) t := by
  have h1 := ((hasDerivAt_id t).const_mul v₀).const_add c
  have h2 := ((hasDerivAt_pow 2 t).const_mul a).div_const 2
  have h3 : v₀ + a * t = v₀ * 1 + a * (↑2 * t ^ (2 - 1)) / 2 := by push_cast; ring
  rw [h3]
  exact (h1.add h2).congr_deriv rfl

/-- Za vsaka a in v₀ obstaja enakomerno pospešeno gibanje (priča za primere).
pomozno -/
theorem vzorec (a v₀ : ℝ) : Giblje (fun t => 0 + v₀ * t + a * t ^ 2 / 2) (fun t => v₀ + a * t) a v₀ :=
  ⟨odvod_x 0 a v₀, odvod_v a v₀, by simp⟩

/-- pomozno -/
theorem Giblje.v_enacba {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (t : ℝ) : v t = v₀ + a * t :=
  dolocena (f' := fun _ => a) h.pospesek (odvod_v a v₀) (by simp [h.zacetna]) t

/-- pomozno -/
theorem Giblje.s_enacba {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (t : ℝ) :
    premik x t = v₀ * t + a * t ^ 2 / 2 := by
  have := dolocena (g := fun t => x 0 + v₀ * t + a * t ^ 2 / 2) h.hitrost
    (fun t => by rw [h.v_enacba t]; exact odvod_x _ a v₀ t) (by simp) t
  rw [premik, this]; ring

/-- pomozno -/
theorem Giblje.zvezna {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) : Continuous v :=
  continuous_iff_continuousAt.2 fun t => (h.pospesek t).continuousAt

/-- Ploščina pod v(t) od p do q je x(q) − x(p).
pomozno -/
theorem Giblje.ploscina {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (p q : ℝ) :
    ∫ u in p..q, v u = x q - x p :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h.hitrost u) (h.zvezna.intervalIntegrable _ _)

/-- pomozno -/
theorem Giblje.razlika {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (p q : ℝ) :
    x q - x p = (v₀ * q + a * q ^ 2 / 2) - (v₀ * p + a * p ^ 2 / 2) := by
  have h1 := h.s_enacba q
  have h2 := h.s_enacba p
  rw [premik] at h1 h2; linarith

/-- Enačba brez časa.
pomozno -/
theorem Giblje.brez_casa {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Giblje x v a v₀) (t : ℝ) :
    v t ^ 2 = v₀ ^ 2 + 2 * a * premik x t := by
  rw [h.v_enacba, h.s_enacba]; ring

/-- Ustavljanje: pri v(t) = 0 in a < 0 je zavorna pot v₀²/(2|a|).
pomozno -/
theorem Giblje.zavorna {x v : ℝ → ℝ} {a v₀ t : ℝ} (h : Giblje x v a v₀) (ha : a < 0) (hv : v t = 0) :
    premik x t = v₀ ^ 2 / (2 * |a|) := by
  have hb := h.brez_casa t
  rw [hv] at hb
  rw [abs_of_neg ha, eq_div_iff (by linarith)]; linarith

/-! ## Razlaga: dva na stezi -/

/-- Tabela: Anine hitrosti po 0, 1, 2, 3, 4 s so 0, 2, 4, 6, 8; vsako sekundo +2.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#tabela-hitrost
besedilo: »Drugi stolpec raste vsakič za enako, za $2\,\mathrm{m/s}$.« -/
theorem tabela_hitrost (x v : ℝ → ℝ) (h : Giblje x v 2 0) :
    v 0 = 0 ∧ v 1 = 2 ∧ v 2 = 4 ∧ v 3 = 6 ∧ v 4 = 8 ∧ ∀ t, v (t + 1) - v t = 2 := by
  simp only [h.v_enacba]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun t => by ring⟩

example := tabela_hitrost _ _ (vzorec 2 0)

/-- Tabela: skupne poti; splošno je Anina pot kvadrat časa.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#tabela-pot
besedilo: »Skupne poti so $1$, $4$, $9$, $16$, kvadrati časov.« -/
theorem tabela_pot (x v : ℝ → ℝ) (h : Giblje x v 2 0) :
    premik x 1 = 1 ∧ premik x 2 = 4 ∧ premik x 3 = 9 ∧ premik x 4 = 16 ∧ ∀ t, premik x t = t ^ 2 := by
  simp only [h.s_enacba]
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun t => by ring⟩

example := tabela_pot _ _ (vzorec 2 0)

/-- Bor: ploščina pravokotnika pod vodoravno premico v = 4 v 3 s je njegova pot.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#bor-pravokotnik
besedilo: »Za Bora je to pravokotnik: v $3\,\mathrm{s}$ prevozi $3 \cdot 4 = 12\,\mathrm{m}$.« -/
theorem bor_pravokotnik (x v : ℝ → ℝ) (h : Giblje x v 0 4) :
    ∫ u in (0 : ℝ)..3, v u = 3 * 4 ∧ premik x 3 = 12 := by
  rw [h.ploscina, h.razlika, h.s_enacba]; norm_num

example := bor_pravokotnik _ _ (vzorec 0 4)

/-- Ana: pasovi pod premico v(t) v prvi, drugi in tretji sekundi, trikotnik do 3 s in pot v 3 s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#ana-trikotnik
besedilo: »njihove ploščine so $1$, $3$ in $5\,\mathrm{m}$, prav stolpec »pot v sekundi«. Skupaj je to trikotnik: $\dfrac{3\,\mathrm{s} \cdot 6\,\mathrm{m/s}}{2} = 9\,\mathrm{m}$, točno kot v tabeli.« -/
theorem ana_trikotnik (x v : ℝ → ℝ) (h : Giblje x v 2 0) :
    ∫ u in (0 : ℝ)..1, v u = 1 ∧ ∫ u in (1 : ℝ)..2, v u = 3 ∧ ∫ u in (2 : ℝ)..3, v u = 5 ∧
      ∫ u in (0 : ℝ)..3, v u = 3 * v 3 / 2 ∧ 3 * v 3 / 2 = 9 ∧ v 3 = 6 ∧ premik x 3 = 9 := by
  rw [h.ploscina, h.ploscina, h.ploscina, h.ploscina, h.razlika, h.razlika, h.razlika, h.razlika, h.s_enacba, h.v_enacba]
  norm_num

example := ana_trikotnik _ _ (vzorec 2 0)

/-- Premisli: hitrosti sta enaki natanko pri 2 s; po začetku (t > 0) sta poti enaki natanko pri 4 s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#ujame
besedilo: »Enako hitra sta pri $2\,\mathrm{s}$, kjer se grafa sekata. Takrat je Ana še zadaj: njen trikotnik meri $4\,\mathrm{m}$, Borov pravokotnik $8\,\mathrm{m}$. Ujame ga, ko sta ploščini enaki, pri $4\,\mathrm{s}$: $\dfrac{4 \cdot 8}{2} = 16\,\mathrm{m}$ in $4 \cdot 4 = 16\,\mathrm{m}$.« -/
theorem ujame (x v y w : ℝ → ℝ) (h : Giblje x v 2 0) (k : Giblje y w 0 4) :
    (∀ t, v t = w t ↔ t = 2) ∧ premik x 2 = 4 ∧ premik y 2 = 8 ∧
      (∀ t, 0 < t → (premik x t = premik y t ↔ t = 4)) ∧ premik x 4 = 4 * 8 / 2 ∧ (4 * 8 / 2 : ℝ) = 16 ∧
      premik y 4 = 4 * 4 ∧ (4 * 4 : ℝ) = 16 := by
  simp only [h.s_enacba, h.v_enacba, k.s_enacba, k.v_enacba]
  refine ⟨fun t => ⟨fun e => by linarith, fun e => by rw [e]; norm_num⟩, by norm_num, by norm_num, fun t ht => ?_,
    by norm_num, by norm_num, by norm_num, by norm_num⟩
  constructor
  · intro e
    have : t * (t - 4) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h <;> linarith
  · rintro rfl; norm_num

example := (ujame _ _ _ _ (vzorec 2 0) (vzorec 0 4)).2.2.2.1 4 (by norm_num)

/-! ## Točke 1 do 3 -/

/-- 1. Pospešek je sprememba hitrosti na časovno enoto med poljubnima časoma (Δt ≠ 0) in od začetka (t ≠ 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pospesek
besedilo: »$$a = \frac{\Delta v}{\Delta t} = \frac{v - v_0}{t}$$« -/
theorem pospesek (x v : ℝ → ℝ) (a v₀ t₁ t₂ t : ℝ) (h : Giblje x v a v₀) (h12 : t₁ ≠ t₂) (ht : t ≠ 0) :
    a = (v t₂ - v t₁) / (t₂ - t₁) ∧ a = (v t - v₀) / t := by
  have h3 : t₂ - t₁ ≠ 0 := sub_ne_zero.2 h12.symm
  simp only [h.v_enacba]
  exact ⟨by rw [eq_div_iff h3]; ring, by rw [eq_div_iff ht]; ring⟩

example := pospesek _ _ 2 0 1 3 4 (vzorec 2 0) (by norm_num) (by norm_num)

/-- 1. Ana: vsako sekundo hitrejša za 2 m/s, torej je njen (stalni) pospešek 2; naklon premice v(t).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#anin-pospesek
besedilo: »Anin pospešek je $2\,\mathrm{m/s^2}$: hitrost se ji vsako sekundo poveča za $2\,\mathrm{m/s}$. Na grafu $v(t)$ je pospešek naklon premice.« -/
theorem anin_pospesek (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 0) :
    ((∀ t, v (t + 1) - v t = 2) ↔ a = 2) ∧ ∀ t₁ t₂, t₁ ≠ t₂ → (v t₂ - v t₁) / (t₂ - t₁) = a := by
  refine ⟨?_, fun t₁ t₂ h12 => (pospesek x v a 0 t₁ t₂ 1 h h12 one_ne_zero).1.symm⟩
  simp only [h.v_enacba]
  exact ⟨fun k => by linarith [k 0], fun k t => by rw [k]; ring⟩

example := (anin_pospesek _ _ 2 (vzorec 2 0)).2 1 2 (by norm_num)

/-- 2. Pospešek a ≠ 0 je v časih t₁ < t₂ nasproten hitrosti (v·a < 0 še ob t₂): velikost hitrosti se zmanjša.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#zavira
besedilo: »Če ima pospešek nasprotno smer kot hitrost, telo zavira (hitrost se manjša).« -/
theorem zavira (x v : ℝ → ℝ) (a v₀ t₁ t₂ : ℝ) (h : Giblje x v a v₀) (h12 : t₁ < t₂) (hn : v t₂ * a < 0) :
    |v t₂| < |v t₁| := by
  have e : v t₁ = v t₂ - a * (t₂ - t₁) := by rw [h.v_enacba, h.v_enacba]; ring
  have ha : a ≠ 0 := by rintro rfl; simp at hn
  have h1 : 0 < a ^ 2 * (t₂ - t₁) ^ 2 := by have := sub_pos.2 h12; positivity
  have h2 : v t₂ * a * (t₂ - t₁) < 0 := mul_neg_of_neg_of_pos hn (sub_pos.2 h12)
  rw [← sq_lt_sq, e]; nlinarith

example := zavira _ _ (-2.5) 10 0 3 (vzorec (-2.5) 10) (by norm_num) (by norm_num)

/-- 3. Enačba za hitrost, izpeljana iz stalnega odvoda hitrosti.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#enacba-hitrost
besedilo: »$$v = v_0 + a\,t$$« -/
theorem enacba_hitrost (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) : v t = v₀ + a * t := h.v_enacba t

example := enacba_hitrost _ _ 2 3 5 (vzorec 2 3)

/-- 3. Na začetku v₀, vsako sekundo še a.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#vsako-sekundo
besedilo: »kjer je $v_0$ začetna hitrost (ob $t = 0$). Telo ima na začetku $v_0$, nato vsako sekundo pridobi še $a$.« -/
theorem vsako_sekundo (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Giblje x v a v₀) : v 0 = v₀ ∧ ∀ t, v (t + 1) = v t + a := by
  simp only [h.v_enacba]
  exact ⟨by ring, fun t => by ring⟩

example := vsako_sekundo _ _ 2 3 (vzorec 2 3)

/-! ## Točka 4: pot -/

/-- 4. Slika: v₀ = 2, a = 2, t = 3; pravokotnik 6 (pot s stalno hitrostjo 2), trikotnik 9, skupaj 15.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#lik-pod-grafom
besedilo: »Pravokotnik je pot, ki bi jo telo naredilo s stalno hitrostjo $v_0$: $2 \cdot 3 = 6\,\mathrm{m}$. Trikotnik je dodatek zaradi pospeševanja. Njegova osnovnica je $t$, višina pa pridobljena hitrost $a\,t$, zato je ploščina $\dfrac{t \cdot a\,t}{2} = \dfrac{a\,t^2}{2}$, tu $\dfrac{3 \cdot 6}{2} = 9\,\mathrm{m}$. Skupaj $15\,\mathrm{m}$. Splošno:« -/
theorem lik_pod_grafom (x v y w : ℝ → ℝ) (h : Giblje x v 2 2) (k : Giblje y w 0 2) :
    premik y 3 = 2 * 3 ∧ (2 * 3 : ℝ) = 6 ∧ (∀ a t : ℝ, t * (a * t) / 2 = a * t ^ 2 / 2) ∧ v 3 - v 0 = 6 ∧
      (3 * 6 / 2 : ℝ) = 9 ∧ premik x 3 = premik y 3 + 9 ∧ premik x 3 = 15 := by
  simp only [h.s_enacba, h.v_enacba, k.s_enacba]
  exact ⟨by norm_num, by norm_num, fun a t => by ring, by norm_num, by norm_num, by norm_num, by norm_num⟩

example := lik_pod_grafom _ _ _ _ (vzorec 2 2) (vzorec 0 2)

/-- 4. Enačba za pot, izpeljana z odvodom.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#enacba-pot
besedilo: »$$s = v_0\,t + \frac{a\,t^2}{2}$$« -/
theorem enacba_pot (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) : premik x t = v₀ * t + a * t ^ 2 / 2 :=
  h.s_enacba t

example := enacba_pot _ _ 2 3 5 (vzorec 2 3)

/-- 4. Brez začetne hitrosti.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#iz-mirovanja
besedilo: »Pri $v_0 = 0$ pravokotnik izgine in ostane $s = \dfrac{a t^2}{2}$, kot pri Ani.« -/
theorem iz_mirovanja (x v : ℝ → ℝ) (a t : ℝ) (h : Giblje x v a 0) : 0 * t = 0 ∧ premik x t = a * t ^ 2 / 2 := by
  rw [h.s_enacba]; exact ⟨by ring, by ring⟩

example := iz_mirovanja _ _ 2 5 (vzorec 2 0)

/-- 4. Povprečna hitrost je premik, deljen s časom (t ≠ 0); na sliki (v₀ = 2, a = 2, t = 3) je 5, pot 15.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#povprecna-hitrost
besedilo: »Ker hitrost narašča enakomerno, je $\bar v = \dfrac{v_0 + v}{2}$ in $s = \bar v \cdot t$. Na sliki je $\bar v$ črtkana črta pri $5\,\mathrm{m/s}$. Pravokotnik pod njo, $5 \cdot 3 = 15\,\mathrm{m}$, ima enako ploščino kot lik pod premico« -/
theorem povprecna_hitrost (x v y w : ℝ → ℝ) (a v₀ t p : ℝ) (h : Giblje x v a v₀) (ht : t ≠ 0)
    (hp : p = premik x t / t) (k : Giblje y w 2 2) :
    p = (v₀ + v t) / 2 ∧ premik x t = p * t ∧ (w 0 + w 3) / 2 = 5 ∧ (5 * 3 : ℝ) = 15 ∧
      ∫ u in (0 : ℝ)..3, w u = 5 * 3 := by
  rw [hp, h.s_enacba, h.v_enacba, k.v_enacba, k.v_enacba, k.ploscina, k.razlika]
  refine ⟨?_, ?_, by norm_num, by norm_num, by norm_num⟩
  · field_simp; ring
  · field_simp

example := povprecna_hitrost _ _ _ _ 2 3 5 _ (vzorec 2 3) (by norm_num) rfl (vzorec 2 2)

/-- 4. Uganka iz uvoda: iz mirovanja s stalnim pospeškom do 27,8 m/s v 7,3 s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#uganka
besedilo: »povprečna hitrost je polovica končne, zato je ob stalnem pospešku $s \approx \dfrac{27{,}8 \cdot 7{,}3}{2} \approx 101\,\mathrm{m}$. Pospešek avta je $\dfrac{27{,}8}{7{,}3} \approx 3{,}8\,\mathrm{m/s^2}$.« -/
theorem uganka (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 0) (hv : v 7.3 = 27.8) :
    premik x 7.3 / 7.3 = 27.8 / 2 ∧ premik x 7.3 = 27.8 * 7.3 / 2 ∧ |premik x 7.3 - 101| < 0.5 ∧
      a = 27.8 / 7.3 ∧ |a - 3.8| < 0.05 := by
  rw [h.v_enacba] at hv
  have ha : a = 27.8 / 7.3 := by rw [eq_div_iff (by norm_num)]; linarith
  rw [h.s_enacba, ha, abs_lt, abs_lt]; norm_num

example := uganka _ _ (27.8 / 7.3) (vzorec (27.8 / 7.3) 0) (by norm_num)

/-! ## Točka 5: enačba brez časa -/

/-- 5. Izločimo čas (a ≠ 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#izlocimo-cas
besedilo: »**5. Enačba brez časa.** Pot je povprečna hitrost krat čas, čas pa iz enačbe za hitrost izrazimo kot $t = \dfrac{v - v_0}{a}$. Torej je $s = \dfrac{v_0 + v}{2} \cdot \dfrac{v - v_0}{a}$. Zmnožek vsote in razlike da $v^2 - v_0^2$, zato:« -/
theorem izlocimo_cas (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ha : a ≠ 0) :
    t = (v t - v₀) / a ∧ premik x t = (v₀ + v t) / 2 * t ∧ premik x t = (v₀ + v t) / 2 * ((v t - v₀) / a) ∧
      (v₀ + v t) * (v t - v₀) = v t ^ 2 - v₀ ^ 2 := by
  have ht : t = (v t - v₀) / a := by rw [h.v_enacba]; field_simp; ring
  rw [← ht, h.s_enacba, h.v_enacba]
  exact ⟨rfl, by ring, by ring, by ring⟩

example := izlocimo_cas _ _ 2 3 5 (vzorec 2 3) (by norm_num)

/-- 5. Enačba brez časa (tudi za a = 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#brez-casa
besedilo: »$$v^2 = v_0^2 + 2\,a\,s$$« -/
theorem brez_casa (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) : v t ^ 2 = v₀ ^ 2 + 2 * a * premik x t :=
  h.brez_casa t

example := brez_casa _ _ 2 3 5 (vzorec 2 3)

/-- 5. Zavorna pot (a < 0, v(t) = 0) in primerjava z gibanjem, ki ima isti pospešek in dvojno začetno hitrost.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#zavorna-pot
besedilo: »Pri ustavljanju je $v = 0$, zato je zavorna pot $s = \dfrac{v_0^2}{2|a|}$: dvojna hitrost, štirikratna zavorna pot.« -/
theorem zavorna_pot (x v y w : ℝ → ℝ) (a v₀ t t' : ℝ) (h : Giblje x v a v₀) (k : Giblje y w a (2 * v₀)) (ha : a < 0)
    (hv : v t = 0) (hw : w t' = 0) : premik x t = v₀ ^ 2 / (2 * |a|) ∧ premik y t' = 4 * premik x t := by
  rw [h.zavorna ha hv, k.zavorna ha hw]; exact ⟨rfl, by ring⟩

example := zavorna_pot _ _ _ _ (-2) 10 5 10 (vzorec (-2) 10) (vzorec (-2) (2 * 10)) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Točka 6: grafi -/

/-- 6. Ploščina pod a(t) = a od 0 do t.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#graf-pospeska
besedilo: »ploščina pod njo, $a\,t$, je sprememba hitrosti.« -/
theorem graf_pospeska (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) :
    ∫ _u in (0 : ℝ)..t, a = a * t ∧ a * t = v t - v 0 := by
  rw [h.v_enacba, h.v_enacba]
  exact ⟨by simp [mul_comm], by ring⟩

example := graf_pospeska _ _ 2 3 5 (vzorec 2 3)

/-- 6. Graf s(t) je graf kvadratne funkcije; pri a > 0 njegov naklon (odvod) narašča, pri v₀ ≥ 0 in t ≥ 0 je zato vse strmejši; Ana s = t², Bor s = 4t.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#graf-poti
besedilo: »krivulja, ki je pri $a > 0$ in $v_0 \ge 0$ vse strmejša (graf kvadratne odvisnosti). Slika kaže Anino pot $s = t^2$ in črtkano Borovo pot $s = 4t$« -/
theorem graf_poti (x v y w z u : ℝ → ℝ) (a v₀ : ℝ) (h : Giblje x v a v₀) (ha : 0 < a) (k : Giblje y w 2 0)
    (m : Giblje z u 0 4) : StrictMono (deriv x) ∧
      (0 ≤ v₀ → ∀ p q, 0 ≤ p → p < q → |deriv x p| < |deriv x q|) ∧ (∀ t, premik x t = a / 2 * t ^ 2 + v₀ * t + 0) ∧
      (∀ t, premik y t = t ^ 2) ∧ ∀ t, premik z t = 4 * t := by
  refine ⟨fun p q hpq => ?_, fun h0 p q hp hpq => ?_, fun t => ?_, fun t => ?_, fun t => ?_⟩
  · rw [(h.hitrost p).deriv, (h.hitrost q).deriv, h.v_enacba, h.v_enacba]; nlinarith
  · have hq := hp.trans hpq.le
    rw [(h.hitrost p).deriv, (h.hitrost q).deriv, h.v_enacba, h.v_enacba, abs_of_nonneg (by positivity),
      abs_of_nonneg (by positivity)]
    nlinarith
  · rw [h.s_enacba]; ring
  · rw [k.s_enacba]; ring
  · rw [m.s_enacba]; ring

example := graf_poti _ _ _ _ _ _ 2 0 (vzorec 2 0) (by norm_num) (vzorec 2 0) (vzorec 0 4)

/-- 6. Naklon tangente (odvod poti) pri 2 s je enak naklonu Borove premice; Ana je še 4 m zadaj.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#tangenta
besedilo: »Pri $t = 2\,\mathrm{s}$ je vzporedna Borovi premici: Ana je takrat enako hitra kot Bor, $4\,\mathrm{m/s}$, a je še $4\,\mathrm{m}$ za njim ($4\,\mathrm{m}$ proti $8\,\mathrm{m}$).« -/
theorem tangenta (x v y w : ℝ → ℝ) (h : Giblje x v 2 0) (k : Giblje y w 0 4) :
    deriv x 2 = deriv y 2 ∧ v 2 = 4 ∧ w 2 = 4 ∧ premik x 2 = 4 ∧ premik y 2 = 8 ∧ premik y 2 - premik x 2 = 4 := by
  rw [(h.hitrost 2).deriv, (k.hitrost 2).deriv]
  simp only [h.s_enacba, h.v_enacba, k.s_enacba, k.v_enacba]; norm_num

example := tangenta _ _ _ _ (vzorec 2 0) (vzorec 0 4)

/-- 6. Pri 4 s: isti kraj, dvakratna hitrost; s pospeškom a > 0 jo dohiti pri 8/a (večji pospešek, prej), pri a = 1 pri 8 s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#ujame-pospesek
besedilo: »Pri $4\,\mathrm{s}$ se grafa sekata: Ana Bora ujame pri $16\,\mathrm{m}$ in je takrat dvakrat hitrejša od njega. Nato spreminjaj pospešek: pri večjem je parabola strmejša in presečišče pride prej, pri $1\,\mathrm{m/s^2}$ Ana Bora ujame šele pri $8\,\mathrm{s}$.« -/
theorem ujame_pospesek (x v y w : ℝ → ℝ) (h : Giblje x v 2 0) (k : Giblje y w 0 4) :
    premik x 4 = 16 ∧ premik y 4 = 16 ∧ v 4 = 2 * w 4 ∧
      (∀ (p q : ℝ → ℝ) (a : ℝ), Giblje p q a 0 → 0 < a → ∀ t, 0 < t → (premik p t = premik y t ↔ t = 8 / a)) ∧
      (∀ a b : ℝ, 0 < a → a < b → 8 / b < 8 / a) ∧ (8 / 1 : ℝ) = 8 := by
  simp only [h.s_enacba, h.v_enacba, k.s_enacba, k.v_enacba]
  refine ⟨by norm_num, by norm_num, by norm_num, fun p q a m ha t ht => ?_,
    fun a b ha hab => div_lt_div_of_pos_left (by norm_num) ha hab, by norm_num⟩
  rw [m.s_enacba, eq_div_iff ha.ne']
  constructor
  · intro e
    have : t * (t * a - 8) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h <;> linarith
  · intro e
    linear_combination t / 2 * e

example := (ujame_pospesek _ _ _ _ (vzorec 2 0) (vzorec 0 4)).2.2.2.1 _ _ 1 (vzorec 1 0) (by norm_num) 8 (by norm_num)
example := (ujame_pospesek _ _ _ _ (vzorec 2 0) (vzorec 0 4)).2.2.2.2.1 1 2 (by norm_num) (by norm_num)

/-- Premisli: dvojni čas iz mirovanja: dvojna hitrost, štirikratna pot.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#dvojni-cas
besedilo: »Štirikrat. Pri dvojnem času je dvakrat večja tudi končna hitrost, zato ima trikotnik pod $v(t)$ dvakrat daljšo osnovnico in dvakrat večjo višino. V formuli $s = \dfrac{a t^2}{2}$ se to vidi kot kvadrat časa.« -/
theorem dvojni_cas (x v : ℝ → ℝ) (a t : ℝ) (h : Giblje x v a 0) :
    premik x (2 * t) = 4 * premik x t ∧ v (2 * t) = 2 * v t ∧ premik x t = a * t ^ 2 / 2 := by
  simp only [h.s_enacba, h.v_enacba]
  exact ⟨by ring, by ring, by ring⟩

example := dvojni_cas _ _ 2 3 (vzorec 2 0)

/-- Simulacija: v₀ = 10, a = −2,5; ustavi se natanko pri 4 s, poti v posameznih sekundah.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#simulacija
besedilo: »premica pada in pri $10 : 2{,}5 = 4\,\mathrm{s}$ doseže ničlo. Pike na cesti (lega vsako sekundo) so vse bolj skupaj: $8{,}75\,\mathrm{m}$; $6{,}25\,\mathrm{m}$; $3{,}75\,\mathrm{m}$; $1{,}25\,\mathrm{m}$« -/
theorem simulacija (x v : ℝ → ℝ) (h : Giblje x v (-2.5) 10) : (∀ t, v t = 0 ↔ t = 4) ∧ (10 : ℝ) / 2.5 = 4 ∧ StrictAnti v ∧
    x 1 - x 0 = 8.75 ∧ x 2 - x 1 = 6.25 ∧ x 3 - x 2 = 3.75 ∧ x 4 - x 3 = 1.25 := by
  simp only [h.razlika, h.v_enacba]
  refine ⟨fun t => ⟨fun e => by linarith, fun e => by rw [e]; norm_num⟩, by norm_num, fun p q hpq => ?_, by norm_num,
    by norm_num, by norm_num, by norm_num⟩
  rw [h.v_enacba, h.v_enacba]; linarith

example := simulacija _ _ (vzorec (-2.5) 10)

/-- Simulacija po 4 s: hitrost je negativna, vozilo pelje vzvratno.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#vzvratno
besedilo: »Če pustiš teči naprej, pelje vzvratno, ker pospešek ostane enak.« -/
theorem vzvratno (x v : ℝ → ℝ) (h : Giblje x v (-2.5) 10) (t : ℝ) (ht : 4 < t) : v t < 0 := by
  rw [h.v_enacba]; linarith

example := vzvratno _ _ (vzorec (-2.5) 10) 6 (by norm_num)

/-! ## Primer 1: skiro -/

/-- Primer 1, obrazca.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p1-obrazec
besedilo: »$v = v_0 + a\,t$, $s = v_0\,t + \dfrac{a\,t^2}{2}$« -/
theorem p1_obrazec (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) :
    v t = v₀ + a * t ∧ premik x t = v₀ * t + a * t ^ 2 / 2 := ⟨h.v_enacba t, h.s_enacba t⟩

example := p1_obrazec _ _ 1.5 0 4 (vzorec 1.5 0)

/-- Primer 1, 1. korak.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p1-1
besedilo: »Hitrost: $v = v_0 + at = 0 + 1{,}5 \cdot 4{,}0 = 6{,}0\,\mathrm{m/s}$. Vsako sekundo pridobi $1{,}5\,\mathrm{m/s}$, to pa štirikrat.« -/
theorem p1_1 (x v : ℝ → ℝ) (h : Giblje x v 1.5 0) : v 4 = 0 + 1.5 * 4 ∧ (0 + 1.5 * 4 : ℝ) = 6 ∧
    ∀ t, v (t + 1) - v t = 1.5 := by
  simp only [h.v_enacba]
  exact ⟨trivial, by norm_num, fun t => by ring⟩

example := p1_1 _ _ (vzorec 1.5 0)

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p1-2
besedilo: »Pot (ker je $v_0 = 0$, ostane samo trikotnik): $s = \dfrac{a t^2}{2} = \dfrac{1{,}5 \cdot 16}{2} = 12\,\mathrm{m}$.« -/
theorem p1_2 (x v : ℝ → ℝ) (h : Giblje x v 1.5 0) : premik x 4 = 1.5 * 16 / 2 ∧ (1.5 * 16 / 2 : ℝ) = 12 := by
  rw [h.s_enacba]; norm_num

example := p1_2 _ _ (vzorec 1.5 0)

/-- Primer 1, 3. korak: preizkus s povprečno hitrostjo.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p1-3
besedilo: »Preverimo s povprečno hitrostjo: $\bar v = \dfrac{0 + 6{,}0}{2} = 3{,}0\,\mathrm{m/s}$, $s = 3{,}0 \cdot 4{,}0 = 12\,\mathrm{m}$. ✓« -/
theorem p1_3 (x v : ℝ → ℝ) (h : Giblje x v 1.5 0) : premik x 4 / 4 = (0 + 6) / 2 ∧ ((0 + 6) / 2 : ℝ) = 3 ∧
    premik x 4 = 3 * 4 ∧ (3 * 4 : ℝ) = 12 := by
  rw [h.s_enacba]; norm_num

example := p1_3 _ _ (vzorec 1.5 0)

/-- Primer 1, odgovor; 6 m/s je 21,6 km/h.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p1-4
besedilo: »po $4{,}0\,\mathrm{s}$ ima skiro hitrost $6{,}0\,\mathrm{m/s}$ (to je $21{,}6\,\mathrm{km/h}$) in prevozi $12\,\mathrm{m}$.« -/
theorem p1_4 (x v : ℝ → ℝ) (h : Giblje x v 1.5 0) : v 4 = 6 ∧ kmh 21.6 = v 4 ∧ premik x 4 = 12 := by
  rw [h.s_enacba, h.v_enacba]; norm_num [kmh]

example := p1_4 _ _ (vzorec 1.5 0)

/-! ## Primer 2: kolesar -/

/-- Primer 2, obrazci (t ≠ 0) in pretvorba km/h v m/s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p2-obrazec
besedilo: »$a = \dfrac{v - v_0}{t}$, $s = v_0\,t + \dfrac{a\,t^2}{2}$ (hitrost najprej pretvorimo iz $\mathrm{km/h}$ v $\mathrm{m/s}$: delimo s $3{,}6$)« -/
theorem p2_obrazec (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ht : t ≠ 0) :
    a = (v t - v₀) / t ∧ premik x t = v₀ * t + a * t ^ 2 / 2 ∧ ∀ u, kmh u = u / 3.6 := by
  refine ⟨by rw [h.v_enacba, eq_div_iff ht]; ring, h.s_enacba t, fun u => ?_⟩
  rw [kmh]; ring

example := p2_obrazec _ _ (-2.5) 10 4 (vzorec (-2.5) 10) (by norm_num)

/-- Primer 2, 1. korak.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p2-1
besedilo: »$36\,\mathrm{km/h} = 36 : 3{,}6 = 10\,\mathrm{m/s}$« -/
theorem p2_1 : kmh 36 = 36 / 3.6 ∧ (36 : ℝ) / 3.6 = 10 := by norm_num [kmh]

/-- Primer 2, 2. korak: podatki (36 km/h, ustavi se po 4 s) natanko določijo pospešek.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p2-2
besedilo: »Pospešek: $a = \dfrac{v - v_0}{t} = \dfrac{0 - 10}{4{,}0} = -2{,}5\,\mathrm{m/s^2}$. Predznak je negativen, ker kolesar zavira.« -/
theorem p2_2 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a (kmh 36)) (hv : v 4 = 0) :
    a = (0 - 10) / 4 ∧ ((0 - 10) / 4 : ℝ) = -2.5 ∧ a < 0 := by
  rw [h.v_enacba, p2_1.1, p2_1.2] at hv
  have : a = (0 - 10) / 4 := by linarith
  rw [this]; norm_num

example := p2_2 _ _ (-2.5) (vzorec (-2.5) (kmh 36)) (by norm_num [kmh])

/-- Primer 2, 3. korak.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p2-3
besedilo: »Pot: $s = v_0 t + \dfrac{a t^2}{2} = 10 \cdot 4{,}0 + \dfrac{(-2{,}5)\cdot 16}{2} = 40 - 20 = 20\,\mathrm{m}$.« -/
theorem p2_3 (x v : ℝ → ℝ) (h : Giblje x v (-2.5) 10) :
    premik x 4 = 10 * 4 + -2.5 * 16 / 2 ∧ (10 * 4 + -2.5 * 16 / 2 : ℝ) = 40 - 20 ∧ (40 - 20 : ℝ) = 20 := by
  rw [h.s_enacba]; norm_num

example := p2_3 _ _ (vzorec (-2.5) 10)

/-- Primer 2, 4. korak: naklon premice in ploščina trikotnika pod njo.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p2-4
besedilo: »premica pade z $10\,\mathrm{m/s}$ na $0$ v $4{,}0\,\mathrm{s}$, njen naklon je pospešek $-2{,}5\,\mathrm{m/s^2}$. Ploščina trikotnika pod njo je pot: $\dfrac{4{,}0 \cdot 10}{2} = 20\,\mathrm{m}$.« -/
theorem p2_4 (x v : ℝ → ℝ) (h : Giblje x v (-2.5) 10) : v 0 = 10 ∧ v 4 = 0 ∧ (v 4 - v 0) / (4 - 0) = -2.5 ∧
    ∫ u in (0 : ℝ)..4, v u = 4 * 10 / 2 ∧ (4 * 10 / 2 : ℝ) = 20 := by
  rw [h.ploscina, h.razlika, h.v_enacba, h.v_enacba]; norm_num

example := p2_4 _ _ (vzorec (-2.5) 10)

/-- Primer 2, odgovor: iz podatkov naloge.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p2-5
besedilo: »pospešek je $-2{,}5\,\mathrm{m/s^2}$ (kolesar zavira), zavorna pot pa $20\,\mathrm{m}$.« -/
theorem p2_5 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a (kmh 36)) (hv : v 4 = 0) : a = -2.5 ∧ premik x 4 = 20 := by
  have e := p2_2 x v a h hv
  have ha : a = -2.5 := by rw [e.1]; norm_num
  rw [h.s_enacba, ha]; norm_num [kmh]

example := p2_5 _ _ (-2.5) (vzorec (-2.5) (kmh 36)) (by norm_num [kmh])

/-! ## Primer 3: zavorna pot s testa -/

/-- Primer 3, obrazca (a ≠ 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p3-obrazec
besedilo: »Enačba brez časa $v^2 = v_0^2 + 2\,a\,s$, nato $t = \dfrac{v - v_0}{a}$« -/
theorem p3_obrazec (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ha : a ≠ 0) :
    v t ^ 2 = v₀ ^ 2 + 2 * a * premik x t ∧ t = (v t - v₀) / a :=
  ⟨h.brez_casa t, (izlocimo_cas x v a v₀ t h ha).1⟩

example := p3_obrazec _ _ (-2.5) 10 4 (vzorec (-2.5) 10) (by norm_num)

/-- Gibanje z v₀ = 27,8, ustavi se po poti 35,2 (priča).
pomozno -/
theorem p3_prica : (fun t : ℝ => 27.8 + (-(27.8 ^ 2 / 70.4)) * t) (70.4 / 27.8) = 0 ∧
    premik (fun t : ℝ => 0 + 27.8 * t + -(27.8 ^ 2 / 70.4) * t ^ 2 / 2) (70.4 / 27.8) = 35.2 := by
  norm_num [premik]

/-- Primer 3, 2. korak: podatki v₀ = 27,8, v = 0, s = 35,2 določijo pospešek.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p3-2
besedilo: »Ker je $v = 0$, iz $0 = v_0^2 + 2as$ izrazimo: $a = -\dfrac{v_0^2}{2s} = -\dfrac{27{,}8^2}{2 \cdot 35{,}2} \approx -11{,}0\,\mathrm{m/s^2}$. Predznak je negativen, ker avto zavira.« -/
theorem p3_2 (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (h0 : v₀ = 27.8) (hv : v t = 0) (hs : premik x t = 35.2) :
    0 = v₀ ^ 2 + 2 * a * 35.2 ∧ a = -(v₀ ^ 2 / (2 * 35.2)) ∧ a = -(27.8 ^ 2 / (2 * 35.2)) ∧ |a - (-11.0)| < 0.05 ∧
      a < 0 := by
  have e := h.brez_casa t
  rw [hv, hs] at e
  have ha : a = -(v₀ ^ 2 / (2 * 35.2)) := by
    rw [eq_comm, neg_eq_iff_eq_neg, div_eq_iff (by norm_num)]; linarith
  refine ⟨by linarith, ha, by rw [ha, h0], ?_, ?_⟩
  · rw [ha, h0, abs_lt]; norm_num
  · rw [ha, h0]; norm_num

example := p3_2 _ _ _ _ _ (vzorec (-(27.8 ^ 2 / 70.4)) 27.8) rfl p3_prica.1 p3_prica.2

/-- Primer 3, 3. korak: iz enačbe za hitrost; račun z zaokroženim pospeškom −11,0.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p3-3
besedilo: »Čas iz enačbe za hitrost: $t = \dfrac{v - v_0}{a} = \dfrac{0 - 27{,}8}{-11{,}0} \approx 2{,}53\,\mathrm{s}$.« -/
theorem p3_3 (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (h0 : v₀ = 27.8) (hv : v t = 0) (hs : premik x t = 35.2) :
    t = (0 - 27.8) / a ∧ |((0 - 27.8) / (-11.0) : ℝ) - 2.53| < 0.005 ∧ |t - 2.53| < 0.005 := by
  have e := p3_2 x v a v₀ t h h0 hv hs
  have ht := (izlocimo_cas x v a v₀ t h e.2.2.2.2.ne).1
  rw [hv, h0] at ht
  refine ⟨ht, by rw [abs_lt]; norm_num, ?_⟩
  rw [ht, e.2.2.1, abs_lt]; norm_num

example := p3_3 _ _ _ _ _ (vzorec (-(27.8 ^ 2 / 70.4)) 27.8) rfl p3_prica.1 p3_prica.2

/-- Primer 3, 4. korak: preizkus s povprečno hitrostjo (v = 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p3-4
besedilo: »Preverimo s povprečno hitrostjo: $s = \dfrac{v_0 + v}{2}\, t = 13{,}9 \cdot 2{,}53 \approx 35{,}2\,\mathrm{m}$. ✓« -/
theorem p3_4 : (∀ (x v : ℝ → ℝ) (a v₀ t : ℝ), Giblje x v a v₀ → premik x t = (v₀ + v t) / 2 * t) ∧
    ((27.8 + 0) / 2 : ℝ) = 13.9 ∧ |(13.9 : ℝ) * 2.53 - 35.2| < 0.05 := by
  refine ⟨fun x v a v₀ t h => ?_, by norm_num, by rw [abs_lt]; norm_num⟩
  rw [h.s_enacba, h.v_enacba]; ring

example := p3_4.1 _ _ 2 3 5 (vzorec 2 3)

/-- Primer 3, odgovor; razmerje pospeškov je med 2,8 in 3.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p3-5
besedilo: »pospešek je $-11{,}0\,\mathrm{m/s^2}$, zaviranje traja okoli $2{,}5\,\mathrm{s}$. Avto torej zavira skoraj trikrat močneje, kot pospešuje ($3{,}8\,\mathrm{m/s^2}$).« -/
theorem p3_5 (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (h0 : v₀ = 27.8) (hv : v t = 0) (hs : premik x t = 35.2) :
    |a - (-11.0)| < 0.05 ∧ |t - 2.5| < 0.05 ∧ 2.8 < |a| / 3.8 ∧ |a| / 3.8 < 3 := by
  have e := p3_2 x v a v₀ t h h0 hv hs
  have f := (p3_3 x v a v₀ t h h0 hv hs).2.2
  rw [abs_of_neg e.2.2.2.2]
  refine ⟨e.2.2.2.1, ?_, ?_, ?_⟩
  · rw [abs_lt] at f ⊢; constructor <;> linarith [f.1, f.2]
  · rw [e.2.2.1]; norm_num
  · rw [e.2.2.1]; norm_num

example := p3_5 _ _ _ _ _ (vzorec (-(27.8 ^ 2 / 70.4)) 27.8) rfl p3_prica.1 p3_prica.2

/-! ## Primer 4: kri -/

/-- Primer 4, obrazca (t ≠ 0; pot pri v₀ = 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p4-obrazec
besedilo: »$a = \dfrac{v - v_0}{t}$, nato $s = \dfrac{a\,t^2}{2}$ (ker je $v_0 = 0$)« -/
theorem p4_obrazec (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ht : t ≠ 0) :
    a = (v t - v₀) / t ∧ (v₀ = 0 → premik x t = a * t ^ 2 / 2) := by
  refine ⟨(p2_obrazec x v a v₀ t h ht).1, fun h0 => ?_⟩
  rw [h.s_enacba, h0]; ring

example := (p4_obrazec _ _ 10 0 0.1 (vzorec 10 0) (by norm_num)).2 rfl

/-- Primer 4, 1. korak: iz mirovanja do 1,0 m/s v 0,10 s; več kot dvakrat 3,8, končna hitrost pa manjša od 27,8.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p4-1
besedilo: »Pospešek: $a = \dfrac{1{,}0 - 0}{0{,}10} = 10\,\mathrm{m/s^2}$. To je več kot dvakrat toliko kot pri avtu ($3{,}8\,\mathrm{m/s^2}$), čeprav je kri veliko počasnejša.« -/
theorem p4_1 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 0) (hv : v 0.1 = 1) :
    a = (1 - 0) / 0.1 ∧ ((1 - 0) / 0.1 : ℝ) = 10 ∧ a > 2 * 3.8 ∧ v 0.1 < 27.8 := by
  have e : a = (1 - 0) / 0.1 := by rw [h.v_enacba] at hv; linarith
  rw [hv, e]; norm_num

example := p4_1 _ _ 10 (vzorec 10 0) (by norm_num)

/-- Primer 4, 2. korak.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p4-2
besedilo: »Ker kri začne iz mirovanja, odpade člen $v_0 t$; ostane $s = \dfrac{a t^2}{2}$.« -/
theorem p4_2 (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (h0 : v₀ = 0) :
    v₀ * t = 0 ∧ premik x t = a * t ^ 2 / 2 := by
  rw [h.s_enacba, h0]; exact ⟨by ring, by ring⟩

example := p4_2 _ _ 10 0 0.1 (vzorec 10 0) rfl

/-- Primer 4, 3. korak: pot v m in cm ter preizkus s povprečno hitrostjo.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#p4-3
besedilo: »$s = 0{,}050\,\mathrm{m} = 5{,}0\,\mathrm{cm}$. Pospešek je velik, a traja tako kratko, da kri pride le nekaj centimetrov. Preveri s povprečno hitrostjo: $0{,}50\,\mathrm{m/s} \cdot 0{,}10\,\mathrm{s} = 0{,}050\,\mathrm{m}$.« -/
theorem p4_3 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 0) (hv : v 0.1 = 1) : premik x 0.1 = 0.05 ∧ premik x 0.1 * 100 = 5 ∧
    premik x 0.1 / 0.1 = 0.5 ∧ (0.5 : ℝ) * 0.1 = 0.05 := by
  rw [h.s_enacba, (p4_1 x v a h hv).1]; norm_num

example := p4_3 _ _ 10 (vzorec 10 0) (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka 1: iz mirovanja je s poljubnim pospeškom hitrost po dovolj kratkem času manjša od katerekoli ε > 0; pri krvi 1 in
ne 10 m/s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#n-velik-pospesek
besedilo: »končno hitrost dobiš z $v = v_0 + a t$, pri kratkem $t$ je lahko majhna.« -/
theorem n_velik_pospesek (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Giblje x v a v₀) : (∀ t, v t = v₀ + a * t) ∧
    (v₀ = 0 → 0 < a → ∀ ε > 0, ∃ T > 0, ∀ t, 0 < t → t < T → 0 < v t ∧ v t < ε) := by
  refine ⟨h.v_enacba, fun h0 ha ε hε => ⟨ε / a, by positivity, fun t ht htT => ?_⟩⟩
  rw [h.v_enacba, h0, zero_add]
  rw [lt_div_iff₀ ha] at htT
  exact ⟨by positivity, by linarith⟩

example := (n_velik_pospesek _ _ 10 0 (vzorec 10 0)).2 rfl (by norm_num) 1 (by norm_num)

/-- Napaka 2: a·t² je dvakratnik prave poti iz mirovanja; prava pot je povprečna hitrost krat čas.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#n-koncna-hitrost
besedilo: »Ista napaka je $s = a t^2$ brez polovice. Popravek: množi s povprečno hitrostjo $\dfrac{v_0 + v}{2}$; polovica je ploščina trikotnika pod $v(t)$.« -/
theorem n_koncna_hitrost (x v y w : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (k : Giblje y w a 0) :
    premik x t = (v₀ + v t) / 2 * t ∧ a * t ^ 2 = 2 * premik y t ∧ ∫ u in (0 : ℝ)..t, w u = t * w t / 2 := by
  rw [k.ploscina, k.razlika, h.s_enacba, k.s_enacba, h.v_enacba, k.v_enacba]
  exact ⟨by ring, by ring, by ring⟩

example := n_koncna_hitrost _ _ _ _ 2 3 5 (vzorec 2 3) (vzorec 2 0)

/-- Napaka 2: hitrost je pred časom 7,3 s manjša od končne; napačni račun 27,8 · 7,3 je okoli 200, pot pa je polovica tega.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#n-dvesto
besedilo: »Končno hitrost ima le zadnji hip.« -/
theorem n_dvesto (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 0) (ha : 0 < a) (hv : v 7.3 = 27.8) :
    |(27.8 : ℝ) * 7.3 - 200| < 5 ∧ premik x 7.3 = 27.8 * 7.3 / 2 ∧ ∀ t, t < 7.3 → v t < 27.8 := by
  refine ⟨by rw [abs_lt]; norm_num, (uganka x v a h hv).2.1, fun t ht => ?_⟩
  rw [← hv, h.v_enacba, h.v_enacba]; nlinarith

example := n_dvesto _ _ (27.8 / 7.3) (vzorec (27.8 / 7.3) 0) (by norm_num) (by norm_num)

/-- Napaka 3: s pospeškom +2,5 hitrost raste; če se hitrost manjša, je a < 0.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#n-predznak
besedilo: »Iz $v = v_0 + at$ potem hitrost raste, čeprav kolesar zavira. Popravek: če za pozitivno smer vzameš smer vožnje, je pri zaviranju $a$ negativen.« -/
theorem n_predznak (x v y w : ℝ → ℝ) (a v₀ : ℝ) (h : Giblje x v 2.5 v₀) (k : Giblje y w a v₀) :
    StrictMono v ∧ (∀ t₁ t₂, t₁ < t₂ → w t₂ < w t₁ → a < 0) := by
  refine ⟨fun p q hpq => ?_, fun p q hpq hw => ?_⟩
  · rw [h.v_enacba, h.v_enacba]; linarith
  · rw [k.v_enacba, k.v_enacba] at hw
    by_contra hc
    push Not at hc
    nlinarith

example := (n_predznak _ _ _ _ (-2.5) 10 (vzorec 2.5 10) (vzorec (-2.5) 10)).2 0 1 (by norm_num) (by norm_num)

/-- Napaka 4: iz mirovanja je pot sorazmerna s kvadratom časa.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#n-sorazmerno
besedilo: »pot pri $v_0 = 0$ raste s kvadratom časa. Popravek: iz mirovanja dvojni čas pomeni štirikratno pot.« -/
theorem n_sorazmerno (x v : ℝ → ℝ) (a t : ℝ) (h : Giblje x v a 0) :
    (∀ c, premik x (c * t) = c ^ 2 * premik x t) ∧ premik x (2 * t) = 4 * premik x t := by
  simp only [h.s_enacba]
  exact ⟨fun c => by ring, by ring⟩

example := n_sorazmerno _ _ 2 3 (vzorec 2 0)

/-- Napaka 5: Anin graf: vrednost 6 je hitrost pri 3 s, naklon med poljubnima časoma je 2.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#n-graf
besedilo: »Odčitana vrednost je hitrost; pospešek je naklon premice, $2\,\mathrm{m/s^2}$.« -/
theorem n_graf (x v : ℝ → ℝ) (h : Giblje x v 2 0) : v 3 = 6 ∧ ∀ t₁ t₂, t₁ ≠ t₂ → (v t₂ - v t₁) / (t₂ - t₁) = 2 :=
  ⟨by rw [h.v_enacba]; norm_num, (anin_pospesek x v 2 h).2⟩

example := (n_graf _ _ (vzorec 2 0)).2 0 3 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: pospešek je Δv/Δt za vsak časovni razmik.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-pospesek
besedilo: »Enakomerno pospešeno gibanje ima stalen pospešek $a = \dfrac{\Delta v}{\Delta t}$« -/
theorem pov_pospesek (x v : ℝ → ℝ) (a v₀ t₁ t₂ : ℝ) (h : Giblje x v a v₀) (h12 : t₁ ≠ t₂) :
    a = (v t₂ - v t₁) / (t₂ - t₁) := (pospesek x v a v₀ t₁ t₂ 1 h h12 one_ne_zero).1

example := pov_pospesek _ _ 2 3 1 4 (vzorec 2 3) (by norm_num)

/-- Povzetek: hitrost.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-hitrost
besedilo: »Hitrost: $v = v_0 + at$.« -/
theorem pov_hitrost (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) : v t = v₀ + a * t := h.v_enacba t

example := pov_hitrost _ _ 2 3 5 (vzorec 2 3)

/-- Povzetek: pot.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-pot
besedilo: »Pot: $s = v_0 t + \dfrac{a t^2}{2}$, pri $v_0 = 0$ je $s = \dfrac{a t^2}{2}$.« -/
theorem pov_pot (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) :
    premik x t = v₀ * t + a * t ^ 2 / 2 ∧ (v₀ = 0 → premik x t = a * t ^ 2 / 2) :=
  ⟨h.s_enacba t, fun h0 => (p4_2 x v a v₀ t h h0).2⟩

example := (pov_pot _ _ 2 0 5 (vzorec 2 0)).2 rfl

/-- Povzetek: enačba brez časa.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-brez-casa
besedilo: »Brez časa: $v^2 = v_0^2 + 2as$.« -/
theorem pov_brez_casa (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) : v t ^ 2 = v₀ ^ 2 + 2 * a * premik x t :=
  h.brez_casa t

example := pov_brez_casa _ _ 2 3 5 (vzorec 2 3)

/-- Povzetek: v(t) je premica z naklonom a, s(t) (za a ≠ 0) graf kvadratne funkcije, odvod hitrosti je konstanta.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-grafi
besedilo: »Graf $a(t)$ je vodoravna premica, $v(t)$ je premica z naklonom $a$, $s(t)$ je parabola.« -/
theorem pov_grafi (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Giblje x v a v₀) (ha : a ≠ 0) :
    (∀ t, deriv v t = a) ∧ (∀ t, v t = a * t + v₀) ∧
      ∃ A B C : ℝ, A ≠ 0 ∧ ∀ t, premik x t = A * t ^ 2 + B * t + C := by
  refine ⟨fun t => (h.pospesek t).deriv, fun t => by rw [h.v_enacba]; ring,
    a / 2, v₀, 0, div_ne_zero ha two_ne_zero, fun t => by rw [h.s_enacba]; ring⟩

example := pov_grafi _ _ 2 3 (vzorec 2 3) (by norm_num)

/-- Povzetek: ploščina pod v(t); do časa t brez obrata (v ≥ 0) je to prepotovana pot.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-ploscina
besedilo: »Ploščina pod grafom $v(t)$ je prepotovana pot: pravokotnik $v_0 t$ in trikotnik $\dfrac{a t^2}{2}$.« -/
theorem pov_ploscina (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ht : 0 ≤ t) (hv : ∀ u ∈ Set.Icc 0 t, 0 ≤ v u) :
    ∫ u in (0 : ℝ)..t, v u = prevozeno v t ∧ ∫ u in (0 : ℝ)..t, v u = v₀ * t + a * t ^ 2 / 2 := by
  refine ⟨?_, by rw [h.ploscina, h.razlika]; ring⟩
  rw [prevozeno]
  refine intervalIntegral.integral_congr fun u hu => ?_
  rw [Set.uIcc_of_le ht] at hu
  exact (abs_of_nonneg (hv u hu)).symm

example := pov_ploscina _ _ 2 3 5 (vzorec 2 3) (by norm_num) (fun u hu => by have := hu.1; positivity)

/-- Povzetek: vozilo z začetno hitrostjo v₀ > 0, ki se ob t > 0 ustavi, ima a < 0; pri c-kratni začetni hitrosti in istem
pospešku je zavorna pot c²-kratna.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pov-zaviranje
besedilo: »Pri zaviranju je pospešek negativen; zavorna pot raste s kvadratom začetne hitrosti.« -/
theorem pov_zaviranje (x v y w : ℝ → ℝ) (a v₀ t t' c : ℝ) (h : Giblje x v a v₀) (k : Giblje y w a (c * v₀)) (h0 : 0 < v₀)
    (ht : 0 < t) (hv : v t = 0) (hw : w t' = 0) : a < 0 ∧ premik y t' = c ^ 2 * premik x t := by
  have ha : a < 0 := by
    rw [h.v_enacba] at hv
    by_contra hc
    push Not at hc
    nlinarith [mul_nonneg hc ht.le]
  refine ⟨ha, ?_⟩
  rw [h.zavorna ha hv, k.zavorna ha hw]; ring

example := pov_zaviranje _ _ _ _ (-2) 10 5 15 3 (vzorec (-2) 10) (vzorec (-2) (3 * 10)) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Na sliki: isti pospešek −2,5, začetni hitrosti 10 in 20.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#dve-vozili
besedilo: »Vozilo z dvojno hitrostjo zavira dvakrat dlje ($8\,\mathrm{s}$ namesto $4\,\mathrm{s}$). Njegov trikotnik je dvakrat širši in dvakrat višji, zato ima štirikrat večjo ploščino: $\dfrac{8 \cdot 20}{2} = 80\,\mathrm{m}$ proti $\dfrac{4 \cdot 10}{2} = 20\,\mathrm{m}$.« -/
theorem dve_vozili (x v y w : ℝ → ℝ) (h : Giblje x v (-2.5) 10) (k : Giblje y w (-2.5) 20) :
    (∀ t, v t = 0 ↔ t = 4) ∧ (∀ t, w t = 0 ↔ t = 8) ∧ ∫ u in (0 : ℝ)..8, w u = 8 * 20 / 2 ∧ (8 * 20 / 2 : ℝ) = 80 ∧
      ∫ u in (0 : ℝ)..4, v u = 4 * 10 / 2 ∧ (4 * 10 / 2 : ℝ) = 20 ∧ premik y 8 = 4 * premik x 4 := by
  rw [h.ploscina, k.ploscina, h.razlika, k.razlika, h.s_enacba, k.s_enacba]
  simp only [h.v_enacba, k.v_enacba]
  refine ⟨fun t => ⟨fun e => by linarith, fun e => by rw [e]; norm_num⟩,
    fun t => ⟨fun e => by linarith, fun e => by rw [e]; norm_num⟩, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

example := dve_vozili _ _ _ _ (vzorec (-2.5) 10) (vzorec (-2.5) 20)

/-- Na sliki: zavorni poti iz 15 in 5 m/s pri pospešku −2,5 (do trenutka, ko je hitrost 0).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#petnajst-pet
besedilo: »Pri $15\,\mathrm{m/s}$ je zavorna pot $45\,\mathrm{m}$, pri $5\,\mathrm{m/s}$ le $5\,\mathrm{m}$.« -/
theorem petnajst_pet (x v y w : ℝ → ℝ) (t t' : ℝ) (h : Giblje x v (-2.5) 15) (k : Giblje y w (-2.5) 5) (hv : v t = 0)
    (hw : w t' = 0) : premik x t = 45 ∧ premik y t' = 5 := by
  rw [h.zavorna (by norm_num) hv, k.zavorna (by norm_num) hw, abs_of_neg (by norm_num)]; norm_num

example := petnajst_pet _ _ _ _ 6 2 (vzorec (-2.5) 15) (vzorec (-2.5) 5) (by norm_num) (by norm_num)

/-- Iz vsakdanjega življenja: kvadratna zveza.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#kvadratno
besedilo: »V zavorni poti $s = \dfrac{v_0^2}{2|a|}$ začetna hitrost nastopa kvadratno.« -/
theorem kvadratno (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ha : a < 0) (hv : v t = 0) :
    premik x t = v₀ ^ 2 / (2 * |a|) := h.zavorna ha hv

example := kvadratno _ _ (-2.5) 10 4 (vzorec (-2.5) 10) (by norm_num) (by norm_num)

/-- Iz vsakdanjega življenja: iz 100 km/h ustavi na 35,2 m; iz 50 km/h pri istem pospešku na četrtini.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#petdeset
besedilo: »Avto iz Primera 3 je iz $100\,\mathrm{km/h}$ potreboval $35{,}2\,\mathrm{m}$. Iz $50\,\mathrm{km/h}$ bi pri enakem pojemku potreboval le četrtino tega, $8{,}8\,\mathrm{m}$.« -/
theorem petdeset (x v y w : ℝ → ℝ) (a t t' : ℝ) (h : Giblje x v a (kmh 100)) (k : Giblje y w a (kmh 50)) (ha : a < 0)
    (hv : v t = 0) (hs : premik x t = 35.2) (hw : w t' = 0) :
    premik y t' = premik x t / 4 ∧ premik y t' = 8.8 := by
  have e : premik y t' = premik x t / 4 := by
    rw [h.zavorna ha hv, k.zavorna ha hw, kmh, kmh]; ring
  exact ⟨e, by rw [e, hs]; norm_num⟩

example := petdeset _ _ _ _ (-(kmh 100 ^ 2 / 70.4)) (70.4 / kmh 100) (35.2 / kmh 100)
  (vzorec _ _) (vzorec _ _) (by norm_num [kmh]) (by norm_num [kmh]) (by norm_num [kmh, premik]) (by norm_num [kmh])

/-- Prosto padanje z 9,8 m/s²: po 1 s hitrost okoli 10 in pot okoli 5 (na celo število).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#padanje
besedilo: »po $1\,\mathrm{s}$ ima okoli $10\,\mathrm{m/s}$ in pade okoli $5\,\mathrm{m}$.« -/
theorem padanje (x v : ℝ → ℝ) (h : Giblje x v 9.8 0) : |v 1 - 10| < 0.5 ∧ |premik x 1 - 5| < 0.5 := by
  rw [h.v_enacba, h.s_enacba, abs_lt, abs_lt]; norm_num

example := padanje _ _ (vzorec 9.8 0)

/-- Bolj natančno: premik vozila iz simulacije po 6 s.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#premik-6
besedilo: »$$s = 10 \cdot 6 + \frac{(-2{,}5) \cdot 36}{2} = 60 - 45 = 15\,\mathrm{m}$$« -/
theorem premik_6 (x v : ℝ → ℝ) (h : Giblje x v (-2.5) 10) :
    premik x 6 = 10 * 6 + -2.5 * 36 / 2 ∧ (10 * 6 + -2.5 * 36 / 2 : ℝ) = 60 - 45 ∧ (60 - 45 : ℝ) = 15 := by
  rw [h.s_enacba]; norm_num

example := premik_6 _ _ (vzorec (-2.5) 10)

/-- Bolj natančno: do 4 s naprej 20 m, od 4 do 6 s nazaj 5 m; prepotovana pot (integral |v|) je 25 m.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#pot-in-premik
besedilo: »Do ustavitve pri $4\,\mathrm{s}$ je naredilo $20\,\mathrm{m}$ naprej. V naslednjih $2\,\mathrm{s}$ je iz mirovanja peljalo nazaj: $\dfrac{2{,}5 \cdot 2^2}{2} = 5\,\mathrm{m}$. Premik je $20 - 5 = 15\,\mathrm{m}$, prepotovana pot pa $20 + 5 = 25\,\mathrm{m}$.« -/
theorem pot_in_premik (x v : ℝ → ℝ) (h : Giblje x v (-2.5) 10) : x 4 - x 0 = 20 ∧ x 6 - x 4 = -5 ∧
    (2.5 * 2 ^ 2 / 2 : ℝ) = 5 ∧ premik x 6 = 20 - 5 ∧ (20 - 5 : ℝ) = 15 ∧ prevozeno v 6 = 20 + 5 ∧
    (20 + 5 : ℝ) = 25 := by
  have hp : prevozeno v 6 = 20 + 5 := by
    have hi : ∀ p q, IntervalIntegrable (fun u => |v u|) MeasureTheory.volume p q :=
      fun p q => (h.zvezna.abs).intervalIntegrable p q
    have h1 : ∫ u in (0 : ℝ)..4, |v u| = ∫ u in (0 : ℝ)..4, v u :=
      intervalIntegral.integral_congr fun u hu => by
        rw [Set.uIcc_of_le (by norm_num)] at hu
        refine abs_of_nonneg ?_
        rw [h.v_enacba]; linarith [hu.2]
    have h2 : ∫ u in (4 : ℝ)..6, |v u| = ∫ u in (4 : ℝ)..6, -v u :=
      intervalIntegral.integral_congr fun u hu => by
        rw [Set.uIcc_of_le (by norm_num)] at hu
        refine abs_of_nonpos ?_
        rw [h.v_enacba]; linarith [hu.1]
    rw [prevozeno, ← intervalIntegral.integral_add_adjacent_intervals (hi 0 4) (hi 4 6), h1, h2,
      intervalIntegral.integral_neg, h.ploscina, h.ploscina, h.razlika, h.razlika]
    norm_num
  rw [hp, h.razlika, h.razlika, h.s_enacba]; norm_num

example := pot_in_premik _ _ (vzorec (-2.5) 10)

/-- Bolj natančno: enačba vedno da premik; pri vozilu iz simulacije (6 s) se ta razlikuje od prepotovane poti.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#enacba-da-premik
besedilo: »Enačba $s = v_0 t + \dfrac{a t^2}{2}$ v resnici da **premik**, to je spremembo lege, ne nujno prepotovane poti. Razlika se pokaže, ko se telo ustavi in obrne.« -/
theorem enacba_da_premik : (∀ (x v : ℝ → ℝ) (a v₀ t : ℝ), Giblje x v a v₀ → x t - x 0 = v₀ * t + a * t ^ 2 / 2) ∧
    ∀ x v : ℝ → ℝ, Giblje x v (-2.5) 10 → v 4 = 0 ∧ v 6 < 0 ∧ premik x 6 ≠ prevozeno v 6 := by
  refine ⟨fun x v a v₀ t h => h.s_enacba t, fun x v h => ?_⟩
  have e := pot_in_premik x v h
  rw [e.2.2.2.1, e.2.2.2.2.2.1, h.v_enacba, h.v_enacba]; norm_num

example := enacba_da_premik.1 _ _ 2 3 5 (vzorec 2 3)
example := enacba_da_premik.2 _ _ (vzorec (-2.5) 10)

/-- Bolj natančno: dokler je hitrost ves čas v isti smeri (tu v ≥ 0), je premik enak prepotovani poti.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#premik-je-pot
besedilo: »Dokler se smer gibanja ne obrne, sta premik in pot enaka.« -/
theorem premik_je_pot (x v : ℝ → ℝ) (a v₀ t : ℝ) (h : Giblje x v a v₀) (ht : 0 ≤ t) (hv : ∀ u ∈ Set.Icc 0 t, 0 ≤ v u) :
    premik x t = prevozeno v t := by
  rw [← (pov_ploscina x v a v₀ t h ht hv).1, h.ploscina, premik]

example := premik_je_pot _ _ 2 3 5 (vzorec 2 3) (by norm_num) (fun u hu => by have := hu.1; positivity)

/-! ## Preveri se -/

/-- Kviz 1: vrednosti 4, 8, 12 so hitrosti a·t.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k1-hitrosti
besedilo: »To so vrednosti $a t$, torej hitrosti v $\mathrm{m/s}$.« -/
theorem k1_hitrosti (x v : ℝ → ℝ) (h : Giblje x v 4 0) : v 1 = 4 ∧ v 2 = 8 ∧ v 3 = 12 ∧ ∀ t, v t = 4 * t := by
  simp only [h.v_enacba]
  exact ⟨by norm_num, by norm_num, by norm_num, fun t => by ring⟩

example := k1_hitrosti _ _ (vzorec 4 0)

/-- Kviz 1: 4, 16, 36 so vrednosti a·t², dvakratnik prave poti; polovica je iz ploščine trikotnika.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k1-polovica
besedilo: »To je $a t^2$ brez polovice. Polovica pride iz ploščine trikotnika pod $v(t)$.« -/
theorem k1_polovica (x v : ℝ → ℝ) (h : Giblje x v 4 0) : (4 * 1 ^ 2 : ℝ) = 4 ∧ (4 * 2 ^ 2 : ℝ) = 16 ∧ (4 * 3 ^ 2 : ℝ) = 36 ∧
    ∀ t, premik x t = 4 * t ^ 2 / 2 ∧ ∫ u in (0 : ℝ)..t, v u = t * v t / 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun t => ?_⟩
  rw [h.ploscina, h.razlika, h.s_enacba, h.v_enacba]; exact ⟨by ring, by ring⟩

example := k1_polovica _ _ (vzorec 4 0)

/-- Kviz 1: prva vrednost 2 je prava; pot je c²-kratna pri c-kratnem času.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k1-kvadrat
besedilo: »Prva vrednost je prava, a pot ne raste sorazmerno s časom, ampak s kvadratom časa.« -/
theorem k1_kvadrat (x v : ℝ → ℝ) (h : Giblje x v 4 0) : premik x 1 = 2 ∧ premik x 2 ≠ 4 ∧
    ∀ c t, premik x (c * t) = c ^ 2 * premik x t := by
  simp only [h.s_enacba]
  exact ⟨by norm_num, by norm_num, fun c t => by ring⟩

example := k1_kvadrat _ _ (vzorec 4 0)

/-- Kviz 1, odgovor; skoki 2, 6, 10 rastejo.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k1
besedilo: »$s = \dfrac{a t^2}{2} = 2t^2$: dobimo $2\,\mathrm{m}$, $8\,\mathrm{m}$ in $18\,\mathrm{m}$. Skoki med vrednostmi rastejo, ker je telo vse hitrejše.« -/
theorem k1 (x v : ℝ → ℝ) (h : Giblje x v 4 0) : (∀ t, premik x t = 4 * t ^ 2 / 2 ∧ 4 * t ^ 2 / 2 = 2 * t ^ 2) ∧
    premik x 1 = 2 ∧ premik x 2 = 8 ∧ premik x 3 = 18 ∧ x 1 - x 0 < x 2 - x 1 ∧ x 2 - x 1 < x 3 - x 2 := by
  simp only [h.s_enacba, h.razlika]
  exact ⟨fun t => ⟨by ring, by ring⟩, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

example := k1 _ _ (vzorec 4 0)

/-- Kviz 2: hitrost, ki se ne spreminja (30 m/s), ima odvod 0.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k2-stalna
besedilo: »Hitrost avta A se ne spreminja, zato je njegov pospešek nič.« -/
theorem k2_stalna (v : ℝ → ℝ) (hv : ∀ t, v t = 30) (t : ℝ) : HasDerivAt v 0 t := by
  have : v = fun _ => 30 := funext hv
  rw [this]; exact hasDerivAt_const t 30

example := k2_stalna (fun _ => 30) (fun _ => rfl) 1

/-- Kviz 2, odgovor: pri Δv = 0 (Δt ≠ 0) je a = 0 ne glede na hitrost (avto A, 30 m/s).
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k2
besedilo: »Pospešek $a = \dfrac{\Delta v}{\Delta t}$ meri spreminjanje hitrosti. Pri avtu A je $\Delta v = 0$, torej $a = 0$, čeprav je hiter.« -/
theorem k2 (x v : ℝ → ℝ) (a t₁ t₂ : ℝ) (h : Giblje x v a 30) (h12 : t₁ ≠ t₂) :
    a = (v t₂ - v t₁) / (t₂ - t₁) ∧ (v t₂ - v t₁ = 0 → a = 0) := by
  have e := pov_pospesek x v a 30 t₁ t₂ h h12
  exact ⟨e, fun h0 => by rw [e, h0, zero_div]⟩

example := (k2 _ _ 0 1 2 (vzorec 0 30) (by norm_num)).2 (by norm_num)

/-- Kviz 3 (premica od 2 do 10 m/s v 4 s): 40 je končna hitrost krat čas, pot je ploščina 24.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k3-40
besedilo: »To je končna hitrost krat čas, $10 \cdot 4$. Telo ima $10\,\mathrm{m/s}$ šele na koncu; pot je ploščina pod premico.« -/
theorem k3_40 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 2) (hv : v 4 = 10) : v 4 * 4 = 10 * 4 ∧ (10 * 4 : ℝ) = 40 ∧
    (∀ t, 0 ≤ t → t < 4 → v t < 10) ∧ premik x 4 = ∫ u in (0 : ℝ)..4, v u ∧ premik x 4 ≠ 40 := by
  have ha : a = 2 := by rw [h.v_enacba] at hv; linarith
  subst ha
  refine ⟨by rw [hv], by norm_num, fun t _ ht => ?_, by rw [h.ploscina, premik], by rw [h.s_enacba]; norm_num⟩
  rw [h.v_enacba]; linarith

example := k3_40 _ _ 2 (vzorec 2 2) (by norm_num)

/-- Kviz 3: trikotnik 16 brez pravokotnika 8.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k3-16
besedilo: »To je samo trikotnik $\dfrac{4 \cdot 8}{2}$. Manjka pravokotnik pod njim, $2 \cdot 4 = 8\,\mathrm{m}$.« -/
theorem k3_16 (x v : ℝ → ℝ) (h : Giblje x v 2 2) : (4 * (v 4 - v 0) / 2 : ℝ) = 4 * 8 / 2 ∧ (4 * 8 / 2 : ℝ) = 16 ∧
    (2 * 4 : ℝ) = 8 ∧ premik x 4 = 16 + 8 := by
  rw [h.v_enacba, h.v_enacba, h.s_enacba]; norm_num

example := k3_16 _ _ (vzorec 2 2)

/-- Kviz 3: pravokotnik v₀·t = 8 brez trikotnika 16.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k3-8
besedilo: »To je samo pravokotnik $v_0 t$. Prištej še trikotnik nad njim, $16\,\mathrm{m}$.« -/
theorem k3_8 (x v : ℝ → ℝ) (h : Giblje x v 2 2) : v 0 * 4 = 8 ∧ premik x 4 - 8 = 16 := by
  rw [h.v_enacba, h.s_enacba]; norm_num

example := k3_8 _ _ (vzorec 2 2)

/-- Kviz 3: naklon premice skozi (0, 2) in (4, 10) je 2, pot ni 2.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k3-2
besedilo: »To je naklon premice, torej pospešek v $\mathrm{m/s^2}$, ne pot.« -/
theorem k3_2 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 2) (hv : v 4 = 10) :
    (v 4 - v 0) / (4 - 0) = 2 ∧ a = 2 ∧ premik x 4 ≠ 2 := by
  have ha : a = 2 := by rw [h.v_enacba] at hv; linarith
  rw [hv, h.zacetna, h.s_enacba, ha]; norm_num

example := k3_2 _ _ 2 (vzorec 2 2) (by norm_num)

/-- Kviz 3, odgovor.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k3
besedilo: »Ploščina pod premico: pravokotnik $2 \cdot 4 = 8\,\mathrm{m}$ in trikotnik $\dfrac{4 \cdot 8}{2} = 16\,\mathrm{m}$, skupaj $24\,\mathrm{m}$. Enako da povprečna hitrost: $6 \cdot 4 = 24\,\mathrm{m}$.« -/
theorem k3 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 2) (hv : v 4 = 10) : (2 * 4 : ℝ) = 8 ∧ (4 * 8 / 2 : ℝ) = 16 ∧
    ∫ u in (0 : ℝ)..4, v u = 8 + 16 ∧ premik x 4 = 24 ∧ (v 0 + v 4) / 2 = 6 ∧ (6 * 4 : ℝ) = 24 := by
  have ha : a = 2 := by rw [h.v_enacba] at hv; linarith
  rw [hv, h.zacetna, h.ploscina, h.razlika, h.s_enacba, ha]; norm_num

example := k3 _ _ 2 (vzorec 2 2) (by norm_num)

/-- Kviz 4 (graf s = t²): 9 je skupna pot do 3 s, od nje odštejemo 4.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k4-9
besedilo: »To je skupna pot od začetka do $3\,\mathrm{s}$. Odštej pot, ki jo je telo naredilo do $2\,\mathrm{s}$.« -/
theorem k4_9 (x : ℝ → ℝ) (h : ∀ t, premik x t = t ^ 2) : premik x 3 = 9 ∧ x 3 - x 2 = premik x 3 - premik x 2 ∧
    x 3 - x 2 ≠ 9 := by
  have e : x 3 - x 2 = premik x 3 - premik x 2 := by unfold premik; ring
  rw [e, h, h]; norm_num

example := k4_9 (fun t => t ^ 2) (fun t => by simp [premik])

/-- Kviz 4: 3 m je pot v drugi sekundi.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k4-3
besedilo: »To je pot v drugi sekundi, med $1\,\mathrm{s}$ in $2\,\mathrm{s}$.« -/
theorem k4_3 (x : ℝ → ℝ) (h : ∀ t, premik x t = t ^ 2) : x 2 - x 1 = 3 := by
  have e : x 2 - x 1 = premik x 2 - premik x 1 := by unfold premik; ring
  rw [e, h, h]; norm_num

example := k4_3 (fun t => t ^ 2) (fun t => by simp [premik])

/-- Kviz 4: 4 m je pot do 2 s, ne pot v tretji sekundi.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k4-4
besedilo: »To je pot do $2\,\mathrm{s}$. Odčitaj še pot pri $3\,\mathrm{s}$ in izračunaj razliko.« -/
theorem k4_4 (x : ℝ → ℝ) (h : ∀ t, premik x t = t ^ 2) : premik x 2 = 4 ∧ premik x 3 - premik x 2 ≠ 4 := by
  rw [h, h]; norm_num

example := k4_4 (fun t => t ^ 2) (fun t => by simp [premik])

/-- Kviz 4, odgovor.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k4
besedilo: »Pri $2\,\mathrm{s}$ odčitamo $4\,\mathrm{m}$, pri $3\,\mathrm{s}$ pa $9\,\mathrm{m}$. V tretji sekundi telo naredi $9 - 4 = 5\,\mathrm{m}$, več kot v drugi ($3\,\mathrm{m}$)« -/
theorem k4 (x : ℝ → ℝ) (h : ∀ t, premik x t = t ^ 2) : premik x 2 = 4 ∧ premik x 3 = 9 ∧ x 3 - x 2 = 9 - 4 ∧
    (9 - 4 : ℝ) = 5 ∧ x 2 - x 1 = 3 ∧ x 2 - x 1 < x 3 - x 2 := by
  have e : x 3 - x 2 = premik x 3 - premik x 2 := by unfold premik; ring
  rw [e, k4_3 x h, h, h]; norm_num

example := k4 (fun t => t ^ 2) (fun t => by simp [premik])

/-- Kviz 5 (20 m/s, po 3 s 8 m/s): velikost je 4, predznak negativen.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k5-4
besedilo: »Velikost je prava, predznak ne. Hitrost se manjša, zato je pospešek negativen.« -/
theorem k5_4 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 20) (hv : v 3 = 8) : |a| = 4 ∧ v 3 < v 0 ∧ a < 0 := by
  have ha : a = -4 := by rw [h.v_enacba] at hv; linarith
  rw [hv, h.zacetna, ha]; norm_num

example := k5_4 _ _ (-4) (vzorec (-4) 20) (by norm_num)

/-- Kviz 5: −12 je sprememba hitrosti; pospešek dobimo z deljenjem s 3.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k5-12
besedilo: »To je sprememba hitrosti $8 - 20$ v $\mathrm{m/s}$. Deli jo še s časom.« -/
theorem k5_12 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 20) (hv : v 3 = 8) : v 3 - v 0 = 8 - 20 ∧ (8 - 20 : ℝ) = -12 ∧
    a = -12 / 3 ∧ a ≠ -12 := by
  have ha : a = -4 := by rw [h.v_enacba] at hv; linarith
  rw [hv, h.zacetna, ha]; norm_num

example := k5_12 _ _ (-4) (vzorec (-4) 20) (by norm_num)

/-- Kviz 5: 8/3 ≈ 2,7 je končna hitrost, deljena s časom; pravi števec je sprememba hitrosti.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k5-27
besedilo: »Delil si končno hitrost s časom. V števcu mora biti sprememba hitrosti $v - v_0$.« -/
theorem k5_27 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 20) (hv : v 3 = 8) : |v 3 / 3 - 2.7| < 0.05 ∧
    a = (v 3 - 20) / 3 ∧ a ≠ v 3 / 3 := by
  have ha : a = -4 := by rw [h.v_enacba] at hv; linarith
  rw [hv, ha, abs_lt]; norm_num

example := k5_27 _ _ (-4) (vzorec (-4) 20) (by norm_num)

/-- Kviz 5, odgovor s preizkusom.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k5
besedilo: »$a = \dfrac{v - v_0}{t} = \dfrac{8 - 20}{3} = -4\,\mathrm{m/s^2}$. Preizkus: $v = 20 + (-4) \cdot 3 = 8\,\mathrm{m/s}$.« -/
theorem k5 (x v : ℝ → ℝ) (a : ℝ) (h : Giblje x v a 20) :
    (v 3 = 8 ↔ a = (8 - 20) / 3) ∧ ((8 - 20) / 3 : ℝ) = -4 ∧ (20 + (-4) * 3 : ℝ) = 8 := by
  rw [h.v_enacba]
  exact ⟨⟨fun e => by linarith, fun e => by rw [e]; norm_num⟩, by norm_num, by norm_num⟩

example := k5 _ _ (-4) (vzorec (-4) 20)

/-- Kviz 6: zavorne poti štirih avtov (v₀, a) ter splošno: polovični pojemek podvoji, dvojna hitrost početveri pot.
trditev: FIZ-SS-1/enakomerno-pospeseno-gibanje#k6
besedilo: »Iz $v^2 = v_0^2 + 2as$ pri $v = 0$ dobimo $s = \dfrac{v_0^2}{2|a|}$: poti so $10\,\mathrm{m}$, $20\,\mathrm{m}$, $40\,\mathrm{m}$ in $80\,\mathrm{m}$. Polovični pojemek pot podvoji, dvojna hitrost pa jo početveri; zato dvojna hitrost šteje več.« -/
theorem k6 : (∀ (x v : ℝ → ℝ) (a v₀ t : ℝ), Giblje x v a v₀ → a < 0 → v t = 0 → premik x t = v₀ ^ 2 / (2 * |a|)) ∧
    (10 ^ 2 / (2 * |(-5)|) : ℝ) = 10 ∧ (10 ^ 2 / (2 * |(-2.5)|) : ℝ) = 20 ∧ (20 ^ 2 / (2 * |(-5)|) : ℝ) = 40 ∧
    (20 ^ 2 / (2 * |(-2.5)|) : ℝ) = 80 ∧ (∀ a v₀ : ℝ, v₀ ^ 2 / (2 * |a / 2|) = 2 * (v₀ ^ 2 / (2 * |a|))) ∧
    ∀ a v₀ : ℝ, (2 * v₀) ^ 2 / (2 * |a|) = 4 * (v₀ ^ 2 / (2 * |a|)) := by
  refine ⟨fun x v a v₀ t h ha hv => h.zavorna ha hv, ?_, ?_, ?_, ?_, fun a v₀ => ?_, fun a v₀ => by ring⟩
  · rw [abs_neg, abs_of_pos] <;> norm_num
  · rw [abs_neg, abs_of_pos] <;> norm_num
  · rw [abs_neg, abs_of_pos] <;> norm_num
  · rw [abs_neg, abs_of_pos] <;> norm_num
  · rw [abs_div, abs_two]; ring

example := k6.1 _ _ (-5) 10 2 (vzorec (-5) 10) (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.EnakomernoPospesenoGibanje
