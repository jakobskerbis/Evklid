/-
vir: content/lessons/MAT-SS-1/linearne-enacbe.md
sha256: 5fddf56acfc4c1dd35041c1c59563b7b3e6c5f0f110ccf58af843c7c68858bba
Model: enačba je izjava o realnem x, »ima iste rešitve« je ↔ pri vsakem x, množica rešitev je {x | …}. Izraz linearne
  enačbe (`Izraz`) je zgrajen iz števil, x, vsot, razlik, večkratnikov in ulomkov s številom v imenovalcu (lekcija
  imenovalec 0 izključuje, v Leanu je x/0 = 0; izreka `prevedba`, `ponovitev_postopek` veljata tudi zanj). Enote (g, ml, €,
  min) so izpuščene, decimalna števila so točna racionalna števila v ℝ. Račun operaterja je naročnina in vsota cen minut.
  Vrstici RACUN z ulomkom s parametrom v imenovalcu nosita lekcijina pogoja m ≠ −1 oz. m ≠ ±1.
Ni v Leanu: definicije in poimenovanja (izraz, enačba, spremenljivka, neznanka, identiteta, linearna enačba ax = b kot
  definicija, parameter, ekvivalentna preoblika) in razlaga »izraz ničesar ne trdi«; navodila in nasveti (»odpri
  oklepaje«, »preveri«, »nikoli ne deli z izrazom, ki bi lahko bil 0«); simulacija in slika tehtnice ter premic;
  »parameter pove, kdaj ima naloga smisel« (dokazano: pri p = 800 je x = 0); vprašanja, besedila nalog, točkovanje in
  ponujeni odgovori v Preveri se (napačne vrednosti so ovržene pri razlagah odgovorov); uvodni vrstici »Splošno: enačbo
  ax = b rešujemo takole« in »Rešitve enačbe ax = b« (vsebina je v izrekih pod njima).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.LinearneEnacbe

/-! ## Pomožne trditve: ekvivalentne preoblike -/

/-- Razlaga 3 (prištevanje, odštevanje, poenostavljanje): a = b ⇔ c = d, če je c − d = a − b.
trditev: MAT-SS-1/linearne-enacbe#iff-of-sub
besedilo: »na obeh straneh prištejemo ali odštejemo isto število ali izraz« -/
theorem iff_of_sub {a b c d : ℝ} (h : a - b = c - d) : a = b ↔ c = d := by
  constructor <;> intro h' <;> linarith

/-- Predpostavka `iff_of_sub` se da izpolniti. -/
example : (2 : ℝ) = 2 ↔ (0 : ℝ) = 0 := iff_of_sub (by norm_num)

/-- Razlaga 3 (množenje z istim številom k ≠ 0): a = b ⇔ c = d, če je c − d = k(a − b).
trditev: MAT-SS-1/linearne-enacbe#iff-of-mul
besedilo: »obe strani pomnožimo ali delimo z istim številom, **različnim od $0$**« -/
theorem iff_of_mul {a b c d k : ℝ} (hk : k ≠ 0) (h : c - d = k * (a - b)) : a = b ↔ c = d := by
  rw [← sub_eq_zero, ← sub_eq_zero (a := c), h, mul_eq_zero, or_iff_right hk]

/-- Predpostavki `iff_of_mul` se dajo izpolniti (k = 2: 2x + 3 = 5 ⇔ 4x + 6 = 10). -/
example (x : ℝ) : 2 * x + 3 = 5 ↔ 4 * x + 6 = 10 := iff_of_mul (k := 2) two_ne_zero (by ring)

/-- Razlaga 3 in Bolj natančno: A = B ⇔ A + c = B + c; za k ≠ 0 je A = B ⇔ kA = kB; pri k = 0 je kA = kB
vedno res.
trditev: MAT-SS-1/linearne-enacbe#preoblike
besedilo: »Obratno, če velja $kA = kB$ in je $k \neq 0$, lahko obe strani delimo s $k$ in dobimo $A = B$.« -/
theorem preoblike (A B c k : ℝ) : (A = B ↔ A + c = B + c) ∧ (k ≠ 0 → (A = B ↔ k * A = k * B)) ∧
    0 * A = 0 * B := by
  refine ⟨(add_left_inj c).symm, fun hk => ?_, by ring⟩
  exact ⟨fun h => by rw [h], fun h => mul_left_cancel₀ hk h⟩
/-- Predpostavka trditve `preoblike` se da izpolniti (k = 2, x + 1 = 3 pri x = 2). -/
example : (2 : ℝ) + 1 = 3 ↔ (2 : ℝ) * (2 + 1) = 2 * 3 := (preoblike (2 + 1) 3 5 2).2.1 two_ne_zero

/-- Razlaga 5, Povzetek, Ustno vprašanje 2, Bolj natančno: ax = b ima pri a ≠ 0 natanko rešitev x = b/a
(a·(b/a) = b), pri a = 0, b ≠ 0 nobene, pri a = 0, b = 0 pa je rešitev vsak x.
trditev: MAT-SS-1/linearne-enacbe#ax-b
besedilo: »Če je $a \neq 0$, ima enačba natanko eno rešitev $x = \dfrac{b}{a}$. Preverimo: $a \cdot \dfrac{b}{a} = b$.« -/
theorem ax_b (a b : ℝ) : (a ≠ 0 → ∀ x, (a * x = b ↔ x = b / a)) ∧ (a ≠ 0 → a * (b / a) = b) ∧
    (a = 0 → b ≠ 0 → ∀ x, a * x ≠ b) ∧ (a = 0 → b = 0 → ∀ x, a * x = b) := by
  refine ⟨fun ha x => ?_, fun ha => by field_simp, fun ha hb x => ?_, fun ha hb x => ?_⟩
  · rw [eq_div_iff ha, mul_comm]
  · rw [ha, zero_mul]; exact fun h => hb h.symm
  · rw [ha, hb, zero_mul]

/-- Predpostavke `ax_b` se dajo izpolniti (a = 3, b = 180; a = 0, b = 4; a = b = 0). -/
example : (3 * (60 : ℝ) = 180 ↔ (60 : ℝ) = 180 / 3) ∧ (0 : ℝ) * 1 ≠ 4 ∧ (0 : ℝ) * 1 = 0 :=
  ⟨(ax_b 3 180).1 (by norm_num) 60, (ax_b 0 4).2.2.1 rfl (by norm_num) 1, (ax_b 0 0).2.2.2 rfl rfl 1⟩

/-! ## Zakaj se tega učimo in Najprej opazuj -/

/-- Zakaj se tega učimo: skleda (250) in tri enako težka jajca (x) skupaj tehtajo 430 natanko tedaj, ko je
3x + 250 = 430.
trditev: MAT-SS-1/linearne-enacbe#jajca-enacba
besedilo: »Pravzaprav si rešil enačbo $3x + 250 = 430$.« -/
theorem jajca_enacba (x : ℝ) : 250 + ([x, x, x] : List ℝ).sum = 430 ↔ 3 * x + 250 = 430 := by
  simp only [List.sum_cons, List.sum_nil]; exact iff_of_sub (by ring)

/-- Zakaj se tega učimo, Opazuj: 430 − 250 = 180, 180/3 = 60; x + 250 = 430 ⇔ x = 180; 3x = 180 ⇔ x = 60;
3x + 250 = 430 ⇔ 3x = 180 ⇔ x = 60.
trditev: MAT-SS-1/linearne-enacbe#jajca
besedilo: »jajca skupaj tehtajo $430 - 250 = 180\,\text{g}$, eno torej $60\,\text{g}$« -/
theorem jajca (x : ℝ) : (430 - 250 : ℝ) = 180 ∧ (180 / 3 : ℝ) = 60 ∧ (x + 250 = 430 ↔ x = 180) ∧
    (3 * x = 180 ↔ x = 60) ∧ (3 * x + 250 = 430 ↔ x = 60) := by
  have h2 : 3 * x = 180 ↔ x = 60 := by
    calc 3 * x = 180 ↔ x = 180 / 3 := (ax_b 3 180).1 (by norm_num) x
      _ ↔ x = 60 := by norm_num
  refine ⟨by norm_num, by norm_num, iff_of_sub (by ring), h2, ?_⟩
  calc 3 * x + 250 = 430 ↔ 3 * x = 180 := iff_of_sub (by ring)
    _ ↔ x = 60 := h2

/-- Opazuj: na obeh straneh x + 250 = 430 odštejemo 250 in ostane x = 180 (iste rešitve).
trditev: MAT-SS-1/linearne-enacbe#opazuj1
besedilo: »$x + 250 = 430$: odštejemo $250$, ostane $x = 180$;« -/
theorem opazuj1 (x : ℝ) : (x + 250 = 430 ↔ x + 250 - 250 = 430 - 250) ∧
    (x + 250 - 250 = 430 - 250 ↔ x = 180) := ⟨iff_of_sub (by ring), iff_of_sub (by ring)⟩

/-- Opazuj: obe strani 3x = 180 delimo s 3 in ostane x = 60.
trditev: MAT-SS-1/linearne-enacbe#opazuj2
besedilo: »$3x = 180$: delimo s $3$, ostane $x = 60$;« -/
theorem opazuj2 (x : ℝ) : (3 * x = 180 ↔ 3 * x / 3 = 180 / 3) ∧ (3 * x / 3 = 180 / 3 ↔ x = 60) :=
  ⟨iff_of_mul (k := 1 / 3) (by norm_num) (by ring), iff_of_sub (by ring)⟩

/-- Opazuj: 3x + 250 = 430, odštejemo 250 (3x = 180), delimo s 3, ostane x = 60.
trditev: MAT-SS-1/linearne-enacbe#opazuj3
besedilo: »$3x + 250 = 430$: odštejemo $250$, nato delimo s $3$, ostane $x = 60$.« -/
theorem opazuj3 (x : ℝ) : (3 * x + 250 = 430 ↔ 3 * x + 250 - 250 = 430 - 250) ∧
    (3 * x + 250 - 250 = 430 - 250 ↔ 3 * x / 3 = 180 / 3) ∧ (3 * x / 3 = 180 / 3 ↔ x = 60) :=
  ⟨iff_of_sub (by ring), iff_of_mul (k := 1 / 3) (by norm_num) (by ring), iff_of_sub (by ring)⟩

/-! ## Razlaga 1: izraz in enačba -/

/-- Razlaga 1, tabela: 3·50 + 250 = 400, 3·60 + 250 = 430, 3·70 + 250 = 460; enačba velja le pri x = 60.
trditev: MAT-SS-1/linearne-enacbe#tabela
besedilo: »| $60$ | $430$ | velja |« -/
theorem tabela : (3 * 50 + 250 : ℝ) = 400 ∧ (3 * 60 + 250 : ℝ) = 430 ∧ (3 * 70 + 250 : ℝ) = 460 ∧
    (400 : ℝ) ≠ 430 ∧ (460 : ℝ) ≠ 430 := by norm_num

/-- Razlaga 1: enačba 3x + 250 = 430 velja pri natanko eni vrednosti x, pri vseh drugih (x ≠ 60) ne velja.
trditev: MAT-SS-1/linearne-enacbe#ena-vrednost
besedilo: »Ta enačba velja pri eni vrednosti $x$, pri drugih ne« -/
theorem ena_vrednost : (∃! x : ℝ, 3 * x + 250 = 430) ∧ ∀ x : ℝ, x ≠ 60 → 3 * x + 250 ≠ 430 := by
  have h : ∀ x : ℝ, 3 * x + 250 = 430 ↔ x = 60 := fun x => (jajca x).2.2.2.2
  exact ⟨⟨60, (h 60).mpr rfl, fun y hy => (h y).mp hy⟩, fun x hx e => hx ((h x).mp e)⟩
/-- Predpostavka trditve `ena_vrednost` se da izpolniti (x = 50). -/
example : (3 : ℝ) * 50 + 250 ≠ 430 := ena_vrednost.2 50 (by norm_num)

/-- Razlaga 1: množica rešitev enačbe 3x + 250 = 430 (števil, pri katerih ima izraz 3x + 250 vrednost 430)
je {60}.
trditev: MAT-SS-1/linearne-enacbe#edina-resitev
besedilo: »Ta števila so **rešitve** enačbe, tu je edina rešitev $x = 60$. Enačba torej vpraša, pri katerem $x$ ima izraz na levi vrednost $430$.« -/
theorem edina_resitev : {x : ℝ | 3 * x + 250 = 430} = {60} :=
  Set.ext fun x => (jajca x).2.2.2.2

/-- Razlaga 1: izraza 2(x + 3) in 2x + 6 sta enaka (kot funkciji x), izraz 2x + 3 pa ni enak izrazu 2(x + 3).
trditev: MAT-SS-1/linearne-enacbe#enak-izraz
besedilo: »Vrednost se pri nobenem $x$ ne sme spremeniti, zato smemo izraz zamenjati le z enakim izrazom: $2(x + 3) = 2x + 6$« -/
theorem enak_izraz : (fun x : ℝ => 2 * (x + 3)) = (fun x => 2 * x + 6) ∧
    (fun x : ℝ => 2 * (x + 3)) ≠ (fun x => 2 * x + 3) := by
  refine ⟨funext fun x => by ring, fun h => ?_⟩
  have := congrFun h 0; norm_num at this

/-- Razlaga 1: 2(x + 3) = 2x + 6 je identiteta (velja za vsak x); enačba x + 1 = x nima rešitve.
trditev: MAT-SS-1/linearne-enacbe#identiteta
besedilo: »Enačba $x + 1 = x$ pa ni resnična pri nobenem $x$, zato nima rešitve« -/
theorem identiteta : (∀ x : ℝ, 2 * (x + 3) = 2 * x + 6) ∧ ∀ x : ℝ, x + 1 ≠ x := by
  refine ⟨fun x => by ring, fun x h => ?_⟩
  linarith

/-- Razlaga 1: 4x + 6 = 10 ⇔ 2x + 3 = 5 ⇔ x = 1 (deljenje enačbe z 2), izraza 4x + 6 in 2x + 3 pa nista enaka:
pri x = 1 sta 10 in 5.
trditev: MAT-SS-1/linearne-enacbe#deljenje-z-2
besedilo: »Enačbo $4x + 6 = 10$ smemo deliti z $2$: enačba $2x + 3 = 5$ ima isto rešitev $x = 1$.« -/
theorem deljenje_z_2 (x : ℝ) : (4 * x + 6 = 10 ↔ 2 * x + 3 = 5) ∧ (2 * x + 3 = 5 ↔ x = 1) ∧
    (4 * 1 + 6 : ℝ) = 10 ∧ (2 * 1 + 3 : ℝ) = 5 ∧ ¬ ∀ y : ℝ, 4 * y + 6 = 2 * y + 3 := by
  refine ⟨iff_of_mul (k := 1 / 2) (by norm_num) (by ring), ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩,
    by norm_num, by norm_num, fun h => ?_⟩
  have := h 1; norm_num at this

