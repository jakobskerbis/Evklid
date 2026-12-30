/-
vir: content/lessons/MAT-SS-2/transformacije-grafov.md
sha256: 90931abc94e276318075dcfd2b5c881e1ebde7018009e3389d07a3fbe2d226f2
Ni v Leanu: zgodba o senzorju (meritve, Freckmann in sod. 2007; dokazan je le model m, s, n in pretvorba
132 mg/dL ≈ 7,3 mmol/L z deliteljem 18,016 iz bloka RACUN), risbe, drsniki in simulacija (opis; dokazane so
trditve, ki jih opisujejo: lega temena, točke (1, a), presečišče √(kx) = 2 pri x = 4/k), »Kot zgodba«
(odrski delavci; dokazana je lega oklepaja), navodila v Postopku, opisi »strmejši / položnejši / ožja / širša« kot
geometrijski pojem (dokazano je, da se vrednosti in razlike vrednosti pomnožijo z a, parabola ax² je na višini y > 0 široka
2√(y/a); vrstni red parabol v Preveri se 1 je dokazan kot vrstni red faktorjev 4 > 3 > 1 > 1/2), točkovanje, vprašanja,
ponujeni odgovori, tabela simbolov.
Model: preslikava točk (x, y) ↦ (x + p, ay + q) je `pres a p q`; `Teme f P` = P je edina najnižja, `Vrh f P` = edina najvišja
točka grafa f. Ure so odštete od 7.00 (t = 3 je ob 10.00), enote (h, mmol/L) so izpuščene.
Graf funkcije je množica `graf f = {(x, y) | y = f x}`. Lean definira √x tudi za x < 0 (√x = 0), zato je
definicijsko območje korena zapisano kot pogoj x + 4 ≥ 0 oz. x ≤ 0 in zaloga vrednosti kot slika tega območja.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_2.TransformacijeGrafov

open Real Set

/-- Graf funkcije f: množica točk (x, f(x)). -/
def graf (f : ℝ → ℝ) : Set (ℝ × ℝ) := {P | P.2 = f P.1}

/-! ## Razlaga -/

/-- Razlaga, tabela: vrednosti x², x² + 2 in (x − 2)² za x = −1, 0, 1, 2, 3, 4.
trditev: MAT-SS-2/transformacije-grafov#tabela
besedilo: »| $-1$ | $1$ | $3$ | $9$ | | $0$ | $0$ | $2$ | $4$ | | $1$ | $1$ | $3$ | $1$ | | $2$ | $4$ | $6$ | $0$ | | $3$ | $9$ | $11$ | $1$ | | $4$ | $16$ | $18$ | $4$ |« -/
theorem tabela :
    ((-1:ℝ) ^ 2 = 1 ∧ (-1:ℝ) ^ 2 + 2 = 3 ∧ ((-1:ℝ) - 2) ^ 2 = 9) ∧
    ((0:ℝ) ^ 2 = 0 ∧ (0:ℝ) ^ 2 + 2 = 2 ∧ ((0:ℝ) - 2) ^ 2 = 4) ∧
    ((1:ℝ) ^ 2 = 1 ∧ (1:ℝ) ^ 2 + 2 = 3 ∧ ((1:ℝ) - 2) ^ 2 = 1) ∧
    ((2:ℝ) ^ 2 = 4 ∧ (2:ℝ) ^ 2 + 2 = 6 ∧ ((2:ℝ) - 2) ^ 2 = 0) ∧
    ((3:ℝ) ^ 2 = 9 ∧ (3:ℝ) ^ 2 + 2 = 11 ∧ ((3:ℝ) - 2) ^ 2 = 1) ∧
    ((4:ℝ) ^ 2 = 16 ∧ (4:ℝ) ^ 2 + 2 = 18 ∧ ((4:ℝ) - 2) ^ 2 = 4) := by
  norm_num

/-- Razlaga (tabela in slika): teme x² + 2 je (0, 2), teme (x − 2)² je (2, 0): najmanjša vrednost 2 oz. 0 je
dosežena natanko pri x = 0 oz. x = 2 (premik v desno, čeprav smo 2 odšteli).
trditev: MAT-SS-2/transformacije-grafov#temeni
besedilo: »Graf se dvigne za $2$, teme parabole (njena najnižja točka) gre iz $(0, 0)$ v $(0, 2)$. V četrtem stolpcu so ista števila $0, 1, 4$ kot pri $x^2$, le dve vrstici niže: najmanjša vrednost $0$ je zdaj pri $x = 2$.« -/
theorem temeni :
    (∀ x : ℝ, 2 ≤ x ^ 2 + 2 ∧ (x ^ 2 + 2 = 2 ↔ x = 0)) ∧
    (∀ x : ℝ, 0 ≤ (x - 2) ^ 2 ∧ ((x - 2) ^ 2 = 0 ↔ x = 2)) := by
  refine ⟨fun x => ⟨by nlinarith [sq_nonneg x], ?_⟩, fun x => ⟨sq_nonneg _, ?_⟩⟩
  · constructor
    · intro h; exact pow_eq_zero_iff (n := 2) (by norm_num) |>.mp (by linarith)
    · rintro rfl; norm_num
  · constructor
    · intro h; have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h; linarith
    · rintro rfl; norm_num

/-- Zakaj se tega učimo: krivulja m(t) = −2(t − 1)² + 7, premaknjena za 2 uri v desno, ima vrh pri t = 3 (ob
10.00) in je pri t = 4 (ob 11.00) spet 5; sobotna vrednost ob 10.00 (t = 3) je enaka običajni ob 8.00 (t = 1).
trditev: MAT-SS-2/transformacije-grafov#uvod
besedilo: »Krivulja je ista, samo **premaknjena** za $2$ uri v desno: vrh bo ob 10.00, ob 11.00 bo sladkor spet pri $5$.« -/
theorem uvod :
    (∀ t : ℝ, -2 * ((t - 2) - 1) ^ 2 + 7 ≤ 7 ∧ (-2 * ((t - 2) - 1) ^ 2 + 7 = 7 ↔ t = 3)) ∧
    -2 * (((4:ℝ) - 2) - 1) ^ 2 + 7 = 5 ∧ -2 * (((3:ℝ) - 2) - 1) ^ 2 + 7 = -2 * ((1:ℝ) - 1) ^ 2 + 7 := by
  refine ⟨fun t => ⟨by nlinarith [sq_nonneg (t - 2 - 1)], ⟨fun h => ?_, by rintro rfl; norm_num⟩⟩, by norm_num,
    by norm_num⟩
  have h2 : (t - 2 - 1) ^ 2 = 0 := by linarith
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h2; linarith

/-- Razlaga, splošno pravilo »Vse skupaj« (in Povzetek, Ustno vprašanje 1): graf g(x) = a·f(x − p) + q je
slika grafa f pri preslikavi (x, y) ↦ (x + p, a·y + q). Velja za vse a, p, q.
trditev: MAT-SS-2/transformacije-grafov#vse-skupaj
besedilo: »Točka $(x, y)$ grafa $f$ preide v $(x + p,\ ay + q)$.« -/
theorem vse_skupaj (f : ℝ → ℝ) (a p q : ℝ) :
    graf (fun x => a * f (x - p) + q) = (fun P : ℝ × ℝ => (P.1 + p, a * P.2 + q)) '' graf f := by
  ext ⟨x, y⟩
  simp only [graf, mem_ofPred_eq, mem_image, Prod.exists, Prod.mk.injEq]
  constructor
  · intro h
    exact ⟨x - p, f (x - p), rfl, by ring, h.symm⟩
  · rintro ⟨u, v, hv, hx, hy⟩
    subst hx hy hv
    simp

/-- Preslikava točk (x, y) ↦ (x + p, ay + q). -/
def pres (a p q : ℝ) (P : ℝ × ℝ) : ℝ × ℝ := (P.1 + p, a * P.2 + q)

/-- Teme (najnižja točka grafa): P leži na grafu, povsod drugje je vrednost večja. -/
def Teme (f : ℝ → ℝ) (P : ℝ × ℝ) : Prop := P ∈ graf f ∧ ∀ x, x ≠ P.1 → P.2 < f x

/-- Vrh (najvišja točka grafa): P leži na grafu, povsod drugje je vrednost manjša. -/
def Vrh (f : ℝ → ℝ) (P : ℝ × ℝ) : Prop := P ∈ graf f ∧ ∀ x, x ≠ P.1 → f x < P.2

/-- Pomožna trditev: če je g(x) = a·f(x − p) + q, je graf g slika grafa f pri `pres a p q`.
pomozno -/
theorem graf_pres {f g : ℝ → ℝ} (a p q : ℝ) (h : ∀ x, g x = a * f (x - p) + q) : graf g = pres a p q '' graf f := by
  rw [funext h]; exact vse_skupaj f a p q

/-- Pomožna trditev: graf določa funkcijo.
pomozno -/
theorem graf_inj {f g : ℝ → ℝ} (h : graf f = graf g) : f = g := by
  funext x
  have k : (x, f x) ∈ graf g := h ▸ (rfl : (x, f x).2 = f (x, f x).1)
  exact k

/-- Pomožna trditev: a(x − p)² + q ima za a > 0 teme, za a < 0 vrh v (p, q).
pomozno -/
theorem teme_kv {g : ℝ → ℝ} (a p q : ℝ) (h : ∀ x, g x = a * (x - p) ^ 2 + q) :
    (0 < a → Teme g (p, q)) ∧ (a < 0 → Vrh g (p, q)) := by
  have m : (p, q) ∈ graf g := by change q = g p; rw [h]; ring
  have s : ∀ x, x ≠ p → 0 < (x - p) ^ 2 := fun x hx => by have := sub_ne_zero.2 hx; positivity
  refine ⟨fun ha => ⟨m, fun x hx => ?_⟩, fun ha => ⟨m, fun x hx => ?_⟩⟩ <;> have := s x hx <;> simp only [h] <;> nlinarith

/-- Pomožna trditev: a|kx − p| + q (k ≠ 0) ima za a > 0 teme, za a < 0 vrh v (p/k, q).
pomozno -/
theorem teme_abs {g : ℝ → ℝ} (a k p q : ℝ) (hk : k ≠ 0) (h : ∀ x, g x = a * |k * x - p| + q) :
    (0 < a → Teme g (p / k, q)) ∧ (a < 0 → Vrh g (p / k, q)) := by
  have m : (p / k, q) ∈ graf g := by change q = g (p / k); rw [h, mul_div_cancel₀ _ hk]; simp
  have s : ∀ x, x ≠ p / k → 0 < |k * x - p| := fun x hx => abs_pos.2 fun e => hx (by field_simp; linarith)
  refine ⟨fun ha => ⟨m, fun x hx => ?_⟩, fun ha => ⟨m, fun x hx => ?_⟩⟩ <;> have := s x hx <;> simp only [h] <;> nlinarith

/-- Razlaga, začetek: (x − 2)² ni graf x², premaknjen za 2 v levo; premaknjen je za 2 v desno.
trditev: MAT-SS-2/transformacije-grafov#ni-levo
besedilo: »v predpisu $(x - 2)^2$ stoji minus, torej se graf $x^2$ premakne za $2$ v levo. Zveni logično, a je narobe.« -/
theorem ni_levo : graf (fun x => (x - 2) ^ 2) ≠ (fun P : ℝ × ℝ => (P.1 - 2, P.2)) '' graf (fun x => x ^ 2) ∧
    graf (fun x => (x - 2) ^ 2) = (fun P : ℝ × ℝ => (P.1 + 2, P.2)) '' graf (fun x => x ^ 2) := by
  constructor
  · intro h
    have k : ((-2:ℝ), (0:ℝ)) ∈ graf (fun x => (x - 2) ^ 2) := by rw [h]; exact ⟨(0, 0), by norm_num [graf], by norm_num⟩
    norm_num [graf] at k
  · simpa only [one_mul, add_zero] using vse_skupaj (fun x => x ^ 2) 1 2 0

/-- Razlaga »Vzporedni premik« in seznam preslikav: f(x) + q da (x, y) ↦ (x, y + q), f(x − p) da
(x, y) ↦ (x + p, y).
trditev: MAT-SS-2/transformacije-grafov#premika
besedilo: »$f(x) + q$: $(x, y) \to (x,\ y + q)$, premik navpično; - $f(x - p)$: $(x, y) \to (x + p,\ y)$, premik vodoravno;« -/
theorem premika (f : ℝ → ℝ) (p q : ℝ) :
    graf (fun x => f x + q) = (fun P : ℝ × ℝ => (P.1, P.2 + q)) '' graf f ∧
    graf (fun x => f (x - p)) = (fun P : ℝ × ℝ => (P.1 + p, P.2)) '' graf f := by
  constructor
  · have := vse_skupaj f 1 0 q
    simp only [sub_zero, one_mul, add_zero] at this
    exact this
  · have := vse_skupaj f 1 p 0
    simp only [one_mul, add_zero] at this
    exact this

/-- Razlaga, navpični premik: graf f(x) + q je graf f, premaknjen za q navzgor (q > 0: vrednosti so večje), za q < 0 navzdol.
trditev: MAT-SS-2/transformacije-grafov#premik-q
besedilo: »$g(x) = f(x) + q$ premakne graf za $q$ navzgor (pri $q < 0$ navzdol);« -/
theorem premik_q (f : ℝ → ℝ) (q : ℝ) : graf (fun x => f x + q) = (fun P : ℝ × ℝ => (P.1, P.2 + q)) '' graf f ∧
    (0 < q → ∀ x, f x < f x + q) ∧ (q < 0 → ∀ x, f x + q < f x) :=
  ⟨(premika f 0 q).1, fun h x => by linarith, fun h x => by linarith⟩
/-- Predpostavke trditve `premik_q` se dajo izpolniti. -/
example := And.intro ((premik_q (fun x => x ^ 2) 2).2.1 (by norm_num) 1) ((premik_q (fun x => x ^ 2) (-2)).2.2 (by norm_num) 1)

/-- Razlaga, vodoravni premik: graf f(x − p) je graf f, premaknjen za p v desno (p > 0: x + p > x), za p < 0 v levo.
trditev: MAT-SS-2/transformacije-grafov#premik-p
besedilo: »$g(x) = f(x - p)$ premakne graf za $p$ v desno (pri $p < 0$ v levo).« -/
theorem premik_p (f : ℝ → ℝ) (p : ℝ) : graf (fun x => f (x - p)) = (fun P : ℝ × ℝ => (P.1 + p, P.2)) '' graf f ∧
    (0 < p → ∀ x : ℝ, x < x + p) ∧ (p < 0 → ∀ x : ℝ, x + p < x) :=
  ⟨(premika f p 0).2, fun h x => by linarith, fun h x => by linarith⟩
/-- Predpostavke trditve `premik_p` se dajo izpolniti. -/
example := And.intro ((premik_p (fun x => x ^ 2) 2).2.1 (by norm_num) 1) ((premik_p (fun x => x ^ 2) (-3)).2.2 (by norm_num) 1)

/-- Povzetek: (x, y) je na grafu f natanko tedaj, ko je (x, y + q) na grafu f + q; za q < 0 je y + q < y.
trditev: MAT-SS-2/transformacije-grafov#povzetek-q
besedilo: »$f(x) + q$: **premik** za $q$ navzgor ($q < 0$: navzdol).« -/
theorem povzetek_q (f : ℝ → ℝ) (q x y : ℝ) : ((x, y) ∈ graf f ↔ (x, y + q) ∈ graf (fun x => f x + q)) ∧ (q < 0 → y + q < y) :=
  ⟨(add_left_inj q).symm, fun h => by linarith⟩
/-- Predpostavke trditve `povzetek_q` se dajo izpolniti. -/
example := (povzetek_q (fun x => x ^ 2) (-1) 2 4).2 (by norm_num)

/-- Povzetek: (x, y) je na grafu f natanko tedaj, ko je (x + p, y) na grafu f(x − p); za p < 0 je x + p < x (v levo, čeprav
v oklepaju −p prištejemo).
trditev: MAT-SS-2/transformacije-grafov#povzetek-p
besedilo: »$f(x - p)$: premik za $p$ v desno ($p < 0$: v levo); sprememba v oklepaju deluje »obratno«.« -/
theorem povzetek_p (f : ℝ → ℝ) (p x y : ℝ) : ((x, y) ∈ graf f ↔ (x + p, y) ∈ graf (fun x => f (x - p))) ∧
    (0 < p → x < x + p ∧ x - p < x) ∧ (p < 0 → x + p < x ∧ x < x - p) := by
  refine ⟨?_, fun h => ⟨by linarith, by linarith⟩, fun h => ⟨by linarith, by linarith⟩⟩
  change y = f x ↔ y = f (x + p - p); rw [add_sub_cancel_right]
/-- Predpostavke trditve `povzetek_p` se dajo izpolniti. -/
example := And.intro ((povzetek_p (fun x => x ^ 2) 1 2 4).2.1 (by norm_num)) ((povzetek_p (fun x => x ^ 2) (-1) 2 4).2.2 (by norm_num))

