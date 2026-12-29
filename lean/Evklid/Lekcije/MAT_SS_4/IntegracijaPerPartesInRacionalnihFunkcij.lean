/-
vir: content/lessons/MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij.md
sha256: 29ef1356fbb8b59396ea7e4a1732c5844cb8dd6c9f8ea2340bea9cb2d7d28615
Model: nedoločeni integral ∫ f(x) dx na množici I je množica VSEH funkcij z odvodom f na I (`nedoloceni I f`); »= F(x) + C«
pomeni, da so to natanko funkcije F + C (na ℝ ali na odprtem intervalu brez ničel imenovalca), »∫ f dx = w − ∫ g dx« pa,
da je množica primitivnih funkcij za f enaka množici {w − G : G primitivna za g}. dt = `dif t x dx` je diferencial
(`fderiv`). Kjer izrek uporablja `nedoloceni`, je dokazano, da so to natanko funkcije F + C; kjer je zapisan
le `HasDerivAt (F + C)`, je dokazano, da je vsaka F + C primitivna, obratno pa sledi iz `druzina_na`. Konstanta C velja na
vsakem intervalu brez ničle imenovalca posebej. Koti so v radianih (46° = 46π/180), enota
cm je izpuščena.
Ni v Leanu: zgodovina v uvodu (Mercator, Wright, Barrow) in zgodba »Drugače: Kot zgodba« (dokazani so le odvodi in koraki, ki
jih opisuje); simulacija »Družina primitivnih funkcij«; nasveti, kako izbrati u (»novi integral je lažji/težji« ni
matematična trditev; dokazana je enakost pri obeh izbirah); Primer 3: formula za dolžino loka R · φ (uporabljena kot
definicija), zemljevid in »Grenlandija je videti večja«; besedila nalog in vprašanja, tudi tabela korakov v vprašanju 5 (njeni
koraki so preverjeni v `kviz5`); Preveri se, vprašanje 1 (vrstni red korakov) in vprašanje 4 (katera izbira u je smiselna) ter
pri vprašanju 2 trditev, da ∫ x² cos x dx zahteva dva koraka; da nastavek s parcialnimi ulomki pri stopnji števca ≥ stopnji
imenovalca nikoli ne uspe (dokazano le za (x² + 1)/(x² − 1)); točkovanje maturitetnih nalog.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_4.IntegracijaPerPartesInRacionalnihFunkcij

open Real intervalIntegral

/-- Pomožna taktika za izenačenje odvodov v verigah `HasDerivAt`. -/
local macro "odv" : tactic =>
  `(tactic| first
    | (ring; done) | (norm_num; done) | (norm_num; ring; done) | (simp; ring; done)
    | (field_simp; ring; done) | (field_simp; done)
    | (simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply]; done)
    | (simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply]; ring; done)
    | (simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply]; norm_num; ring; done)
    | (simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply]; field_simp; done)
    | (simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply, Pi.neg_apply]; field_simp; ring; done))

/-- Nedoločeni integral funkcije f na množici I: množica vseh funkcij z odvodom f na I. -/
def nedoloceni (I : Set ℝ) (f : ℝ → ℝ) : Set (ℝ → ℝ) := {F | ∀ x ∈ I, HasDerivAt F (f x) x}

/-- Diferencial funkcije u v točki x pri spremembi dx: vrednost linearnega približka (`fderiv`). -/
noncomputable def dif (u : ℝ → ℝ) (x dx : ℝ) : ℝ := fderiv ℝ u x dx

/-- Primitivne funkcije na odprtem intervalu so natanko F + C.
pomozno -/
theorem druzina_na {I : Set ℝ} (hI : IsOpen I) (hp : IsPreconnected I) {f F : ℝ → ℝ}
    (hF : ∀ x ∈ I, HasDerivAt F (f x) x) (G : ℝ → ℝ) :
    G ∈ nedoloceni I f ↔ ∃ C, ∀ x ∈ I, G x = F x + C := by
  constructor
  · intro hG
    have hd : ∀ x ∈ I, HasDerivAt (fun x => G x - F x) 0 x := fun x hx => by
      have := (hG x hx).sub (hF x hx); rwa [sub_self] at this
    obtain ⟨C, hC⟩ := hI.exists_is_const_of_deriv_eq_zero (f := fun x => G x - F x) hp
      (fun x hx => (hd x hx).differentiableAt.differentiableWithinAt) (fun x hx => (hd x hx).deriv)
    exact ⟨C, fun x hx => by linarith [show G x - F x = C from hC x hx]⟩
  · rintro ⟨C, hC⟩ x hx
    refine ((hF x hx).add_const C).congr_of_eventuallyEq ?_
    filter_upwards [hI.mem_nhds hx] with y hy using hC y hy

/-- Primitivne funkcije na ℝ so natanko F + C.
pomozno -/
theorem druzina {f F : ℝ → ℝ} (hF : ∀ x, HasDerivAt F (f x) x) :
    nedoloceni Set.univ f = Set.range (fun (C : ℝ) (x : ℝ) => F x + C) := by
  ext G
  rw [druzina_na isOpen_univ isPreconnected_univ (fun x _ => hF x) G]
  constructor
  · rintro ⟨C, hC⟩; exact ⟨C, funext fun x => (hC x trivial).symm⟩
  · rintro ⟨C, rfl⟩; exact ⟨C, fun x _ => rfl⟩

/-- Per partes za množice: če je na I f = u v', c · g = u' v in w = u v, je ∫ f dx = w − c ∫ g dx (c ≠ 0).
pomozno -/
theorem pp {I : Set ℝ} (u v u' v' f g w : ℝ → ℝ) (c : ℝ) (hc : c ≠ 0)
    (hu : ∀ x ∈ I, HasDerivAt u (u' x) x) (hv : ∀ x ∈ I, HasDerivAt v (v' x) x)
    (hf : ∀ x ∈ I, f x = u x * v' x) (hg : ∀ x ∈ I, c * g x = u' x * v x) (hw : ∀ x, w x = u x * v x) :
    nedoloceni I f = (fun (G : ℝ → ℝ) (x : ℝ) => w x - c * G x) '' nedoloceni I g := by
  obtain rfl : w = fun x => u x * v x := funext hw
  ext H
  constructor
  · intro hH
    refine ⟨fun x => (u x * v x - H x) / c, fun x hx => ?_, funext fun x => by field_simp; ring⟩
    refine ((((hu x hx).mul (hv x hx)).sub (hH x hx)).div_const c).congr_deriv ?_
    rw [hf x hx, div_eq_iff hc]; linarith [hg x hx]
  · rintro ⟨G, hG, rfl⟩ x hx
    refine (((hu x hx).mul (hv x hx)).sub ((hG x hx).const_mul c)).congr_deriv ?_
    rw [hf x hx]; linarith [hg x hx]

/-- Zapis iste množice z drugače urejenim izrazom. -/
local macro "ista" h:term : tactic =>
  `(tactic| (rw [$h:term]; exact Set.image_congr fun G _ => funext fun x => by ring))