/-- Razlaga 3, Premisli: z množenjem z 0 iz x + 250 = 430 nastane 0 = 0, ki velja za vsak x, prvotna enačba pa
le za x = 180.
trditev: MAT-SS-1/linearne-enacbe#premisli-nic
besedilo: »Dobili bi $0 = 0$, kar velja za vsak $x$.« -/
theorem premisli_nic : (∀ x : ℝ, 0 * (x + 250) = 0 * 430) ∧ (0 : ℝ) + 250 ≠ 430 := by
  refine ⟨fun x => by ring, by norm_num⟩

/-- Razlaga 4: poljubno enačbo px + q = rx + s s prenosom členov prevedemo na px − rx = s − q in nato na obliko
ax = b z a = p − r, b = s − q.
trditev: MAT-SS-1/linearne-enacbe#postopek-oblika
besedilo: »Poenostavi in dobi obliko $ax = b$.« -/
theorem postopek_oblika (p q r s x : ℝ) : (p * x + q = r * x + s ↔ p * x - r * x = s - q) ∧
    (p * x - r * x = s - q ↔ (p - r) * x = s - q) := ⟨iff_of_sub (by ring), iff_of_sub (by ring)⟩

/-- Razlaga 4: pri a ≠ 0 je ax = b enakovredno ax/a = b/a, leva stran je x.
trditev: MAT-SS-1/linearne-enacbe#postopek-deli
besedilo: »Deli z $a$ (če $a \ne 0$).« -/
theorem postopek_deli (a b x : ℝ) (ha : a ≠ 0) : (a * x = b ↔ a * x / a = b / a) ∧ a * x / a = x :=
  ⟨(div_left_inj₀ ha).symm, mul_div_cancel_left₀ x ha⟩
/-- Predpostavka trditve `postopek_deli` se da izpolniti (3·60 = 180). -/
example := postopek_deli 3 180 60 (by norm_num)

/-- Razlaga 5: pri a ≠ 0 ima ax = b natanko eno rešitev, in to b/a.
trditev: MAT-SS-1/linearne-enacbe#resitve-ena
besedilo: »Če je $a \neq 0$: natanko ena rešitev, $x = \dfrac{b}{a}$.« -/
theorem resitve_ena (a b : ℝ) (ha : a ≠ 0) : (∃! x, a * x = b) ∧ ∀ x, (a * x = b ↔ x = b / a) :=
  ⟨⟨b / a, (ax_b a b).2.1 ha, fun y hy => ((ax_b a b).1 ha y).mp hy⟩, (ax_b a b).1 ha⟩
/-- Predpostavka trditve `resitve_ena` se da izpolniti (3x = 180). -/
example := resitve_ena 3 180 (by norm_num)

/-- Razlaga 5: pri a = 0 in b ≠ 0 je enačba 0·x = b brez rešitve (0 = 4 ne velja).
trditev: MAT-SS-1/linearne-enacbe#resitve-nobena
besedilo: »Če je $a = 0$ in $b \neq 0$: enačba $0 \cdot x = b$ **nima rešitve** (npr. $0 = 4$ ni res).« -/
theorem resitve_nobena (a b : ℝ) (ha : a = 0) (hb : b ≠ 0) :
    (∀ x, (a * x = b ↔ 0 * x = b)) ∧ (¬ ∃ x, a * x = b) ∧ (0 : ℝ) ≠ 4 :=
  ⟨fun x => by rw [ha], fun ⟨x, hx⟩ => (ax_b a b).2.2.1 ha hb x hx, by norm_num⟩
/-- Predpostavki trditve `resitve_nobena` se dasta izpolniti (0·x = 4). -/
example := resitve_nobena 0 4 rfl (by norm_num)

/-- Razlaga 5: pri a = 0 in b = 0 je množica rešitev enačbe ax = b (torej 0·x = 0) ves ℝ.
trditev: MAT-SS-1/linearne-enacbe#resitve-vse
besedilo: »Če je $a = 0$ in $b = 0$: enačba $0 \cdot x = 0$ velja za **vsako realno število**, rešitev je $\mathbb{R}$.« -/
theorem resitve_vse (a b : ℝ) (ha : a = 0) (hb : b = 0) :
    (∀ x, (a * x = b ↔ 0 * x = 0)) ∧ {x : ℝ | a * x = b} = Set.univ :=
  ⟨fun x => by rw [ha, hb], Set.eq_univ_of_forall ((ax_b a b).2.2.2 ha hb)⟩
/-- Predpostavki trditve `resitve_vse` se dasta izpolniti (0·x = 0). -/
example := resitve_vse 0 0 rfl rfl

/-- Razlaga 5, Premisli: 2x + 3 = 2x + 5 nima rešitve (leva stran je za 2 manjša, oblika 0·x = 2).
trditev: MAT-SS-1/linearne-enacbe#premisli-2x
besedilo: »To je oblika $0 \cdot x = 2$: leva stran je za vsak $x$ za $2$ manjša od desne.« -/
theorem premisli_2x (x : ℝ) : (2 * x + 3) - (2 * x + 5) = -2 ∧ 2 * x + 3 ≠ 2 * x + 5 := by
  refine ⟨by ring, fun h => ?_⟩
  linarith

/-! ## Razlaga 6: parameter -/

/-- Razlaga 6: mx + 1 = 3x + 5 ⇔ mx − 3x = 5 − 1 ⇔ (m − 3)x = 4.
trditev: MAT-SS-1/linearne-enacbe#razlaga6-oblika
besedilo: »Primer: $mx + 1 = 3x + 5$. Člene z $x$ prenesemo na levo: $mx - 3x = 5 - 1$, torej $(m-3)x = 4$.« -/
theorem razlaga6_oblika (m x : ℝ) : (m * x + 1 = 3 * x + 5 ↔ m * x - 3 * x = 5 - 1) ∧
    (m * x - 3 * x = 5 - 1 ↔ (m - 3) * x = 4) := ⟨iff_of_sub (by ring), iff_of_sub (by ring)⟩

/-- Razlaga 6: pri m = 3 je enačba mx + 1 = 3x + 5 enakovredna 0·x = 4 in nima rešitve.
trditev: MAT-SS-1/linearne-enacbe#razlaga6-m3
besedilo: »Če je $m = 3$, dobimo $0 \cdot x = 4$, kar ne velja. Enačba nima rešitve.« -/
theorem razlaga6_m3 (m : ℝ) (hm : m = 3) :
    (∀ x, (m * x + 1 = 3 * x + 5 ↔ 0 * x = 4)) ∧ ¬ ∃ x, m * x + 1 = 3 * x + 5 := by
  subst hm
  have h : ∀ x : ℝ, 3 * x + 1 = 3 * x + 5 ↔ 0 * x = 4 := fun x => iff_of_sub (by ring)
  exact ⟨h, fun ⟨x, hx⟩ => by linarith⟩
/-- Predpostavka trditve `razlaga6_m3` se da izpolniti. -/
example := razlaga6_m3 3 rfl

/-- Razlaga 6: mx + 1 = 3x + 5 ⇔ mx − 3x = 5 − 1 ⇔ (m − 3)x = 4; pri m ≠ 3 je rešitev x = 4/(m − 3), pri m = 3
rešitve ni.
trditev: MAT-SS-1/linearne-enacbe#razlaga6
besedilo: »Če je $m \neq 3$, delimo z $m - 3$: $x = \dfrac{4}{m-3}$.« -/
theorem razlaga6 (m x : ℝ) : (m * x + 1 = 3 * x + 5 ↔ (m - 3) * x = 4) ∧
    (m ≠ 3 → (m * x + 1 = 3 * x + 5 ↔ x = 4 / (m - 3))) ∧ (m = 3 → m * x + 1 ≠ 3 * x + 5) := by
  have h1 : m * x + 1 = 3 * x + 5 ↔ (m - 3) * x = 4 := by
    calc m * x + 1 = 3 * x + 5 ↔ m * x - 3 * x = 5 - 1 := iff_of_sub (by ring)
      _ ↔ (m - 3) * x = 4 := iff_of_sub (by ring)
  refine ⟨h1, fun hm => ?_, fun hm => ?_⟩
  · rw [h1]; exact (ax_b (m - 3) 4).1 (sub_ne_zero.mpr hm) x
  · rw [Ne, h1, hm]; norm_num
/-- Predpostavke trditve `razlaga6` se dajo izpolniti (m = 5, x = 2; m = 3). -/
example : (5 * (2 : ℝ) + 1 = 3 * 2 + 5 ↔ (2 : ℝ) = 4 / (5 - 3)) ∧ (3 : ℝ) * 2 + 1 ≠ 3 * 2 + 5 :=
  ⟨(razlaga6 5 2).2.1 (by norm_num), (razlaga6 3 2).2.2 rfl⟩

/-! ## Rešeni primeri -/

/-- Primer 1, uporabljeno pravilo: px + q = rx + s je enakovredno (p − r)x = s − q (oblika ax = b); če je
a = p − r ≠ 0, je rešitev natanko x = b/a = (s − q)/(p − r).
trditev: MAT-SS-1/linearne-enacbe#formula1
besedilo: »Ekvivalentne preoblike do oblike $ax = b$, nato $x = \dfrac{b}{a}$ za $a \ne 0$« -/
theorem formula1 (p q r s : ℝ) (ha : p - r ≠ 0) (x : ℝ) :
    (p * x + q = r * x + s ↔ (p - r) * x = s - q) ∧ ((p - r) * x = s - q ↔ x = (s - q) / (p - r)) :=
  ⟨iff_of_sub (by ring), (ax_b _ _).1 ha x⟩
/-- Predpostavka trditve `formula1` se da izpolniti (3x − 1 = 2x + 7). -/
example := formula1 3 (-1) 2 7 (by norm_num) 8

/-- Primer 1, 1. korak: vsak člen v oklepaju pomnožimo s 3, enačba ostane enakovredna.
trditev: MAT-SS-1/linearne-enacbe#primer1-k1
besedilo: »Odpremo oklepaj. Vsak člen v oklepaju pomnožimo s $3$: $3x - 6 + 5 = 2x + 7$.« -/
theorem primer1_k1 (x : ℝ) : 3 * (x - 2) = 3 * x - 6 ∧
    (3 * (x - 2) + 5 = 2 * x + 7 ↔ 3 * x - 6 + 5 = 2 * x + 7) := ⟨by ring, iff_of_sub (by ring)⟩

/-- Primer 1, 2. korak: leva stran 3x − 6 + 5 je 3x − 1.
trditev: MAT-SS-1/linearne-enacbe#primer1-k2
besedilo: »Poenostavimo levo stran: $3x - 1 = 2x + 7$.« -/
theorem primer1_k2 (x : ℝ) : 3 * x - 6 + 5 = 3 * x - 1 ∧
    (3 * x - 6 + 5 = 2 * x + 7 ↔ 3 * x - 1 = 2 * x + 7) := ⟨by ring, iff_of_sub (by ring)⟩

/-- Primer 1, 3. korak: na obeh straneh odštejemo 2x in prištejemo 1.
trditev: MAT-SS-1/linearne-enacbe#primer1-k3
besedilo: »Člene z $x$ prenesemo na levo, števila na desno. Odštejemo $2x$ in prištejemo $1$: $3x - 2x = 7 + 1$.« -/
theorem primer1_k3 (x : ℝ) : 3 * x - 1 - 2 * x + 1 = 3 * x - 2 * x ∧ 2 * x + 7 - 2 * x + 1 = 7 + 1 ∧
    (3 * x - 1 = 2 * x + 7 ↔ 3 * x - 2 * x = 7 + 1) := ⟨by ring, by ring, iff_of_sub (by ring)⟩

/-- Primer 1, 4. korak: 3x − 2x = 7 + 1 ⇔ x = 8.
trditev: MAT-SS-1/linearne-enacbe#primer1-k4
besedilo: »Poenostavimo: $x = 8$.« -/
theorem primer1_k4 (x : ℝ) : 3 * x - 2 * x = 7 + 1 ↔ x = 8 := iff_of_sub (by ring)

/-- Primer 1: 3(x − 2) + 5 = 2x + 7 ⇔ 3x − 6 + 5 = 2x + 7 ⇔ 3x − 1 = 2x + 7 ⇔ 3x − 2x = 7 + 1 ⇔ x = 8.
trditev: MAT-SS-1/linearne-enacbe#primer1
besedilo: »Odgovor: rešitev enačbe je $x = 8$.« -/
theorem primer1 (x : ℝ) : 3 * (x - 2) + 5 = 2 * x + 7 ↔ x = 8 := by
  calc 3 * (x - 2) + 5 = 2 * x + 7 ↔ 3 * x - 6 + 5 = 2 * x + 7 := iff_of_sub (by ring)
    _ ↔ 3 * x - 1 = 2 * x + 7 := iff_of_sub (by ring)
    _ ↔ 3 * x - 2 * x = 7 + 1 := iff_of_sub (by ring)
    _ ↔ x = 8 := iff_of_sub (by ring)

/-- Primer 1, preizkus: 3·(8 − 2) + 5 = 18 + 5 = 23 in 2·8 + 7 = 23.
trditev: MAT-SS-1/linearne-enacbe#primer1-preizkus
besedilo: »Leva stran: $3 \cdot (8-2) + 5 = 18 + 5 = 23$. Desna stran: $2 \cdot 8 + 7 = 23$.« -/
theorem primer1_preizkus : (3 * (8 - 2) + 5 : ℝ) = 18 + 5 ∧ (18 + 5 : ℝ) = 23 ∧ (2 * 8 + 7 : ℝ) = 23 := by
  norm_num