/-- Ustno vprašanje 1: (x, y) → (x, y + q) pri f(x) + q (q > 0: vrednost se poveča); g(x) = f(x − p) ima pri x + p vrednost f(x),
(x, y) → (x + p, y); (x − 2)² ima teme pri x = 2, kjer je x − 2 = 0.
trditev: MAT-SS-2/transformacije-grafov#ustno1
besedilo: »Pri $f(x) + q$ se vsaka vrednost poveča za $q$, točka $(x, y)$ preide v $(x, y + q)$ in graf se premakne za $q$ enot navzgor. Funkcija $g(x) = f(x - p)$ pri vhodu $x$ izračuna isto vrednost, kot jo $f$ izračuna pri $x - p$. Vrednost, ki jo ima $f$ pri neki abscisi, ima $g$ zato šele $p$ enot bolj desno, točka $(x, y)$ preide v $(x + p, y)$ in graf se premakne za $p$ enot v desno. Pri $(x - 2)^2$ je na primer teme pri $x = 2$, kjer je oklepaj enak $0$.« -/
theorem ustno1 (f : ℝ → ℝ) (p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    (∀ x, f x < f x + q) ∧ graf (fun x => f x + q) = (fun P : ℝ × ℝ => (P.1, P.2 + q)) '' graf f ∧
    (∀ x, (fun x => f (x - p)) (x + p) = f x ∧ x < x + p) ∧
    graf (fun x => f (x - p)) = (fun P : ℝ × ℝ => (P.1 + p, P.2)) '' graf f ∧
    Teme (fun x => (x - 2) ^ 2) (2, 0) ∧ ∀ x : ℝ, x - 2 = 0 ↔ x = 2 :=
  ⟨(premik_q f q).2.1 hq, (premika f p q).1, fun x => ⟨by simp only [add_sub_cancel_right], by linarith⟩, (premika f p q).2,
    (teme_kv 1 2 0 fun x => by ring).1 one_pos, fun _ => sub_eq_zero⟩
/-- Predpostavke trditve `ustno1` se dajo izpolniti. -/
example := ustno1 (fun x => x ^ 2) 2 1 (by norm_num) (by norm_num)

/-- Razlaga »Zrcaljenje« in seznam preslikav: −f(x) da (x, y) ↦ (x, −y), f(−x) da (x, y) ↦ (−x, y),
a·f(x) da (x, y) ↦ (x, a·y).
trditev: MAT-SS-2/transformacije-grafov#zrcaljenji-razteg
besedilo: »$-f(x)$: $(x, y) \to (x,\ -y)$, zrcaljenje čez os $x$; - $f(-x)$: $(x, y) \to (-x,\ y)$, zrcaljenje čez os $y$; - $a \cdot f(x)$: $(x, y) \to (x,\ ay)$, razteg navpično;« -/
theorem zrcaljenji_razteg (f : ℝ → ℝ) (a : ℝ) :
    graf (fun x => -f x) = (fun P : ℝ × ℝ => (P.1, -P.2)) '' graf f ∧
    graf (fun x => f (-x)) = (fun P : ℝ × ℝ => (-P.1, P.2)) '' graf f ∧
    graf (fun x => a * f x) = (fun P : ℝ × ℝ => (P.1, a * P.2)) '' graf f := by
  refine ⟨?_, ?_, ?_⟩
  · have := vse_skupaj f (-1) 0 0
    simp only [sub_zero, add_zero, neg_one_mul] at this
    exact this
  · ext ⟨x, y⟩
    simp only [graf, mem_ofPred_eq, mem_image, Prod.exists, Prod.mk.injEq]
    constructor
    · intro h; exact ⟨-x, y, h, neg_neg x, rfl⟩
    · rintro ⟨u, v, hv, hx, hy⟩; subst hx hy hv; simp
  · have := vse_skupaj f a 0 0
    simp only [sub_zero, add_zero] at this
    exact this

/-- Razlaga, −f(x): (x, y) → (x, −y); −x² ima v (0, 0) najvišjo točko (parabola je obrnjena navzdol).
trditev: MAT-SS-2/transformacije-grafov#zrcalo-x
besedilo: »**Zrcaljenje čez os $x$.** Pri $g(x) = -f(x)$ vsaka vrednost spremeni predznak. Točka $(x, y)$ preide v $(x, -y)$, parabola $x^2$ se obrne navzdol.« -/
theorem zrcalo_x (f : ℝ → ℝ) : graf (fun x => -f x) = (fun P : ℝ × ℝ => (P.1, -P.2)) '' graf f ∧
    (∀ x y, (x, y) ∈ graf f ↔ (x, -y) ∈ graf (fun x => -f x)) ∧ Teme (fun x => x ^ 2) (0, 0) ∧
    Vrh (fun x => -x ^ 2) (0, 0) :=
  ⟨(zrcaljenji_razteg f 1).1, fun _ _ => neg_inj.symm, (teme_kv 1 0 0 fun x => by ring).1 one_pos,
    (teme_kv (-1) 0 0 fun x => by ring).2 (by norm_num)⟩

/-- Razlaga, f(−x): (x, y) → (−x, y); √x obstaja (r ≥ 0, r² = x) natanko za x ≥ 0, √(−x) natanko za x ≤ 0.
trditev: MAT-SS-2/transformacije-grafov#zrcalo-y
besedilo: »**Zrcaljenje čez os $y$.** Pri $g(x) = f(-x)$ ima $g$ pri $x$ tisto, kar je $f$ imela pri $-x$. Točka $(x, y)$ preide v $(-x, y)$. Graf $\sqrt{x}$ leži desno od osi $y$, graf $\sqrt{-x}$ pa levo, saj je definiran za $x \le 0$.« -/
theorem zrcalo_y (f : ℝ → ℝ) : graf (fun x => f (-x)) = (fun P : ℝ × ℝ => (-P.1, P.2)) '' graf f ∧
    (∀ x y, (x, y) ∈ graf f ↔ (-x, y) ∈ graf (fun x => f (-x))) ∧ (∀ x : ℝ, (∃ r : ℝ, 0 ≤ r ∧ r ^ 2 = x) ↔ 0 ≤ x) ∧
    ∀ x : ℝ, (∃ r : ℝ, 0 ≤ r ∧ r ^ 2 = -x) ↔ x ≤ 0 := by
  have k : ∀ x : ℝ, (∃ r : ℝ, 0 ≤ r ∧ r ^ 2 = x) ↔ 0 ≤ x := fun x =>
    ⟨fun ⟨r, _, h⟩ => h ▸ sq_nonneg r, fun h => ⟨√x, Real.sqrt_nonneg x, Real.sq_sqrt h⟩⟩
  refine ⟨(zrcaljenji_razteg f 1).2.1, fun x y => ?_, k, fun x => (k (-x)).trans neg_nonneg⟩
  change y = f x ↔ y = f (-(-x)); rw [neg_neg]

/-- Ustno vprašanje 2: −f(x): (x, y) → (x, −y); f(−x): (x, y) → (−x, y); graf f(−x) je enak grafu f natanko za sodo f, npr.
x² in |x|.
trditev: MAT-SS-2/transformacije-grafov#ustno2
besedilo: »Pri $-f(x)$ vsaka vrednost spremeni predznak, točka $(x, y)$ preide v $(x, -y)$ in graf se zrcali čez os $x$. Pri $f(-x)$ se spremeni predznak vhoda, točka $(x, y)$ preide v $(-x, y)$ in graf se zrcali čez os $y$. Graf sode funkcije, na primer $x^2$ ali $|x|$, se pri zrcaljenju čez os $y$ ne spremeni, ker velja $f(-x) = f(x)$.« -/
theorem ustno2 (f : ℝ → ℝ) : graf (fun x => -f x) = (fun P : ℝ × ℝ => (P.1, -P.2)) '' graf f ∧
    graf (fun x => f (-x)) = (fun P : ℝ × ℝ => (-P.1, P.2)) '' graf f ∧
    (graf (fun x => f (-x)) = graf f ↔ ∀ x, f (-x) = f x) ∧ graf (fun x => (-x) ^ 2) = graf (fun x => x ^ 2) ∧
    graf (fun x => |(-x)|) = graf (fun x => |x|) :=
  ⟨(zrcaljenji_razteg f 1).1, (zrcaljenji_razteg f 1).2.1, ⟨fun h => congrFun (graf_inj h), fun h => by rw [funext h]⟩,
    by simp only [neg_sq], by simp only [abs_neg]⟩

/-- Razlaga, a·f(x): (x, y) → (x, ay); za a > 1 so točke (y ≠ 0) dlje od osi x in razlike vrednosti a-krat večje (strmejši),
za 0 < a < 1 bliže; za a < 0 je graf razteg s faktorjem |a| in zrcaljenje čez os x.
trditev: MAT-SS-2/transformacije-grafov#razteg-a
besedilo: »**Raztezanje v smeri osi $y$.** Pri $g(x) = a \cdot f(x)$ z $a > 0$ se vsaka vrednost pomnoži z $a$: točka $(x, y)$ preide v $(x, ay)$. Pri $a > 1$ se graf raztegne stran od osi $x$ in postane strmejši; pri $0 < a < 1$ se skrči proti osi $x$. Pri negativnem $a$ se graf raztegne ali skrči s faktorjem $|a|$ in še zrcali čez os $x$.« -/
theorem razteg_a (f : ℝ → ℝ) (a : ℝ) : graf (fun x => a * f x) = (fun P : ℝ × ℝ => (P.1, a * P.2)) '' graf f ∧
    (1 < a → ∀ y ≠ 0, |y| < |a * y|) ∧ (∀ x₁ x₂, a * f x₁ - a * f x₂ = a * (f x₁ - f x₂)) ∧
    (0 < a → a < 1 → ∀ y ≠ 0, |a * y| < |y|) ∧
    (a < 0 → graf (fun x => a * f x) =
      (fun P : ℝ × ℝ => (P.1, -P.2)) '' ((fun P : ℝ × ℝ => (P.1, |a| * P.2)) '' graf f)) := by
  refine ⟨(zrcaljenji_razteg f a).2.2, fun h y hy => ?_, fun _ _ => by ring, fun h h' y hy => ?_, fun h => ?_⟩
  · rw [abs_mul, abs_of_pos (by linarith : 0 < a)]; nlinarith [abs_pos.2 hy]
  · rw [abs_mul, abs_of_pos h]; nlinarith [abs_pos.2 hy]
  · rw [← (zrcaljenji_razteg f |a|).2.2, ← (zrcaljenji_razteg _ 1).1, abs_of_neg h]; simp only [neg_mul, neg_neg]
/-- Predpostavke trditve `razteg_a` se dajo izpolniti. -/
example := (⟨(razteg_a (fun x => x ^ 2) 2).2.1 (by norm_num) 3 (by norm_num),
  (razteg_a (fun x => x ^ 2) (1 / 2)).2.2.2.1 (by norm_num) (by norm_num) 3 (by norm_num),
  (razteg_a (fun x => x ^ 2) (-2)).2.2.2.2 (by norm_num)⟩ : _ ∧ _ ∧ _)

/-- Povzetek: pri a > 0 je (x, y) na grafu f natanko tedaj, ko je (x, ay) na grafu a·f; razlika dveh različnih vrednosti je pri
a > 1 večja (strmejši), pri 0 < a < 1 manjša (položnejši).
trditev: MAT-SS-2/transformacije-grafov#povzetek-a
besedilo: »$a \cdot f(x)$ z $a > 0$: **razteg** v smeri osi $y$ ($a > 1$ strmejši, $0 < a < 1$ položnejši).« -/
theorem povzetek_a (f : ℝ → ℝ) (a : ℝ) (ha : 0 < a) : (∀ x y, (x, y) ∈ graf f ↔ (x, a * y) ∈ graf (fun x => a * f x)) ∧
    ∀ x₁ x₂, f x₁ < f x₂ → (a > 1 ↔ f x₂ - f x₁ < a * f x₂ - a * f x₁) ∧ (a < 1 ↔ a * f x₂ - a * f x₁ < f x₂ - f x₁) := by
  refine ⟨fun x y => (mul_right_inj' ha.ne').symm, fun x₁ x₂ h => ⟨⟨fun k => ?_, fun k => ?_⟩, ⟨fun k => ?_, fun k => ?_⟩⟩⟩
  · nlinarith
  · by_contra n; nlinarith [not_lt.1 n]
  · nlinarith
  · by_contra n; nlinarith [not_lt.1 n]
/-- Predpostavke trditve `povzetek_a` se dajo izpolniti. -/
example := (povzetek_a (fun x => x ^ 2) 2 (by norm_num)).2 1 2 (by norm_num)

/-- Postopek: pri a < 0 je razteg z a isto kot razteg z |a| in nato zrcaljenje čez os x: (x, ay) = (x, −(|a|y)).
trditev: MAT-SS-2/transformacije-grafov#postopek-a
besedilo: »Raztegni z $a$ (pri $a < 0$ še zrcali čez os $x$).« -/
theorem postopek_a (a : ℝ) : (∀ P : ℝ × ℝ, pres a 0 0 P = (P.1, a * P.2)) ∧
    (a < 0 → ∀ P : ℝ × ℝ, pres a 0 0 P = pres (-1) 0 0 (pres |a| 0 0 P)) :=
  ⟨fun P => by simp [pres], fun h P => by simp [pres, abs_of_neg h]⟩
/-- Predpostavke trditve `postopek_a` se dajo izpolniti. -/
example := (postopek_a (-2)).2 (by norm_num) (1, 1)

/-- Razlaga »Raztezanje v smeri osi x« in seznam preslikav: za k ≠ 0 (v lekciji k > 0) f(kx) da
(x, y) ↦ (x/k, y).
trditev: MAT-SS-2/transformacije-grafov#skrcitev
besedilo: »$f(kx)$: $(x, y) \to \left(\frac{x}{k},\ y\right)$, skrčitev vodoravno.« -/
theorem skrcitev (f : ℝ → ℝ) (k : ℝ) (hk : k ≠ 0) :
    graf (fun x => f (k * x)) = (fun P : ℝ × ℝ => (P.1 / k, P.2)) '' graf f := by
  ext ⟨x, y⟩
  simp only [graf, mem_ofPred_eq, mem_image, Prod.exists, Prod.mk.injEq]
  constructor
  · intro h; exact ⟨k * x, y, h, by field_simp, rfl⟩
  · rintro ⟨u, v, hv, hx, hy⟩
    subst hx hy hv
    congr 1; field_simp

/-- Predpostavka izreka `skrcitev` se da izpolniti (k = 2). -/
example : (2:ℝ) ≠ 0 := by norm_num
/-- Predpostavke trditve `skrcitev` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (2:ℝ) ≠ 0 := by norm_num
  skrcitev (hk := w)

/-- Razlaga, f(kx), k > 0: (x, y) → (x/k, y); za k > 1 so točke bliže osi y, za 0 < k < 1 dlje; g(x) = f(kx), kjer je kx k-krat dlje
od osi y; pri k = 2 je abscisa polovična. x² = 4 pri 2, (2x)² = 4 pri 1; (2x)² = 4x², zato sta grafa enaka.
trditev: MAT-SS-2/transformacije-grafov#skrcitev-k
besedilo: »**Raztezanje v smeri osi $x$.** Pri $g(x) = f(kx)$ s $k > 0$ se graf v vodoravni smeri skrči s faktorjem $k$ (pri $0 < k < 1$ se v resnici raztegne). Točka $(x, y)$ preide v $\left(\frac{x}{k}, y\right)$. Razlog je isti kot pri premiku: $g$ pri $x$ izračuna to, kar $f$ pri $kx$, torej $k$-krat dlje od osi $y$. Vsaka vrednost se zato pojavi $k$-krat bliže osi $y$. Tudi tu sprememba znotraj oklepaja deluje »obratno«: $k = 2$ graf stisne na polovico širine. Preizkus: $x^2$ doseže $4$ pri $x = 2$, $(2x)^2$ pa že pri $x = 1$. Pri paraboli je $(2x)^2 = 4x^2$: vodoravna skrčitev s faktorjem $2$ da isti graf kot navpični razteg s faktorjem $4$.« -/
theorem skrcitev_k (f : ℝ → ℝ) (k : ℝ) (hk : k > 0) :
    graf (fun x => f (k * x)) = (fun P : ℝ × ℝ => (P.1 / k, P.2)) '' graf f ∧
    (1 < k → ∀ x : ℝ, x ≠ 0 → |x / k| < |x|) ∧ (k < 1 → ∀ x : ℝ, x ≠ 0 → |x| < |x / k|) ∧ (∀ x, |k * x| = k * |x|) ∧
    ((2:ℝ) ^ 2 = 4 ∧ (2 * (1:ℝ)) ^ 2 = 4) ∧ (∀ x : ℝ, (2 * x) ^ 2 = 4 * x ^ 2) ∧
    graf (fun x => (2 * x) ^ 2) = graf (fun x => 4 * x ^ 2) := by
  have e : ∀ x : ℝ, (2 * x) ^ 2 = 4 * x ^ 2 := fun x => by ring
  refine ⟨skrcitev f k hk.ne', fun h x hx => ?_, fun h x hx => ?_, fun x => by rw [abs_mul, abs_of_pos hk], by norm_num, e,
    by simp only [e]⟩
  · rw [abs_div, abs_of_pos hk, div_lt_iff₀ hk]; nlinarith [abs_pos.2 hx]
  · rw [abs_div, abs_of_pos hk, lt_div_iff₀ hk]; nlinarith [abs_pos.2 hx]
/-- Predpostavke trditve `skrcitev_k` se dajo izpolniti. -/
example := And.intro ((skrcitev_k (fun x => x ^ 2) 2 (by norm_num)).2.1 (by norm_num) 3 (by norm_num))
  ((skrcitev_k (fun x => x ^ 2) (1 / 2) (by norm_num)).2.2.1 (by norm_num) 3 (by norm_num))

/-- Povzetek, f(kx), k > 0: vodoravne razdalje se delijo s k, višine ostanejo (skrčitev s faktorjem k).
trditev: MAT-SS-2/transformacije-grafov#povzetek-k
besedilo: »$f(kx)$ s $k > 0$: **skrčitev** v smeri osi $x$ s faktorjem $k$.« -/
theorem povzetek_k (f : ℝ → ℝ) (k : ℝ) (hk : k > 0) : graf (fun x => f (k * x)) = (fun P : ℝ × ℝ => (P.1 / k, P.2)) '' graf f ∧
    ∀ x₁ x₂ : ℝ, |x₁ / k - x₂ / k| = |x₁ - x₂| / k :=
  ⟨skrcitev f k hk.ne', fun x₁ x₂ => by rw [← sub_div, abs_div, abs_of_pos hk]⟩
/-- Predpostavke trditve `povzetek_k` se dajo izpolniti. -/
example := povzetek_k (fun x => x ^ 2) 2 (by norm_num)

/-- Ponovitev, f(kx), k > 0, po točkah: (x, y) je na grafu f natanko tedaj, ko je (x/k, y) na grafu f(kx).
trditev: MAT-SS-2/transformacije-grafov#ponovitev-k
besedilo: »$f(kx)$, $k > 0$: skrčitev v smeri osi $x$ s faktorjem $k$ (na pamet)« -/
theorem ponovitev_k (f : ℝ → ℝ) (k : ℝ) (hk : k > 0) (x y : ℝ) : (x, y) ∈ graf f ↔ (x / k, y) ∈ graf (fun x => f (k * x)) := by
  change y = f x ↔ y = f (k * (x / k)); rw [mul_div_cancel₀ _ hk.ne']
/-- Predpostavke trditve `ponovitev_k` se dajo izpolniti. -/
example := ponovitev_k (fun x => x ^ 2) 2 (by norm_num) 2 4

/-- Ustno vprašanje 3 (a, k > 0): a·f(x): (x, y) → (x, ay), za a > 1 dlje od osi x, za 0 < a < 1 bliže; f(kx): (x, y) → (x/k, y),
za k > 1 bliže osi y (ožji), za k < 1 dlje (širši).
trditev: MAT-SS-2/transformacije-grafov#ustno3
besedilo: »Pri $a \cdot f(x)$ se vsaka vrednost pomnoži z $a$ in točka $(x, y)$ preide v $(x, ay)$. Pri $a > 1$ se graf raztegne v smeri osi $y$, pri $0 < a < 1$ se skrči proti osi $x$. Pri $f(kx)$ točka $(x, y)$ preide v $\left(\frac{x}{k}, y\right)$, zato se graf v smeri osi $x$ skrči s faktorjem $k$. Pri $k > 1$ je graf ožji, pri $0 < k < 1$ pa širši.« -/
theorem ustno3 (f : ℝ → ℝ) (a k : ℝ) (ha : 0 < a) (hk : 0 < k) :
    graf (fun x => a * f x) = (fun P : ℝ × ℝ => (P.1, a * P.2)) '' graf f ∧
    (∀ y : ℝ, y ≠ 0 → (1 < a → |y| < |a * y|) ∧ (a < 1 → |a * y| < |y|)) ∧
    graf (fun x => f (k * x)) = (fun P : ℝ × ℝ => (P.1 / k, P.2)) '' graf f ∧
    (∀ x : ℝ, x ≠ 0 → (1 < k → |x / k| < |x|) ∧ (k < 1 → |x| < |x / k|)) :=
  ⟨(razteg_a f a).1, fun y hy => ⟨fun h => (razteg_a f a).2.1 h y hy, fun h => (razteg_a f a).2.2.2.1 ha h y hy⟩,
    skrcitev f k hk.ne', fun x hx => ⟨fun h => (skrcitev_k f k hk).2.1 h x hx, fun h => (skrcitev_k f k hk).2.2.1 h x hx⟩⟩
/-- Predpostavke trditve `ustno3` se dajo izpolniti (a = 2, k = 2 in a = k = 1/2). -/
example := (⟨((ustno3 (fun x => x ^ 2) 2 2 (by norm_num) (by norm_num)).2.1 3 (by norm_num)).1 (by norm_num),
  ((ustno3 (fun x => x ^ 2) (1 / 2) (1 / 2) (by norm_num) (by norm_num)).2.1 3 (by norm_num)).2 (by norm_num),
  ((ustno3 (fun x => x ^ 2) 2 2 (by norm_num) (by norm_num)).2.2.2 3 (by norm_num)).1 (by norm_num),
  ((ustno3 (fun x => x ^ 2) (1 / 2) (1 / 2) (by norm_num) (by norm_num)).2.2.2 3 (by norm_num)).2 (by norm_num)⟩ :
  _ ∧ _ ∧ _ ∧ _)

/-- Splošni predpis: g(x) = a·f(x − p) + q natanko tedaj, ko graf g dobimo iz grafa f po vrsti s premikom za p vodoravno, raztegom
z a in premikom za q navpično.
trditev: MAT-SS-2/transformacije-grafov#splosni
besedilo: »$$g(x) = a \cdot f(x - p) + q$$« -/
theorem splosni (f g : ℝ → ℝ) (a p q : ℝ) : (∀ x, g x = a * f (x - p) + q) ↔
    graf g = (fun P : ℝ × ℝ => (P.1, P.2 + q)) '' ((fun P : ℝ × ℝ => (P.1, a * P.2)) ''
      ((fun P : ℝ × ℝ => (P.1 + p, P.2)) '' graf f)) := by
  rw [← (premika f p 0).2, ← (zrcaljenji_razteg _ a).2.2, ← (premika _ 0 q).1]
  exact ⟨fun h => by rw [funext h], fun h => congrFun (graf_inj h)⟩

/-- Razlaga »Zakaj v desno?«: (x − 2)² pri x = 3 da 1² = 1, isto kot x² pri x = 1; pri p = 2 je g(x) = f(x − 2)
pri x enak f pri x − 2.
trditev: MAT-SS-2/transformacije-grafov#zakaj-desno
besedilo: »Funkcija $g$ pri $x$ izračuna to, kar je $f$ izračunala pri $x - p$, torej $p$ enot bolj levo. Vsaka vrednost grafa $f$ se zato pri $g$ pojavi $p$ enot bolj desno. S števili iz tabele, kjer je $p = 2$: pri $x = 3$ funkcija $(x - 2)^2$ izračuna $1^2 = 1$, torej isto kot $x^2$ pri $x = 1$.« -/
theorem zakaj_desno : ((3:ℝ) - 2) ^ 2 = 1 ^ 2 ∧ (1:ℝ) ^ 2 = 1 ∧
    ∀ (f : ℝ → ℝ) (x : ℝ), (fun t => f (t - 2)) x = f (x - 2) :=
  ⟨by norm_num, by norm_num, fun _ _ => rfl⟩

/-- Razlaga, slika z drsnikoma in Povzetek: za a > 0 ima a(x − p)² + q najmanjšo vrednost q natanko pri
x = p (teme (p, q)); pri p = 0, q = 0 je (x + 0)² + 0 = x².
trditev: MAT-SS-2/transformacije-grafov#teme-parabole
besedilo: »$g(x) = a(x - p)^2 + q$, teme je v $(p, q)$« -/
theorem teme_parabole (a p q : ℝ) (ha : 0 < a) :
    (∀ x, q ≤ a * (x - p) ^ 2 + q) ∧ (∀ x, a * (x - p) ^ 2 + q = q ↔ x = p) ∧
    (∀ x : ℝ, (x + 0) ^ 2 + 0 = x ^ 2) := by
  refine ⟨fun x => by nlinarith [sq_nonneg (x - p)], fun x => ⟨fun h => ?_, by rintro rfl; ring⟩,
    fun x => by ring⟩
  have h2 : a * (x - p) ^ 2 = 0 := by linarith
  rcases mul_eq_zero.mp h2 with h3 | h3
  · linarith
  · have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h3; linarith

/-- Predpostavka izreka `teme_parabole` se da izpolniti (a = 1). -/
example : (0:ℝ) < 1 := one_pos
/-- Predpostavke trditve `teme_parabole` se dajo izpolniti: izrek, uporabljen na primeru. -/
example :=
  have w : (0:ℝ) < 1 := one_pos
  teme_parabole (ha := w)

/-- Običajen dan: krvni sladkor t ur po 7.00, m(t) = −2(t − 1)² + 7. -/
noncomputable def m (t : ℝ) : ℝ := -2 * (t - 1) ^ 2 + 7

/-- Razlaga s števili: (x − 2)² je pri x = 3 enako 1² = 1, kolikor je x² pri 1; sobotni sladkor m(t − 2) ob 10.00 (t = 3) je
enak običajnemu ob 8.00 (t = 1).
trditev: MAT-SS-2/transformacije-grafov#stevili
besedilo: »S števili iz tabele, kjer je $p = 2$: pri $x = 3$ funkcija $(x - 2)^2$ izračuna $1^2 = 1$, torej isto kot $x^2$ pri $x = 1$. Enako je pri Tinetu: sobotni sladkor ob 10.00 je tak kot običajni ob 8.00.« -/
theorem stevili : ((3:ℝ) - 2) ^ 2 = 1 ^ 2 ∧ (1:ℝ) ^ 2 = 1 ∧ (fun x : ℝ => (x - 2) ^ 2) 3 = (fun x : ℝ => x ^ 2) 1 ∧
    (7:ℝ) + 3 = 10 ∧ (7:ℝ) + 1 = 8 ∧ (fun t => m (t - 2)) 3 = m 1 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [m]⟩

/-- Slika z drsnikoma: (x − 2)² + 1 ima teme v (2, 1); splošno je teme (x − p)² + q v (p, q).
trditev: MAT-SS-2/transformacije-grafov#drsnika
besedilo: »Na spodnji sliki je parabola $y = (x - p)^2 + q$ pri $p = 2$ in $q = 1$, s temenom v $(2, 1)$« -/
theorem drsnika : Teme (fun x => (x - 2) ^ 2 + 1) (2, 1) ∧ ∀ p q : ℝ, Teme (fun x => (x - p) ^ 2 + q) (p, q) :=
  ⟨(teme_kv 1 2 1 fun x => by ring).1 one_pos, fun p q => (teme_kv 1 p q fun x => by ring).1 one_pos⟩

/-- Razlaga, Premisli 1: (x + 3)² − 1 = (x − (−3))² + (−1), teme (−3, −1) (p = −3: 3 v levo, 1 navzdol);
preizkus pri x = −3: 0² − 1 = −1.
trditev: MAT-SS-2/transformacije-grafov#premisli1
besedilo: »V $(-3, -1)$. Ker je $x + 3 = x - (-3)$, je $p = -3$, premik za $3$ v levo, nato $1$ navzdol. Preizkus: pri $x = -3$ je $0^2 - 1 = -1$.« -/
theorem premisli1 :
    (∀ x : ℝ, (x + 3) ^ 2 - 1 = 1 * (x - (-3)) ^ 2 + (-1)) ∧ (∀ x : ℝ, -1 ≤ (x + 3) ^ 2 - 1) ∧
    (∀ x : ℝ, (x + 3) ^ 2 - 1 = -1 ↔ x = -3) ∧ ((-3:ℝ) + 3) ^ 2 - 1 = -1 := by
  obtain ⟨h1, h2, _⟩ := teme_parabole 1 (-3) (-1) one_pos
  refine ⟨fun x => by ring, fun x => ?_, fun x => ?_, by norm_num⟩
  · have := h1 x; linarith [show (x + 3) ^ 2 - 1 = 1 * (x - (-3)) ^ 2 + (-1) by ring]
  · rw [show (x + 3) ^ 2 - 1 = 1 * (x - (-3)) ^ 2 + (-1) by ring]; exact h2 x

/-- Razlaga, zrcaljenje (slika): točka (4, 2) leži na √x; minus zunaj jo pošlje v (4, −2) na −√x, minus
znotraj v (−4, 2) na √(−x); √(−x) je (realno) definiran natanko za x ≤ 0.
trditev: MAT-SS-2/transformacije-grafov#zrcaljenje-korena
besedilo: »Graf $\sqrt{x}$ leži desno od osi $y$, graf $\sqrt{-x}$ pa levo, saj je definiran za $x \le 0$. Na sliki sledi točki $(4, 2)$ grafa $\sqrt{x}$: minus zunaj jo pošlje v $(4, -2)$, minus znotraj v $(-4, 2)$.« -/
theorem zrcaljenje_korena : √(4:ℝ) = 2 ∧ -√(4:ℝ) = -2 ∧ √(-(-4):ℝ) = 2 ∧ ∀ x : ℝ, 0 ≤ -x ↔ x ≤ 0 := by
  have h : √(4:ℝ) = 2 := by
    rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨h, by rw [h], by rw [neg_neg, h], fun x => neg_nonneg⟩

/-- Razlaga »Raztezanje v smeri osi y« (slika z drsnikom a): točka (1, 1) grafa |x| preide v (1, a), pri a = 2
v (1, 2); konica (0, 0) miruje (a·0 = 0); pri a = 1 se grafa pokrijeta, pri a = 0 je graf os x; za |a| ≥ 1 je
|a·y| ≥ |y| (stran od osi x), za |a| ≤ 1 je |a·y| ≤ |y| (proti osi x); pri a < 0 je a·y = −(|a|·y) (razteg s faktorjem |a| in zrcaljenje čez
os x).
trditev: MAT-SS-2/transformacije-grafov#razteg-y
besedilo: »točka $(x, y)$ preide v $(x, ay)$. Pri $a > 1$ se graf raztegne stran od osi $x$ in postane strmejši; pri $0 < a < 1$ se skrči proti osi $x$. Pri negativnem $a$ se graf raztegne ali skrči s faktorjem $|a|$ in še zrcali čez os $x$. Spodnja slika kaže $y = a \cdot |x|$ pri $a = 2$: točka $(1, 1)$ osnovnega grafa se dvigne v $(1, 2)$. V aplikaciji povleci drsnik $a$ od $2$ proti $0$ in naprej do $-3$. Opazi tri stvari: točka ostane na navpičnici $x = 1$, pri $a$ med $0$ in $1$ je graf položnejši od osnovnega, pri negativnem $a$ pa se »V« obrne navzdol. Vmes sta dva mejna primera: pri $a = 1$ se grafa pokrijeta, pri $a = 0$ se graf splošči v os $x$, ker so vse vrednosti $0$. Konica v $(0, 0)$ ves čas miruje, ker je $a \cdot 0 = 0$.« -/
theorem razteg_y (a : ℝ) :
    a * |(1:ℝ)| = a ∧ 2 * |(1:ℝ)| = 2 ∧ a * |(0:ℝ)| = 0 ∧ (∀ x : ℝ, 1 * |x| = |x|) ∧
    (∀ x : ℝ, 0 * |x| = 0) ∧ (1 ≤ |a| → ∀ y : ℝ, |y| ≤ |a * y|) ∧ (|a| ≤ 1 → ∀ y : ℝ, |a * y| ≤ |y|) ∧
    (a < 0 → ∀ y : ℝ, a * y = -(|a| * y)) := by
  refine ⟨by simp, by simp, by simp, fun x => one_mul _, fun x => zero_mul _, fun h y => ?_, fun h y => ?_,
    fun h y => by rw [abs_of_neg h]; ring⟩
  · rw [abs_mul]; nlinarith [abs_nonneg y]
  · rw [abs_mul]; nlinarith [abs_nonneg y]

/-- Slika a|x|: (1, 1) gre pri a = 2 v (1, 2), pri vsakem a v (1, a); za 0 < a < 1 je graf nižji (položnejši), za a < 0 ima v (0, 0)
vrh (obrnjen navzdol); pri a = 1 je graf enak |x|, pri a = 0 os x; (0, 0) je vedno na grafu (a · 0 = 0).
trditev: MAT-SS-2/transformacije-grafov#slika-a
besedilo: »Spodnja slika kaže $y = a \cdot |x|$ pri $a = 2$: točka $(1, 1)$ osnovnega grafa se dvigne v $(1, 2)$. V aplikaciji povleci drsnik $a$ od $2$ proti $0$ in naprej do $-3$. Opazi tri stvari: točka ostane na navpičnici $x = 1$, pri $a$ med $0$ in $1$ je graf položnejši od osnovnega, pri negativnem $a$ pa se »V« obrne navzdol. Vmes sta dva mejna primera: pri $a = 1$ se grafa pokrijeta, pri $a = 0$ se graf splošči v os $x$, ker so vse vrednosti $0$. Konica v $(0, 0)$ ves čas miruje, ker je $a \cdot 0 = 0$.« -/
theorem slika_a (a : ℝ) : pres 2 0 0 (1, 1) = (1, 2) ∧ ((1:ℝ), (2:ℝ)) ∈ graf (fun x => 2 * |x|) ∧
    (1, a) ∈ graf (fun x => a * |x|) ∧ (0 < a → a < 1 → ∀ x : ℝ, x ≠ 0 → a * |x| < |x|) ∧
    (a < 0 → Vrh (fun x => a * |x|) (0, 0)) ∧ graf (fun x => 1 * |x|) = graf (fun x => |x|) ∧
    graf (fun x => 0 * |x|) = {P | P.2 = 0} ∧ (0, 0) ∈ graf (fun x => a * |x|) ∧ a * 0 = 0 := by
  refine ⟨by norm_num [pres], by norm_num [graf], by simp [graf], fun h h' x hx => ?_, fun h => ?_, by simp only [one_mul],
    by simp only [zero_mul]; rfl, by simp [graf], mul_zero a⟩
  · nlinarith [abs_pos.2 hx]
  · have := (teme_abs (g := fun x => a * |x|) a 1 0 0 one_ne_zero fun x => by simp).2 h
    simpa using this
/-- Predpostavke trditve `slika_a` se dajo izpolniti. -/
example := And.intro ((slika_a (1 / 2)).2.2.2.1 (by norm_num) (by norm_num) 1 (by norm_num)) ((slika_a (-3)).2.2.2.2.1 (by norm_num))

/-- Razlaga »Raztezanje v smeri osi x«: x² doseže 4 pri x = 2, (2x)² že pri x = 1; (2x)² = 4x². Slika s
√(kx): za k > 0 in x ≥ 0 je √(kx) = 2 natanko pri x = 4/k; √(2·2) = 2; pri k = 4 je 4/k = 1, pri k = 0,5 je 8.
trditev: MAT-SS-2/transformacije-grafov#razteg-x
besedilo: »Preizkus: $x^2$ doseže $4$ pri $x = 2$, $(2x)^2$ pa že pri $x = 1$. Pri paraboli je $(2x)^2 = 4x^2$: vodoravna skrčitev s faktorjem $2$ da isti graf kot navpični razteg s faktorjem $4$. Na spodnji sliki je $y = \sqrt{kx}$ pri $k = 2$ ob črtkanem $\sqrt{x}$. Osnovni graf doseže vrednost $2$ pri $x = 4$, novi že pri $x = 2$, ker je $\sqrt{2 \cdot 2} = 2$. V aplikaciji premikaj drsnik $k$ in opazuj, kje graf seka črto $y = 2$: vedno pri $x = \frac{4}{k}$. Pri $k = 4$ je to $x = 1$, pri $k = 0{,}5$ šele $x = 8$.« -/
theorem razteg_x :
    (2:ℝ) ^ 2 = 4 ∧ (2 * 1 : ℝ) ^ 2 = 4 ∧ (∀ x : ℝ, (2 * x) ^ 2 = 4 * x ^ 2) ∧
    (∀ k x : ℝ, 0 < k → 0 ≤ x → (√(k * x) = 2 ↔ x = 4 / k)) ∧ √(2 * 2 : ℝ) = 2 ∧
    (4:ℝ) / 4 = 1 ∧ (4:ℝ) / 0.5 = 8 := by
  refine ⟨by norm_num, by norm_num, fun x => by ring, fun k x hk hx => ?_, ?_, by norm_num, by norm_num⟩
  · rw [Real.sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]
    constructor
    · intro h; field_simp; linarith
    · intro h; rw [h]; field_simp; norm_num
  · rw [show (2 * 2 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Predpostavke četrtega dela `razteg_x` se dajo izpolniti (k = 2, x = 2). -/
example : (0:ℝ) < 2 ∧ (0:ℝ) ≤ 2 := by norm_num

/-- Slika √(kx): √x = 2 pri x = 4; √(2 · 2) = 2 pri x = 2 (k = 2); za k > 0 je √(kx) = 2 (kx ≥ 0) natanko pri x = 4/k; za k = 4 pri 1,
za k = 0,5 pri 8.
trditev: MAT-SS-2/transformacije-grafov#slika-k
besedilo: »Na spodnji sliki je $y = \sqrt{kx}$ pri $k = 2$ ob črtkanem $\sqrt{x}$. Osnovni graf doseže vrednost $2$ pri $x = 4$, novi že pri $x = 2$, ker je $\sqrt{2 \cdot 2} = 2$. V aplikaciji premikaj drsnik $k$ in opazuj, kje graf seka črto $y = 2$: vedno pri $x = \frac{4}{k}$. Pri $k = 4$ je to $x = 1$, pri $k = 0{,}5$ šele $x = 8$.« -/
theorem slika_k : √(4:ℝ) = 2 ∧ √(2 * 2 : ℝ) = 2 ∧ (∀ k x : ℝ, 0 < k → 0 ≤ x → (√(k * x) = 2 ↔ x = 4 / k)) ∧
    (4:ℝ) / 4 = 1 ∧ (4:ℝ) / 0.5 = 8 := by
  obtain ⟨_, _, _, a, b, c, d⟩ := razteg_x
  exact ⟨by rw [← b]; norm_num, b, a, c, d⟩
/-- Predpostavke trditve `slika_k` se dajo izpolniti. -/
example := slika_k.2.2.1 2 2 (by norm_num) (by norm_num)

/-- Razlaga »Več korakov hkrati«: vrstni red je pomemben; (1, 1) grafa x² gre pri »krat 2, nato plus 1« v
(1, 3), pri »plus 1, nato krat 2« v (1, 4); √(2 − x) = √(−(x − 2)), vrednost pri x = 2 je 0, pri x = −2 je 2;
koren je definiran za 2 − x ≥ 0, torej x ≤ 2 (graf gre od (2, 0) v levo).
trditev: MAT-SS-2/transformacije-grafov#vrstni-red
besedilo: »Točka $(1, 1)$ grafa $x^2$ gre pri »najprej krat $2$, nato plus $1$« v $(1, 3)$, pri »najprej plus $1$, nato krat $2$« pa v $(1, 4)$. Predpis $a \cdot f(x) + q$ pomeni prvo. Kadar je v korenu ali oklepaju minus pred $x$, ga najprej izpostavi: $\sqrt{2 - x}$ zapiši kot $\sqrt{-(x - 2)}$. To je graf $\sqrt{-x}$, premaknjen za $2$ v desno, ne v levo. Preizkus: pri $x = 2$ je vrednost $0$, pri $x = -2$ pa $\sqrt{4} = 2$; graf se začne v $(2, 0)$ in gre v levo.« -/
theorem vrstni_red :
    2 * (1:ℝ) ^ 2 + 1 = 3 ∧ 2 * ((1:ℝ) ^ 2 + 1) = 4 ∧ (∀ x : ℝ, √(2 - x) = √(-(x - 2))) ∧
    √(2 - 2 : ℝ) = 0 ∧ √(2 - (-2) : ℝ) = 2 ∧ (∀ x : ℝ, 0 ≤ 2 - x ↔ x ≤ 2) := by
  refine ⟨by norm_num, by norm_num, fun x => by ring_nf, by norm_num, ?_,
    fun x => ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [show (2 - (-2) : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]

/-- Postopek 2: 2 − x = −(x − 2), zato √(2 − x) = √(−(x − 2)): graf je graf √(−x), premaknjen za 2 v desno.
trditev: MAT-SS-2/transformacije-grafov#postopek-minus
besedilo: »Minus pred $x$ najprej izpostavi: $\sqrt{2 - x} = \sqrt{-(x - 2)}$.« -/
theorem postopek_minus : (∀ x : ℝ, 2 - x = -(x - 2) ∧ √(2 - x) = √(-(x - 2))) ∧
    graf (fun x => √(2 - x)) = (fun P : ℝ × ℝ => (P.1 + 2, P.2)) '' graf (fun x => √(-x)) := by
  have e : ∀ x : ℝ, 2 - x = -(x - 2) := fun x => by ring
  refine ⟨fun x => ⟨e x, by rw [e]⟩, ?_⟩
  simp only [e]; exact (premika (fun x => √(-x)) 2 0).2

/-- Postopek 3: oklepaj x − p je 0 natanko pri x = p; tja pride vrednost, ki jo ima f pri 0.
trditev: MAT-SS-2/transformacije-grafov#postopek-p
besedilo: »Premakni vodoravno: oklepaj je $0$ pri $x = p$.« -/
theorem postopek_p (f : ℝ → ℝ) (p : ℝ) : (∀ x, x - p = 0 ↔ x = p) ∧ (fun x => f (x - p)) p = f 0 :=
  ⟨fun _ => sub_eq_zero, by simp only [sub_self]⟩

/-- Kot zgodba: premik za p v desno: kar je bilo pri 0, je pri p; oklepaj oblike x − c je 0 pri x = p natanko za c = p.
trditev: MAT-SS-2/transformacije-grafov#zgodba
besedilo: »Kar je prej stalo pri $0$, zdaj stoji pri $p$, zato mora biti oklepaj enak $0$ pri $x = p$: napiše $x - p$.« -/
theorem zgodba (f : ℝ → ℝ) (p : ℝ) : (∀ y, (0, y) ∈ graf f ↔ (p, y) ∈ graf (fun x => f (x - p))) ∧
    ∀ c : ℝ, p - c = 0 ↔ c = p := by
  refine ⟨fun y => ?_, fun c => by rw [sub_eq_zero, eq_comm]⟩
  change y = f 0 ↔ y = f (p - p); rw [sub_self]

/-- Razlaga, Premisli 2, Povzetek in Ustno vprašanje 2: |x| je soda (|−x| = |x|), zato se graf pri zrcaljenju
čez os y ne spremeni; x³ je liha, (−x)³ = −x³, zato zrcaljenje čez os y da isto kot čez os x; tudi x² je soda.
trditev: MAT-SS-2/transformacije-grafov#soda-liha
besedilo: »Graf $|x|$ se ne spremeni, ker je $|x|$ soda funkcija: $|-x| = |x|$, graf je že simetričen glede na os $y$. Pri $x^3$ dobiš $(-x)^3 = -x^3$: ker je $x^3$ liha, zrcaljenje čez os $y$ da isti graf kot zrcaljenje čez os $x$.« -/
theorem soda_liha :
    (∀ x : ℝ, |-x| = |x|) ∧ (∀ x : ℝ, (-x) ^ 3 = -x ^ 3) ∧ (∀ x : ℝ, (-x) ^ 2 = x ^ 2) ∧
    graf (fun x => |(-x)|) = graf (fun x => |x|) ∧
    graf (fun x => (-x) ^ 3) = graf (fun x => -x ^ 3) := by
  refine ⟨abs_neg, fun x => by ring, fun x => by ring, ?_, ?_⟩
  · simp only [abs_neg]
  · congr 1; funext x; ring

/-! ## Rešeni primeri -/

/-- Primer 1, formula: graf f(x − p) + q je slika grafa f pri (x, y) ↦ (x + p, y + q).
trditev: MAT-SS-2/transformacije-grafov#primer1-formula
besedilo: »$g(x) = f(x - p) + q$: premik za $p$ v desno in $q$ navzgor; $(x, y) \mapsto (x + p,\ y + q)$« -/
theorem primer1_formula (f : ℝ → ℝ) (p q : ℝ) :
    graf (fun x => f (x - p) + q) = (fun P : ℝ × ℝ => (P.1 + p, P.2 + q)) '' graf f := by
  simpa only [one_mul] using vse_skupaj f 1 p q

/-- Funkcija iz Primera 1: g(x) = (x − 3)² + 1. -/
noncomputable def g1 (x : ℝ) : ℝ := (x - 3) ^ 2 + 1

/-- Primer 1, korak 1: (x − 3)² + 1 = (x − p)² + q za vsak x natanko za p = 3, q = 1.
trditev: MAT-SS-2/transformacije-grafov#primer1-1
besedilo: »Primerjamo z $f(x - p) + q$: $p = 3$, $q = 1$.« -/
theorem primer1_1 (p q : ℝ) : (∀ x, g1 x = (x - p) ^ 2 + q) ↔ p = 3 ∧ q = 1 := by
  constructor
  · intro h
    have a := h 0; have b := h 1; norm_num [g1] at a b
    have hp : p = 3 := by linarith [show (1 - p) ^ 2 = p ^ 2 - 2 * p + 1 by ring]
    exact ⟨hp, by rw [hp] at a; linarith⟩
  · rintro ⟨rfl, rfl⟩ x; rfl

/-- Primer 1, korak 2: teme (0, 0) grafa x² preide v (0 + 3, 0 + 1) = (3, 1), teme grafa g.
trditev: MAT-SS-2/transformacije-grafov#primer1-2
besedilo: »Teme $(0, 0)$ preide v $(0 + 3,\ 0 + 1) = (3, 1)$.« -/
theorem primer1_2 : Teme (fun x => x ^ 2) (0, 0) ∧ pres 1 3 1 (0, 0) = (0 + 3, 0 + 1) ∧
    ((0:ℝ) + 3, (0:ℝ) + 1) = (3, 1) ∧ Teme g1 (3, 1) :=
  ⟨(zrcalo_x id).2.2.1, by norm_num [pres], by norm_num, (teme_kv 1 3 1 fun x => by rw [g1]; ring).1 one_pos⟩

/-- Primer 1, korak 3: (1, 1) in (−1, 1) z grafa x² preideta v (4, 2) in (2, 2) na grafu g; g(4) = 1² + 1 = 2.
trditev: MAT-SS-2/transformacije-grafov#primer1-3
besedilo: »Točki $(1, 1)$ in $(-1, 1)$ grafa $f$ preideta v $(4, 2)$ in $(2, 2)$. Preizkus: $g(4) = 1^2 + 1 = 2$.« -/
theorem primer1_3 : ((1:ℝ), (1:ℝ)) ∈ graf (fun x => x ^ 2) ∧ ((-1:ℝ), (1:ℝ)) ∈ graf (fun x => x ^ 2) ∧
    pres 1 3 1 (1, 1) = (4, 2) ∧ pres 1 3 1 (-1, 1) = (2, 2) ∧ ((4:ℝ), (2:ℝ)) ∈ graf g1 ∧ ((2:ℝ), (2:ℝ)) ∈ graf g1 ∧
    g1 4 = 1 ^ 2 + 1 ∧ (1:ℝ) ^ 2 + 1 = 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [graf, pres, g1]

/-- Primer 1, korak 4: (2, 4) z grafa x² preide v (5, 5) na grafu g; g(5) = 2² + 1 = 5.
trditev: MAT-SS-2/transformacije-grafov#primer1-4
besedilo: »Točka $(2, 4)$ preide v $(5, 5)$; $g(5) = 2^2 + 1 = 5$.« -/
theorem primer1_4 : ((2:ℝ), (4:ℝ)) ∈ graf (fun x => x ^ 2) ∧ pres 1 3 1 (2, 4) = (5, 5) ∧ ((5:ℝ), (5:ℝ)) ∈ graf g1 ∧
    g1 5 = 2 ^ 2 + 1 ∧ (2:ℝ) ^ 2 + 1 = 5 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [graf, pres, g1]

/-- Primer 1: g(x) = (x − 3)² + 1 je f(x − 3) + 1 za f(x) = x² (p = 3, q = 1); teme (0, 0) preide v (3, 1),
ki je najnižja točka; (1, 1), (−1, 1), (2, 4) preidejo v (4, 2), (2, 2), (5, 5); g(4) = 1² + 1 = 2,
g(5) = 2² + 1 = 5.
trditev: MAT-SS-2/transformacije-grafov#primer1
besedilo: »Primerjamo z $f(x - p) + q$: $p = 3$, $q = 1$. 2. Teme $(0, 0)$ preide v $(0 + 3,\ 0 + 1) = (3, 1)$. 3. Točki $(1, 1)$ in $(-1, 1)$ grafa $f$ preideta v $(4, 2)$ in $(2, 2)$. Preizkus: $g(4) = 1^2 + 1 = 2$. 4. Točka $(2, 4)$ preide v $(5, 5)$; $g(5) = 2^2 + 1 = 5$.« -/
theorem primer1 :
    (∀ x : ℝ, (x - 3) ^ 2 + 1 = 1 * (x - 3) ^ 2 + 1) ∧ ((0:ℝ) + 3, (0:ℝ) + 1) = (3, 1) ∧
    (∀ x : ℝ, 1 ≤ (x - 3) ^ 2 + 1 ∧ ((x - 3) ^ 2 + 1 = 1 ↔ x = 3)) ∧
    ((1:ℝ) + 3, (1:ℝ) + 1) = (4, 2) ∧ ((-1:ℝ) + 3, (1:ℝ) + 1) = (2, 2) ∧ ((2:ℝ) + 3, (4:ℝ) + 1) = (5, 5) ∧
    ((4:ℝ) - 3) ^ 2 + 1 = 1 ^ 2 + 1 ∧ (1:ℝ) ^ 2 + 1 = 2 ∧ ((2:ℝ) - 3) ^ 2 + 1 = 2 ∧
    ((5:ℝ) - 3) ^ 2 + 1 = 2 ^ 2 + 1 ∧ (2:ℝ) ^ 2 + 1 = 5 := by
  obtain ⟨h1, h2, _⟩ := teme_parabole 1 3 1 one_pos
  refine ⟨fun x => by ring, by norm_num, fun x => ⟨by linarith [h1 x], ?_⟩, by norm_num, by norm_num,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  rw [show (x - 3) ^ 2 + 1 = 1 * (x - 3) ^ 2 + 1 by ring]; exact h2 x

/-- Primer 2, formula: graf a·f(x) + q je slika grafa f pri (x, y) ↦ (x, ay + q).
trditev: MAT-SS-2/transformacije-grafov#primer2-formula
besedilo: »$g(x) = a \cdot f(x) + q$; $(x, y) \mapsto (x,\ ay + q)$« -/
theorem primer2_formula (f : ℝ → ℝ) (a q : ℝ) :
    graf (fun x => a * f x + q) = (fun P : ℝ × ℝ => (P.1, a * P.2 + q)) '' graf f := by
  simpa only [sub_zero, add_zero] using vse_skupaj f a 0 q

/-- Funkcija iz Primera 2: g(x) = −2|x| + 4. -/
noncomputable def g2 (x : ℝ) : ℝ := -2 * |x| + 4

/-- Primer 2, korak 1: −2|x| + 4 = a|x| + q za vsak x natanko za a = −2, q = 4; razteg s faktorjem 2 pošlje (1, 1) v (1, 2) na
grafu 2|x|, ki je (x ≠ 0) višji in ima dvakrat večje razlike vrednosti (strmejši).
trditev: MAT-SS-2/transformacije-grafov#primer2-1
besedilo: »Primerjamo s pravilom: $a = -2$, $q = 4$. Faktor $2$ raztegne graf v smeri osi $y$: krak skozi $(1, 1)$ gre zdaj skozi $(1, 2)$, graf je strmejši.« -/
theorem primer2_1 : (∀ a q : ℝ, (∀ x, g2 x = a * |x| + q) ↔ a = -2 ∧ q = 4) ∧
    graf (fun x => 2 * |x|) = (fun P : ℝ × ℝ => (P.1, 2 * P.2)) '' graf (fun x => |x|) ∧
    ((1:ℝ), (1:ℝ)) ∈ graf (fun x => |x|) ∧ ((1:ℝ), (2:ℝ)) ∈ graf (fun x => 2 * |x|) ∧
    (∀ x : ℝ, x ≠ 0 → |x| < 2 * |x|) ∧ ∀ x₁ x₂ : ℝ, 2 * |x₁| - 2 * |x₂| = 2 * (|x₁| - |x₂|) := by
  refine ⟨fun a q => ⟨fun h => ?_, ?_⟩, (razteg_a _ 2).1, by norm_num [graf], by norm_num [graf],
    fun x hx => by linarith [abs_pos.2 hx], fun _ _ => by ring⟩
  · have b := h 0; have c := h 1; norm_num [g2] at b c
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩ x; rfl
/-- Predpostavke trditve `primer2_1` se dajo izpolniti. -/
example := primer2_1.2.2.2.2.1 1 (by norm_num)

/-- Primer 2, korak 3: premik za 4 navzgor da iz −2|x| graf g; (0, 0) → (0, 4), (1, −2) → (1, 2); g(1) = −2 + 4 = 2.
trditev: MAT-SS-2/transformacije-grafov#primer2-3
besedilo: »Prištevanje $4$ dvigne vse za $4$: konica $(0, 0)$ gre v $(0, 4)$, točka $(1, -2)$ v $(1, 2)$. Preizkus: $g(1) = -2 + 4 = 2$.« -/
theorem primer2_3 : graf g2 = (fun P : ℝ × ℝ => (P.1, P.2 + 4)) '' graf (fun x => -2 * |x|) ∧
    pres 1 0 4 (0, 0) = (0, 4) ∧ pres 1 0 4 (1, -2) = (1, 2) ∧ ((0:ℝ), (4:ℝ)) ∈ graf g2 ∧ ((1:ℝ), (2:ℝ)) ∈ graf g2 ∧
    g2 1 = -2 + 4 ∧ (-2:ℝ) + 4 = 2 := by
  refine ⟨(premika (fun x => -2 * |x|) 0 4).1, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> norm_num [graf, pres, g2]

/-- Primer 2: g(x) = −2|x| + 4 (a = −2, q = 4): (1, 1) → (1, 2) → (1, −2) → (1, 2), g(1) = −2 + 4 = 2;
ničli: −2|x| + 4 = 0 ⟺ |x| = 2 ⟺ x = −2 ali x = 2; vrh (0, 4) je najvišja točka in Z_g = (−∞, 4].
trditev: MAT-SS-2/transformacije-grafov#primer2
besedilo: »Primerjamo s pravilom: $a = -2$, $q = 4$. Faktor $2$ raztegne graf v smeri osi $y$: krak skozi $(1, 1)$ gre zdaj skozi $(1, 2)$, graf je strmejši. 2. Minus zrcali graf čez os $x$: »V« se obrne v »Λ«, točka $(1, 2)$ preide v $(1, -2)$. 3. Prištevanje $4$ dvigne vse za $4$: konica $(0, 0)$ gre v $(0, 4)$, točka $(1, -2)$ v $(1, 2)$. Preizkus: $g(1) = -2 + 4 = 2$. 4. Ničle iz $-2|x| + 4 = 0$: $|x| = 2$, torej $x = -2$ ali $x = 2$. 5. Po zrcaljenju je vrh najvišja točka, zato $Z_g = (-\infty, 4]$.« -/
theorem primer2 :
    (2 * (1:ℝ) = 2 ∧ -(2:ℝ) = -2 ∧ -(2:ℝ) + 4 = 2) ∧ -2 * |(1:ℝ)| + 4 = -2 + 4 ∧ (-2:ℝ) + 4 = 2 ∧
    (∀ x : ℝ, (-2 * |x| + 4 = 0 ↔ |x| = 2) ∧ (|x| = 2 ↔ x = -2 ∨ x = 2)) ∧
    -2 * |(0:ℝ)| + 4 = 4 ∧ (∀ x : ℝ, -2 * |x| + 4 ≤ 4) ∧ range (fun x : ℝ => -2 * |x| + 4) = Iic 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x => ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    ?_⟩, by norm_num, fun x => by linarith [abs_nonneg x], ?_⟩
  · rw [abs_eq (by norm_num)]; tauto
  · ext y
    simp only [mem_range, mem_Iic]
    constructor
    · rintro ⟨x, rfl⟩; linarith [abs_nonneg x]
    · intro hy
      refine ⟨(4 - y) / 2, ?_⟩
      rw [abs_of_nonneg (by linarith)]; ring

/-- Primer 2, korak 4: −2|x| + 4 = 0 ⇔ |x| = 2 ⇔ x = −2 ali x = 2.
trditev: MAT-SS-2/transformacije-grafov#primer2-4
besedilo: »Ničle iz $-2|x| + 4 = 0$: $|x| = 2$, torej $x = -2$ ali $x = 2$.« -/
theorem primer2_4 (x : ℝ) : (-2 * |x| + 4 = 0 ↔ |x| = 2) ∧ (|x| = 2 ↔ x = -2 ∨ x = 2) := primer2.2.2.2.1 x

/-- Primer 2, korak 5: vrh (0, 4) je najvišja točka grafa g; Z_g = (−∞, 4].
trditev: MAT-SS-2/transformacije-grafov#primer2-5
besedilo: »Po zrcaljenju je vrh najvišja točka, zato $Z_g = (-\infty, 4]$.« -/
theorem primer2_5 : Vrh g2 (0, 4) ∧ range g2 = Iic 4 := by
  refine ⟨?_, primer2.2.2.2.2.2.2⟩
  have := (teme_abs (g := g2) (-2) 1 0 4 one_ne_zero fun x => by simp [g2]).2 (by norm_num)
  simpa using this

/-- Primer 3, model: m(t) = −2(t − 1)² + 7 da m(0) = 5, m(1) = 7, m(2) = 5 (s 5 na 7 in nazaj na 5).
trditev: MAT-SS-2/transformacije-grafov#primer3-model
besedilo: »s $5\,\mathrm{mmol/L}$ se v eni uri dvigne na $7\,\mathrm{mmol/L}$ in se v naslednji uri vrne na $5$« -/
theorem primer3_model :
    -2 * ((0:ℝ) - 1) ^ 2 + 7 = 5 ∧ -2 * ((1:ℝ) - 1) ^ 2 + 7 = 7 ∧ -2 * ((2:ℝ) - 1) ^ 2 + 7 = 5 := by
  norm_num

/-- Sobota na senzorju: s(t) = m(t − 2) + 0,5. -/
noncomputable def s (t : ℝ) : ℝ := m (t - 2) + 0.5

/-- Po kosilu: n(t) = m(t/2). -/
noncomputable def n (t : ℝ) : ℝ := m (t / 2)

/-- Primer 3, formula: če je krivulja m opazovana na množici časov D, je krivulja s(t) = m(t − p) + q (za t − p ∈ D) njena slika pri
(t, y) ↦ (t + p, y + q).
trditev: MAT-SS-2/transformacije-grafov#primer3-formula
besedilo: »Zamik za $p$ v času: $m(t - p)$; dvig za $q$: $s(t) = m(t - p) + q$; $(t, y) \mapsto (t + p,\ y + q)$« -/
theorem primer3_formula (m : ℝ → ℝ) (D : Set ℝ) (p q : ℝ) : {P : ℝ × ℝ | P.1 - p ∈ D ∧ P.2 = m (P.1 - p) + q} =
    (fun P : ℝ × ℝ => (P.1 + p, P.2 + q)) '' {P | P.1 ∈ D ∧ P.2 = m P.1} := by
  ext ⟨t, y⟩; constructor
  · rintro ⟨h, k⟩; exact ⟨(t - p, m (t - p)), ⟨h, rfl⟩, by simp only at k ⊢; rw [k, sub_add_cancel]⟩
  · rintro ⟨⟨u, v⟩, ⟨h, k⟩, e⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    simp only at h k; simp only [mem_ofPred_eq, add_sub_cancel_right]; exact ⟨h, by rw [k]⟩

/-- Primer 3, korak 1: m(t − 2) = −2(t − 3)² + 7, ker je t − 2 − 1 = t − 3; graf je graf m, premaknjen za 2 v desno.
trditev: MAT-SS-2/transformacije-grafov#primer3-1
besedilo: »Zajtrk je $2\,\mathrm{h}$ kasneje, zato graf $m$ premaknemo za $2$ v desno. Vsak $t$ zamenjamo s $t - 2$: $m(t - 2) = -2(t - 3)^2 + 7$, ker je $t - 2 - 1 = t - 3$.« -/
theorem primer3_1 : (∀ t, m (t - 2) = -2 * (t - 3) ^ 2 + 7) ∧ (∀ t : ℝ, t - 2 - 1 = t - 3) ∧
    graf (fun t => m (t - 2)) = (fun P : ℝ × ℝ => (P.1 + 2, P.2)) '' graf m :=
  ⟨fun t => by rw [m]; ring, fun t => by ring, (premika m 2 0).2⟩

/-- Primer 3, korak 2: s(t) = −2(t − 3)² + 7,5, graf je za 0,5 višje; 0 ≤ t − 2 ≤ 2 natanko za 2 ≤ t ≤ 4.
trditev: MAT-SS-2/transformacije-grafov#primer3-2
besedilo: »Senzor kaže $0{,}5$ preveč, zato graf dvignemo za $0{,}5$: $s(t) = -2(t - 3)^2 + 7{,}5$ za $2 \le t \le 4$.« -/
theorem primer3_2 : (∀ t, s t = -2 * (t - 3) ^ 2 + 7.5) ∧ (∀ t : ℝ, 0 ≤ t - 2 ∧ t - 2 ≤ 2 ↔ 2 ≤ t ∧ t ≤ 4) ∧
    graf s = (fun P : ℝ × ℝ => (P.1, P.2 + 0.5)) '' graf (fun t => m (t - 2)) := by
  refine ⟨fun t => by rw [s, primer3_1.1]; ring, fun t => ?_, (premika (fun t => m (t - 2)) 0 0.5).1⟩
  constructor <;> rintro ⟨h, k⟩ <;> constructor <;> linarith

/-- Primer 3, korak 3: vrh (1, 7) grafa m preide v (1 + 2, 7 + 0,5) = (3; 7,5), vrh grafa s; t = 3 je ob 7 + 3 = 10.
trditev: MAT-SS-2/transformacije-grafov#primer3-3
besedilo: »Vrh $(1, 7)$ grafa $m$ preide v $(1 + 2;\ 7 + 0{,}5) = (3;\ 7{,}5)$. Senzor kaže največ ob 10.00, in sicer $7{,}5\,\mathrm{mmol/L}$.« -/
theorem primer3_3 : Vrh m (1, 7) ∧ pres 1 2 0.5 (1, 7) = (1 + 2, 7 + 0.5) ∧ ((1:ℝ) + 2, (7:ℝ) + 0.5) = (3, 7.5) ∧
    Vrh s (3, 7.5) ∧ (7:ℝ) + 3 = 10 :=
  ⟨(teme_kv (-2) 1 7 fun t => by rw [m]).2 (by norm_num), by norm_num [pres], by norm_num,
    (teme_kv (-2) 3 7.5 primer3_2.1).2 (by norm_num), by norm_num⟩

/-- Primer 3, korak 4: s(2) = −2 · 1 + 7,5 = 5,5 = m(0) + 0,5 = 5 + 0,5.
trditev: MAT-SS-2/transformacije-grafov#primer3-4
besedilo: »Preizkus na začetku: $s(2) = -2 \cdot 1 + 7{,}5 = 5{,}5$, kar je $m(0) + 0{,}5 = 5 + 0{,}5$.« -/
theorem primer3_4 : s 2 = -2 * 1 + 7.5 ∧ (-2:ℝ) * 1 + 7.5 = 5.5 ∧ (5.5:ℝ) = m 0 + 0.5 ∧ m 0 + 0.5 = 5 + 0.5 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> norm_num [s, m]

/-- Primer 3, koraka 1–4: s(t) = m(t − 2) + 0,5 = −2(t − 3)² + 7,5 (ker je t − 2 − 1 = t − 3); vrh (1, 7) preide
v (1 + 2; 7 + 0,5) = (3; 7,5), na [2, 4] je največja vrednost 7,5 natanko pri t = 3; s(2) = −2·1 + 7,5 = 5,5 =
m(0) + 0,5.
trditev: MAT-SS-2/transformacije-grafov#primer3-s
besedilo: »Zajtrk je $2\,\mathrm{h}$ kasneje, zato graf $m$ premaknemo za $2$ v desno. Vsak $t$ zamenjamo s $t - 2$: $m(t - 2) = -2(t - 3)^2 + 7$, ker je $t - 2 - 1 = t - 3$. 2. Senzor kaže $0{,}5$ preveč, zato graf dvignemo za $0{,}5$: $s(t) = -2(t - 3)^2 + 7{,}5$ za $2 \le t \le 4$. 3. Vrh $(1, 7)$ grafa $m$ preide v $(1 + 2;\ 7 + 0{,}5) = (3;\ 7{,}5)$. Senzor kaže največ ob 10.00, in sicer $7{,}5\,\mathrm{mmol/L}$. 4. Preizkus na začetku: $s(2) = -2 \cdot 1 + 7{,}5 = 5{,}5$, kar je $m(0) + 0{,}5 = 5 + 0{,}5$.« -/
theorem primer3_s :
    (∀ t : ℝ, (-2 * ((t - 2) - 1) ^ 2 + 7) + 0.5 = -2 * (t - 3) ^ 2 + 7.5) ∧
    ((1:ℝ) + 2, (7:ℝ) + 0.5) = (3, 7.5) ∧
    (∀ t : ℝ, -2 * (t - 3) ^ 2 + 7.5 ≤ 7.5 ∧ (-2 * (t - 3) ^ 2 + 7.5 = 7.5 ↔ t = 3)) ∧
    -2 * ((2:ℝ) - 3) ^ 2 + 7.5 = -2 * 1 + 7.5 ∧ -2 * (1:ℝ) + 7.5 = 5.5 ∧
    (-2 * ((0:ℝ) - 1) ^ 2 + 7) + 0.5 = 5 + 0.5 ∧ (5:ℝ) + 0.5 = 5.5 := by
  refine ⟨fun t => by ring, by norm_num, fun t => ⟨by nlinarith [sq_nonneg (t - 3)], ⟨fun h => ?_,
    by rintro rfl; norm_num⟩⟩, by norm_num, by norm_num, by norm_num, by norm_num⟩
  have h2 : (t - 3) ^ 2 = 0 := by linarith
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h2; linarith

/-- Primer 3, korak 5: −2(t − 3)² + 7,5 = 7 ⟺ (t − 3)² = 0,25 ⟺ t − 3 = ±0,5 ⟺ t = 2,5 ali t = 3,5, in
s(t) ≥ 7 natanko za 2,5 ≤ t ≤ 3,5 (od 9.30 do 10.30).
trditev: MAT-SS-2/transformacije-grafov#primer3-meja
besedilo: »Enačba $-2(t - 3)^2 + 7{,}5 = 7$ da $(t - 3)^2 = 0{,}25$, torej $t - 3 = \pm 0{,}5$ in $t = 2{,}5$ ali $t = 3{,}5$. Med tema časoma je parabola nad mejo, ker je obrnjena navzdol.« -/
theorem primer3_meja (t : ℝ) :
    (-2 * (t - 3) ^ 2 + 7.5 = 7 ↔ (t - 3) ^ 2 = 0.25) ∧ ((t - 3) ^ 2 = 0.25 ↔ t - 3 = 0.5 ∨ t - 3 = -0.5) ∧
    (t - 3 = 0.5 ∨ t - 3 = -0.5 ↔ t = 3.5 ∨ t = 2.5) ∧
    (7 ≤ -2 * (t - 3) ^ 2 + 7.5 ↔ 2.5 ≤ t ∧ t ≤ 3.5) := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, ⟨?_, ?_⟩, ⟨fun h => ⟨?_, ?_⟩, fun ⟨h1, h2⟩ => ?_⟩⟩
  · rw [show (0.25 : ℝ) = 0.5 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · nlinarith [sq_nonneg (t - 3.5)]
  · nlinarith [sq_nonneg (t - 2.5)]
  · nlinarith

/-- Primer 3, korak 6: n(t) = m(t/2) (k = 1/2): (t, y) ↦ (2t, y), vrh (1, 7) gre v (2, 7); n(2) = m(1) = 7 je
največja vrednost, dosežena natanko pri t = 2.
trditev: MAT-SS-2/transformacije-grafov#primer3-n
besedilo: »Pri $n(t) = m\left(\frac{t}{2}\right)$ je $k = \frac{1}{2}$: točka $(t, y)$ preide v $(2t, y)$, graf se vodoravno raztegne na dvojno širino. Vrh $(1, 7)$ gre v $(2, 7)$. Preizkus: $n(2) = m(1) = 7$.« -/
theorem primer3_n :
    (fun t : ℝ => -2 * (t / 2 - 1) ^ 2 + 7) 2 = (fun t : ℝ => -2 * (t - 1) ^ 2 + 7) 1 ∧
    -2 * ((1:ℝ) - 1) ^ 2 + 7 = 7 ∧
    (∀ t : ℝ, -2 * (t / 2 - 1) ^ 2 + 7 ≤ 7 ∧ (-2 * (t / 2 - 1) ^ 2 + 7 = 7 ↔ t = 2)) ∧
    graf (fun t => (fun u : ℝ => -2 * (u - 1) ^ 2 + 7) ((1 / 2) * t)) =
      (fun P : ℝ × ℝ => (P.1 / (1 / 2), P.2)) '' graf (fun u : ℝ => -2 * (u - 1) ^ 2 + 7) := by
  refine ⟨by norm_num, by norm_num, fun t => ⟨by nlinarith [sq_nonneg (t / 2 - 1)], ⟨fun h => ?_,
    by rintro rfl; norm_num⟩⟩, skrcitev (fun u : ℝ => -2 * (u - 1) ^ 2 + 7) (1 / 2) (by norm_num)⟩
  have h2 : (t / 2 - 1) ^ 2 = 0 := by linarith
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h2; linarith

/-- Primer 3, odgovor: s(t) = −2(t − 3)² + 7,5; vrh (3; 7,5) je ob 10.00; na [2, 4] je s(t) ≥ 7 natanko za 2,5 ≤ t ≤ 3,5 (od 9,5 do
10,5 ure); n(t) = m(t/2) ima vrh pri t = 2.
trditev: MAT-SS-2/transformacije-grafov#primer3-7
besedilo: »Odgovor: $s(t) = -2(t - 3)^2 + 7{,}5$. Senzor kaže največ, $7{,}5\,\mathrm{mmol/L}$, ob 10.00, vsaj $7\,\mathrm{mmol/L}$ pa od 9.30 do 10.30. Po kosilu je vrh šele po $2$ urah.« -/
theorem primer3_7 : (∀ t, s t = -2 * (t - 3) ^ 2 + 7.5) ∧ Vrh s (3, 7.5) ∧ {t ∈ Icc (2:ℝ) 4 | s t ≥ 7} = Icc 2.5 3.5 ∧
    ((7:ℝ) + 3 = 10 ∧ (7:ℝ) + 2.5 = 9.5 ∧ (7:ℝ) + 3.5 = 10.5) ∧ Vrh n (2, 7) := by
  refine ⟨primer3_2.1, primer3_3.2.2.2.1, ?_, by norm_num, (teme_kv (-1 / 2) 2 7 fun t => by rw [n, m]; ring).2 (by norm_num)⟩
  ext t; constructor
  · rintro ⟨_, h⟩; rw [primer3_2.1] at h; exact (primer3_meja t).2.2.2.1 h
  · intro h
    exact ⟨⟨by linarith [h.1], by linarith [h.2]⟩, by rw [primer3_2.1]; exact (primer3_meja t).2.2.2.2 h⟩

/-- Primer 4, korak 1: za a > 0 ima graf a(x − p)² + q teme v (−2, −3) natanko tedaj, ko je p = −2 in q = −3; takrat je predpis a(x + 2)² − 3.
trditev: MAT-SS-2/transformacije-grafov#primer4-1
besedilo: »Iz temena: $p = -2$, $q = -3$, zato $g(x) = a(x + 2)^2 - 3$.« -/
theorem primer4_1 (a p q : ℝ) (ha : 0 < a) : (Teme (fun x => a * (x - p) ^ 2 + q) (-2, -3) ↔ p = -2 ∧ q = -3) ∧
    ∀ x : ℝ, a * (x - (-2)) ^ 2 + (-3) = a * (x + 2) ^ 2 - 3 := by
  refine ⟨⟨fun h => ?_, ?_⟩, fun x => by ring⟩
  · have h1 : -3 = a * (-2 - p) ^ 2 + q := h.1
    have hp : p = -2 := by
      by_contra hne
      have h2 : -3 < a * (p - p) ^ 2 + q := h.2 p hne
      have h3 : 0 ≤ a * (-2 - p) ^ 2 := by positivity
      rw [sub_self] at h2; linarith
    subst hp; exact ⟨rfl, by linarith⟩
  · rintro ⟨rfl, rfl⟩; exact (teme_kv a (-2) (-3) fun _ => rfl).1 ha
/-- Predpostavka trditve `primer4_1` se da izpolniti (a = 2; graf 2(x + 2)² − 3 ima res teme v (−2, −3)). -/
example : Teme (fun x => 2 * (x - (-2)) ^ 2 + (-3)) (-2, -3) := ((primer4_1 2 (-2) (-3) (by norm_num)).1).2 ⟨rfl, rfl⟩

/-- Primer 3 (blok RACUN): 132 mg/dL ≈ 7,3 mmol/L (132/18,016 se zaokroži na 7,3).
trditev: MAT-SS-2/transformacije-grafov#primer3-pretvorba
besedilo: »povprečni vrh po zajtrku $132\,\mathrm{mg/dL}$, to je približno $7{,}3\,\mathrm{mmol/L}$« -/
theorem primer3_pretvorba : |(132:ℝ) / 18.016 - 7.3| < 0.05 := by
  rw [abs_lt]; constructor <;> norm_num

/-- Primer 4: parabola s temenom (−2, −3) je g(x) = a(x + 2)² − 3; skozi (0, 5) gre natanko za a = 2
(5 = a·2² − 3, 4a = 8), torej g(x) = 2(x + 2)² − 3, preizkus g(0) = 2·4 − 3 = 5.
trditev: MAT-SS-2/transformacije-grafov#primer4
besedilo: »Enačba je $5 = a \cdot 2^2 - 3$, torej $4a = 8$, $a = 2$ in $g(x) = 2(x + 2)^2 - 3$. Preizkus: $g(0) = 2 \cdot 4 - 3 = 5$.« -/
theorem primer4 (a : ℝ) :
    (∀ x : ℝ, a * (x - (-2)) ^ 2 + (-3) = a * (x + 2) ^ 2 - 3) ∧
    (a * ((0:ℝ) + 2) ^ 2 - 3 = 5 ↔ a = 2) ∧ (5 = a * 2 ^ 2 - 3 ↔ 4 * a = 8) ∧
    2 * ((0:ℝ) + 2) ^ 2 - 3 = 2 * 4 - 3 ∧ (2:ℝ) * 4 - 3 = 5 := by
  refine ⟨fun x => by ring, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, by norm_num⟩

/-! ## Pogoste napake -/

/-- Pogoste napake, minus v oklepaju: vrednost, ki jo ima f pri 0, ima g(x) = f(x − 2) pri x = 2 (pri −2 ima f(−4)); oklepaj je 0 natanko
pri x = 2; graf je premaknjen za 2 v desno.
trditev: MAT-SS-2/transformacije-grafov#minus-levo
besedilo: »vrednost, ki jo je $f$ imela pri $0$, ima $g$ šele pri $x = 2$. Premik je v desno. Preveri tako, da poiščeš $x$, pri katerem je oklepaj enak $0$.« -/
theorem minus_levo (f : ℝ → ℝ) : (fun x => f (x - 2)) 2 = f 0 ∧ (fun x => f (x - 2)) (-2) = f (-4) ∧
    (∀ x : ℝ, x - 2 = 0 ↔ x = 2) ∧ graf (fun x => f (x - 2)) = (fun P : ℝ × ℝ => (P.1 + 2, P.2)) '' graf f :=
  ⟨by norm_num, by norm_num, fun _ => sub_eq_zero, (premika f 2 0).2⟩

/-- Širina parabole ax² (a > 0) na višini y > 0: ax² = y natanko za |x| = √(y/a).
pomozno -/
theorem sirina (a x y : ℝ) (ha : 0 < a) (hy : 0 < y) : a * x ^ 2 = y ↔ |x| = √(y / a) := by
  rw [eq_comm (a := |x|), Real.sqrt_eq_iff_mul_self_eq (by positivity) (abs_nonneg x), abs_mul_abs_self, div_eq_iff ha.ne']
  constructor <;> intro h <;> linarith

/-- Pogoste napake, širina: 2 · 1² = 2 ≠ 1, 2x² > x² (x ≠ 0); na višini y > 0 je ax² pri |x| = √(y/a), za a = 2 bliže osi y kot x² (ožja),
za 0 < a < 1, npr. ½, dlje (širša); graf (2x)² je graf x² s polovičnimi abscisami, 4 doseže pri x = 1.
trditev: MAT-SS-2/transformacije-grafov#faktor-2
besedilo: »$2x^2$ ima pri $x = 1$ vrednost $2$, ne $1$: graf je višji in zato videti ožji. Širšo parabolo da faktor med $0$ in $1$, na primer $\frac{1}{2}x^2$. Enako velja znotraj oklepaja: $(2x)^2$ grafa ne raztegne na dvojno širino, ampak ga stisne na polovico, saj doseže $4$ že pri $x = 1$.« -/
theorem faktor_2 : (2 * (1:ℝ) ^ 2 = 2 ∧ (2:ℝ) ≠ 1 ∧ (1:ℝ) ^ 2 = 1) ∧ (∀ x : ℝ, x ≠ 0 → x ^ 2 < 2 * x ^ 2) ∧
    (∀ a x y : ℝ, 0 < a → 0 < y → (a * x ^ 2 = y ↔ |x| = √(y / a))) ∧ (∀ y : ℝ, 0 < y → √(y / 2) < √y) ∧
    (∀ a y : ℝ, 0 < a → a < 1 → 0 < y → √y < √(y / a)) ∧
    graf (fun x => (2 * x) ^ 2) = (fun P : ℝ × ℝ => (P.1 / 2, P.2)) '' graf (fun x => x ^ 2) ∧ (2 * (1:ℝ)) ^ 2 = 4 := by
  refine ⟨by norm_num, fun x hx => ?_, sirina, fun y hy => Real.sqrt_lt_sqrt (by positivity) (by linarith),
    fun a y ha h hy => Real.sqrt_lt_sqrt hy.le ?_, skrcitev (fun x => x ^ 2) 2 two_ne_zero, by norm_num⟩
  · have : 0 < x ^ 2 := by positivity
    linarith
  · rw [lt_div_iff₀ ha]; nlinarith
/-- Predpostavke trditve `faktor_2` se dajo izpolniti. -/
example := (⟨faktor_2.2.1 3 (by norm_num), faktor_2.2.2.1 2 1 2 (by norm_num) (by norm_num), faktor_2.2.2.2.1 1 (by norm_num),
  faktor_2.2.2.2.2.1 (1 / 2) 1 (by norm_num) (by norm_num) (by norm_num)⟩ : _ ∧ _ ∧ _ ∧ _)

/-- Pazi na: na vsaki višini y > 0 je 2x² ožja od x², ax² z 0 < a pa širša natanko za a < 1.
trditev: MAT-SS-2/transformacije-grafov#pazi-sirina
besedilo: »Parabola $2x^2$ je ožja, ne širša: širšo da $0 < a < 1$.« -/
theorem pazi_sirina (y : ℝ) (hy : 0 < y) : (∀ a x : ℝ, 0 < a → (a * x ^ 2 = y ↔ |x| = √(y / a))) ∧ √(y / 2) < √(y / 1) ∧
    ∀ a : ℝ, 0 < a → (√(y / 1) < √(y / a) ↔ a < 1) := by
  refine ⟨fun a x ha => sirina a x y ha hy, by rw [div_one]; exact faktor_2.2.2.2.1 y hy, fun a ha => ?_⟩
  rw [div_one, Real.sqrt_lt_sqrt_iff hy.le, lt_div_iff₀ ha]
  exact ⟨fun h => by by_contra k; nlinarith [not_lt.1 k], fun h => by nlinarith⟩
/-- Predpostavke trditve `pazi_sirina` se dajo izpolniti. -/
example := And.intro ((pazi_sirina 2 (by norm_num)).1 2 1 (by norm_num)) ((pazi_sirina 2 (by norm_num)).2.2 (1 / 2) (by norm_num))

/-- Pogoste napake, vrstni red: 2(x² + 1) = 2x² + 2 ≠ 2x² + 1; razteg z a po premiku za q pomnoži tudi q: a(y + q) = ay + aq, predpis
ay + q nastane, če je premik za q zadnji.
trditev: MAT-SS-2/transformacije-grafov#napacen-red
besedilo: »$2(x^2 + 1) = 2x^2 + 2$ ni isto kot $2x^2 + 1$. Razteg deluje na vse, kar je bilo prej; premik za $q$ pride na koncu.« -/
theorem napacen_red : (∀ x : ℝ, 2 * (x ^ 2 + 1) = 2 * x ^ 2 + 2 ∧ 2 * x ^ 2 + 2 ≠ 2 * x ^ 2 + 1) ∧
    ∀ (a q : ℝ) (P : ℝ × ℝ), pres a 0 0 (pres 1 0 q P) = (P.1, a * P.2 + a * q) ∧
      pres 1 0 q (pres a 0 0 P) = (P.1, a * P.2 + q) :=
  ⟨fun x => ⟨by ring, fun h => by linarith⟩, fun a q P => ⟨by simp only [pres, add_zero]; congr 1; ring, by simp [pres]⟩⟩

/-- Pazi na: 2x² + 1 ≠ 2(x² + 1) za vsak x; graf 2x² + 1 dobimo iz grafa x² z raztegom in nato premikom za 1.
trditev: MAT-SS-2/transformacije-grafov#pazi-red
besedilo: »Razteg pride pred premikom za $q$: $2x^2 + 1 \ne 2(x^2 + 1)$.« -/
theorem pazi_red : (∀ x : ℝ, 2 * x ^ 2 + 1 ≠ 2 * (x ^ 2 + 1)) ∧
    graf (fun x => 2 * x ^ 2 + 1) = pres 1 0 1 '' (pres 2 0 0 '' graf (fun x => x ^ 2)) := by
  refine ⟨fun x h => by linarith, ?_⟩
  rw [← graf_pres (g := fun x => 2 * x ^ 2) 2 0 0 fun x => by ring]
  exact graf_pres 1 0 1 fun x => by ring

/-- Pogoste napake: x² + 2 ima teme (0, 2), (x + 2)² pa (−2, 0) (najmanjša vrednost 0 natanko pri x = −2), zato
f(x) + 2 in f(x + 2) nista isto; 2x² ima pri x = 1 vrednost 2; ½x² ima pri 1 vrednost ½ (širša); (2x)² doseže
4 že pri x = 1; 2(x² + 1) = 2x² + 2 ≠ 2x² + 1.
trditev: MAT-SS-2/transformacije-grafov#napake
besedilo: »Prvo dvigne graf za $2$, drugo ga premakne za $2$ v levo. Pri $x^2$: $x^2 + 2$ ima teme $(0, 2)$, $(x + 2)^2$ pa $(-2, 0)$. - **Zamenjani osi pri zrcaljenju.** $-f(x)$ zrcali čez os $x$ (spremenijo se vrednosti), $f(-x)$ čez os $y$ (spremenijo se vhodi). Minus zunaj deluje na $y$, minus znotraj na $x$. - **»Faktor $2$ naredi parabolo širšo.«** $2x^2$ ima pri $x = 1$ vrednost $2$, ne $1$: graf je višji in zato videti ožji. Širšo parabolo da faktor med $0$ in $1$, na primer $\frac{1}{2}x^2$. Enako velja znotraj oklepaja: $(2x)^2$ grafa ne raztegne na dvojno širino, ampak ga stisne na polovico, saj doseže $4$ že pri $x = 1$. - **Napačen vrstni red.** $2(x^2 + 1) = 2x^2 + 2$ ni isto kot $2x^2 + 1$.« -/
theorem napake :
    (∀ x : ℝ, 0 ≤ (x + 2) ^ 2 ∧ ((x + 2) ^ 2 = 0 ↔ x = -2)) ∧ (0:ℝ) ^ 2 + 2 ≠ (0 + 2) ^ 2 ∧
    2 * (1:ℝ) ^ 2 = 2 ∧ 1 / 2 * (1:ℝ) ^ 2 = 1 / 2 ∧ (2 * (1:ℝ)) ^ 2 = 4 ∧
    (∀ x : ℝ, 2 * (x ^ 2 + 1) = 2 * x ^ 2 + 2 ∧ 2 * (x ^ 2 + 1) ≠ 2 * x ^ 2 + 1) := by
  refine ⟨fun x => ⟨sq_nonneg _, ⟨fun h => ?_, by rintro rfl; norm_num⟩⟩, by norm_num, by norm_num, by norm_num,
    by norm_num, fun x => ⟨by ring, fun h => by linarith⟩⟩
  have := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h; linarith

/-! ## Za maturo -/

/-- Naloga 1: premik za 4 v levo, zrcaljenje čez os x in premik za 3 navzgor dajo g(x) = −√(x + 4) + 3;
√(x + 4) je definiran natanko za x ≥ −4 (D_g = [−4, ∞)); (0, 0) preide v (−4, 3); g(−4) = 3, g(5) = −√9 + 3 = 0;
zaloga vrednosti na D_g je (−∞, 3].
trditev: MAT-SS-2/transformacije-grafov#naloga1
besedilo: »Premik za $4$ v levo: $f(x + 4) = \sqrt{x + 4}$. Zrcaljenje čez os $x$: $-\sqrt{x + 4}$. Premik za $3$ navzgor: $g(x) = -\sqrt{x + 4} + 3$. 2. Pod korenom mora biti $x + 4 \ge 0$, torej $D_g = [-4, \infty)$. Začetna točka $(0, 0)$ grafa $f$ preide v $(-4, 3)$. 3. Vrednosti $\sqrt{x + 4}$ so vsa nenegativna števila, vrednosti $-\sqrt{x + 4}$ vsa nepozitivna, zato je $Z_g = (-\infty, 3]$. Preizkus: $g(-4) = 3$ in $g(5) = -\sqrt{9} + 3 = 0$.« -/
theorem naloga1 :
    (fun x : ℝ => -1 * √(x - (-4)) + 3) = (fun x => -√(x + 4) + 3) ∧
    (∀ x : ℝ, 0 ≤ x + 4 ↔ -4 ≤ x) ∧ ((0:ℝ) + -4, -1 * (0:ℝ) + 3) = (-4, 3) ∧
    -√((-4:ℝ) + 4) + 3 = 3 ∧ -√((5:ℝ) + 4) + 3 = -√9 + 3 ∧ -√(9:ℝ) + 3 = 0 ∧
    (fun x : ℝ => -√(x + 4) + 3) '' Ici (-4) = Iic 3 := by
  have h9 : √(9:ℝ) = 3 := by rw [show (9:ℝ) = 3 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by funext x; ring_nf, fun x => ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num,
    by norm_num, by norm_num, by rw [h9]; norm_num, ?_⟩
  ext y
  simp only [mem_image, mem_Ici, mem_Iic]
  constructor
  · rintro ⟨x, _, rfl⟩; linarith [Real.sqrt_nonneg (x + 4)]
  · intro hy
    refine ⟨(3 - y) ^ 2 - 4, by nlinarith [sq_nonneg (3 - y)], ?_⟩
    rw [show (3 - y) ^ 2 - 4 + 4 = (3 - y) ^ 2 by ring, Real.sqrt_sq (by linarith)]; ring

/-- Funkcija iz Naloge 1: g(x) = −√(x + 4) + 3 (z D_g = [−4, ∞)). -/
noncomputable def h1 (x : ℝ) : ℝ := -√(x + 4) + 3

/-- Naloga 1, korak 1: premik za 4 v levo da √(x + 4), zrcaljenje čez os x −√(x + 4), premik za 3 navzgor g(x) = −√(x + 4) + 3.
trditev: MAT-SS-2/transformacije-grafov#naloga1-1
besedilo: »Premik za $4$ v levo: $f(x + 4) = \sqrt{x + 4}$. Zrcaljenje čez os $x$: $-\sqrt{x + 4}$. Premik za $3$ navzgor: $g(x) = -\sqrt{x + 4} + 3$.« -/
theorem naloga1_1 : graf (fun x => √(x + 4)) = (fun P : ℝ × ℝ => (P.1 - 4, P.2)) '' graf (fun x => √x) ∧
    graf (fun x => -√(x + 4)) = (fun P : ℝ × ℝ => (P.1, -P.2)) '' graf (fun x => √(x + 4)) ∧
    graf h1 = (fun P : ℝ × ℝ => (P.1, P.2 + 3)) '' graf (fun x => -√(x + 4)) := by
  refine ⟨?_, (zrcaljenji_razteg _ 1).1, (premika (fun x => -√(x + 4)) 0 3).1⟩
  have := (premika (fun x => √x) (-4) 0).2
  simpa only [sub_neg_eq_add, ← sub_eq_add_neg] using this

/-- Naloga 1, korak 2: √(x + 4) obstaja (r ≥ 0, r² = x + 4) natanko za x + 4 ≥ 0, tj. x ∈ [−4, ∞); (0, 0) preide v (−4, 3).
trditev: MAT-SS-2/transformacije-grafov#naloga1-2
besedilo: »Pod korenom mora biti $x + 4 \ge 0$, torej $D_g = [-4, \infty)$. Začetna točka $(0, 0)$ grafa $f$ preide v $(-4, 3)$.« -/
theorem naloga1_2 : (∀ x : ℝ, (∃ r : ℝ, 0 ≤ r ∧ r ^ 2 = x + 4) ↔ x + 4 ≥ 0) ∧ {x : ℝ | x + 4 ≥ 0} = Ici (-4) ∧
    ((0:ℝ), (0:ℝ)) ∈ graf (fun x => √x) ∧ pres (-1) (-4) 3 (0, 0) = (-4, 3) ∧ ((-4:ℝ), (3:ℝ)) ∈ graf h1 := by
  refine ⟨fun x => (zrcalo_y id).2.2.1 (x + 4), ?_, by norm_num [graf], by norm_num [pres], by norm_num [graf, h1]⟩
  ext x; exact (naloga1.2.1 x)

/-- Naloga 1, korak 3: na [−4, ∞) so vrednosti √(x + 4) natanko [0, ∞), −√(x + 4) natanko (−∞, 0], zato Z_g = (−∞, 3]; g(−4) = 3,
g(5) = −√9 + 3 = 0.
trditev: MAT-SS-2/transformacije-grafov#naloga1-3
besedilo: »Vrednosti $\sqrt{x + 4}$ so vsa nenegativna števila, vrednosti $-\sqrt{x + 4}$ vsa nepozitivna, zato je $Z_g = (-\infty, 3]$. Preizkus: $g(-4) = 3$ in $g(5) = -\sqrt{9} + 3 = 0$.« -/
theorem naloga1_3 : (fun x : ℝ => √(x + 4)) '' Ici (-4) = Ici 0 ∧ (fun x : ℝ => -√(x + 4)) '' Ici (-4) = Iic 0 ∧
    h1 '' Ici (-4) = Iic 3 ∧ h1 (-4) = 3 ∧ h1 5 = -√9 + 3 ∧ -√(9:ℝ) + 3 = 0 := by
  have a : (fun x : ℝ => √(x + 4)) '' Ici (-4) = Ici 0 := by
    ext y; constructor
    · rintro ⟨x, _, rfl⟩; exact Real.sqrt_nonneg _
    · intro hy
      exact ⟨y ^ 2 - 4, by simp only [mem_Ici]; nlinarith [sq_nonneg y], by
        simp only [sub_add_cancel]; exact Real.sqrt_sq hy⟩
  refine ⟨a, ?_, naloga1.2.2.2.2.2.2, naloga1.2.2.2.1, naloga1.2.2.2.2.1, naloga1.2.2.2.2.2.1⟩
  rw [← image_image (fun y => -y), a, image_neg_eq_neg, neg_Ici, neg_zero]

/-- Naloga 1, odgovor: krivulja g(x) = −√(x + 4) + 3, x ∈ [−4, ∞), je slika krivulje √x, x ∈ [0, ∞), pri (x, y) ↦ (x − 4, −y + 3);
D_g = {x | x + 4 ≥ 0} = [−4, ∞), Z_g = (−∞, 3].
trditev: MAT-SS-2/transformacije-grafov#naloga1-4
besedilo: »Odgovor: $g(x) = -\sqrt{x + 4} + 3$, $D_g = [-4, \infty)$, $Z_g = (-\infty, 3]$.« -/
theorem naloga1_4 : {P : ℝ × ℝ | P.1 ∈ Ici (-4:ℝ) ∧ P.2 = -√(P.1 + 4) + 3} =
      pres (-1) (-4) 3 '' {P | P.1 ∈ Ici (0:ℝ) ∧ P.2 = √P.1} ∧
    {x : ℝ | x + 4 ≥ 0} = Ici (-4) ∧ (fun x : ℝ => -√(x + 4) + 3) '' Ici (-4) = Iic 3 := by
  refine ⟨?_, naloga1_2.2.1, naloga1_3.2.2.1⟩
  ext ⟨x, y⟩; constructor
  · rintro ⟨h, k⟩
    simp only [mem_Ici] at h k
    exact ⟨(x + 4, √(x + 4)), ⟨by simp only [mem_Ici]; linarith, rfl⟩, by rw [pres, k]; simp⟩
  · rintro ⟨⟨u, v⟩, ⟨h, k⟩, e⟩
    simp only [mem_Ici] at h k
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
    exact ⟨by simp only [mem_Ici]; linarith, by simp only [k, neg_add_cancel_right]; ring⟩

/-- Funkcija iz Naloge 2: g(x) = ½(x − 4)² − 2. -/
noncomputable def h2 (x : ℝ) : ℝ := 1 / 2 * (x - 4) ^ 2 - 2

/-- Naloga 2 a): graf g je slika grafa x² pri skrčitvi v smeri osi y s faktorjem ½ in premikih za 4 v desno in 2 navzdol; ½x² je na vsaki
višini y > 0 širša od x².
trditev: MAT-SS-2/transformacije-grafov#naloga2-1
besedilo: »a) Graf $y = x^2$ s faktorjem $\frac{1}{2}$ skrčimo v smeri osi $y$ (parabola postane širša), premaknemo za $4$ v desno in za $2$ navzdol.« -/
theorem naloga2_1 : graf h2 = pres 1 4 (-2) '' (pres (1 / 2) 0 0 '' graf (fun x => x ^ 2)) ∧
    (∀ y : ℝ, 0 < y → √(y / 1) < √(y / (1 / 2))) := by
  refine ⟨?_, fun y hy => ((pazi_sirina y hy).2.2 (1 / 2) (by norm_num)).2 (by norm_num)⟩
  rw [← graf_pres (g := fun x => 1 / 2 * x ^ 2) (1 / 2) 0 0 fun x => by ring]
  exact graf_pres 1 4 (-2) fun x => by rw [h2]; ring
/-- Predpostavke trditve `naloga2_1` se dajo izpolniti. -/
example := naloga2_1.2 1 (by norm_num)

/-- Naloga 2 a), c): g(x) = ½(x − 4)² − 2 je x² s faktorjem ½, premaknjen za 4 v desno in 2 navzdol; teme
(0, 0) → (4, −2) je najnižja točka, Z_g = [−2, ∞).
trditev: MAT-SS-2/transformacije-grafov#naloga2-ac
besedilo: »Graf $y = x^2$ s faktorjem $\frac{1}{2}$ skrčimo v smeri osi $y$ (parabola postane širša), premaknemo za $4$ v desno in za $2$ navzdol. 2. a) Teme $(0, 0)$ preide v $(4, -2)$. 3. b) Iz $\frac{1}{2}(x - 4)^2 - 2 = 0$ sledi $(x - 4)^2 = 4$, torej $x - 4 = \pm 2$ in $x = 2$ ali $x = 6$. 4. b) $g(0) = \frac{1}{2} \cdot 16 - 2 = 6$, presečišče z osjo $y$ je $(0, 6)$. 5. c) Parabola je odprta navzgor in ima najnižjo točko v temenu, zato je $Z_g = [-2, \infty)$.« -/
theorem naloga2_ac :
    (∀ x : ℝ, 1 / 2 * (x - 4) ^ 2 - 2 = 1 / 2 * (x - 4) ^ 2 + (-2)) ∧ ((0:ℝ) + 4, 1 / 2 * (0:ℝ) + -2) = (4, -2) ∧
    (∀ x : ℝ, -2 ≤ 1 / 2 * (x - 4) ^ 2 - 2 ∧ (1 / 2 * (x - 4) ^ 2 - 2 = -2 ↔ x = 4)) ∧
    range (fun x : ℝ => 1 / 2 * (x - 4) ^ 2 - 2) = Ici (-2) := by
  obtain ⟨h1, h2, _⟩ := teme_parabole (1 / 2) 4 (-2) (by norm_num)
  refine ⟨fun x => by ring, by norm_num, fun x => ⟨by linarith [h1 x], ?_⟩, ?_⟩
  · rw [show 1 / 2 * (x - 4) ^ 2 - 2 = 1 / 2 * (x - 4) ^ 2 + (-2) by ring]; exact h2 x
  · ext y
    simp only [mem_range, mem_Ici]
    constructor
    · rintro ⟨x, rfl⟩; linarith [h1 x]
    · intro hy
      refine ⟨4 + √(2 * (y + 2)), ?_⟩
      rw [show 4 + √(2 * (y + 2)) - 4 = √(2 * (y + 2)) by ring, Real.sq_sqrt (by linarith)]; ring

