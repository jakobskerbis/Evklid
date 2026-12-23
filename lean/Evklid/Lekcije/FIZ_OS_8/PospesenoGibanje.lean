/-
vir: content/lessons/FIZ-OS-8/pospeseno-gibanje.md
sha256: 1a7a8120f475d003ea897e6472cd6789037243a163b1357f78b36feba1f7a1c7
Model: gibanje po premici je par funkcij časa: lega x in hitrost v; hitrost je odvod lege, pospešek odvod hitrosti.
`Pospeseno x v a v₀`: pospešek je ves čas a, v(0) = v₀, x(0) = 0 (pot do časa t ≥ 0 je x(t)); iz mirovanja je v₀ = 0. Obrazca
v = v₀ + at in s = v₀t + at²/2 sta iz tega izpeljana. Prosti pad je tako gibanje s pospeškom g. Količine so števila v
enotah SI (m, s, m/s, m/s²). »Približno« pri vozičku je v izreku natančna vrednost pri stalnem pospešku.
Ni v Leanu: izmerjene vrednosti g in to, da padajo brez zraka vsa telesa z istim pospeškom (izkušnja; dokazano je, da enak
pospešek da enako hitrost in pot), zračni upor, teža na Luni, da raketa v resnici ohrani pospešek, opisi pojmov in enot,
simulacije, zgodovina, navodila, presoja smiselnosti.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.PospesenoGibanje

/-- Enakomerno pospešeno gibanje s pospeškom a in začetno hitrostjo v₀. -/
structure Pospeseno (x v : ℝ → ℝ) (a v₀ : ℝ) : Prop where
  pospesek : ∀ t, HasDerivAt v a t
  hitrost : ∀ t, HasDerivAt x (v t) t
  zacetna : v 0 = v₀
  start : x 0 = 0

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
theorem odvod_x (a v₀ t : ℝ) : HasDerivAt (fun t => v₀ * t + a * t ^ 2 / 2) (v₀ + a * t) t := by
  have h1 := (hasDerivAt_id t).const_mul v₀
  have h2 := ((hasDerivAt_pow 2 t).const_mul a).div_const 2
  have h3 : v₀ + a * t = v₀ * 1 + a * (↑2 * t ^ (2 - 1)) / 2 := by push_cast; ring
  rw [h3]
  exact (h1.add h2).congr_deriv rfl

/-- Tako gibanje obstaja za vsak a in v₀ (za primere izpolnljivosti).
pomozno -/
theorem zgled (a v₀ : ℝ) : Pospeseno (fun t => v₀ * t + a * t ^ 2 / 2) (fun t => v₀ + a * t) a v₀ :=
  ⟨odvod_v a v₀, odvod_x a v₀, by ring, by ring⟩