/-- Primer 2, 1. korak: najmanjši skupni imenovalec 2 in 3 je 6; vsak člen (tudi 1) pomnožimo s 6.
trditev: MAT-SS-1/linearne-enacbe#primer2-k1
besedilo: »$$6 \cdot \frac{x+1}{2} - 6 \cdot \frac{2x-1}{3} = 6 \cdot 1.$$« -/
theorem primer2_k1 (x : ℝ) : Nat.lcm 2 3 = 6 ∧ ((x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔
    6 * ((x + 1) / 2) - 6 * ((2 * x - 1) / 3) = 6 * 1) := ⟨rfl, iff_of_mul (k := 6) (by norm_num) (by ring)⟩

/-- Primer 2, 2. korak: 6·(x + 1)/2 = 3(x + 1), 6·(2x − 1)/3 = 2(2x − 1); enačba brez ulomkov.
trditev: MAT-SS-1/linearne-enacbe#primer2-k2
besedilo: »Krajšamo: $3(x+1) - 2(2x-1) = 6$« -/
theorem primer2_k2 (x : ℝ) : 6 * ((x + 1) / 2) = 3 * (x + 1) ∧ 6 * ((2 * x - 1) / 3) = 2 * (2 * x - 1) ∧
    (6 * ((x + 1) / 2) - 6 * ((2 * x - 1) / 3) = 6 * 1 ↔ 3 * (x + 1) - 2 * (2 * x - 1) = 6) :=
  ⟨by ring, by ring, iff_of_sub (by ring)⟩

/-- Primer 2, 3. korak: drugi oklepaj množimo z −2: −2(2x − 1) = −4x + 2.
trditev: MAT-SS-1/linearne-enacbe#primer2-k3
besedilo: »Odpremo oklepaje. Pozor: pred drugim oklepajem je minus, zato ga množimo z $-2$: $3x + 3 - 4x + 2 = 6$.« -/
theorem primer2_k3 (x : ℝ) : -2 * (2 * x - 1) = -4 * x + 2 ∧
    (3 * (x + 1) - 2 * (2 * x - 1) = 6 ↔ 3 * x + 3 - 4 * x + 2 = 6) := ⟨by ring, iff_of_sub (by ring)⟩

/-- Primer 2, 4. korak: leva stran 3x + 3 − 4x + 2 je −x + 5.
trditev: MAT-SS-1/linearne-enacbe#primer2-k4
besedilo: »Poenostavimo: $-x + 5 = 6$.« -/
theorem primer2_k4 (x : ℝ) : 3 * x + 3 - 4 * x + 2 = -x + 5 ∧
    (3 * x + 3 - 4 * x + 2 = 6 ↔ -x + 5 = 6) := ⟨by ring, iff_of_sub (by ring)⟩

/-- Primer 2, 5. korak: odštejemo 5 (−x = 1) in pomnožimo z −1 (x = −1).
trditev: MAT-SS-1/linearne-enacbe#primer2-k5
besedilo: »Odštejemo $5$: $-x = 1$. Pomnožimo z $-1$: $x = -1$.« -/
theorem primer2_k5 (x : ℝ) : (-x + 5 = 6 ↔ -x = 1) ∧ (-x = 1 ↔ x = -1) :=
  ⟨iff_of_sub (by ring), iff_of_mul (k := -1) (by norm_num) (by ring)⟩

/-- Primer 2: (x + 1)/2 − (2x − 1)/3 = 1 ⇔ 6·(x + 1)/2 − 6·(2x − 1)/3 = 6·1 ⇔ 3(x + 1) − 2(2x − 1) = 6
⇔ 3x + 3 − 4x + 2 = 6 ⇔ −x + 5 = 6 ⇔ −x = 1 ⇔ x = −1.
trditev: MAT-SS-1/linearne-enacbe#primer2
besedilo: »Odgovor: rešitev enačbe je $x = -1$.« -/
theorem primer2 (x : ℝ) : (x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔ x = -1 := by
  calc (x + 1) / 2 - (2 * x - 1) / 3 = 1 ↔ 6 * ((x + 1) / 2) - 6 * ((2 * x - 1) / 3) = 6 * 1 :=
        iff_of_mul (k := 6) (by norm_num) (by ring)
    _ ↔ 3 * (x + 1) - 2 * (2 * x - 1) = 6 := iff_of_sub (by ring)
    _ ↔ 3 * x + 3 - 4 * x + 2 = 6 := iff_of_sub (by ring)
    _ ↔ -x + 5 = 6 := iff_of_sub (by ring)
    _ ↔ -x = 1 := iff_of_sub (by ring)
    _ ↔ x = -1 := iff_of_mul (k := -1) (by norm_num) (by ring)

/-- Primer 2, preizkus: (−1 + 1)/2 − (2·(−1) − 1)/3 = 0/2 − (−3)/3 = 0 + 1 = 1.
trditev: MAT-SS-1/linearne-enacbe#primer2-preizkus
besedilo: »$\dfrac{-1+1}{2} - \dfrac{2\cdot(-1)-1}{3} = \dfrac{0}{2} - \dfrac{-3}{3} = 0 + 1 = 1$« -/
theorem primer2_preizkus : ((-1 + 1) / 2 - (2 * (-1) - 1) / 3 : ℝ) = 0 / 2 - (-3) / 3 ∧
    (0 / 2 - (-3) / 3 : ℝ) = 0 + 1 ∧ (0 + 1 : ℝ) = 1 := by norm_num

/-- Primer 3, pravilo: za a − 1 ≠ 0 je rešitev (a − 1)x = b natanko x = b/(a − 1).
trditev: MAT-SS-1/linearne-enacbe#formula3
besedilo: »$(a-1)x = b$: za $a - 1 \ne 0$ je $x = \dfrac{b}{a-1}$« -/
theorem formula3 (a b x : ℝ) (ha : a - 1 ≠ 0) : (a - 1) * x = b ↔ x = b / (a - 1) := (ax_b (a - 1) b).1 ha x
/-- Predpostavka trditve `formula3` se da izpolniti (a = 3, b = 4, x = 2). -/
example := formula3 3 4 2 (by norm_num)

/-- Primer 3, 1. korak: ax + 3 = x + a + 2 ⇔ ax − x = a + 2 − 3.
trditev: MAT-SS-1/linearne-enacbe#primer3-k1
besedilo: »Člene z $x$ prenesemo na levo, ostalo na desno: $ax - x = a + 2 - 3$.« -/
theorem primer3_k1 (a x : ℝ) : a * x + 3 = x + a + 2 ↔ a * x - x = a + 2 - 3 := iff_of_sub (by ring)

/-- Primer 3, 2. korak: ax − x = (a − 1)x, a + 2 − 3 = a − 1.
trditev: MAT-SS-1/linearne-enacbe#primer3-k2
besedilo: »Na levi izpostavimo $x$, na desni poenostavimo: $(a-1)x = a - 1$.« -/
theorem primer3_k2 (a x : ℝ) : a * x - x = (a - 1) * x ∧ a + 2 - 3 = a - 1 ∧
    (a * x - x = a + 2 - 3 ↔ (a - 1) * x = a - 1) := ⟨by ring, by ring, iff_of_sub (by ring)⟩

/-- Primer 3, 4. korak: pri a ≠ 1 je (a − 1)x = a − 1 ⇔ x = (a − 1)/(a − 1), kar je 1.
trditev: MAT-SS-1/linearne-enacbe#primer3-k4
besedilo: »**Primer $a \neq 1$:** delimo z $a - 1$ in dobimo $x = \dfrac{a-1}{a-1} = 1$.« -/
theorem primer3_k4 (a x : ℝ) (ha : a ≠ 1) : ((a - 1) * x = a - 1 ↔ x = (a - 1) / (a - 1)) ∧
    (a - 1) / (a - 1) = 1 :=
  ⟨(ax_b (a - 1) (a - 1)).1 (sub_ne_zero.mpr ha) x, div_self (sub_ne_zero.mpr ha)⟩
/-- Predpostavka trditve `primer3_k4` se da izpolniti (a = 2). -/
example := primer3_k4 2 1 (by norm_num)

/-- Primer 3, 5. korak: pri a = 1 je enačba enakovredna 0·x = 0, množica rešitev je ℝ.
trditev: MAT-SS-1/linearne-enacbe#primer3-k5
besedilo: »**Primer $a = 1$:** enačba postane $0 \cdot x = 0$, kar velja za vsak $x$. Rešitev je vsako realno število.« -/
theorem primer3_k5 (a : ℝ) (ha : a = 1) : (∀ x, (a * x + 3 = x + a + 2 ↔ 0 * x = 0)) ∧
    {x : ℝ | a * x + 3 = x + a + 2} = Set.univ := by
  subst ha
  exact ⟨fun x => iff_of_sub (by ring), Set.eq_univ_of_forall fun x => by simp only [Set.mem_ofPred_eq]; ring⟩
/-- Predpostavka trditve `primer3_k5` se da izpolniti. -/
example := primer3_k5 1 rfl

/-- Primer 3: ax + 3 = x + a + 2 ⇔ ax − x = a + 2 − 3 ⇔ (a − 1)x = a − 1; za a ≠ 1 je rešitev natanko x = 1
(= (a − 1)/(a − 1)), za a = 1 je rešitev vsak x.
trditev: MAT-SS-1/linearne-enacbe#primer3
besedilo: »za $a \neq 1$ je $x = 1$, za $a = 1$ je rešitev vsako realno število.« -/
theorem primer3 (a x : ℝ) : (a * x + 3 = x + a + 2 ↔ (a - 1) * x = a - 1) ∧
    (a ≠ 1 → (a - 1) / (a - 1) = 1 ∧ (a * x + 3 = x + a + 2 ↔ x = 1)) ∧ (a = 1 → a * x + 3 = x + a + 2) := by
  have h1 : a * x + 3 = x + a + 2 ↔ (a - 1) * x = a - 1 := by
    calc a * x + 3 = x + a + 2 ↔ a * x - x = a + 2 - 3 := iff_of_sub (by ring)
      _ ↔ (a - 1) * x = a - 1 := iff_of_sub (by ring)
  refine ⟨h1, fun ha => ?_, fun ha => by rw [ha]; ring⟩
  have ha' : a - 1 ≠ 0 := sub_ne_zero.mpr ha
  refine ⟨div_self ha', ?_⟩
  rw [h1, (ax_b (a - 1) (a - 1)).1 ha' x, div_self ha']
/-- Predpostavke trditve `primer3` se dajo izpolniti (a = 2 in a = 1). -/
example : (2 * (1 : ℝ) + 3 = 1 + 2 + 2 ↔ (1 : ℝ) = 1) ∧ (1 : ℝ) * 7 + 3 = 7 + 1 + 2 :=
  ⟨((primer3 2 1).2.1 (by norm_num)).2, (primer3 1 7).2.2 rfl⟩

/-- Primer 3, preizkus: za a = 2 je 2x + 3 = x + 4 ⇔ x = 1; za a = 1 velja x + 3 = x + 3 za vsak x.
trditev: MAT-SS-1/linearne-enacbe#primer3-preizkus
besedilo: »Za $a = 2$: $2x + 3 = x + 4$ da $x = 1$. ✓ Za $a = 1$: $x + 3 = x + 3$ res velja za vsak $x$.« -/
theorem primer3_preizkus : (∀ x : ℝ, 2 * x + 3 = x + 4 ↔ x = 1) ∧ ∀ x : ℝ, x + 3 = x + 3 :=
  ⟨fun x => iff_of_sub (by ring), fun _ => rfl⟩

/-- Primer 4: ostanek = vse − porabljeno: x − (x/3 + x/2) = 150 ⇔ x − x/3 − x/2 = 150; s skupnim imenovalcem 6
nastane enačba brez ulomkov.
trditev: MAT-SS-1/linearne-enacbe#primer4-ostanek
besedilo: »Ostanek = vse − porabljeno: $x - \dfrac{x}{3} - \dfrac{x}{2} = 150$; ulomke odpravimo s skupnim imenovalcem $6$.« -/
theorem primer4_ostanek (x : ℝ) : (x - (x / 3 + x / 2) = 150 ↔ x - x / 3 - x / 2 = 150) ∧ Nat.lcm 3 2 = 6 ∧
    (x - x / 3 - x / 2 = 150 ↔ 6 * x - 6 * (x / 3) - 6 * (x / 2) = 6 * 150) :=
  ⟨iff_of_sub (by ring), rfl, iff_of_mul (k := 6) (by norm_num) (by ring)⟩

/-- Primer 4, 2. korak: če porabimo tretjino in polovico količine x in ostane 150, je x − x/3 − x/2 = 150.
trditev: MAT-SS-1/linearne-enacbe#primer4-enacba
besedilo: »Enačba: $x - \dfrac{x}{3} - \dfrac{x}{2} = 150$, ker od celote odštejemo oba porabljena dela.« -/
theorem primer4_enacba (x palacinke puding ostane : ℝ) (h1 : palacinke = 1 / 3 * x) (h2 : puding = 1 / 2 * x)
    (h3 : palacinke + puding + ostane = x) : ostane = 150 ↔ x - x / 3 - x / 2 = 150 := by
  subst h1 h2; constructor <;> intro h <;> linarith
/-- Predpostavke trditve `primer4_enacba` se dajo izpolniti (900 = 300 + 450 + 150). -/
example := primer4_enacba 900 300 450 150 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 3. korak: vsak člen krat 6: 6x − 2x − 3x = 900 (150·6 = 900).
trditev: MAT-SS-1/linearne-enacbe#primer4-k3
besedilo: »Pomnožimo vsak člen s $6$, tudi $150$ na desni: $6x - 2x - 3x = 900$.« -/
theorem primer4_k3 (x : ℝ) : (150 * 6 : ℝ) = 900 ∧
    (x - x / 3 - x / 2 = 150 ↔ 6 * x - 2 * x - 3 * x = 900) :=
  ⟨by norm_num, iff_of_mul (k := 6) (by norm_num) (by ring)⟩

/-- Primer 4: x − x/3 − x/2 = 150 ⇔ 6x − 2x − 3x = 900 ⇔ x = 900; preizkus 900 − 300 − 450 = 150.
trditev: MAT-SS-1/linearne-enacbe#primer4
besedilo: »$6x - 2x - 3x = x$, torej $x = 900\,\text{ml}$. Preizkus: $900 - 300 - 450 = 150$.« -/
theorem primer4 (x : ℝ) : (x - x / 3 - x / 2 = 150 ↔ x = 900) ∧ (6 * x - 2 * x - 3 * x = x) ∧
    (900 - 900 / 3 - 900 / 2 : ℝ) = 900 - 300 - 450 ∧ (900 - 300 - 450 : ℝ) = 150 := by
  refine ⟨?_, by ring, by norm_num, by norm_num⟩
  calc x - x / 3 - x / 2 = 150 ↔ 6 * x - 2 * x - 3 * x = 900 := iff_of_mul (k := 6) (by norm_num) (by ring)
    _ ↔ x = 900 := iff_of_sub (by ring)

/-! ## Pogoste napake -/

/-- Pogoste napake 1, Ponovitev: −(2x − 1) = −2x + 1, nikoli −2x − 1; 6·(−(2x − 1)/3) = −2(2x − 1).
trditev: MAT-SS-1/linearne-enacbe#napaka-predznak
besedilo: »Popravek: $-(2x-1) = -2x + 1$.« -/
theorem napaka_predznak (x : ℝ) : -(2 * x - 1) = -2 * x + 1 ∧ -(2 * x - 1) ≠ -2 * x - 1 ∧
    6 * (-((2 * x - 1) / 3)) = -2 * (2 * x - 1) := by
  refine ⟨by ring, fun h => ?_, by ring⟩
  linarith

/-- Pogoste napake 2: 3x + 2x = 5 ni enakovredna enačbi x/2 + x/3 = 5 (njena rešitev 1 ni rešitev prvotne), če
s 6 pomnožimo vsak člen, pa dobimo enakovredno 3x + 2x = 30.
trditev: MAT-SS-1/linearne-enacbe#napaka-ulomki-popravek
besedilo: »»Pri $\dfrac{x}{2} + \dfrac{x}{3} = 5$ množim s $6$ samo ulomka: $3x + 2x = 5$.« Napačno: tehtnica ostane v ravnovesju le, če pomnožiš *vsak* člen. Popravek: $3x + 2x = 30$.« -/
theorem napaka_ulomki_popravek : (¬ ∀ x : ℝ, (x / 2 + x / 3 = 5 ↔ 3 * x + 2 * x = 5)) ∧
    ∀ x : ℝ, (x / 2 + x / 3 = 5 ↔ 3 * x + 2 * x = 30) := by
  refine ⟨fun h => ?_, fun x => iff_of_mul (k := 6) (by norm_num) (by ring)⟩
  have := (h 1).mpr (by norm_num); norm_num at this

/-- Pogoste napake 3: iz 5x − 7 = 3x + 9 ne sledi 2x = 9 − 7 (x = 8 je rešitev prve, druge ne); prištejemo 7 in
dobimo 2x = 9 + 7 = 16.
trditev: MAT-SS-1/linearne-enacbe#napaka-prenos-popravek
besedilo: »»Iz $5x - 7 = 3x + 9$ sledi $2x = 9 - 7$.« Napačno: $-7$ odstranimo tako, da na obeh straneh prištejemo $7$. Popravek: $2x = 9 + 7 = 16$.« -/
theorem napaka_prenos_popravek : (¬ ∀ x : ℝ, 5 * x - 7 = 3 * x + 9 → 2 * x = 9 - 7) ∧
    (∀ x : ℝ, 5 * x - 7 + 7 = 5 * x) ∧ (∀ x : ℝ, (5 * x - 7 = 3 * x + 9 ↔ 2 * x = 9 + 7)) ∧
    (9 + 7 : ℝ) = 16 := by
  refine ⟨fun h => ?_, fun x => by ring, fun x => iff_of_sub (by ring), by norm_num⟩
  have := h 8 (by norm_num); norm_num at this

/-- Pogoste napake 2 in Preveri se 3: x/2 + x/3 = 5 ⇔ 3x + 2x = 30 ⇔ 5x = 30 ⇔ x = 6; napačna 1 (iz 3x + 2x = 5)
in 30 nista rešitvi.
trditev: MAT-SS-1/linearne-enacbe#napaka-ulomki
besedilo: »Pomnožimo s $6$: $3x + 2x = 30$, torej $5x = 30$ in $x = 6$.« -/
theorem napaka_ulomki (x : ℝ) : (x / 2 + x / 3 = 5 ↔ 3 * x + 2 * x = 30) ∧ (3 * x + 2 * x = 30 ↔ 5 * x = 30) ∧
    (5 * x = 30 ↔ x = 6) ∧ (1 : ℝ) / 2 + 1 / 3 ≠ 5 ∧ (30 : ℝ) / 2 + 30 / 3 ≠ 5 := by
  refine ⟨iff_of_mul (k := 6) (by norm_num) (by ring), iff_of_sub (by ring), ?_, by norm_num, by norm_num⟩
  calc 5 * x = 30 ↔ x = 30 / 5 := (ax_b 5 30).1 (by norm_num) x
    _ ↔ x = 6 := by norm_num

/-- Pogoste napake 3, Ponovitev, Preveri se 2: 5x − 7 = 3x + 9 ⇔ 5x − 3x = 9 + 7 ⇔ 2x = 16 ⇔ x = 8; napačna 1 in
−8 nista rešitvi.
trditev: MAT-SS-1/linearne-enacbe#napaka-prenos
besedilo: »Člene z $x$ zberemo na levi: $5x - 3x = 9 + 7$, torej $2x = 16$ in $x = 8$.« -/
theorem napaka_prenos (x : ℝ) : (5 * x - 7 = 3 * x + 9 ↔ x = 8) ∧ (5 * 1 - 7 : ℝ) ≠ 3 * 1 + 9 ∧
    (5 * (-8) - 7 : ℝ) ≠ 3 * (-8) + 9 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc 5 * x - 7 = 3 * x + 9 ↔ 5 * x - 3 * x = 9 + 7 := iff_of_sub (by ring)
    _ ↔ 2 * x = 16 := iff_of_sub (by ring)
    _ ↔ x = 8 := by constructor <;> intro h <;> linarith

/-- Pogoste napake 4, Preveri se 6, Bolj natančno: pri (a − 1)x = a − 1 in a = 1 velja vsak x, zato »vedno x = 1«
ni pravilno (pri a = 1 je rešitev tudi x = 5).
trditev: MAT-SS-1/linearne-enacbe#napaka-parameter
besedilo: »Popravek: primer $a = 1$ reši posebej; tam velja vsak $x$.« -/
theorem napaka_parameter : (∀ x : ℝ, ((1 : ℝ) - 1) * x = 1 - 1) ∧ ((1 : ℝ) - 1) * 5 = 1 - 1 ∧ (5 : ℝ) ≠ 1 := by
  refine ⟨fun x => by ring, by ring, by norm_num⟩

/-- Pogoste napake 5: 0·x = 6 nima rešitve, zato tudi x = 0 ni rešitev.
trditev: MAT-SS-1/linearne-enacbe#napaka-nic
besedilo: »Napačno: $0 \cdot x$ je vedno $0$, nikoli $6$.« -/
theorem napaka_nic : (∀ x : ℝ, 0 * x ≠ 6) ∧ (0 : ℝ) * 0 ≠ 6 :=
  ⟨(ax_b 0 6).2.2.1 rfl (by norm_num), by norm_num⟩

/-! ## Povzetek in Ponovitev -/

/-- Izraz ene linearne enačbe: število, neznanka, vsota, razlika, večkratnik oklepaja, oklepaj deljen s številom. -/
inductive Izraz
  | st (c : ℝ)
  | x
  | vsota (a b : Izraz)
  | razlika (a b : Izraz)
  | krat (c : ℝ) (a : Izraz)
  | ulomek (a : Izraz) (c : ℝ)

/-- Vrednost izraza pri danem x. -/
noncomputable def Izraz.vr : Izraz → ℝ → ℝ
  | .st c, _ => c
  | .x, t => t
  | .vsota a b, t => a.vr t + b.vr t
  | .razlika a b, t => a.vr t - b.vr t
  | .krat c a, t => c * a.vr t
  | .ulomek a c, t => a.vr t / c

/-- Vsak tak izraz se poenostavi v px + q.
pomozno -/
theorem izraz_oblika (e : Izraz) : ∃ p q, ∀ t, e.vr t = p * t + q := by
  induction e with
  | st c => exact ⟨0, c, fun t => by simp [Izraz.vr]⟩
  | x => exact ⟨1, 0, fun t => by simp [Izraz.vr]⟩
  | vsota a b ha hb =>
    obtain ⟨p, q, h⟩ := ha; obtain ⟨r, s, k⟩ := hb
    exact ⟨p + r, q + s, fun t => by simp only [Izraz.vr, h, k]; ring⟩
  | razlika a b ha hb =>
    obtain ⟨p, q, h⟩ := ha; obtain ⟨r, s, k⟩ := hb
    exact ⟨p - r, q - s, fun t => by simp only [Izraz.vr, h, k]; ring⟩
  | krat c a ha =>
    obtain ⟨p, q, h⟩ := ha
    exact ⟨c * p, c * q, fun t => by simp only [Izraz.vr, h]; ring⟩
  | ulomek a c ha =>
    obtain ⟨p, q, h⟩ := ha
    exact ⟨p / c, q / c, fun t => by simp only [Izraz.vr, h]; ring⟩

/-- Povzetek: enačba dveh izrazov z neznanko le v prvi potenci (števila, x, vsote, razlike, večkratniki oklepajev,
ulomki s številom v imenovalcu) je enakovredna enačbi ax = b: razlika strani je ax − b pri vsakem x.
trditev: MAT-SS-1/linearne-enacbe#prevedba
besedilo: »**Linearno enačbo** z ekvivalentnimi preoblikami prevedemo na $ax = b$.« -/
theorem prevedba (L D : Izraz) : ∃ a b, (∀ x, L.vr x - D.vr x = a * x - b) ∧
    ∀ x, (L.vr x = D.vr x ↔ a * x = b) := by
  obtain ⟨p, q, h⟩ := izraz_oblika L; obtain ⟨r, s, k⟩ := izraz_oblika D
  have e : ∀ x, L.vr x - D.vr x = (p - r) * x - (s - q) := fun x => by rw [h, k]; ring
  exact ⟨p - r, s - q, e, fun x => iff_of_sub (e x)⟩

/-- Povzetek, preglednica: pri a ≠ 0 je množica rešitev enačbe ax = b enaka {b/a}.
trditev: MAT-SS-1/linearne-enacbe#povzetek-ena
besedilo: »| $a \neq 0$ | $x = \dfrac{b}{a}$ |« -/
theorem povzetek_ena (a b : ℝ) (ha : a ≠ 0) : {x : ℝ | a * x = b} = {b / a} := Set.ext ((ax_b a b).1 ha)
/-- Predpostavka trditve `povzetek_ena` se da izpolniti (2x = 16). -/
example := povzetek_ena 2 16 two_ne_zero

/-- Povzetek, preglednica: pri a = 0, b ≠ 0 je množica rešitev enačbe ax = b prazna.
trditev: MAT-SS-1/linearne-enacbe#povzetek-nobena
besedilo: »| $a = 0$, $b \neq 0$ | ni rešitve |« -/
theorem povzetek_nobena (a b : ℝ) (ha : a = 0) (hb : b ≠ 0) : {x : ℝ | a * x = b} = ∅ :=
  Set.eq_empty_of_forall_notMem ((ax_b a b).2.2.1 ha hb)
/-- Predpostavki trditve `povzetek_nobena` se dasta izpolniti (0·x = 6). -/
example := povzetek_nobena 0 6 rfl (by norm_num)

/-- Povzetek, preglednica: pri a = 0, b = 0 enačbo ax = b reši vsak x ∈ ℝ.
trditev: MAT-SS-1/linearne-enacbe#povzetek-vse
besedilo: »| $a = 0$, $b = 0$ | vsak $x \in \mathbb{R}$ |« -/
theorem povzetek_vse (a b : ℝ) (ha : a = 0) (hb : b = 0) (x : ℝ) : a * x = b := (ax_b a b).2.2.2 ha hb x
/-- Predpostavki trditve `povzetek_vse` se dasta izpolniti (x = 5). -/
example := povzetek_vse 0 0 rfl rfl 5

/-- Ponovitev: pri a ≠ 0 je rešitev ax = b natanko x = b/a.
trditev: MAT-SS-1/linearne-enacbe#ponovitev-ena
besedilo: »$ax = b$, $a \ne 0$: $x = \frac{b}{a}$« -/
theorem ponovitev_ena (a b x : ℝ) (ha : a ≠ 0) : a * x = b ↔ x = b / a := (ax_b a b).1 ha x
/-- Predpostavka trditve `ponovitev_ena` se da izpolniti (5x = 30, x = 6). -/
example := ponovitev_ena 5 30 6 (by norm_num)

/-- Ponovitev: pri a = 0, b ≠ 0 enačba ax = b nima rešitve.
trditev: MAT-SS-1/linearne-enacbe#ponovitev-nobena
besedilo: »$a = 0$, $b \ne 0$: ni rešitve« -/
theorem ponovitev_nobena (a b : ℝ) (ha : a = 0) (hb : b ≠ 0) : ¬ ∃ x : ℝ, a * x = b :=
  fun ⟨x, hx⟩ => (ax_b a b).2.2.1 ha hb x hx
/-- Predpostavki trditve `ponovitev_nobena` se dasta izpolniti (0·x = 4). -/
example := ponovitev_nobena 0 4 rfl (by norm_num)

/-- Ponovitev: pri a = 0, b = 0 je rešitev enačbe ax = b vsak x ∈ ℝ.
trditev: MAT-SS-1/linearne-enacbe#ponovitev-vse
besedilo: »$a = 0$, $b = 0$: rešitev je vsak $x \in \mathbb{R}$« -/
theorem ponovitev_vse (a b : ℝ) (ha : a = 0) (hb : b = 0) : ∀ x : ℝ, a * x = b := (ax_b a b).2.2.2 ha hb
/-- Predpostavki trditve `ponovitev_vse` se dasta izpolniti. -/
example := ponovitev_vse 0 0 rfl rfl

/-- Ponovitev: −(2x − 1) = −2x + 1 za vsak x.
trditev: MAT-SS-1/linearne-enacbe#ponovitev-minus
besedilo: »$-(2x - 1) = -2x + 1$« -/
theorem ponovitev_minus (x : ℝ) : -(2 * x - 1) = -2 * x + 1 := by ring

/-- Ponovitev, postopek: vsaka enačba dveh izrazov z neznanko v prvi potenci se poenostavi v ax = b; če je a ≠ 0,
z deljenjem z a dobimo natanko rešitev x = b/a.
trditev: MAT-SS-1/linearne-enacbe#ponovitev-postopek
besedilo: »Poenostavi v $ax = b$ in deli z $a$.« -/
theorem ponovitev_postopek (L D : Izraz) : ∃ a b, (∀ x, L.vr x - D.vr x = a * x - b) ∧
    (∀ x, (L.vr x = D.vr x ↔ a * x = b)) ∧ (a ≠ 0 → {x | L.vr x = D.vr x} = {b / a}) := by
  obtain ⟨a, b, h, k⟩ := prevedba L D
  exact ⟨a, b, h, k, fun ha => Set.ext fun x => (k x).trans ((ax_b a b).1 ha x)⟩

/-! ## Za maturo -/

/-- Naloga 1, 1. korak: najmanjši skupni imenovalec 4, 6, 3 je 12; vsak člen (tudi −3) pomnožimo z 12.
trditev: MAT-SS-1/linearne-enacbe#naloga1-k1
besedilo: »Skupni imenovalec števil $4$, $6$ in $3$ je $12$. Z $12$ pomnožimo vsak člen, tudi $-3$: $3(x - 3) - 2(2x + 1) = 4x - 36$.« -/
theorem naloga1_k1 (x : ℝ) : Nat.lcm (Nat.lcm 4 6) 3 = 12 ∧ (12 * (-3) : ℝ) = -36 ∧
    ((x - 3) / 4 - (2 * x + 1) / 6 = x / 3 - 3 ↔ 3 * (x - 3) - 2 * (2 * x + 1) = 4 * x - 36) :=
  ⟨rfl, by norm_num, iff_of_mul (k := 12) (by norm_num) (by ring)⟩

/-- Naloga 1, 2. korak: −2(2x + 1) = −4x − 2; 3x − 9 − 4x − 2 = 4x − 36 ⇔ −x − 11 = 4x − 36.
trditev: MAT-SS-1/linearne-enacbe#naloga1-k2
besedilo: »Odpremo oklepaje; minus pred drugim oklepajem spremeni predznak obema členoma: $3x - 9 - 4x - 2 = 4x - 36$, torej $-x - 11 = 4x - 36$.« -/
theorem naloga1_k2 (x : ℝ) : -2 * (2 * x + 1) = -4 * x - 2 ∧
    (3 * (x - 3) - 2 * (2 * x + 1) = 4 * x - 36 ↔ 3 * x - 9 - 4 * x - 2 = 4 * x - 36) ∧
    (3 * x - 9 - 4 * x - 2 = 4 * x - 36 ↔ -x - 11 = 4 * x - 36) :=
  ⟨by ring, iff_of_sub (by ring), iff_of_sub (by ring)⟩

/-- Naloga 1: (x − 3)/4 − (2x + 1)/6 = x/3 − 3 ⇔ 3(x − 3) − 2(2x + 1) = 4x − 36 ⇔ 3x − 9 − 4x − 2 = 4x − 36
⇔ −x − 11 = 4x − 36 ⇔ −5x = −25 ⇔ x = 5.
trditev: MAT-SS-1/linearne-enacbe#naloga1
besedilo: »Uredimo: $-5x = -25$, zato je $x = 5$.« -/
theorem naloga1 (x : ℝ) : (x - 3) / 4 - (2 * x + 1) / 6 = x / 3 - 3 ↔ x = 5 := by
  calc (x - 3) / 4 - (2 * x + 1) / 6 = x / 3 - 3 ↔ 3 * (x - 3) - 2 * (2 * x + 1) = 4 * x - 36 :=
        iff_of_mul (k := 12) (by norm_num) (by ring)
    _ ↔ 3 * x - 9 - 4 * x - 2 = 4 * x - 36 := iff_of_sub (by ring)
    _ ↔ -x - 11 = 4 * x - 36 := iff_of_sub (by ring)
    _ ↔ -5 * x = -25 := iff_of_sub (by ring)
    _ ↔ x = 5 := iff_of_mul (k := -1 / 5) (by norm_num) (by ring)

/-- Naloga 1, preizkus: 2/4 − 11/6 = 3/6 − 11/6 = −4/3 in 5/3 − 3 = −4/3.
trditev: MAT-SS-1/linearne-enacbe#naloga1-preizkus
besedilo: »leva stran je $\dfrac{2}{4} - \dfrac{11}{6} = \dfrac{3}{6} - \dfrac{11}{6} = -\dfrac{4}{3}$, desna stran $\dfrac{5}{3} - 3 = -\dfrac{4}{3}$« -/
theorem naloga1_preizkus : ((5 - 3) / 4 - (2 * 5 + 1) / 6 : ℝ) = 2 / 4 - 11 / 6 ∧
    (2 / 4 - 11 / 6 : ℝ) = 3 / 6 - 11 / 6 ∧ (3 / 6 - 11 / 6 : ℝ) = -4 / 3 ∧ (5 / 3 - 3 : ℝ) = -4 / 3 := by
  norm_num

/-- Naloga 1, odgovor: množica rešitev enačbe (x − 3)/4 − (2x + 1)/6 = x/3 − 3 je {5}.
trditev: MAT-SS-1/linearne-enacbe#naloga1-odgovor
besedilo: »Odgovor: $x = 5$.«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem naloga1_odgovor : {x : ℝ | (x - 3) / 4 - (2 * x + 1) / 6 = x / 3 - 3} = {5} := Set.ext naloga1

/-- Naloga 2 a), enačba: naročnina in vsota cen posameznih minut sta pri A in B enaki natanko tedaj, ko je
8,40 + 0,035x = 5,20 + 0,06x (x = število minut).
trditev: MAT-SS-1/linearne-enacbe#naloga2a-enacba
besedilo: »a) Enačba: $8{,}40 + 0{,}035x = 5{,}20 + 0{,}06x$.« -/
theorem naloga2a_enacba (x : ℕ) :
    ((8.40 : ℝ) + ∑ _i ∈ Finset.range x, (0.035 : ℝ) = 5.20 + ∑ _i ∈ Finset.range x, (0.06 : ℝ)) ↔
      (8.40 : ℝ) + 0.035 * x = 5.20 + 0.06 * x := by
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm]