/-- Naloga 2 b): ½(x − 4)² − 2 = 0 ⟺ (x − 4)² = 4 ⟺ x − 4 = ±2 ⟺ x = 2 ali x = 6; g(0) = ½·16 − 2 = 6.
trditev: MAT-SS-2/transformacije-grafov#naloga2-b
besedilo: »Iz $\frac{1}{2}(x - 4)^2 - 2 = 0$ sledi $(x - 4)^2 = 4$, torej $x - 4 = \pm 2$ in $x = 2$ ali $x = 6$. 4. b) $g(0) = \frac{1}{2} \cdot 16 - 2 = 6$« -/
theorem naloga2_b (x : ℝ) :
    (1 / 2 * (x - 4) ^ 2 - 2 = 0 ↔ (x - 4) ^ 2 = 4) ∧ ((x - 4) ^ 2 = 4 ↔ x - 4 = 2 ∨ x - 4 = -2) ∧
    (x - 4 = 2 ∨ x - 4 = -2 ↔ x = 6 ∨ x = 2) ∧ 1 / 2 * ((0:ℝ) - 4) ^ 2 - 2 = 1 / 2 * 16 - 2 ∧
    1 / 2 * (16:ℝ) - 2 = 6 := by
  refine ⟨⟨fun h => by linarith, fun h => by linarith⟩, ?_, ⟨?_, ?_⟩, by norm_num, by norm_num⟩
  · rw [show (4:ℝ) = 2 ^ 2 by norm_num, sq_eq_sq_iff_eq_or_eq_neg]
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; linarith
    · right; linarith