/-- Tabela v razlagi, točka 7: (ln|x − a|)' = 1/(x − a) za x ≠ a.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#d-log-sub
besedilo: »| $\frac{1}{x - a}$ | $\ln\lvert x - a\rvert$ |« -/
theorem d_log_sub (a x : ℝ) (h : x - a ≠ 0) : HasDerivAt (fun x => log |x - a|) (1 / (x - a)) x := by
  have := ((hasDerivAt_id' x).sub_const a).log h
  simp only [log_abs]; exact this

/-- Predpostavka trditve `d_log_sub` se da izpolniti (a = 1, x = 2). -/
example : (2 : ℝ) - 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `d_log_sub` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) - 1 ≠ 0 := by norm_num
  d_log_sub (h := w)

/-- Pomožna: (ln|x + b|)' = 1/(x + b) za x ≠ −b.
pomozno -/
theorem d_log_add (b x : ℝ) (h : x + b ≠ 0) : HasDerivAt (fun x => log |x + b|) (1 / (x + b)) x := by
  have := ((hasDerivAt_id' x).add_const b).log h
  simp only [log_abs]; exact this

/-- Predpostavka trditve `d_log_add` se da izpolniti (b = 1, x = 0). -/
example : (0 : ℝ) + 1 ≠ 0 := by norm_num

/-- Pomožna: (ln|a − x|)' = −1/(a − x) za x ≠ a.
pomozno -/
theorem d_log_rsub (a x : ℝ) (h : a - x ≠ 0) : HasDerivAt (fun x => log |a - x|) (-1 / (a - x)) x := by
  have := ((hasDerivAt_const x a).sub (hasDerivAt_id' x)).log h
  simp only [log_abs]; exact this.congr_deriv (by odv)

/-- Predpostavka trditve `d_log_rsub` se da izpolniti (a = 1, x = 0). -/
example : (1 : ℝ) - 0 ≠ 0 := by norm_num

/-- Pomožna: (ln|a + x|)' = 1/(a + x) za x ≠ −a.
pomozno -/
theorem d_log_radd (a x : ℝ) (h : a + x ≠ 0) : HasDerivAt (fun x => log |a + x|) (1 / (a + x)) x := by
  have := ((hasDerivAt_const x a).add (hasDerivAt_id' x)).log h
  simp only [log_abs]; exact this.congr_deriv (by odv)

/-- Predpostavka trditve `d_log_radd` se da izpolniti (a = 1, x = 0). -/
example : (1 : ℝ) + 0 ≠ 0 := by norm_num

/-- Razlaga, točka 1 (in vrstica `odvod: x^2/2*exp(x)`): (x²/2 · eˣ)' = x eˣ + x²/2 · eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#bliznjica-odvod
besedilo: »$\left(\frac{x^2}{2}\,e^x\right)' = x\,e^x + \frac{x^2}{2}\,e^x$« -/
theorem bliznjica_odvod (x : ℝ) :
    HasDerivAt (fun x => x ^ 2 / 2 * exp x) (x * exp x + x ^ 2 / 2 * exp x) x :=
  (((hasDerivAt_pow 2 x).div_const 2).mul (hasDerivAt_exp x)).congr_deriv (by odv)

/-- Razlaga, točka 1: ∫ x dx in ∫ eˣ dx dasta x²/2 in eˣ, njun produkt x²/2 · eˣ pa ni primitivna funkcija za x eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#produkt-integralov
besedilo: »$\int x\,dx \cdot \int e^x\,dx = \frac{x^2}{2}\,e^x$ (napačno).« -/
theorem produkt_integralov : (∀ x : ℝ, HasDerivAt (fun x => x ^ 2 / 2) x x) ∧ (∀ x, HasDerivAt exp (exp x) x) ∧
    (fun x : ℝ => x ^ 2 / 2 * exp x) ∉ nedoloceni Set.univ (fun x => x * exp x) := by
  refine ⟨fun x => ((hasDerivAt_pow 2 x).div_const 2).congr_deriv (by odv), hasDerivAt_exp, fun h => ?_⟩
  have := (h 1 trivial).unique (bliznjica_odvod 1)
  have he := exp_pos 1
  norm_num at this

/-- Razlaga, točka 1, in »Pogoste napake«: x²/2 · eˣ ni primitivna funkcija za x eˣ
(pri x = 1 je odvod e + e/2, ne e).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#bliznjica-napacna
besedilo: »$\int x\,e^x\,dx \ne \frac{x^2}{2}\,e^x$: odvod desne strani ima člen $\frac{x^2}{2}\,e^x$ preveč.« -/
theorem bliznjica_napacna : ¬ HasDerivAt (fun x => x ^ 2 / 2 * exp x) (1 * exp 1) 1 := by
  intro h
  have := h.unique (bliznjica_odvod 1)
  have he := exp_pos 1
  norm_num at this

/-- Razlaga, točka 2: pravilo za odvod produkta (uv)' = u'v + uv'.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#produkt
besedilo: »$$(u\,v)' = u'\,v + u\,v'$$« -/
theorem produkt (u v : ℝ → ℝ) (u' v' x : ℝ) (hu : HasDerivAt u u' x) (hv : HasDerivAt v v' x) :
    HasDerivAt (fun x => u x * v x) (u' * v x + u x * v') x := hu.mul hv

/-- Predpostavke trditve `produkt` se dajo izpolniti (u = id, v = exp). -/
example : HasDerivAt (fun x : ℝ => x) 1 0 ∧ HasDerivAt exp (exp 0) 0 := ⟨hasDerivAt_id' 0, hasDerivAt_exp 0⟩

/-- Predpostavke trditve `produkt` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : HasDerivAt (fun x : ℝ => x) 1 0 ∧ HasDerivAt exp (exp 0) 0 := ⟨hasDerivAt_id' 0, hasDerivAt_exp 0⟩
  produkt (hu := w.1) (hv := w.2)

/-- Razlaga, točka 2, in ustno vprašanje 1 (nedoločena oblika per partes): če je G primitivna
funkcija za u'v, je uv − G primitivna funkcija za uv', tj. ∫ u v' dx = u v − ∫ u' v dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#per-partes
besedilo: »$\int u\,v'\,dx = u\,v - \int u'\,v\,dx$« -/
theorem per_partes (u v u' v' G : ℝ → ℝ) (x : ℝ) (hu : HasDerivAt u (u' x) x)
    (hv : HasDerivAt v (v' x) x) (hG : HasDerivAt G (u' x * v x) x) :
    HasDerivAt (fun x => u x * v x - G x) (u x * v' x) x :=
  ((hu.mul hv).sub hG).congr_deriv (by odv)

/-- Predpostavke trditve `per_partes` se dajo izpolniti (u = x, v = eˣ, G = eˣ). -/
example : HasDerivAt (fun x : ℝ => x) ((fun _ => (1:ℝ)) 0) 0 ∧ HasDerivAt exp (exp 0) 0 ∧
    HasDerivAt exp ((fun _ => (1:ℝ)) 0 * exp 0) 0 :=
  ⟨hasDerivAt_id' 0, hasDerivAt_exp 0, by simpa using hasDerivAt_exp 0⟩

/-- Predpostavke trditve `per_partes` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : HasDerivAt (fun x : ℝ => x) ((fun _ => (1:ℝ)) 0) 0 ∧ HasDerivAt exp (exp 0) 0 ∧ HasDerivAt exp ((fun _ => (1:ℝ)) 0 * exp 0) 0 :=
    ⟨hasDerivAt_id' 0, hasDerivAt_exp 0, by simpa using hasDerivAt_exp 0⟩
  per_partes (fun x => x) exp (fun _ => 1) exp exp 0 w.1 w.2.1 w.2.2

/-- Razlaga, točka 2: iz (uv)' = u'v + uv' sledi uv = P + Q + C za poljubni primitivni funkciji P za u'v in Q za uv'; ko
drugi integral izrazimo, je ∫ uv' dx množica vseh uv − G, kjer je G iz ∫ u'v dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#per-partes-izpeljava
besedilo: »Integrirajmo obe strani: $u\,v = \int u'\,v\,dx + \int u\,v'\,dx$. Ko drugi integral izrazimo, dobimo formulo **per partes**:« -/
theorem per_partes_izpeljava {u v u' v' : ℝ → ℝ} (hu : ∀ x, HasDerivAt u (u' x) x)
    (hv : ∀ x, HasDerivAt v (v' x) x) :
    (∀ P ∈ nedoloceni Set.univ (fun x => u' x * v x), ∀ Q ∈ nedoloceni Set.univ (fun x => u x * v' x),
      ∃ C, ∀ x, u x * v x = P x + Q x + C) ∧
    nedoloceni Set.univ (fun x => u x * v' x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => u x * v x - G x) '' nedoloceni Set.univ (fun x => u' x * v x) := by
  constructor
  · intro P hP Q hQ
    obtain ⟨C, hC⟩ := (druzina_na (I := Set.univ) isOpen_univ isPreconnected_univ
      (fun x hx => (hP x hx).add (hQ x hx)) (fun x => u x * v x)).1 (fun x _ => (hu x).mul (hv x))
    exact ⟨C, fun x => hC x trivial⟩
  · ista (pp (I := Set.univ) u v u' v' _ (fun x => u' x * v x) (fun x => u x * v x) 1 one_ne_zero (fun x _ => hu x)
      (fun x _ => hv x) (fun _ _ => rfl) (fun _ _ => one_mul _) (fun _ => rfl))

/-- Predpostavke trditve `per_partes_izpeljava` se dajo izpolniti (u = sin, v = eˣ). -/
example := And.intro (per_partes_izpeljava hasDerivAt_sin hasDerivAt_exp).2
  ((per_partes_izpeljava (u := fun x => x) (u' := fun _ => 1) hasDerivAt_id' hasDerivAt_exp).1 exp
    (fun x _ => by simpa using hasDerivAt_exp x) (fun x => x * exp x - exp x)
    (fun x _ => (((hasDerivAt_id' x).mul (hasDerivAt_exp x)).sub (hasDerivAt_exp x)).congr_deriv (by ring)))

/-- Razlaga, točka 2 (določena oblika per partes): za zvezno odvedljivi u, v na [a, b] je
∫ₐᵇ u v' dx = u(b)v(b) − u(a)v(a) − ∫ₐᵇ u' v dx.
pomozno -/
theorem per_partes_dolocen (u v u' v' : ℝ → ℝ) (a b : ℝ) (hu : ∀ x, HasDerivAt u (u' x) x)
    (hv : ∀ x, HasDerivAt v (v' x) x) (hu' : Continuous u') (hv' : Continuous v') :
    ∫ x in a..b, u x * v' x = u b * v b - u a * v a - ∫ x in a..b, u' x * v x :=
  integral_mul_deriv_eq_deriv_mul (fun x _ => hu x) (fun x _ => hv x) (hu'.intervalIntegrable a b)
    (hv'.intervalIntegrable a b)

/-- Predpostavke trditve `per_partes_dolocen` se dajo izpolniti (u = x, v = eˣ). -/
example : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x) ((fun _ => (1:ℝ)) x) x) ∧
    (∀ x : ℝ, HasDerivAt exp (exp x) x) ∧ Continuous (fun _ : ℝ => (1:ℝ)) ∧ Continuous exp :=
  ⟨fun x => hasDerivAt_id' x, hasDerivAt_exp, continuous_const, continuous_exp⟩

/-- Predpostavke trditve `per_partes_dolocen` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (∀ x : ℝ, HasDerivAt (fun x : ℝ => x) ((fun _ => (1:ℝ)) x) x) ∧ (∀ x : ℝ, HasDerivAt exp (exp x) x) ∧ Continuous (fun _ : ℝ => (1:ℝ)) ∧ Continuous exp :=
    ⟨fun x => hasDerivAt_id' x, hasDerivAt_exp, continuous_const, continuous_exp⟩
  per_partes_dolocen (hu := w.1) (hv := w.2.1) (hu' := w.2.2.1) (hv' := w.2.2.2)

/-- Razlaga, točka 3: u = x, v' = eˣ; potem je u' = 1, v = eˣ in ∫ x eˣ dx = x eˣ − ∫ eˣ dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#x-exp-izbira
besedilo: »**3. Prvi integral do konca.** Pri $\int x\,e^x\,dx$ izberemo $u = x$ in $v' = e^x$. Potem je $u' = 1$ in $v = e^x$:« -/
theorem x_exp_izbira : (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧ (∀ x, HasDerivAt exp (exp x) x) ∧
    nedoloceni Set.univ (fun x => x * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => x * exp x - G x) '' nedoloceni Set.univ exp := by
  refine ⟨hasDerivAt_id', hasDerivAt_exp, ?_⟩
  ista (pp (I := Set.univ) (fun x => x) exp (fun _ => 1) exp _ exp (fun x => x * exp x) 1 one_ne_zero
    (fun x _ => hasDerivAt_id' x) (fun x _ => hasDerivAt_exp x) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ => rfl))

/-- Razlaga, točka 3 (in vrstici `integral`/`odvod` za x eˣ, povzetek): ∫ x eˣ dx = x eˣ − eˣ + C
= (x − 1)eˣ + C; preizkus (x eˣ − eˣ)' = eˣ + x eˣ − eˣ = x eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#integral-x-exp
besedilo: »$$\int x\,e^x\,dx = x\,e^x - \int e^x\,dx = x\,e^x - e^x + C$$« -/
theorem integral_x_exp (C x : ℝ) :
    HasDerivAt (fun x => x * exp x - exp x + C) (x * exp x) x ∧ x * exp x - exp x = (x - 1) * exp x := by
  refine ⟨?_, by ring⟩
  have := (((hasDerivAt_id' x).mul (hasDerivAt_exp x)).sub (hasDerivAt_exp x)).add_const C
  exact this.congr_deriv (by odv)

/-- Razlaga, točka 3, preizkus: (x eˣ − eˣ)' = eˣ + x eˣ − eˣ = x eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#x-exp-preizkus
besedilo: »Preizkus: $(x\,e^x - e^x)' = e^x + x\,e^x - e^x = x\,e^x$. Pravilno.« -/
theorem x_exp_preizkus (x : ℝ) : deriv (fun x => x * exp x - exp x) x = exp x + x * exp x - exp x ∧
    exp x + x * exp x - exp x = x * exp x := by
  have h : HasDerivAt (fun x => x * exp x - exp x) (exp x + x * exp x - exp x) x :=
    (((hasDerivAt_id' x).mul (hasDerivAt_exp x)).sub (hasDerivAt_exp x)).congr_deriv (by ring)
  exact ⟨h.deriv, by ring⟩

/-- Povzetek: primitivne funkcije za x eˣ na ℝ so natanko (x − 1)eˣ + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#x-exp-druzina
besedilo: »$$\int x\,e^x\,dx = (x - 1)e^x + C$$« -/
theorem x_exp_druzina : nedoloceni Set.univ (fun x => x * exp x) =
    Set.range (fun (C : ℝ) (x : ℝ) => (x - 1) * exp x + C) :=
  druzina fun x => (((hasDerivAt_id' x).sub_const 1).mul (hasDerivAt_exp x)).congr_deriv (by ring)

/-- Razlaga, točka 4, »Premisli« (obratna izbira u = eˣ, v' = x): če je G primitivna funkcija za
x²/2 · eˣ, je x²/2 · eˣ − G primitivna funkcija za x eˣ (enakost je pravilna, novi integral pa težji).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#obratna-izbira
besedilo: »Dobil bi $v = \frac{x^2}{2}$ in $\int x\,e^x\,dx = \frac{x^2}{2}\,e^x - \int \frac{x^2}{2}\,e^x\,dx$. Enakost je pravilna, a novi integral ima višjo potenco $x$ kot prvotni, zato je težji. Izbira $u$ odloči, ali račun teče proti koncu ali stran od njega.« -/
theorem obratna_izbira (G : ℝ → ℝ) (x : ℝ) (hG : HasDerivAt G (x ^ 2 / 2 * exp x) x) :
    HasDerivAt (fun x => x ^ 2 / 2 * exp x - G x) (x * exp x) x :=
  (((hasDerivAt_pow 2 x).div_const 2 |>.mul (hasDerivAt_exp x)).sub hG).congr_deriv (by odv)

/-- Predpostavka trditve `obratna_izbira` se da izpolniti (G = (x² − 2x + 2)eˣ/2). -/
example (x : ℝ) : HasDerivAt (fun x => (x ^ 2 - 2 * x + 2) * exp x / 2) (x ^ 2 / 2 * exp x) x :=
  ((((hasDerivAt_pow 2 x).sub ((hasDerivAt_id' x).const_mul (2:ℝ))).add_const 2).mul
    (hasDerivAt_exp x) |>.div_const 2).congr_deriv (by odv)

/-- Predpostavke trditve `obratna_izbira` se dajo izpolniti: izrek, uporabljen na primeru. -/
example (x : ℝ) :=
  have w : HasDerivAt (fun x => (x ^ 2 - 2 * x + 2) * exp x / 2) (x ^ 2 / 2 * exp x) x :=
    ((((hasDerivAt_pow 2 x).sub ((hasDerivAt_id' x).const_mul (2:ℝ))).add_const 2).mul
      (hasDerivAt_exp x) |>.div_const 2).congr_deriv (by odv)
  obratna_izbira (hG := w)

/-- Razlaga, točka 5: za x > 0 je ln x = ln x · 1; pri u = ln x, v' = 1 je u' = 1/x, v = x in
∫ ln x dx = x ln x − ∫ x · (1/x) dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#ln-izbira
besedilo: »Zapišemo ga kot $\int \ln x \cdot 1\,dx$ in izberemo $u = \ln x$, $v' = 1$. Potem je $u' = \frac{1}{x}$ in $v = x$« -/
theorem ln_izbira : (∀ x : ℝ, log x = log x * 1) ∧ (∀ x : ℝ, 0 < x → HasDerivAt log (1 / x) x) ∧
    (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧
    nedoloceni (Set.Ioi 0) log =
      (fun (G : ℝ → ℝ) (x : ℝ) => x * log x - G x) '' nedoloceni (Set.Ioi 0) (fun x => x * (1 / x)) := by
  have hl : ∀ x : ℝ, 0 < x → HasDerivAt log (1 / x) x := fun x hx => by
    simpa using hasDerivAt_log hx.ne'
  refine ⟨fun x => (mul_one _).symm, hl, hasDerivAt_id', ?_⟩
  ista (pp (I := Set.Ioi 0) log (fun x => x) (fun x => 1 / x) (fun _ => 1) _ (fun x => x * (1 / x)) (fun x => x * log x) 1
    one_ne_zero hl (fun x _ => hasDerivAt_id' x) (fun x _ => (mul_one _).symm) (fun x _ => by ring)
    (fun x => mul_comm _ _))

/-- Predpostavka trditve `ln_izbira` se da izpolniti (x = 1). -/
example := ln_izbira.2.1 1 one_pos

/-- Razlaga, točka 5, in ustno vprašanje 3 (in vrstici za ln x): za x > 0 je
∫ ln x dx = x ln x − ∫ x · (1/x) dx = x ln x − x + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#integral-ln
besedilo: »$$\int \ln x\,dx = x \ln x - \int x \cdot \frac{1}{x}\,dx = x \ln x - x + C$$« -/
theorem integral_ln (C x : ℝ) (hx : 0 < x) :
    HasDerivAt (fun x => x * log x - x + C) (log x) x ∧ x * (1 / x) = 1 := by
  have hx0 : x ≠ 0 := hx.ne'
  refine ⟨?_, by field_simp⟩
  have := ((((hasDerivAt_id' x).mul (hasDerivAt_log hx.ne'))).sub (hasDerivAt_id' x)).add_const C
  exact this.congr_deriv (by field_simp; ring)

/-- Predpostavka trditve `integral_ln` se da izpolniti (x = 1). -/
example : (0 : ℝ) < 1 := one_pos

/-- Predpostavke trditve `integral_ln` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 1 := one_pos
  integral_ln (hx := w)

/-- Povzetek in ponovitev: primitivne funkcije za ln x na (0, ∞) so natanko x ln x − x + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#ln-druzina
besedilo: »$\int \ln x\,dx = x\ln x - x + C$« -/
theorem ln_druzina (G : ℝ → ℝ) : G ∈ nedoloceni (Set.Ioi 0) log ↔
    ∃ C, ∀ x ∈ Set.Ioi (0:ℝ), G x = x * log x - x + C :=
  druzina_na isOpen_Ioi isPreconnected_Ioi (fun x hx => by simpa using (integral_ln 0 x hx).1) G

/-- Ustno vprašanje 3: u = ln x, v' = 1, u' = 1/x, v = x; ∫ ln x dx = x ln x − ∫ x · (1/x) dx = x ln x − x + C (x > 0).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#ustno3
besedilo: »Izberemo $u = \ln x$ in $v' = 1$, zato je $u' = \frac{1}{x}$ in $v = x$. Po formuli per partes je $\int \ln x\,dx = x\ln x - \int x \cdot \frac{1}{x}\,dx = x\ln x - x + C$.« -/
theorem ustno3 : (∀ x : ℝ, 0 < x → HasDerivAt log (1 / x) x) ∧ (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧
    nedoloceni (Set.Ioi 0) log =
      (fun (G : ℝ → ℝ) (x : ℝ) => x * log x - G x) '' nedoloceni (Set.Ioi 0) (fun x => x * (1 / x)) ∧
    ∀ G : ℝ → ℝ, G ∈ nedoloceni (Set.Ioi 0) log ↔ ∃ C, ∀ x ∈ Set.Ioi (0:ℝ), G x = x * log x - x + C :=
  ⟨ln_izbira.2.1, ln_izbira.2.2.1, ln_izbira.2.2.2, ln_druzina⟩

/-- Predpostavka trditve `ustno3` se da izpolniti (x = 1). -/
example := ustno3.1 1 one_pos

/-- Razlaga, točka 7 (in vrstica `odvod: ln(x^2-1)`): za x² ≠ 1 je (ln|x² − 1|)' = 2x/(x² − 1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#d-ln-x2-1
besedilo: »Odvod desne strani je $\frac{2x}{x^2 - 1}$, ne $\frac{1}{x^2 - 1}$.« -/
theorem d_ln_x2_1 (x : ℝ) (hx : x ^ 2 - 1 ≠ 0) :
    HasDerivAt (fun x => log |x ^ 2 - 1|) (2 * x / (x ^ 2 - 1)) x := by
  have := ((hasDerivAt_pow 2 x).sub_const 1).log hx
  simp only [log_abs]; exact this.congr_deriv (by odv)

/-- Predpostavka trditve `d_ln_x2_1` se da izpolniti (x = 2). -/
example : (2 : ℝ) ^ 2 - 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `d_ln_x2_1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) ^ 2 - 1 ≠ 0 := by norm_num
  d_ln_x2_1 (hx := w)

/-- Razlaga, točka 7, in »Pogoste napake«: ln|x² − 1| ni primitivna funkcija za 1/(x² − 1)
(pri x = 2 je odvod 4/3, ne 1/3).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#ln-imenovalca-napacno
besedilo: »$\int \frac{dx}{x^2 - 1}$ ni $\ln\lvert x^2 - 1\rvert + C$, ker v števcu ni odvoda $2x$.« -/
theorem ln_imenovalca_napacno : ¬ HasDerivAt (fun x => log |x ^ 2 - 1|) (1 / ((2:ℝ) ^ 2 - 1)) 2 := by
  intro h
  have := h.unique (d_ln_x2_1 2 (by norm_num))
  norm_num at this

/-- Razlaga, točka 7: x² − 1 = (x − 1)(x + 1); števili A in B, za kateri je 1/(x² − 1) = A/(x − 1) + B/(x + 1) za vsak
x ≠ ±1, obstajata in sta enolični (A = 1/2, B = −1/2).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#parcialni-ulomki
besedilo: »Imenovalec razcepimo, $x^2 - 1 = (x - 1)(x + 1)$, in iščemo števili $A$ in $B$, da velja« -/
theorem parcialni_ulomki : (∀ x : ℝ, x ^ 2 - 1 = (x - 1) * (x + 1)) ∧
    ∀ A B : ℝ, (∀ x : ℝ, x - 1 ≠ 0 → x + 1 ≠ 0 → 1 / (x ^ 2 - 1) = A / (x - 1) + B / (x + 1)) ↔
      A = 1 / 2 ∧ B = -1 / 2 := by
  refine ⟨fun x => by ring, fun A B => ⟨fun h => ?_, ?_⟩⟩
  · have e0 := h 0 (by norm_num) (by norm_num)
    have e2 := h 2 (by norm_num) (by norm_num)
    norm_num at e0 e2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x h1 h2
    have h : x ^ 2 - 1 ≠ 0 := by
      rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]; exact mul_ne_zero h1 h2
    field_simp; ring

/-- Predpostavke trditve `parcialni_ulomki` se dajo izpolniti (A = 1/2, B = −1/2, x = 2). -/
example := (parcialni_ulomki.2 (1 / 2) (-1 / 2)).2 ⟨rfl, rfl⟩ 2 (by norm_num) (by norm_num)

/-- Razlaga, točka 7: 1 = A(x + 1) + B(x − 1) za vsak x natanko pri A = 1/2, B = −1/2.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#razcep-x2-1-ab
besedilo: »Pomnožimo z $(x - 1)(x + 1)$ in dobimo $1 = A(x + 1) + B(x - 1)$. Pri $x = 1$ ostane $1 = 2A$, torej $A = \frac{1}{2}$. Pri $x = -1$ ostane $1 = -2B$, torej $B = -\frac{1}{2}$.« -/
theorem razcep_x2_1_AB (A B : ℝ) : (∀ x : ℝ, 1 = A * (x + 1) + B * (x - 1)) ↔ A = 1 / 2 ∧ B = -1 / 2 := by
  constructor
  · intro h
    have h1 := h 1
    have h2 := h (-1)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; ring

/-- Razlaga, točka 7 (in vrstica `enako: 1/(x^2-1)`): 1/(x² − 1) = (1/2)/(x − 1) − (1/2)/(x + 1)
za x ≠ ±1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#razcep-x2-1
besedilo: »$$\frac{1}{x^2 - 1} = \frac{A}{x - 1} + \frac{B}{x + 1}$$« -/
theorem razcep_x2_1 (x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 1 ≠ 0) :
    1 / (x ^ 2 - 1) = 1 / 2 / (x - 1) - 1 / 2 / (x + 1) := by
  have h : x ^ 2 - 1 ≠ 0 := by
    rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]; exact mul_ne_zero h1 h2
  field_simp; ring

/-- Predpostavke trditve `razcep_x2_1` se dajo izpolniti (x = 2). -/
example : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `razcep_x2_1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num
  razcep_x2_1 (h1 := w.1) (h2 := w.2)

/-- Razlaga, točka 7 (in vrstica `odvod`): ∫ dx/(x² − 1) = ½ ln|x − 1| − ½ ln|x + 1| + C (x ≠ ±1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#integral-x2-1
besedilo: »$$\int \frac{dx}{x^2 - 1} = \frac{1}{2} \ln\lvert x - 1\rvert - \frac{1}{2} \ln\lvert x + 1\rvert + C$$« -/
theorem integral_x2_1 (C x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 1 ≠ 0) :
    HasDerivAt (fun x => 1 / 2 * log |x - 1| - 1 / 2 * log |x + 1| + C) (1 / (x ^ 2 - 1)) x := by
  rw [razcep_x2_1 x h1 h2]
  exact ((((d_log_sub 1 x h1).const_mul (1 / 2 : ℝ)).sub ((d_log_add 1 x h2).const_mul (1 / 2 : ℝ))).add_const
    C).congr_deriv (by odv)

/-- Predpostavke trditve `integral_x2_1` se dajo izpolniti (x = 2). -/
example : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `integral_x2_1` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num
  integral_x2_1 (h1 := w.1) (h2 := w.2)

/-- Razlaga, točka 7: na vsakem odprtem intervalu I brez 1 in −1 so primitivne funkcije za 1/(x² − 1) natanko
½ ln|x − 1| − ½ ln|x + 1| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#integral-x2-1-interval
besedilo: »Formula velja na vsakem intervalu, ki ne vsebuje $1$ in $-1$.« -/
theorem integral_x2_1_interval {I : Set ℝ} (hI : IsOpen I) (hp : IsPreconnected I) (h1 : (1:ℝ) ∉ I) (h2 : (-1:ℝ) ∉ I)
    (G : ℝ → ℝ) : G ∈ nedoloceni I (fun x => 1 / (x ^ 2 - 1)) ↔
      ∃ C, ∀ x ∈ I, G x = 1 / 2 * log |x - 1| - 1 / 2 * log |x + 1| + C :=
  druzina_na hI hp (F := fun x => 1 / 2 * log |x - 1| - 1 / 2 * log |x + 1|) (fun x hx => by
    simpa using integral_x2_1 0 x (fun e => h1 (by rwa [← sub_eq_zero.1 e]))
      (fun e => h2 (by rwa [← eq_neg_of_add_eq_zero_left e]))) G
/-- Predpostavke trditve `integral_x2_1_interval` se dajo izpolniti (I = (−1, 1)). -/
example := integral_x2_1_interval (I := Set.Ioo (-1) 1) isOpen_Ioo isPreconnected_Ioo (by simp) (by simp)

/-- Razlaga, točka 7, tabela: (k ln|x − a|)' = k/(x − a) in (−ln|a − x|)' = 1/(a − x) za x ≠ a.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#tabela-ulomkov
besedilo: »| $\frac{k}{x - a}$ | $k \ln\lvert x - a\rvert$ | | $\frac{1}{a - x}$ | $-\ln\lvert a - x\rvert$ |« -/
theorem tabela_ulomkov (k a x : ℝ) (h : x - a ≠ 0) :
    HasDerivAt (fun x => k * log |x - a|) (k / (x - a)) x ∧
      HasDerivAt (fun x => -log |a - x|) (1 / (a - x)) x := by
  have h' : a - x ≠ 0 := fun e => h (by linarith)
  exact ⟨((d_log_sub a x h).const_mul k).congr_deriv (by odv),
    (d_log_rsub a x h').neg.congr_deriv (by odv)⟩

/-- Predpostavka trditve `tabela_ulomkov` se da izpolniti (a = 1, x = 2). -/
example : (2 : ℝ) - 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `tabela_ulomkov` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) - 1 ≠ 0 := by norm_num
  tabela_ulomkov (h := w)

/-- Razlaga, točka 7: za t = a − x je dt = −dx, zato je dx/(a − x) = −dt/t; odtod minus v ∫ dx/(a − x) = −ln|a − x| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#minus-zamenjava
besedilo: »Pozor na minus v zadnji vrstici: pride iz nove spremenljivke $t = a - x$, $dt = -dx$.« -/
theorem minus_zamenjava (a x dx : ℝ) (h : a - x ≠ 0) : dif (fun x => a - x) x dx = -dx ∧
    1 / (a - x) * dx = -(1 / (a - x) * dif (fun x => a - x) x dx) ∧
    HasDerivAt (fun x => -log |a - x|) (1 / (a - x)) x := by
  have e : dif (fun x => a - x) x dx = -dx := by
    have hd : HasDerivAt (fun x => a - x) (-1) x := by simpa using (hasDerivAt_id' x).const_sub a
    rw [dif, hd.hasFDerivAt.fderiv]; simp
  exact ⟨e, by rw [e]; ring, (d_log_rsub a x h).neg.congr_deriv (by ring)⟩

/-- Predpostavka trditve `minus_zamenjava` se da izpolniti (a = 1, x = 0). -/
example := minus_zamenjava 1 0 1 (by norm_num)

/-- Povzetek in ponovitev: na vsakem odprtem intervalu brez točke a so primitivne funkcije za k/(x − a) natanko k ln|x − a| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#k-ulomek-druzina
besedilo: »$\int \frac{k}{x - a}\,dx = k\ln\lvert x - a\rvert + C$ na intervalu, ki ne vsebuje $a$« -/
theorem k_ulomek_druzina (k a : ℝ) {I : Set ℝ} (hI : IsOpen I) (hp : IsPreconnected I) (ha : a ∉ I)
    (G : ℝ → ℝ) : G ∈ nedoloceni I (fun x => k / (x - a)) ↔ ∃ C, ∀ x ∈ I, G x = k * log |x - a| + C :=
  druzina_na hI hp (fun x hx => (tabela_ulomkov k a x (fun h => ha (by rwa [← sub_eq_zero.1 h]))).1) G

/-- Predpostavke trditve `k_ulomek_druzina` se dajo izpolniti (k = 2, a = 1, I = (1, 2)). -/
example := k_ulomek_druzina 2 1 (I := Set.Ioo 1 2) isOpen_Ioo isPreconnected_Ioo (by simp) log

/-- Razlaga, točka 8, »Premisli«: nobena izbira A, B ne da A/(x − 1) + B/(x + 1) = (x² + 1)/(x² − 1)
za vse x ≠ ±1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#nastavek-brez-deljenja
besedilo: »Za zelo velike $x$ gre vsota $\frac{A}{x - 1} + \frac{B}{x + 1}$ proti $0$, ulomek $\frac{x^2 + 1}{x^2 - 1}$ pa proti $1$.« -/
theorem nastavek_brez_deljenja : ¬ ∃ A B : ℝ, ∀ x : ℝ, x - 1 ≠ 0 → x + 1 ≠ 0 →
    A / (x - 1) + B / (x + 1) = (x ^ 2 + 1) / (x ^ 2 - 1) := by
  rintro ⟨A, B, h⟩
  have e0 := h 0 (by norm_num) (by norm_num)
  have e2 := h 2 (by norm_num) (by norm_num)
  have e3 := h 3 (by norm_num) (by norm_num)
  norm_num at e0 e2 e3
  linarith

/-- Razlaga, točka 8 (in vrstici `enako`): (x² + 1)/(x² − 1) = 1 + 2/(x² − 1) = 1 + 1/(x − 1) − 1/(x + 1)
za x ≠ ±1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#deljenje
besedilo: »Števec zapišemo kot $(x^2 - 1) + 2$, zato deljenje da $\frac{x^2 + 1}{x^2 - 1} = 1 + \frac{2}{x^2 - 1}$. Razcep ostanka je dvakratnik razcepa iz točke 7: $\frac{2}{x^2 - 1} = \frac{1}{x - 1} - \frac{1}{x + 1}$.« -/
theorem deljenje (x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 1 ≠ 0) :
    (x ^ 2 + 1) / (x ^ 2 - 1) = 1 + 2 / (x ^ 2 - 1) ∧ 2 / (x ^ 2 - 1) = 1 / (x - 1) - 1 / (x + 1) := by
  have h : x ^ 2 - 1 ≠ 0 := by
    rw [show x ^ 2 - 1 = (x - 1) * (x + 1) by ring]; exact mul_ne_zero h1 h2
  constructor <;> field_simp <;> ring

/-- Predpostavke trditve `deljenje` se dajo izpolniti (x = 2). -/
example : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `deljenje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num
  deljenje (h1 := w.1) (h2 := w.2)

/-- Razlaga, točka 8 (in vrstica `odvod: x+ln(x-1)-ln(x+1)`):
∫ (x² + 1)/(x² − 1) dx = x + ln|x − 1| − ln|x + 1| + C za x ≠ ±1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#integral-deljenje
besedilo: »$$\int \frac{x^2 + 1}{x^2 - 1}\,dx = x + \ln\lvert x - 1\rvert - \ln\lvert x + 1\rvert + C$$« -/
theorem integral_deljenje (C x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 1 ≠ 0) :
    HasDerivAt (fun x => x + log |x - 1| - log |x + 1| + C) ((x ^ 2 + 1) / (x ^ 2 - 1)) x := by
  obtain ⟨e1, e2⟩ := deljenje x h1 h2
  rw [e1, e2]
  exact ((((hasDerivAt_id' x).add (d_log_sub 1 x h1)).sub (d_log_add 1 x h2)).add_const C).congr_deriv
    (by odv)

/-- Predpostavke trditve `integral_deljenje` se dajo izpolniti (x = 2). -/
example : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `integral_deljenje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2 : ℝ) - 1 ≠ 0 ∧ (2 : ℝ) + 1 ≠ 0 := by norm_num
  integral_deljenje (h1 := w.1) (h2 := w.2)

/-- Primer 1, korak 1: x sin x = u · v' za u = x, v' = sin x; u' = 1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer1-izbira
besedilo: »Izberemo $u = x$ (z odvajanjem postane $1$) in $v' = \sin x$.« -/
theorem primer1_izbira : (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧
    ∀ x : ℝ, HasDerivAt (fun x => -cos x) (sin x) x :=
  ⟨hasDerivAt_id', fun x => (hasDerivAt_cos x).neg.congr_deriv (by simp)⟩

/-- Primer 1, korak 3: ∫ x sin x dx = −x cos x − ∫ (−cos x) dx = −x cos x + ∫ cos x dx (enakost množic primitivnih funkcij).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer1-vstavimo
besedilo: »Vstavimo: $\int x \sin x\,dx = -x \cos x - \int (-\cos x)\,dx = -x \cos x + \int \cos x\,dx$.« -/
theorem primer1_vstavimo :
    nedoloceni Set.univ (fun x => x * sin x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => -x * cos x - G x) '' nedoloceni Set.univ (fun x => -cos x) ∧
    nedoloceni Set.univ (fun x => x * sin x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => -x * cos x + G x) '' nedoloceni Set.univ cos := by
  constructor
  · ista (pp (I := Set.univ) (fun x => x) (fun x => -cos x) (fun _ => 1) sin _ (fun x => -cos x) (fun x => -x * cos x) 1
      one_ne_zero (fun x _ => hasDerivAt_id' x) (fun x _ => primer1_izbira.2 x) (fun _ _ => rfl) (fun _ _ => rfl)
      (fun x => by ring))
  · ista (pp (I := Set.univ) (fun x => x) (fun x => -cos x) (fun _ => 1) sin _ cos (fun x => -x * cos x) (-1)
      (by norm_num) (fun x _ => hasDerivAt_id' x) (fun x _ => primer1_izbira.2 x) (fun _ _ => rfl)
      (fun x _ => by ring) (fun x => by ring))

/-- Primer 1, korak 4: primitivne funkcije za cos x so natanko sin x + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer1-cos
besedilo: »Zadnji integral je v tabeli: $\int \cos x\,dx = \sin x + C$.« -/
theorem primer1_cos : nedoloceni Set.univ cos = Set.range (fun (C : ℝ) (x : ℝ) => sin x + C) :=
  druzina hasDerivAt_sin

/-- Primer 1 (in vrstici za x sin x): u = x, v = −cos x; ∫ x sin x dx = −x cos x + ∫ cos x dx =
−x cos x + sin x + C; preizkus (−x cos x + sin x)' = −cos x + x sin x + cos x = x sin x.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer1
besedilo: »Preizkus: $(-x \cos x + \sin x)' = -\cos x + x \sin x + \cos x = x \sin x$.« -/
theorem primer1 (C x : ℝ) :
    HasDerivAt (fun x => -x * cos x + sin x + C) (-cos x + x * sin x + cos x) x ∧
      -cos x + x * sin x + cos x = x * sin x := by
  refine ⟨?_, by ring⟩
  exact ((((hasDerivAt_id' x).neg.mul (hasDerivAt_cos x)).add (hasDerivAt_sin x)).add_const C).congr_deriv
    (by odv)

/-- Primer 1, korak 2: (−cos x)' = sin x.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer1-v
besedilo: »$(-\cos x)' = \sin x$« -/
theorem primer1_v (x : ℝ) : HasDerivAt (fun x => -cos x) (sin x) x := by
  exact (hasDerivAt_cos x).neg.congr_deriv (by simp)

/-- Primer 1, odgovor (in povzetek): primitivne funkcije za x sin x so natanko −x cos x + sin x + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer1-odgovor
besedilo: »$\int x \sin x\,dx = -x \cos x + \sin x + C$« -/
theorem primer1_odgovor : nedoloceni Set.univ (fun x => x * sin x) =
    Set.range (fun (C : ℝ) (x : ℝ) => -x * cos x + sin x + C) :=
  druzina fun x => by have h := primer1 0 x; simpa [h.2] using h.1

/-- Pazi na: (−cos x)' = sin x, zato je ∫ u sin x dx = −u cos x − ∫ u'(−cos x) dx = −u cos x + ∫ u' cos x dx, minus pa velja za
vsak člen v oklepaju.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#minus-pred-integralom
besedilo: »Pri $v' = \sin x$ je $v = -\cos x$; minus pred novim integralom velja za cel oklepaj.« -/
theorem minus_pred_integralom : (∀ x : ℝ, HasDerivAt (fun x => -cos x) (sin x) x) ∧
    (∀ u u' : ℝ → ℝ, (∀ x, HasDerivAt u (u' x) x) → nedoloceni Set.univ (fun x => u x * sin x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => -u x * cos x + G x) '' nedoloceni Set.univ (fun x => u' x * cos x)) ∧
    ∀ a b c : ℝ, a - (b + c) = a - b - c := by
  refine ⟨primer1_izbira.2, fun u u' hu => ?_, fun a b c => by ring⟩
  ista (pp (I := Set.univ) u (fun x => -cos x) u' sin _ (fun x => u' x * cos x) (fun x => -u x * cos x) (-1)
      (by norm_num) (fun x _ => hu x) (fun x _ => primer1_izbira.2 x) (fun _ _ => rfl)
      (fun x _ => by ring) (fun x => by ring))

/-- Predpostavka trditve `minus_pred_integralom` se da izpolniti (u = eˣ). -/
example := minus_pred_integralom.2.1 exp exp hasDerivAt_exp

/-- Primer 2, korak 2: x² + x − 2 = (x − 1)(x + 2); preizkus 1 + 1 − 2 = 0 in 4 − 2 − 2 = 0.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2-razcep
besedilo: »Razcep imenovalca: $x^2 + x - 2 = (x - 1)(x + 2)$, ker sta ničli $1$ in $-2$ (preizkus: $1 + 1 - 2 = 0$ in $4 - 2 - 2 = 0$).« -/
theorem primer2_razcep (x : ℝ) : x ^ 2 + x - 2 = (x - 1) * (x + 2) ∧ (1:ℝ) + 1 - 2 = 0 ∧
    (4:ℝ) - 2 - 2 = 0 := ⟨by ring, by norm_num, by norm_num⟩

/-- Primer 2, formula: nastavek velja za vse x ≠ 1, −2 natanko pri A = 2, B = −1; na odprtem intervalu brez točke a so primitivne
funkcije za k/(x − a) natanko k ln|x − a| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2-formula
besedilo: »$\frac{x + 5}{(x - 1)(x + 2)} = \frac{A}{x - 1} + \frac{B}{x + 2}$, nato $\int \frac{k}{x - a}\,dx = k \ln\lvert x - a\rvert + C$« -/
theorem primer2_formula :
    (∀ A B : ℝ, (∀ x : ℝ, x - 1 ≠ 0 → x + 2 ≠ 0 →
      (x + 5) / ((x - 1) * (x + 2)) = A / (x - 1) + B / (x + 2)) ↔ A = 2 ∧ B = -1) ∧
    ∀ k a : ℝ, ∀ I : Set ℝ, IsOpen I → IsPreconnected I → a ∉ I → ∀ G : ℝ → ℝ,
      G ∈ nedoloceni I (fun x => k / (x - a)) ↔ ∃ C, ∀ x ∈ I, G x = k * log |x - a| + C := by
  refine ⟨fun A B => ⟨fun h => ?_, ?_⟩, fun k a I hI hp ha G => k_ulomek_druzina k a hI hp ha G⟩
  · have e0 := h 0 (by norm_num) (by norm_num)
    have e2 := h 2 (by norm_num) (by norm_num)
    norm_num at e0 e2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x h1 h2; field_simp; ring

/-- Predpostavke trditve `primer2_formula` se dajo izpolniti (k = 2, a = 1, I = (1, 2)). -/
example := primer2_formula.2 2 1 (Set.Ioo 1 2) isOpen_Ioo isPreconnected_Ioo (by simp) log

/-- Primer 2, korak 3: za x ≠ 1, −2 je nastavek enakovreden enačbi x + 5 = A(x + 2) + B(x − 1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2-mnozenje
besedilo: »Pomnožimo nastavek z imenovalcem: $x + 5 = A(x + 2) + B(x - 1)$.« -/
theorem primer2_mnozenje (A B x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 2 ≠ 0) :
    (x + 5) / ((x - 1) * (x + 2)) = A / (x - 1) + B / (x + 2) ↔ x + 5 = A * (x + 2) + B * (x - 1) := by
  rw [div_add_div _ _ h1 h2, div_left_inj₀ (mul_ne_zero h1 h2)]
  constructor <;> intro h <;> linarith

/-- Predpostavke trditve `primer2_mnozenje` se dajo izpolniti (x = 3). -/
example := primer2_mnozenje 2 (-1) 3 (by norm_num) (by norm_num)

/-- Primer 2, koraka 3–4: x + 5 = A(x + 2) + B(x − 1) za vsak x natanko pri A = 2, B = −1
(pri x = 1: 6 = 3A, pri x = −2: 3 = −3B).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2-ab
besedilo: »Pri $x = 1$: $6 = 3A$, torej $A = 2$. Pri $x = -2$: $3 = -3B$, torej $B = -1$.« -/
theorem primer2_AB (A B : ℝ) : (∀ x : ℝ, x + 5 = A * (x + 2) + B * (x - 1)) ↔ A = 2 ∧ B = -1 := by
  constructor
  · intro h
    have h1 := h 1
    have h2 := h (-2)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; ring

/-- Primer 2 (in vrstica `enako`): (x + 5)/(x² + x − 2) = 2/(x − 1) − 1/(x + 2) za x ≠ 1, −2; korak 6:
2(x + 2) − (x − 1) = x + 5.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2-ulomki
besedilo: »Preizkus: odvod je $\frac{2}{x - 1} - \frac{1}{x + 2}$; na skupnem imenovalcu je števec $2(x + 2) - (x - 1) = x + 5$.« -/
theorem primer2_ulomki (x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 2 ≠ 0) :
    (x + 5) / (x ^ 2 + x - 2) = 2 / (x - 1) - 1 / (x + 2) ∧ 2 * (x + 2) - (x - 1) = x + 5 := by
  have h : x ^ 2 + x - 2 ≠ 0 := by
    rw [(primer2_razcep x).1]; exact mul_ne_zero h1 h2
  constructor
  · rw [(primer2_razcep x).1]; field_simp; ring
  · ring

/-- Predpostavke trditve `primer2_ulomki` se dajo izpolniti (x = 3). -/
example : (3 : ℝ) - 1 ≠ 0 ∧ (3 : ℝ) + 2 ≠ 0 := by norm_num

/-- Predpostavke trditve `primer2_ulomki` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (3 : ℝ) - 1 ≠ 0 ∧ (3 : ℝ) + 2 ≠ 0 := by norm_num
  primer2_ulomki (h1 := w.1) (h2 := w.2)

/-- Primer 2, odgovor (in vrstica `odvod`): ∫ (x + 5)/(x² + x − 2) dx = 2 ln|x − 1| − ln|x + 2| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2
besedilo: »Odgovor: $\int \frac{x + 5}{x^2 + x - 2}\,dx = 2\ln\lvert x - 1\rvert - \ln\lvert x + 2\rvert + C$.« -/
theorem primer2 (C x : ℝ) (h1 : x - 1 ≠ 0) (h2 : x + 2 ≠ 0) :
    HasDerivAt (fun x => 2 * log |x - 1| - log |x + 2| + C) ((x + 5) / (x ^ 2 + x - 2)) x := by
  rw [(primer2_ulomki x h1 h2).1]
  exact ((((d_log_sub 1 x h1).const_mul (2:ℝ)).sub (d_log_add 2 x h2)).add_const C).congr_deriv
    (by odv)

/-- Predpostavke trditve `primer2` se dajo izpolniti (x = 3). -/
example : (3 : ℝ) - 1 ≠ 0 ∧ (3 : ℝ) + 2 ≠ 0 := by norm_num

/-- Predpostavke trditve `primer2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (3 : ℝ) - 1 ≠ 0 ∧ (3 : ℝ) + 2 ≠ 0 := by norm_num
  primer2 (h1 := w.1) (h2 := w.2)

/-- Primer 2, korak 5: 2 ln|x − 1| je primitivna funkcija za 2/(x − 1), ln|x + 2| za 1/(x + 2); na odprtem intervalu brez 1 in −2 so
primitivne funkcije razlike natanko 2 ln|x − 1| − ln|x + 2| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer2-po-clenih
besedilo: »Integriramo po členih: $\int \frac{2}{x - 1}\,dx - \int \frac{1}{x + 2}\,dx = 2\ln\lvert x - 1\rvert - \ln\lvert x + 2\rvert + C$.« -/
theorem primer2_po_clenih {I : Set ℝ} (hI : IsOpen I) (hp : IsPreconnected I) (h1 : (1:ℝ) ∉ I) (h2 : (-2:ℝ) ∉ I) :
    (fun x => 2 * log |x - 1|) ∈ nedoloceni I (fun x => 2 / (x - 1)) ∧
    (fun x => log |x + 2|) ∈ nedoloceni I (fun x => 1 / (x + 2)) ∧
    ∀ G : ℝ → ℝ, G ∈ nedoloceni I (fun x => 2 / (x - 1) - 1 / (x + 2)) ↔
      ∃ C, ∀ x ∈ I, G x = 2 * log |x - 1| - log |x + 2| + C := by
  have a : ∀ x ∈ I, HasDerivAt (fun x => 2 * log |x - 1|) (2 / (x - 1)) x := fun x hx =>
    (tabela_ulomkov 2 1 x (fun h => h1 (by rwa [← sub_eq_zero.1 h]))).1
  have b : ∀ x ∈ I, HasDerivAt (fun x => log |x + 2|) (1 / (x + 2)) x := fun x hx =>
    d_log_add 2 x (fun h => h2 (by rwa [← eq_neg_of_add_eq_zero_left h]))
  exact ⟨a, b, druzina_na hI hp fun x hx => (a x hx).sub (b x hx)⟩

/-- Predpostavke trditve `primer2_po_clenih` se dajo izpolniti (I = (1, 2)). -/
example := primer2_po_clenih (I := Set.Ioo 1 2) isOpen_Ioo isPreconnected_Ioo (by simp) (by norm_num)

/-- Primer 3, korak 1: 1 − s² = (1 − s)(1 + s).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-imenovalec
besedilo: »Imenovalec: $1 - s^2 = (1 - s)(1 + s)$.« -/
theorem primer3_imenovalec (s : ℝ) : 1 - s ^ 2 = (1 - s) * (1 + s) := by ring

/-- Primer 3, korak 2: za s ≠ ±1 je nastavek enakovreden enačbi 1 = A(1 + s) + B(1 − s); pri s = 1 ta da A = 1/2, pri s = −1 B = 1/2.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-nastavek
besedilo: »Nastavek pomnožimo z imenovalcem: $1 = A(1 + s) + B(1 - s)$. Pri $s = 1$: $A = \frac{1}{2}$; pri $s = -1$: $B = \frac{1}{2}$.« -/
theorem primer3_nastavek (A B : ℝ) :
    (∀ s : ℝ, 1 - s ≠ 0 → 1 + s ≠ 0 →
      (1 / (1 - s ^ 2) = A / (1 - s) + B / (1 + s) ↔ 1 = A * (1 + s) + B * (1 - s))) ∧
    (1 = A * (1 + 1) + B * (1 - 1) ↔ A = 1 / 2) ∧ (1 = A * (1 + -1) + B * (1 - -1) ↔ B = 1 / 2) := by
  refine ⟨fun s h1 h2 => ?_, ?_, ?_⟩
  · rw [primer3_imenovalec, div_add_div _ _ h1 h2, div_left_inj₀ (mul_ne_zero h1 h2)]
    constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

/-- Predpostavke trditve `primer3_nastavek` se dajo izpolniti (s = 0). -/
example := (primer3_nastavek (1 / 2) (1 / 2)).1 0 (by norm_num) (by norm_num)

/-- Primer 3, formula: razcep 1/(1 − s²) = A/(1 − s) + B/(1 + s) velja za vse s ≠ ±1 natanko pri A = B = 1/2; na odprtem intervalu brez 1 so
primitivne funkcije za 1/(1 − s) natanko −ln|1 − s| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-formula
besedilo: »$\frac{1}{1 - s^2} = \frac{A}{1 - s} + \frac{B}{1 + s}$; $\int \frac{ds}{1 - s} = -\ln\lvert 1 - s\rvert + C$« -/
theorem primer3_formula :
    (∀ A B : ℝ, (∀ s : ℝ, 1 - s ≠ 0 → 1 + s ≠ 0 → 1 / (1 - s ^ 2) = A / (1 - s) + B / (1 + s)) ↔
      A = 1 / 2 ∧ B = 1 / 2) ∧
    ∀ I : Set ℝ, IsOpen I → IsPreconnected I → (1:ℝ) ∉ I → ∀ G : ℝ → ℝ,
      G ∈ nedoloceni I (fun s => 1 / (1 - s)) ↔ ∃ C, ∀ s ∈ I, G s = -log |1 - s| + C := by
  refine ⟨fun A B => ⟨fun h => ?_, ?_⟩, fun I hI hp h1 G => druzina_na hI hp (fun s hs =>
    (d_log_rsub 1 s (fun h => h1 (by rwa [sub_eq_zero.1 h]))).neg.congr_deriv (by ring)) G⟩
  · have e0 := h 0 (by norm_num) (by norm_num)
    have e2 := h 2 (by norm_num) (by norm_num)
    norm_num at e0 e2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ s h1 h2
    exact ((primer3_nastavek _ _).1 s h1 h2).2 (by ring)

/-- Predpostavke trditve `primer3_formula` se dajo izpolniti (I = (−1, 1)). -/
example := primer3_formula.2 (Set.Ioo (-1) 1) isOpen_Ioo isPreconnected_Ioo (by simp) log

/-- Primer 3, koraka 1–2 (in vrstica `enako: 1/(1-s^2)`): 1 − s² = (1 − s)(1 + s); 1 = A(1 + s) + B(1 − s)
za vsak s natanko pri A = B = 1/2; 1/(1 − s²) = (1/2)/(1 − s) + (1/2)/(1 + s) za s ≠ ±1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-razcep
besedilo: »Imenovalec: $1 - s^2 = (1 - s)(1 + s)$. 2. Nastavek pomnožimo z imenovalcem: $1 = A(1 + s) + B(1 - s)$. Pri $s = 1$: $A = \frac{1}{2}$; pri $s = -1$: $B = \frac{1}{2}$.« -/
theorem primer3_razcep (A B : ℝ) :
    ((∀ s : ℝ, 1 = A * (1 + s) + B * (1 - s)) ↔ A = 1 / 2 ∧ B = 1 / 2) ∧
      ∀ s : ℝ, 1 - s ≠ 0 → 1 + s ≠ 0 → 1 - s ^ 2 = (1 - s) * (1 + s) ∧
        1 / (1 - s ^ 2) = 1 / 2 / (1 - s) + 1 / 2 / (1 + s) := by
  refine ⟨⟨fun h => ?_, ?_⟩, fun s h1 h2 => ⟨by ring, ?_⟩⟩
  · have h1 := h 1
    have h2 := h (-1)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ s; ring
  · have h : 1 - s ^ 2 ≠ 0 := by
      rw [show 1 - s ^ 2 = (1 - s) * (1 + s) by ring]; exact mul_ne_zero h1 h2
    field_simp; ring

/-- Primer 3, korak 3: −½ ln|1 − s| + ½ ln|1 + s| = ½ ln|(1 + s)/(1 − s)| za s ≠ ±1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-zdruzi
besedilo: »Integriramo, pozorno pri minusu: $F(s) = -\frac{1}{2}\ln\lvert 1 - s\rvert + \frac{1}{2}\ln\lvert 1 + s\rvert + C$, kar združimo v $F(s) = \frac{1}{2}\ln\left\lvert\frac{1 + s}{1 - s}\right\rvert + C$.« -/
theorem primer3_zdruzi (s : ℝ) (h1 : 1 - s ≠ 0) (h2 : 1 + s ≠ 0) :
    -(1 / 2) * log |1 - s| + 1 / 2 * log |1 + s| = 1 / 2 * log |(1 + s) / (1 - s)| := by
  rw [abs_div, log_div (abs_ne_zero.mpr h2) (abs_ne_zero.mpr h1)]; ring

/-- Predpostavke trditve `primer3_zdruzi` se dajo izpolniti (s = 0). -/
example : (1 : ℝ) - 0 ≠ 0 ∧ (1 : ℝ) + 0 ≠ 0 := by norm_num

/-- Predpostavke trditve `primer3_zdruzi` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) - 0 ≠ 0 ∧ (1 : ℝ) + 0 ≠ 0 := by norm_num
  primer3_zdruzi (h1 := w.1) (h2 := w.2)

/-- Primer 3, korak 3 (in vrstica `odvod: (1/2)*ln((1+s)/(1-s))`): F(s) = ½ ln|(1 + s)/(1 − s)| + C
je primitivna funkcija za 1/(1 − s²) (s ≠ ±1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-f
besedilo: »$F(s) = \frac{1}{2}\ln\left\lvert\frac{1 + s}{1 - s}\right\rvert + C$« -/
theorem primer3_F (C s : ℝ) (h1 : 1 - s ≠ 0) (h2 : 1 + s ≠ 0) :
    HasDerivAt (fun s => 1 / 2 * log |(1 + s) / (1 - s)| + C) (1 / (1 - s ^ 2)) s := by
  have hd : HasDerivAt (fun s => -(1 / 2) * log |1 - s| + 1 / 2 * log |1 + s| + C) (1 / (1 - s ^ 2)) s := by
    rw [((primer3_razcep (1 / 2) (1 / 2)).2 s h1 h2).2]
    exact ((((d_log_rsub 1 s h1).const_mul (-(1 / 2) : ℝ)).add ((d_log_radd 1 s h2).const_mul (1 / 2 : ℝ))).add_const
      C).congr_deriv (by odv)
  have hev : (fun s => 1 / 2 * log |(1 + s) / (1 - s)| + C) =ᶠ[nhds s]
      (fun s => -(1 / 2) * log |1 - s| + 1 / 2 * log |1 + s| + C) := by
    have o1 : ∀ᶠ t in nhds s, 1 - t ≠ 0 :=
      (continuous_const.sub continuous_id).continuousAt.eventually_ne h1
    have o2 : ∀ᶠ t in nhds s, 1 + t ≠ 0 :=
      (continuous_const.add continuous_id).continuousAt.eventually_ne h2
    filter_upwards [o1, o2] with t t1 t2
    rw [primer3_zdruzi t t1 t2]
  exact hd.congr_of_eventuallyEq hev

/-- Predpostavke trditve `primer3_F` se dajo izpolniti (s = 0). -/
example : (1 : ℝ) - 0 ≠ 0 ∧ (1 : ℝ) + 0 ≠ 0 := by norm_num

/-- Primer 3, korak 4: F(0) = ½ ln 1 + C = C, zato iz F(0) = 0 sledi C = 0.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-c
besedilo: »Pogoj $F(0) = 0$: $\frac{1}{2}\ln 1 + C = C$, torej $C = 0$.« -/
theorem primer3_C (C : ℝ) : 1 / 2 * log |(1 + 0) / (1 - 0)| + C = 0 ↔ C = 0 := by
  simp

/-- Enoličnost (uporabljeno pri primeru 3 in maturi 2 d)): če imata f in F na odprtem intervalu U isti
odvod in se ujemata v točki a ∈ U, sta na U enaki.
pomozno -/
theorem enolicnost_na {U : Set ℝ} (hU : IsOpen U) (hpc : IsPreconnected U) (f F g : ℝ → ℝ) (a : ℝ)
    (ha : a ∈ U) (hf : ∀ x ∈ U, HasDerivAt f (g x) x) (hF : ∀ x ∈ U, HasDerivAt F (g x) x)
    (h : f a = F a) : ∀ x ∈ U, f x = F x := by
  have hd : ∀ x ∈ U, HasDerivAt (fun x => f x - F x) 0 x := fun x hx => by
    have := (hf x hx).sub (hF x hx); rwa [sub_self] at this
  obtain ⟨C, hC⟩ := hU.exists_is_const_of_deriv_eq_zero (f := fun x => f x - F x) hpc
    (fun x hx => (hd x hx).differentiableAt.differentiableWithinAt) (fun x hx => (hd x hx).deriv)
  intro x hx
  have h1 : f x - F x = C := hC x hx
  have h2 : f a - F a = C := hC a ha
  linarith

/-- Predpostavke trditve `enolicnost_na` se dajo izpolniti (U = (0, 1), f = F = x, a = 1/2). -/
example : IsOpen (Set.Ioo (0:ℝ) 1) ∧ IsPreconnected (Set.Ioo (0:ℝ) 1) ∧ (1 / 2 : ℝ) ∈ Set.Ioo 0 1 ∧
    ∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt (fun x : ℝ => x) 1 x :=
  ⟨isOpen_Ioo, isPreconnected_Ioo, by norm_num, fun x _ => hasDerivAt_id' x⟩

/-- Primer 3, korak 4: vsaka funkcija F z F'(s) = 1/(1 − s²) na (−1, 1) in F(0) = 0 je tam
F(s) = ½ ln|(1 + s)/(1 − s)|.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-enolicno
besedilo: »kar združimo v $F(s) = \frac{1}{2}\ln\left\lvert\frac{1 + s}{1 - s}\right\rvert + C$. 4. Pogoj $F(0) = 0$: $\frac{1}{2}\ln 1 + C = C$, torej $C = 0$.« -/
theorem primer3_enolicno (F : ℝ → ℝ) (hF : ∀ s ∈ Set.Ioo (-1:ℝ) 1, HasDerivAt F (1 / (1 - s ^ 2)) s)
    (h0 : F 0 = 0) : ∀ s ∈ Set.Ioo (-1:ℝ) 1, F s = 1 / 2 * log |(1 + s) / (1 - s)| := by
  have h := enolicnost_na isOpen_Ioo isPreconnected_Ioo F
    (fun s => 1 / 2 * log |(1 + s) / (1 - s)| + 0) _ 0 (by norm_num) hF
    (fun s hs => primer3_F 0 s (by linarith [hs.2]) (by linarith [hs.1]))
    (by rw [h0]; simp)
  intro s hs; rw [h s hs, add_zero]

/-- Predpostavke trditve `primer3_enolicno` se dajo izpolniti (F iz rešitve). -/
example : (∀ s ∈ Set.Ioo (-1:ℝ) 1,
      HasDerivAt (fun s => 1 / 2 * log |(1 + s) / (1 - s)| + 0) (1 / (1 - s ^ 2)) s) ∧
    (1 / 2 * log |(1 + 0) / (1 - 0)| + 0 : ℝ) = 0 :=
  ⟨fun s hs => primer3_F 0 s (by linarith [hs.2]) (by linarith [hs.1]), by simp⟩

/-- Predpostavke trditve `primer3_enolicno` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (∀ s ∈ Set.Ioo (-1:ℝ) 1, HasDerivAt (fun s => 1 / 2 * log |(1 + s) / (1 - s)| + 0) (1 / (1 - s ^ 2)) s) ∧ (1 / 2 * log |(1 + 0) / (1 - 0)| + 0 : ℝ) = 0 :=
    ⟨fun s hs => primer3_F 0 s (by linarith [hs.2]) (by linarith [hs.1]), by simp⟩
  primer3_enolicno (hF := w.1) (h0 := w.2)

/-- Ozke meje za sin 46° iz 46° = 45° + 1°.
pomozno -/
theorem sin46_meje : 0.71933 < sin (46 * π / 180) ∧ sin (46 * π / 180) < 0.71935 := by
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  have hs1 : (1.414213:ℝ) < √2 := by rw [lt_sqrt (by norm_num)]; norm_num
  have hs2 : √2 < (1.414214:ℝ) := by rw [sqrt_lt' (by norm_num)]; norm_num
  have e : sin (46 * π / 180) = √2 / 2 * (cos (π / 180) + sin (π / 180)) := by
    rw [show 46 * π / 180 = π / 4 + π / 180 by ring, sin_add, sin_pi_div_four, cos_pi_div_four]; ring
  have d1 : (0.0174532:ℝ) < π / 180 := by linarith
  have d2 : π / 180 < (0.0174533:ℝ) := by linarith
  have hd : |π / 180| ≤ 1 := by rw [abs_le]; constructor <;> linarith
  have hc := abs_le.1 (cos_bound hd)
  have hs := abs_le.1 (sin_bound hd)
  have habs : |π / 180| = π / 180 := abs_of_pos (by linarith)
  rw [habs] at hc hs
  generalize π / 180 = d at *
  have q1 : (0.0174532:ℝ) ^ 2 < d ^ 2 := by gcongr
  have q2 : d ^ 2 < (0.0174533:ℝ) ^ 2 := by gcongr
  have q3 : d ^ 3 < (0.0174533:ℝ) ^ 3 := by gcongr
  have q3' : 0 < d ^ 3 := by have : 0 < d := by linarith
                             positivity
  have q4 : d ^ 4 < (0.0174533:ℝ) ^ 4 := by gcongr
  have q5 : d ^ 5 < (0.0174533:ℝ) ^ 5 := by gcongr
  norm_num at q1 q2 q3 q4 q5
  have t1 : (1.0172999:ℝ) < cos d + sin d := by linarith [hc.1, hs.1]
  have t2 : cos d + sin d < (1.017302:ℝ) := by linarith [hc.2, hs.2]
  rw [e]
  constructor <;> nlinarith

/-- Primer 3, korak 5: sin 46° ≈ 0,7193 in (1 + sin 46°)/(1 − sin 46°) ≈ 6,126.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-sin46
besedilo: »Vstavimo $s = \sin 46^\circ \approx 0{,}7193$; ulomek je $\frac{1 + \sin 46^\circ}{1 - \sin 46^\circ} \approx 6{,}126$.« -/
theorem primer3_sin46 : |sin (46 * π / 180) - 0.7193| < 0.00005 ∧
    |(1 + sin (46 * π / 180)) / (1 - sin (46 * π / 180)) - 6.126| < 0.0005 := by
  obtain ⟨h1, h2⟩ := sin46_meje
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  have h : 0 < 1 - sin (46 * π / 180) := by linarith
  rw [abs_lt]
  constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ h]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ h]; linarith

/-- Primer 3, korak 6: 10 · ½ ln 6,126 ≈ 9,06 in tudi natančna vrednost y = 10 · F(sin 46°) = 10 · ½ ln((1 + sin 46°)/(1 − sin 46°))
se zaokroži na 9,06.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-karta
besedilo: »Na karti: $y = 10\,\mathrm{cm} \cdot \frac{1}{2}\ln 6{,}126 \approx 9{,}06\,\mathrm{cm}$.« -/
theorem primer3_karta : |10 * (1 / 2 * log 6.126) - 9.06| < 0.005 ∧
    |10 * (1 / 2 * log |(1 + sin (46 * π / 180)) / (1 - sin (46 * π / 180))|) - 9.06| < 0.005 := by
  have key : ∀ q : ℝ, 6.1255 < q → q < 6.1265 → |10 * (1 / 2 * log q) - 9.06| < 0.005 := by
    intro q h1 h2
    have e1 := exp_one_gt_d9
    have e2 := exp_one_lt_d9
    have a : exp 1.811 < (6.1255:ℝ) := by
      have b := exp_bound' (x := (0.20275:ℝ)) (by norm_num) (by norm_num) (n := 5) (by norm_num)
      norm_num [Finset.sum_range_succ, Nat.factorial] at b
      have b' : exp (0.20275:ℝ) < 1.22477 := by norm_num; linarith
      rw [show (1.811:ℝ) = 1 + ((4:ℕ):ℝ) * 0.20275 by norm_num, exp_add, exp_nat_mul]
      calc exp 1 * exp 0.20275 ^ 4 < 2.7182818286 * 1.22477 ^ 4 := by gcongr
        _ < 6.1255 := by norm_num
    have c : (6.1265:ℝ) < exp 1.813 := by
      have b := sum_le_exp_of_nonneg (x := (0.20325:ℝ)) (by norm_num) 5
      norm_num [Finset.sum_range_succ, Nat.factorial] at b
      have b' : (1.22537:ℝ) < exp (0.20325:ℝ) := by norm_num; linarith
      rw [show (1.813:ℝ) = 1 + ((4:ℕ):ℝ) * 0.20325 by norm_num, exp_add, exp_nat_mul]
      calc (6.1265:ℝ) < 2.7182818283 * 1.22537 ^ 4 := by norm_num
        _ < exp 1 * exp 0.20325 ^ 4 := by gcongr
    have l1 : (1.811:ℝ) < log q := by rw [lt_log_iff_exp_lt (by linarith)]; linarith
    have l2 : log q < (1.813:ℝ) := by rw [log_lt_iff_lt_exp (by linarith)]; linarith
    rw [abs_lt]; constructor <;> linarith
  have h := abs_lt.1 primer3_sin46.2
  refine ⟨key _ (by norm_num) (by norm_num), ?_⟩
  have hp : 0 < (1 + sin (46 * π / 180)) / (1 - sin (46 * π / 180)) := by linarith [h.1]
  rw [abs_of_pos hp]
  exact key _ (by linarith [h.1]) (by linarith [h.2])

/-- Primer 3, korak 7 (in vrstica `vrednost: 10*46*pi/180`): 46° = 46π/180 ≈ 0,8029 rad, lok
10 · 46π/180 ≈ 8,03 cm.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer3-lok
besedilo: »Na globusu: $46^\circ = \frac{46\pi}{180} \approx 0{,}8029$, lok $= 10\,\mathrm{cm} \cdot 0{,}8029 \approx 8{,}03\,\mathrm{cm}$.« -/
theorem primer3_lok : |46 * π / 180 - 0.8029| < 0.00005 ∧ |10 * (46 * π / 180) - 8.03| < 0.005 := by
  have p1 := pi_gt_d6
  have p2 := pi_lt_d6
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

/-- Primer 4, korak 1: za u = x², v' = eˣ je u' = 2x in v = eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer4-izbira
besedilo: »Izberemo $u = x^2$, $v' = e^x$, torej $u' = 2x$ in $v = e^x$.« -/
theorem primer4_izbira (x : ℝ) : HasDerivAt (fun x => x ^ 2) (2 * x) x ∧ HasDerivAt exp (exp x) x :=
  ⟨by simpa using hasDerivAt_pow 2 x, hasDerivAt_exp x⟩

/-- Primer 4, korak 2: ∫ x² eˣ dx = x² eˣ − ∫ 2x eˣ dx = x² eˣ − 2 ∫ x eˣ dx (enakost množic primitivnih funkcij).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer4-prvi-korak
besedilo: »$\int x^2\,e^x\,dx = x^2\,e^x - \int 2x\,e^x\,dx = x^2\,e^x - 2\int x\,e^x\,dx$.« -/
theorem primer4_prvi_korak :
    nedoloceni Set.univ (fun x => x ^ 2 * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => x ^ 2 * exp x - G x) '' nedoloceni Set.univ (fun x => 2 * x * exp x) ∧
    nedoloceni Set.univ (fun x => x ^ 2 * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => x ^ 2 * exp x - 2 * G x) '' nedoloceni Set.univ (fun x => x * exp x) := by
  constructor
  · ista (pp (I := Set.univ) (fun x => x ^ 2) exp (fun x => 2 * x) exp _ (fun x => 2 * x * exp x) (fun x => x ^ 2 * exp x) 1
      one_ne_zero (fun x _ => (primer4_izbira x).1) (fun x _ => hasDerivAt_exp x) (fun _ _ => rfl)
      (fun x _ => by ring) (fun _ => rfl))
  · exact pp (I := Set.univ) (fun x => x ^ 2) exp (fun x => 2 * x) exp _ (fun x => x * exp x) (fun x => x ^ 2 * exp x) 2
      two_ne_zero (fun x _ => (primer4_izbira x).1) (fun x _ => hasDerivAt_exp x) (fun _ _ => rfl)
      (fun x _ => by ring) (fun _ => rfl)

/-- Primer 4 (premisli, in vrstici za x² eˣ): ∫ x² eˣ dx = x² eˣ − 2(x eˣ − eˣ) + C = (x² − 2x + 2)eˣ + C;
preizkus (2x − 2)eˣ + (x² − 2x + 2)eˣ = x² eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer4
besedilo: »$\int x^2\,e^x\,dx = x^2\,e^x - 2(x\,e^x - e^x) + C = (x^2 - 2x + 2)\,e^x + C$. Preizkus: odvod je $(2x - 2)\,e^x + (x^2 - 2x + 2)\,e^x = x^2\,e^x$.« -/
theorem primer4 (C x : ℝ) :
    x ^ 2 * exp x - 2 * (x * exp x - exp x) = (x ^ 2 - 2 * x + 2) * exp x ∧
      HasDerivAt (fun x => (x ^ 2 - 2 * x + 2) * exp x + C) ((2 * x - 2) * exp x + (x ^ 2 - 2 * x + 2) * exp x) x ∧
      (2 * x - 2) * exp x + (x ^ 2 - 2 * x + 2) * exp x = x ^ 2 * exp x := by
  refine ⟨by ring, ?_, by ring⟩
  exact (((((hasDerivAt_pow 2 x).sub ((hasDerivAt_id' x).const_mul (2:ℝ))).add_const 2).mul
    (hasDerivAt_exp x)).add_const C).congr_deriv (by odv)

/-- Primer 4, premisli: kdor pozabi oklepaj, dobi (x² − 2x − 2)eˣ, ki ni primitivna funkcija za x² eˣ
(pri x = 0 je njen odvod −4, ne 0).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#primer4-brez-oklepaja
besedilo: »Kdor pozabi oklepaj, dobi $-2e^x$ namesto $+2e^x$ in preizkus ne uspe.« -/
theorem primer4_brez_oklepaja : ¬ HasDerivAt (fun x => (x ^ 2 - 2 * x - 2) * exp x) ((0:ℝ) ^ 2 * exp 0) 0 := by
  intro h
  have h2 := ((((hasDerivAt_pow 2 (0:ℝ)).sub ((hasDerivAt_id' (0:ℝ)).const_mul (2:ℝ))).sub_const 2).mul
    (hasDerivAt_exp 0))
  have := h.unique h2
  norm_num at this

/-- Pogoste napake, »Napačna izbira u«: pri u = eˣ, v' = x je u' = eˣ, v = x²/2 in ∫ x eˣ dx = x²/2 · eˣ − ½ ∫ x² eˣ dx: potenca x se
poveča z 1 na 2.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#napacna-izbira
besedilo: »Z $u = e^x$ in $v' = x$ se potenca $x$ poveča« -/
theorem napacna_izbira : (∀ x : ℝ, HasDerivAt (fun x => x ^ 2 / 2) x x) ∧
    nedoloceni Set.univ (fun x => x * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => x ^ 2 / 2 * exp x - 1 / 2 * G x) '' nedoloceni Set.univ (fun x => x ^ 2 * exp x) :=
  ⟨produkt_integralov.1, pp (I := Set.univ) exp (fun x => x ^ 2 / 2) exp (fun x => x) _ (fun x => x ^ 2 * exp x)
    (fun x => x ^ 2 / 2 * exp x) (1 / 2) (by norm_num) (fun x _ => hasDerivAt_exp x)
    (fun x _ => produkt_integralov.1 x) (fun x _ => mul_comm _ _) (fun x _ => by ring) (fun x => mul_comm _ _)⟩

/-- Pogoste napake, »Izgubljeni minusi«: ∫ dx/(1 − x) = −ln|1 − x| + C (x ≠ 1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#napaka-1-minus-x
besedilo: »$\int \frac{dx}{1 - x} = -\ln\lvert 1 - x\rvert + C$, ker je odvod notranje funkcije $1 - x$ enak $-1$.« -/
theorem napaka_1_minus_x (C x : ℝ) (h : 1 - x ≠ 0) :
    HasDerivAt (fun x => -log |1 - x| + C) (1 / (1 - x)) x :=
  ((d_log_rsub 1 x h).neg.add_const C).congr_deriv (by odv)

/-- Predpostavka trditve `napaka_1_minus_x` se da izpolniti (x = 0). -/
example : (1 : ℝ) - 0 ≠ 0 := by norm_num

/-- Predpostavke trditve `napaka_1_minus_x` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (1 : ℝ) - 0 ≠ 0 := by norm_num
  napaka_1_minus_x (h := w)

/-- Matura, naloga 1 a), korak 1: za u = 2x + 1 in v' = eˣ je u' = 2 in v = eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1a-izbira
besedilo: »a) Izberemo $u = 2x + 1$, ker se z odvajanjem poenostavi, in $v' = e^x$. Potem je $u' = 2$ in $v = e^x$.« -/
theorem matura1a_izbira (x : ℝ) : HasDerivAt (fun x => 2 * x + 1) 2 x ∧ HasDerivAt exp (exp x) x :=
  ⟨by simpa using ((hasDerivAt_id' x).const_mul (2:ℝ)).add_const 1, hasDerivAt_exp x⟩

/-- Matura, naloga 1 a) (in vrstici `integral`/`odvod`): ∫ (2x + 1)eˣ dx = (2x + 1)eˣ − 2eˣ + C =
(2x − 1)eˣ + C; preizkus 2eˣ + (2x − 1)eˣ = (2x + 1)eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1a
besedilo: »a) $\int (2x + 1)\,e^x\,dx = (2x + 1)\,e^x - \int 2e^x\,dx = (2x + 1)\,e^x - 2e^x + C = (2x - 1)\,e^x + C$. 3. a) Preizkus: $\bigl((2x - 1)\,e^x\bigr)' = 2e^x + (2x - 1)\,e^x = (2x + 1)\,e^x$.« -/
theorem matura1a (C x : ℝ) :
    (2 * x + 1) * exp x - 2 * exp x = (2 * x - 1) * exp x ∧
      HasDerivAt (fun x => (2 * x - 1) * exp x + C) (2 * exp x + (2 * x - 1) * exp x) x ∧
      2 * exp x + (2 * x - 1) * exp x = (2 * x + 1) * exp x := by
  refine ⟨by ring, ?_, by ring⟩
  exact (((((hasDerivAt_id' x).const_mul (2:ℝ)).sub_const 1).mul (hasDerivAt_exp x)).add_const C).congr_deriv
    (by odv)

/-- Matura, naloga 1 a), korak 2: ∫ (2x + 1)eˣ dx = (2x + 1)eˣ − ∫ 2eˣ dx; primitivne funkcije so natanko (2x + 1)eˣ − 2eˣ + C = (2x − 1)eˣ + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1a-racun
besedilo: »a) $\int (2x + 1)\,e^x\,dx = (2x + 1)\,e^x - \int 2e^x\,dx = (2x + 1)\,e^x - 2e^x + C = (2x - 1)\,e^x + C$.« -/
theorem matura1a_racun :
    nedoloceni Set.univ (fun x => (2 * x + 1) * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => (2 * x + 1) * exp x - G x) '' nedoloceni Set.univ (fun x => 2 * exp x) ∧
    nedoloceni Set.univ (fun x => (2 * x + 1) * exp x) =
      Set.range (fun (C : ℝ) (x : ℝ) => (2 * x + 1) * exp x - 2 * exp x + C) ∧
    nedoloceni Set.univ (fun x => (2 * x + 1) * exp x) =
      Set.range (fun (C : ℝ) (x : ℝ) => (2 * x - 1) * exp x + C) := by
  have h : ∀ x : ℝ, HasDerivAt (fun x => (2 * x - 1) * exp x) ((2 * x + 1) * exp x) x := fun x => by
    have h := (matura1a 0 x).2; simpa [h.2] using h.1
  refine ⟨?_, ?_, druzina h⟩
  · ista (pp (I := Set.univ) (fun x => 2 * x + 1) exp (fun _ => 2) exp _ (fun x => 2 * exp x)
      (fun x => (2 * x + 1) * exp x) 1 one_ne_zero (fun x _ => (matura1a_izbira x).1) (fun x _ => hasDerivAt_exp x)
      (fun _ _ => rfl) (fun x _ => by ring) (fun _ => rfl))
  · exact druzina fun x => by simpa only [(matura1a 0 _).1] using h x

/-- Matura, naloga 1 a), korak 3: ((2x − 1)eˣ)' = 2eˣ + (2x − 1)eˣ = (2x + 1)eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1a-preizkus
besedilo: »a) Preizkus: $\bigl((2x - 1)\,e^x\bigr)' = 2e^x + (2x - 1)\,e^x = (2x + 1)\,e^x$.« -/
theorem matura1a_preizkus (x : ℝ) : deriv (fun x => (2 * x - 1) * exp x) x = 2 * exp x + (2 * x - 1) * exp x ∧
    2 * exp x + (2 * x - 1) * exp x = (2 * x + 1) * exp x :=
  ⟨by simpa using (matura1a 0 x).2.1.deriv, by ring⟩

/-- Matura, naloga 1 b), korak 4: za x > 0 je (ln x)' = 1/x in (x²/2)' = x.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1b-izbira
besedilo: »b) Izberemo $u = \ln x$, ker se z odvajanjem poenostavi v $\frac{1}{x}$, in $v' = x$. Potem je $u' = \frac{1}{x}$ in $v = \frac{x^2}{2}$.« -/
theorem matura1b_izbira (x : ℝ) (hx : 0 < x) :
    HasDerivAt log (1 / x) x ∧ HasDerivAt (fun x => x ^ 2 / 2) x x :=
  ⟨ln_izbira.2.1 x hx, produkt_integralov.1 x⟩

/-- Predpostavka trditve `matura1b_izbira` se da izpolniti (x = 1). -/
example := matura1b_izbira 1 one_pos

/-- Matura, naloga 1 b), korak 5: na (0, ∞) je ∫ x ln x dx = x²/2 · ln x − ∫ x²/2 · 1/x dx = x²/2 · ln x − ∫ x/2 dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1b-racun
besedilo: »b) $\int x\ln x\,dx = \frac{x^2}{2}\ln x - \int \frac{x^2}{2} \cdot \frac{1}{x}\,dx = \frac{x^2}{2}\ln x - \int \frac{x}{2}\,dx$.« -/
theorem matura1b_racun :
    nedoloceni (Set.Ioi 0) (fun x => x * log x) = (fun (G : ℝ → ℝ) (x : ℝ) => x ^ 2 / 2 * log x - G x) ''
      nedoloceni (Set.Ioi 0) (fun x => x ^ 2 / 2 * (1 / x)) ∧
    nedoloceni (Set.Ioi 0) (fun x => x * log x) = (fun (G : ℝ → ℝ) (x : ℝ) => x ^ 2 / 2 * log x - G x) ''
      nedoloceni (Set.Ioi 0) (fun x => x / 2) := by
  constructor
  · ista (pp (I := Set.Ioi 0) log (fun x => x ^ 2 / 2) (fun x => 1 / x) (fun x => x) _ (fun x => x ^ 2 / 2 * (1 / x))
      (fun x => x ^ 2 / 2 * log x) 1 one_ne_zero (fun x hx => (matura1b_izbira x hx).1)
      (fun x hx => (matura1b_izbira x hx).2) (fun x _ => mul_comm _ _) (fun x _ => by ring) (fun x => mul_comm _ _))
  · ista (pp (I := Set.Ioi 0) log (fun x => x ^ 2 / 2) (fun x => 1 / x) (fun x => x) _ (fun x => x / 2)
      (fun x => x ^ 2 / 2 * log x) 1 one_ne_zero (fun x hx => (matura1b_izbira x hx).1)
      (fun x hx => (matura1b_izbira x hx).2) (fun x _ => mul_comm _ _)
      (fun x hx => by have : x ≠ 0 := ne_of_gt hx
                      field_simp)
      (fun x => mul_comm _ _))

/-- Matura, naloga 1 b), koraka 5–6 (in vrstica `integral: x*ln(x)`): za x > 0 je x²/2 · 1/x = x/2,
∫ x/2 dx = x²/4 + C in ∫ x ln x dx = x²/2 · ln x − x²/4 + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1b
besedilo: »b) Ker je $\int \frac{x}{2}\,dx = \frac{x^2}{4}$, je $\int x\ln x\,dx = \frac{x^2}{2}\ln x - \frac{x^2}{4} + C$.« -/
theorem matura1b (C x : ℝ) (hx : 0 < x) :
    x ^ 2 / 2 * (1 / x) = x / 2 ∧ HasDerivAt (fun x => x ^ 2 / 4) (x / 2) x ∧
      HasDerivAt (fun x => x ^ 2 / 2 * log x - x ^ 2 / 4 + C) (x * log x) x := by
  have hx0 : x ≠ 0 := hx.ne'
  refine ⟨by field_simp, ((hasDerivAt_pow 2 x).div_const 4).congr_deriv (by odv), ?_⟩
  exact (((((hasDerivAt_pow 2 x).div_const 2).mul (hasDerivAt_log hx.ne')).sub
    ((hasDerivAt_pow 2 x).div_const 4)).add_const C).congr_deriv (by field_simp; ring)

/-- Predpostavka trditve `matura1b` se da izpolniti (x = 1). -/
example : (0 : ℝ) < 1 := one_pos

/-- Predpostavke trditve `matura1b` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0 : ℝ) < 1 := one_pos
  matura1b (hx := w)

/-- Matura, naloga 1, odgovor: primitivne funkcije za (2x + 1)eˣ so natanko (2x − 1)eˣ + C, za x ln x na (0, ∞) pa natanko
x²/2 · ln x − x²/4 + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura1-odgovor
besedilo: »Odgovor: a) $\int (2x + 1)\,e^x\,dx = (2x - 1)\,e^x + C$; b) $\int x\ln x\,dx = \frac{x^2}{2}\ln x - \frac{x^2}{4} + C$.« -/
theorem matura1_odgovor :
    nedoloceni Set.univ (fun x => (2 * x + 1) * exp x) =
      Set.range (fun (C : ℝ) (x : ℝ) => (2 * x - 1) * exp x + C) ∧
    ∀ G : ℝ → ℝ, G ∈ nedoloceni (Set.Ioi 0) (fun x => x * log x) ↔
      ∃ C, ∀ x ∈ Set.Ioi (0:ℝ), G x = x ^ 2 / 2 * log x - x ^ 2 / 4 + C :=
  ⟨matura1a_racun.2.2, druzina_na isOpen_Ioi isPreconnected_Ioi
    (fun x hx => by simpa using (matura1b 0 x hx).2.2)⟩

/-- Matura, naloga 2 a): x² − 2x − 3 = (x − 3)(x + 1) in imenovalec je 0 natanko pri x = −1 ali x = 3,
zato D_f = ℝ ∖ {−1, 3}.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2a-df
besedilo: »a) Imenovalec razcepimo: $x^2 - 2x - 3 = (x - 3)(x + 1)$, zato je $D_f = \mathbb{R} \setminus \{-1, 3\}$.« -/
theorem matura2a_Df (x : ℝ) : x ^ 2 - 2 * x - 3 = (x - 3) * (x + 1) ∧
    (x ^ 2 - 2 * x - 3 = 0 ↔ x = -1 ∨ x = 3) := by
  have h : x ^ 2 - 2 * x - 3 = (x - 3) * (x + 1) := by ring
  refine ⟨h, ?_⟩
  rw [h, mul_eq_zero]
  constructor
  · rintro (h | h)
    · right; linarith
    · left; linarith
  · rintro (h | h)
    · right; linarith
    · left; linarith

/-- Matura, naloga 2 a), korak 2 (in vrstici `enako`): x² + x − 4 = (x² − 2x − 3) + (3x − 1) in
f(x) = 1 + (3x − 1)/(x² − 2x − 3) za x ∈ D_f.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2a-deljenje
besedilo: »a) Stopnji števca in imenovalca sta enaki, zato najprej delimo: $x^2 + x - 4 = (x^2 - 2x - 3) + (3x - 1)$, torej $f(x) = 1 + \dfrac{3x - 1}{x^2 - 2x - 3}$.« -/
theorem matura2a_deljenje (x : ℝ) (h : x ^ 2 - 2 * x - 3 ≠ 0) :
    x ^ 2 + x - 4 = (x ^ 2 - 2 * x - 3) + (3 * x - 1) ∧
      (x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3) = 1 + (3 * x - 1) / (x ^ 2 - 2 * x - 3) := by
  constructor
  · ring
  · rw [one_add_div h]; congr 1; ring

/-- Predpostavka trditve `matura2a_deljenje` se da izpolniti (x = 4). -/
example : (4 : ℝ) ^ 2 - 2 * 4 - 3 ≠ 0 := by norm_num

/-- Predpostavke trditve `matura2a_deljenje` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4 : ℝ) ^ 2 - 2 * 4 - 3 ≠ 0 := by norm_num
  matura2a_deljenje (h := w)

/-- Matura, naloga 2 b), korak 3: za x ≠ 3, −1 je nastavek enakovreden enačbi 3x − 1 = A(x + 1) + B(x − 3).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2b-nastavek
besedilo: »b) Nastavek $\dfrac{3x - 1}{(x - 3)(x + 1)} = \dfrac{A}{x - 3} + \dfrac{B}{x + 1}$ pomnožimo z imenovalcem: $3x - 1 = A(x + 1) + B(x - 3)$.« -/
theorem matura2b_nastavek (A B x : ℝ) (h1 : x - 3 ≠ 0) (h2 : x + 1 ≠ 0) :
    (3 * x - 1) / ((x - 3) * (x + 1)) = A / (x - 3) + B / (x + 1) ↔
      3 * x - 1 = A * (x + 1) + B * (x - 3) := by
  rw [div_add_div _ _ h1 h2, div_left_inj₀ (mul_ne_zero h1 h2)]
  constructor <;> intro h <;> linarith

/-- Predpostavke trditve `matura2b_nastavek` se dajo izpolniti (x = 4). -/
example := matura2b_nastavek 2 1 4 (by norm_num) (by norm_num)

/-- Matura, naloga 2 b), koraka 3–4: 3x − 1 = A(x + 1) + B(x − 3) za vsak x natanko pri A = 2, B = 1
(pri x = 3: 8 = 4A, pri x = −1: −4 = −4B).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2b-ab
besedilo: »b) Pri $x = 3$: $8 = 4A$, torej $A = 2$. Pri $x = -1$: $-4 = -4B$, torej $B = 1$.« -/
theorem matura2b_AB (A B : ℝ) : (∀ x : ℝ, 3 * x - 1 = A * (x + 1) + B * (x - 3)) ↔ A = 2 ∧ B = 1 := by
  constructor
  · intro h
    have h1 := h 3
    have h2 := h (-1)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; ring

/-- Matura, naloga 2 b), korak 5 (in vrstica `enako`): (3x − 1)/(x² − 2x − 3) = 2/(x − 3) + 1/(x + 1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2b
besedilo: »$\dfrac{3x - 1}{x^2 - 2x - 3} = \dfrac{2}{x - 3} + \dfrac{1}{x + 1}$« -/
theorem matura2b (x : ℝ) (h1 : x - 3 ≠ 0) (h2 : x + 1 ≠ 0) :
    (3 * x - 1) / (x ^ 2 - 2 * x - 3) = 2 / (x - 3) + 1 / (x + 1) := by
  rw [(matura2a_Df x).1]; field_simp; ring

/-- Predpostavke trditve `matura2b` se dajo izpolniti (x = 4). -/
example : (4 : ℝ) - 3 ≠ 0 ∧ (4 : ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `matura2b` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4 : ℝ) - 3 ≠ 0 ∧ (4 : ℝ) + 1 ≠ 0 := by norm_num
  matura2b (h1 := w.1) (h2 := w.2)

/-- Matura, naloga 2 c) (in vrstica `integral`): ∫ f dx = x + 2 ln|x − 3| + ln|x + 1| + C na D_f.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2c
besedilo: »c) $\int f(x)\,dx = \int \left(1 + \dfrac{2}{x - 3} + \dfrac{1}{x + 1}\right) dx = x + 2\ln\lvert x - 3\rvert + \ln\lvert x + 1\rvert + C$.« -/
theorem matura2c (C x : ℝ) (h1 : x - 3 ≠ 0) (h2 : x + 1 ≠ 0) :
    HasDerivAt (fun x => x + 2 * log |x - 3| + log |x + 1| + C)
      ((x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3)) x := by
  have h : x ^ 2 - 2 * x - 3 ≠ 0 := by rw [(matura2a_Df x).1]; exact mul_ne_zero h1 h2
  rw [(matura2a_deljenje x h).2, matura2b x h1 h2]
  exact ((((hasDerivAt_id' x).add ((d_log_sub 3 x h1).const_mul (2:ℝ))).add (d_log_add 1 x h2)).add_const
    C).congr_deriv (by odv)

/-- Predpostavke trditve `matura2c` se dajo izpolniti (x = 4). -/
example : (4 : ℝ) - 3 ≠ 0 ∧ (4 : ℝ) + 1 ≠ 0 := by norm_num

/-- Predpostavke trditve `matura2c` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (4 : ℝ) - 3 ≠ 0 ∧ (4 : ℝ) + 1 ≠ 0 := by norm_num
  matura2c (h1 := w.1) (h2 := w.2)

/-- Matura, naloga 2 d) (in vrstica `vrednost`): na (3, ∞) je G(x) = x + 2 ln(x − 3) + ln(x + 1) − ln 5
primitivna funkcija za f; G(4) = 4 + 2 ln 1 + ln 5 + C = 4 + ln 5 + C, iz G(4) = 4 sledi C = −ln 5.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2d
besedilo: »d) $G(4) = 4 + 2\ln 1 + \ln 5 + C = 4 + \ln 5 + C$; iz $G(4) = 4$ sledi $C = -\ln 5$.« -/
theorem matura2d :
    (∀ x : ℝ, 3 < x → HasDerivAt (fun x => x + 2 * log (x - 3) + log (x + 1) - log 5)
      ((x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3)) x) ∧
    (∀ C : ℝ, (4:ℝ) + 2 * log (4 - 3) + log (4 + 1) + C = 4 + log 5 + C) ∧
    (∀ C : ℝ, (4:ℝ) + log 5 + C = 4 ↔ C = -log 5) ∧
    (4:ℝ) + 2 * log (4 - 3) + log (4 + 1) - log 5 = 4 := by
  refine ⟨fun x hx => ?_, fun C => by norm_num, fun C => by constructor <;> intro h <;> linarith,
    by norm_num⟩
  have h1 : x - 3 ≠ 0 := by linarith
  have h2 : x + 1 ≠ 0 := by linarith
  have hd := matura2c (-log 5) x h1 h2
  refine hd.congr_of_eventuallyEq ?_
  filter_upwards [Ioi_mem_nhds hx] with t ht
  have t1 : 0 < t - 3 := by simp at ht; linarith
  have t2 : 0 < t + 1 := by simp at ht; linarith
  rw [abs_of_pos t1, abs_of_pos t2]; ring

/-- Matura, naloga 2 d), korak 7: za x > 3 sta x − 3 in x + 1 pozitivna, zato so primitivne funkcije za f na (3, ∞) natanko
x + 2 ln(x − 3) + ln(x + 1) + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2d-druzina
besedilo: »d) Na intervalu $(3, \infty)$ sta $x - 3$ in $x + 1$ pozitivna, zato je $G(x) = x + 2\ln(x - 3) + \ln(x + 1) + C$.« -/
theorem matura2d_druzina : (∀ x ∈ Set.Ioi (3:ℝ), 0 < x - 3 ∧ 0 < x + 1) ∧
    ∀ G : ℝ → ℝ, G ∈ nedoloceni (Set.Ioi 3) (fun x => (x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3)) ↔
      ∃ C, ∀ x ∈ Set.Ioi (3:ℝ), G x = x + 2 * log (x - 3) + log (x + 1) + C := by
  refine ⟨fun x hx => ?_, fun G => druzina_na isOpen_Ioi isPreconnected_Ioi (fun x hx => ?_) G⟩
  · have : 3 < x := hx
    constructor <;> linarith
  · simpa using (matura2d.1 x hx).add_const (log 5)

/-- Predpostavka trditve `matura2d_druzina` se da izpolniti (x = 4). -/
example := matura2d_druzina.1 4 (by norm_num)

/-- Matura, naloga 2 d): vsaka funkcija G z G' = f na (3, ∞) in G(4) = 4 je tam
G(x) = x + 2 ln(x − 3) + ln(x + 1) − ln 5.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#matura2d-enolicno
besedilo: »$G(x) = x + 2\ln(x - 3) + \ln(x + 1) - \ln 5$« -/
theorem matura2d_enolicno (G : ℝ → ℝ)
    (hG : ∀ x ∈ Set.Ioi (3:ℝ), HasDerivAt G ((x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3)) x) (h4 : G 4 = 4) :
    ∀ x ∈ Set.Ioi (3:ℝ), G x = x + 2 * log (x - 3) + log (x + 1) - log 5 :=
  enolicnost_na isOpen_Ioi isPreconnected_Ioi G _ _ 4 (by norm_num) hG
    (fun x hx => matura2d.1 x hx) (by rw [h4, matura2d.2.2.2])

/-- Predpostavke trditve `matura2d_enolicno` se dajo izpolniti (G iz rešitve). -/
example : (∀ x ∈ Set.Ioi (3:ℝ), HasDerivAt (fun x => x + 2 * log (x - 3) + log (x + 1) - log 5)
      ((x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3)) x) ∧
    (4:ℝ) + 2 * log (4 - 3) + log (4 + 1) - log 5 = 4 :=
  ⟨fun x hx => matura2d.1 x hx, matura2d.2.2.2⟩

/-- Predpostavke trditve `matura2d_enolicno` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (∀ x ∈ Set.Ioi (3:ℝ), HasDerivAt (fun x => x + 2 * log (x - 3) + log (x + 1) - log 5) ((x ^ 2 + x - 4) / (x ^ 2 - 2 * x - 3)) x) ∧ (4:ℝ) + 2 * log (4 - 3) + log (4 + 1) - log 5 = 4 :=
    ⟨fun x hx => matura2d.1 x hx, matura2d.2.2.2⟩
  matura2d_enolicno (hG := w.1) (h4 := w.2)

/-- Ustno vprašanje 2 (in vrstici `enako`/`integral`): 1 = A(x + 1) + Bx za vsak x natanko pri A = 1,
B = −1; 1/(x(x + 1)) = 1/x − 1/(x + 1) in ∫ dx/(x(x + 1)) = ln|x| − ln|x + 1| + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#ustno2
besedilo: »Pri $\frac{1}{x(x + 1)}$ dobimo $1 = A(x + 1) + Bx$, torej $A = 1$ in $B = -1$. Vsak parcialni ulomek integriramo v logaritem: $\int \frac{dx}{x(x + 1)} = \ln\lvert x\rvert - \ln\lvert x + 1\rvert + C$.« -/
theorem ustno2 (A B : ℝ) :
    ((∀ x : ℝ, 1 = A * (x + 1) + B * x) ↔ A = 1 ∧ B = -1) ∧
      ∀ C x : ℝ, x ≠ 0 → x + 1 ≠ 0 → 1 / (x * (x + 1)) = 1 / x - 1 / (x + 1) ∧
        HasDerivAt (fun x => log |x| - log |x + 1| + C) (1 / (x * (x + 1))) x := by
  refine ⟨⟨fun h => ?_, ?_⟩, fun C x h1 h2 => ⟨by field_simp; ring, ?_⟩⟩
  · have e0 := h 0
    have e1 := h (-1)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; ring
  · have hl : HasDerivAt (fun x => log |x|) (1 / x) x := by simpa using hasDerivAt_log h1
    rw [show 1 / (x * (x + 1)) = 1 / x - 1 / (x + 1) by field_simp; ring]
    exact ((hl.sub (d_log_add 1 x h2)).add_const C).congr_deriv (by odv)

/-- Ustno vprašanje 2: pri različnih faktorjih x − a in x − b ter števcu stopnje manj kot 2 (px + q) razcep na parcialna ulomka
vedno obstaja: A = (pa + q)/(a − b), B = −(pb + q)/(a − b).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#razcep-splosno
besedilo: »če sta to različna faktorja $x - a$ in $x - b$, ulomek zapišemo kot vsoto parcialnih ulomkov $\frac{A}{x - a} + \frac{B}{x - b}$« -/
theorem razcep_splosno (a b p q : ℝ) (hab : a ≠ b) : ∃ A B : ℝ, ∀ x : ℝ, x - a ≠ 0 → x - b ≠ 0 →
    (p * x + q) / ((x - a) * (x - b)) = A / (x - a) + B / (x - b) := by
  have h : a - b ≠ 0 := sub_ne_zero.2 hab
  refine ⟨(p * a + q) / (a - b), -(p * b + q) / (a - b), fun x h1 h2 => ?_⟩
  field_simp; ring
example := razcep_splosno 1 (-2) 1 5 (by norm_num)

/-- Drugače, kot zgodba (matematični del): pri ∫ x² eˣ dx sta potrebna dva koraka per partes, pri katerih x² postane 2x in nato 2.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#zgodba-menjave
besedilo: »mora menjati dvakrat: $x^2$ postane $2x$, nato $2$« -/
theorem zgodba_menjave : (∀ x : ℝ, HasDerivAt (fun x => x ^ 2) (2 * x) x ∧ HasDerivAt (fun x => 2 * x) 2 x) ∧
    nedoloceni Set.univ (fun x => x ^ 2 * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => x ^ 2 * exp x - G x) '' nedoloceni Set.univ (fun x => 2 * x * exp x) ∧
    nedoloceni Set.univ (fun x => 2 * x * exp x) =
      (fun (G : ℝ → ℝ) (x : ℝ) => 2 * x * exp x - G x) '' nedoloceni Set.univ (fun x => 2 * exp x) := by
  have h2 : ∀ x : ℝ, HasDerivAt (fun x => 2 * x) 2 x := fun x => by
    simpa using (hasDerivAt_id' x).const_mul (2:ℝ)
  refine ⟨fun x => ⟨(primer4_izbira x).1, h2 x⟩, primer4_prvi_korak.1, ?_⟩
  ista (pp (I := Set.univ) (fun x => 2 * x) exp (fun _ => 2) exp _ (fun x => 2 * exp x) (fun x => 2 * x * exp x) 1
      one_ne_zero (fun x _ => h2 x) (fun x _ => hasDerivAt_exp x) (fun _ _ => rfl)
      (fun x _ => by ring) (fun _ => rfl))

/-- Drugače, s številkami, korak 1: (x − 1)eˣ je primitivna funkcija za x eˣ, naklon pri x = 1 je
f(1) = e ≈ 2,718.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#stevilke-naklon
besedilo: »Trdimo, da je $F(x) = (x - 1)\,e^x$ primitivna funkcija za $f(x) = x\,e^x$. Potem mora biti naklon $F$ pri $x = 1$ enak $f(1) = e \approx 2{,}718$.« -/
theorem stevilke_naklon : HasDerivAt (fun x => (x - 1) * exp x) (1 * exp 1) 1 ∧
    |exp 1 - 2.718| < 0.0005 := by
  refine ⟨(((hasDerivAt_id' (1:ℝ)).sub_const 1).mul (hasDerivAt_exp 1)).congr_deriv (by odv), ?_⟩
  have := exp_one_gt_d9
  have := exp_one_lt_d9
  rw [abs_lt]; constructor <;> linarith

/-- Drugače, s številkami, koraka 2–3: F(1,01) = 0,01 · e^1,01 ≈ 0,02746, F(0,99) = −0,01 · e^0,99 ≈
−0,02691 in naklon sekante (0,02746 + 0,02691)/0,02 ≈ 2,72.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#stevilke-sekanta
besedilo: »Izračunamo $F$ malo levo in desno: $F(1{,}01) = 0{,}01 \cdot e^{1{,}01} \approx 0{,}02746$, $F(0{,}99) = -0{,}01 \cdot e^{0{,}99} \approx -0{,}02691$. 3. Naklon sekante: $\frac{0{,}02746 + 0{,}02691}{0{,}02} \approx 2{,}72$.« -/
theorem stevilke_sekanta :
    |(1.01 - 1) * exp (1.01:ℝ) - 0.02746| < 0.000005 ∧
      |(0.99 - 1) * exp (0.99:ℝ) - (-0.02691)| < 0.000005 ∧
      |((0.02746:ℝ) + 0.02691) / 0.02 - 2.72| < 0.005 := by
  have b := Real.exp_bound (x := (0.01:ℝ)) (by norm_num [abs_of_pos]) (n := 3) (by norm_num)
  have b' := Real.exp_bound (x := (-0.01:ℝ)) (by norm_num [abs_of_neg]) (n := 3) (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at b b'
  rw [abs_le] at b b'
  have e1 := exp_one_gt_d9
  have e2 := exp_one_lt_d9
  have h1 : exp (1.01:ℝ) = exp 1 * exp 0.01 := by rw [← exp_add]; norm_num
  have h2 : exp (0.99:ℝ) = exp 1 * exp (-0.01) := by rw [← exp_add]; norm_num
  have p1 := exp_pos (0.01:ℝ)
  have p2 := exp_pos (-0.01:ℝ)
  refine ⟨?_, ?_, by rw [abs_lt]; constructor <;> norm_num⟩
  · rw [h1, abs_lt]; constructor <;> nlinarith [b.1, b.2]
  · rw [h2, abs_lt]; constructor <;> nlinarith [b'.1, b'.2]

/-- Drugače, s številkami, korak 2: F(1,01) = 0,01 · e^1,01 ≈ 0,02746 in F(0,99) = −0,01 · e^0,99 ≈ −0,02691 za F(x) = (x − 1)eˣ.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#stevilke-levo-desno
besedilo: »Izračunamo $F$ malo levo in desno: $F(1{,}01) = 0{,}01 \cdot e^{1{,}01} \approx 0{,}02746$, $F(0{,}99) = -0{,}01 \cdot e^{0{,}99} \approx -0{,}02691$.« -/
theorem stevilke_levo_desno (F : ℝ → ℝ) (hF : ∀ x, F x = (x - 1) * exp x) :
    F 1.01 = 0.01 * exp 1.01 ∧ |F 1.01 - 0.02746| < 0.000005 ∧
    F 0.99 = -0.01 * exp 0.99 ∧ |F 0.99 - (-0.02691)| < 0.000005 := by
  rw [hF, hF]
  exact ⟨by norm_num, stevilke_sekanta.1, by norm_num, stevilke_sekanta.2.1⟩

/-- Predpostavka trditve `stevilke_levo_desno` se da izpolniti (F(x) = (x − 1)eˣ). -/
example := stevilke_levo_desno (fun x => (x - 1) * exp x) (fun _ => rfl)

/-- Drugače, s številkami, koraka 4–5: razcep iz primera 2 pri x = 3: (3 + 5)/(9 + 3 − 2) = 8/10 = 0,8 in
2/(3 − 1) − 1/(3 + 2) = 1 − 0,2 = 0,8.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#stevilke-razcep
besedilo: »Razcep iz Primera 2 preverimo pri $x = 3$. Levo: $\frac{3 + 5}{9 + 3 - 2} = \frac{8}{10} = 0{,}8$. 5. Desno: $\frac{2}{3 - 1} - \frac{1}{3 + 2} = 1 - 0{,}2 = 0{,}8$.« -/
theorem stevilke_razcep : ((3:ℝ) + 5) / (9 + 3 - 2) = 8 / 10 ∧ (8 / 10 : ℝ) = 0.8 ∧
    2 / ((3:ℝ) - 1) - 1 / (3 + 2) = 1 - 0.2 ∧ (1 : ℝ) - 0.2 = 0.8 := by norm_num

/-- Drugače, s številkami, korak 4: leva stran razcepa (x + 5)/(x² + x − 2) pri x = 3 je 8/10 = 0,8.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#stevilke-levo
besedilo: »Razcep iz Primera 2 preverimo pri $x = 3$. Levo: $\frac{3 + 5}{9 + 3 - 2} = \frac{8}{10} = 0{,}8$.« -/
theorem stevilke_levo (f : ℝ → ℝ) (hf : ∀ x, f x = (x + 5) / (x ^ 2 + x - 2)) :
    f 3 = (3 + 5) / (9 + 3 - 2) ∧ f 3 = 8 / 10 ∧ f 3 = 0.8 := by
  rw [hf]; norm_num

/-- Predpostavka trditve `stevilke_levo` se da izpolniti. -/
example := stevilke_levo (fun x => (x + 5) / (x ^ 2 + x - 2)) (fun _ => rfl)

/-- Drugače, s številkami, korak 5: desna stran 2/(x − 1) − 1/(x + 2) pri x = 3 je 1 − 0,2 = 0,8, enako kot leva.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#stevilke-desno
besedilo: »Desno: $\frac{2}{3 - 1} - \frac{1}{3 + 2} = 1 - 0{,}2 = 0{,}8$. Vrednosti se ujemata.« -/
theorem stevilke_desno (g : ℝ → ℝ) (hg : ∀ x, g x = 2 / (x - 1) - 1 / (x + 2)) :
    g 3 = 1 - 0.2 ∧ g 3 = 0.8 ∧ g 3 = (3 + 5) / (3 ^ 2 + 3 - 2) := by
  rw [hg]; norm_num

/-- Predpostavka trditve `stevilke_desno` se da izpolniti. -/
example := stevilke_desno (fun x => 2 / (x - 1) - 1 / (x + 2)) (fun _ => rfl)

/-- Preveri se, vprašanje 2: ∫ x eˣ dx reši per partes z u = x, u' = 1: ∫ x eˣ dx = x eˣ − ∫ 1 · eˣ dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz2-x-exp
besedilo: »To je tipičen per partes: $u = x$ se z odvajanjem poenostavi v $1$.« -/
theorem kviz2_x_exp : (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧ nedoloceni Set.univ (fun x => x * exp x) =
    (fun (G : ℝ → ℝ) (x : ℝ) => x * exp x - G x) '' nedoloceni Set.univ (fun x => 1 * exp x) := by
  refine ⟨hasDerivAt_id', ?_⟩
  simpa only [one_mul] using x_exp_izbira.2.2

/-- Preveri se, vprašanje 2: ln x = ln x · 1; z u = ln x, v' = 1 per partes na (0, ∞) da x ln x − ∫ (1/x) · x dx.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz2-ln
besedilo: »Produkta ne vidiš, a je skrit: $\ln x \cdot 1$ z $u = \ln x$ in $v' = 1$.« -/
theorem kviz2_ln : (∀ x : ℝ, log x = log x * 1) ∧ (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧
    nedoloceni (Set.Ioi 0) (fun x => log x * 1) =
      (fun (G : ℝ → ℝ) (x : ℝ) => x * log x - G x) '' nedoloceni (Set.Ioi 0) (fun x => x * (1 / x)) := by
  refine ⟨ln_izbira.1, hasDerivAt_id', ?_⟩
  simpa only [mul_one] using ln_izbira.2.2.2

/-- Preveri se, vprašanje 2 (in vrstica `integral: 2*x*exp(x^2)`): ∫ 2x e^{x²} dx = e^{x²} + C
(nova spremenljivka t = x²).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz2
besedilo: »Pri $\int 2x\,e^{x^2}\,dx$ je $2x$ odvod notranje funkcije $x^2$. S $t = x^2$, $dt = 2x\,dx$ dobiš $\int e^t\,dt = e^{x^2} + C$.« -/
theorem kviz2 (C x : ℝ) : HasDerivAt (fun x => exp (x ^ 2) + C) (2 * x * exp (x ^ 2)) x :=
  (((hasDerivAt_pow 2 x).exp).add_const C).congr_deriv (by odv)

/-- Preveri se, vprašanje 3 (in vrstica `enako`): 3x + 1 = A(x + 1) + B(x − 1) za vsak x natanko pri
A = 2 (in B = 1); torej (3x + 1)/((x − 1)(x + 1)) = 2/(x − 1) + 1/(x + 1).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz3
besedilo: »Pomnožimo z imenovalcem: $3x + 1 = A(x + 1) + B(x - 1)$. Pri $x = 1$ je $4 = 2A$, torej $A = 2$ (in pri $x = -1$ je $B = 1$).« -/
theorem kviz3 (A B : ℝ) : ((∀ x : ℝ, 3 * x + 1 = A * (x + 1) + B * (x - 1)) ↔ A = 2 ∧ B = 1) ∧
    ∀ x : ℝ, x - 1 ≠ 0 → x + 1 ≠ 0 → (3 * x + 1) / ((x - 1) * (x + 1)) = 2 / (x - 1) + 1 / (x + 1) := by
  refine ⟨⟨fun h => ?_, ?_⟩, fun x h1 h2 => by field_simp; ring⟩
  · have e1 := h 1
    have e2 := h (-1)
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩ x; ring

/-- Preveri se, vprašanje 3, napačni odgovor 1: pri x = −1 enačba 3x + 1 = A(x + 1) + B(x − 1) da −2 = −2B, torej je 1 vrednost B; A je 2, ne 1.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz3-napacno-1
besedilo: »To je $B$: pri $x = -1$ dobiš $-2 = -2B$. Za $A$ vstavi $x = 1$.« -/
theorem kviz3_napacno_1 (A B : ℝ) (h : ∀ x : ℝ, 3 * x + 1 = A * (x + 1) + B * (x - 1)) :
    -2 = -2 * B ∧ B = 1 ∧ A ≠ 1 := by
  obtain ⟨rfl, rfl⟩ := (kviz3 A B).1.1 h
  norm_num

/-- Predpostavka trditve `kviz3_napacno_1` se da izpolniti (A = 2, B = 1). -/
example := kviz3_napacno_1 2 1 (fun x => by ring)

/-- Preveri se, vprašanje 3, napačni odgovor 4: števec pri x = 1 je 4, enačba pa pri x = 1 da 4 = 2A, torej A = 2, ne 4.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz3-napacno-4
besedilo: »To je samo števec pri $x = 1$. Iz $3x + 1 = A(x + 1) + B(x - 1)$ pri $x = 1$ sledi $4 = 2A$.« -/
theorem kviz3_napacno_4 (A B : ℝ) (h : ∀ x : ℝ, 3 * x + 1 = A * (x + 1) + B * (x - 1)) :
    (3 : ℝ) * 1 + 1 = 4 ∧ 4 = 2 * A ∧ A ≠ 4 := by
  obtain ⟨rfl, rfl⟩ := (kviz3 A B).1.1 h
  norm_num

/-- Predpostavka trditve `kviz3_napacno_4` se da izpolniti (A = 2, B = 1). -/
example := kviz3_napacno_4 2 1 (fun x => by ring)

/-- Preveri se, vprašanje 4: pri u = x je u' = 1 in novi integral ∫ eˣ dx je osnovni: eˣ + C.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz4
besedilo: »Pri $u = x$ dobiš $u' = 1$ in lahek integral $\int e^x\,dx$.« -/
theorem kviz4 : (∀ x : ℝ, HasDerivAt (fun x => x) 1 x) ∧ nedoloceni Set.univ (fun x => x * exp x) =
    (fun (G : ℝ → ℝ) (x : ℝ) => x * exp x - G x) '' nedoloceni Set.univ exp ∧
    nedoloceni Set.univ exp = Set.range (fun (C : ℝ) (x : ℝ) => exp x + C) :=
  ⟨hasDerivAt_id', x_exp_izbira.2.2, druzina hasDerivAt_exp⟩

/-- Preveri se, vprašanje 5: koraka 1 in 2 sta pravilna, korak 3 ne (ln|1 − x| ni primitivna funkcija
za 1/(1 − x): pri x = 0 je njen odvod −1, ne 1); pravilni rezultat je ln|1 + x| − ln|1 − x| + C
(in vrstica `odvod: ln(1+x)-ln(1-x)`).
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz5
besedilo: »Odvod $\ln\lvert 1 - x\rvert$ je $\frac{-1}{1 - x}$, zato je $\int \frac{dx}{1 - x} = -\ln\lvert 1 - x\rvert + C$. Pravilni rezultat je $\ln\lvert 1 + x\rvert - \ln\lvert 1 - x\rvert + C$.« -/
theorem kviz5 :
    (∀ x : ℝ, 1 - x ^ 2 = (1 - x) * (1 + x)) ∧
    (∀ x : ℝ, 1 - x ≠ 0 → 1 + x ≠ 0 → 2 / (1 - x ^ 2) = 1 / (1 - x) + 1 / (1 + x)) ∧
    ¬ HasDerivAt (fun x => log |1 - x|) (1 / (1 - 0)) 0 ∧
    ∀ C x : ℝ, 1 - x ≠ 0 → 1 + x ≠ 0 →
      HasDerivAt (fun x => log |1 + x| - log |1 - x| + C) (2 / (1 - x ^ 2)) x := by
  have hr : ∀ x : ℝ, 1 - x ≠ 0 → 1 + x ≠ 0 → 2 / (1 - x ^ 2) = 1 / (1 - x) + 1 / (1 + x) := by
    intro x h1 h2
    have h : 1 - x ^ 2 ≠ 0 := by
      rw [show 1 - x ^ 2 = (1 - x) * (1 + x) by ring]; exact mul_ne_zero h1 h2
    field_simp; ring
  refine ⟨fun x => by ring, hr, fun h => ?_, fun C x h1 h2 => ?_⟩
  · have := h.unique (d_log_rsub 1 0 (by norm_num))
    norm_num at this
  · rw [hr x h1 h2]
    exact (((d_log_radd 1 x h2).sub (d_log_rsub 1 x h1)).add_const C).congr_deriv (by odv)

/-! ## Primeri izpolnljivosti (izrek, uporabljen na konkretnih vrednostih) -/

/-- Predpostavke trditve `primer3_razcep` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  (primer3_razcep 0 0).2 0 (by norm_num) (by norm_num)

/-- Predpostavke trditve `ustno2` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  (ustno2 0 0).2 0 1 (by norm_num) (by norm_num)

/-- Predpostavke trditve `kviz3` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  (kviz3 0 0).2 0 (by norm_num) (by norm_num)

/-- Predpostavke trditve `kviz5` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  kviz5.2.2.2 0 0 (by norm_num) (by norm_num)

/-- Preveri se, vprašanje 5, napačni odgovor 2: korak 2 je pravilen, na skupnem imenovalcu (1 − x)(1 + x) je števec (1 + x) + (1 − x) = 2.
trditev: MAT-SS-4/integracija-per-partes-in-racionalnih-funkcij#kviz5-korak2
besedilo: »Korak 2 je pravilen: na skupnem imenovalcu je števec $(1 + x) + (1 - x) = 2$.« -/
theorem kviz5_korak2 (x : ℝ) (h1 : 1 - x ≠ 0) (h2 : 1 + x ≠ 0) :
    1 / (1 - x) + 1 / (1 + x) = ((1 + x) + (1 - x)) / ((1 - x) * (1 + x)) ∧ (1 + x) + (1 - x) = 2 ∧
    2 / (1 - x ^ 2) = 1 / (1 - x) + 1 / (1 + x) :=
  ⟨by field_simp, by ring, kviz5.2.1 x h1 h2⟩

/-- Predpostavke trditve `kviz5_korak2` se dajo izpolniti (x = 0). -/
example := kviz5_korak2 0 (by norm_num) (by norm_num)

end Evklid.Lekcije.MAT_SS_4.IntegracijaPerPartesInRacionalnihFunkcij