/-- Naloga 2 a), reševanje: 8,40 − 5,20 = 0,06x − 0,035x ⇔ 3,20 = 0,025x ⇔ x = 3,20/0,025 = 3200/25 = 128.
trditev: MAT-SS-1/linearne-enacbe#naloga2a-koraki
besedilo: »a) Uredimo: $8{,}40 - 5{,}20 = 0{,}06x - 0{,}035x$, torej $3{,}20 = 0{,}025x$ in $x = \dfrac{3{,}20}{0{,}025} = \dfrac{3200}{25} = 128$.« -/
theorem naloga2a_koraki (x : ℝ) :
    (8.40 + 0.035 * x = 5.20 + 0.06 * x ↔ 8.40 - 5.20 = 0.06 * x - 0.035 * x) ∧
    (8.40 - 5.20 = 0.06 * x - 0.035 * x ↔ 3.20 = 0.025 * x) ∧ (3.20 = 0.025 * x ↔ x = 3.20 / 0.025) ∧
    (3.20 / 0.025 : ℝ) = 3200 / 25 ∧ (3200 / 25 : ℝ) = 128 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num⟩ <;>
    · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Naloga 2 a): 8,40 + 0,035x = 5,20 + 0,06x ⇔ 8,40 − 5,20 = 0,06x − 0,035x ⇔ 3,20 = 0,025x ⇔ x = 128
