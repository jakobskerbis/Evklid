/-
vir: content/lessons/FIZ-SS-1/vektorji-v-kinematiki.md
sha256: 3d74e75cb6f39d8a3d3b193641ecbc7a769fba712cda53235866786e5777c542
Model: količine so realna števila v osnovnih enotah SI (meter, sekunda, m/s) brez zapisanih enot; km/h je faktor km/ura.
Vektor v ravnini je par komponent (vzdolž reke ali vodoravno, čez reko ali navpično), `vel` je njegova velikost, sestavljanje je
seštevanje parov. Gibanje je opisano z odvodi: `Plovba` ima stalni komponenti hitrosti, `Met` (vodoravni met brez zračnega upora)
ima vodoravni pospešek 0, navpični pospešek g navzdol, začetno hitrost (v₀, 0) in padec y, merjen navzdol; obrazci so iz tega
izpeljani. Telo je na tleh, ko je padec enak višini h (t ≥ 0). g₀ = 9,81 m/s². »≈«, »približno« in »okoli« so meje napake
polovice zadnjega zapisanega mesta; vmesni zaokroženi podatki so upoštevani tam, kjer jih lekcija uporabi.
Ni v Leanu: da je gibanje brez upora res tako (poskus s kovancema, izkustveno), opisi smeri z besedami (večinoma proti
severu, skoraj navpično), podatki o La Quebradi, da je 2h/g napačen čas tudi po enotah, simulacije, risbe, prispodoba s kamerama in navodila.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_1.VektorjiVKinematiki

open Real

/-- kilometer -/
noncomputable def km : ℝ := 1000
/-- ura -/
noncomputable def ura : ℝ := 3600
/-- težni pospešek -/
noncomputable def g₀ : ℝ := 9.81

/-- Velikost vektorja s komponentama. -/
noncomputable def vel (v : ℝ × ℝ) : ℝ := √(v.1 ^ 2 + v.2 ^ 2)

/-- Čas padanja z višine v. -/
noncomputable def cas (v g : ℝ) : ℝ := √(2 * v / g)

/-- Prečkanje reke: x vzdolž reke s hitrostjo v₂, y čez reko s hitrostjo v₁, začetek v izhodišču. -/
structure Plovba (v₁ v₂ : ℝ) (x y : ℝ → ℝ) : Prop where
  dx : ∀ t, HasDerivAt x v₂ t
  dy : ∀ t, HasDerivAt y v₁ t
  x0 : x 0 = 0
  y0 : y 0 = 0

/-- Vodoravni met: x je vodoravna razdalja, y padec, vx in vy komponenti hitrosti; pospešek je (0, g). -/
structure Met (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) : Prop where
  dx : ∀ t, HasDerivAt x (vx t) t
  dvx : ∀ t, HasDerivAt vx 0 t
  dy : ∀ t, HasDerivAt y (vy t) t
  dvy : ∀ t, HasDerivAt vy g t
  x0 : x 0 = 0
  y0 : y 0 = 0
  vx0 : vx 0 = v₀
  vy0 : vy 0 = 0