/-- Naloga 2 b), ničli: ½(x − 4)² − 2 = 0 ⇔ (x − 4)² = 4 ⇔ x − 4 = ±2 ⇔ x = 2 ali x = 6.
trditev: MAT-SS-2/transformacije-grafov#naloga2-3
besedilo: »b) Iz $\frac{1}{2}(x - 4)^2 - 2 = 0$ sledi $(x - 4)^2 = 4$, torej $x - 4 = \pm 2$ in $x = 2$ ali $x = 6$.« -/
theorem naloga2_3 (x : ℝ) : (h2 x = 0 ↔ (x - 4) ^ 2 = 4) ∧ ((x - 4) ^ 2 = 4 ↔ x - 4 = 2 ∨ x - 4 = -2) ∧
    (h2 x = 0 ↔ x = 2 ∨ x = 6) := by
  obtain ⟨a, b, c, _⟩ := naloga2_b x
  exact ⟨a, b, a.trans (b.trans (c.trans or_comm))⟩

/-- Naloga 2 b), os y: g(0) = ½ · 16 − 2 = 6; edina točka grafa na osi y je (0, 6).
trditev: MAT-SS-2/transformacije-grafov#naloga2-4
besedilo: »b) $g(0) = \frac{1}{2} \cdot 16 - 2 = 6$, presečišče z osjo $y$ je $(0, 6)$.« -/
theorem naloga2_4 : h2 0 = 1 / 2 * 16 - 2 ∧ (1:ℝ) / 2 * 16 - 2 = 6 ∧ graf h2 ∩ {P | P.1 = 0} = {(0, 6)} := by
  have a : h2 0 = 6 := by norm_num [h2]
  refine ⟨by norm_num [h2], by norm_num, ?_⟩
  ext ⟨x, y⟩; constructor
  · rintro ⟨h, k⟩
    change x = 0 at k; change y = h2 x at h
    rw [h, k, a]; rfl
  · intro h; obtain ⟨rfl, rfl⟩ := Prod.mk.inj h; exact ⟨a.symm, rfl⟩