(3,20/0,025 = 3200/25 = 128).
trditev: MAT-SS-1/linearne-enacbe#naloga2a
besedilo: »računa sta enaka pri $128$ minutah klicev« -/
theorem naloga2a (x : ℝ) : (8.40 + 0.035 * x = 5.20 + 0.06 * x ↔ 3.20 = 0.025 * x) ∧
    (3.20 = 0.025 * x ↔ x = 128) ∧ (3.20 / 0.025 : ℝ) = 3200 / 25 ∧ (3200 / 25 : ℝ) = 128 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Naloga 2 b): 8,40 + 0,035·128 = 8,40 + 4,48 = 12,88 € in 5,20 + 0,06·128 = 5,20 + 7,68 = 12,88 €.
trditev: MAT-SS-1/linearne-enacbe#naloga2b
besedilo: »$8{,}40 + 0{,}035 \cdot 128 = 8{,}40 + 4{,}48 = 12{,}88\,\text{€}$. Preizkus pri operaterju B: $5{,}20 + 0{,}06 \cdot 128 = 5{,}20 + 7{,}68 = 12{,}88$.« -/
theorem naloga2b : (8.40 + 0.035 * 128 : ℝ) = 8.40 + 4.48 ∧ (8.40 + 4.48 : ℝ) = 12.88 ∧
    (5.20 + 0.06 * 128 : ℝ) = 5.20 + 7.68 ∧ (5.20 + 7.68 : ℝ) = 12.88 := by norm_num

/-- Naloga 2 c), reševanje: 8,40 + 0,035x = 17,85 ⇔ 0,035x = 9,45 ⇔ x = 9,45/0,035 = 9450/35 = 270.
trditev: MAT-SS-1/linearne-enacbe#naloga2c-koraki
besedilo: »c) $8{,}40 + 0{,}035x = 17{,}85$, torej $0{,}035x = 9{,}45$ in $x = \dfrac{9{,}45}{0{,}035} = \dfrac{9450}{35} = 270$.« -/
theorem naloga2c_koraki (x : ℝ) : (8.40 + 0.035 * x = 17.85 ↔ 0.035 * x = 9.45) ∧
    (0.035 * x = 9.45 ↔ x = 9.45 / 0.035) ∧ (9.45 / 0.035 : ℝ) = 9450 / 35 ∧ (9450 / 35 : ℝ) = 270 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;>
    · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Naloga 2 c): 8,40 + 0,035x = 17,85 ⇔ 0,035x = 9,45 ⇔ x = 270 (9,45/0,035 = 9450/35 = 270).
trditev: MAT-SS-1/linearne-enacbe#naloga2c
besedilo: »v tem mesecu je bilo $270$ minut klicev« -/
theorem naloga2c (x : ℝ) : (8.40 + 0.035 * x = 17.85 ↔ 0.035 * x = 9.45) ∧ (0.035 * x = 9.45 ↔ x = 270) ∧
    (9.45 / 0.035 : ℝ) = 9450 / 35 ∧ (9450 / 35 : ℝ) = 270 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Naloga 3: enačba (mx + 2)/2 − (m + 3)/3 = (4 − x)/2 − m/3. -/
def E (m x : ℝ) : Prop := (m * x + 2) / 2 - (m + 3) / 3 = (4 - x) / 2 - m / 3

/-- Naloga 3 a): pri m = 3 je enačba (3x + 2)/2 − 2 = (4 − x)/2 − 1 ⇔ 3x + 2 − 4 = 4 − x − 2 ⇔ 4x = 4 ⇔ x = 1.
trditev: MAT-SS-1/linearne-enacbe#naloga3a
besedilo: »Pomnožimo z $2$: $3x + 2 - 4 = 4 - x - 2$, torej $4x = 4$ in $x = 1$.« -/
theorem naloga3a (x : ℝ) : (E 3 x ↔ (3 * x + 2) / 2 - 2 = (4 - x) / 2 - 1) ∧
    ((3 * x + 2) / 2 - 2 = (4 - x) / 2 - 1 ↔ x = 1) := by
  refine ⟨by unfold E; norm_num, ?_⟩
  calc (3 * x + 2) / 2 - 2 = (4 - x) / 2 - 1 ↔ 3 * x + 2 - 4 = 4 - x - 2 :=
        iff_of_mul (k := 2) (by norm_num) (by ring)
    _ ↔ 4 * x = 4 := iff_of_sub (by ring)
    _ ↔ x = 1 := by constructor <;> intro h <;> linarith

/-- Naloga 3 b), 1. del: enačbo pomnožimo s 6 in odpremo oklepaje.
trditev: MAT-SS-1/linearne-enacbe#naloga3b-k1
besedilo: »b) Pomnožimo s $6$: $3(mx + 2) - 2(m + 3) = 3(4 - x) - 2m$, torej $3mx + 6 - 2m - 6 = 12 - 3x - 2m$.« -/
theorem naloga3b_k1 (m x : ℝ) : (E m x ↔ 3 * (m * x + 2) - 2 * (m + 3) = 3 * (4 - x) - 2 * m) ∧
    (3 * (m * x + 2) - 2 * (m + 3) = 3 * (4 - x) - 2 * m ↔
      3 * m * x + 6 - 2 * m - 6 = 12 - 3 * x - 2 * m) :=
  ⟨iff_of_mul (k := 6) (by norm_num) (by ring), iff_of_sub (by ring)⟩

/-- Naloga 3 b): E ⇔ 3(mx + 2) − 2(m + 3) = 3(4 − x) − 2m ⇔ 3mx + 6 − 2m − 6 = 12 − 3x − 2m ⇔ 3mx + 3x = 12
⇔ 3(m + 1)x = 12 ⇔ (m + 1)x = 4.
trditev: MAT-SS-1/linearne-enacbe#naloga3b-oblika
besedilo: »$3mx + 3x = 12$, torej $3(m + 1)x = 12$ in $(m + 1)x = 4$« -/
theorem naloga3b_oblika (m x : ℝ) : E m x ↔ (m + 1) * x = 4 := by
  unfold E
  calc (m * x + 2) / 2 - (m + 3) / 3 = (4 - x) / 2 - m / 3
        ↔ 3 * (m * x + 2) - 2 * (m + 3) = 3 * (4 - x) - 2 * m := iff_of_mul (k := 6) (by norm_num) (by ring)
    _ ↔ 3 * m * x + 6 - 2 * m - 6 = 12 - 3 * x - 2 * m := iff_of_sub (by ring)
    _ ↔ 3 * m * x + 3 * x = 12 := iff_of_sub (by ring)
    _ ↔ 3 * (m + 1) * x = 12 := iff_of_sub (by ring)
    _ ↔ (m + 1) * x = 4 := iff_of_mul (k := 1 / 3) (by norm_num) (by ring)

/-- Naloga 3 b): za m ≠ −1 je rešitev natanko x = 4/(m + 1) (pri m = 3: 4/4 = 1), za m = −1 rešitve ni.
trditev: MAT-SS-1/linearne-enacbe#naloga3b
besedilo: »za $m \neq -1$ je $x = \dfrac{4}{m + 1}$, za $m = -1$ enačba nima rešitve« -/
theorem naloga3b (m : ℝ) : (m ≠ -1 → ∀ x, (E m x ↔ x = 4 / (m + 1))) ∧ (m = -1 → ∀ x, ¬ E m x) ∧
    (4 / (3 + 1) : ℝ) = 1 := by
  refine ⟨fun hm x => ?_, fun hm x => ?_, by norm_num⟩
  · have h : m + 1 ≠ 0 := fun h => hm (by linarith)
    rw [naloga3b_oblika]; exact (ax_b (m + 1) 4).1 h x
  · rw [naloga3b_oblika, hm]; norm_num
/-- Predpostavka trditve `naloga3b` se da izpolniti (m = 3, x = 1). -/
example : E 3 1 ↔ (1 : ℝ) = 4 / (3 + 1) := (naloga3b 3).1 (by norm_num) 1
/-- Predpostavka trditve `naloga3b` se da izpolniti (m = −1). -/
example : ¬ E (-1) 2 := (naloga3b (-1)).2.1 rfl 2

/-- Naloga 3 b), 2. del: m + 1 = 0 le pri m = −1; za m ≠ −1 delimo in je rešitev natanko x = 4/(m + 1); pri m = 3 je to
4/4 = 1, kar je tudi edina rešitev enačbe iz a).
trditev: MAT-SS-1/linearne-enacbe#naloga3b-k2
besedilo: »b) Z $m + 1$ smemo deliti le, če ni enak $0$. Za $m \neq -1$ je $x = \dfrac{4}{m + 1}$. Preizkus pri $m = 3$: $\dfrac{4}{4} = 1$, enako kot v a).« -/
theorem naloga3b_k2 (m : ℝ) (hm : m ≠ -1) : m + 1 ≠ 0 ∧ (∀ x, (E m x ↔ x = 4 / (m + 1))) ∧
    (4 / (3 + 1) : ℝ) = 4 / 4 ∧ (4 / 4 : ℝ) = 1 ∧ ∀ x, (E 3 x ↔ x = 1) :=
  ⟨fun h => hm (by linarith), (naloga3b m).1 hm, by norm_num, by norm_num,
    fun x => (naloga3a x).1.trans (naloga3a x).2⟩
