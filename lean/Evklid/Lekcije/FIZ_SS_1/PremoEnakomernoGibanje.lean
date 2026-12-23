/-
vir: content/lessons/FIZ-SS-1/premo-enakomerno-gibanje.md
sha256: aa3b9e8ad5e4f84d96a335f7fc9b4ebac0226aa456c6ca0c56d7dd569763ccd1
Model: količine so realna števila v osnovnih enotah SI (m, s, m/s); enote so izpuščene. Lega je funkcija časa s : ℝ → ℝ, hitrost je
odvod lege. `Enako s v` pomeni premo enakomerno gibanje: hitrost je ob vsakem času ista številka v (s predznakom). Iz tega je
izpeljano s(t) = s(0) + v·t (`Enako.lega`), iz nje pa vsi računi; `enako_kolicnik` pokaže, da je to isto kot definicija v »Bolj
natančno« (količnik Δs/Δt je enak za vsaka časa). Ploščina pod grafom v(t) je integral. Presečišče grafov je točka z isto
lego ob istem času. »≈« je dokazan z mejami na zapisana mesta (5 · 5,71 = 28,55 leži točno na polovici, meja je zato ≤).
Ni v Leanu: zgodba o koncertu, dodatne milisekunde v praksi, hitrost zvoka kot izmerjen podatek, GPS, risbe, simulacija in navodila za
aplikacijo, opis bobnarjevega postanka, analogija z metronomom (razen poti = tempo krat trajanje), da graf ni slika poti, korak
»$1{,}5 \cdot 5{,}71 = 8{,}57$« (zaokroženo, natančno 8,565; dokazan je le nadaljnji približek), vrstni red korakov v kvizu.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_1.PremoEnakomernoGibanje

/-- Premo enakomerno gibanje: hitrost (odvod lege s) je ves čas v. -/
def Enako (s : ℝ → ℝ) (v : ℝ) : Prop := ∀ t, HasDerivAt s v t

/-- Enačba gibanja iz stalne hitrosti.
pomozno -/
theorem Enako.lega {s : ℝ → ℝ} {v : ℝ} (h : Enako s v) (t : ℝ) : s t = s 0 + v * t := by
  have hd : ∀ t, HasDerivAt (fun t => s t - v * t) 0 t := fun t => by
    have := (h t).sub ((hasDerivAt_id t).const_mul v)
    rw [mul_one, sub_self] at this
    exact this
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [mul_zero, sub_zero] at this
  linarith

/-- Obratno: s(t) = s₀ + v·t je enakomerno gibanje (priča).
pomozno -/
theorem vzorec (s₀ v : ℝ) : Enako (fun t => s₀ + v * t) v := fun t => by
  simpa using ((hasDerivAt_id t).const_mul v).const_add s₀

/-- pomozno -/
theorem enako_iff {s : ℝ → ℝ} {v : ℝ} : Enako s v ↔ ∀ t, s t = s 0 + v * t :=
  ⟨fun h => h.lega, fun h => by rw [funext h]; exact vzorec _ _⟩

/-- pomozno -/
theorem Enako.razlika {s : ℝ → ℝ} {v : ℝ} (h : Enako s v) (a b : ℝ) : s b - s a = v * (b - a) := by
  rw [h.lega b, h.lega a]; ring

/-! ## Uvod -/

/-- Uvod: zvok s 340 m/s iz izhodišča prepotuje 102 m natanko ob 0,3 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#zakasnitev
besedilo: »torej je $t = \dfrac{102\,\mathrm{m}}{340\,\mathrm{m/s}} = 0{,}3\,\mathrm{s}$« -/
theorem zakasnitev (s : ℝ → ℝ) (t : ℝ) (h : Enako s 340) (h0 : s 0 = 0) :
    (s t = 102 ↔ t = 102 / 340) ∧ (102 / 340 : ℝ) = 0.3 := by
  rw [h.lega, h0]
  exact ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

example := zakasnitev _ 0.3 (vzorec 0 340) (by norm_num)

/-- Tabela 0, 34, 68, 102; vsaka desetinka od poljubnega t doda 34 m.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#desetinka
besedilo: »V vsaki desetinki zvok napreduje za enakih $34\,\mathrm{m}$« -/
theorem desetinka (s : ℝ → ℝ) (h : Enako s 340) (h0 : s 0 = 0) :
    (∀ t, s (t + 0.1) - s t = 34) ∧ s 0.1 = 34 ∧ s 0.2 = 68 ∧ s 0.3 = 102 := by
  refine ⟨fun t => by rw [h.razlika]; ring_nf, ?_, ?_, ?_⟩ <;> rw [h.lega, h0] <;> norm_num

example := desetinka _ (vzorec 0 340) (by norm_num)

/-- Premisli: po 0,5 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#pol-sekunde
besedilo: »$170\,\mathrm{m}$. Vsaka desetinka doda $34\,\mathrm{m}$, pet desetink torej $5 \cdot 34\,\mathrm{m}$.« -/
theorem pol_sekunde (s : ℝ → ℝ) (h : Enako s 340) (h0 : s 0 = 0) :
    s 0.5 = 170 ∧ (∀ t, s (t + 0.1) - s t = 34) ∧ (5 * 34 : ℝ) = 170 ∧ (5 * 0.1 : ℝ) = 0.5 :=
  ⟨by rw [h.lega, h0]; norm_num, (desetinka s h h0).1, by norm_num, by norm_num⟩

example := pol_sekunde _ (vzorec 0 340) (by norm_num)

/-! ## Razlaga 1 do 3 -/

/-- 1. Zvezna lega, pri kateri je sprememba v vsakih enako dolgih intervalih enaka (odvisna le od trajanja d): hitrost je stalna.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#enaki-intervali
besedilo: »v vsakem enakem časovnem intervalu opravi enako dolgo pot (enakomerno). Hitrost je zato ves čas **stalna**.« -/
theorem enaki_intervali (s : ℝ → ℝ) (hc : Continuous s) (h : ∀ d t u, s (t + d) - s t = s (u + d) - s u) : ∃ v, Enako s v := by
  let f : ℝ →+ ℝ := AddMonoidHom.mk' (fun t => s t - s 0) (fun a b => by
    have := h b a 0
    rw [zero_add] at this
    linarith)
  have hf : Continuous f := hc.sub continuous_const
  refine ⟨s 1 - s 0, enako_iff.2 fun t => ?_⟩
  have := map_real_smul f hf t 1
  simp only [smul_eq_mul, mul_one] at this
  have e : s t - s 0 = t * (s 1 - s 0) := this
  linarith

example := enaki_intervali (fun t => 3 * t) (by fun_prop) (fun d t u => by ring)

/-- 2. Začetek v izhodišču: v = s/t za vsak t ≠ 0.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#hitrost
besedilo: »$$v = \frac{s}{t}$$« -/
theorem hitrost (s : ℝ → ℝ) (v t : ℝ) (h : Enako s v) (h0 : s 0 = 0) (ht : t ≠ 0) : v = s t / t := by
  rw [h.lega, h0, zero_add, mul_div_cancel_right₀ _ ht]

example := hitrost _ 5 4 (vzorec 0 5) (by norm_num) (by norm_num)

/-- 2. Pot pri začetku v izhodišču.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#pot
besedilo: »$$s = v \cdot t$$« -/
theorem pot (s : ℝ → ℝ) (v t : ℝ) (h : Enako s v) (h0 : s 0 = 0) : s t = v * t := by rw [h.lega, h0, zero_add]

example := pot _ 5 4 (vzorec 0 5) (by norm_num)

/-- 3. Začetna lega s₀.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#zacetna-lega
besedilo: »$$s = s_0 + v \cdot t$$« -/
theorem zacetna_lega (s : ℝ → ℝ) (v s₀ t : ℝ) (h : Enako s v) (h0 : s 0 = s₀) : s t = s₀ + v * t := by rw [h.lega, h0]

example := zacetna_lega _ 1.5 20 3 (vzorec 20 1.5) (by norm_num)

/-! ## Graf s(t) -/