/-- Naloga 2 c): najnižja točka je teme (4, −2), zato Z_g = [−2, ∞).
trditev: MAT-SS-2/transformacije-grafov#naloga2-5
besedilo: »c) Parabola je odprta navzgor in ima najnižjo točko v temenu, zato je $Z_g = [-2, \infty)$.« -/
theorem naloga2_5 : Teme h2 (4, -2) ∧ range h2 = Ici (-2) :=
  ⟨(teme_kv (1 / 2) 4 (-2) fun x => by rw [h2]; ring).1 (by norm_num), naloga2_ac.2.2.2⟩

/-- Naloga 2 d): graf g, prezrcaljen čez os y, je graf g(−x) = ½(−x − 4)² − 2 = ½(x + 4)² − 2, ker je (−x − 4)² = (x + 4)².
trditev: MAT-SS-2/transformacije-grafov#naloga2-6
besedilo: »d) Zrcaljenje čez os $y$ da $g(-x) = \frac{1}{2}(-x - 4)^2 - 2 = \frac{1}{2}(x + 4)^2 - 2$, ker je $(-x - 4)^2 = (x + 4)^2$.« -/
theorem naloga2_6 : (∀ x : ℝ, h2 (-x) = 1 / 2 * (-x - 4) ^ 2 - 2 ∧ 1 / 2 * (-x - 4) ^ 2 - 2 = 1 / 2 * (x + 4) ^ 2 - 2 ∧
    (-x - 4) ^ 2 = (x + 4) ^ 2) ∧ (fun P : ℝ × ℝ => (-P.1, P.2)) '' graf h2 = graf (fun x => 1 / 2 * (x + 4) ^ 2 - 2) := by
  have e : ∀ x : ℝ, h2 (-x) = 1 / 2 * (x + 4) ^ 2 - 2 := fun x => by rw [h2]; ring
  exact ⟨fun x => ⟨rfl, by ring, by ring⟩, by rw [← (zrcaljenji_razteg h2 1).2.1]; simp only [e]⟩