/-- Predpostavka trditve `naloga3b_k2` se da izpolniti (m = 1). -/
example := naloga3b_k2 1 (by norm_num)

/-- Naloga 3 b), 3. del: pri m = −1 je enačba enakovredna 0·x = 4 in nima rešitve.
trditev: MAT-SS-1/linearne-enacbe#naloga3b-k3
besedilo: »b) Za $m = -1$ dobimo $0 \cdot x = 4$, kar ne velja za noben $x$: enačba nima rešitve.« -/
theorem naloga3b_k3 (m : ℝ) (hm : m = -1) : (∀ x, (E m x ↔ 0 * x = 4)) ∧ ¬ ∃ x, E m x := by
  refine ⟨fun x => ?_, fun ⟨x, hx⟩ => (naloga3b m).2.1 hm x hx⟩
  rw [naloga3b_oblika, hm]; norm_num
/-- Predpostavka trditve `naloga3b_k3` se da izpolniti. -/
example := naloga3b_k3 (-1) rfl

/-- Naloga 3 c), utemeljitev: enačba ima rešitev natanko pri m ≠ −1 in ta je 4/(m + 1); ulomek je negativen natanko
tedaj, ko je m + 1 < 0, tj. m < −1.
trditev: MAT-SS-1/linearne-enacbe#naloga3c-utemeljitev
besedilo: »c) Rešitev obstaja le za $m \neq -1$ in je $\dfrac{4}{m + 1}$. Števec $4$ je pozitiven, zato je ulomek negativen natanko tedaj, ko je imenovalec negativen: $m + 1 < 0$, torej $m < -1$.« -/
theorem naloga3c_utemeljitev (m : ℝ) : ((∃ x, E m x) ↔ m ≠ -1) ∧
    (m ≠ -1 → (∀ x, (E m x ↔ x = 4 / (m + 1))) ∧ (4 / (m + 1) < 0 ↔ m + 1 < 0)) ∧ (m + 1 < 0 ↔ m < -1) := by
  refine ⟨⟨fun ⟨x, hx⟩ hm => (naloga3b m).2.1 hm x hx, fun hm => ⟨_, ((naloga3b m).1 hm _).mpr rfl⟩⟩,
    fun hm => ⟨(naloga3b m).1 hm, ?_⟩, ⟨fun h => by linarith, fun h => by linarith⟩⟩
  rw [div_neg_iff]; norm_num
/-- Predpostavka trditve `naloga3c_utemeljitev` se da izpolniti (m = −3, rešitev −2). -/
example := (naloga3c_utemeljitev (-3)).2.1 (by norm_num)

/-- Naloga 3 c): enačba ima negativno rešitev natanko tedaj, ko je m < −1.
trditev: MAT-SS-1/linearne-enacbe#naloga3c
besedilo: »za $m < -1$, torej $m \in (-\infty, -1)$« -/
theorem naloga3c (m : ℝ) : (∃ x, E m x ∧ x < 0) ↔ m < -1 := by
  constructor
  · rintro ⟨x, hx, hneg⟩
    rw [naloga3b_oblika] at hx
    by_contra h
    rw [not_lt] at h
    nlinarith
  · intro hm
    have h : m + 1 ≠ 0 := by intro h; linarith
    refine ⟨4 / (m + 1), ((naloga3b m).1 (by intro e; linarith) _).mpr rfl, ?_⟩
    exact div_neg_of_pos_of_neg (by norm_num) (by linarith)

/-- Naloga 3 d), utemeljitev: za celi m ≠ −1 je m + 1 ≠ 0, količnik 4/(m + 1) je celo število natanko tedaj, ko
m + 1 deli 4, tj. m + 1 ∈ {−4, −2, −1, 1, 2, 4}.
trditev: MAT-SS-1/linearne-enacbe#naloga3d-delitelji
besedilo: »d) Za celo število $m \neq -1$ je $m + 1$ celo število, različno od $0$. Količnik $\dfrac{4}{m + 1}$ je celo število natanko tedaj, ko je $m + 1$ delitelj števila $4$: $m + 1 \in \{-4, -2, -1, 1, 2, 4\}$.« -/
theorem naloga3d_delitelji (m : ℤ) (hm : m ≠ -1) : m + 1 ≠ 0 ∧
    ((∃ k : ℤ, (4 : ℝ) / ((m : ℝ) + 1) = k) ↔ (m + 1) ∣ 4) ∧
    ((m + 1) ∣ 4 ↔ m + 1 ∈ ({-4, -2, -1, 1, 2, 4} : Finset ℤ)) := by
  have h0 : m + 1 ≠ 0 := fun h => hm (by omega)
  have h1 : (m : ℝ) + 1 ≠ 0 := by exact_mod_cast h0
  refine ⟨h0, ⟨fun ⟨k, hk⟩ => ⟨k, ?_⟩, fun ⟨k, hk⟩ => ⟨k, ?_⟩⟩, ⟨fun hd => ?_, fun h => ?_⟩⟩
  · rw [div_eq_iff h1] at hk
    have : (4 : ℤ) = k * (m + 1) := by exact_mod_cast hk
    rw [this, mul_comm]
  · rw [div_eq_iff h1, mul_comm]; exact_mod_cast hk
  · have h2 : m + 1 ≤ 4 := Int.le_of_dvd (by norm_num) hd
    have h3 : -(m + 1) ≤ 4 := Int.le_of_dvd (by norm_num) ((neg_dvd).mpr hd)
    generalize m + 1 = d at *
    have h4 : -4 ≤ d := by omega
    interval_cases d <;> revert hd h0 <;> decide
  · generalize m + 1 = d at *
    simp only [Finset.mem_insert, Finset.mem_singleton] at h
    rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> decide
/-- Predpostavka trditve `naloga3d_delitelji` se da izpolniti (m = −3). -/
example := naloga3d_delitelji (-3) (by norm_num)

/-- Naloga 3 d): za celi m ima enačba celo rešitev natanko pri m ∈ {−5, −3, −2, 0, 1, 3} (m + 1 deli 4); rešitve
so po vrsti −1, −2, −4, 4, 2, 1.
trditev: MAT-SS-1/linearne-enacbe#naloga3d
besedilo: »Torej je $m \in \{-5, -3, -2, 0, 1, 3\}$« -/
theorem naloga3d (m : ℤ) : (∃ k : ℤ, E m k) ↔ m ∈ ({-5, -3, -2, 0, 1, 3} : Finset ℤ) := by
  constructor
  · rintro ⟨k, hk⟩
    rw [naloga3b_oblika] at hk
    have hz : (m + 1) * k = 4 := by exact_mod_cast hk
    have hd : (m + 1) ∣ 4 := ⟨k, hz.symm⟩
    have h1 : m + 1 ≤ 4 := Int.le_of_dvd (by norm_num) hd
    have h2 : -(m + 1) ≤ 4 := Int.le_of_dvd (by norm_num) ((neg_dvd).mpr hd)
    have h3 : -5 ≤ m := by omega
    have h4 : m ≤ 3 := by omega
    interval_cases m <;> simp <;> omega
  · intro hm
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with rfl | rfl | rfl | rfl | rfl | rfl
    · exact ⟨-1, by rw [naloga3b_oblika]; norm_num⟩
    · exact ⟨-2, by rw [naloga3b_oblika]; norm_num⟩
    · exact ⟨-4, by rw [naloga3b_oblika]; norm_num⟩
    · exact ⟨4, by rw [naloga3b_oblika]; norm_num⟩
    · exact ⟨2, by rw [naloga3b_oblika]; norm_num⟩
    · exact ⟨1, by rw [naloga3b_oblika]; norm_num⟩

/-! ## Ustna vprašanja in Drugače -/

/-- Ustno vprašanje 1: 2x + 3 = 11 ⇔ x = 4.
trditev: MAT-SS-1/linearne-enacbe#ustno1
besedilo: »iščemo vrednosti, pri katerih enačba velja, tu je to $x = 4$« -/
theorem ustno1 (x : ℝ) : 2 * x + 3 = 11 ↔ x = 4 := by
  constructor <;> intro h <;> linarith

/-- Ustno vprašanje 2: pri a ≠ 0 z deljenjem dobimo natanko rešitev b/a; pri a = 0 je leva stran vedno 0 in enačba
postane 0 = b: pri b ≠ 0 rešitve ni, pri b = 0 je rešitev vsak x.
trditev: MAT-SS-1/linearne-enacbe#ustno2
besedilo: »Če je $a \neq 0$, obe strani delimo z $a$ in dobimo natanko eno rešitev $x = \dfrac{b}{a}$. Če je $a = 0$, je leva stran za vsak $x$ enaka $0$, zato enačba postane $0 = b$. Pri $a = 0$ in $b \neq 0$ ta enakost ne velja, zato enačba nima rešitve. Pri $a = 0$ in $b = 0$ enakost velja za vsak $x$, zato je rešitev vsako realno število.« -/
theorem ustno2 (a b : ℝ) : (a ≠ 0 → (∃! x, a * x = b) ∧ ∀ x, (a * x = b ↔ x = b / a)) ∧
    (a = 0 → ∀ x, a * x = 0 ∧ (a * x = b ↔ 0 = b)) ∧ (a = 0 → b ≠ 0 → {x : ℝ | a * x = b} = ∅) ∧
    (a = 0 → b = 0 → {x : ℝ | a * x = b} = Set.univ) :=
  ⟨resitve_ena a b, fun ha x => by rw [ha, zero_mul]; exact ⟨rfl, Iff.rfl⟩, povzetek_nobena a b,
    fun ha hb => (resitve_vse a b ha hb).2⟩
/-- Predpostavke trditve `ustno2` se dajo izpolniti (3x = 180, 0·x = 4, 0·x = 0). -/
example := And.intro ((ustno2 3 180).1 (by norm_num))
  (And.intro ((ustno2 0 4).2.1 rfl 7) (And.intro ((ustno2 0 4).2.2.1 rfl (by norm_num)) ((ustno2 0 0).2.2.2 rfl rfl)))

/-- Ustno vprašanje 3: (m² − 1)x = m − 1, m² − 1 = (m − 1)(m + 1); za m ≠ ±1 je rešitev natanko x = 1/(m + 1), pri
m = 1 vsak x, pri m = −1 nobena (0·x = −2).
trditev: MAT-SS-1/linearne-enacbe#ustno3
besedilo: »Za $m \neq 1$ in $m \neq -1$ smemo deliti in dobimo $x = \dfrac{1}{m + 1}$.« -/
theorem ustno3 (m : ℝ) : m ^ 2 - 1 = (m - 1) * (m + 1) ∧
    (m ≠ 1 → m ≠ -1 → ∀ x, ((m ^ 2 - 1) * x = m - 1 ↔ x = 1 / (m + 1))) ∧
    (m = 1 → ∀ x, (m ^ 2 - 1) * x = m - 1) ∧ (m = -1 → ∀ x, (m ^ 2 - 1) * x ≠ m - 1) := by
  refine ⟨by ring, fun h1 h2 x => ?_, fun h x => by rw [h]; ring, fun h x => by rw [h]; norm_num⟩
  have a1 : m - 1 ≠ 0 := sub_ne_zero.mpr h1
  have a2 : m + 1 ≠ 0 := fun h => h2 (by linarith)
  rw [(ax_b (m ^ 2 - 1) (m - 1)).1 (by rw [show m ^ 2 - 1 = (m - 1) * (m + 1) by ring]; exact mul_ne_zero a1 a2)]
  rw [show m ^ 2 - 1 = (m - 1) * (m + 1) by ring, div_mul_cancel_left₀ a1, one_div]

/-- Predpostavki `ustno3` (m ≠ ±1) se dajo izpolniti (m = 0). -/
example : ((0 : ℝ) ^ 2 - 1) * (1 / (0 + 1)) = 0 - 1 := (((ustno3 0).2.1 (by norm_num) (by norm_num)) _).mpr rfl

/-- RACUN: (m − 1)/(m² − 1) = 1/(m + 1) za m ≠ ±1.
pomozno – vrstica skritega bloka RACUN (ni vidno besedilo) -/
theorem racun_ulomek (m : ℝ) (h1 : m ≠ 1) (h2 : m ≠ -1) : (m - 1) / (m ^ 2 - 1) = 1 / (m + 1) := by
  have a1 : m - 1 ≠ 0 := sub_ne_zero.mpr h1
  have a2 : m + 1 ≠ 0 := fun h => h2 (by linarith)
  rw [show m ^ 2 - 1 = (m - 1) * (m + 1) by ring]; field_simp

/-- Predpostavki `racun_ulomek` se dajo izpolniti (m = 0). -/
example : ((0 : ℝ) - 1) / (0 ^ 2 - 1) = 1 / (0 + 1) := racun_ulomek 0 (by norm_num) (by norm_num)

/-- Na sliki: 3x − 1 = 2x + 7 ⇔ x = 8, kjer imata premici vrednost 23; 2x − 4 = 0 ⇔ x = 2 (ničla, točka (2, 0)).
trditev: MAT-SS-1/linearne-enacbe#na-sliki
besedilo: »Takrat imata obe premici vrednost $y = 3 \cdot 8 - 1 = 23$ in $y = 2 \cdot 8 + 7 = 23$.« -/
theorem na_sliki (x : ℝ) : (3 * x - 1 = 2 * x + 7 ↔ x = 8) ∧ (3 * 8 - 1 : ℝ) = 23 ∧ (2 * 8 + 7 : ℝ) = 23 ∧
    (2 * x - 4 = 0 ↔ x = 2) := by
  refine ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by constructor <;> intro h <;> linarith⟩