/-- 4. Pri s₀ = 0 je graf natanko premica y = v·x, ki vsebuje (0, 0).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#premica
besedilo: »Ker je $s = v \cdot t$, je graf **premica skozi izhodišče** (če je $s_0 = 0$).« -/
theorem premica (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 0) :
    (∀ t, s t = v * t) ∧ Set.range (fun t => (t, s t)) = {P : ℝ × ℝ | P.2 = v * P.1} ∧
      ((0, 0) : ℝ × ℝ) ∈ Set.range (fun t => (t, s t)) := by
  have e : ∀ t, s t = v * t := fun t => pot s v t h h0
  refine ⟨e, ?_, ⟨0, by simp [h0]⟩⟩
  ext ⟨x, y⟩
  constructor
  · rintro ⟨t, ht⟩
    simp only [Prod.mk.injEq] at ht
    obtain ⟨rfl, rfl⟩ := ht
    exact e t
  · intro hy
    exact ⟨x, Prod.ext rfl ((e x).trans hy.symm)⟩

example := premica _ 5 (vzorec 0 5) (by norm_num)

/-- 4. Naklon med poljubnima različnima časoma je hitrost.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#naklon
besedilo: »Naklon premice je enak hitrosti: $v = \dfrac{\Delta s}{\Delta t}$.« -/
theorem naklon (s : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Enako s v) (h12 : t₁ ≠ t₂) : v = (s t₂ - s t₁) / (t₂ - t₁) := by
  rw [h.razlika, mul_div_cancel_right₀ _ (sub_ne_zero.2 h12.symm)]

example := naklon _ 4 2 6 (vzorec 6 4) (by norm_num)

/-- 4. Večja hitrost pomeni večji naklon in obratno.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#strmejsa
besedilo: »Strmejša premica pomeni večjo hitrost.« -/
theorem strmejsa (s r : ℝ → ℝ) (v w t₁ t₂ : ℝ) (h : Enako s v) (k : Enako r w) (h12 : t₁ < t₂) :
    (s t₂ - s t₁) / (t₂ - t₁) < (r t₂ - r t₁) / (t₂ - t₁) ↔ v < w := by
  rw [← naklon s v t₁ t₂ h h12.ne, ← naklon r w t₁ t₂ k h12.ne]

example := strmejsa _ _ 1.5 5 0 1 (vzorec 20 1.5) (vzorec 0 5) (by norm_num)

/-- 4. Lega je stalna natanko pri v = 0.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#mirovanje
besedilo: »Vodoravna premica pomeni mirovanje ($v = 0$).« -/
theorem mirovanje (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) : (∀ t, s t = s 0) ↔ v = 0 := by
  constructor
  · intro k; have := h.lega 1; rw [k 1] at this; linarith
  · rintro rfl t; rw [h.lega]; ring

example := mirovanje _ 0 (vzorec 3 0)

/-- Slika: v = 5, s₀ = 0, trikotnik od 2 s do 6 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#trikotnik
besedilo: »Trikotnik ob premici kaže, da se lega v $4\,\mathrm{s}$ (od $2\,\mathrm{s}$ do $6\,\mathrm{s}$) spremeni za $20\,\mathrm{m}$, torej $v = \dfrac{20\,\mathrm{m}}{4\,\mathrm{s}} = 5\,\mathrm{m/s}$.« -/
theorem trikotnik (s : ℝ → ℝ) (h : Enako s 5) : (6 - 2 : ℝ) = 4 ∧ s 6 - s 2 = 20 ∧ (s 6 - s 2) / (6 - 2) = 20 / 4 ∧
    (20 / 4 : ℝ) = 5 := by
  rw [h.razlika]; norm_num

example := trikotnik _ (vzorec 0 5)

/-- Aplikacija: navpična stranica je 4·v, zato raste skupaj z v.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#stranica
besedilo: »navpična stranica trikotnika raste skupaj z naklonom.« -/
theorem stranica (s r : ℝ → ℝ) (v w : ℝ) (h : Enako s v) (k : Enako r w) :
    s 6 - s 2 = 4 * v ∧ (s 6 - s 2 < r 6 - r 2 ↔ v < w) := by
  rw [h.razlika, k.razlika]
  exact ⟨by ring, by constructor <;> intro h <;> linarith⟩

example := stranica _ _ 2 5 (vzorec 0 2) (vzorec 0 5)

/-- Aplikacija: v = −4 (s₀ = 0): lega pada, po 8 s je −32.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#negativna
besedilo: »premica pada, ker se lega zmanjšuje; telo se giblje v negativno smer, po $8\,\mathrm{s}$ je pri $-32\,\mathrm{m}$.« -/
theorem negativna (s : ℝ → ℝ) (h : Enako s (-4)) (h0 : s 0 = 0) : StrictAnti s ∧ s 8 = -32 := by
  refine ⟨fun a b hab => ?_, by rw [h.lega, h0]; norm_num⟩
  have := h.razlika a b
  linarith

example := negativna _ (vzorec 0 (-4)) (by norm_num)

/-- Aplikacija: ista hitrost, večja začetna lega: premici sta ves čas enako narazen (navzgor), naklona sta enaka.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#vzporedni-premik
besedilo: »premica se vzporedno premakne navzgor, naklon ostane enak.« -/
theorem vzporedni_premik (s r : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Enako s v) (k : Enako r v) (h0 : s 0 < r 0) :
    (∀ t, r t - s t = r 0 - s 0) ∧ 0 < r 0 - s 0 ∧ (r t₂ - r t₁) / (t₂ - t₁) = (s t₂ - s t₁) / (t₂ - t₁) :=
  ⟨fun t => by rw [h.lega, k.lega]; ring, sub_pos.2 h0, by rw [h.razlika, k.razlika]⟩

example := vzporedni_premik _ _ 5 2 6 (vzorec 0 5) (vzorec 10 5) (by norm_num)

/-! ## Graf v(t) in ploščina -/

/-- 5. Graf hitrosti (odvoda lege) je natanko vodoravna premica y = v.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#vodoravna
besedilo: »Ker je hitrost stalna, je graf **vodoravna premica** na višini $v$.« -/
theorem vodoravna (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) : Set.range (fun t => (t, deriv s t)) = {P : ℝ × ℝ | P.2 = v} := by
  ext ⟨x, y⟩
  constructor
  · rintro ⟨t, ht⟩
    simp only [Prod.mk.injEq] at ht
    obtain ⟨rfl, rfl⟩ := ht
    exact (h t).deriv
  · intro hy
    exact ⟨x, by simp only [(h x).deriv]; exact Prod.ext rfl hy.symm⟩

example := vodoravna _ 5 (vzorec 0 5)

/-- 6. Pravokotnik od 0 do t: integral stalne hitrosti je v·t.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#pravokotnik
besedilo: »Njegova ploščina je $v \cdot t$.« -/
theorem pravokotnik (v t : ℝ) : ∫ _ in (0 : ℝ)..t, v = v * t := by simp [mul_comm]

/-- 6. Ploščina pod grafom hitrosti med t₁ in t₂ je sprememba lege.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#ploscina
besedilo: »Ploščina pod grafom $v(t)$ je enaka spremembi lege« -/
theorem ploscina (s : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Enako s v) : ∫ t in t₁..t₂, deriv s t = s t₂ - s t₁ := by
  simp only [(h _).deriv, intervalIntegral.integral_const, smul_eq_mul]
  rw [h.razlika, mul_comm]

example := ploscina _ 3 0 8 (vzorec 0 3)

/-- 6. Pri v < 0 je integral v času t > 0 negativen: minus ploščina |v|·t, enak spremembi lege.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#pod-osjo
besedilo: »njegovo ploščino štejemo z minusom in pove spremembo lege v negativno smer.« -/
theorem pod_osjo (s : ℝ → ℝ) (v t : ℝ) (h : Enako s v) (hv : v < 0) (ht : 0 < t) :
    ∫ u in (0 : ℝ)..t, deriv s u = -(|v| * t) ∧ s t - s 0 = -(|v| * t) ∧ s t < s 0 := by
  have e : s t - s 0 = -(|v| * t) := by rw [h.razlika, abs_of_neg hv]; ring
  have := mul_pos (abs_pos.2 hv.ne) ht
  exact ⟨by rw [ploscina s v 0 t h, e], e, by linarith⟩