/-- Naloga 2, odgovor: teme (4, −2), ničli 2 in 6, presečišče z osjo y (0, 6), Z_g = [−2, ∞); prezrcaljeni graf je y = ½(x + 4)² − 2 s temenom
(−4, −2).
trditev: MAT-SS-2/transformacije-grafov#naloga2-8
besedilo: »Odgovor: teme $(4, -2)$; ničli $2$ in $6$, presečišče $(0, 6)$; $Z_g = [-2, \infty)$; zrcaljeni graf ima predpis $y = \frac{1}{2}(x + 4)^2 - 2$ in teme $(-4, -2)$.« -/
theorem naloga2_8 : Teme h2 (4, -2) ∧ {x | h2 x = 0} = {2, 6} ∧ graf h2 ∩ {P | P.1 = 0} = {(0, 6)} ∧ range h2 = Ici (-2) ∧
    (fun P : ℝ × ℝ => (-P.1, P.2)) '' graf h2 = graf (fun x => 1 / 2 * (x + 4) ^ 2 - 2) ∧
    Teme (fun x => 1 / 2 * (x + 4) ^ 2 - 2) (-4, -2) :=
  ⟨naloga2_5.1, by ext x; exact (naloga2_3 x).2.2, naloga2_4.2.2, naloga2_5.2, naloga2_6.2,
    (teme_kv (1 / 2) (-4) (-2) fun x => by ring).1 (by norm_num)⟩