/-- Odvod izraza a·t + b·t²/2.
pomozno -/
theorem odvod_kv (a b t : ℝ) : HasDerivAt (fun t => a * t + b * t ^ 2 / 2) (a + b * t) t := by
  refine (((hasDerivAt_id' t).const_mul a).fun_add (((hasDerivAt_pow 2 t).const_mul b).div_const 2)).congr_deriv ?_
  norm_num; ring

/-- Odvod izraza a·t.
pomozno -/
theorem odvod_lin (a t : ℝ) : HasDerivAt (fun t => a * t) a t :=
  ((hasDerivAt_id' t).const_mul a).congr_deriv (mul_one a)

/-- Gibanje s stalnim pospeškom a iz odvodov.
pomozno -/
theorem pospeseno (s v : ℝ → ℝ) (a v₀ : ℝ) (ds : ∀ t, HasDerivAt s (v t) t) (dv : ∀ t, HasDerivAt v a t) (s0 : s 0 = 0)
    (hv : v 0 = v₀) (t : ℝ) : v t = v₀ + a * t ∧ s t = v₀ * t + a * t ^ 2 / 2 := by
  have h₁ : ∀ t, v t = v₀ + a * t := by
    intro t
    have hd : ∀ t, HasDerivAt (fun t => v t - a * t) 0 t := fun t =>
      ((dv t).fun_sub (odvod_lin a t)).congr_deriv (sub_self a)
    have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
    simp only [hv] at this; linarith
  refine ⟨h₁ t, ?_⟩
  have hd : ∀ t, HasDerivAt (fun t => s t - (v₀ * t + a * t ^ 2 / 2)) 0 t := fun t =>
    ((ds t).fun_sub (odvod_kv v₀ a t)).congr_deriv (by rw [h₁ t]; ring)
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [s0] at this; linarith

/-- Obrazci vodoravnega meta iz odvodov.
pomozno -/
theorem met {v₀ g : ℝ} {x y vx vy : ℝ → ℝ} (M : Met v₀ g x y vx vy) (t : ℝ) :
    vx t = v₀ ∧ x t = v₀ * t ∧ vy t = g * t ∧ y t = g * t ^ 2 / 2 := by
  have a := pospeseno x vx 0 v₀ M.dx M.dvx M.x0 M.vx0 t
  have b := pospeseno y vy g 0 M.dy M.dvy M.y0 M.vy0 t
  refine ⟨by linarith [a.1], by linarith [a.2], by linarith [b.1], by linarith [b.2]⟩

/-- Vodoravni met obstaja za vsak v₀ in g.
pomozno -/
theorem met_je (v₀ g : ℝ) : Met v₀ g (fun t => v₀ * t) (fun t => g * t ^ 2 / 2) (fun _ => v₀) (fun t => g * t) where
  dx t := odvod_lin v₀ t
  dvx t := hasDerivAt_const t v₀
  dy t := (((hasDerivAt_pow 2 t).const_mul g).div_const 2).congr_deriv (by norm_num; ring)
  dvy t := odvod_lin g t
  x0 := by simp
  y0 := by simp
  vx0 := rfl
  vy0 := by simp

/-- Lega pri plovbi iz odvodov.
pomozno -/
theorem plovba {v₁ v₂ : ℝ} {x y : ℝ → ℝ} (P : Plovba v₁ v₂ x y) (t : ℝ) : x t = v₂ * t ∧ y t = v₁ * t := by
  have a := pospeseno x (fun _ => v₂) 0 v₂ P.dx (fun t => hasDerivAt_const t v₂) P.x0 rfl t
  have b := pospeseno y (fun _ => v₁) 0 v₁ P.dy (fun t => hasDerivAt_const t v₁) P.y0 rfl t
  exact ⟨by linarith [a.2], by linarith [b.2]⟩

/-- Plovba obstaja za vsaki komponenti.
pomozno -/
theorem plovba_je (v₁ v₂ : ℝ) : Plovba v₁ v₂ (fun t => v₂ * t) (fun t => v₁ * t) where
  dx t := odvod_lin v₂ t
  dy t := odvod_lin v₁ t
  x0 := by simp
  y0 := by simp

/-- Na drugem bregu (y = d) je kajak natanko ob času d/v₁.
pomozno -/
theorem breg {v₁ v₂ : ℝ} {x y : ℝ → ℝ} (P : Plovba v₁ v₂ x y) (d t : ℝ) (h : v₁ ≠ 0) : y t = d ↔ t = d / v₁ := by
  rw [(plovba P t).2, eq_div_iff h, mul_comm]

/-- Čas padanja z višine v ≥ 0: edini nenegativni čas s padcem v.
pomozno -/
theorem cas_iff (g v t : ℝ) (hg : 0 < g) (hv : 0 ≤ v) (ht : 0 ≤ t) : g * t ^ 2 / 2 = v ↔ t = cas v g := by
  unfold cas
  rw [eq_comm (a := t), sqrt_eq_iff_mul_self_eq (by positivity) ht, div_eq_iff hg.ne']
  constructor <;> intro h <;> linarith

/-- Meji za koren.
pomozno -/
theorem koren (a lo hi : ℝ) (h₀ : 0 ≤ lo) (h₁ : lo ^ 2 < a) (h₂ : a < hi ^ 2) (h₃ : 0 < hi) : lo < √a ∧ √a < hi :=
  ⟨(lt_sqrt h₀).mpr h₁, (sqrt_lt' h₃).mpr h₂⟩

/-- Pravokotni komponenti: rezultanta je večja od vsake in manjša od vsote.
pomozno -/
theorem med (a b : ℝ) (ha : 0 < a) (hb : 0 < b) : a < vel (a, b) ∧ b < vel (a, b) ∧ vel (a, b) < a + b := by
  have hab := mul_pos ha hb
  refine ⟨(lt_sqrt ha.le).mpr ?_, (lt_sqrt hb.le).mpr ?_, (sqrt_lt' (by positivity)).mpr ?_⟩ <;> dsimp only
  · have := pow_pos hb 2; linarith
  · have := pow_pos ha 2; linarith
  · nlinarith

/-! ## Razlaga: sestavljanje hitrosti -/

/-- Premika v eni sekundi sta pravokotna; sestavljeni premik ni dolg 2,3 m, ampak po Pitagorovem izreku 1,7 m.
trditev: FIZ-SS-1/vektorji-v-kinematiki#premik
besedilo: »Dejanski premik je poševna puščica. Ni dolg $1{,}5 + 0{,}8 = 2{,}3\,\text{m}$, ker premika ne kažeta v isto smer. Trije premiki tvorijo pravokotni trikotnik, zato dolžino poševne stranice da Pitagorov izrek. Premik v eni sekundi je hitrost, torej velja enako za hitrosti:« -/
theorem premik : (1.5 : ℝ) + 0.8 = 2.3 ∧ vel ((0, 1.5) + (0.8, 0)) ≠ 2.3 ∧
    vel ((0, 1.5) + (0.8, 0)) ^ 2 = 1.5 ^ 2 + 0.8 ^ 2 ∧ vel ((0, 1.5) + (0.8, 0)) = 1.7 := by
  have e : vel ((0, 1.5) + (0.8, 0)) = 1.7 := by
    unfold vel; rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num
  rw [e]; norm_num

/-- Hitrost kajaka.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kajak-hitrost
besedilo: »$$v = \sqrt{1{,}5^2 + 0{,}8^2}\,\text{m/s} = 1{,}7\,\text{m/s}$$« -/
theorem kajak_hitrost : vel (0.8, 1.5) = √(1.5 ^ 2 + 0.8 ^ 2) ∧ √((1.5 : ℝ) ^ 2 + 0.8 ^ 2) = 1.7 := by
  refine ⟨by unfold vel; rw [add_comm], ?_⟩
  rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num

/-- Tabela: hitrosti v₁, v₂ ≥ 0 v smeri enotskega vektorja e, v nasprotni smeri in v pravokotni smeri n.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tabela-rezultanta
besedilo: »| ista | $\to\to$ | $v_1 + v_2$ | | nasprotna | $\to\leftarrow$ | $\lvert v_1 - v_2 \rvert$ | | pravokotna | $\uparrow\to$ | $\sqrt{v_1^2 + v_2^2}$ |« -/
theorem tabela_rezultanta (v₁ v₂ : ℝ) (e n : ℝ × ℝ) (h₁ : 0 ≤ v₁) (h₂ : 0 ≤ v₂) (he : e.1 ^ 2 + e.2 ^ 2 = 1)
    (hn : n.1 ^ 2 + n.2 ^ 2 = 1) (pravokotna : e.1 * n.1 + e.2 * n.2 = 0) :
    vel (v₁ • e + v₂ • e) = v₁ + v₂ ∧ vel (v₁ • e + v₂ • (-e)) = |v₁ - v₂| ∧ vel (v₁ • e + v₂ • n) = √(v₁ ^ 2 + v₂ ^ 2) := by
  simp only [vel, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_neg, Prod.snd_neg, smul_eq_mul]
  refine ⟨?_, ?_, ?_⟩
  · rw [show (v₁ * e.1 + v₂ * e.1) ^ 2 + (v₁ * e.2 + v₂ * e.2) ^ 2 = (v₁ + v₂) ^ 2 by
      linear_combination (v₁ + v₂) ^ 2 * he, sqrt_sq (by positivity)]
  · rw [show (v₁ * e.1 + v₂ * -e.1) ^ 2 + (v₁ * e.2 + v₂ * -e.2) ^ 2 = (v₁ - v₂) ^ 2 by
      linear_combination (v₁ - v₂) ^ 2 * he, sqrt_sq_eq_abs]
  · congr 1
    linear_combination v₁ ^ 2 * he + v₂ ^ 2 * hn + 2 * v₁ * v₂ * pravokotna

example := tabela_rezultanta 1.5 0.8 (0, 1) (1, 0) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pravokotni hitrosti, obe različni od 0.
trditev: FIZ-SS-1/vektorji-v-kinematiki#med-komponentama
besedilo: »Pri pravokotnih hitrostih je rezultanta večja od vsake komponente, a manjša od njune vsote.« -/
theorem med_komponentama (v₁ v₂ : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    v₁ < vel (v₁, v₂) ∧ v₂ < vel (v₁, v₂) ∧ vel (v₁, v₂) < v₁ + v₂ := med v₁ v₂ h₁ h₂

example := med_komponentama 1.5 0.8 (by norm_num) (by norm_num)

/-- Tina: drugi breg (60 m) doseže natanko ob času 40 s; takrat je 32 m dolvodno; v splošnem je t = d/v₁ in s = v₂·t.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tina
besedilo: »Čas prečkanja določa samo hitrost čez reko $v_1$. Pri širini reke $d$ je $t = \dfrac{d}{v_1} = \dfrac{60\,\text{m}}{1{,}5\,\text{m/s}} = 40\,\text{s}$. Ves ta čas jo tok s hitrostjo $v_2$ nosi vzdolž reke, zato pristane $s = v_2 t = 0{,}8\,\text{m/s} \cdot 40\,\text{s} = 32\,\text{m}$ dolvodno od pomola (v smeri toka, na zemljevidu desno). Razdalji $s$ pravimo **zanos**« -/
theorem tina (v₁ v₂ d : ℝ) (x y : ℝ → ℝ) (P : Plovba v₁ v₂ x y) (h₁ : v₁ = 1.5) (h₂ : v₂ = 0.8) (hd : d = 60) :
    (∀ t, y t = d ↔ t = d / v₁) ∧ d / v₁ = 60 / 1.5 ∧ (60 : ℝ) / 1.5 = 40 ∧ x (d / v₁) = v₂ * (d / v₁) ∧ x 40 = 0.8 * 40 ∧
    (0.8 : ℝ) * 40 = 32 := by
  refine ⟨fun t => breg P d t (by rw [h₁]; norm_num), by rw [h₁, hd], by norm_num, (plovba P _).1, ?_, by norm_num⟩
  rw [(plovba P _).1, h₂]

example := tina 1.5 0.8 60 _ _ (plovba_je 1.5 0.8) rfl rfl rfl

/-- Čas prečkanja je 40 s pri vsakem toku u, zanos je 40·u (sorazmeren); pri 1,6 m/s 64 m; start 32 m gorvodno pripelje do pomola.
trditev: FIZ-SS-1/vektorji-v-kinematiki#zanos
besedilo: »Opazi dvoje: tir se nagiba, čas prečkanja pa ostane $40\,\text{s}$, zato je zanos sorazmeren s hitrostjo toka. Pri $1{,}6\,\text{m/s}$ je zanos dvakrat večji, $64\,\text{m}$. Odgovor za Tino: odriniti mora $32\,\text{m}$ gorvodno od pomola (na zemljevidu levo) in spet veslati pravokotno čez reko.« -/
theorem zanos (u : ℝ) (x y : ℝ → ℝ) (P : Plovba 1.5 u x y) : (∀ t, y t = 60 ↔ t = 40) ∧ x 40 = 40 * u ∧
    (u = 1.6 → x 40 = 2 * 32 ∧ x 40 = 64) ∧ (u = 0.8 → -32 + x 40 = 0) := by
  have e := (plovba P 40).1
  refine ⟨fun t => ?_, by rw [e]; ring, fun h => ?_, fun h => ?_⟩
  · rw [breg P 60 t (by norm_num)]; norm_num
  · rw [e, h]; norm_num
  · rw [e, h]; norm_num

example := (zanos 1.6 _ _ (plovba_je 1.5 1.6)).2.2.1 rfl
example := (zanos 0.8 _ _ (plovba_je 1.5 0.8)).2.2.2 rfl

/-- Usmeritev gorvodno: hitrost glede na vodo (a, b) z velikostjo 1,5 in tok (0,8, 0); vsota kaže naravnost čez reko
natanko tedaj, ko je gorvodna komponenta 0,8.
trditev: FIZ-SS-1/vektorji-v-kinematiki#gorvodno
besedilo: »Lahko pa odrine kar nasproti pomola in kajak usmeri poševno gorvodno. Tedaj mora njena hitrost glede na vodo, $1{,}5\,\text{m/s}$, imeti gorvodno komponento $0{,}8\,\text{m/s}$, ki tok ravno izniči. Zdaj je $1{,}5\,\text{m/s}$ poševna stranica trikotnika:« -/
theorem gorvodno (a b : ℝ) (velikost : vel (a, b) = 1.5) : (((a, b) + (0.8, 0) : ℝ × ℝ).1 = 0 ↔ a = -0.8) ∧
    (a = -0.8 → (a, b) + ((0.8, 0) : ℝ × ℝ) = (0, b) ∧ 0.8 ^ 2 + b ^ 2 = 1.5 ^ 2) := by
  have h : a ^ 2 + b ^ 2 = 1.5 ^ 2 := by
    rw [← velikost, vel, sq_sqrt (by positivity)]
  refine ⟨by constructor <;> intro h <;> dsimp at * <;> linarith, fun e => ⟨by subst e; ext <;> norm_num, ?_⟩⟩
  rw [← h, e]; norm_num

example := (gorvodno (-1.5) 0 (by unfold vel; rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num)).1
example := (gorvodno (-0.8) (√(1.5 ^ 2 - 0.8 ^ 2)) (by
  unfold vel; rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; dsimp only; rw [sq_sqrt (by norm_num)]; norm_num)).2 rfl

/-- Usmeritev gorvodno: hitrost čez reko b > 0 in čas prečkanja 60 m, daljši od 40 s.
trditev: FIZ-SS-1/vektorji-v-kinematiki#gorvodno-cas
besedilo: »Ostane ji $\sqrt{1{,}5^2 - 0{,}8^2}\,\text{m/s} \approx 1{,}27\,\text{m/s}$ čez reko, zato prečkanje traja $\dfrac{60\,\text{m}}{1{,}27\,\text{m/s}} \approx 47\,\text{s}$ namesto $40\,\text{s}$.« -/
theorem gorvodno_cas (b : ℝ) (hb : 0 < b) (h : 0.8 ^ 2 + b ^ 2 = 1.5 ^ 2) : b = √(1.5 ^ 2 - 0.8 ^ 2) ∧ |b - 1.27| < 0.005 ∧
    |60 / 1.27 - (47 : ℝ)| < 0.5 ∧ |60 / b - 47| < 0.5 ∧ 40 < 60 / b := by
  have e : b = √(1.5 ^ 2 - 0.8 ^ 2) := by
    rw [eq_comm, sqrt_eq_iff_mul_self_eq (by norm_num) hb.le]; linarith
  have k := koren (1.5 ^ 2 - 0.8 ^ 2) 1.268 1.269 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  rw [← e] at k
  have l : 47.2 < 60 / b := by rw [lt_div_iff₀ hb]; linarith [k.2]
  have u : 60 / b < 47.4 := by rw [div_lt_iff₀ hb]; linarith [k.1]
  refine ⟨e, ?_, by norm_num [abs_lt], ?_, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2]

example := gorvodno_cas (√(1.5 ^ 2 - 0.8 ^ 2)) (sqrt_pos.mpr (by norm_num)) (by rw [sq_sqrt (by norm_num)]; norm_num)

/-- Premisli: dvakratni tok; čas ostane 40 s, zanos je 64 m = 2 · 32 m.
trditev: FIZ-SS-1/vektorji-v-kinematiki#nevihta
besedilo: »Enako hitro, po $40\,\text{s}$. Tok je pravokoten na smer čez reko, zato ne spremeni hitrosti čez reko, ta ostane $1{,}5\,\text{m/s}$. Spremeni se le, kje pristane: zanos se podvoji na $64\,\text{m}$.« -/
theorem nevihta (x y x' y' : ℝ → ℝ) (P : Plovba 1.5 0.8 x y) (P' : Plovba 1.5 (2 * 0.8) x' y') :
    (∀ t, y' t = 60 ↔ t = 40) ∧ (∀ t, y t = 60 ↔ t = 40) ∧ (∀ t, HasDerivAt y' 1.5 t) ∧ x' 40 = 2 * x 40 ∧ x' 40 = 64 := by
  refine ⟨(zanos _ _ _ P').1, (zanos _ _ _ P).1, P'.dy, ?_, ?_⟩
  · rw [(plovba P' _).1, (plovba P _).1]; norm_num
  · rw [(plovba P' _).1]; norm_num

example := nevihta _ _ _ _ (plovba_je 1.5 0.8) (plovba_je 1.5 (2 * 0.8))

/-! ## Razlaga: vodoravni met -/

/-- Vodoravno: brez pospeška (vx′ = 0) in z začetno hitrostjo v₀.
trditev: FIZ-SS-1/vektorji-v-kinematiki#vodoravno
besedilo: »**Vodoravno** ni pospeška (zračni upor zanemarimo). To je premo enakomerno gibanje: $v_x = v_0$ in $x = v_0 t$.« -/
theorem vodoravno (x vx : ℝ → ℝ) (v₀ : ℝ) (dx : ∀ t, HasDerivAt x (vx t) t) (dvx : ∀ t, HasDerivAt vx 0 t) (x0 : x 0 = 0)
    (h : vx 0 = v₀) (t : ℝ) : vx t = v₀ ∧ x t = v₀ * t := by
  have a := pospeseno x vx 0 v₀ dx dvx x0 h t
  exact ⟨by linarith [a.1], by linarith [a.2]⟩

example := vodoravno _ _ 2 ((met_je 2 9.81).dx) ((met_je 2 9.81).dvx) ((met_je 2 9.81).x0) rfl 0.1

/-- Navpično: pospešek g in začetna navpična hitrost 0.
trditev: FIZ-SS-1/vektorji-v-kinematiki#navpicno
besedilo: »**Navpično** telo pospešuje navzdol z $g$, začetna navpična hitrost pa je $0$. To je natanko prosti pad: $v_y = g t$ in $y = \dfrac{g t^2}{2}$, kjer je $y$ padec pod začetno višino.« -/
theorem navpicno (y vy : ℝ → ℝ) (g : ℝ) (dy : ∀ t, HasDerivAt y (vy t) t) (dvy : ∀ t, HasDerivAt vy g t) (y0 : y 0 = 0)
    (h : vy 0 = 0) (t : ℝ) : vy t = g * t ∧ y t = g * t ^ 2 / 2 := by
  have b := pospeseno y vy g 0 dy dvy y0 h t
  exact ⟨by linarith [b.1], by linarith [b.2]⟩

example := navpicno _ _ 9.81 ((met_je 2 9.81).dy) ((met_je 2 9.81).dvy) ((met_je 2 9.81).y0) (by simp) 0.1

/-- Kovanca: prvi z vodoravno hitrostjo v₀, drugi z 0; padec je ob vsakem času enak, zato z višine v padeta ob istem času.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kovanca
besedilo: »kovanca padeta hkrati. Razlog: navpično oba začneta z $v_y = 0$ in imata isti pospešek $g$, vodoravna hitrost pa navpičnega gibanja ne spremeni.« -/
theorem kovanca (v₀ g v t t' : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (M : Met v₀ g x y vx vy) (M' : Met 0 g x' y' vx' vy')
    (hg : 0 < g) (hv : 0 ≤ v) (ht : 0 ≤ t) (ht' : 0 ≤ t') (tla : y t = v) (tla' : y' t' = v) :
    (∀ s, y s = y' s ∧ vy s = vy' s) ∧ t = t' := by
  refine ⟨fun s => ⟨by rw [(met M s).2.2.2, (met M' s).2.2.2], by rw [(met M s).2.2.1, (met M' s).2.2.1]⟩, ?_⟩
  rw [(met M t).2.2.2, cas_iff g v t hg hv ht] at tla
  rw [(met M' t').2.2.2, cas_iff g v t' hg hv ht'] at tla'
  rw [tla, tla']

example := kovanca 2 2 1 1 1 _ _ _ _ _ _ _ _ (met_je 2 2) (met_je 0 2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Stroboskopska slika pri v₀ = 2 m/s: na vsako desetinko sekunde je vodoravni razmik 0,2 m; višini obeh teles sta enaki;
zaporedna navpična razmika rasteta (y je padec, merjen navzdol, g > 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#razmiki
besedilo: »Vodoravni razmiki so enaki, $0{,}2\,\text{m}$ vsakič: vodoravno gibanje je enakomerno. Navpični razmiki rastejo kot pri prostem padu. Črtkane črte pokažejo, da sta telesi ob vsakem času na isti višini.« -/
theorem razmiki (g : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (M : Met 2 g x y vx vy) (M' : Met 0 g x' y' vx' vy') (t : ℝ) :
    x (t + 0.1) - x t = 0.2 ∧ y (t + 0.1) - y t = y' (t + 0.1) - y' t ∧ y t = y' t ∧
      (0 < g → y (t + 0.1) - y t < y (t + 0.2) - y (t + 0.1)) := by
  refine ⟨?_, ?_, ?_, fun hg => ?_⟩
  · rw [(met M _).2.1, (met M _).2.1]; ring_nf
  · rw [(met M _).2.2.2, (met M _).2.2.2, (met M' _).2.2.2, (met M' _).2.2.2]
  · rw [(met M _).2.2.2, (met M' _).2.2.2]
  · rw [(met M _).2.2.2, (met M _).2.2.2, (met M _).2.2.2]; norm_num; nlinarith

example := (razmiki 9.81 _ _ _ _ _ _ _ _ (met_je 2 9.81) (met_je 0 9.81) 0.1).2.2.2 (by norm_num)

/-- Tir je parabola: iz x = v₀·t in y = g·t²/2 sledi y = g/(2v₀²)·x² (v₀ ≠ 0); pri dvakratnem x je padec štirikraten.
trditev: FIZ-SS-1/vektorji-v-kinematiki#parabola
besedilo: »Iz $x = v_0 t$ je $t = \dfrac{x}{v_0}$; vstavimo v $y = \dfrac{g t^2}{2}$ in dobimo $y = \dfrac{g}{2 v_0^2}\,x^2$. Padec je sorazmeren s kvadratom vodoravne razdalje, kot pri paraboli $y = k x^2$. Pri $v_0 = 2\,\text{m/s}$ je $k = \dfrac{9{,}81}{8} \approx 1{,}23\,\text{m}^{-1}$: pri dvakrat večjem $x$ je padec štirikrat večji.« -/
theorem parabola (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (h : v₀ ≠ 0) (t : ℝ) :
    t = x t / v₀ ∧ y t = g / (2 * v₀ ^ 2) * x t ^ 2 ∧ (∀ s, x s = 2 * x t → y s = 4 * y t) ∧
    g₀ / (2 * 2 ^ 2) = 9.81 / 8 ∧ |(9.81 : ℝ) / 8 - 1.23| < 0.005 := by
  have p : ∀ s, y s = g / (2 * v₀ ^ 2) * x s ^ 2 := fun s => by
    rw [(met M s).2.1, (met M s).2.2.2]; field_simp
  refine ⟨by rw [(met M t).2.1]; field_simp, p t, fun s hs => by rw [p s, p t, hs]; ring, by norm_num [km, ura, g₀],
    by norm_num [abs_lt]⟩

example := (parabola 2 9.81 _ _ _ _ (met_je 2 9.81) (by norm_num) 0.1).2.2.1 0.2 (by norm_num)

/-- Tabela lege in navpične hitrosti pri v₀ = 2 m/s; x je natančen, y in v_y sta zaokrožena na stotinke.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tabela-met
besedilo: »| $0{,}1$ | $0{,}2$ | $0{,}05$ | $0{,}98$ | | $0{,}2$ | $0{,}4$ | $0{,}20$ | $1{,}96$ | | $0{,}3$ | $0{,}6$ | $0{,}44$ | $2{,}94$ | | $0{,}4$ | $0{,}8$ | $0{,}78$ | $3{,}92$ |« -/
theorem tabela_met (x y vx vy : ℝ → ℝ) (M : Met 2 g₀ x y vx vy) :
    ∀ p ∈ ([(0.1, 0.2, 0.05, 0.98), (0.2, 0.4, 0.20, 1.96), (0.3, 0.6, 0.44, 2.94), (0.4, 0.8, 0.78, 3.92)] :
      List (ℝ × ℝ × ℝ × ℝ)), x p.1 = p.2.1 ∧ |y p.1 - p.2.2.1| < 0.005 ∧ |vy p.1 - p.2.2.2| < 0.005 := by
  intro p hp
  rw [(met M _).2.1, (met M _).2.2.1, (met M _).2.2.2]
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> norm_num [km, ura, g₀, abs_lt]

example := tabela_met _ _ _ _ (met_je 2 g₀) (0.1, 0.2, 0.05, 0.98) (by simp)

/-- Premisli: isti kovanec z dvakratno hitrostjo pade ob istem času t dvakrat dlje.
trditev: FIZ-SS-1/vektorji-v-kinematiki#dvakrat-hitreje
besedilo: »Čas ostane enak, ker je odvisen le od višine mize ($y = \dfrac{g t^2}{2}$ ne vsebuje $v_0$). Razdalja $x = v_0 t$ se podvoji, ker je čas enak in hitrost dvakrat večja.« -/
theorem dvakrat_hitreje (v₀ g v t t' : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (M : Met v₀ g x y vx vy)
    (M' : Met (2 * v₀) g x' y' vx' vy') (hg : 0 < g) (hv : 0 ≤ v) (ht : 0 ≤ t) (ht' : 0 ≤ t') (tla : y t = v) (tla' : y' t' = v) :
    t' = t ∧ t = cas v g ∧ x' t' = 2 * x t := by
  rw [(met M t).2.2.2, cas_iff g v t hg hv ht] at tla
  rw [(met M' t').2.2.2, cas_iff g v t' hg hv ht'] at tla'
  refine ⟨by rw [tla, tla'], tla, ?_⟩
  rw [(met M' t').2.1, (met M t).2.1, tla, tla']; ring

example := dvakrat_hitreje 2 2 1 1 1 _ _ _ _ _ _ _ _ (met_je 2 2) (met_je (2 * 2) 2) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Čas padanja in domet z višine v > 0.
trditev: FIZ-SS-1/vektorji-v-kinematiki#cas-domet
besedilo: »**Čas padanja in domet.** Telo pade na tla, ko je padec $y$ enak višini $h$. Iz $h = \dfrac{g t^2}{2}$ dobimo čas padanja $t = \sqrt{\dfrac{2h}{g}}$. Vodoravna razdalja do mesta padca je **domet** $x = v_0 t$.« -/
theorem cas_domet (v₀ g v t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (hg : 0 < g) (hv : 0 < v) (ht : 0 ≤ t) :
    (y t = v ↔ v = g * t ^ 2 / 2) ∧ (y t = v ↔ t = √(2 * v / g)) ∧ x t = v₀ * t := by
  have e := (met M t).2.2.2
  refine ⟨by rw [e, eq_comm], ?_, (met M t).2.1⟩
  rw [e]; exact cas_iff g v t hg hv.le ht

example := cas_domet 3 9.81 5 1 _ _ _ _ (met_je 3 9.81) (by norm_num) (by norm_num) (by norm_num)

/-- Slika: v₀ = 3 m/s, višina 5 m; domet je sorazmeren z v₀, štirikrat večja višina da dvakrat daljši čas.
trditev: FIZ-SS-1/vektorji-v-kinematiki#slika-domet
besedilo: »Na sliki je $v_0 = 3\,\text{m/s}$ in $h = 5\,\text{m}$: telo pada $1{,}01\,\text{s}$ in pristane $3{,}03\,\text{m}$ od pečine. V aplikaciji najprej premikaj samo začetno hitrost. Domet raste sorazmerno z njo, čas padanja v podnapisu pa se ne spremeni. Nato premikaj višino: zdaj se spremeni čas, a počasneje kot višina. Štirikrat višja pečina da le dvakrat daljši čas.« -/
theorem slika_domet : |cas 5 g₀ - 1.01| < 0.005 ∧ |3 * cas 5 g₀ - 3.03| < 0.005 ∧
    (∀ c v₀ v g : ℝ, c * v₀ * cas v g = c * (v₀ * cas v g)) ∧ ∀ v g : ℝ, cas (4 * v) g = 2 * cas v g := by
  have k := koren (2 * 5 / g₀) 1.0095 1.0097 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)
  refine ⟨?_, ?_, fun c v₀ v g => by ring, fun v g => ?_⟩
  · unfold cas; rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · unfold cas; rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · unfold cas
    rw [show 2 * (4 * v) / g = 2 ^ 2 * (2 * v / g) by ring, sqrt_mul (by norm_num), sqrt_sq (by norm_num)]

/-- Hitrost ob času t: pravokotni komponenti v₀ in g·t.
trditev: FIZ-SS-1/vektorji-v-kinematiki#hitrost-padec
besedilo: »Med letom sta komponenti hitrosti pravokotni: $v_x = v_0$ ostaja enaka, $v_y = g t$ raste« -/
theorem hitrost_padec (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (hg : 0 < g) :
    (∀ t, vx t = v₀) ∧ (∀ t, vy t = g * t) ∧ StrictMono vy := by
  refine ⟨fun t => (met M t).1, fun t => (met M t).2.2.1, fun a b h => ?_⟩
  rw [(met M a).2.2.1, (met M b).2.2.1]; exact mul_lt_mul_of_pos_left h hg

example := hitrost_padec 2 9.81 _ _ _ _ (met_je 2 9.81) (by norm_num)

/-- Velikost hitrosti iz pravokotnih komponent: v je nenegativno število, katerega kvadrat je vsota kvadratov.
trditev: FIZ-SS-1/vektorji-v-kinematiki#velikost
besedilo: »$$v = \sqrt{v_x^2 + v_y^2}$$« -/
theorem velikost (v vx vy : ℝ) (hv : 0 ≤ v) (pitagora : v ^ 2 = vx ^ 2 + vy ^ 2) : v = √(vx ^ 2 + vy ^ 2) := by
  rw [← pitagora, sqrt_sq hv]

example := velikost 5 3 4 (by norm_num) (by norm_num)

/-! ## Primer 1: dron -/

/-- Primer 1, obrazec: vsota pravokotnih hitrosti (0, v₁) in (v₂, 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#dron-obrazec
besedilo: »Hitrosti sta pravokotni: $v = \sqrt{v_1^2 + v_2^2}$« -/
theorem dron_obrazec (v₁ v₂ : ℝ) : (0 : ℝ) * v₂ + v₁ * 0 = 0 ∧ vel ((0, v₁) + (v₂, 0)) = √(v₁ ^ 2 + v₂ ^ 2) := by
  refine ⟨by ring, ?_⟩
  unfold vel; congr 1; simp; ring

/-- Primer 1, 1. korak: vsota velikosti ni velikost vsote.
trditev: FIZ-SS-1/vektorji-v-kinematiki#dron-1
besedilo: »Smeri sta pravokotni, zato hitrosti ne seštejemo, ampak uporabimo Pitagorov izrek.« -/
theorem dron_1 : vel ((0, 6) + (2.5, 0)) ≠ 6 + 2.5 ∧ vel ((0, 6) + (2.5, 0)) ^ 2 = 6 ^ 2 + 2.5 ^ 2 := by
  have e : vel ((0, 6) + (2.5, 0)) = 6.5 := by
    unfold vel; rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num
  rw [e]; norm_num

/-- Primer 1, 2. korak.
trditev: FIZ-SS-1/vektorji-v-kinematiki#dron-2
besedilo: »$v_1^2 + v_2^2 = 36 + 6{,}25 = 42{,}25$ (v $\text{m}^2/\text{s}^2$).« -/
theorem dron_2 : (6 : ℝ) ^ 2 + 2.5 ^ 2 = 36 + 6.25 ∧ (36 : ℝ) + 6.25 = 42.25 := by norm_num

/-- Primer 1, 3. korak.
trditev: FIZ-SS-1/vektorji-v-kinematiki#dron-3
besedilo: »$v = \sqrt{42{,}25}\,\text{m/s} = 6{,}5\,\text{m/s}$.« -/
theorem dron_3 : vel ((0, 6) + (2.5, 0)) = √42.25 ∧ √(42.25 : ℝ) = 6.5 := by
  refine ⟨by unfold vel; congr 1; norm_num, ?_⟩
  rw [sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)]; norm_num

/-- Primer 1, 4. korak: premik drona v eni sekundi.
trditev: FIZ-SS-1/vektorji-v-kinematiki#dron-4
besedilo: »v vsaki sekundi dron preleti $6\,\text{m}$ proti severu in $2{,}5\,\text{m}$ proti vzhodu« -/
theorem dron_4 (x y : ℝ → ℝ) (P : Plovba 6 2.5 x y) (t : ℝ) : y (t + 1) - y t = 6 ∧ x (t + 1) - x t = 2.5 := by
  rw [(plovba P _).1, (plovba P _).1, (plovba P _).2, (plovba P _).2]
  constructor <;> ring_nf

example := dron_4 _ _ (plovba_je 6 2.5) 0

/-- Primer 1, odgovor: velikost in primerjava komponent.
trditev: FIZ-SS-1/vektorji-v-kinematiki#dron-5
besedilo: »Odgovor: dron se glede na tla giblje s hitrostjo $6{,}5\,\text{m/s}$, večinoma proti severu in nekoliko proti vzhodu. Rezultanta je bližje severu, ker je severna komponenta več kot dvakrat večja od vzhodne.« -/
theorem dron_5 : vel ((0, 6) + (2.5, 0)) = 6.5 ∧ ((0, 6) + (2.5, 0) : ℝ × ℝ) = (2.5, 6) ∧ (2 : ℝ) * 2.5 < 6 ∧ (0 : ℝ) < 2.5 :=
  ⟨dron_3.1.trans dron_3.2, by simp, by norm_num, by norm_num⟩

/-! ## Primer 2: telefon -/

/-- Primer 2, obrazec iz meta z višine v.
trditev: FIZ-SS-1/vektorji-v-kinematiki#telefon-obrazec
besedilo: »Navpično: $h = \dfrac{g t^2}{2}$, torej $t = \sqrt{\dfrac{2h}{g}}$. Vodoravno: $x = v_0 t$« -/
theorem telefon_obrazec (v₀ g v t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (hg : 0 < g) (hv : 0 ≤ v) (ht : 0 ≤ t)
    (tla : y t = v) : v = g * t ^ 2 / 2 ∧ t = √(2 * v / g) ∧ x t = v₀ * t := by
  rw [(met M t).2.2.2] at tla
  exact ⟨tla.symm, (cas_iff g v t hg hv ht).mp tla, (met M t).2.1⟩

example := telefon_obrazec 1 2 1 1 _ _ _ _ (met_je 1 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, 1. korak: navpično gibanje je enako prostemu padu (met z v₀ = 0), čas ni odvisen od v₀.
trditev: FIZ-SS-1/vektorji-v-kinematiki#telefon-1
besedilo: »Čas določa le navpično gibanje, ki je enako prostemu padu.« -/
theorem telefon_1 (v₀ g : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (M : Met v₀ g x y vx vy) (M' : Met 0 g x' y' vx' vy') (v t : ℝ) :
    y t = y' t ∧ (y t = v ↔ y' t = v) := by
  have e : y t = y' t := by rw [(met M t).2.2.2, (met M' t).2.2.2]
  exact ⟨e, by rw [e]⟩

example := telefon_1 1.5 9.81 _ _ _ _ _ _ _ _ (met_je 1.5 9.81) (met_je 0 9.81) 0.8 0.4

/-- Primer 2, 2. korak.
trditev: FIZ-SS-1/vektorji-v-kinematiki#telefon-2
besedilo: »$t = \sqrt{\dfrac{2 \cdot 0{,}80\,\text{m}}{9{,}81\,\text{m/s}^2}} \approx 0{,}404\,\text{s}$.« -/
theorem telefon_2 : cas 0.8 g₀ = √(2 * 0.8 / 9.81) ∧ |√(2 * 0.8 / 9.81) - 0.404| < 0.0005 := by
  have k := koren (2 * 0.8 / 9.81) 0.4038 0.4039 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨rfl, ?_⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Primer 2, 3. korak, z zaokroženim in z natančnim časom.
trditev: FIZ-SS-1/vektorji-v-kinematiki#telefon-3
besedilo: »Ves ta čas se telefon giblje vodoravno s stalno hitrostjo: $x = 1{,}5\,\text{m/s} \cdot 0{,}404\,\text{s} \approx 0{,}61\,\text{m}$.« -/
theorem telefon_3 (x y vx vy : ℝ → ℝ) (M : Met 1.5 g₀ x y vx vy) : x 0.404 = 1.5 * 0.404 ∧ |1.5 * 0.404 - (0.61 : ℝ)| < 0.005 ∧
    |x (cas 0.8 g₀) - 0.61| < 0.005 := by
  have k := abs_lt.mp telefon_2.2
  refine ⟨(met M _).2.1, by norm_num [abs_lt], ?_⟩
  rw [(met M _).2.1, telefon_2.1, abs_lt]; constructor <;> linarith [k.1, k.2]

example := telefon_3 _ _ _ _ (met_je 1.5 g₀)

/-- Primer 2, odgovor iz podatkov naloge.
trditev: FIZ-SS-1/vektorji-v-kinematiki#telefon-4
besedilo: »Odgovor: telefon pada približno $0{,}40\,\text{s}$ in pristane približno $0{,}61\,\text{m}$ od roba mize.« -/
theorem telefon_4 (t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met 1.5 g₀ x y vx vy) (ht : 0 ≤ t) (tla : y t = 0.8) :
    |t - 0.40| < 0.005 ∧ |x t - 0.61| < 0.005 := by
  have e : t = cas 0.8 g₀ :=
    (telefon_obrazec 1.5 g₀ 0.8 t x y vx vy M (by norm_num [km, ura, g₀]) (by norm_num) ht tla).2.1
  refine ⟨?_, by rw [e]; exact (telefon_3 x y vx vy M).2.2⟩
  have k := abs_lt.mp telefon_2.2
  rw [e, telefon_2.1, abs_lt]; constructor <;> linarith [k.1, k.2]

example := telefon_4 (cas 0.8 g₀) _ _ _ _ (met_je 1.5 g₀) (sqrt_nonneg _)
  ((cas_iff g₀ 0.8 _ (by norm_num [km, ura, g₀]) (by norm_num) (sqrt_nonneg _)).mpr rfl)

/-! ## Primer 3: skakalci -/

/-- Meji za čas padanja s 30 m.
pomozno -/
theorem cas30 : 2.473 < cas 30 g₀ ∧ cas 30 g₀ < 2.4732 :=
  koren (2 * 30 / g₀) 2.473 2.4732 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)

/-- Navpična hitrost ob padcu z višine v ≥ 0 je √(2gv).
pomozno -/
theorem hitrost_dna (g v : ℝ) (hg : 0 < g) (hv : 0 ≤ v) : g * cas v g = √(2 * g * v) := by
  unfold cas
  rw [eq_comm, sqrt_eq_iff_mul_self_eq (by positivity) (by positivity)]
  rw [show g * √(2 * v / g) * (g * √(2 * v / g)) = g ^ 2 * (√(2 * v / g) * √(2 * v / g)) by ring, mul_self_sqrt (by positivity)]
  field_simp

/-- Primer 3, obrazec: telo pade z višine v > 0 in pri tem preleti vodoravno razdaljo d.
trditev: FIZ-SS-1/vektorji-v-kinematiki#skok-obrazec
besedilo: »$t = \sqrt{\dfrac{2h}{g}}$, $v_0 = \dfrac{x}{t}$, $v_y = g t$, $v = \sqrt{v_0^2 + v_y^2}$« -/
theorem skok_obrazec (v₀ g v d t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (hg : 0 < g) (hv : 0 < v) (ht : 0 ≤ t)
    (tla : y t = v) (razdalja : x t = d) : t = √(2 * v / g) ∧ v₀ = d / t ∧ vy t = g * t ∧
    vel (vx t, vy t) = √(v₀ ^ 2 + vy t ^ 2) := by
  have e := (telefon_obrazec v₀ g v t x y vx vy M hg hv.le ht tla).2.1
  have hp : t ≠ 0 := by rw [e]; positivity
  refine ⟨e, ?_, (met M t).2.2.1, by rw [vel, (met M t).1]⟩
  rw [← razdalja, (met M t).2.1]; field_simp

example := skok_obrazec 1 2 1 1 1 _ _ _ _ (met_je 1 2) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 1. korak.
trditev: FIZ-SS-1/vektorji-v-kinematiki#skok-1
besedilo: »Najprej čas iz višine, ker ga $v_0$ ne spremeni: $t = \sqrt{\dfrac{2 \cdot 30\,\text{m}}{9{,}81\,\text{m/s}^2}} \approx 2{,}47\,\text{s}$.« -/
theorem skok_1 : cas 30 g₀ = √(2 * 30 / 9.81) ∧ |cas 30 g₀ - 2.47| < 0.005 := by
  refine ⟨rfl, ?_⟩
  rw [abs_lt]; constructor <;> linarith [cas30.1, cas30.2]

/-- Primer 3, 2. korak: preleti vsaj 5 m natanko tedaj, ko je v₀ ≥ 5/t; ta meja je približno 2,0 m/s.
trditev: FIZ-SS-1/vektorji-v-kinematiki#skok-2
besedilo: »V tem času mora skakalec vodoravno preleteti vsaj $5\,\text{m}$, gibanje pa je enakomerno: $v_0 = \dfrac{5\,\text{m}}{2{,}47\,\text{s}} \approx 2{,}0\,\text{m/s}$.« -/
theorem skok_2 (v₀ : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g₀ x y vx vy) : (5 ≤ x (cas 30 g₀) ↔ 5 / cas 30 g₀ ≤ v₀) ∧
    |5 / 2.47 - (2.0 : ℝ)| < 0.05 ∧ |5 / cas 30 g₀ - 2.0| < 0.05 := by
  have hp : 0 < cas 30 g₀ := by linarith [cas30.1]
  refine ⟨by rw [(met M _).2.1, div_le_iff₀ hp], by norm_num [abs_lt], ?_⟩
  rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ hp, div_lt_iff₀ hp]
  constructor <;> linarith [cas30.1, cas30.2]

example := skok_2 3 _ _ _ _ (met_je 3 g₀)

/-- Meji za √(2·9,81·30).
pomozno -/
theorem dno30 : 24.26 < √(2 * 9.81 * 30) ∧ √(2 * 9.81 * 30) < 24.27 :=
  koren _ 24.26 24.27 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 3. korak.
trditev: FIZ-SS-1/vektorji-v-kinematiki#skok-3
besedilo: »Navpična komponenta ob vstopu v vodo je kot pri prostem padu z višine $h$: $v_y = g t = \sqrt{2 g h} = \sqrt{2 \cdot 9{,}81\,\text{m/s}^2 \cdot 30\,\text{m}} \approx 24{,}3\,\text{m/s}$.« -/
theorem skok_3 (v₀ : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g₀ x y vx vy) : vy (cas 30 g₀) = g₀ * cas 30 g₀ ∧
    g₀ * cas 30 g₀ = √(2 * g₀ * 30) ∧ |√(2 * 9.81 * 30) - 24.3| < 0.05 := by
  refine ⟨(met M _).2.2.1, hitrost_dna g₀ 30 (by norm_num [km, ura, g₀]) (by norm_num), ?_⟩
  rw [abs_lt]; constructor <;> linarith [dno30.1, dno30.2]

example := skok_3 2 _ _ _ _ (met_je 2 g₀)

/-- Primer 3, 4. korak, z zaokroženima komponentama.
trditev: FIZ-SS-1/vektorji-v-kinematiki#skok-4
besedilo: »Komponenti sta pravokotni: $v = \sqrt{(2{,}0\,\text{m/s})^2 + (24{,}3\,\text{m/s})^2} \approx 24\,\text{m/s}$.« -/
theorem skok_4 : vel (2.0, 24.3) = √(2.0 ^ 2 + 24.3 ^ 2) ∧ |√(2.0 ^ 2 + 24.3 ^ 2) - (24 : ℝ)| < 0.5 := by
  have k := koren (2.0 ^ 2 + 24.3 ^ 2) 24.3 24.4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨rfl, ?_⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Primer 3, odgovor iz natančnih vrednosti: najmanjši odriv v₀ = 5/t in hitrost ob vstopu v vodo, tudi v km/h.
trditev: FIZ-SS-1/vektorji-v-kinematiki#skok-5
besedilo: »Vodo zadene s približno $24\,\text{m/s}$ (okoli $88\,\text{km/h}$« -/
theorem skok_5 (v₀ : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g₀ x y vx vy) (h : x (cas 30 g₀) = 5) : |v₀ - 2| < 0.5 ∧
    |vel (vx (cas 30 g₀), vy (cas 30 g₀)) - 24| < 0.5 ∧
    |vel (vx (cas 30 g₀), vy (cas 30 g₀)) - 88 * (km / ura)| < 0.5 * (km / ura) := by
  have hp : 0 < cas 30 g₀ := by linarith [cas30.1]
  have e : v₀ = 5 / cas 30 g₀ := by rw [← h, (met M _).2.1]; field_simp
  have l : 2.02 < v₀ := by rw [e, lt_div_iff₀ hp]; linarith [cas30.2]
  have u : v₀ < 2.03 := by rw [e, div_lt_iff₀ hp]; linarith [cas30.1]
  have w : (g₀ * cas 30 g₀) ^ 2 = 588.6 := by
    rw [hitrost_dna g₀ 30 (by norm_num [km, ura, g₀]) (by norm_num), sq_sqrt (by norm_num [km, ura, g₀])]; norm_num [km, ura, g₀]
  have k := koren (v₀ ^ 2 + 588.6) 24.34 24.35 (by norm_num) (by nlinarith) (by nlinarith) (by norm_num)
  rw [vel, (met M _).1, (met M _).2.2.1]
  dsimp only
  rw [w]
  simp only [abs_lt]
  norm_num [km, ura, g₀] at k ⊢
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [k.1, k.2]

example := skok_5 (5 / cas 30 g₀) _ _ _ _ (met_je _ g₀) (div_mul_cancel₀ 5 (by linarith [cas30.1] : 0 < cas 30 g₀).ne')

/-! ## Primer 4: žogica s police -/

/-- Primer 4, obrazec: iz dometa d in v₀ > 0 do časa, višine in hitrosti.
trditev: FIZ-SS-1/vektorji-v-kinematiki#polica-obrazec
besedilo: »$t = \dfrac{x}{v_0}$, $h = \dfrac{g t^2}{2}$, $v_y = g t$, $v = \sqrt{v_0^2 + v_y^2}$« -/
theorem polica_obrazec (v₀ g d v t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (h₀ : 0 < v₀) (razdalja : x t = d)
    (tla : y t = v) : t = d / v₀ ∧ v = g * t ^ 2 / 2 ∧ vy t = g * t ∧ vel (vx t, vy t) = √(v₀ ^ 2 + vy t ^ 2) := by
  refine ⟨?_, by rw [← tla, (met M t).2.2.2], (met M t).2.2.1, by rw [vel, (met M t).1]⟩
  rw [← razdalja, (met M t).2.1]; field_simp

example := polica_obrazec 1.8 2 0.9 0.25 0.5 _ _ _ _ (met_je 1.8 2) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak.
trditev: FIZ-SS-1/vektorji-v-kinematiki#polica-1
besedilo: »Tokrat čas dobimo iz vodoravnega gibanja, ker poznamo hitrost in razdaljo: $t = \dfrac{0{,}90\,\text{m}}{1{,}8\,\text{m/s}} = 0{,}50\,\text{s}$.« -/
theorem polica_1 (t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met 1.8 g₀ x y vx vy) (razdalja : x t = 0.9) :
    t = 0.9 / 1.8 ∧ (0.9 : ℝ) / 1.8 = 0.5 := by
  refine ⟨?_, by norm_num⟩
  rw [(met M t).2.1] at razdalja; linarith

example := polica_1 0.5 _ _ _ _ (met_je 1.8 g₀) (by norm_num)

/-- Primer 4, izid iz podatkov naloge; navpična komponenta je večja od vodoravne.
trditev: FIZ-SS-1/vektorji-v-kinematiki#polica-2
besedilo: »$h = \dfrac{9{,}81\,\text{m/s}^2 \cdot (0{,}50\,\text{s})^2}{2} \approx 1{,}2\,\text{m}$. Navpična komponenta: $v_y = 9{,}81\,\text{m/s}^2 \cdot 0{,}50\,\text{s} \approx 4{,}9\,\text{m/s}$. Hitrost: $v = \sqrt{(1{,}8\,\text{m/s})^2 + (4{,}9\,\text{m/s})^2} \approx 5{,}2\,\text{m/s}$, večinoma navzdol.« -/
theorem polica_2 (t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met 1.8 g₀ x y vx vy) (razdalja : x t = 0.9) :
    y t = 9.81 * 0.5 ^ 2 / 2 ∧ |y t - 1.2| < 0.05 ∧ vy t = 9.81 * 0.5 ∧ |vy t - 4.9| < 0.05 ∧
    |√(1.8 ^ 2 + 4.9 ^ 2) - (5.2 : ℝ)| < 0.05 ∧ |vel (vx t, vy t) - 5.2| < 0.05 ∧ vx t < vy t := by
  have e : t = 0.5 := by obtain ⟨a, b⟩ := polica_1 t x y vx vy M razdalja; rw [a, b]
  have k := koren (1.8 ^ 2 + 4.9 ^ 2) 5.22 5.23 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have k' := koren (1.8 ^ 2 + (g₀ * 0.5) ^ 2) 5.22 5.23 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)
  subst e
  rw [vel, (met M _).1, (met M _).2.2.1, (met M _).2.2.2]
  refine ⟨by norm_num [km, ura, g₀], by norm_num [km, ura, g₀, abs_lt], by norm_num [km, ura, g₀], by norm_num [km, ura, g₀, abs_lt], ?_, ?_,
    by norm_num [km, ura, g₀]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [k.1, k.2, k'.1, k'.2]

example := polica_2 0.5 _ _ _ _ (met_je 1.8 g₀) (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka 1: pravokotni komponenti po Pitagori; na isti premici pa vsota ali razlika (razen če je ena hitrost 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#napaka-vsota
besedilo: »Kajak z $1{,}5\,\text{m/s}$ v toku z $0{,}8\,\text{m/s}$ nima hitrosti $2{,}3\,\text{m/s}$. Seštevanje velja le za isto smer. Pri pravokotnih hitrostih uporabi Pitagorov izrek: $\sqrt{2{,}25 + 0{,}64} = 1{,}7\,\text{m/s}$. Velja tudi obratno: za hitrosti na isti premici Pitagorov izrek ne velja, tam seštevaš ali odštevaš.« -/
theorem napaka_vsota : vel (0.8, 1.5) ≠ 2.3 ∧ vel (0.8, 1.5) = √(2.25 + 0.64) ∧ √(2.25 + 0.64 : ℝ) = 1.7 ∧
    ∀ v₁ v₂ : ℝ, 0 < v₁ → 0 < v₂ → vel (v₁ + v₂, 0) = v₁ + v₂ ∧ vel (v₁ - v₂, 0) = |v₁ - v₂| ∧ v₁ + v₂ ≠ √(v₁ ^ 2 + v₂ ^ 2) ∧
      |v₁ - v₂| ≠ √(v₁ ^ 2 + v₂ ^ 2) := by
  have a : vel (0.8, 1.5) = 1.7 := kajak_hitrost.1.trans kajak_hitrost.2
  have b : vel (0.8, 1.5) = √(2.25 + 0.64) := by unfold vel; congr 1; norm_num
  refine ⟨by rw [a]; norm_num, b, b.symm.trans a, fun v₁ v₂ h₁ h₂ => ⟨?_, ?_, (med v₁ v₂ h₁ h₂).2.2.ne', ?_⟩⟩
  · simp [vel, sqrt_sq (add_pos h₁ h₂).le]
  · simp [vel, sqrt_sq_eq_abs]
  · have m := med v₁ v₂ h₁ h₂
    have : |v₁ - v₂| < vel (v₁, v₂) := by rw [abs_lt]; constructor <;> linarith [m.1, m.2.1]
    exact this.ne

example := napaka_vsota.2.2.2 1.5 0.8 (by norm_num) (by norm_num)

/-- Napaka 2: pri toku v₂ ≠ 0 sta pot in hitrost večji kot brez toka, čas d/v₁ pa isti; tok spremeni le zanos.
trditev: FIZ-SS-1/vektorji-v-kinematiki#napaka-tok
besedilo: »Pot je res daljša, a tudi hitrost je večja. Čas določa samo komponenta čez reko: $t = \dfrac{d}{v_1}$. Tok spremeni le, kje pristaneš.« -/
theorem napaka_tok (v₁ v₂ d : ℝ) (x y : ℝ → ℝ) (P : Plovba v₁ v₂ x y) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hd : 0 < d) :
    d < vel (x (d / v₁), d) ∧ v₁ < vel (v₂, v₁) ∧ (∀ t, y t = d ↔ t = d / v₁) ∧ x (d / v₁) = v₂ * (d / v₁) := by
  have e := (plovba P (d / v₁)).1
  refine ⟨?_, (med v₂ v₁ h₂ h₁).2.1, fun t => breg P d t h₁.ne', e⟩
  rw [e]; exact (med _ d (by positivity) hd).2.1

example := napaka_tok 1.5 0.8 60 _ _ (plovba_je 1.5 0.8) (by norm_num) (by norm_num) (by norm_num)

/-- Napaka 3: čas padanja z višine v je √(2v/g) pri vsaki začetni hitrosti, domet pa z v₀ raste.
trditev: FIZ-SS-1/vektorji-v-kinematiki#napaka-hitreje
besedilo: »Čas padanja pa je odvisen le od višine, ker je navpično gibanje enako prostemu padu. Večja $v_0$ poveča samo domet« -/
theorem napaka_hitreje (g v : ℝ) (hg : 0 < g) (hv : 0 < v) :
    (∀ v₀ x y vx vy, Met v₀ g x y vx vy → ∀ t, 0 ≤ t → (y t = v ↔ t = cas v g)) ∧
    ∀ v₀ w₀ : ℝ, v₀ < w₀ → v₀ * cas v g < w₀ * cas v g := by
  refine ⟨fun v₀ x y vx vy M t ht => by rw [(met M t).2.2.2]; exact cas_iff g v t hg hv.le ht, fun v₀ w₀ h => ?_⟩
  exact mul_lt_mul_of_pos_right h (sqrt_pos.mpr (by positivity))

example := (napaka_hitreje 9.81 5 (by norm_num) (by norm_num)).1 3 _ _ _ _ (met_je 3 9.81) 1 (by norm_num)
example := (napaka_hitreje 9.81 5 (by norm_num) (by norm_num)).2 3 4 (by norm_num)

/-- Napaka 4: vodoravna hitrost je ves čas v₀, navpična se spreminja (g > 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#napaka-pojema
besedilo: »Brez zračnega upora vodoravnega gibanja nič ne zavira, zato $v_x = v_0$ ostane enaka do tal. Spreminja se le $v_y$.« -/
theorem napaka_pojema (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (hg : 0 < g) :
    (∀ t, vx t = v₀) ∧ ∀ s t, s < t → vy s < vy t :=
  ⟨(hitrost_padec v₀ g x y vx vy M hg).1, fun _ _ h => (hitrost_padec v₀ g x y vx vy M hg).2.2 h⟩

example := (napaka_pojema 2 9.81 _ _ _ _ (met_je 2 9.81) (by norm_num)).2 0 1 (by norm_num)

/-- Napaka 5: velikost hitrosti ob času t > 0 (v₀, g > 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#napaka-sestej
besedilo: »Komponenti sta pravokotni, zato ju ne seštejemo kot števil. Velikost hitrosti je $\sqrt{v_0^2 + (g t)^2}$: večja od vsake komponente, manjša od njune vsote.« -/
theorem napaka_sestej (v₀ g t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (h₀ : 0 < v₀) (hg : 0 < g) (ht : 0 < t) :
    vel (vx t, vy t) = √(v₀ ^ 2 + (g * t) ^ 2) ∧ v₀ < vel (vx t, vy t) ∧ g * t < vel (vx t, vy t) ∧
    vel (vx t, vy t) < v₀ + g * t := by
  rw [(met M t).1, (met M t).2.2.1]
  exact ⟨rfl, med v₀ (g * t) h₀ (mul_pos hg ht)⟩

example := napaka_sestej 2 9.81 1 _ _ _ _ (met_je 2 9.81) (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: komponenti na isti premici (enak in nasproten predznak) in pravokotni komponenti; v₁ ≥ v₂ ≥ 0.
trditev: FIZ-SS-1/vektorji-v-kinematiki#povzetek-sestavljanje
besedilo: »Hitrosti v isti smeri seštejemo, v nasprotnih odštejemo, pri pravokotnih uporabimo Pitagorov izrek: $v = \sqrt{v_1^2 + v_2^2}$.« -/
theorem povzetek_sestavljanje (v₁ v₂ : ℝ) (h₂ : 0 ≤ v₂) (h : v₂ ≤ v₁) : vel ((v₁, 0) + (v₂, 0)) = v₁ + v₂ ∧
    vel ((v₁, 0) + (-v₂, 0)) = v₁ - v₂ ∧ vel ((v₁, 0) + (0, v₂)) = √(v₁ ^ 2 + v₂ ^ 2) := by
  refine ⟨?_, ?_, ?_⟩
  · simp [vel, sqrt_sq (by linarith : 0 ≤ v₁ + v₂)]
  · simp [vel, ← sub_eq_add_neg, sqrt_sq (by linarith : 0 ≤ v₁ - v₂)]
  · simp [vel]

example := povzetek_sestavljanje 1.2 0.9 (by norm_num) (by norm_num)

/-- Povzetek: pri istem v₁ in različnih tokovih v₂, w₂ je gibanje čez reko isto; čas in zanos.
trditev: FIZ-SS-1/vektorji-v-kinematiki#povzetek-reka
besedilo: »Pravokotni komponenti gibanja sta neodvisni: ena ne spremeni časa ali hitrosti v drugi smeri. Čas prečkanja reke je $t = \dfrac{d}{v_1}$, zanos $s = v_2 t$.« -/
theorem povzetek_reka (v₁ v₂ w₂ d : ℝ) (x y x' y' : ℝ → ℝ) (P : Plovba v₁ v₂ x y) (P' : Plovba v₁ w₂ x' y') (h : v₁ ≠ 0) :
    (∀ t, y t = y' t) ∧ (∀ t, y t = d ↔ t = d / v₁) ∧ ∀ t, x t = v₂ * t :=
  ⟨fun t => by rw [(plovba P t).2, (plovba P' t).2], fun t => breg P d t h, fun t => (plovba P t).1⟩

example := povzetek_reka 1.5 0.8 1.6 60 _ _ _ _ (plovba_je 1.5 0.8) (plovba_je 1.5 1.6) (by norm_num)

/-- Povzetek: vodoravni met iz pospeška (0, g).
trditev: FIZ-SS-1/vektorji-v-kinematiki#povzetek-met
besedilo: »Vodoravni met: vodoravno $v_x = v_0$, $x = v_0 t$; navpično kot prosti pad, $v_y = g t$, $y = \dfrac{g t^2}{2}$.« -/
theorem povzetek_met (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (t : ℝ) :
    vx t = v₀ ∧ x t = v₀ * t ∧ vy t = g * t ∧ y t = g * t ^ 2 / 2 := met M t

example := povzetek_met 2 9.81 _ _ _ _ (met_je 2 9.81) 0.1

/-- Povzetek: čas padanja (isti za vsako v₀), domet in enačba tira y = k·x² s k = g/(2v₀²) (v₀ ≠ 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#povzetek-cas
besedilo: »Čas padanja je $t = \sqrt{\dfrac{2h}{g}}$ in ni odvisen od $v_0$; domet je $x = v_0 t$; tir je parabola.« -/
theorem povzetek_cas (g v : ℝ) (hg : 0 < g) (hv : 0 ≤ v) : ∀ v₀ x y vx vy, Met v₀ g x y vx vy → ∀ t, 0 ≤ t →
    (y t = v ↔ t = √(2 * v / g)) ∧ x t = v₀ * t ∧ (v₀ ≠ 0 → y t = g / (2 * v₀ ^ 2) * x t ^ 2) := by
  intro v₀ x y vx vy M t ht
  refine ⟨by rw [(met M t).2.2.2]; exact cas_iff g v t hg hv ht, (met M t).2.1, fun h => ?_⟩
  rw [(met M t).2.1, (met M t).2.2.2]; field_simp

example := (povzetek_cas 9.81 5 (by norm_num) (by norm_num) 3 _ _ _ _ (met_je 3 9.81) 1 (by norm_num)).2.2 (by norm_num)

/-- Povzetek: velikost hitrosti ob času t; z višine v ob padcu tudi √(v₀² + 2gv).
trditev: FIZ-SS-1/vektorji-v-kinematiki#povzetek-hitrost
besedilo: »Hitrost ob padcu: $v = \sqrt{v_0^2 + (g t)^2}$.« -/
theorem povzetek_hitrost (v₀ g v : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (hg : 0 < g) (hv : 0 ≤ v) :
    (∀ t, vel (vx t, vy t) = √(v₀ ^ 2 + (g * t) ^ 2)) ∧ vel (vx (cas v g), vy (cas v g)) = √(v₀ ^ 2 + 2 * g * v) := by
  have e : ∀ t, vel (vx t, vy t) = √(v₀ ^ 2 + (g * t) ^ 2) := fun t => by rw [vel, (met M t).1, (met M t).2.2.1]
  refine ⟨e, ?_⟩
  rw [e, hitrost_dna g v hg hv, sq_sqrt (by positivity)]

example := povzetek_hitrost 2 9.81 5 _ _ _ _ (met_je 2 9.81) (by norm_num) (by norm_num)

/-! ## Iz vsakdanjega življenja -/

/-- Tekoči trak: hitrosti v isti in nasprotni smeri.
trditev: FIZ-SS-1/vektorji-v-kinematiki#trak
besedilo: »Na letališču hodiš po tekočem traku. Trak naj se giblje z $0{,}9\,\text{m/s}$, ti pa hodiš z $1{,}2\,\text{m/s}$. Če hodiš v smeri traku, se hitrosti seštejeta: $2{,}1\,\text{m/s}$, in prehitevaš ljudi ob traku. Če se obrneš in hodiš proti traku, se odštejeta: napreduješ le z $0{,}3\,\text{m/s}$.« -/
theorem trak : vel ((0.9, 0) + (1.2, 0)) = 2.1 ∧ vel ((0.9, 0) + (-1.2, 0)) = 0.3 := by
  constructor <;> unfold vel <;> rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)] <;> norm_num

/-- Trajekt: pravokotni hitrosti.
trditev: FIZ-SS-1/vektorji-v-kinematiki#trajekt
besedilo: »Glede na morje se giblješ poševno s $\sqrt{4^2 + 1{,}2^2}\,\text{m/s} \approx 4{,}2\,\text{m/s}$: malo hitreje od trajekta in veliko manj kot $5{,}2\,\text{m/s}$.« -/
theorem trajekt : vel ((4, 0) + (0, 1.2)) = √(4 ^ 2 + 1.2 ^ 2) ∧ |√(4 ^ 2 + 1.2 ^ 2) - (4.2 : ℝ)| < 0.05 ∧
    (4 : ℝ) < √(4 ^ 2 + 1.2 ^ 2) ∧ √(4 ^ 2 + 1.2 ^ 2) < (5.2 : ℝ) ∧ (4 : ℝ) + 1.2 = 5.2 := by
  have k := koren (4 ^ 2 + 1.2 ^ 2) 4.17 4.18 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  refine ⟨by simp [vel], ?_, by linarith [k.1], by linarith [k.2], by norm_num⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

/-- Ključi na vlaku (hitrost vlaka w, met navzgor z u > 0, y navzgor): ob vrnitvi v roko so nad istim mestom vlaka.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kljuci
besedilo: »Padejo ti nazaj v roko. Ključi imajo poleg navpične še vodoravno hitrost vlaka in jo ohranijo ves čas leta, tako kot ti.« -/
theorem kljuci (w u g : ℝ) (hu : 0 < u) (hg : 0 < g) (x y vx vy r : ℝ → ℝ) (dx : ∀ t, HasDerivAt x (vx t) t)
    (dvx : ∀ t, HasDerivAt vx 0 t) (dy : ∀ t, HasDerivAt y (vy t) t) (dvy : ∀ t, HasDerivAt vy (-g) t) (x0 : x 0 = 0)
    (y0 : y 0 = 0) (hx : vx 0 = w) (hy : vy 0 = u) (roka : ∀ t, r t = w * t) : (∀ t, vx t = w ∧ x t = r t) ∧
    0 < 2 * u / g ∧ y (2 * u / g) = 0 := by
  refine ⟨fun t => ?_, by positivity, ?_⟩
  · have a := pospeseno x vx 0 w dx dvx x0 hx t
    rw [roka]; exact ⟨by linarith [a.1], by linarith [a.2]⟩
  · rw [(pospeseno y vy (-g) u dy dvy y0 hy _).2]; field_simp; ring

example := kljuci 20 1 2 (by norm_num) (by norm_num) (fun t => 20 * t) (fun t => 1 * t + -2 * t ^ 2 / 2) (fun _ => 20)
  (fun t => 1 + -2 * t) (fun t => 20 * t) (fun t => odvod_lin 20 t)
  (fun t => hasDerivAt_const t 20)
  (fun t => odvod_kv 1 (-2) t) (fun t => (odvod_lin (-2) t).const_add 1) (by norm_num) (by norm_num) rfl (by norm_num)
  (fun _ => rfl)

/-! ## Preveri se -/

/-- Kviz 1: vodoravna hitrost.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-vodoravna
besedilo: »vodoravno ni pospeška, zato $v_x = v_0$ do tal.« -/
theorem kviz_vodoravna (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) : ∀ t, vx t = v₀ := fun t => (met M t).1

example := kviz_vodoravna 2 9.81 _ _ _ _ (met_je 2 9.81)

/-- Kviz 1: x je premo sorazmeren s časom, y s kvadratom časa; zato je y premo sorazmeren z x² (v₀ ≠ 0).
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-parabola
besedilo: »Ta trditev drži: $x$ raste enakomerno, $y$ s kvadratom časa.« -/
theorem kviz_parabola (v₀ g : ℝ) (x y vx vy : ℝ → ℝ) (M : Met v₀ g x y vx vy) (h : v₀ ≠ 0) :
    (∀ c t, x (c * t) = c * x t ∧ y (c * t) = c ^ 2 * y t) ∧ ∃ k, ∀ t, y t = k * x t ^ 2 := by
  refine ⟨fun c t => ?_, g / (2 * v₀ ^ 2), fun t => (parabola v₀ g x y vx vy M h t).2.1⟩
  rw [(met M _).2.1, (met M _).2.1, (met M _).2.2.2, (met M _).2.2.2]
  constructor <;> ring

example := kviz_parabola 2 9.81 _ _ _ _ (met_je 2 9.81) (by norm_num)

/-- Kviz 1, izid: čas je pri v₀ in w₀ isti, domet je pri večji hitrosti večji.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-cas
besedilo: »Čas padanja je $t = \sqrt{\dfrac{2h}{g}}$ in ni odvisen od $v_0$. Večja začetna hitrost poveča le domet.« -/
theorem kviz_cas (v₀ w₀ g v t : ℝ) (x y vx vy x' y' vx' vy' : ℝ → ℝ) (M : Met v₀ g x y vx vy) (M' : Met w₀ g x' y' vx' vy')
    (hg : 0 < g) (hv : 0 < v) (ht : 0 ≤ t) (h : v₀ < w₀) :
    (y t = v ↔ t = √(2 * v / g)) ∧ (y' t = v ↔ t = √(2 * v / g)) ∧ x (cas v g) < x' (cas v g) := by
  refine ⟨(cas_domet v₀ g v t x y vx vy M hg hv ht).2.1, (cas_domet w₀ g v t x' y' vx' vy' M' hg hv ht).2.1, ?_⟩
  rw [(met M _).2.1, (met M' _).2.1]; exact (napaka_hitreje g v hg hv).2 v₀ w₀ h

example := kviz_cas 2 3 9.81 5 1 _ _ _ _ _ _ _ _ (met_je 2 9.81) (met_je 3 9.81) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Velikost vektorja s komponentama 3 in 4.
pomozno -/
theorem vel34 : vel (3, 4) = 5 := by
  unfold vel; rw [sqrt_eq_iff_mul_self_eq (by positivity) (by norm_num)]; norm_num

/-- Kviz 2: vsota 3 + 4 = 7 ni velikost rezultante.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-7
besedilo: »Komponenti si seštel kot števili. Pravokotni komponenti sestaviš s Pitagorovim izrekom.« -/
theorem kviz_7 : (3 : ℝ) + 4 = 7 ∧ vel (3, 4) ≠ 7 := by rw [vel34]; norm_num

/-- Kviz 2: razlika 4 − 3 = 1; rezultanta pravokotnih komponent je večja od vsake.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-1
besedilo: »Komponenti si odštel. Rezultanta pravokotnih komponent je večja od vsake posebej.« -/
theorem kviz_1 : (4 : ℝ) - 3 = 1 ∧ vel (3, 4) ≠ 1 ∧ ∀ a b : ℝ, 0 < a → 0 < b → a < vel (a, b) ∧ b < vel (a, b) := by
  refine ⟨by norm_num, by rw [vel34]; norm_num, fun a b ha hb => ⟨(med a b ha hb).1, (med a b ha hb).2.1⟩⟩

example := kviz_1.2.2 3 4 (by norm_num) (by norm_num)

/-- Kviz 2: 25 je kvadrat hitrosti.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-25
besedilo: »To je $v^2$. Na koncu manjka še koren.« -/
theorem kviz_25 : vel (3, 4) ^ 2 = 25 ∧ vel (3, 4) = √25 ∧ vel (3, 4) ≠ 25 := by
  refine ⟨by rw [vel34]; norm_num, by unfold vel; norm_num, by rw [vel34]; norm_num⟩

/-- Kviz 2, izid.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kviz-5
besedilo: »$v_x = 3\,\text{m/s}$, $v_y = 4\,\text{m/s}$, zato $v = \sqrt{9 + 16}\,\text{m/s} = 5\,\text{m/s}$.« -/
theorem kviz_5 (v : ℝ × ℝ) (hx : v.1 = 3) (hy : v.2 = 4) : vel v = √(9 + 16) ∧ √(9 + 16 : ℝ) = 5 := by
  have e : vel v = √(9 + 16) := by unfold vel; rw [hx, hy]; norm_num
  refine ⟨e, ?_⟩
  rw [← e, show v = (3, 4) from Prod.ext hx hy, vel34]

example := kviz_5 (3, 4) rfl rfl

/-- Kviz 3: dvakrat hitrejši tok, isti čas, dvakraten zanos.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tir-zanos
besedilo: »Zanos je večji, ker tok deluje enako dolgo, a dvakrat hitreje. Na čas prečkanja tok ne vpliva.« -/
theorem tir_zanos (xA yA xB yB : ℝ → ℝ) (A : Plovba 1.5 0.8 xA yA) (B : Plovba 1.5 (2 * 0.8) xB yB) :
    xA 40 < xB 40 ∧ xB 40 = 2 * xA 40 ∧ ∀ t, yA t = 60 ↔ yB t = 60 := by
  have h := nevihta xA yA xB yB A B
  have e : xA 40 = 32 := by rw [(plovba A _).1]; norm_num
  refine ⟨by rw [h.2.2.2.2, e]; norm_num, h.2.2.2.1, fun t => by rw [h.1 t, h.2.1 t]⟩

example := tir_zanos _ _ _ _ (plovba_je 1.5 0.8) (plovba_je 1.5 (2 * 0.8))

/-- Kviz 3: dolžina tira B in hitrost po njem; količnik je spet 40 s.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tir-dolzina
besedilo: »Tir B je res dolg okoli $88\,\text{m}$, a po njem se kajak giblje hitreje, s $\sqrt{1{,}5^2 + 1{,}6^2}\,\text{m/s} \approx 2{,}2\,\text{m/s}$. Daljša pot in večja hitrost dasta isti čas.« -/
theorem tir_dolzina : |vel (64, 60) - 88| < 0.5 ∧ vel (1.6, 1.5) = √(1.5 ^ 2 + 1.6 ^ 2) ∧ |vel (1.6, 1.5) - 2.2| < 0.05 ∧
    1.7 < vel (1.6, 1.5) ∧ vel (32, 60) < vel (64, 60) ∧ vel (64, 60) / vel (1.6, 1.5) = 40 := by
  have a := koren (64 ^ 2 + 60 ^ 2) 87.7 87.8 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := koren (1.6 ^ 2 + 1.5 ^ 2) 2.19 2.2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have c : vel (64, 60) = 40 * vel (1.6, 1.5) := by
    unfold vel; rw [show ((64 : ℝ), (60 : ℝ)).1 ^ 2 + ((64 : ℝ), (60 : ℝ)).2 ^ 2 = 40 ^ 2 * (1.6 ^ 2 + 1.5 ^ 2) by norm_num,
      sqrt_mul (by norm_num), sqrt_sq (by norm_num)]
  have a' : 87.7 < vel (64, 60) ∧ vel (64, 60) < 87.8 := a
  have b' : 2.19 < vel (1.6, 1.5) ∧ vel (1.6, 1.5) < 2.2 := b
  refine ⟨?_, by unfold vel; rw [add_comm], ?_, by linarith [b'.1], ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [a'.1, a'.2]
  · rw [abs_lt]; constructor <;> linarith [b'.1, b'.2]
  · exact sqrt_lt_sqrt (by positivity) (by norm_num)
  · rw [c]; field_simp [show vel (1.6, 1.5) ≠ 0 by linarith [b'.1]]

/-- Kviz 3: tok u spremeni le lego vzdolž reke, hitrost čez reko je 1,5 m/s.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tir-hitrost
besedilo: »Tok jo poganja vzdolž reke, ne čez reko. Hitrost čez reko ostane $1{,}5\,\text{m/s}$.« -/
theorem tir_hitrost (u w : ℝ) (x y x' y' : ℝ → ℝ) (P : Plovba 1.5 u x y) (P' : Plovba 1.5 w x' y') :
    (∀ t, deriv y t = 1.5 ∧ deriv y' t = 1.5) ∧ ∀ t, y t = y' t :=
  ⟨fun t => ⟨(P.dy t).deriv, (P'.dy t).deriv⟩, fun t => by rw [(plovba P t).2, (plovba P' t).2]⟩

example := tir_hitrost 0.8 1.6 _ _ _ _ (plovba_je 1.5 0.8) (plovba_je 1.5 1.6)

/-- Kviz 3, izid.
trditev: FIZ-SS-1/vektorji-v-kinematiki#tir
besedilo: »Čas prečkanja je $t = \dfrac{d}{v_1} = \dfrac{60\,\text{m}}{1{,}5\,\text{m/s}} = 40\,\text{s}$ in tok ga ne spremeni. Hitrejši tok podvoji le zanos, z $32$ na $64\,\text{m}$.« -/
theorem tir (xA yA xB yB : ℝ → ℝ) (A : Plovba 1.5 0.8 xA yA) (B : Plovba 1.5 (2 * 0.8) xB yB) (t : ℝ) :
    (yB t = 60 ↔ t = 60 / 1.5) ∧ (60 : ℝ) / 1.5 = 40 ∧ (yA t = 60 ↔ t = 40) ∧ xA 40 = 32 ∧ xB 40 = 64 := by
  have h := nevihta xA yA xB yB A B
  exact ⟨breg B 60 t (by norm_num), by norm_num, h.2.1 t, by rw [(plovba A _).1]; norm_num, h.2.2.2.2⟩

example := tir _ _ _ _ (plovba_je 1.5 0.8) (plovba_je 1.5 (2 * 0.8)) 40

/-- Kviz 4: čas padanja z 20 m je isti za vsako začetno hitrost.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamen-cas
besedilo: »Ta korak je pravilen: čas padanja določa le višina.« -/
theorem kamen_cas : |cas 20 g₀ - 2.02| < 0.005 ∧
    ∀ v₀ x y vx vy, Met v₀ g₀ x y vx vy → ∀ t, 0 ≤ t → (y t = 20 ↔ t = cas 20 g₀) := by
  have k := koren (2 * 20 / g₀) 2.019 2.02 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)
  refine ⟨?_, (napaka_hitreje g₀ 20 (by norm_num [km, ura, g₀]) (by norm_num)).1⟩
  unfold cas; rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := kamen_cas.2 5 _ _ _ _ (met_je 5 g₀) 1 (by norm_num)

/-- Kviz 4: domet 5 · 2,02 ≈ 10,1 iz enakomernega gibanja; hitrost ob padcu je iz v₀ in v_y.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamen-domet
besedilo: »Ta korak je pravilen: vodoravno je gibanje enakomerno. Za hitrost ob padcu sicer ni potreben.« -/
theorem kamen_domet (x y vx vy : ℝ → ℝ) (M : Met 5 g₀ x y vx vy) : x 2.02 = 5 * 2.02 ∧ |5 * 2.02 - (10.1 : ℝ)| < 0.05 ∧
    (∀ s t, x t - x s = 5 * (t - s)) ∧ ∀ t, vel (vx t, vy t) = √(5 ^ 2 + (g₀ * t) ^ 2) := by
  refine ⟨(met M _).2.1, by norm_num [abs_lt], fun s t => ?_, fun t => by rw [vel, (met M t).1, (met M t).2.2.1]⟩
  rw [(met M _).2.1, (met M _).2.1]; ring

example := kamen_domet _ _ _ _ (met_je 5 g₀)

/-- Kviz 4: navpična hitrost ob času 2,02 s.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamen-navpicno
besedilo: »Ta korak je pravilen: navpično je to prosti pad, $v_y = g t$.« -/
theorem kamen_navpicno (x y vx vy : ℝ → ℝ) (M : Met 5 g₀ x y vx vy) : (∀ t, vy t = g₀ * t) ∧ vy 2.02 = 9.81 * 2.02 ∧
    |9.81 * 2.02 - (19.8 : ℝ)| < 0.05 := ⟨fun t => (met M t).2.2.1, (met M _).2.2.1, by norm_num [abs_lt]⟩

example := kamen_navpicno _ _ _ _ (met_je 5 g₀)

/-- Kviz 4, izid: z zaokroženo komponento in iz podatkov (višina 20 m, v₀ = 5 m/s); vsota 24,8 m/s ni prava.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamen
besedilo: »Komponenti sta pravokotni, zato $v = \sqrt{(5\,\text{m/s})^2 + (19{,}8\,\text{m/s})^2} \approx 20{,}4\,\text{m/s}$.« -/
theorem kamen (x y vx vy : ℝ → ℝ) (M : Met 5 g₀ x y vx vy) : vel (5, 19.8) = √(5 ^ 2 + 19.8 ^ 2) ∧
    |√(5 ^ 2 + 19.8 ^ 2) - (20.4 : ℝ)| < 0.05 ∧ |vel (vx (cas 20 g₀), vy (cas 20 g₀)) - 20.4| < 0.05 ∧
    vel (vx (cas 20 g₀), vy (cas 20 g₀)) ≠ 5 + 19.8 := by
  have a := koren (5 ^ 2 + 19.8 ^ 2) 20.42 20.43 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have b := koren (5 ^ 2 + 2 * g₀ * 20) 20.42 20.44 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)
  rw [← (povzetek_hitrost 5 g₀ 20 x y vx vy M (by norm_num [km, ura, g₀]) (by norm_num)).2] at b
  refine ⟨rfl, ?_, ?_, fun h => by linarith [b.2]⟩ <;> rw [abs_lt] <;> constructor <;> linarith [a.1, a.2, b.1, b.2]

example := kamen _ _ _ _ (met_je 5 g₀)

/-- Meji za čas padanja s 45 m.
pomozno -/
theorem cas45 : 3.028 < cas 45 g₀ ∧ cas 45 g₀ < 3.029 :=
  koren (2 * 45 / g₀) 3.028 3.029 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)

/-- Kviz 6: s časom 2v/g = t² dobiš 36,7 m namesto pravega dometa.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamencek-367
besedilo: »Za čas si vzel $\dfrac{2h}{g}$, to je $t^2$. Manjka še koren.« -/
theorem kamencek_367 : |4 * (2 * 45 / g₀) - 36.7| < 0.05 ∧ cas 45 g₀ ^ 2 = 2 * 45 / g₀ ∧ 4 * (2 * 45 / g₀) ≠ 4 * cas 45 g₀ := by
  refine ⟨by norm_num [km, ura, g₀, abs_lt], sq_sqrt (by norm_num [km, ura, g₀]), fun h => ?_⟩
  have := cas45.2
  norm_num [km, ura, g₀] at h this ⊢; linarith

/-- Kviz 6: s časom √(v/g) dobiš 8,6 m; pravi čas sledi iz v = g·t²/2.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamencek-86
besedilo: »Za čas si vzel $\sqrt{\dfrac{h}{g}}$. Iz $h = \dfrac{g t^2}{2}$ sledi $t = \sqrt{\dfrac{2h}{g}}$.« -/
theorem kamencek_86 : |4 * √(45 / g₀) - 8.6| < 0.05 ∧ 4 * √(45 / g₀) ≠ 4 * cas 45 g₀ ∧
    ∀ g v t : ℝ, 0 < g → 0 ≤ v → 0 ≤ t → v = g * t ^ 2 / 2 → t = √(2 * v / g) := by
  have k := koren (45 / g₀) 2.141 2.142 (by norm_num) (by norm_num [km, ura, g₀]) (by norm_num [km, ura, g₀]) (by norm_num)
  refine ⟨?_, fun h => by linarith [cas45.1, k.2], fun g v t hg hv ht h => (cas_iff g v t hg hv ht).mp h.symm⟩
  rw [abs_lt]; constructor <;> linarith [k.1, k.2]

example := kamencek_86.2.2 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 6: s časom v/g dobiš 18,3 m; pravi čas sledi iz v = g·t²/2.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamencek-183
besedilo: »Za čas si vzel $\dfrac{h}{g}$, brez korena. Iz $h = \dfrac{g t^2}{2}$ sledi $t = \sqrt{\dfrac{2h}{g}}$.« -/
theorem kamencek_183 : |4 * (45 / g₀) - 18.3| < 0.05 ∧ 4 * (45 / g₀) ≠ 4 * cas 45 g₀ ∧
    ∀ g v t : ℝ, 0 < g → 0 ≤ v → 0 ≤ t → v = g * t ^ 2 / 2 → t = √(2 * v / g) := by
  refine ⟨by norm_num [km, ura, g₀, abs_lt], fun h => ?_, kamencek_86.2.2⟩
  have := cas45.2
  norm_num [km, ura, g₀] at h this ⊢; linarith

example := kamencek_183.2.2 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 6, izid iz podatkov naloge.
trditev: FIZ-SS-1/vektorji-v-kinematiki#kamencek
besedilo: »$t = \sqrt{\dfrac{2 \cdot 45\,\text{m}}{9{,}81\,\text{m/s}^2}} \approx 3{,}03\,\text{s}$, zato $x = 4\,\text{m/s} \cdot 3{,}03\,\text{s} \approx 12{,}1\,\text{m}$.« -/
theorem kamencek (t : ℝ) (x y vx vy : ℝ → ℝ) (M : Met 4 g₀ x y vx vy) (ht : 0 ≤ t) (tla : y t = 45) :
    t = √(2 * 45 / 9.81) ∧ |t - 3.03| < 0.005 ∧ |4 * 3.03 - (12.1 : ℝ)| < 0.05 ∧ |x t - 12.1| < 0.05 := by
  have e : t = cas 45 g₀ := ((napaka_hitreje g₀ 45 (by norm_num [km, ura, g₀]) (by norm_num)).1 4 x y vx vy M t ht).mp tla
  have k := cas45
  rw [← e] at k
  refine ⟨e, ?_, by norm_num [abs_lt], ?_⟩
  · rw [abs_lt]; constructor <;> linarith [k.1, k.2]
  · rw [(met M t).2.1, abs_lt]; constructor <;> linarith [k.1, k.2]

example := kamencek (cas 45 g₀) _ _ _ _ (met_je 4 g₀) (sqrt_nonneg _)
  ((cas_iff g₀ 45 _ (by norm_num [km, ura, g₀]) (by norm_num) (sqrt_nonneg _)).mpr rfl)

end Evklid.Lekcije.FIZ_SS_1.VektorjiVKinematiki