example := pod_osjo _ (-4) 8 (vzorec 0 (-4)) (by norm_num) (by norm_num)

/-- Slika: v = 3, t = 8.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#slika-24
besedilo: »Na sliki je $v = 3\,\mathrm{m/s}$ in $t = 8\,\mathrm{s}$, zato je ploščina $3 \cdot 8 = 24$, torej $24\,\mathrm{m}$.« -/
theorem slika_24 (s : ℝ → ℝ) (h : Enako s 3) : ∫ t in (0 : ℝ)..8, deriv s t = 3 * 8 ∧ (3 * 8 : ℝ) = 24 ∧ s 8 - s 0 = 24 := by
  rw [ploscina s 3 0 8 h, h.razlika]; norm_num

example := slika_24 _ (vzorec 0 3)

/-- Dvojna hitrost ali dvojni čas podvoji ploščino in s tem spremembo lege.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#podvoji
besedilo: »dvojna hitrost ali dvojni čas podvoji ploščino in s tem pot.« -/
theorem podvoji (s r : ℝ → ℝ) (v t : ℝ) (h : Enako s v) (k : Enako r (2 * v)) :
    ∫ u in (0 : ℝ)..t, deriv r u = 2 * ∫ u in (0 : ℝ)..t, deriv s u ∧
      ∫ u in (0 : ℝ)..(2 * t), deriv s u = 2 * ∫ u in (0 : ℝ)..t, deriv s u ∧
      r t - r 0 = 2 * (s t - s 0) ∧ s (2 * t) - s 0 = 2 * (s t - s 0) := by
  rw [ploscina r _ 0 t k, ploscina s v 0 t h, ploscina s v 0 _ h, k.razlika, h.razlika, h.razlika]
  exact ⟨by ring, by ring, by ring, by ring⟩

example := podvoji _ _ 3 8 (vzorec 0 3) (vzorec 0 (2 * 3))