/-- Naloga 2 d): zrcaljenje čez os y da g(−x) = ½(−x − 4)² − 2 = ½(x + 4)² − 2 (ker je (−x − 4)² = (x + 4)²);
teme (4, −2) preide v (−4, −2) (najmanjša vrednost natanko pri x = −4).
trditev: MAT-SS-2/transformacije-grafov#naloga2-d
besedilo: »Zrcaljenje čez os $y$ da $g(-x) = \frac{1}{2}(-x - 4)^2 - 2 = \frac{1}{2}(x + 4)^2 - 2$, ker je $(-x - 4)^2 = (x + 4)^2$. 7. d) Teme $(4, -2)$ preide v $(-4, -2)$.« -/
theorem naloga2_d :
    (∀ x : ℝ, 1 / 2 * (-x - 4) ^ 2 - 2 = 1 / 2 * (x + 4) ^ 2 - 2 ∧ (-x - 4) ^ 2 = (x + 4) ^ 2) ∧
    (∀ x : ℝ, -2 ≤ 1 / 2 * (x + 4) ^ 2 - 2 ∧ (1 / 2 * (x + 4) ^ 2 - 2 = -2 ↔ x = -4)) := by
  obtain ⟨h1, h2, _⟩ := teme_parabole (1 / 2) (-4) (-2) (by norm_num)
  refine ⟨fun x => ⟨by ring, by ring⟩, fun x => ⟨?_, ?_⟩⟩
  · have := h1 x; rw [show x - -4 = x + 4 by ring] at this; linarith
  · have := h2 x; rw [show x - -4 = x + 4 by ring] at this
    rw [show 1 / 2 * (x + 4) ^ 2 - 2 = 1 / 2 * (x + 4) ^ 2 + -2 by ring]; exact this

/-- Naloga 3 a), b): f(x) = 2|x − 1| − 4 je |x| raztegnjen s faktorjem 2, premaknjen za 1 v desno in 4 navzdol;
teme (1, −4) je najnižja točka; ničli: |x − 1| = 2 ⟺ x = −1 ali x = 3; f(0) = 2·1 − 4 = −2; Z_f = [−4, ∞).
trditev: MAT-SS-2/transformacije-grafov#naloga3-ab
besedilo: »Graf $y = |x|$ raztegnemo s faktorjem $2$ v smeri osi $y$, premaknemo za $1$ v desno in za $4$ navzdol. Teme $(0, 0)$ preide v $(1, -4)$. 2. b) Iz $2|x - 1| - 4 = 0$ sledi $|x - 1| = 2$, torej $x - 1 = \pm 2$ in $x = -1$ ali $x = 3$. 3. b) $f(0) = 2 \cdot 1 - 4 = -2$. Graf je »V« z najnižjo točko v temenu, zato je $Z_f = [-4, \infty)$.« -/
theorem naloga3_ab :
    (∀ x : ℝ, -4 ≤ 2 * |x - 1| - 4) ∧ 2 * |(1:ℝ) - 1| - 4 = -4 ∧
    (∀ x : ℝ, (2 * |x - 1| - 4 = 0 ↔ |x - 1| = 2) ∧ (|x - 1| = 2 ↔ x - 1 = 2 ∨ x - 1 = -2) ∧
      (x - 1 = 2 ∨ x - 1 = -2 ↔ x = 3 ∨ x = -1)) ∧
    2 * |(0:ℝ) - 1| - 4 = 2 * 1 - 4 ∧ (2:ℝ) * 1 - 4 = -2 ∧ range (fun x : ℝ => 2 * |x - 1| - 4) = Ici (-4) := by
  refine ⟨fun x => by linarith [abs_nonneg (x - 1)], by norm_num, fun x => ⟨⟨fun h => by linarith,
    fun h => by rw [h]; norm_num⟩, abs_eq (by norm_num), ⟨?_, ?_⟩⟩, by norm_num, by norm_num, ?_⟩
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · rintro (h | h)
    · left; linarith
    · right; linarith
  · ext y
    simp only [mem_range, mem_Ici]
    constructor
    · rintro ⟨x, rfl⟩; linarith [abs_nonneg (x - 1)]
    · intro hy
      refine ⟨1 + (y + 4) / 2, ?_⟩
      rw [show 1 + (y + 4) / 2 - 1 = (y + 4) / 2 by ring, abs_of_nonneg (by linarith)]; ring

/-- Funkcija iz Naloge 3: f(x) = 2|x − 1| − 4. -/
noncomputable def h3 (x : ℝ) : ℝ := 2 * |x - 1| - 4

/-- Naloga 3 a): graf f je slika grafa |x| pri raztegu s faktorjem 2 in premikih za 1 v desno in 4 navzdol; teme (0, 0) preide v (1, −4).
trditev: MAT-SS-2/transformacije-grafov#naloga3-1
besedilo: »a) Graf $y = |x|$ raztegnemo s faktorjem $2$ v smeri osi $y$, premaknemo za $1$ v desno in za $4$ navzdol. Teme $(0, 0)$ preide v $(1, -4)$.« -/
theorem naloga3_1 : graf h3 = pres 1 1 (-4) '' (pres 2 0 0 '' graf (fun x => |x|)) ∧ pres 1 1 (-4) (pres 2 0 0 (0, 0)) = (1, -4) ∧
    Teme (fun x => |x|) (0, 0) ∧ Teme h3 (1, -4) := by
  refine ⟨?_, by norm_num [pres], ?_, ?_⟩
  · rw [← graf_pres (g := fun x => 2 * |x|) 2 0 0 fun x => by simp]
    exact graf_pres 1 1 (-4) fun x => by rw [h3]; ring
  · simpa using (teme_abs (g := fun x => |x|) 1 1 0 0 one_ne_zero fun x => by simp).1 one_pos
  · simpa using (teme_abs (g := h3) 2 1 1 (-4) one_ne_zero fun x => by rw [h3, one_mul]; ring).1 two_pos

/-- Naloga 3 b), ničli: 2|x − 1| − 4 = 0 ⇔ |x − 1| = 2 ⇔ x − 1 = ±2 ⇔ x = −1 ali x = 3.
trditev: MAT-SS-2/transformacije-grafov#naloga3-2
besedilo: »b) Iz $2|x - 1| - 4 = 0$ sledi $|x - 1| = 2$, torej $x - 1 = \pm 2$ in $x = -1$ ali $x = 3$.« -/
theorem naloga3_2 (x : ℝ) : (h3 x = 0 ↔ |x - 1| = 2) ∧ (|x - 1| = 2 ↔ x - 1 = 2 ∨ x - 1 = -2) ∧
    (h3 x = 0 ↔ x = -1 ∨ x = 3) := by
  obtain ⟨a, b, c⟩ := naloga3_ab.2.2.1 x
  exact ⟨a, b, a.trans (b.trans (c.trans or_comm))⟩

/-- Naloga 3 b): f(0) = 2 · 1 − 4 = −2; najnižja točka je teme (1, −4), zato Z_f = [−4, ∞).
trditev: MAT-SS-2/transformacije-grafov#naloga3-3
besedilo: »b) $f(0) = 2 \cdot 1 - 4 = -2$. Graf je »V« z najnižjo točko v temenu, zato je $Z_f = [-4, \infty)$.« -/
theorem naloga3_3 : h3 0 = 2 * 1 - 4 ∧ (2:ℝ) * 1 - 4 = -2 ∧ Teme h3 (1, -4) ∧ range h3 = Ici (-4) :=
  ⟨naloga3_ab.2.2.2.1, by norm_num, naloga3_1.2.2.2, naloga3_ab.2.2.2.2.2⟩

/-- Naloga 3 c): g(x) = f(2x) = 2|2x − 1| − 4; graf g je graf f s polovičnimi abscisami; teme (1, −4) → (½, −4), ničli −1, 3 → −½, 3/2.
trditev: MAT-SS-2/transformacije-grafov#naloga3-4
besedilo: »c) $g(x) = 2|2x - 1| - 4$. Vodoravna skrčitev s faktorjem $2$ prepolovi abscise: teme $(1, -4)$ preide v $\left(\frac{1}{2}, -4\right)$, ničli $-1$ in $3$ v $-\frac{1}{2}$ in $\frac{3}{2}$.« -/
theorem naloga3_4 : (∀ x, h3 (2 * x) = 2 * |2 * x - 1| - 4) ∧
    graf (fun x => h3 (2 * x)) = (fun P : ℝ × ℝ => (P.1 / 2, P.2)) '' graf h3 ∧ Teme (fun x => h3 (2 * x)) (1 / 2, -4) ∧
    ((-1:ℝ) / 2 = -(1 / 2) ∧ {x | h3 (2 * x) = 0} = {-(1 / 2), 3 / 2}) := by
  refine ⟨fun x => rfl, skrcitev h3 2 two_ne_zero, (teme_abs 2 2 1 (-4) two_ne_zero fun x => by rw [h3]; ring).1 two_pos,
    by norm_num, ?_⟩
  ext x; rw [mem_ofPred_eq, (naloga3_2 (2 * x)).2.2, mem_insert_iff, mem_singleton_iff]
  exact or_congr ⟨fun h => by linarith, fun h => by linarith⟩ ⟨fun h => by linarith, fun h => by linarith⟩

/-- Naloga 3 c), preizkus: g(3/2) = f(2 · 3/2) = 2 · |2| − 4 = 0.
trditev: MAT-SS-2/transformacije-grafov#naloga3-5
besedilo: »c) Preizkus: $g\left(\frac{3}{2}\right) = 2 \cdot |2| - 4 = 0$.« -/
theorem naloga3_5 : h3 (2 * (3 / 2)) = 2 * |2| - 4 ∧ 2 * |(2:ℝ)| - 4 = 0 := by
  constructor <;> norm_num [h3]

/-- Naloga 3 c): g(x) = f(2x) = 2|2x − 1| − 4; teme (1/2, −4) je najnižja točka; ničli: g(x) = 0 ⟺ x = −1/2
ali x = 3/2; preizkus g(3/2) = 2·|2| − 4 = 0.
trditev: MAT-SS-2/transformacije-grafov#naloga3-c
besedilo: »$g(x) = 2|2x - 1| - 4$. Vodoravna skrčitev s faktorjem $2$ prepolovi abscise: teme $(1, -4)$ preide v $\left(\frac{1}{2}, -4\right)$, ničli $-1$ in $3$ v $-\frac{1}{2}$ in $\frac{3}{2}$. 5. c) Preizkus: $g\left(\frac{3}{2}\right) = 2 \cdot |2| - 4 = 0$.« -/
theorem naloga3_c :
    (∀ x : ℝ, 2 * |2 * x - 1| - 4 = (fun u : ℝ => 2 * |u - 1| - 4) (2 * x)) ∧
    (∀ x : ℝ, -4 ≤ 2 * |2 * x - 1| - 4 ∧ (2 * |2 * x - 1| - 4 = -4 ↔ x = 1 / 2)) ∧
    (∀ x : ℝ, 2 * |2 * x - 1| - 4 = 0 ↔ x = -1 / 2 ∨ x = 3 / 2) ∧
    2 * |2 * (3 / 2 : ℝ) - 1| - 4 = 2 * |(2:ℝ)| - 4 ∧ 2 * |(2:ℝ)| - 4 = 0 := by
  refine ⟨fun x => rfl, fun x => ⟨by linarith [abs_nonneg (2 * x - 1)], ⟨fun h => ?_, ?_⟩⟩, fun x => ?_,
    by norm_num, by norm_num⟩
  · have : |2 * x - 1| = 0 := by linarith
    rw [abs_eq_zero] at this; linarith
  · rintro rfl; norm_num
  · constructor
    · intro h
      have : |2 * x - 1| = 2 := by linarith
      rcases (abs_eq (by norm_num)).mp this with h1 | h1
      · right; linarith
      · left; linarith
    · rintro (rfl | rfl) <;> norm_num

/-- Naloga 3 d), koraki: za x ≥ 1 je f(x) = 2x − 6 in 2x − 6 ≤ x − 1 ⟺ x ≤ 5; za x < 1 je f(x) = −2x − 2 in
−2x − 2 ≤ x − 1 ⟺ x ≥ −1/3; preizkus krajišč f(5) = 4 = 5 − 1, f(−1/3) = −4/3 = −1/3 − 1.
trditev: MAT-SS-2/transformacije-grafov#naloga3-d-koraki
besedilo: »Za $x \ge 1$ je $f(x) = 2(x - 1) - 4 = 2x - 6$. Iz $2x - 6 \le x - 1$ sledi $x \le 5$, s pogojem $x \ge 1$ torej $1 \le x \le 5$. 7. d) Za $x < 1$ je $f(x) = -2(x - 1) - 4 = -2x - 2$. Iz $-2x - 2 \le x - 1$ sledi $-3x \le 1$ in $x \ge -\frac{1}{3}$, s pogojem $x < 1$ torej $-\frac{1}{3} \le x < 1$. 8. d) Rešitev je unija obeh delov, $\left[-\frac{1}{3}, 5\right]$. Preizkus krajišč: $f(5) = 4 = 5 - 1$ in $f\left(-\frac{1}{3}\right) = -\frac{4}{3} = -\frac{1}{3} - 1$.« -/
theorem naloga3_d_koraki :
    (∀ x : ℝ, 1 ≤ x → 2 * |x - 1| - 4 = 2 * (x - 1) - 4 ∧ 2 * (x - 1) - 4 = 2 * x - 6) ∧
    (∀ x : ℝ, 2 * x - 6 ≤ x - 1 ↔ x ≤ 5) ∧
    (∀ x : ℝ, x < 1 → 2 * |x - 1| - 4 = -2 * (x - 1) - 4 ∧ -2 * (x - 1) - 4 = -2 * x - 2) ∧
    (∀ x : ℝ, -2 * x - 2 ≤ x - 1 ↔ -3 * x ≤ 1) ∧ (∀ x : ℝ, -3 * x ≤ 1 ↔ -1 / 3 ≤ x) ∧
    2 * |(5:ℝ) - 1| - 4 = 4 ∧ (4:ℝ) = 5 - 1 ∧ 2 * |(-1 / 3 : ℝ) - 1| - 4 = -4 / 3 ∧ (-4 / 3 : ℝ) = -1 / 3 - 1 := by
  refine ⟨fun x hx => ⟨by rw [abs_of_nonneg (by linarith)], by ring⟩,
    fun x => ⟨fun h => by linarith, fun h => by linarith⟩,
    fun x hx => ⟨by rw [abs_of_neg (by linarith)]; ring, by ring⟩,
    fun x => ⟨fun h => by linarith, fun h => by linarith⟩, fun x => ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num, by norm_num, ?_, by norm_num⟩
  rw [abs_of_neg (by norm_num)]; norm_num

/-- Naloga 3 d), x ≥ 1: f(x) = 2(x − 1) − 4 = 2x − 6; 2x − 6 ≤ x − 1 ⇔ x ≤ 5; s pogojem x ≥ 1 je rešitev 1 ≤ x ≤ 5.
trditev: MAT-SS-2/transformacije-grafov#naloga3-6
besedilo: »Za $x \ge 1$ je $f(x) = 2(x - 1) - 4 = 2x - 6$. Iz $2x - 6 \le x - 1$ sledi $x \le 5$, s pogojem $x \ge 1$ torej $1 \le x \le 5$.« -/
theorem naloga3_6 : (∀ x : ℝ, x ≥ 1 → h3 x = 2 * (x - 1) - 4 ∧ 2 * (x - 1) - 4 = 2 * x - 6) ∧
    (∀ x : ℝ, 2 * x - 6 ≤ x - 1 ↔ x ≤ 5) ∧ {x | x ≥ 1 ∧ h3 x ≤ x - 1} = Icc 1 5 := by
  refine ⟨fun x h => naloga3_d_koraki.1 x h, naloga3_d_koraki.2.1, ?_⟩
  ext x; refine and_congr_right fun h => ?_
  obtain ⟨a, b⟩ := naloga3_d_koraki.1 x h
  rw [show h3 x = 2 * x - 6 from a.trans b]; exact naloga3_d_koraki.2.1 x