/-- pomozno -/
theorem Pospeseno.v_t {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Pospeseno x v a v₀) (t : ℝ) : v t = v₀ + a * t :=
  dolocena (f' := fun _ => a) (g := fun t => v₀ + a * t) h.pospesek (odvod_v a v₀) (by rw [h.zacetna]; ring) t

/-- pomozno -/
theorem Pospeseno.x_t {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Pospeseno x v a v₀) (t : ℝ) : x t = v₀ * t + a * t ^ 2 / 2 :=
  dolocena (f' := v) (g := fun t => v₀ * t + a * t ^ 2 / 2) h.hitrost (fun t => by rw [h.v_t t]; exact odvod_x a v₀ t)
    (by rw [h.start]; ring) t

/-- pomozno -/
theorem Pospeseno.v0 {x v : ℝ → ℝ} {a : ℝ} (h : Pospeseno x v a 0) (t : ℝ) : v t = a * t := by rw [h.v_t]; ring

/-- pomozno -/
theorem Pospeseno.x0 {x v : ℝ → ℝ} {a : ℝ} (h : Pospeseno x v a 0) (t : ℝ) : x t = a * t ^ 2 / 2 := by rw [h.x_t]; ring

/-! ## Uvod in razlaga -/

/-- Uvod: pri pospešenem gibanju iz mirovanja (a ≠ 0, t > 0) količnik s/t ni hitrost ob času t (je njena polovica).
trditev: FIZ-OS-8/pospeseno-gibanje#kolicnik-ne-pomaga
besedilo: »Formula $v = \dfrac{s}{t}$ iz enakomernega gibanja tu ne pomaga, ker se hitrost ves čas spreminja.« -/
theorem kolicnik_ne_pomaga (x v : ℝ → ℝ) (a t : ℝ) (h : Pospeseno x v a 0) (ha : a ≠ 0) (ht : 0 < t) :
    x t / t = v t / 2 ∧ x t / t ≠ v t ∧ v t ≠ v 0 := by
  have e : x t / t = v t / 2 := by rw [h.x0, h.v0]; field_simp
  have hv : v t ≠ 0 := by rw [h.v0]; positivity
  refine ⟨e, ?_, by rw [h.zacetna]; exact hv⟩
  rw [e]
  intro hc
  exact hv (by linarith)

example := kolicnik_ne_pomaga _ _ 4 10 (zgled 4 0) (by norm_num) (by norm_num)

/-- Razlaga 1, tabela: prirastki hitrosti v vsaki sekundi.
trditev: FIZ-OS-8/pospeseno-gibanje#tabela
besedilo: »Pri raketi se hitrost vsako sekundo poveča za $4\,\mathrm{m/s}$, pri kolesarju za $0{,}5\,\mathrm{m/s}$, pri kamnu za $1{,}6\,\mathrm{m/s}$.« -/
theorem tabela : (∀ d ∈ ([4 - 0, 8 - 4, 12 - 8] : List ℝ), d = 4) ∧
    (∀ d ∈ ([0.5 - 0, 1 - 0.5, 1.5 - 1] : List ℝ), d = 0.5) ∧
    ∀ d ∈ ([1.6 - 0, 3.2 - 1.6, 4.8 - 3.2] : List ℝ), d = 1.6 := by norm_num

example := tabela.1 (8 - 4) (by simp)

/-- Razlaga 2: pri stalnem pospešku je količnik spremembe hitrosti in časa med poljubnima trenutkoma enak pospešku.
trditev: FIZ-OS-8/pospeseno-gibanje#pospesek
besedilo: »$$a = \frac{\Delta v}{\Delta t}$$« -/
theorem pospesek (x v : ℝ → ℝ) (a v₀ t₁ t₂ : ℝ) (h : Pospeseno x v a v₀) (ht : t₁ ≠ t₂) :
    a = (v t₂ - v t₁) / (t₂ - t₁) := by
  have : t₂ - t₁ ≠ 0 := sub_ne_zero.mpr ht.symm
  rw [h.v_t, h.v_t]
  field_simp
  ring

example := pospesek _ _ 4 0 1 3 (zgled 4 0) (by norm_num)

/-- Raketa: v(0) = 0, v(3) = 12 pri stalnem pospešku da a = 4; hitrost v vsaki sekundi zraste za 4.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-pospesek
besedilo: »Raketa ima torej pospešek $4\,\mathrm{m/s^2}$: njena hitrost vsako sekundo naraste za $4\,\mathrm{m/s}$.« -/
theorem raketa_pospesek (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₃ : v 3 = 12) :
    a = 4 ∧ ∀ t, v (t + 1) - v t = 4 := by
  rw [h.v0] at h₃
  have ha : a = 4 := by linarith
  refine ⟨ha, fun t => ?_⟩
  rw [h.v0, h.v0, ha]; ring

example := raketa_pospesek _ _ 4 (zgled 4 0) (by norm_num)

/-- Razlaga 3: v tabeli je hitrost pospešek krat čas (raketa, kolesar, kamen na Luni za t = 0, 1, 2, 3).
trditev: FIZ-OS-8/pospeseno-gibanje#hitrost-v-tabeli
besedilo: »V tabeli je hitrost vedno pospešek, pomnožen s časom: raketa po $3\,\text{s}$ ima $4 \cdot 3 = 12\,\mathrm{m/s}$« -/
theorem hitrost_v_tabeli : (∀ p ∈ ([(0, 0), (1, 4), (2, 8), (3, 12)] : List (ℝ × ℝ)), p.2 = 4 * p.1) ∧
    (∀ p ∈ ([(0, 0), (1, 0.5), (2, 1), (3, 1.5)] : List (ℝ × ℝ)), p.2 = 0.5 * p.1) ∧
    (∀ p ∈ ([(0, 0), (1, 1.6), (2, 3.2), (3, 4.8)] : List (ℝ × ℝ)), p.2 = 1.6 * p.1) ∧ (4 : ℝ) * 3 = 12 := by
  norm_num

example := hitrost_v_tabeli.1 (2, 8) (by simp)

/-- Razlaga 3: hitrost po času t iz mirovanja.
trditev: FIZ-OS-8/pospeseno-gibanje#hitrost
besedilo: »$$v = a \cdot t$$« -/
theorem hitrost (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t : ℝ) : v t = a * t := h.v0 t

example := hitrost _ _ 4 (zgled 4 0) 3

/-- Premisli: raketa po 10 s; deset prirastkov po 4 m/s.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-10
besedilo: »$40\,\mathrm{m/s}$. Vsako sekundo se doda $4\,\mathrm{m/s}$, v desetih sekundah torej $10 \cdot 4\,\mathrm{m/s} = 40\,\mathrm{m/s}$.« -/
theorem raketa_10 (x v : ℝ → ℝ) (h : Pospeseno x v 4 0) :
    v 10 = 40 ∧ (∀ t, v (t + 1) - v t = 4) ∧ v 10 = 10 * 4 := by
  refine ⟨by rw [h.v0]; norm_num, fun t => by rw [h.v0, h.v0]; ring, by rw [h.v0]; norm_num⟩

example := raketa_10 _ _ (zgled 4 0)

/-- Razlaga 4: ploščina pod premico v = a·u od 0 do t je polovica produkta osnovnice t in višine a·t (trikotnik) in enaka
prepotovani poti.
trditev: FIZ-OS-8/pospeseno-gibanje#trikotnik
besedilo: »Pod njo do časa $t$ leži pravokotni trikotnik: osnovnica je čas $t$, višina končna hitrost $v = a \cdot t$. Ploščina trikotnika je polovica produkta osnovnice in višine, torej polovica od $t \cdot a t = a t^2$:« -/
theorem trikotnik (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t : ℝ) :
    ∫ u in (0 : ℝ)..t, v u = t * (a * t) / 2 ∧ t * (a * t) = a * t ^ 2 ∧ ∫ u in (0 : ℝ)..t, v u = x t := by
  have hv : v = fun u => a * u := funext h.v0
  have e : ∫ u in (0 : ℝ)..t, v u = x t - x 0 :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun u _ => h.hitrost u)
      (by rw [hv]; exact (by fun_prop : Continuous fun u : ℝ => a * u).intervalIntegrable _ _)
  rw [h.start, sub_zero] at e
  refine ⟨by rw [e, h.x0]; ring, by ring, e⟩

example := trikotnik _ _ 4 (zgled 4 0) 3

/-- Razlaga 4: pot iz mirovanja.
trditev: FIZ-OS-8/pospeseno-gibanje#pot
besedilo: »$$s = \frac{a \cdot t^2}{2}$$« -/
theorem pot (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t : ℝ) : x t = a * t ^ 2 / 2 := h.x0 t

example := pot _ _ 4 (zgled 4 0) 3

/-- Pot rakete po 1, 2, 3 s; ni sorazmerna s časom (x(2) ≠ 2·x(1)).
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-pot
besedilo: »Za raketo: po $1\,\text{s}$ je $s = 2\,\text{m}$, po $2\,\text{s}$ $8\,\text{m}$, po $3\,\text{s}$ $18\,\text{m}$. Pot ne narašča sorazmerno s časom.« -/
theorem raketa_pot (x v : ℝ → ℝ) (h : Pospeseno x v 4 0) :
    x 1 = 2 ∧ x 2 = 8 ∧ x 3 = 18 ∧ ¬ ∃ k, ∀ t, x t = k * t := by
  have h1 : x 1 = 2 := by rw [h.x0]; norm_num
  have h2 : x 2 = 8 := by rw [h.x0]; norm_num
  refine ⟨h1, h2, by rw [h.x0]; norm_num, ?_⟩
  rintro ⟨k, hk⟩
  have e1 := hk 1
  have e2 := hk 2
  linarith

example := raketa_pot _ _ (zgled 4 0)

/-- Premisli: čas 2 s → 4 s; trikotnik je dvakrat širši in dvakrat višji (v), ploščina (pot) štirikrat večja.
trditev: FIZ-OS-8/pospeseno-gibanje#stirikrat
besedilo: »Štirikrat: $s = \dfrac{4 \cdot 4^2}{2} = 32\,\text{m}$ namesto $8\,\text{m}$. V dvakrat daljšem času je tudi končna hitrost dvakrat večja, zato raste trikotnik pod grafom v obe smeri: dvakrat širši in dvakrat višji, ploščina pa štirikrat večja.« -/
theorem stirikrat (x v : ℝ → ℝ) (h : Pospeseno x v 4 0) :
    x 4 = 4 * 4 ^ 2 / 2 ∧ x 4 = 32 ∧ x 2 = 8 ∧ x 4 = 4 * x 2 ∧ v 4 = 2 * v 2 ∧
    ∀ o w : ℝ, 2 * o * (2 * w) / 2 = 4 * (o * w / 2) := by
  simp only [h.x0, h.v0]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun o w => by ring⟩

example := stirikrat _ _ (zgled 4 0)

/-- Pot raste s kvadratom časa: x(k·t) = k²·x(t), za k = 2 štirikrat.
trditev: FIZ-OS-8/pospeseno-gibanje#kvadrat-casa
besedilo: »Pot torej raste s **kvadratom časa**: dvakrat več časa pomeni štirikrat daljšo pot.« -/
theorem kvadrat_casa (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t : ℝ) :
    (∀ k, x (k * t) = k ^ 2 * x t) ∧ x (2 * t) = 4 * x t := by
  simp only [h.x0]
  exact ⟨fun k => by ring, by ring⟩

example := kvadrat_casa _ _ 4 (zgled 4 0) 2

/-- Razlaga 5: newton je kg·m/s², zato je N/kg isto kot m/s²; 9,81 zaokroženo na celo število je 10.
trditev: FIZ-OS-8/pospeseno-gibanje#g-enoti
besedilo: »na Zemlji $9{,}81\,\mathrm{N/kg} = 9{,}81\,\mathrm{m/s^2}$, v nalogah pogosto zaokroženo na $10\,\mathrm{m/s^2}$« -/
theorem g_enoti (kg m s N : ℝ) (hkg : 0 < kg) (hN : N = kg * m / s ^ 2) :
    9.81 * (N / kg) = 9.81 * (m / s ^ 2) ∧ |(9.81 : ℝ) - 10| < 0.5 := by
  refine ⟨by rw [hN]; field_simp, by norm_num [abs_lt]⟩

example := g_enoti 1 1 1 1 (by norm_num) (by norm_num)

/-! ## Primer 1: izračun pospeška -/

/-- Primer 1, obrazec: v₀ je hitrost na začetku, v na koncu časa Δt ≠ 0.
trditev: FIZ-OS-8/pospeseno-gibanje#formula-1
besedilo: »$a = \dfrac{\Delta v}{\Delta t}$, kjer je $\Delta v = v - v_0$« -/
theorem formula_1 (x v : ℝ → ℝ) (a v₀ dt : ℝ) (h : Pospeseno x v a v₀) (ht : dt ≠ 0) : a = (v dt - v₀) / dt := by
  rw [h.v_t]; field_simp; ring

example := formula_1 _ _ 4 0 5 (zgled 4 0) (by norm_num)

/-- Primer 1, 1. korak.
trditev: FIZ-OS-8/pospeseno-gibanje#avto-1
besedilo: »Hitrost se je spremenila od $0$ do $20\,\mathrm{m/s}$, torej $\Delta v = 20\,\mathrm{m/s}$.« -/
theorem avto_1 (v₀ v₁ dv : ℝ) (h₀ : v₀ = 0) (h₁ : v₁ = 20) (h : dv = v₁ - v₀) : dv = 20 := by
  subst h₀ h₁ h; norm_num

example := avto_1 0 20 20 rfl rfl (by norm_num)

/-- Primer 1, 3. korak: edini stalni pospešek, ki v 5 s da 20 m/s.
trditev: FIZ-OS-8/pospeseno-gibanje#avto-3
besedilo: »Uporabimo definicijo pospeška: $a = \dfrac{\Delta v}{\Delta t} = \dfrac{20\,\mathrm{m/s}}{5\,\text{s}} = 4\,\mathrm{m/s^2}$.« -/
theorem avto_3 (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₅ : v 5 = 20) : a = 20 / 5 ∧ a = 4 := by
  rw [h.v0] at h₅
  constructor <;> linarith

example := avto_3 _ _ 4 (zgled 4 0) (by norm_num)

/-- Primer 1, 4. korak.
trditev: FIZ-OS-8/pospeseno-gibanje#avto-4
besedilo: »Smiselnost: vsako sekundo se hitrost poveča za $4\,\mathrm{m/s}$. Po $5$ sekundah je to $5 \cdot 4 = 20\,\mathrm{m/s}$. ✓« -/
theorem avto_4 (x v : ℝ → ℝ) (h : Pospeseno x v 4 0) : (∀ t, v (t + 1) - v t = 4) ∧ v 5 = 5 * 4 ∧ (5 : ℝ) * 4 = 20 := by
  refine ⟨fun t => by rw [h.v0, h.v0]; ring, by rw [h.v0]; norm_num, by norm_num⟩

example := avto_4 _ _ (zgled 4 0)

/-- Primer 1, odgovor: pospešek 4 je natanko tisti, pri katerem je v(5) = 20.
trditev: FIZ-OS-8/pospeseno-gibanje#avto-5
besedilo: »Odgovor: pospešek avta je $4\,\mathrm{m/s^2}$.« -/
theorem avto_5 (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) : v 5 = 20 ↔ a = 4 := by
  rw [h.v0]; constructor <;> intro h <;> linarith

example := avto_5 _ _ 4 (zgled 4 0)

/-! ## Primer 2: hitrost in pot -/

/-- Primera 2 in 4, obrazca.
trditev: FIZ-OS-8/pospeseno-gibanje#formula-2
besedilo: »$v = a \cdot t$, $s = \dfrac{a \cdot t^2}{2}$« -/
theorem formula_2 (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t : ℝ) : v t = a * t ∧ x t = a * t ^ 2 / 2 :=
  ⟨h.v0 t, h.x0 t⟩

example := formula_2 _ _ 0.5 (zgled 0.5 0) 8

/-- Primer 2, 1. korak.
trditev: FIZ-OS-8/pospeseno-gibanje#kolesar-1
besedilo: »**Hitrost.** Začel je iz mirovanja, zato $v = a \cdot t = 0{,}5 \cdot 8 = 4\,\mathrm{m/s}$.« -/
theorem kolesar_1 (x v : ℝ → ℝ) (h : Pospeseno x v 0.5 0) : v 8 = 0.5 * 8 ∧ v 8 = 4 := by
  rw [h.v0]; norm_num

example := kolesar_1 _ _ (zgled 0.5 0)

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/pospeseno-gibanje#kolesar-2
besedilo: »**Pot.** $s = \dfrac{a t^2}{2} = \dfrac{0{,}5 \cdot 8^2}{2} = \dfrac{0{,}5 \cdot 64}{2} = \dfrac{32}{2} = 16\,\text{m}$.« -/
theorem kolesar_2 (x v : ℝ → ℝ) (h : Pospeseno x v 0.5 0) : x 8 = 0.5 * 8 ^ 2 / 2 ∧
    (0.5 : ℝ) * 8 ^ 2 / 2 = 0.5 * 64 / 2 ∧ (0.5 : ℝ) * 64 / 2 = 32 / 2 ∧ (32 : ℝ) / 2 = 16 := by
  rw [h.x0]; norm_num

example := kolesar_2 _ _ (zgled 0.5 0)

/-- Povprečna hitrost od 0 do t: vsa pot, deljena s časom. -/
noncomputable def povprecna (x : ℝ → ℝ) (t : ℝ) : ℝ := (x t - x 0) / t

/-- pomozno -/
theorem povprecna_sredina {x v : ℝ → ℝ} {a v₀ : ℝ} (h : Pospeseno x v a v₀) {t : ℝ} (ht : t ≠ 0) :
    povprecna x t = (v 0 + v t) / 2 := by
  unfold povprecna
  rw [h.x_t, h.start, h.v_t t, h.zacetna]
  field_simp
  ring

/-- Primer 2, 3. korak: povprečna hitrost je sredina med 0 in 4, pot je 2·8.
trditev: FIZ-OS-8/pospeseno-gibanje#kolesar-3
besedilo: »**Preverimo.** Hitrost je rasla od $0$ do $4\,\mathrm{m/s}$, zato je bila povprečna hitrost $\dfrac{0 + 4}{2} = 2\,\mathrm{m/s}$. Pot je $2 \cdot 8 = 16\,\text{m}$. ✓« -/
theorem kolesar_3 (x v : ℝ → ℝ) (h : Pospeseno x v 0.5 0) :
    v 0 = 0 ∧ v 8 = 4 ∧ povprecna x 8 = (0 + 4) / 2 ∧ ((0 : ℝ) + 4) / 2 = 2 ∧ x 8 = 2 * 8 ∧ (2 : ℝ) * 8 = 16 := by
  have h8 := (kolesar_1 x v h).2
  refine ⟨h.zacetna, h8, ?_, by norm_num, by rw [h.x0]; norm_num, by norm_num⟩
  rw [povprecna_sredina h (by norm_num), h.zacetna, h8]

example := kolesar_3 _ _ (zgled 0.5 0)

/-- Primer 2, odgovor.
trditev: FIZ-OS-8/pospeseno-gibanje#kolesar-4
besedilo: »**Odgovor.** Po $8\,\text{s}$ ima hitrost $4\,\mathrm{m/s}$ in prevozi $16\,\text{m}$.« -/
theorem kolesar_4 (x v : ℝ → ℝ) (h : Pospeseno x v 0.5 0) : v 8 = 4 ∧ x 8 = 16 := by
  rw [h.x0, h.v0]; norm_num

example := kolesar_4 _ _ (zgled 0.5 0)

/-! ## Primer 3: kamen v krater -/

/-- Primer 3, obrazci: g > 0, kamen pade pot s v času t.
trditev: FIZ-OS-8/pospeseno-gibanje#formula-3
besedilo: »$s = \dfrac{g \cdot t^2}{2}$, od tod $t^2 = \dfrac{2s}{g}$; nato $v = g \cdot t$« -/
theorem formula_3 (x v : ℝ → ℝ) (g s t : ℝ) (hg : 0 < g) (h : Pospeseno x v g 0) (hs : x t = s) :
    s = g * t ^ 2 / 2 ∧ t ^ 2 = 2 * s / g ∧ v t = g * t := by
  have e : s = g * t ^ 2 / 2 := by rw [← hs, h.x0]
  exact ⟨e, by rw [e]; field_simp, h.v0 t⟩

example := formula_3 _ _ 10 20 2 (by norm_num) (zgled 10 0) (by norm_num)

/-- Primer 3, 1. korak: enakovredni obliki (g ≠ 0); za t ≥ 0 je t = √(2s/g).
trditev: FIZ-OS-8/pospeseno-gibanje#kamen-1
besedilo: »**Preoblikujemo formulo za pot.** Iz $s = \dfrac{g t^2}{2}$ sledi $t^2 = \dfrac{2s}{g}$. To storimo, ker poznamo pot, iščemo pa čas.« -/
theorem kamen_1 (g s t : ℝ) (hg : 0 < g) : (s = g * t ^ 2 / 2 ↔ t ^ 2 = 2 * s / g) ∧
    (0 ≤ t → s = g * t ^ 2 / 2 → t = √(2 * s / g)) := by
  have e : s = g * t ^ 2 / 2 ↔ t ^ 2 = 2 * s / g := by
    rw [eq_div_iff hg.ne']; constructor <;> intro h <;> linarith
  refine ⟨e, fun ht h => ?_⟩
  rw [← e.mp h, Real.sqrt_sq ht]

example := (kamen_1 10 20 2 (by norm_num)).2 (by norm_num) (by norm_num)

/-- pomozno -/
theorem koren_4 : √(4 : ℝ) = 2 := by
  rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
/-- pomozno -/
theorem koren_25 : √(25 : ℝ) = 5 := by
  rw [show (25 : ℝ) = 5 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Primer 3 (a): Zemlja, g = 10.
trditev: FIZ-OS-8/pospeseno-gibanje#kamen-2
besedilo: »**(a) Zemlja.** $t^2 = \dfrac{2 \cdot 20}{10} = 4$, zato $t = \sqrt{4} = 2\,\text{s}$. Hitrost ob tleh: $v = g t = 10 \cdot 2 = 20\,\mathrm{m/s}$.« -/
theorem kamen_2 (x v : ℝ → ℝ) (t : ℝ) (h : Pospeseno x v 10 0) (ht : 0 ≤ t) (hs : x t = 20) :
    t ^ 2 = 2 * 20 / 10 ∧ (2 : ℝ) * 20 / 10 = 4 ∧ t = √4 ∧ √(4 : ℝ) = 2 ∧ v t = 10 * 2 ∧ (10 : ℝ) * 2 = 20 := by
  have h1 := (formula_3 x v 10 20 t (by norm_num) h hs).2.1
  have h2 : t = √4 := by
    have : t ^ 2 = 4 := by rw [h1]; norm_num
    rw [← this, Real.sqrt_sq ht]
  exact ⟨h1, by norm_num, h2, koren_4, by rw [h.v0, h2, koren_4], by norm_num⟩

example := kamen_2 _ _ 2 (zgled 10 0) (by norm_num) (by norm_num)

/-- Primer 3 (b): Luna, g = 1,6.
trditev: FIZ-OS-8/pospeseno-gibanje#kamen-3
besedilo: »**(b) Luna.** $t^2 = \dfrac{2 \cdot 20}{1{,}6} = \dfrac{40}{1{,}6} = 25$, zato $t = \sqrt{25} = 5\,\text{s}$. Hitrost ob tleh: $v = g t = 1{,}6 \cdot 5 = 8\,\mathrm{m/s}$.« -/
theorem kamen_3 (x v : ℝ → ℝ) (t : ℝ) (h : Pospeseno x v 1.6 0) (ht : 0 ≤ t) (hs : x t = 20) :
    t ^ 2 = 2 * 20 / 1.6 ∧ (2 : ℝ) * 20 / 1.6 = 40 / 1.6 ∧ (40 : ℝ) / 1.6 = 25 ∧ t = √25 ∧ √(25 : ℝ) = 5 ∧
    v t = 1.6 * 5 ∧ (1.6 : ℝ) * 5 = 8 := by
  have h1 := (formula_3 x v 1.6 20 t (by norm_num) h hs).2.1
  have h2 : t = √25 := by
    have : t ^ 2 = 25 := by rw [h1]; norm_num
    rw [← this, Real.sqrt_sq ht]
  exact ⟨h1, by norm_num, by norm_num, h2, koren_25, by rw [h.v0, h2, koren_25], by norm_num⟩

example := kamen_3 _ _ 5 (zgled 1.6 0) (by norm_num) (by norm_num)

/-- Pri manjšem pospešku g < g' traja padec z iste višine s > 0 dlje, hitrost ob tleh pa je manjša.
pomozno -/
theorem manjsi_g {x v x' v' : ℝ → ℝ} {g g' s t t' : ℝ} (hg : 0 < g) (hg' : g < g') (hs : 0 < s) (ht : 0 ≤ t) (ht' : 0 ≤ t')
    (h : Pospeseno x v g 0) (h' : Pospeseno x' v' g' 0) (hx : x t = s) (hx' : x' t' = s) : t' < t ∧ v t < v' t' := by
  rw [h.x0] at hx
  rw [h'.x0] at hx'
  have ht0 : 0 < t := by
    rcases ht.lt_or_eq with h | h
    · exact h
    · rw [← h] at hx; norm_num at hx; linarith
  have h1 : t' < t := by
    by_contra hc
    have : t ^ 2 ≤ t' ^ 2 := pow_le_pow_left₀ ht (not_lt.mp hc) 2
    nlinarith [pow_pos ht0 2]
  refine ⟨h1, ?_⟩
  rw [h.v0, h'.v0]
  by_contra hc
  have h2 : g' * t' ≤ g * t := not_lt.mp hc
  have h3 : 0 < g * t := by positivity
  have h4 : g' * t' * t' ≤ g * t * t' := mul_le_mul_of_nonneg_right h2 ht'
  have h5 : g * t * t' < g * t * t := mul_lt_mul_of_pos_left h1 h3
  nlinarith

/-- Primer 3, odgovor, s splošnim razlogom za primerjavo.
trditev: FIZ-OS-8/pospeseno-gibanje#kamen-4
besedilo: »**Odgovor.** Na Luni kamen pada $5\,\text{s}$ in zadene dno s hitrostjo $8\,\mathrm{m/s}$. Na Zemlji bi z enake višine padal le $2\,\text{s}$ in priletel z $20\,\mathrm{m/s}$. Ker je pospešek na Luni manjši, kamen pada dlje in pristane z manjšo hitrostjo.« -/
theorem kamen_4 (x v x' v' : ℝ → ℝ) (t t' : ℝ) (h : Pospeseno x v 1.6 0) (h' : Pospeseno x' v' 10 0) (ht : 0 ≤ t)
    (ht' : 0 ≤ t') (hx : x t = 20) (hx' : x' t' = 20) :
    t = 5 ∧ v t = 8 ∧ t' = 2 ∧ v' t' = 20 ∧ t' < t ∧ v t < v' t' := by
  have a := kamen_3 x v t h ht hx
  have b := kamen_2 x' v' t' h' ht' hx'
  refine ⟨by rw [a.2.2.2.1, koren_25], by rw [a.2.2.2.2.2.1]; norm_num, by rw [b.2.2.1, koren_4],
    by rw [b.2.2.2.2.1]; norm_num, ?_⟩
  exact manjsi_g (by norm_num) (by norm_num) (by norm_num) ht ht' h h' hx hx'

example := kamen_4 _ _ _ _ 5 2 (zgled 1.6 0) (zgled 10 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 4: raketa -/

/-- Primer 4, 1. korak.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-1
besedilo: »**Hitrost.** $v = a \cdot t = 4 \cdot 10 = 40\,\mathrm{m/s}$.« -/
theorem raketa_1 (x v : ℝ → ℝ) (h : Pospeseno x v 4 0) : v 10 = 4 * 10 ∧ (4 : ℝ) * 10 = 40 :=
  ⟨h.v0 10, by norm_num⟩

example := raketa_1 _ _ (zgled 4 0)

/-- Primer 4: višina in preverba s povprečno hitrostjo.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-2
besedilo: »$s = \dfrac{4 \cdot 100}{2} = 200\,\text{m}$. Preverba s povprečno hitrostjo: hitrost je rasla od $0$ do $40\,\mathrm{m/s}$, povprečno $20\,\mathrm{m/s}$, in $20\,\mathrm{m/s} \cdot 10\,\text{s} = 200\,\text{m}$. Po $10\,\text{s}$ je raketa $200\,\text{m}$ visoko in leti s hitrostjo $40\,\mathrm{m/s}$.« -/
theorem raketa_2 (x v : ℝ → ℝ) (h : Pospeseno x v 4 0) : x 10 = 4 * 100 / 2 ∧ (4 : ℝ) * 100 / 2 = 200 ∧ v 0 = 0 ∧
    povprecna x 10 = 20 ∧ (20 : ℝ) * 10 = 200 ∧ x 10 = 200 ∧ v 10 = 40 := by
  have hv : v 10 = 40 := by rw [h.v0]; norm_num
  refine ⟨by rw [h.x0]; norm_num, by norm_num, h.zacetna, ?_, by norm_num, by rw [h.x0]; norm_num, hv⟩
  rw [povprecna_sredina h (by norm_num), hv, h.zacetna]; norm_num

example := raketa_2 _ _ (zgled 4 0)

/-! ## Pogoste napake -/

/-- Letalo s stalno hitrostjo 250 m/s ima pospešek (odvod hitrosti) 0.
trditev: FIZ-OS-8/pospeseno-gibanje#letalo
besedilo: »Letalo, ki leti enakomerno z $250\,\mathrm{m/s}$, ima pospešek $0$.« -/
theorem letalo (v : ℝ → ℝ) (a t : ℝ) (hv : ∀ u, v u = 250) (ha : HasDerivAt v a t) : a = 0 := by
  have e : v = fun _ => 250 := funext hv
  rw [e] at ha
  exact ha.unique (hasDerivAt_const t 250)

example := letalo (fun _ => 250) 0 3 (fun _ => rfl) (hasDerivAt_const 3 250)

/-- a·t² je ploščina pravokotnika t × (a·t), dvakratna ploščina trikotnika (pot).
trditev: FIZ-OS-8/pospeseno-gibanje#brez-polovice
besedilo: »Kdor računa $s = a \cdot t^2$, vzame pravokotnik pod grafom $v(t)$ namesto trikotnika. Pot je zato dvakrat prevelika. Pravilno: $s = \dfrac{a \cdot t^2}{2}$.« -/
theorem brez_polovice (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t : ℝ) :
    a * t ^ 2 = t * v t ∧ a * t ^ 2 = 2 * x t ∧ x t = a * t ^ 2 / 2 := by
  rw [h.x0, h.v0]
  refine ⟨by ring, by ring, rfl⟩

example := brez_polovice _ _ 4 (zgled 4 0) 3

/-- a·t² in (a·t)²: pri a = 2, t = 3 je 18 in 36; (a·t)² = a·(a·t²).
trditev: FIZ-OS-8/pospeseno-gibanje#kvadriran-produkt
besedilo: »$a \cdot t^2$, ne $(a \cdot t)^2$. Pri $a = 2\,\mathrm{m/s^2}$ in $t = 3\,\text{s}$ je $a \cdot t^2 = 18$, $(a \cdot t)^2$ pa $36$.« -/
theorem kvadriran_produkt : (2 : ℝ) * 3 ^ 2 = 18 ∧ ((2 : ℝ) * 3) ^ 2 = 36 ∧
    ∀ a t : ℝ, a ≠ 0 → t ≠ 0 → (a * t ^ 2 = (a * t) ^ 2 ↔ a = 1) := by
  refine ⟨by norm_num, by norm_num, fun a t ha ht => ⟨fun h => ?_, fun h => by rw [h]; ring⟩⟩
  have : a * t ^ 2 * (a - 1) = 0 := by linear_combination -h
  linarith [(mul_eq_zero.mp this).resolve_left (by positivity)]

example := kvadriran_produkt.2.2 2 3 (by norm_num) (by norm_num)

/-- Enakomerno: x = v₁·t podvoji pot; pospešeno (a > 0, t > 0): v drugi polovici časa je hitrost večja kot kadarkoli v prvi,
pot je štirikratna.
trditev: FIZ-OS-8/pospeseno-gibanje#dvakrat-casa
besedilo: »To velja pri enakomernem gibanju. Pri pospešenem gibanju je telo v drugi polovici časa hitrejše, zato pot raste s kvadratom časa: dvakrat več časa, štirikrat daljša pot.« -/
theorem dvakrat_casa (x v : ℝ → ℝ) (a t : ℝ) (h : Pospeseno x v a 0) (ha : 0 < a) (ht : 0 < t) :
    (∀ v₁ : ℝ, v₁ * (2 * t) = 2 * (v₁ * t)) ∧ (∀ u w, u < t → t < w → v u < v w) ∧
    x (2 * t) = 4 * x t ∧ x (2 * t) ≠ 2 * x t := by
  have hp : 0 < a * t ^ 2 := by positivity
  simp only [h.x0, h.v0]
  refine ⟨fun v₁ => by ring, fun u w hu hw => ?_, by ring, fun hc => by linarith⟩
  exact mul_lt_mul_of_pos_left (hu.trans hw) ha

example := dvakrat_casa _ _ 4 2 (zgled 4 0) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: pospešek je sprememba hitrosti v eni sekundi in količnik Δv/Δt.
trditev: FIZ-OS-8/pospeseno-gibanje#povzetek-pospesek
besedilo: »Pospešek pove, za koliko se hitrost spremeni v eni sekundi: $a = \dfrac{\Delta v}{\Delta t}$« -/
theorem povzetek_pospesek (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Pospeseno x v a v₀) (t : ℝ) :
    v (t + 1) - v t = a ∧ ∀ dt, dt ≠ 0 → a = (v (t + dt) - v t) / dt := by
  refine ⟨by rw [h.v_t, h.v_t]; ring, fun dt hd => ?_⟩
  rw [h.v_t, h.v_t]; field_simp; ring

example := (povzetek_pospesek _ _ 4 0 (zgled 4 0) 2).2 3 (by norm_num)

/-- Povzetek: pri stalnem pospešku hitrost v enako dolgih časih naraste enako.
trditev: FIZ-OS-8/pospeseno-gibanje#povzetek-enakomerno
besedilo: »Pri enakomerno pospešenem gibanju je pospešek stalen, hitrost pa narašča enakomerno.« -/
theorem povzetek_enakomerno (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Pospeseno x v a v₀) (t₁ t₂ d : ℝ) :
    deriv v t₁ = deriv v t₂ ∧ v (t₁ + d) - v t₁ = v (t₂ + d) - v t₂ := by
  refine ⟨by rw [(h.pospesek t₁).deriv, (h.pospesek t₂).deriv], ?_⟩
  simp only [h.v_t]; ring

example := povzetek_enakomerno _ _ 4 0 (zgled 4 0) 1 5 2

/-- Povzetek: obrazca iz mirovanja.
trditev: FIZ-OS-8/pospeseno-gibanje#povzetek-obrazca
besedilo: »Iz mirovanja velja $v = a t$ in $s = \dfrac{a t^2}{2}$.« -/
theorem povzetek_obrazca (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) : ∀ t, v t = a * t ∧ x t = a * t ^ 2 / 2 :=
  fun t => ⟨h.v0 t, h.x0 t⟩

example := povzetek_obrazca _ _ 4 (zgled 4 0) 3

/-- Povzetek: dvakrat daljši čas, štirikrat daljša pot.
trditev: FIZ-OS-8/pospeseno-gibanje#povzetek-stirikrat
besedilo: »Če je čas dvakrat daljši, je pot štirikrat daljša.« -/
theorem povzetek_stirikrat (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (t t' : ℝ) (ht : t' = 2 * t) :
    x t' = 4 * x t := by rw [ht]; exact (kvadrat_casa x v a h t).2

example := povzetek_stirikrat _ _ 4 (zgled 4 0) 2 4 (by norm_num)

/-! ## Drugače: korak za korakom (a = 2) -/

/-- Hitrost raste za 2 m/s vsako sekundo.
trditev: FIZ-OS-8/pospeseno-gibanje#semafor-hitrost
besedilo: »Hitrost raste za $2\,\mathrm{m/s}$ vsako sekundo, torej enakomerno.« -/
theorem semafor_hitrost (x v : ℝ → ℝ) (h : Pospeseno x v 2 0) :
    (∀ t, v (t + 1) - v t = 2) ∧ v 0 = 0 ∧ v 1 = 2 ∧ v 2 = 4 ∧ v 3 = 6 ∧ v 4 = 8 := by
  simp only [h.v0]
  refine ⟨fun t => by ring, ?_⟩
  norm_num

example := semafor_hitrost _ _ (zgled 2 0)

/-- Pri a = 2 je pot kvadrat časa: 1, 4, 9, 16.
trditev: FIZ-OS-8/pospeseno-gibanje#semafor-pot
besedilo: »Pot raste vse hitreje: $1,\ 4,\ 9,\ 16$ so kvadrati števil $1,\ 2,\ 3,\ 4$. Pri $a = 2\,\mathrm{m/s^2}$ se namreč dvojka v števcu in imenovalcu formule $\dfrac{a t^2}{2}$ pokrajša, zato je pot v metrih kar kvadrat časa v sekundah.« -/
theorem semafor_pot (x v : ℝ → ℝ) (h : Pospeseno x v 2 0) :
    x 1 = 1 ^ 2 ∧ x 2 = 2 ^ 2 ∧ x 3 = 3 ^ 2 ∧ x 4 = 4 ^ 2 ∧ (1 : ℝ) ^ 2 = 1 ∧ (2 : ℝ) ^ 2 = 4 ∧ (3 : ℝ) ^ 2 = 9 ∧
    (4 : ℝ) ^ 2 = 16 ∧ ∀ t, x t = t ^ 2 := by
  have e : ∀ t, x t = t ^ 2 := fun t => by rw [h.x0]; ring
  exact ⟨e 1, e 2, e 3, e 4, by norm_num, by norm_num, by norm_num, by norm_num, e⟩

example := semafor_pot _ _ (zgled 2 0)

/-- Pot v posamezni sekundi: 1, 3, 5, 7 m; splošno (od t do t + 1) raste.
trditev: FIZ-OS-8/pospeseno-gibanje#semafor-sekunde
besedilo: »V posamezni sekundi telo prepotuje vse več: v 1. sekundi $1\,\text{m}$, v 2. sekundi $4 - 1 = 3\,\text{m}$, v 3. sekundi $9 - 4 = 5\,\text{m}$, v 4. sekundi $16 - 9 = 7\,\text{m}$.« -/
theorem semafor_sekunde (x v : ℝ → ℝ) (h : Pospeseno x v 2 0) :
    x 1 - x 0 = 1 ∧ x 2 - x 1 = 4 - 1 ∧ (4 : ℝ) - 1 = 3 ∧ x 3 - x 2 = 9 - 4 ∧ (9 : ℝ) - 4 = 5 ∧
    x 4 - x 3 = 16 - 9 ∧ (16 : ℝ) - 9 = 7 ∧ ∀ t u, t < u → x (t + 1) - x t < x (u + 1) - x u := by
  simp only [h.x0]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun t u htu => ?_⟩
  linarith

example := (semafor_sekunde _ _ (zgled 2 0)).2.2.2.2.2.2.2 1 2 (by norm_num)

/-- Recept: hitrost.
trditev: FIZ-OS-8/pospeseno-gibanje#recept-hitrost
besedilo: »Če iščeš hitrost, uporabi $v = a t$.« -/
theorem recept_hitrost (x v : ℝ → ℝ) (a t w : ℝ) (h : Pospeseno x v a 0) : v t = w ↔ w = a * t := by
  rw [h.v0, eq_comm]

example := recept_hitrost _ _ 2 3 6 (zgled 2 0)

/-- Recept: pot.
trditev: FIZ-OS-8/pospeseno-gibanje#recept-pot
besedilo: »Če iščeš pot, uporabi $s = \dfrac{a t^2}{2}$.« -/
theorem recept_pot (x v : ℝ → ℝ) (a t s : ℝ) (h : Pospeseno x v a 0) : x t = s ↔ s = a * t ^ 2 / 2 := by
  rw [h.x0, eq_comm]

example := recept_pot _ _ 2 3 9 (zgled 2 0)

/-- Recept: pospešek iz spremembe hitrosti od t do t + Δt.
trditev: FIZ-OS-8/pospeseno-gibanje#recept-pospesek
besedilo: »Če iščeš pospešek, uporabi $a = \dfrac{\Delta v}{\Delta t}$.« -/
theorem recept_pospesek (x v : ℝ → ℝ) (a v₀ t dt dv : ℝ) (h : Pospeseno x v a v₀) (hd : dt ≠ 0)
    (hv : dv = v (t + dt) - v t) : a = dv / dt := by
  rw [hv, h.v_t, h.v_t]; field_simp; ring

example := recept_pospesek _ _ 2 0 1 3 6 (zgled 2 0) (by norm_num) (by norm_num)

/-! ## Drugače: zgodba in bolj natančno -/

/-- Kladivo in pero na Luni: iz mirovanja z istim pospeškom 1,6 m/s²: v vsakem trenutku ista hitrost in ista pot.
trditev: FIZ-OS-8/pospeseno-gibanje#kladivo-pero
besedilo: »Kladivo in pero sta začela iz mirovanja in imela ves čas enak pospešek, zato sta imela v vsakem trenutku enako hitrost in prepotovala enako pot.« -/
theorem kladivo_pero (x v x' v' : ℝ → ℝ) (h : Pospeseno x v 1.6 0) (h' : Pospeseno x' v' 1.6 0) (t : ℝ) :
    v t = v' t ∧ x t = x' t ∧ v (t + 1) - v t = 1.6 := by
  refine ⟨by rw [h.v0, h'.v0], by rw [h.x0, h'.x0], by rw [h.v0, h.v0]; ring⟩

example := kladivo_pero _ _ _ _ (zgled 1.6 0) (zgled 1.6 0) 3

/-- Povprečna hitrost (pot skozi čas) je sredina med začetno 0 in končno a·t.
trditev: FIZ-OS-8/pospeseno-gibanje#povprecna-sredina
besedilo: »Pri gibanju iz mirovanja hitrost narašča od $0$ do $v = a t$. Ker narašča enakomerno, je **povprečna hitrost** sredina med začetno in končno:« -/
theorem povprecna_je_sredina (x v : ℝ → ℝ) (a t : ℝ) (h : Pospeseno x v a 0) (ht : t ≠ 0) :
    v 0 = 0 ∧ v t = a * t ∧ povprecna x t = (v 0 + v t) / 2 :=
  ⟨h.zacetna, h.v0 t, povprecna_sredina h ht⟩

example := povprecna_je_sredina _ _ 0.5 8 (zgled 0.5 0) (by norm_num)

/-- Povprečna hitrost z obrazcem.
trditev: FIZ-OS-8/pospeseno-gibanje#povprecna-obrazec
besedilo: »$$v_{\text{povp}} = \frac{0 + a t}{2} = \frac{a t}{2}$$« -/
theorem povprecna_obrazec (x v : ℝ → ℝ) (a t : ℝ) (h : Pospeseno x v a 0) (ht : t ≠ 0) :
    povprecna x t = (0 + a * t) / 2 ∧ (0 + a * t) / 2 = a * t / 2 := by
  refine ⟨?_, by ring⟩
  rw [povprecna_sredina h ht, h.zacetna, h.v0]

example := povprecna_obrazec _ _ 0.5 8 (zgled 0.5 0) (by norm_num)

/-- Pot je povprečna hitrost krat čas.
trditev: FIZ-OS-8/pospeseno-gibanje#pot-iz-povprecne
besedilo: »$$s = v_{\text{povp}} \cdot t = \frac{a t}{2} \cdot t = \frac{a t^2}{2}$$« -/
theorem pot_iz_povprecne (x v : ℝ → ℝ) (a t : ℝ) (h : Pospeseno x v a 0) (ht : t ≠ 0) :
    x t = povprecna x t * t ∧ povprecna x t * t = a * t / 2 * t ∧ a * t / 2 * t = a * t ^ 2 / 2 := by
  have e := (povprecna_obrazec x v a t h ht)
  refine ⟨?_, by rw [e.1, e.2], by ring⟩
  rw [e.1, h.x0]; ring

example := pot_iz_povprecne _ _ 0.5 8 (zgled 0.5 0) (by norm_num)

/-- Pri stalnem pospešku je povprečna hitrost na sredini; pri spremenljivem ne nujno: v(t) = t² ima do t = 1 povprečno
hitrost 1/3, sredina med 0 in 1 pa je 1/2.
trditev: FIZ-OS-8/pospeseno-gibanje#le-enakomerno
besedilo: »Ta izpeljava velja le za enakomerno pospešeno gibanje, kjer povprečna hitrost leži natanko na sredini med začetno in končno. Pri gibanju s spreminjajočim se pospeškom tako ne moremo računati.« -/
theorem le_enakomerno : (∀ (x v : ℝ → ℝ) (a v₀ t : ℝ), Pospeseno x v a v₀ → t ≠ 0 → povprecna x t = (v 0 + v t) / 2) ∧
    ∃ x v : ℝ → ℝ, (∀ t, HasDerivAt x (v t) t) ∧ (∀ t, HasDerivAt v (2 * t) t) ∧ povprecna x 1 ≠ (v 0 + v 1) / 2 := by
  refine ⟨fun x v a v₀ t h ht => povprecna_sredina h ht, fun t => t ^ 3 / 3, fun t => t ^ 2, fun t => ?_, fun t => ?_, ?_⟩
  · have := (hasDerivAt_pow 3 t).div_const 3
    refine this.congr_deriv ?_
    push_cast; ring
  · simpa using hasDerivAt_pow 2 t
  · norm_num [povprecna]

example := le_enakomerno.1 _ _ 4 3 2 (zgled 4 3) (by norm_num)

/-- Z začetno hitrostjo v₀: v₀·t je pot enakomernega gibanja s hitrostjo v₀ (a = 0), at²/2 dodatek.
trditev: FIZ-OS-8/pospeseno-gibanje#zacetna-hitrost
besedilo: »Potem je hitrost $v = v_0 + a \cdot t$, pot pa $s = v_0 \cdot t + \dfrac{a \cdot t^2}{2}$. Prvi del je pot, ki bi jo telo prepotovalo enakomerno, drugi je dodatek zaradi pospeška.« -/
theorem zacetna_hitrost (x v x' v' : ℝ → ℝ) (a v₀ t : ℝ) (h : Pospeseno x v a v₀) (h' : Pospeseno x' v' 0 v₀) :
    v t = v₀ + a * t ∧ x t = v₀ * t + a * t ^ 2 / 2 ∧ x' t = v₀ * t ∧ x t - x' t = a * t ^ 2 / 2 := by
  have e : x' t = v₀ * t := by rw [h'.x_t]; ring
  exact ⟨h.v_t t, h.x_t t, e, by rw [e, h.x_t]; ring⟩

example := zacetna_hitrost _ _ _ _ 2 5 3 (zgled 2 5) (zgled 0 5)

/-! ## Preveri se -/

/-- Kviz 1: 3, 3, 3, 3: prirastki so 0, pospešek je 0.
trditev: FIZ-OS-8/pospeseno-gibanje#kviz-1-a
besedilo: »Hitrost se ne spreminja: to je enakomerno gibanje, pospešek je $0$.« -/
theorem kviz_1_a (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Pospeseno x v a v₀) (h₀ : v 0 = 3) (h₁ : v 1 = 3) :
    a = 0 ∧ ∀ t, v t = 3 := by
  rw [h.zacetna] at h₀
  rw [h.v_t, h₀] at h₁
  have ha : a = 0 := by linarith
  exact ⟨ha, fun t => by rw [h.v_t, h₀, ha]; ring⟩

example := kviz_1_a _ _ 0 3 (zgled 0 3) (by norm_num) (by norm_num)

/-- Kviz 1: 0, 1, 4, 9 ima prirastke 1, 3, 5; take vrednosti ima pot pri a = 2, hitrosti pri stalnem pospešku pa ne.
trditev: FIZ-OS-8/pospeseno-gibanje#kviz-1-b
besedilo: »Prirastki so $1$, $3$, $5$, niso enaki. Tako narašča pot pri pospešenem gibanju, ne hitrost.« -/
theorem kviz_1_b : (1 : ℝ) - 0 = 1 ∧ (4 : ℝ) - 1 = 3 ∧ (9 : ℝ) - 4 = 5 ∧
    (∀ (x v : ℝ → ℝ) (a v₀ : ℝ), Pospeseno x v a v₀ → ¬ (v 0 = 0 ∧ v 1 = 1 ∧ v 2 = 4)) ∧
    ∃ x v : ℝ → ℝ, Pospeseno x v 2 0 ∧ x 0 = 0 ∧ x 1 = 1 ∧ x 2 = 4 ∧ x 3 = 9 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, _, _, zgled 2 0, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rintro x v a v₀ h ⟨h0, h1, h2⟩
  rw [h.v_t] at h0 h1 h2
  linarith

example := kviz_1_b.2.2.2.1 _ _ 2 0 (zgled 2 0)

/-- Kviz 1: 0, 2, 3, 7 narašča s prirastki 2, 1, 4; s stalnim pospeškom to ni mogoče.
trditev: FIZ-OS-8/pospeseno-gibanje#kviz-1-c
besedilo: »Hitrost sicer narašča, a vsako sekundo za drugo vrednost, zato pospešek ni stalen.« -/
theorem kviz_1_c : (0 : ℝ) < 2 ∧ (2 : ℝ) < 3 ∧ (3 : ℝ) < 7 ∧ (2 : ℝ) - 0 = 2 ∧ (3 : ℝ) - 2 = 1 ∧ (7 : ℝ) - 3 = 4 ∧
    ∀ (x v : ℝ → ℝ) (a v₀ : ℝ), Pospeseno x v a v₀ → ¬ (v 0 = 0 ∧ v 1 = 2 ∧ v 2 = 3) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rintro x v a v₀ h ⟨h0, h1, h2⟩
  rw [h.v_t] at h0 h1 h2
  linarith

example := kviz_1_c.2.2.2.2.2.2 _ _ 2 0 (zgled 2 0)

/-- Kviz 1, razlaga: 0, 3, 6, 9.
trditev: FIZ-OS-8/pospeseno-gibanje#kviz-1
besedilo: »Pri enakomerno pospešenem gibanju se hitrost vsako sekundo poveča za enako vrednost, tu za $3\,\mathrm{m/s}$. Začne pri $0$, torej iz mirovanja; pospešek je $3\,\mathrm{m/s^2}$.« -/
theorem kviz_1 (x v : ℝ → ℝ) (a v₀ : ℝ) (h : Pospeseno x v a v₀) :
    (∀ t₁ t₂, v (t₁ + 1) - v t₁ = v (t₂ + 1) - v t₂) ∧
    ((v 0 = 0 ∧ v 1 = 3 ∧ v 2 = 6 ∧ v 3 = 9) ↔ (v₀ = 0 ∧ a = 3)) := by
  simp only [h.v_t]
  refine ⟨fun t₁ t₂ => by ring, ⟨fun ⟨h0, h1, _⟩ => ⟨by linarith, by linarith⟩, ?_⟩⟩
  rintro ⟨rfl, rfl⟩
  norm_num

example := kviz_1 _ _ 3 0 (zgled 3 0)

/-- Kviz 3: 40 m bi bilo pri enakomernem gibanju; tu je voziček v drugih štirih sekundah vselej hitrejši kot v prvih.
trditev: FIZ-OS-8/pospeseno-gibanje#vozicek-dvakrat
besedilo: »Dvakrat več časa, dvakrat daljša pot velja le pri enakomernem gibanju. Tu je voziček v drugih štirih sekundah hitrejši.« -/
theorem vozicek_dvakrat (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₄ : x 4 = 20) :
    (∀ v₁ : ℝ, v₁ * 4 = 20 → v₁ * 8 = 40) ∧ x 8 ≠ 40 ∧ ∀ u w, u < 4 → 4 < w → v u < v w := by
  rw [h.x0] at h₄
  have ha : a = 2.5 := by linarith
  refine ⟨fun v₁ hv => by linarith, by rw [h.x0, ha]; norm_num, fun u w hu hw => ?_⟩
  rw [h.v0, h.v0, ha]
  linarith

example := vozicek_dvakrat _ _ 2.5 (zgled 2.5 0) (by norm_num)

/-- Kviz 3: 2² = 4, ne 2³ = 8.
trditev: FIZ-OS-8/pospeseno-gibanje#vozicek-kub
besedilo: »Pot raste s kvadratom časa: $2^2 = 4$, ne $2^3 = 8$.« -/
theorem vozicek_kub (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₄ : x 4 = 20) :
    x 8 = 2 ^ 2 * x 4 ∧ (2 : ℝ) ^ 2 = 4 ∧ (2 : ℝ) ^ 3 = 8 ∧ x 8 ≠ 2 ^ 3 * x 4 := by
  have e : x 8 = 2 ^ 2 * x 4 := by rw [h.x0, h.x0]; ring
  refine ⟨e, by norm_num, by norm_num, ?_⟩
  rw [e, h₄]; norm_num

example := vozicek_kub _ _ 2.5 (zgled 2.5 0) (by norm_num)

/-- Kviz 3, razlaga.
trditev: FIZ-OS-8/pospeseno-gibanje#vozicek
besedilo: »Pot je sorazmerna s $t^2$. Čas je dvakrat daljši, zato je pot $2^2 = 4$-krat daljša: $4 \cdot 20\,\text{m} = 80\,\text{m}$.« -/
theorem vozicek (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₄ : x 4 = 20) :
    (∀ t, x t = a / 2 * t ^ 2) ∧ x 8 = 2 ^ 2 * x 4 ∧ x 8 = 4 * 20 ∧ (4 : ℝ) * 20 = 80 := by
  have e : x 8 = 2 ^ 2 * x 4 := by rw [h.x0, h.x0]; ring
  exact ⟨fun t => by rw [h.x0]; ring, e, by rw [e, h₄]; norm_num, by norm_num⟩

example := vozicek _ _ 2.5 (zgled 2.5 0) (by norm_num)

/-- Kviz 4: 60·15 = 900 ni pospešek (ta je 60/15).
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-produkt
besedilo: »To je produkt $60 \cdot 15$. Pospešek je sprememba hitrosti, **deljena** s časom.« -/
theorem raketa_produkt : (60 : ℝ) * 15 = 900 ∧ (60 : ℝ) * 15 ≠ 60 / 15 := by norm_num

/-- Kviz 4: 15/60 = 0,25 je obratni količnik.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-obrat
besedilo: »To je $\dfrac{15}{60}$: čas, deljen s hitrostjo. Hitrost mora biti v števcu.« -/
theorem raketa_obrat : (15 : ℝ) / 60 = 0.25 ∧ (15 : ℝ) / 60 ≠ 60 / 15 := by norm_num

/-- Kviz 4: pospešek je prirastek hitrosti v eni sekundi, sprememba hitrosti (60) skozi čas (15), ne končna hitrost.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-koncna
besedilo: »To je končna hitrost, ne pospešek. Pospešek pove, za koliko se hitrost spremeni v eni sekundi, zato spremembo hitrosti deliš s časom.« -/
theorem raketa_koncna (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₁ : v 15 = 60) :
    a ≠ 60 ∧ (∀ t, v (t + 1) - v t = a) ∧ a = (v 15 - v 0) / 15 := by
  have e : a = 4 := by rw [h.v0] at h₁; linarith
  refine ⟨by rw [e]; norm_num, fun t => by rw [h.v0, h.v0]; ring, ?_⟩
  rw [h₁, h.zacetna, e]; norm_num

example := raketa_koncna _ _ 4 (zgled 4 0) (by norm_num)

/-- Kviz 4, razlaga.
trditev: FIZ-OS-8/pospeseno-gibanje#raketa-kviz
besedilo: »$a = \dfrac{\Delta v}{\Delta t} = \dfrac{60\,\mathrm{m/s}}{15\,\text{s}} = 4\,\mathrm{m/s^2}$.« -/
theorem raketa_kviz (x v : ℝ → ℝ) (a : ℝ) (h : Pospeseno x v a 0) (h₁ : v 15 = 60) :
    a = (v 15 - v 0) / 15 ∧ a = 60 / 15 ∧ (60 : ℝ) / 15 = 4 := by
  refine ⟨(raketa_koncna x v a h h₁).2.2, ?_, by norm_num⟩
  rw [h.v0] at h₁; linarith

example := raketa_kviz _ _ 4 (zgled 4 0) (by norm_num)

/-- Kviz 5: g·t = 14,8 je hitrost ob tleh, ne pot.
trditev: FIZ-OS-8/pospeseno-gibanje#pecina-hitrost
besedilo: »To je $g \cdot t$, hitrost ob tleh v $\mathrm{m/s}$, ne pot.« -/
theorem pecina_hitrost (x v : ℝ → ℝ) (h : Pospeseno x v 3.7 0) :
    (3.7 : ℝ) * 4 = 14.8 ∧ v 4 = 3.7 * 4 ∧ x 4 ≠ 3.7 * 4 := by
  rw [h.x0, h.v0]; norm_num

example := pecina_hitrost _ _ (zgled 3.7 0)

/-- Kviz 5: g·t² = 59,2 je pravokotnik čas × končna hitrost, dvakratna pot.
trditev: FIZ-OS-8/pospeseno-gibanje#pecina-pravokotnik
besedilo: »To je $g \cdot t^2$ brez deljenja z $2$: pravokotnik namesto trikotnika pod grafom $v(t)$.« -/
theorem pecina_pravokotnik (x v : ℝ → ℝ) (h : Pospeseno x v 3.7 0) :
    (3.7 : ℝ) * 4 ^ 2 = 59.2 ∧ 3.7 * 4 ^ 2 = 4 * v 4 ∧ 3.7 * 4 ^ 2 = 2 * x 4 := by
  rw [h.x0, h.v0]; norm_num

example := pecina_pravokotnik _ _ (zgled 3.7 0)

/-- Kviz 5: g·t/2 = 7,4 (čas ni kvadriran) ni pot.
trditev: FIZ-OS-8/pospeseno-gibanje#pecina-brez-kvadrata
besedilo: »To je $\dfrac{g \cdot t}{2}$: čas ni kvadriran.« -/
theorem pecina_brez_kvadrata (x v : ℝ → ℝ) (h : Pospeseno x v 3.7 0) :
    (3.7 : ℝ) * 4 / 2 = 7.4 ∧ x 4 ≠ 3.7 * 4 / 2 := by
  rw [h.x0]; norm_num

example := pecina_brez_kvadrata _ _ (zgled 3.7 0)

/-- Kviz 5, razlaga.
trditev: FIZ-OS-8/pospeseno-gibanje#pecina
besedilo: »$s = \dfrac{g \cdot t^2}{2} = \dfrac{3{,}7 \cdot 16}{2} = 29{,}6\,\text{m}$.« -/
theorem pecina (x v : ℝ → ℝ) (h : Pospeseno x v 3.7 0) :
    x 4 = 3.7 * 4 ^ 2 / 2 ∧ (3.7 : ℝ) * 4 ^ 2 / 2 = 3.7 * 16 / 2 ∧ (3.7 : ℝ) * 16 / 2 = 29.6 := by
  rw [h.x0]; norm_num

example := pecina _ _ (zgled 3.7 0)

end Evklid.Lekcije.FIZ_OS_8.PospesenoGibanje