/-- Na sliki: graf funkcije f(x) = ax + b pri a ≠ 0 seka os x (y = 0) natanko v točki (x, 0), kjer je x edina rešitev
enačbe ax + b = 0; 2x − 4 = 0 ⇔ x = 2 in graf y = 2x − 4 seka os x natanko v (2, 0).
trditev: MAT-SS-1/linearne-enacbe#nicla
besedilo: »Posebej preprost primer je enačba $ax + b = 0$. Njena rešitev je **ničla** linearne funkcije $f(x) = ax + b$, torej točka, kjer graf seka os $x$. Na primer $2x - 4 = 0$ da $x = 2$, graf funkcije $y = 2x - 4$ prečka os $x$ v točki $(2, 0)$.« -/
theorem nicla (a b : ℝ) (ha : a ≠ 0) : (∃! x, a * x + b = 0) ∧
    (∀ x, a * x + b = 0 → {p : ℝ × ℝ | p.2 = a * p.1 + b ∧ p.2 = 0} = {(x, 0)}) ∧
    (∀ x : ℝ, (2 * x - 4 = 0 ↔ x = 2)) ∧ {p : ℝ × ℝ | p.2 = 2 * p.1 - 4 ∧ p.2 = 0} = {(2, 0)} := by
  have key : ∀ x, a * x + b = 0 ↔ x = -b / a := fun x =>
    (iff_of_sub (by ring)).trans ((ax_b a (-b)).1 ha x)
  refine ⟨⟨-b / a, (key _).mpr rfl, fun y hy => (key y).mp hy⟩, fun x hx => ?_,
    fun x => (na_sliki x).2.2.2, ?_⟩
  · ext ⟨u, v⟩
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
    constructor
    · rintro ⟨h, rfl⟩; exact ⟨((key u).mp h.symm).trans ((key x).mp hx).symm, rfl⟩
    · rintro ⟨rfl, rfl⟩; exact ⟨hx.symm, rfl⟩
  · ext ⟨u, v⟩
    simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
    constructor
    · rintro ⟨h, rfl⟩; exact ⟨by linarith, rfl⟩
    · rintro ⟨rfl, rfl⟩; norm_num
/-- Predpostavka trditve `nicla` se da izpolniti (a = 2, b = −4, ničla 2). -/
example := (nicla 2 (-4) two_ne_zero).2.1 2 (by norm_num)