/-- 7. Povprečna hitrost (pot |Δs| na čas) je enaka velikosti trenutne ob vsakem času u; naklon med vsakima časoma je v.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#povprecna
besedilo: »Pri enakomernem gibanju sta enaki, ker ima premica $s(t)$ povsod enak naklon.« -/
theorem povprecna (s : ℝ → ℝ) (v t u : ℝ) (h : Enako s v) (ht : 0 < t) :
    |s t - s 0| / t = |deriv s u| ∧ (s t - s 0) / t = deriv s u := by
  have e : (s t - s 0) / t = v := by rw [h.razlika, sub_zero, mul_div_cancel_right₀ _ ht.ne']
  rw [(h u).deriv]
  exact ⟨by rw [← e, abs_div, abs_of_pos ht], e⟩

example := povprecna _ 5 4 1 (vzorec 0 5) (by norm_num)

/-! ## Primer 1 -/

/-- Primer 1, korak 2.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p1-pot
besedilo: »Vstavimo: $s = 5\,\mathrm{m/s} \cdot 4\,\mathrm{s} = 20\,\mathrm{m}$.« -/
theorem p1_pot (s : ℝ → ℝ) (h : Enako s 5) (h0 : s 0 = 0) : s 4 = 5 * 4 ∧ (5 * 4 : ℝ) = 20 :=
  ⟨pot s 5 4 h h0, by norm_num⟩

example := p1_pot _ (vzorec 0 5) (by norm_num)

/-- Primer 1, korak 4 (tabela 0, 10, 20 in oba grafa).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p1-grafa
besedilo: »Točke ležijo na premici skozi izhodišče. Graf $v(t)$ je vodoravna premica pri $5\,\mathrm{m/s}$.« -/
theorem p1_grafa (s : ℝ → ℝ) (h : Enako s 5) (h0 : s 0 = 0) : s 0 = 5 * 0 ∧ s 2 = 10 ∧ s 4 = 20 ∧
    Set.range (fun t => (t, s t)) = {P : ℝ × ℝ | P.2 = 5 * P.1} ∧ Set.range (fun t => (t, deriv s t)) = {P : ℝ × ℝ | P.2 = 5} :=
  ⟨by rw [h0, mul_zero], by rw [pot s 5 2 h h0]; norm_num, by rw [pot s 5 4 h h0]; norm_num, (premica s 5 h h0).2.1,
    vodoravna s 5 h⟩

example := p1_grafa _ (vzorec 0 5) (by norm_num)

/-- Primer 1, odgovor.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p1-odgovor
besedilo: »kolesar v $4\,\mathrm{s}$ opravi $20\,\mathrm{m}$ poti.« -/
theorem p1_odgovor (s : ℝ → ℝ) (h : Enako s 5) : s 4 - s 0 = 20 := by rw [h.razlika]; norm_num

example := p1_odgovor _ (vzorec 0 5)

/-! ## Primer 2 -/

/-- Primer 2, obrazca (t₁ ≠ t₂).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-obrazec
besedilo: »$v = \dfrac{\Delta s}{\Delta t}$, $\quad s = s_0 + v\,t$« -/
theorem p2_obrazec (s : ℝ → ℝ) (v t₁ t₂ t : ℝ) (h : Enako s v) (h12 : t₁ ≠ t₂) :
    v = (s t₂ - s t₁) / (t₂ - t₁) ∧ s t = s 0 + v * t := ⟨naklon s v t₁ t₂ h h12, h.lega t⟩

example := p2_obrazec _ 4 2 6 1 (vzorec 6 4) (by norm_num)

/-- Tjaša: iz točk (2, 14) in (6, 30) sledi v = 4 in s(0) = 6.
pomozno -/
theorem tjasa {s : ℝ → ℝ} {v : ℝ} (h : Enako s v) (h2 : s 2 = 14) (h6 : s 6 = 30) : v = 4 ∧ s 0 = 6 := by
  rw [h.lega] at h2 h6
  exact ⟨by linarith, by linarith⟩

/-- Primer 2, korak 1.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-razliki
besedilo: »Hitrost je naklon premice, zato potrebujemo dve točki: $\Delta s = 30\,\mathrm{m} - 14\,\mathrm{m} = 16\,\mathrm{m}$, $\Delta t = 6\,\mathrm{s} - 2\,\mathrm{s} = 4\,\mathrm{s}$.« -/
theorem p2_razliki (s : ℝ → ℝ) (h2 : s 2 = 14) (h6 : s 6 = 30) : s 6 - s 2 = 30 - 14 ∧ (30 - 14 : ℝ) = 16 ∧ (6 - 2 : ℝ) = 4 := by
  rw [h2, h6]; norm_num

example := p2_razliki (fun t => 6 + 4 * t) (by norm_num) (by norm_num)

/-- Primer 2, korak 2.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-hitrost
besedilo: »$v = \dfrac{16\,\mathrm{m}}{4\,\mathrm{s}} = 4\,\mathrm{m/s}$.« -/
theorem p2_hitrost (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h2 : s 2 = 14) (h6 : s 6 = 30) : v = 16 / 4 ∧ (16 / 4 : ℝ) = 4 := by
  rw [(tjasa h h2 h6).1]; norm_num

example := p2_hitrost _ 4 (vzorec 6 4) (by norm_num) (by norm_num)

/-- Primer 2, past: 30/6 = 5 ni hitrost, s(0) ≠ 0, pretečena razdalja v 6 s je 24.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-past
besedilo: »Past: $\dfrac{30\,\mathrm{m}}{6\,\mathrm{s}} = 5\,\mathrm{m/s}$ je napačno, ker premica ne gre skozi izhodišče in $30\,\mathrm{m}$ ni pot, pretečena v $6\,\mathrm{s}$.« -/
theorem p2_past (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h2 : s 2 = 14) (h6 : s 6 = 30) :
    (30 / 6 : ℝ) = 5 ∧ v ≠ 5 ∧ s 0 ≠ 0 ∧ s 6 - s 0 ≠ 30 := by
  obtain ⟨e, e0⟩ := tjasa h h2 h6
  rw [e, e0, h6]; norm_num

example := p2_past _ 4 (vzorec 6 4) (by norm_num) (by norm_num)

/-- Primer 2, korak 4.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-zacetna
besedilo: »Začetna lega: od točke $(2\,\mathrm{s};\ 14\,\mathrm{m})$ gremo $2\,\mathrm{s}$ nazaj, lega se zmanjša za $4\,\mathrm{m/s} \cdot 2\,\mathrm{s} = 8\,\mathrm{m}$. Torej $s_0 = 14\,\mathrm{m} - 8\,\mathrm{m} = 6\,\mathrm{m}$.« -/
theorem p2_zacetna (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h2 : s 2 = 14) (h6 : s 6 = 30) :
    s 2 - s 0 = 4 * 2 ∧ (4 * 2 : ℝ) = 8 ∧ s 0 = 14 - 8 ∧ (14 - 8 : ℝ) = 6 := by
  rw [h2, (tjasa h h2 h6).2]; norm_num

example := p2_zacetna _ 4 (vzorec 6 4) (by norm_num) (by norm_num)

/-- Primer 2, korak 5.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-enacba
besedilo: »Enačba gibanja: $s = 6\,\mathrm{m} + 4\,\mathrm{m/s} \cdot t$. Preverimo pri $t = 6\,\mathrm{s}$: $6 + 4 \cdot 6 = 30\,\mathrm{m}$. ✓« -/
theorem p2_enacba (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h2 : s 2 = 14) (h6 : s 6 = 30) :
    (∀ t, s t = 6 + 4 * t) ∧ (6 + 4 * 6 : ℝ) = 30 := by
  obtain ⟨e, e0⟩ := tjasa h h2 h6
  exact ⟨fun t => by rw [h.lega, e, e0], by norm_num⟩

example := p2_enacba _ 4 (vzorec 6 4) (by norm_num) (by norm_num)

/-- Primer 2, odgovor.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p2-odgovor
besedilo: »Tjaša teče s hitrostjo $4\,\mathrm{m/s}$; ob $t = 0$ je bila $6\,\mathrm{m}$ od klopi.« -/
theorem p2_odgovor (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h2 : s 2 = 14) (h6 : s 6 = 30) : v = 4 ∧ s 0 = 6 := tjasa h h2 h6

example := p2_odgovor _ 4 (vzorec 6 4) (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Srečanje dveh teles z različnima hitrostma.
pomozno -/
theorem srecanje_cas {s r : ℝ → ℝ} {v w t : ℝ} (h : Enako s v) (k : Enako r w) (hvw : v ≠ w) :
    s t = r t ↔ t = (r 0 - s 0) / (v - w) := by
  rw [h.lega, k.lega, eq_div_iff (sub_ne_zero.2 hvw)]
  constructor <;> intro h <;> linarith

/-- Primer 3, obrazec: legi sta enaki natanko tedaj, ko se ujemata desni strani enačb gibanja.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-obrazec
besedilo: »Enačba gibanja za vsako telo: $s = s_0 + v\,t$; dohitevanje pomeni $s_K = s_P$« -/
theorem p3_obrazec (k p : ℝ → ℝ) (v w t : ℝ) (hk : Enako k v) (hp : Enako p w) :
    k t = k 0 + v * t ∧ p t = p 0 + w * t ∧ (k t = p t ↔ k 0 + v * t = p 0 + w * t) := by
  rw [hk.lega, hp.lega]; exact ⟨rfl, rfl, Iff.rfl⟩

example := p3_obrazec _ _ 5 1.5 1 (vzorec 0 5) (vzorec 20 1.5)

/-- Primer 3, korak 1: pešec.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-pesec
besedilo: »pešec: $s_P = 20 + 1{,}5\,t$,« -/
theorem p3_pesec (p : ℝ → ℝ) (t : ℝ) (hp : Enako p 1.5) (p0 : p 0 = 20) : p t = 20 + 1.5 * t := by rw [hp.lega, p0]

example := p3_pesec _ 3 (vzorec 20 1.5) (by norm_num)

/-- Primer 3, korak 1: kolesar.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-kolesar
besedilo: »kolesar: $s_K = 5\,t$.« -/
theorem p3_kolesar (k : ℝ → ℝ) (t : ℝ) (hk : Enako k 5) (k0 : k 0 = 0) : k t = 5 * t := pot k 5 t hk k0

example := p3_kolesar _ 3 (vzorec 0 5) (by norm_num)

/-- Primer 3, korak 3: enačba srečanja; zaostanek kolesarja se vsako sekundo zmanjša za 3,5.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-enacba
besedilo: »$5\,t = 20 + 1{,}5\,t$, torej $3{,}5\,t = 20$. Zakaj $3{,}5$: vsako sekundo kolesar naredi $3{,}5\,\mathrm{m}$ več kot pešec, zato se prednost $20\,\mathrm{m}$ zapira s hitrostjo $3{,}5\,\mathrm{m/s}$.« -/
theorem p3_enacba (k p : ℝ → ℝ) (t : ℝ) (hk : Enako k 5) (k0 : k 0 = 0) (hp : Enako p 1.5) (p0 : p 0 = 20) :
    (k t = p t ↔ 5 * t = 20 + 1.5 * t) ∧ (5 * t = 20 + 1.5 * t ↔ 3.5 * t = 20) ∧
      (k (t + 1) - k t) - (p (t + 1) - p t) = 3.5 ∧ p 0 - k 0 = 20 ∧ p t - k t = 20 - 3.5 * t := by
  rw [hk.razlika, hp.razlika, hk.lega, hp.lega, k0, p0]
  exact ⟨by rw [zero_add], by constructor <;> intro h <;> linarith, by linarith, by norm_num, by linarith⟩

example := p3_enacba _ _ 1 (vzorec 0 5) (by norm_num) (vzorec 20 1.5) (by norm_num)

/-- Primer 3, korak 4.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-cas
besedilo: »$t = \dfrac{20}{3{,}5} \approx 5{,}71\,\mathrm{s}$.« -/
theorem p3_cas (k p : ℝ → ℝ) (t : ℝ) (hk : Enako k 5) (k0 : k 0 = 0) (hp : Enako p 1.5) (p0 : p 0 = 20) (h : k t = p t) :
    t = 20 / 3.5 ∧ |t - 5.71| < 0.005 := by
  have e := (srecanje_cas hk hp (by norm_num)).1 h
  rw [k0, p0] at e
  have e2 : t = 20 / 3.5 := by rw [e]; norm_num
  exact ⟨e2, by rw [e2, abs_lt]; norm_num⟩

example := p3_cas _ _ (20 / 3.5) (vzorec 0 5) (by norm_num) (vzorec 20 1.5) (by norm_num) (by norm_num)

/-- Primer 3, korak 5: z zaokroženim časom (28,55) in natančno 28,571…
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-mesto
besedilo: »Mesto: $s_K = 5 \cdot 5{,}71 \approx 28{,}6\,\mathrm{m}$.« -/
theorem p3_mesto (k p : ℝ → ℝ) (t : ℝ) (hk : Enako k 5) (k0 : k 0 = 0) (hp : Enako p 1.5) (p0 : p 0 = 20) (h : k t = p t) :
    |(5 * 5.71 : ℝ) - 28.6| ≤ 0.05 ∧ |k t - 28.6| < 0.05 := by
  have e := (p3_cas k p t hk k0 hp p0 h).1
  rw [hk.lega, k0, e]
  exact ⟨by rw [abs_le]; norm_num, by rw [abs_lt]; norm_num⟩

example := p3_mesto _ _ (20 / 3.5) (vzorec 0 5) (by norm_num) (vzorec 20 1.5) (by norm_num) (by norm_num)

/-- Primer 3, korak 6 (nadaljevanje z zaokroženo vrednostjo 8,57) in natančna lega pešca ob srečanju.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-preizkus
besedilo: »20 + 8{,}57 \approx 28{,}6\,\mathrm{m}$. ✓« -/
theorem p3_preizkus (p : ℝ → ℝ) (hp : Enako p 1.5) (p0 : p 0 = 20) :
    |(20 + 8.57 : ℝ) - 28.6| < 0.05 ∧ |(1.5 * 5.71 : ℝ) - 8.57| ≤ 0.005 ∧ |p (20 / 3.5) - 28.6| < 0.05 := by
  rw [hp.lega, p0]
  exact ⟨by rw [abs_lt]; norm_num, by rw [abs_le]; norm_num, by rw [abs_lt]; norm_num⟩

example := p3_preizkus _ (vzorec 20 1.5) (by norm_num)

/-- Primer 3, korak 7: pred srečanjem je pešec pred kolesarjem, po njem kolesar pred pešcem; naklona 5 > 1,5, začetni legi 0 < 20.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-graf
besedilo: »Kolesarjeva premica je strmejša, premica pešca pa se začne višje, pri $20\,\mathrm{m}$. Pred presečiščem je pešec pred kolesarjem, za njim kolesar pred pešcem.« -/
theorem p3_graf (k p : ℝ → ℝ) (t₀ t : ℝ) (hk : Enako k 5) (k0 : k 0 = 0) (hp : Enako p 1.5) (p0 : p 0 = 20) (h : k t₀ = p t₀) :
    deriv p t < deriv k t ∧ k 0 < p 0 ∧ p 0 = 20 ∧ (k t < p t ↔ t < t₀) ∧ (p t < k t ↔ t₀ < t) := by
  rw [(hk t).deriv, (hp t).deriv]
  rw [hk.lega, hp.lega, k0, p0] at h
  rw [hk.lega t, hp.lega t, k0, p0]
  refine ⟨by norm_num, by norm_num, rfl, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

example := p3_graf _ _ (20 / 3.5) 3 (vzorec 0 5) (by norm_num) (vzorec 20 1.5) (by norm_num) (by norm_num)

/-- Primer 3, korak 8.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-tri-sekunde
besedilo: »je presečišče še desno, zato je spredaj pešec. Na grafu je premica pešca pri $s_P = 20 + 1{,}5 \cdot 3 = 24{,}5\,\mathrm{m}$, kolesarjeva pa pri $s_K = 5 \cdot 3 = 15\,\mathrm{m}$. Razdalja je navpična razlika premic: $24{,}5\,\mathrm{m} - 15\,\mathrm{m} = 9{,}5\,\mathrm{m}$.« -/
theorem p3_tri_sekunde (k p : ℝ → ℝ) (hk : Enako k 5) (k0 : k 0 = 0) (hp : Enako p 1.5) (p0 : p 0 = 20) :
    (∀ t, k t = p t → 3 < t) ∧ p 3 = 20 + 1.5 * 3 ∧ (20 + 1.5 * 3 : ℝ) = 24.5 ∧ k 3 = 5 * 3 ∧ (5 * 3 : ℝ) = 15 ∧
      p 3 - k 3 = 24.5 - 15 ∧ (24.5 - 15 : ℝ) = 9.5 := by
  refine ⟨fun t h => ?_, ?_⟩
  · rw [(p3_cas k p t hk k0 hp p0 h).1]; norm_num
  · rw [hk.lega, hp.lega, k0, p0]; norm_num

example := (p3_tri_sekunde _ _ (vzorec 0 5) (by norm_num) (vzorec 20 1.5) (by norm_num)).1 (20 / 3.5) (by norm_num)

/-- Primer 3, odgovor.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p3-odgovor
besedilo: »kolesar dohiti pešca po približno $5{,}71\,\mathrm{s}$, približno $28{,}6\,\mathrm{m}$ od izhodišča. Ob $3\,\mathrm{s}$ je pešec $9{,}5\,\mathrm{m}$ pred kolesarjem.« -/
theorem p3_odgovor (k p : ℝ → ℝ) (t : ℝ) (hk : Enako k 5) (k0 : k 0 = 0) (hp : Enako p 1.5) (p0 : p 0 = 20) (h : k t = p t) :
    |t - 5.71| < 0.005 ∧ |k t - 28.6| < 0.05 ∧ p 3 - k 3 = 9.5 := by
  refine ⟨(p3_cas k p t hk k0 hp p0 h).2, (p3_mesto k p t hk k0 hp p0 h).2, ?_⟩
  rw [hk.lega, hp.lega, k0, p0]; norm_num

example := p3_odgovor _ _ (20 / 3.5) (vzorec 0 5) (by norm_num) (vzorec 20 1.5) (by norm_num) (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4: zvok od odra v 0,25 s; Nikin stolp je na 102 m.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#p4-oder
besedilo: »$s = 85\,\mathrm{m}$. Stojiš $85\,\mathrm{m}$ od odra, malo bližje kot Nikin stolp zvočnikov.« -/
theorem p4_oder (s : ℝ → ℝ) (h : Enako s 340) (h0 : s 0 = 0) : s 0.25 = 85 ∧ s 0.25 < 102 := by
  rw [h.lega, h0]; norm_num

example := p4_oder _ (vzorec 0 340) (by norm_num)

/-! ## Pogoste napake -/

/-- Vodoravna s(t) je natanko mirovanje (v = 0); hitrost je tudi takrat stalna (graf v(t) je vodoraven pri vsakem v).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#napaka-vodoravno
besedilo: »vodoravno na $s(t)$ je mirovanje ($v = 0$), vodoravno na $v(t)$ je stalna hitrost.« -/
theorem napaka_vodoravno (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) : ((∀ t, s t = s 0) ↔ v = 0) ∧ ∀ t, deriv s t = v :=
  ⟨mirovanje s v h, fun t => (h t).deriv⟩

example := napaka_vodoravno _ 0 (vzorec 3 0)

/-- Točka (20, 70): v = 70/20 natanko pri s₀ = 0; z dvema točkama velja vedno.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#napaka-tocka
besedilo: »To velja le, če je $s_0 = 0$; sicer pozabiš, da telo ni začelo v izhodišču. Popravek: vzemi dve točki in izračunaj $v = \dfrac{\Delta s}{\Delta t}$.« -/
theorem napaka_tocka (s : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Enako s v) (h20 : s 20 = 70) (h12 : t₁ ≠ t₂) :
    (v = 70 / 20 ↔ s 0 = 0) ∧ v = (s t₂ - s t₁) / (t₂ - t₁) := by
  refine ⟨?_, naklon s v t₁ t₂ h h12⟩
  rw [h.lega] at h20
  constructor <;> intro h <;> linarith

example := napaka_tocka _ 3 0 20 (vzorec 10 3) (by norm_num) (by norm_num)

/-- Enoti ploščin kot eksponenta (m, s): (m/s)·s = m, m·s pa ni m.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#napaka-ploscina
besedilo: »pri $v(t)$ je to $\mathrm{m/s} \cdot \mathrm{s} = \mathrm{m}$, pri $s(t)$ pa $\mathrm{m} \cdot \mathrm{s}$, kar ni pot.« -/
theorem napaka_ploscina : (![1, -1] + ![0, 1] : Fin 2 → ℤ) = ![1, 0] ∧ (![1, 0] + ![0, 1] : Fin 2 → ℤ) ≠ ![1, 0] := by decide

/-- Čas T minut (60·T sekund): račun brez pretvorbe je 60-krat premajhen.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#napaka-enote
besedilo: »Rezultat je $60$-krat premajhen. Popravek: pred računom pretvori, $1\,\mathrm{min} = 60\,\mathrm{s}$.« -/
theorem napaka_enote (s : ℝ → ℝ) (v T : ℝ) (h : Enako s v) (h0 : s 0 = 0) : s (60 * T) = 60 * (v * T) ∧ v * T = s (60 * T) / 60 := by
  rw [h.lega, h0]; exact ⟨by ring, by ring⟩

example := napaka_enote _ 1.2 5 (vzorec 0 1.2) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek obrazcev (prva dva pri s(0) = 0, t ≠ 0).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#povzetek-obrazci
besedilo: »$v = \dfrac{s}{t}$, $s = v t$, z začetno lego $s = s_0 + v t$.« -/
theorem povzetek_obrazci (s r : ℝ → ℝ) (v t : ℝ) (h : Enako s v) (h0 : s 0 = 0) (k : Enako r v) (ht : t ≠ 0) :
    v = s t / t ∧ s t = v * t ∧ r t = r 0 + v * t := ⟨hitrost s v t h h0 ht, pot s v t h h0, k.lega t⟩

example := povzetek_obrazci _ _ 5 4 (vzorec 0 5) (by norm_num) (vzorec 20 5) (by norm_num)

/-- Povzetek grafa s(t): premica z naklonom v.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#povzetek-graf
besedilo: »Graf $s(t)$ je premica, njen naklon je hitrost. Strmejša premica pomeni večjo hitrost, vodoravna pomeni mirovanje.« -/
theorem povzetek_graf (s r : ℝ → ℝ) (v w t₁ t₂ : ℝ) (h : Enako s v) (k : Enako r w) (h12 : t₁ < t₂) :
    Set.range (fun t => (t, s t)) = {P : ℝ × ℝ | P.2 = s 0 + v * P.1} ∧ v = (s t₂ - s t₁) / (t₂ - t₁) ∧
      ((s t₂ - s t₁) / (t₂ - t₁) < (r t₂ - r t₁) / (t₂ - t₁) ↔ v < w) ∧ ((∀ t, s t = s 0) ↔ v = 0) := by
  refine ⟨?_, naklon s v t₁ t₂ h h12.ne, strmejsa s r v w t₁ t₂ h k h12, mirovanje s v h⟩
  ext ⟨x, y⟩
  constructor
  · rintro ⟨t, ht⟩
    simp only [Prod.mk.injEq] at ht
    obtain ⟨rfl, rfl⟩ := ht
    exact h.lega t
  · intro hy
    exact ⟨x, Prod.ext rfl ((h.lega x).trans hy.symm)⟩

example := povzetek_graf _ _ 1.5 5 0 1 (vzorec 20 1.5) (vzorec 0 5) (by norm_num)

/-- Povzetek ploščine; pri v ≥ 0 je sprememba lege tudi pot ∫|v|.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#povzetek-ploscina
besedilo: »Ploščina pod grafom $v(t)$ je sprememba lege; pri gibanju v eno smer je to pot.« -/
theorem povzetek_ploscina (s : ℝ → ℝ) (v t₁ t₂ : ℝ) (h : Enako s v) (hv : 0 ≤ v) :
    ∫ t in t₁..t₂, deriv s t = s t₂ - s t₁ ∧ ∫ t in t₁..t₂, |deriv s t| = s t₂ - s t₁ := by
  have e := ploscina s v t₁ t₂ h
  refine ⟨e, ?_⟩
  rw [← e]
  simp only [(h _).deriv, abs_of_nonneg hv]

example := povzetek_ploscina _ 3 0 8 (vzorec 0 3) (by norm_num)

/-- Povzetek srečanja: pri različnih hitrostih je čas srečanja en sam, dobimo ga z izenačenjem enačb gibanja; to je presečišče grafov.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#povzetek-srecanje
besedilo: »Srečanje dveh teles: izenačimo njuni enačbi gibanja oziroma poiščemo presečišče grafov.« -/
theorem povzetek_srecanje (s r : ℝ → ℝ) (v w t : ℝ) (h : Enako s v) (k : Enako r w) (hvw : v ≠ w) :
    (s t = r t ↔ s 0 + v * t = r 0 + w * t) ∧ (s t = r t ↔ t = (r 0 - s 0) / (v - w)) ∧
      (s t = r t ↔ (t, s t) ∈ Set.range (fun u => (u, r u))) := by
  refine ⟨by rw [h.lega, k.lega], srecanje_cas h k hvw, ⟨fun e => ⟨t, by rw [e]⟩, ?_⟩⟩
  rintro ⟨u, hu⟩
  simp only [Prod.mk.injEq] at hu
  obtain ⟨rfl, e⟩ := hu
  exact e.symm

example := povzetek_srecanje _ _ 5 1.5 1 (vzorec 0 5) (vzorec 20 1.5) (by norm_num)

/-! ## Drugače -/

/-- Metronom: korak dolžine d, k korakov na sekundo, t sekund: k·t korakov je pot (k·d)·t.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#metronom
besedilo: »**Število narejenih korakov** ustreza poti: tempo krat trajanje, tako kot $s = v \cdot t$.« -/
theorem metronom (s : ℝ → ℝ) (k d t : ℝ) (h : Enako s (k * d)) (h0 : s 0 = 0) : s t = (k * t) * d := by
  rw [h.lega, h0]; ring

example := metronom _ 2 0.7 10 (vzorec 0 (2 * 0.7)) (by norm_num)

/-- Tabela 10, 16, 22, 28 (vsaki 2 s).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#d-spremembe
besedilo: »**Izračunaj spremembe lege** v enakih časovnih korakih: $16 - 10 = 6$, $22 - 16 = 6$, $28 - 22 = 6$ (vsakič v $2\,\mathrm{s}$).« -/
theorem d_spremembe (s : ℝ → ℝ) (h0 : s 0 = 10) (h2 : s 2 = 16) (h4 : s 4 = 22) (h6 : s 6 = 28) :
    s 2 - s 0 = 6 ∧ s 4 - s 2 = 6 ∧ s 6 - s 4 = 6 ∧ (2 - 0 : ℝ) = 2 ∧ (4 - 2 : ℝ) = 2 ∧ (6 - 4 : ℝ) = 2 := by
  rw [h0, h2, h4, h6]; norm_num

example := d_spremembe (fun t => 10 + 3 * t) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost iz tabele.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#d-hitrost
besedilo: »**Hitrost:** $v = \dfrac{6\,\mathrm{m}}{2\,\mathrm{s}} = 3\,\mathrm{m/s}$.« -/
theorem d_hitrost (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h2 : s 2 = 16) : v = 6 / 2 ∧ (6 / 2 : ℝ) = 3 := by
  rw [h.lega, h0] at h2
  exact ⟨by linarith, by norm_num⟩

example := d_hitrost _ 3 (vzorec 10 3) (by norm_num) (by norm_num)

/-- Enačba gibanja iz tabele.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#d-enacba
besedilo: »**Enačba:** $s = 10 + 3\,t$.« -/
theorem d_enacba (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h2 : s 2 = 16) (t : ℝ) : s t = 10 + 3 * t := by
  rw [h.lega, h0, (d_hitrost s v h h0 h2).1]; norm_num

example := d_enacba _ 3 (vzorec 10 3) (by norm_num) (by norm_num) 6

/-- Preverjanje pri 6 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#d-preveri
besedilo: »**Preveri** pri $t = 6\,\mathrm{s}$: $10 + 3 \cdot 6 = 28\,\mathrm{m}$. ✓« -/
theorem d_preveri (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h2 : s 2 = 16) : s 6 = 10 + 3 * 6 ∧ (10 + 3 * 6 : ℝ) = 28 :=
  ⟨d_enacba s v h h0 h2 6, by norm_num⟩

example := d_preveri _ 3 (vzorec 10 3) (by norm_num) (by norm_num)

/-- Oba grafa iz tabele.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#d-grafa
besedilo: »**Graf $s(t)$:** premica, ki se začne pri $10\,\mathrm{m}$ na navpični osi. **Graf $v(t)$:** vodoravna črta pri $3\,\mathrm{m/s}$.« -/
theorem d_grafa (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h2 : s 2 = 16) :
    Set.range (fun t => (t, s t)) = {P : ℝ × ℝ | P.2 = 10 + 3 * P.1} ∧ s 0 = 10 ∧
      Set.range (fun t => (t, deriv s t)) = {P : ℝ × ℝ | P.2 = 3} := by
  have e : v = 3 := by rw [(d_hitrost s v h h0 h2).1]; norm_num
  subst e
  have := (povzetek_graf s s 3 3 0 1 h h (by norm_num)).1
  rw [h0] at this
  exact ⟨this, h0, vodoravna s 3 h⟩

example := d_grafa _ 3 (vzorec 10 3) (by norm_num) (by norm_num)

/-- Bolj natančno: količnik med legama ob različnih časih je hitrost.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#kolicnik
besedilo: »$$v = \frac{\Delta s}{\Delta t} = \frac{s_2 - s_1}{t_2 - t_1}$$« -/
theorem kolicnik (s : ℝ → ℝ) (v t₁ t₂ s₁ s₂ : ℝ) (h : Enako s v) (h12 : t₁ ≠ t₂) (h1 : s t₁ = s₁) (h2 : s t₂ = s₂) :
    v = (s₂ - s₁) / (t₂ - t₁) := by rw [← h1, ← h2]; exact naklon s v t₁ t₂ h h12

example := kolicnik _ 4 2 6 14 30 (vzorec 6 4) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: stalna hitrost (odvod) je isto kot enak količnik za vsaka različna časa.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#enako-kolicnik
besedilo: »Premo enakomerno gibanje je gibanje, pri katerem je ta količnik **enak za vsak izbor** $t_1$ in $t_2$.« -/
theorem enako_kolicnik (s : ℝ → ℝ) (v : ℝ) : Enako s v ↔ ∀ t₁ t₂, t₁ ≠ t₂ → (s t₂ - s t₁) / (t₂ - t₁) = v := by
  refine ⟨fun h t₁ t₂ h12 => (naklon s v t₁ t₂ h h12).symm, fun h => enako_iff.2 fun t => ?_⟩
  by_cases ht : t = 0
  · rw [ht]; ring
  · have := h 0 t (Ne.symm ht)
    rw [sub_zero, div_eq_iff ht] at this
    linarith

example := (enako_kolicnik _ 4).1 (vzorec 6 4) 2 6 (by norm_num)

/-- Bolj natančno: preoblikovanje velja pri t ≠ 0 v obe smeri.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#enacba-gibanja
besedilo: »$$v = \frac{s - s_0}{t} \quad\Rightarrow\quad s = s_0 + v\,t$$« -/
theorem enacba_gibanja (s s₀ v t : ℝ) (ht : t ≠ 0) : v = (s - s₀) / t ↔ s = s₀ + v * t := by
  rw [eq_div_iff ht]; constructor <;> intro h <;> linarith

example := enacba_gibanja 30 6 4 6 (by norm_num)

/-- Bolj natančno: graf je premica y = kx + n s k = v, n = s(0), ki navpično os seka v (0, s(0)).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#premica-kx-n
besedilo: »To je enačba premice $y = k x + n$, kjer je $k = v$ (naklon) in $n = s_0$ (presečišče z navpično osjo). Zato je graf $s(t)$ res premica.« -/
theorem premica_kx_n (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) :
    Set.range (fun t => (t, s t)) = {P : ℝ × ℝ | P.2 = v * P.1 + s 0} ∧ ∀ y, ((0, y) : ℝ × ℝ) ∈ Set.range (fun t => (t, s t)) ↔ y = s 0 := by
  have e : Set.range (fun t => (t, s t)) = {P : ℝ × ℝ | P.2 = v * P.1 + s 0} := by
    rw [(povzetek_graf s s v v 0 1 h h one_pos).1]
    simp only [add_comm]
  refine ⟨e, fun y => ?_⟩
  rw [e]
  change y = v * 0 + s 0 ↔ _
  rw [mul_zero, zero_add]

example := premica_kx_n _ 4 (vzorec 6 4)

/-- Bolj natančno: pri v < 0 lega strogo pada; pot ∫|v| od 0 do t pa s časom ne pada.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#negativna-hitrost
besedilo: »Če je $v < 0$, premica pada. Telo se giblje v negativno smer. Hitrost ima torej predznak, ki pove smer gibanja glede na izbrano pozitivno smer. Pot (dolžina prehojene poti) pa se ne more zmanjševati.« -/
theorem negativna_hitrost (s : ℝ → ℝ) (v a b : ℝ) (h : Enako s v) (hv : v < 0) (hab : a ≤ b) :
    StrictAnti s ∧ ∫ t in (0 : ℝ)..a, |deriv s t| ≤ ∫ t in (0 : ℝ)..b, |deriv s t| := by
  refine ⟨fun x y hxy => ?_, ?_⟩
  · have := h.razlika x y
    have := mul_neg_of_neg_of_pos hv (sub_pos.2 hxy)
    linarith
  · simp only [(h _).deriv, intervalIntegral.integral_const, smul_eq_mul, sub_zero]
    exact mul_le_mul_of_nonneg_right hab (abs_nonneg v)

example := negativna_hitrost _ (-4) 1 2 (vzorec 0 (-4)) (by norm_num) (by norm_num)

/-- Bolj natančno: ploščina v·t je s − s₀.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#ploscina-vt
besedilo: »Ploščina pod $v(t)$: če je $v$ stalna, je lik med grafom, osjo $t$ in navpičnicama pri $0$ in $t$ pravokotnik s ploščino $v t$, kar je ravno $s - s_0$ (sprememba lege).« -/
theorem ploscina_vt (s : ℝ → ℝ) (v t : ℝ) (h : Enako s v) : ∫ u in (0 : ℝ)..t, deriv s u = v * t ∧ v * t = s t - s 0 := by
  rw [ploscina s v 0 t h, h.razlika, sub_zero]; exact ⟨rfl, rfl⟩

example := ploscina_vt _ 3 8 (vzorec 0 3)

/-! ## Preveri se -/

/-- Vsiljivec: točka (5, 10).
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-tocka
besedilo: »Ta opis se ujema: $s = 2\,\mathrm{m/s} \cdot 5\,\mathrm{s} = 10\,\mathrm{m}$.« -/
theorem k_tocka (s : ℝ → ℝ) (h : Enako s 2) (h0 : s 0 = 0) : s 5 = 2 * 5 ∧ (2 * 5 : ℝ) = 10 := ⟨pot s 2 5 h h0, by norm_num⟩

example := k_tocka _ (vzorec 0 2) (by norm_num)

/-- Vsiljivec: ploščina od 0 do 3 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-ploscina
besedilo: »Ta opis se ujema: pravokotnik $2\,\mathrm{m/s} \cdot 3\,\mathrm{s} = 6\,\mathrm{m}$ je pot v treh sekundah.« -/
theorem k_ploscina (s : ℝ → ℝ) (h : Enako s 2) : ∫ t in (0 : ℝ)..3, deriv s t = 2 * 3 ∧ (2 * 3 : ℝ) = 6 ∧ s 3 - s 0 = 6 := by
  rw [ploscina s 2 0 3 h, h.razlika]; norm_num

example := k_ploscina _ (vzorec 0 2)

/-- Vsiljivec: s(t) = 2t strogo narašča skozi izhodišče; graf v(t) pa ni enak premici k·t skozi izhodišče, saj je hitrost stalna.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-vsiljivec
besedilo: »Naraščajoča premica skozi izhodišče je oblika grafa $s(t)$. Na $v(t)$ bi pomenila, da hitrost raste, pri enakomernem gibanju pa je stalna.« -/
theorem k_vsiljivec (s : ℝ → ℝ) (k : ℝ) (h : Enako s 2) (h0 : s 0 = 0) :
    StrictMono s ∧ s 0 = 0 ∧ (¬ ∀ t, deriv s t = k * t) ∧ ∀ t u, deriv s t = deriv s u := by
  refine ⟨fun x y hxy => ?_, h0, fun e => ?_, fun t u => by rw [(h t).deriv, (h u).deriv]⟩
  · have := h.razlika x y
    linarith
  · have := e 0
    rw [(h 0).deriv] at this; norm_num at this

example := k_vsiljivec _ 1 (vzorec 0 2) (by norm_num)

/-- Bobnar: dvojna hitrost podvoji naklon in višino, oba grafa ostaneta premici.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-bobnar
besedilo: »Naklon $s(t)$ je hitrost, višina črte $v(t)$ tudi. Dvojna hitrost podvoji oboje.« -/
theorem k_bobnar (s r : ℝ → ℝ) (v t₁ t₂ t : ℝ) (h : Enako s v) (k : Enako r (2 * v)) (h12 : t₁ ≠ t₂) :
    (s t₂ - s t₁) / (t₂ - t₁) = v ∧ deriv s t = v ∧ (r t₂ - r t₁) / (t₂ - t₁) = 2 * ((s t₂ - s t₁) / (t₂ - t₁)) ∧
      deriv r t = 2 * deriv s t := by
  rw [← naklon s v t₁ t₂ h h12, ← naklon r _ t₁ t₂ k h12, (h t).deriv, (k t).deriv]
  exact ⟨rfl, rfl, rfl, rfl⟩

example := k_bobnar _ _ 1 0 1 0 (vzorec 0 1) (vzorec 0 (2 * 1)) (by norm_num)

/-- Trobentač: iz točk (0, 10) in (8, 22); 22/8 = 2,75 ni hitrost.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-trobentac-275
besedilo: »Delil si $22\,\mathrm{m}$ z $8\,\mathrm{s}$, a premica se ne začne v izhodišču. Vzemi $\Delta s = 22\,\mathrm{m} - 10\,\mathrm{m}$.« -/
theorem k_trobentac_275 (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h8 : s 8 = 22) :
    (22 / 8 : ℝ) = 2.75 ∧ v ≠ 2.75 ∧ s 0 ≠ 0 ∧ s 8 - s 0 = 22 - 10 := by
  have e := h.lega 8
  rw [h0, h8] at e
  exact ⟨by norm_num, by rintro rfl; norm_num at e, by rw [h0]; norm_num, by rw [h0, h8]⟩

example := k_trobentac_275 _ 1.5 (vzorec 10 1.5) (by norm_num) (by norm_num)

/-- Trobentač: 10/8 = 1,25 ni hitrost, 10 ni sprememba lege.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-trobentac-125
besedilo: »Delil si $10\,\mathrm{m}$ z $8\,\mathrm{s}$: začetna lega $10\,\mathrm{m}$ ni sprememba lege.« -/
theorem k_trobentac_125 (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h8 : s 8 = 22) :
    (10 / 8 : ℝ) = 1.25 ∧ v ≠ 1.25 ∧ s 8 - s 0 ≠ 10 := by
  have e := h.lega 8
  rw [h0, h8] at e
  exact ⟨by norm_num, by rintro rfl; norm_num at e, by rw [h0, h8]; norm_num⟩

example := k_trobentac_125 _ 1.5 (vzorec 10 1.5) (by norm_num) (by norm_num)

/-- Trobentač: 8 : 12 na stotinko 0,67 ni hitrost.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-trobentac-067
besedilo: »Delil si čas s spremembo lege ($8 : 12$). Hitrost je $\dfrac{\Delta s}{\Delta t}$, ne obratno.« -/
theorem k_trobentac_067 (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h8 : s 8 = 22) :
    |(8 / 12 : ℝ) - 0.67| < 0.005 ∧ v ≠ 8 / 12 ∧ v = (s 8 - s 0) / (8 - 0) := by
  have e := h.lega 8
  rw [h0, h8] at e
  exact ⟨by rw [abs_lt]; norm_num, by rintro rfl; norm_num at e, naklon s v 0 8 h (by norm_num)⟩

example := k_trobentac_067 _ 1.5 (vzorec 10 1.5) (by norm_num) (by norm_num)

/-- Trobentač: prava hitrost.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-trobentac
besedilo: »V $8\,\mathrm{s}$ se lega spremeni z $10\,\mathrm{m}$ na $22\,\mathrm{m}$, torej $v = \dfrac{12\,\mathrm{m}}{8\,\mathrm{s}} = 1{,}5\,\mathrm{m/s}$.« -/
theorem k_trobentac (s : ℝ → ℝ) (v : ℝ) (h : Enako s v) (h0 : s 0 = 10) (h8 : s 8 = 22) :
    s 8 - s 0 = 12 ∧ v = 12 / 8 ∧ (12 / 8 : ℝ) = 1.5 := by
  have e := h.lega 8
  rw [h0, h8] at e
  exact ⟨by rw [h0, h8]; norm_num, by linarith, by norm_num⟩

example := k_trobentac _ 1.5 (vzorec 10 1.5) (by norm_num) (by norm_num)

/-- Kolesarka: 28 m je sprememba lege od 0 do 7 s, ne od 2 do 7 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-kolesarka-28
besedilo: »$28\,\mathrm{m}$ je pot od $0$ do $7\,\mathrm{s}$. Pravokotnik se začne pri $2\,\mathrm{s}$.« -/
theorem k_kolesarka_28 (s : ℝ → ℝ) (h : Enako s 4) : s 7 - s 0 = 28 ∧ s 7 - s 2 ≠ 28 := by
  rw [h.razlika, h.razlika]; norm_num

example := k_kolesarka_28 _ (vzorec 0 4)

/-- Kolesarka: prava širina in pot.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-kolesarka
besedilo: »Širina pravokotnika je $\Delta t = 7\,\mathrm{s} - 2\,\mathrm{s} = 5\,\mathrm{s}$, zato $s = 4\,\mathrm{m/s} \cdot 5\,\mathrm{s} = 20\,\mathrm{m}$.« -/
theorem k_kolesarka (s : ℝ → ℝ) (h : Enako s 4) : (7 - 2 : ℝ) = 5 ∧ ∫ t in (2 : ℝ)..7, deriv s t = 4 * 5 ∧ s 7 - s 2 = 4 * 5 ∧
    (4 * 5 : ℝ) = 20 := by
  rw [ploscina s 4 2 7 h, h.razlika]; norm_num

example := k_kolesarka _ (vzorec 0 4)

/-- Godba: z minutami (napačno) 6; 5 min = 5·60 s.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-godba-6
besedilo: »Pomnožil si z minutami: $1{,}2 \cdot 5$. Hitrost je v $\mathrm{m/s}$, zato najprej pretvori $5\,\mathrm{min} = 300\,\mathrm{s}$.« -/
theorem k_godba_6 (s : ℝ → ℝ) (h : Enako s 1.2) (h0 : s 0 = 0) : (1.2 * 5 : ℝ) = 6 ∧ (5 * 60 : ℝ) = 300 ∧ s (5 * 60) ≠ 6 := by
  rw [h.lega, h0]; norm_num

example := k_godba_6 _ (vzorec 0 1.2) (by norm_num)

/-- Godba: deljenje (napačno) 250.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-godba-250
besedilo: »To je $300 : 1{,}2$. Pri stalni hitrosti pot dobiš z množenjem: $s = v \cdot t$.« -/
theorem k_godba_250 (s : ℝ → ℝ) (h : Enako s 1.2) (h0 : s 0 = 0) : (300 / 1.2 : ℝ) = 250 ∧ s 300 ≠ 250 ∧ ∀ t, s t = 1.2 * t :=
  ⟨by norm_num, by rw [h.lega, h0]; norm_num, fun t => pot s 1.2 t h h0⟩

example := k_godba_250 _ (vzorec 0 1.2) (by norm_num)

/-- Godba: 1,2 : 5 = 0,24 ni pot.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-godba-024
besedilo: »To je $1{,}2 : 5$. Hitrost deljena s časom ni pot.« -/
theorem k_godba_024 (s : ℝ → ℝ) (h : Enako s 1.2) (h0 : s 0 = 0) : (1.2 / 5 : ℝ) = 0.24 ∧ s 300 ≠ 0.24 := by
  rw [h.lega, h0]; norm_num

example := k_godba_024 _ (vzorec 0 1.2) (by norm_num)

/-- Godba: pravilni račun.
trditev: FIZ-SS-1/premo-enakomerno-gibanje#k-godba
besedilo: »Najprej enote: $5\,\mathrm{min} = 300\,\mathrm{s}$. Nato $s = 1{,}2\,\mathrm{m/s} \cdot 300\,\mathrm{s} = 360\,\mathrm{m}$.« -/
theorem k_godba (s : ℝ → ℝ) (h : Enako s 1.2) (h0 : s 0 = 0) : (5 * 60 : ℝ) = 300 ∧ s (5 * 60) = 1.2 * 300 ∧
    (1.2 * 300 : ℝ) = 360 := by
  rw [h.lega, h0]; norm_num

example := k_godba _ (vzorec 0 1.2) (by norm_num)

end Evklid.Lekcije.FIZ_SS_1.PremoEnakomernoGibanje