/-- Predpostavke trditve `naloga3_6` se dajo izpolniti. -/
example := naloga3_6.1 5 (by norm_num)

/-- Naloga 3 d), x < 1: f(x) = −2(x − 1) − 4 = −2x − 2; −2x − 2 ≤ x − 1 ⇔ −3x ≤ 1 ⇔ x ≥ −1/3; s pogojem x < 1 je rešitev −1/3 ≤ x < 1.
trditev: MAT-SS-2/transformacije-grafov#naloga3-7
besedilo: »d) Za $x < 1$ je $f(x) = -2(x - 1) - 4 = -2x - 2$. Iz $-2x - 2 \le x - 1$ sledi $-3x \le 1$ in $x \ge -\frac{1}{3}$, s pogojem $x < 1$ torej $-\frac{1}{3} \le x < 1$.« -/
theorem naloga3_7 : (∀ x : ℝ, x < 1 → h3 x = -2 * (x - 1) - 4 ∧ -2 * (x - 1) - 4 = -2 * x - 2) ∧
    (∀ x : ℝ, (-2 * x - 2 ≤ x - 1 ↔ -3 * x ≤ 1) ∧ (-3 * x ≤ 1 ↔ x ≥ -(1 / 3))) ∧
    {x | x < 1 ∧ h3 x ≤ x - 1} = Ico (-(1 / 3)) 1 := by
  have k : ∀ x : ℝ, (-2 * x - 2 ≤ x - 1 ↔ -3 * x ≤ 1) ∧ (-3 * x ≤ 1 ↔ x ≥ -(1 / 3)) := fun x =>
    ⟨⟨fun h => by linarith, fun h => by linarith⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  refine ⟨fun x h => naloga3_d_koraki.2.2.1 x h, k, ?_⟩
  ext x; rw [mem_Ico, and_comm (a := -(1 / 3) ≤ x)]; refine and_congr_right fun h => ?_
  obtain ⟨a, b⟩ := naloga3_d_koraki.2.2.1 x h
  rw [show h3 x = -2 * x - 2 from a.trans b]; exact (k x).1.trans (k x).2
/-- Predpostavke trditve `naloga3_7` se dajo izpolniti. -/
example := naloga3_7.1 0 (by norm_num)

/-- Naloga 3 d) (in blok RACUN): f(x) ≤ x − 1 ⟺ x ∈ [−1/3, 5]; enačba f(x) = x − 1 ima natanko rešitvi −1/3 in 5.
trditev: MAT-SS-2/transformacije-grafov#naloga3-d
besedilo: »Rešitev je unija obeh delov, $\left[-\frac{1}{3}, 5\right]$. Preizkus krajišč: $f(5) = 4 = 5 - 1$ in $f\left(-\frac{1}{3}\right) = -\frac{4}{3} = -\frac{1}{3} - 1$.« -/
theorem naloga3_d (x : ℝ) :
    (2 * |x - 1| - 4 ≤ x - 1 ↔ -1 / 3 ≤ x ∧ x ≤ 5) ∧ (2 * |x - 1| - 4 = x - 1 ↔ x = -1 / 3 ∨ x = 5) := by
  rcases le_or_gt 1 x with hx | hx
  · rw [abs_of_nonneg (by linarith)]
    refine ⟨⟨fun h => ⟨by linarith, by linarith⟩, fun h => by linarith⟩, ⟨fun h => Or.inr (by linarith), ?_⟩⟩
    rintro (h | h) <;> linarith
  · rw [abs_of_neg (by linarith)]
    refine ⟨⟨fun h => ⟨by linarith, by linarith⟩, fun h => by linarith⟩, ⟨fun h => Or.inl (by linarith), ?_⟩⟩
    rintro (h | h) <;> linarith

/-! ## Drugače -/

/-- Naloga 3, odgovor: teme (1, −4), ničli −1 in 3, f(0) = −2, Z_f = [−4, ∞); g(x) = f(2x) = 2|2x − 1| − 4 s temenom (½, −4) in ničlama
−½, 3/2; f(x) ≤ x − 1 natanko na [−1/3, 5].
trditev: MAT-SS-2/transformacije-grafov#naloga3-9
besedilo: »Odgovor: teme $(1, -4)$; ničli $-1$ in $3$, $f(0) = -2$, $Z_f = [-4, \infty)$; $g(x) = 2|2x - 1| - 4$ s temenom $\left(\frac{1}{2}, -4\right)$ in ničlama $-\frac{1}{2}$, $\frac{3}{2}$; neenačba velja za $x \in \left[-\frac{1}{3}, 5\right]$.« -/
theorem naloga3_9 : Teme h3 (1, -4) ∧ {x | h3 x = 0} = {-1, 3} ∧ h3 0 = -2 ∧ range h3 = Ici (-4) ∧
    (∀ x, h3 (2 * x) = 2 * |2 * x - 1| - 4) ∧ Teme (fun x => h3 (2 * x)) (1 / 2, -4) ∧
    {x | h3 (2 * x) = 0} = {-(1 / 2), 3 / 2} ∧ {x | h3 x ≤ x - 1} = Icc (-(1 / 3)) 5 := by
  refine ⟨naloga3_1.2.2.2, by ext x; exact (naloga3_2 x).2.2, by norm_num [h3], naloga3_3.2.2.2, naloga3_4.1, naloga3_4.2.2.1,
    naloga3_4.2.2.2.2, ?_⟩
  ext x; rw [mem_Icc, ← neg_div]; exact (naloga3_d x).1

/-- Korak za korakom: g(x) = 3√(x + 1) − 2; (0, 0), (1, 1), (4, 2) → (−1, 0), (0, 1), (3, 2) → (−1, 0), (0, 3),
(3, 6) → (−1, −2), (0, 1), (3, 4); preizkus g(3) = 3√4 − 2 = 6 − 2 = 4 in g(−1) = −2, g(0) = 1.
trditev: MAT-SS-2/transformacije-grafov#korak-za-korakom
besedilo: »Na grafu $f(x) = \sqrt{x}$ izberi lahke točke: $(0, 0)$, $(1, 1)$, $(4, 2)$. 2. Oklepaj $x + 1 = x - (-1)$ da $p = -1$: vsak $x$ zmanjšaj za $1$. Točke so $(-1, 0)$, $(0, 1)$, $(3, 2)$. 3. Faktor $3$ pomnoži vrednosti: $(-1, 0)$, $(0, 3)$, $(3, 6)$. 4. Na koncu odštej $2$ od vrednosti: $(-1, -2)$, $(0, 1)$, $(3, 4)$. 5. Preizkus pri $x = 3$: $g(3) = 3\sqrt{4} - 2 = 6 - 2 = 4$.« -/
theorem korak_za_korakom :
    ((0:ℝ) + -1 = -1 ∧ (1:ℝ) + -1 = 0 ∧ (4:ℝ) + -1 = 3) ∧ (3 * (0:ℝ) = 0 ∧ 3 * (1:ℝ) = 3 ∧ 3 * (2:ℝ) = 6) ∧
    ((0:ℝ) - 2 = -2 ∧ (3:ℝ) - 2 = 1 ∧ (6:ℝ) - 2 = 4) ∧
    3 * √((3:ℝ) + 1) - 2 = 3 * √4 - 2 ∧ 3 * √(4:ℝ) - 2 = 6 - 2 ∧ (6:ℝ) - 2 = 4 ∧
    3 * √((-1:ℝ) + 1) - 2 = -2 ∧ 3 * √((0:ℝ) + 1) - 2 = 1 := by
  have h4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by rw [h4]; norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Korak 1: (0, 0), (1, 1) in (4, 2) ležijo na grafu √x.
trditev: MAT-SS-2/transformacije-grafov#korak-1
besedilo: »Na grafu $f(x) = \sqrt{x}$ izberi lahke točke: $(0, 0)$, $(1, 1)$, $(4, 2)$.« -/
theorem korak_1 : ((0:ℝ), (0:ℝ)) ∈ graf (fun x => √x) ∧ ((1:ℝ), (1:ℝ)) ∈ graf (fun x => √x) ∧
    ((4:ℝ), (2:ℝ)) ∈ graf (fun x => √x) :=
  ⟨by norm_num [graf], by norm_num [graf], zrcaljenje_korena.1.symm⟩

/-- Korak 2: x + 1 = x − p natanko za p = −1; točke (0, 0), (1, 1), (4, 2) grafa √x preidejo v (−1, 0), (0, 1), (3, 2) na grafu √(x + 1).
trditev: MAT-SS-2/transformacije-grafov#korak-2
besedilo: »Oklepaj $x + 1 = x - (-1)$ da $p = -1$: vsak $x$ zmanjšaj za $1$. Točke so $(-1, 0)$, $(0, 1)$, $(3, 2)$.« -/
theorem korak_2 : (∀ x : ℝ, x + 1 = x - (-1)) ∧ (∀ p : ℝ, (∀ x : ℝ, x + 1 = x - p) ↔ p = -1) ∧
    (pres 1 (-1) 0 (0, 0) = (-1, 0) ∧ pres 1 (-1) 0 (1, 1) = (0, 1) ∧ pres 1 (-1) 0 (4, 2) = (3, 2)) ∧
    graf (fun x => √(x + 1)) = pres 1 (-1) 0 '' graf (fun x => √x) := by
  refine ⟨fun x => by ring, fun p => ⟨fun h => by linarith [h 0], fun h x => by rw [h]; ring⟩, ?_, graf_pres 1 (-1) 0 fun x => ?_⟩
  · refine ⟨?_, ?_, ?_⟩ <;> norm_num [pres]
  · rw [sub_neg_eq_add, one_mul, add_zero]

/-- Korak 5: g(x) = 3√(x + 1) − 2 je slika √x pri (x, y) ↦ (x − 1, 3y − 2); g(3) = 3√4 − 2 = 6 − 2 = 4, kar se ujema s točko, v katero preide
(4, 2).
trditev: MAT-SS-2/transformacije-grafov#korak-5
besedilo: »Preizkus pri $x = 3$: $g(3) = 3\sqrt{4} - 2 = 6 - 2 = 4$. Ujema se.« -/
theorem korak_5 : graf (fun x => 3 * √(x + 1) - 2) = pres 3 (-1) (-2) '' graf (fun x => √x) ∧
    (fun x => 3 * √(x + 1) - 2) 3 = 3 * √(4:ℝ) - 2 ∧ 3 * √(4:ℝ) - 2 = 6 - 2 ∧ (6:ℝ) - 2 = 4 ∧
    pres 3 (-1) (-2) (4, 2) = (3, 4) := by
  refine ⟨graf_pres 3 (-1) (-2) fun x => by rw [sub_neg_eq_add, sub_eq_add_neg], by norm_num, ?_, by norm_num,
    by norm_num [pres]⟩
  rw [zrcaljenje_korena.1]; norm_num

/-- Korak za korakom (zrcaljenje): g(x) = √(−x) + 1; (0, 0), (1, 1), (4, 2) → (0, 0), (−1, 1), (−4, 2) →
(0, 1), (−1, 2), (−4, 3); g(−4) = √4 + 1 = 3; √(−x) je definiran za x ≤ 0.
trditev: MAT-SS-2/transformacije-grafov#korak-zrcaljenje
besedilo: »Minus pri vhodu obrne predznak vsakega $x$: iz $(0, 0)$, $(1, 1)$, $(4, 2)$ nastanejo $(0, 0)$, $(-1, 1)$, $(-4, 2)$. Prištevanje $1$ jih dvigne v $(0, 1)$, $(-1, 2)$, $(-4, 3)$. Preizkus: $g(-4) = \sqrt{4} + 1 = 3$. Zrcali se tudi definicijsko območje: namesto $x \ge 0$ je zdaj $x \le 0$.« -/
theorem korak_zrcaljenje :
    √(-(0:ℝ)) + 1 = 1 ∧ √(-(-1:ℝ)) + 1 = 2 ∧ √(-(-4:ℝ)) + 1 = √4 + 1 ∧ √(4:ℝ) + 1 = 3 ∧
    ∀ x : ℝ, 0 ≤ -x ↔ x ≤ 0 := by
  have h4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  refine ⟨by norm_num, by norm_num, by norm_num, by rw [h4]; norm_num, fun x => neg_nonneg⟩

/-! ## Preveri se -/

/-- Preveri se 1: (2x)² = 4x², x² + 5 = 1·x² + 5, faktorji 4 > 3 > 1 > ½ (od najožje do najširše).
trditev: MAT-SS-2/transformacije-grafov#kviz1
besedilo: »Širino določa samo faktor: $(2x)^2 = 4x^2$ je najožja, sledi $3x^2$. Prištevanje $5$ parabolo le dvigne, zato je $x^2 + 5$ široka kot $x^2$. Faktor $\frac{1}{2}$ jo razširi.« -/
theorem kviz1 :
    (∀ x : ℝ, (2 * x) ^ 2 = 4 * x ^ 2) ∧ (∀ x : ℝ, x ^ 2 + 5 = 1 * x ^ 2 + 5) ∧
    (3:ℝ) < 4 ∧ (1:ℝ) < 3 ∧ (1 / 2 : ℝ) < 1 := by
  refine ⟨fun x => by ring, fun x => by ring, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 2: (4, 2) preide pri g(x) = −2√(x − 1) + 3 v (4 + 1; −2·2 + 3) = (5, −1), in res g(5) = −1;
napačni odgovori: 2·2 + 3 = 7, −2·(2 + 3) = −10, g(4) = −2√3 + 3 ≈ −0,46.
trditev: MAT-SS-2/transformacije-grafov#kviz2
besedilo: »Točka $(x, y)$ preide v $(x + p,\ ay + q)$: $x = 4 + 1 = 5$ in $y = -2 \cdot 2 + 3 = -1$. Nova točka je $(5, -1)$.« -/
theorem kviz2 :
    ((4:ℝ) + 1, -2 * (2:ℝ) + 3) = (5, -1) ∧ -2 * √((5:ℝ) - 1) + 3 = -1 ∧ 2 * (2:ℝ) + 3 = 7 ∧
    -2 * ((2:ℝ) + 3) = -10 ∧ |(-2 * √((4:ℝ) - 1) + 3) - (-0.46)| < 0.005 := by
  have h4 : √(4:ℝ) = 2 := by rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  have s1 : (1.7320 : ℝ) < √3 := by rw [Real.lt_sqrt (by norm_num)]; norm_num
  have s2 : √3 < (1.7321 : ℝ) := by rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨by norm_num, by norm_num [h4], by norm_num, by norm_num, ?_⟩
  norm_num
  rw [abs_lt]; constructor <;> linarith

/-- Preveri se 2, napačna pot −0,46: to je g(4) = −2√3 + 3 ≈ −0,46, točka (4, 2) pa preide v absciso 4 + 1 = 5, kjer je g(5) = −1.
trditev: MAT-SS-2/transformacije-grafov#kviz2-046
besedilo: »To je $g(4)$. Točka se premakne tudi vodoravno, v $x = 5$.« -/
theorem kviz2_046 : |(-2 * √((4:ℝ) - 1) + 3) - (-0.46)| < 0.005 ∧ (pres (-2) 1 3 (4, 2)).1 = 5 ∧ -2 * √((5:ℝ) - 1) + 3 = -1 ∧
    -2 * √((4:ℝ) - 1) + 3 ≠ -1 := by
  have a := kviz2.2.2.2.2
  refine ⟨a, by norm_num [pres], kviz2.2.1, fun h => ?_⟩
  rw [h] at a; norm_num at a

/-- Preveri se 3 in 6: g(x) = f(x − 3) ima pri x vrednost f pri x − 3 (graf 3 v desno: (x, y) ↦ (x + 3, y));
jutrišnja temperatura je T(t − 5), graf 5 minut v desno.
trditev: MAT-SS-2/transformacije-grafov#kviz3-6
besedilo: »Jutri ima zrak ob času $t$ tisto temperaturo, kot jo je danes imel ob $t - 5$. Graf se premakne za $5$ minut v desno.« -/
theorem kviz3_6 (f : ℝ → ℝ) :
    graf (fun x => f (x - 3)) = (fun P : ℝ × ℝ => (P.1 + 3, P.2)) '' graf f ∧
    graf (fun t => f (t - 5)) = (fun P : ℝ × ℝ => (P.1 + 5, P.2)) '' graf f :=
  ⟨(premika f 3 0).2, (premika f 5 0).2⟩

/-- Preveri se 4: g(x) = −2|x − 1| + 3 ima vrh (1, 3) (največja vrednost 3 natanko pri x = 1), en korak desno od
vrha je za 2 niže (g(2) = 1), zato a = −2.
trditev: MAT-SS-2/transformacije-grafov#kviz4
besedilo: »Vrh je v $(1, 3)$. En korak desno od vrha je graf za $2$ niže, pri $|x|$ pa bi bil za $1$ više: $a = -2$ in $g(x) = -2|x - 1| + 3$.« -/
theorem kviz4 :
    (∀ x : ℝ, -2 * |x - 1| + 3 ≤ 3 ∧ (-2 * |x - 1| + 3 = 3 ↔ x = 1)) ∧ -2 * |(2:ℝ) - 1| + 3 = 1 ∧
    (-2 * |(2:ℝ) - 1| + 3) - (-2 * |(1:ℝ) - 1| + 3) = -2 := by
  refine ⟨fun x => ⟨by linarith [abs_nonneg (x - 1)], ⟨fun h => ?_, by rintro rfl; norm_num⟩⟩, by norm_num,
    by norm_num⟩
  have : |x - 1| = 0 := by linarith
  rw [abs_eq_zero] at this; linarith

/-- Preveri se 5, 1. korak: x − 2 = 0 natanko pri x = 2, |x − 2| ima konico (teme) v (2, 0).
trditev: MAT-SS-2/transformacije-grafov#kviz5-1
besedilo: »oklepaj je enak $0$ pri $x = 2$, zato je konica tam.« -/
theorem kviz5_1 : (∀ x : ℝ, x - 2 = 0 ↔ x = 2) ∧ Teme (fun x => |x - 2|) (2, 0) :=
  ⟨fun _ => sub_eq_zero, by simpa using (teme_abs (g := fun x => |x - 2|) 1 1 2 0 one_ne_zero fun x => by simp).1 one_pos⟩

/-- Preveri se 5: −|x − 2| + 3 je zrcaljenje grafa |x − 2| čez os x (minus zunaj), nato dvig za 3; vrh je (2, 3):
g(2) = −0 + 3 = 3.
trditev: MAT-SS-2/transformacije-grafov#kviz5
besedilo: »Prištevanje zunaj res dvigne graf. Preizkus: $g(2) = -0 + 3 = 3$, vrh je v $(2, 3)$.« -/
theorem kviz5 :
    graf (fun x => -|x - 2|) = (fun P : ℝ × ℝ => (P.1, -P.2)) '' graf (fun x => |x - 2|) ∧
    -|(2:ℝ) - 2| + 3 = 3 ∧ ∀ x : ℝ, -|x - 2| + 3 ≤ 3 :=
  ⟨(zrcaljenji_razteg _ 1).1, by norm_num, fun x => by linarith [abs_nonneg (x - 2)]⟩
/-- Predpostavke trditve `razteg_y` se dajo izpolniti. -/
example := (⟨(razteg_y 2).2.2.2.2.2.1 (by norm_num) 3, (razteg_y (1 / 2)).2.2.2.2.2.2.1 (by norm_num [abs_le]) 3,
  (razteg_y (-2)).2.2.2.2.2.2.2 (by norm_num) 3⟩ : _ ∧ _ ∧ _)
/-- Predpostavke trditve `razteg_x` se dajo izpolniti. -/
example := razteg_x.2.2.2.1 2 2 (by norm_num) (by norm_num)
/-- Predpostavke trditve `naloga3_d_koraki` se dajo izpolniti. -/
example := And.intro (naloga3_d_koraki.1 5 (by norm_num)) (naloga3_d_koraki.2.2.1 0 (by norm_num))

end Evklid.Lekcije.MAT_SS_2.TransformacijeGrafov