/-- Na sliki: premici y = a₁x + b₁ in y = a₂x + b₂: pri a₁ ≠ a₂ se sekata v natanko eni točki, pri a₁ = a₂,
b₁ ≠ b₂ se ne sekata, pri a₁ = a₂, b₁ = b₂ se prekrivata.
trditev: MAT-SS-1/linearne-enacbe#premici
besedilo: »Če sta premici vzporedni in različni, se ne sekata (ni rešitve). Če sta isti premici, se prekrivata povsod (neskončno rešitev). V ostalih primerih se sekata v eni točki.« -/
theorem premici (a₁ b₁ a₂ b₂ : ℝ) :
    (a₁ ≠ a₂ → ∃! x : ℝ, a₁ * x + b₁ = a₂ * x + b₂) ∧ (a₁ = a₂ → b₁ ≠ b₂ → ∀ x, a₁ * x + b₁ ≠ a₂ * x + b₂) ∧
    (a₁ = a₂ → b₁ = b₂ → ∀ x, a₁ * x + b₁ = a₂ * x + b₂) := by
  refine ⟨fun h => ?_, fun h hb x e => hb (by rw [h] at e; linarith), fun h hb x => by rw [h, hb]⟩
  have h' : a₁ - a₂ ≠ 0 := sub_ne_zero.mpr h
  have key : ∀ x, a₁ * x + b₁ = a₂ * x + b₂ ↔ x = (b₂ - b₁) / (a₁ - a₂) := fun x =>
    (iff_of_sub (by ring)).trans ((ax_b (a₁ - a₂) (b₂ - b₁)).1 h' x)
  exact ⟨(b₂ - b₁) / (a₁ - a₂), (key _).mpr rfl, fun y hy => (key y).mp hy⟩

/-- Predpostavke `premici` se dajo izpolniti (a₁ = 3, b₁ = −1, a₂ = 2, b₂ = 7). -/
example : ∃! x : ℝ, 3 * x + -1 = 2 * x + 7 := (premici 3 (-1) 2 7).1 (by norm_num)

/-- Kot zgodba: če pladenj (200), štiri enake kepe (x) in sladkor (100) tehtajo 900, štiri kepe tehtajo
900 − 200 − 100 = 600 in ena 150; z enačbo 4x + 300 = 900 ⇔ 4x = 600 ⇔ x = 150.
trditev: MAT-SS-1/linearne-enacbe#zgodba-kepe
besedilo: »zato od $900$ odšteje $200$ in $100$: ostane $600\,\text{g}$. To je teža štirih kep, ena torej tehta $150\,\text{g}$. Z enačbo: $4x + 300 = 900$, $4x = 600$, $x = 150$.« -/
theorem zgodba_kepe (x : ℝ) : (200 + ([x, x, x, x] : List ℝ).sum + 100 = 900 ↔ 4 * x = 900 - 200 - 100) ∧
    (900 - 200 - 100 : ℝ) = 600 ∧ (200 + ([x, x, x, x] : List ℝ).sum + 100 = 900 ↔ 4 * x + 300 = 900) ∧
    (4 * x + 300 = 900 ↔ 4 * x = 600) ∧ (4 * x = 600 ↔ x = 150) := by
  simp only [List.sum_cons, List.sum_nil]
  exact ⟨iff_of_sub (by ring), by norm_num, iff_of_sub (by ring), iff_of_sub (by ring),
    iff_of_mul (k := 1 / 4) (by norm_num) (by ring)⟩

/-- Kot zgodba: 900 − 200 − 100 = 600, 600/4 = 150; 4x + 300 = 900 ⇔ 4x = 600 ⇔ x = 150;
4x + p + 100 = 900 ⇔ x = (800 − p)/4; pri p = 800 je x = 0.
trditev: MAT-SS-1/linearne-enacbe#zgodba
besedilo: »Potem je $4x + p + 100 = 900$ in $x = \dfrac{800 - p}{4}$.« -/
theorem zgodba (x p : ℝ) : (900 - 200 - 100 : ℝ) = 600 ∧ (600 / 4 : ℝ) = 150 ∧
    (4 * x + 300 = 900 ↔ 4 * x = 600) ∧ (4 * x = 600 ↔ x = 150) ∧
    (4 * x + p + 100 = 900 ↔ x = (800 - p) / 4) ∧ ((800 : ℝ) - 800) / 4 = 0 := by
  refine ⟨by norm_num, by norm_num, iff_of_sub (by ring), by constructor <;> intro h <;> linarith, ?_, by norm_num⟩
  rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Korak za korakom 1: skupni imenovalec 4 in 3 je 12; obe strani pomnožimo z 12.
trditev: MAT-SS-1/linearne-enacbe#korak1
besedilo: »| 1 | Skupni imenovalec je $12$. Obe strani množimo z $12$. | $12 \cdot \dfrac{2x-1}{4} = 12 \cdot \dfrac{x+2}{3}$ |« -/
theorem korak1 (x : ℝ) : Nat.lcm 4 3 = 12 ∧
    ((2 * x - 1) / 4 = (x + 2) / 3 ↔ 12 * ((2 * x - 1) / 4) = 12 * ((x + 2) / 3)) :=
  ⟨rfl, iff_of_mul (k := 12) (by norm_num) (by ring)⟩

/-- Korak za korakom 2: 12·(2x − 1)/4 = 3(2x − 1), 12·(x + 2)/3 = 4(x + 2).
trditev: MAT-SS-1/linearne-enacbe#korak2
besedilo: »| 2 | Krajšamo. | $3(2x-1) = 4(x+2)$ |« -/
theorem korak2 (x : ℝ) : 12 * ((2 * x - 1) / 4) = 3 * (2 * x - 1) ∧ 12 * ((x + 2) / 3) = 4 * (x + 2) ∧
    ((2 * x - 1) / 4 = (x + 2) / 3 ↔ 3 * (2 * x - 1) = 4 * (x + 2)) :=
  ⟨by ring, by ring, iff_of_mul (k := 12) (by norm_num) (by ring)⟩

/-- Korak za korakom 3: 3(2x − 1) = 6x − 3, 4(x + 2) = 4x + 8.
trditev: MAT-SS-1/linearne-enacbe#korak3
besedilo: »| 3 | Odpremo oklepaje. | $6x - 3 = 4x + 8$ |« -/
theorem korak3 (x : ℝ) : 3 * (2 * x - 1) = 6 * x - 3 ∧ 4 * (x + 2) = 4 * x + 8 ∧
    ((2 * x - 1) / 4 = (x + 2) / 3 ↔ 6 * x - 3 = 4 * x + 8) :=
  ⟨by ring, by ring, iff_of_mul (k := 12) (by norm_num) (by ring)⟩

/-- Korak za korakom 4: na obeh straneh 6x − 3 = 4x + 8 odštejemo 4x in prištejemo 3.
trditev: MAT-SS-1/linearne-enacbe#korak4
besedilo: »| 4 | Odštejemo $4x$, prištejemo $3$. | $6x - 4x = 8 + 3$ |« -/
theorem korak4 (x : ℝ) : 6 * x - 3 - 4 * x + 3 = 6 * x - 4 * x ∧ 4 * x + 8 - 4 * x + 3 = 8 + 3 ∧
    (6 * x - 3 = 4 * x + 8 ↔ 6 * x - 4 * x = 8 + 3) := ⟨by ring, by ring, iff_of_sub (by ring)⟩

/-- Korak za korakom 5: 6x − 4x = 8 + 3 ⇔ 2x = 11.
trditev: MAT-SS-1/linearne-enacbe#korak5
besedilo: »| 5 | Poenostavimo. | $2x = 11$ |« -/
theorem korak5 (x : ℝ) : 6 * x - 4 * x = 2 * x ∧ (6 * x - 4 * x = 8 + 3 ↔ 2 * x = 11) :=
  ⟨by ring, iff_of_sub (by ring)⟩

/-- Korak za korakom: (2x − 1)/4 = (x + 2)/3 ⇔ 12·(2x − 1)/4 = 12·(x + 2)/3 ⇔ 3(2x − 1) = 4(x + 2) ⇔ 6x − 3 = 4x + 8
⇔ 6x − 4x = 8 + 3 ⇔ 2x = 11 ⇔ x = 11/2 = 5,5.
trditev: MAT-SS-1/linearne-enacbe#korak
besedilo: »| 6 | Delimo z $2$. | $x = \dfrac{11}{2} = 5{,}5$ |« -/
theorem korak (x : ℝ) : (2 * x - 1) / 4 = (x + 2) / 3 ↔ x = 5.5 := by
  calc (2 * x - 1) / 4 = (x + 2) / 3 ↔ 12 * ((2 * x - 1) / 4) = 12 * ((x + 2) / 3) :=
        iff_of_mul (k := 12) (by norm_num) (by ring)
    _ ↔ 3 * (2 * x - 1) = 4 * (x + 2) := iff_of_sub (by ring)
    _ ↔ 6 * x - 3 = 4 * x + 8 := iff_of_sub (by ring)
    _ ↔ 6 * x - 4 * x = 8 + 3 := iff_of_sub (by ring)
    _ ↔ 2 * x = 11 := iff_of_sub (by ring)
    _ ↔ x = 11 / 2 := by constructor <;> intro h <;> linarith
    _ ↔ x = 5.5 := by norm_num

/-- Korak za korakom, preizkus: (2·5,5 − 1)/4 = 10/4 = 2,5 in (5,5 + 2)/3 = 7,5/3 = 2,5.
trditev: MAT-SS-1/linearne-enacbe#korak-preizkus
besedilo: »leva stran je $\dfrac{2 \cdot 5{,}5 - 1}{4} = \dfrac{10}{4} = 2{,}5$, desna stran je $\dfrac{5{,}5 + 2}{3} = \dfrac{7{,}5}{3} = 2{,}5$« -/
theorem korak_preizkus : ((2 * 5.5 - 1) / 4 : ℝ) = 10 / 4 ∧ (10 / 4 : ℝ) = 2.5 ∧ ((5.5 + 2) / 3 : ℝ) = 7.5 / 3 ∧
    (7.5 / 3 : ℝ) = 2.5 := by norm_num

/-- Bolj natančno: (a − 1)x = a − 1 in x = 1 imata iste rešitve natanko tedaj, ko je a − 1 ≠ 0.
trditev: MAT-SS-1/linearne-enacbe#natancno-deljenje
besedilo: »V enačbi $(a-1)x = a-1$ je deljenje z izrazom $a - 1$ ekvivalentna preoblika samo, če je $a - 1 \neq 0$.« -/
theorem natancno_deljenje (a : ℝ) : (∀ x, ((a - 1) * x = a - 1 ↔ x = 1)) ↔ a - 1 ≠ 0 := by
  refine ⟨fun h ha => ?_, fun ha x => ⟨fun e => mul_left_cancel₀ ha (by linarith), fun e => by rw [e]; ring⟩⟩
  have := (h 0).mp (by rw [ha]; ring)
  norm_num at this

/-- Bolj natančno: pri a = 0 je leva stran ax vedno 0; enačba velja za vse x natanko pri b = 0, za noben x natanko pri
b ≠ 0.
trditev: MAT-SS-1/linearne-enacbe#natancno-nic
besedilo: »Če je $a = 0$, je leva stran za vsak $x$ enaka $0$. Enačba je torej res za vse $x$, če je $b = 0$, in za noben $x$, če je $b \neq 0$.« -/
theorem natancno_nic (a b : ℝ) (ha : a = 0) : (∀ x, a * x = 0) ∧ ((∀ x, a * x = b) ↔ b = 0) ∧
    ((∀ x, a * x ≠ b) ↔ b ≠ 0) := by
  subst ha
  simp [eq_comm]
/-- Predpostavka trditve `natancno_nic` se da izpolniti (0·x = 4). -/
example := natancno_nic 0 4 rfl

/-! ## Preveri se -/

/-- Preveri se 1: 5·4 − 2 = 18; 5x − 2 = 33 ⇔ x = 7; napačna 163 = 5·33 − 2 in 6,2 (iz 5x = 33 − 2, ki ima rešitev
31/5) nista rešitvi.
trditev: MAT-SS-1/linearne-enacbe#preveri1
besedilo: »Prištejemo $2$: $5x = 35$, torej $x = 7$.« -/
theorem preveri1 (x : ℝ) : (5 * 4 - 2 : ℝ) = 18 ∧ (5 * x - 2 = 33 ↔ x = 7) ∧ (5 * 33 - 2 : ℝ) = 163 ∧
    (5 * x = 33 - 2 ↔ x = 31 / 5) ∧ (31 / 5 : ℝ) = 6.2 ∧ (5 * 163 - 2 : ℝ) ≠ 33 ∧ (5 * 6.2 - 2 : ℝ) ≠ 33 := by
  refine ⟨by norm_num, by constructor <;> intro h <;> linarith, by norm_num, ?_, by norm_num, by norm_num,
    by norm_num⟩
  rw [eq_div_iff (by norm_num)]; constructor <;> intro h <;> linarith

/-- Preveri se 1: pri napačnem prenosu 5x = 33 − 2 dobimo 6,2, ki ni rešitev 5x − 2 = 33; pravilno je 5x = 33 + 2.
trditev: MAT-SS-1/linearne-enacbe#preveri1-prenos
besedilo: »Pri prenosu $-2$ nisi spremenil predznaka: $5x = 33 - 2$. Pravilno je $5x = 33 + 2$.« -/
theorem preveri1_prenos : (∀ x : ℝ, (5 * x = 33 - 2 ↔ x = 6.2)) ∧ (5 * 6.2 - 2 : ℝ) ≠ 33 ∧
    ∀ x : ℝ, (5 * x - 2 = 33 ↔ 5 * x = 33 + 2) := by
  refine ⟨fun x => ?_, by norm_num, fun x => iff_of_sub (by ring)⟩
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Preveri se 2: napačni 2x = 9 − 7 ima rešitev 1, ki ni rešitev 5x − 7 = 3x + 9; pravilno je 2x = 9 + 7.
trditev: MAT-SS-1/linearne-enacbe#preveri2-prenos
besedilo: »Pri prenosu $-7$ nisi spremenil predznaka: $2x = 9 - 7$. Pravilno je $2x = 9 + 7$.« -/
theorem preveri2_prenos : (∀ x : ℝ, (2 * x = 9 - 7 ↔ x = 1)) ∧ (5 * 1 - 7 : ℝ) ≠ 3 * 1 + 9 ∧
    ∀ x : ℝ, (5 * x - 7 = 3 * x + 9 ↔ 2 * x = 9 + 7) :=
  ⟨fun x => iff_of_mul (k := 1 / 2) (by norm_num) (by ring), by norm_num, fun x => iff_of_sub (by ring)⟩

/-- Preveri se 2: iz 2x = 16 sledi x > 0 (x = 8), zato −8 ni rešitev.
trditev: MAT-SS-1/linearne-enacbe#preveri2-predznak
besedilo: »Iz $2x = 16$ sledi pozitiven $x$.« -/
theorem preveri2_predznak : (∀ x : ℝ, 2 * x = 16 → 0 < x ∧ x = 8) ∧ (2 * (-8) : ℝ) ≠ 16 :=
  ⟨fun x h => ⟨by linarith, by linarith⟩, by norm_num⟩
/-- Predpostavka trditve `preveri2_predznak` se da izpolniti (x = 8). -/
example := preveri2_predznak.1 8 (by norm_num)

/-- Preveri se 3: 30 je vrednost 5x, ne x (30 ni rešitev x/2 + x/3 = 5); delimo s 5: x = 30/5 = 6.
trditev: MAT-SS-1/linearne-enacbe#preveri3-deljenje
besedilo: »Ustavil si se pri $5x = 30$. Na koncu deliš s koeficientom $5$.« -/
theorem preveri3_deljenje : (∀ x : ℝ, (x / 2 + x / 3 = 5 ↔ 5 * x = 30)) ∧ (30 / 2 + 30 / 3 : ℝ) ≠ 5 ∧
    (∀ x : ℝ, (5 * x = 30 ↔ x = 30 / 5)) ∧ (30 / 5 : ℝ) = 6 :=
  ⟨fun x => iff_of_mul (k := 6) (by norm_num) (by ring), by norm_num, (ax_b 5 30).1 (by norm_num), by norm_num⟩

/-- Preveri se 4: ax − 2 = 4 + 2x ⇔ (a − 2)x = 6; enačba nima rešitve natanko pri a = 2; pri a ≠ 2 je
x = 6/(a − 2) (pri a = 0 je x = −3).
trditev: MAT-SS-1/linearne-enacbe#preveri4
besedilo: »Za $a = 2$ dobimo $0 \cdot x = 6$, kar nikoli ne velja. Za vsak drug $a$ je rešitev $x = \dfrac{6}{a-2}$.« -/
theorem preveri4 (a : ℝ) : (∀ x, (a * x - 2 = 4 + 2 * x ↔ (a - 2) * x = 6)) ∧
    ((¬ ∃ x, a * x - 2 = 4 + 2 * x) ↔ a = 2) ∧ (a ≠ 2 → ∀ x, (a * x - 2 = 4 + 2 * x ↔ x = 6 / (a - 2))) ∧
    (0 : ℝ) * (-3) - 2 = 4 + 2 * (-3) := by
  have h1 : ∀ x, (a * x - 2 = 4 + 2 * x ↔ (a - 2) * x = 6) := fun x => iff_of_sub (by ring)
  have h3 : a ≠ 2 → ∀ x, (a * x - 2 = 4 + 2 * x ↔ x = 6 / (a - 2)) := fun ha x => by
    rw [h1]; exact (ax_b (a - 2) 6).1 (sub_ne_zero.mpr ha) x
  refine ⟨h1, ⟨fun h => ?_, fun ha => ?_⟩, h3, by norm_num⟩
  · by_contra ha
    exact h ⟨6 / (a - 2), (h3 ha _).mpr rfl⟩
  · rintro ⟨x, hx⟩
    rw [h1, ha] at hx; norm_num at hx
/-- Predpostavka trditve `preveri4` se da izpolniti (a = 5, x = 2). -/
example : (5 : ℝ) * 2 - 2 = 4 + 2 * 2 ↔ (2 : ℝ) = 6 / (5 - 2) := (preveri4 5).2.2.1 (by norm_num) 2

/-- Preveri se 4: pri a = 0 je enačba −2 = 4 + 2x z edino rešitvijo −3, čeprav je a = 0; brez rešitve je natanko tedaj, ko
je koeficient a − 2 pri x enak 0.
trditev: MAT-SS-1/linearne-enacbe#preveri4-nic
besedilo: »Pri $a = 0$ dobimo $-2 = 4 + 2x$, ki ima rešitev $x = -3$. Gledati moraš koeficient pri $x$, ne samo $a$.« -/
theorem preveri4_nic : (∀ x : ℝ, (0 * x - 2 = 4 + 2 * x ↔ -2 = 4 + 2 * x)) ∧
    (∀ x : ℝ, (-2 = 4 + 2 * x ↔ x = -3)) ∧ ∀ a : ℝ, ((¬ ∃ x, a * x - 2 = 4 + 2 * x) ↔ a - 2 = 0) :=
  ⟨fun x => iff_of_sub (by ring), fun x => iff_of_mul (k := -1 / 2) (by norm_num) (by ring),
    fun a => (preveri4 a).2.1.trans sub_eq_zero.symm⟩

/-- Preveri se 4: ax − 2 = 4 + 2x je enakovredna (a − 2)x = 6 za vse a in x, (a + 2)x = 6 pa ne; pri a = −2 ima enačba
rešitev.
trditev: MAT-SS-1/linearne-enacbe#preveri4-predznak
besedilo: »Člen $2x$ si prenesel brez spremembe predznaka: $(a+2)x$. Pravilno je $(a-2)x = 6$.« -/
theorem preveri4_predznak : (∀ a x : ℝ, (a * x - 2 = 4 + 2 * x ↔ (a - 2) * x = 6)) ∧
    (¬ ∀ a x : ℝ, (a * x - 2 = 4 + 2 * x ↔ (a + 2) * x = 6)) ∧ ∃ x : ℝ, -2 * x - 2 = 4 + 2 * x := by
  refine ⟨fun a x => iff_of_sub (by ring), fun h => ?_, ⟨-3 / 2, by norm_num⟩⟩
  have := (h (-2) (-3 / 2)).mp (by norm_num); norm_num at this

/-- Preveri se 5: 4x + 248 = 1052 ⇔ 4x = 804 ⇔ x = 201 ≈ 200 (|201 − 200| ≤ 1); 1052/4 = 263,
(1052 + 248)/4 = 325, 1052 − 248 = 804.
trditev: MAT-SS-1/linearne-enacbe#preveri5
besedilo: »Enačba $4x + 248 = 1052$ da $4x = 804$ in $x = 201$.« -/
theorem preveri5 (x : ℝ) : (4 * x + 248 = 1052 ↔ 4 * x = 804) ∧ (4 * x = 804 ↔ x = 201) ∧
    |(201 : ℝ) - 200| ≤ 1 ∧ (1052 / 4 : ℝ) = 263 ∧ ((1052 + 248) / 4 : ℝ) = 325 ∧ (1052 - 248 : ℝ) = 804 := by
  refine ⟨iff_of_sub (by ring), by constructor <;> intro h <;> linarith, by norm_num [abs_of_pos],
    by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 5: s prištevanjem sklede nastane (1052 + 248) : 4 = 325, kar ni rešitev 4x + 248 = 1052; pri prenosu se
predznak spremeni: 4x = 1052 − 248.
trditev: MAT-SS-1/linearne-enacbe#preveri5-skleda
besedilo: »Skledo si prištel namesto odštel: $(1052 + 248) : 4 = 325$. Pri prenosu se predznak spremeni.« -/
theorem preveri5_skleda : ((1052 + 248) / 4 : ℝ) = 325 ∧ (4 * 325 + 248 : ℝ) ≠ 1052 ∧
    ∀ x : ℝ, (4 * x + 248 = 1052 ↔ 4 * x = 1052 - 248) := ⟨by norm_num, by norm_num, fun x => iff_of_sub (by ring)⟩

/-- Preveri se 5: 1052 − 248 = 804 je teža vseh štirih jabolk (4x), eno tehta 804/4 = 201; 804 ni rešitev.
trditev: MAT-SS-1/linearne-enacbe#preveri5-vsa
besedilo: »To so vsa štiri jabolka ($1052 - 248 = 804$). Deliti moraš še s $4$.« -/
theorem preveri5_vsa : (1052 - 248 : ℝ) = 804 ∧ (∀ x : ℝ, (248 + ([x, x, x, x] : List ℝ).sum = 1052 ↔
    4 * x = 804)) ∧ (∀ x : ℝ, (4 * x = 804 ↔ x = 804 / 4)) ∧ (804 / 4 : ℝ) = 201 ∧ (4 * 804 + 248 : ℝ) ≠ 1052 := by
  refine ⟨by norm_num, fun x => ?_, (ax_b 4 804).1 (by norm_num), by norm_num, by norm_num⟩
  simp only [List.sum_cons, List.sum_nil]; exact iff_of_sub (by ring)

/-- Preveri se 6 (in Bolj natančno): pri a ≠ 1 je x = 1 rešitev (a − 1)x = a − 1, pri a = 1 je rešitev vsak x.
trditev: MAT-SS-1/linearne-enacbe#preveri6
besedilo: »Za $a \ne 1$ je $x = 1$ res rešitev.« -/
theorem preveri6 (a : ℝ) : (a - 1) * 1 = a - 1 ∧ (a = 1 → ∀ x, (a - 1) * x = a - 1) :=
  ⟨mul_one _, fun h x => by rw [h]; ring⟩
/-- Predpostavka trditve `preveri6` se da izpolniti (a = 1, x = 7). -/
example : ((1 : ℝ) - 1) * 7 = 1 - 1 := (preveri6 1).2 rfl 7

/-- Preveri se 6: deljenje z a − 1 (iz (a − 1)x = a − 1 dobimo x = 1) ohrani rešitve natanko pri a ≠ 1; pri a = 1 je enačba 0·x = 0 in velja za vsak x.
trditev: MAT-SS-1/linearne-enacbe#preveri6-deljenje
besedilo: »Deljenje z $a - 1$ je ekvivalentna preoblika samo za $a \ne 1$. Pri $a = 1$ dobimo $0 \cdot x = 0$, kar velja za vsak $x$.« -/
theorem preveri6_deljenje (a : ℝ) : ((∀ x, ((a - 1) * x = a - 1 ↔ x = 1)) ↔ a ≠ 1) ∧
    ∀ x : ℝ, (((1 - 1) * x = 1 - 1 ↔ 0 * x = 0) ∧ (1 - 1) * x = 1 - 1) :=
  ⟨(natancno_deljenje a).trans sub_ne_zero, fun x => ⟨iff_of_sub (by ring), by ring⟩⟩

/-! ## RACUN -/

/-- Blok RACUN: resi vrstice so v `naloga1`, `naloga2a`, `naloga2c`, `naloga3a`, `naloga3b`, `ustno1`, `jajca`,
`deljenje_z_2`, `preveri1`, `napaka_ulomki`; neenacba m + 1 < 0 ⇔ m < −1; resi pri m = −1 (brez rešitve); enako in
vrednost vrstice tu.
pomozno – zbir vrstic skritega bloka RACUN (ni vidno besedilo) -/
theorem racun :
    (∀ x : ℝ, 3*(x-3)-2*(2*x+1) = 4*x-36 ↔ x = 5) ∧ ((2:ℝ)/4-11/6 = -4/3) ∧ ((5:ℝ)/3-3 = -4/3) ∧
    ((8.4:ℝ)+0.035*128 = 12.88) ∧ ((5.2:ℝ)+0.06*128 = 12.88) ∧
    (∀ m x : ℝ, 3*(m*x+2)-2*(m+3)-(3*(4-x)-2*m) = 3*(m+1)*x-12) ∧
    (∀ m x : ℝ, (m*x+2)/2-(m+3)/3-((4-x)/2-m/3) = (m+1)*x/2-2) ∧
    (∀ m : ℝ, m ≠ -1 → (m*(4/(m+1))+2)/2-(m+3)/3-((4-4/(m+1))/2-m/3) = 0) ∧
    (∀ x : ℝ, (-x+2)/2-2/3 ≠ (4-x)/2+1/3) ∧ (∀ m : ℝ, m + 1 < 0 ↔ m < -1) ∧
    ((4:ℝ)/(-5+1) = -1) ∧ ((4:ℝ)/(-3+1) = -2) ∧ ((4:ℝ)/(-2+1) = -4) ∧ ((4:ℝ)/(0+1) = 4) ∧
    ((4:ℝ)/(1+1) = 2) ∧ ((4:ℝ)/(3+1) = 1) ∧ ((3:ℝ)*50+250 = 400) ∧ ((3:ℝ)*60+250 = 430) ∧
    ((3:ℝ)*70+250 = 460) ∧ (∀ x : ℝ, 2*(x+3) = 2*x+6) ∧ ((4:ℝ)*1+6 = 10) ∧ ((2:ℝ)*1+3 = 5) ∧
    ((5:ℝ)*4-2 = 18) ∧ ((5:ℝ)*33-2 = 163) := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, by norm_num, by norm_num, fun m x => by ring,
    fun m x => by ring, fun m hm => ?_, fun x h => ?_, fun m => ⟨fun h => by linarith, fun h => by linarith⟩,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, fun x => by ring, by norm_num, by norm_num, by norm_num, by norm_num⟩
  · constructor <;> intro h <;> linarith
  · have h : m + 1 ≠ 0 := fun h => hm (by linarith)
    field_simp; ring
  · linarith

end Evklid.Lekcije.MAT_SS_1.LinearneEnacbe
