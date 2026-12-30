/-
vir: content/lessons/MAT-SS-1/linearne-neenacbe.md
sha256: df727fa57d0abccbeba6f6511edc4212335d0a9db615a1986fab89ad42b3aaf4
Model: neenačba je izjava o realnem x, »ekvivalentna« je ↔ pri vsakem x, interval je množica Set.Iio, Set.Iic, Set.Ioi,
  Set.Ici, Set.Icc, Set.Ioo ali Set.Ioc; »∞« kot krajišče pomeni, da množica v to smer ni omejena (BddAbove, BddBelow). Prazen
  oz. poln krožec je (ne)pripadnost krajišča množici. Enote (€, kg, cm, m) so izpuščene, decimalna števila so točna
  racionalna števila v ℝ. Račun za n letev, teža n škatel in višina n vrst so začetna vrednost in vsota n enakih
  členov. Približek 261,63 je dokazan kot |1350/5,16 − 261,63| < 0,005 in 261,627 < 1350/5,16 < 261,628; 11,77… kot
  11,77 < 530/45 < 11,78; 7,8… kot 7,8 < 250/32 < 7,9.
Ni v Leanu: definicije in poimenovanja (linearna neenačba kot neenačba z x v prvi potenci, imena znakov <, >, ≤, ≥,
  rešitev, interval); »∞ ni število« kot dogovor o zapisu; risbe številske premice in grafov ter simulacija; analogija s
  termometrom kot opis (dokazano: 2 < 5 in −5 < −2); navodili »upoštevaj smiselnost rešitve« (dokazano pri letvah, škatlah,
  kosih in vrstah) in postopek reševanja; začetna neenačba in glava preglednice v »Korak za korakom«; uvod v splošno
  rešitev (vsebina je v `splosna_poz`, `splosna_neg`); vprašanja, besedila nalog, točkovanje in ponujeni odgovori.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.LinearneNeenacbe

open Set

/-! ## Pomožne trditve: ekvivalentna preoblikovanja -/

/-- Razlaga 3 (prištevanje, odštevanje): a < b ⇔ c < d, če je d − c = b − a.
pomozno – orodje (preoblikovanje s prištevanjem v splošni obliki z enakostjo razlik); trditev lekcije je izrek preoblikovanja -/
theorem lt_of_sub {a b c d : ℝ} (h : b - a = d - c) : a < b ↔ c < d := by
  constructor <;> intro h' <;> linarith

/-- Razlaga 3 (prištevanje, odštevanje): a ≤ b ⇔ c ≤ d, če je d − c = b − a.
pomozno – orodje (preoblikovanje s prištevanjem za ≤); trditev lekcije je izrek preoblikovanja -/
theorem le_of_sub {a b c d : ℝ} (h : b - a = d - c) : a ≤ b ↔ c ≤ d := by
  constructor <;> intro h' <;> linarith

/-- Razlaga 3 (množenje s pozitivnim k): a < b ⇔ c < d, če je d − c = k(b − a), k > 0.
pomozno – orodje (množenje s pozitivnim k v splošni obliki); trditev lekcije je izrek preoblikovanja -/
theorem lt_of_mul {a b c d k : ℝ} (hk : 0 < k) (h : d - c = k * (b - a)) : a < b ↔ c < d := by
  constructor <;> intro h' <;> nlinarith

/-- Razlaga 3 (množenje s pozitivnim k): a ≤ b ⇔ c ≤ d, če je d − c = k(b − a), k > 0.
pomozno – orodje (množenje s pozitivnim k za ≤); trditev lekcije je izrek preoblikovanja -/
theorem le_of_mul {a b c d k : ℝ} (hk : 0 < k) (h : d - c = k * (b - a)) : a ≤ b ↔ c ≤ d := by
  constructor <;> intro h' <;> nlinarith

/-- Razlaga 3 (množenje z negativnim k, znak se obrne): a < b ⇔ d < c, če je d − c = k(b − a), k < 0.
pomozno – orodje (množenje z negativnim k v splošni obliki); trditev lekcije je izrek preoblikovanja -/
theorem lt_of_mul_neg {a b c d k : ℝ} (hk : k < 0) (h : d - c = k * (b - a)) : a < b ↔ d < c := by
  constructor <;> intro h' <;> nlinarith

/-- Razlaga 3 (množenje z negativnim k, znak se obrne): a ≤ b ⇔ d ≤ c, če je d − c = k(b − a), k < 0.
pomozno – orodje (množenje z negativnim k za ≤); trditev lekcije je izrek preoblikovanja -/
theorem le_of_mul_neg {a b c d k : ℝ} (hk : k < 0) (h : d - c = k * (b - a)) : a ≤ b ↔ d ≤ c := by
  constructor <;> intro h' <;> nlinarith

/-- Predpostavke pomožnih trditev se dajo izpolniti (k = 2 in k = −1). -/
example (x : ℝ) : (x < 4 ↔ 2 * x < 8) ∧ (x < 4 ↔ -4 < -x) ∧ (x ≤ 4 ↔ 2 * x ≤ 8) ∧ (x ≤ 4 ↔ -4 ≤ -x) ∧
    (x + 1 < 3 ↔ x < 2) ∧ (x + 1 ≤ 3 ↔ x ≤ 2) :=
  ⟨lt_of_mul (k := 2) two_pos (by ring), lt_of_mul_neg (k := -1) (by norm_num) (by ring),
    le_of_mul (k := 2) two_pos (by ring), le_of_mul_neg (k := -1) (by norm_num) (by ring),
    lt_of_sub (by ring), le_of_sub (by ring)⟩

/-- Razlaga 3, Povzetek, Ponovitev: a < b ⇔ a + c < b + c; za c > 0 je a < b ⇔ ca < cb; za c < 0 je a < b ⇔
ca > cb (enako za ≤).
trditev: MAT-SS-1/linearne-neenacbe#preoblikovanja
besedilo: »Na obeh straneh smemo prišteti ali odšteti isto število in obe strani pomnožiti ali deliti z istim pozitivnim številom, ne da bi se znak spremenil. Pri množenju ali deljenju z negativnim številom se znak obrne.« -/
theorem preoblikovanja (a b c : ℝ) : (a < b ↔ a + c < b + c) ∧ (a ≤ b ↔ a + c ≤ b + c) ∧
    (0 < c → (a < b ↔ c * a < c * b)) ∧ (0 < c → (a ≤ b ↔ c * a ≤ c * b)) ∧
    (c < 0 → (a < b ↔ c * b < c * a)) ∧ (c < 0 → (a ≤ b ↔ c * b ≤ c * a)) := by
  refine ⟨lt_of_sub (by ring), le_of_sub (by ring), fun hc => lt_of_mul hc (by ring),
    fun hc => le_of_mul hc (by ring), fun hc => lt_of_mul_neg hc (by ring), fun hc => le_of_mul_neg hc (by ring)⟩

/-- Ustno vprašanje 1, Bolj natančno: če je a < b in c < 0, je b − a > 0, c(b − a) < 0, cb − ca < 0, cb < ca.
trditev: MAT-SS-1/linearne-neenacbe#obrnitev
besedilo: »Potem je $b - a > 0$. Produkt pozitivnega in negativnega števila je negativen, zato $c(b - a) < 0$, torej $cb - ca < 0$ oziroma $cb < ca$.« -/
theorem obrnitev (a b c : ℝ) (hab : a < b) (hc : c < 0) :
    0 < b - a ∧ c * (b - a) < 0 ∧ c * b - c * a < 0 ∧ c * b < c * a := by
  have h1 : 0 < b - a := by linarith
  have h2 : c * (b - a) < 0 := mul_neg_of_neg_of_pos hc h1
  have h3 : c * b - c * a < 0 := by linarith
  exact ⟨h1, h2, h3, by linarith⟩

/-- Predpostavke `obrnitev` se dajo izpolniti (a = 2, b = 5, c = −1). -/
example : (-1 : ℝ) * 5 < -1 * 2 := (obrnitev 2 5 (-1) (by norm_num) (by norm_num)).2.2.2
/-- Predpostavke trditve `preoblikovanja` se dajo izpolniti (a = 2, b = 5; c = 3 in c = −1). -/
example : ((2 : ℝ) < 5 ↔ (3 : ℝ) * 2 < 3 * 5) ∧ ((2 : ℝ) < 5 ↔ (-1 : ℝ) * 5 < -1 * 2) :=
  ⟨(preoblikovanja 2 5 3).2.2.1 (by norm_num), (preoblikovanja 2 5 (-1)).2.2.2.2.1 (by norm_num)⟩

/-- Razlaga 3: pri množenju in deljenju z negativnim c se < spremeni v > in obratno.
trditev: MAT-SS-1/linearne-neenacbe#negativno
besedilo: »obe strani **pomnožimo ali delimo z negativnim** številom, znak pa se **obrne** ($<$ postane $>$ in obratno).« -/
theorem negativno (a b c : ℝ) (hc : c < 0) : (a < b ↔ a * c > b * c) ∧ (a < b ↔ a / c > b / c) ∧
    (a > b ↔ a * c < b * c) ∧ (a > b ↔ a / c < b / c) :=
  ⟨lt_of_mul_neg hc (by ring), lt_of_mul_neg (one_div_neg.mpr hc) (by ring), lt_of_mul_neg hc (by ring),
    lt_of_mul_neg (one_div_neg.mpr hc) (by ring)⟩
/-- Predpostavka trditve `negativno` se da izpolniti (2 < 5, c = −1). -/
example := negativno 2 5 (-1) (by norm_num)

/-- Razlaga 3 in termometer: 2 < 5 in z množenjem z −1 −2 > −5 (−5 < −2).
trditev: MAT-SS-1/linearne-neenacbe#dve-pet
besedilo: »$2 < 5$ drži. Če pomnožimo z $-1$, dobimo $-2$ in $-5$, na številski premici pa je $-5$ levo od $-2$, torej $-2 > -5$.« -/
theorem dve_pet : (2 : ℝ) < 5 ∧ (-5 : ℝ) < -2 := by norm_num

/-- Bolj natančno: ax + b < c ima pri a > 0 rešitev x < (c − b)/a, pri a < 0 pa x > (c − b)/a.
trditev: MAT-SS-1/linearne-neenacbe#splosna
besedilo: »za $a > 0$: $x < \dfrac{c - b}{a}$, torej interval $\left(-\infty, \dfrac{c - b}{a}\right)$; - za $a < 0$: $x > \dfrac{c - b}{a}$« -/
theorem splosna (a b c x : ℝ) : (0 < a → (a * x + b < c ↔ x < (c - b) / a)) ∧
    (a < 0 → (a * x + b < c ↔ (c - b) / a < x)) := by
  refine ⟨fun ha => ?_, fun ha => ?_⟩
  · rw [lt_div_iff₀ ha]; constructor <;> intro h <;> linarith
  · rw [div_lt_iff_of_neg ha]; constructor <;> intro h <;> linarith

/-- Predpostavki `splosna` se dajo izpolniti (a = 2 in a = −2). -/
example : (2 * 0 + 3 < (11 : ℝ) ↔ (0 : ℝ) < (11 - 3) / 2) ∧ (-2 * 0 + 4 < (10 : ℝ) ↔ (10 - 4) / -2 < (0 : ℝ)) :=
  ⟨(splosna 2 3 11 0).1 two_pos, (splosna (-2) 4 10 0).2 (by norm_num)⟩

/-! ## Zakaj se tega učimo, Razlaga 2–5 -/

/-- Zakaj se tega učimo: 6 + 4,5·x ≤ 33 velja pri 3, 5, 6 letvah, pri 7 ne (37,5 > 33).
trditev: MAT-SS-1/linearne-neenacbe#letve-uvod
besedilo: »Denarja je dovolj za $3$ letve, za $5$ in tudi za $6$, za $7$ pa ne več.« -/
theorem letve_uvod : (6 + 4.5 * 3 : ℝ) ≤ 33 ∧ (6 + 4.5 * 5 : ℝ) ≤ 33 ∧ (6 + 4.5 * 6 : ℝ) ≤ 33 ∧
    ¬ (6 + 4.5 * 7 : ℝ) ≤ 33 := by norm_num

/-- Razlaga 2: x + 1 > 3 ⇔ x > 2; 2,5, 3 in 10 so rešitve, 2 ni (3 > 3 ne drži).
trditev: MAT-SS-1/linearne-neenacbe#razlaga2
besedilo: »Pri $x + 1 > 3$ so rešitve $2{,}5$; $3$; $10$ … in sicer vsa števila, večja od $2$.« -/
theorem razlaga2 : (∀ x : ℝ, x + 1 > 3 ↔ x > 2) ∧ (2.5 : ℝ) + 1 > 3 ∧ (3 : ℝ) + 1 > 3 ∧ (10 : ℝ) + 1 > 3 ∧
    ¬ (2 : ℝ) + 1 > 3 := by
  refine ⟨fun x => lt_of_sub (by ring), by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Razlaga 2 (hitro preveri): x = 2 ni rešitev x + 1 > 3, ker je 2 + 1 = 3 in 3 > 3 ne drži.
trditev: MAT-SS-1/linearne-neenacbe#dve-ni
besedilo: »Ne: $3 > 3$ ne drži.« -/
theorem dve_ni : (2 + 1 : ℝ) = 3 ∧ ¬ (3 : ℝ) > 3 ∧ (2 : ℝ) ∉ {x : ℝ | x + 1 > 3} := by
  refine ⟨by norm_num, by norm_num, fun h => ?_⟩
  simp only [mem_ofPred_eq] at h; norm_num at h

/-- Razlaga 3, Premisli: −x > 3 ⇔ x < −3; −5 je rešitev (5 > 3), 0 ni.
trditev: MAT-SS-1/linearne-neenacbe#premisli-minus
besedilo: »$x = -5$ je rešitev, ker $5 > 3$. $x = 0$ ni, ker $0 > 3$ ne drži. Rešitve so torej števila **levo** od $-3$: $x < -3$.« -/
theorem premisli_minus (x : ℝ) : (-x > 3 ↔ x < -3) ∧ -(-5 : ℝ) > 3 ∧ ¬ -(0 : ℝ) > 3 := by
  refine ⟨lt_of_mul_neg (k := -1) (by norm_num) (by ring), by norm_num, by norm_num⟩

/-- Razlaga 3 (hitro preveri): −2x < 8 ⇔ x > −4.
trditev: MAT-SS-1/linearne-neenacbe#hitro-preveri
besedilo: »$x > -4$, ker deliš z negativnim številom.« -/
theorem hitro_preveri (x : ℝ) : -2 * x < 8 ↔ x > -4 := lt_of_mul_neg (k := -1 / 2) (by norm_num) (by ring)

/-- Razlaga 3, simulacija: −2x + 1 < 7 ⇔ x > −3; x = 0 je rešitev, x = −5 ni.
trditev: MAT-SS-1/linearne-neenacbe#simulacija
besedilo: »Neenačba $-2x + 1 < 7$ ima rešitev $x > -3$: znak se je pri deljenju z $-2$ obrnil. Z drsnikom »preizkusi x« preveri, da je $x = 0$ rešitev, $x = -5$ pa ne.« -/
theorem simulacija (x : ℝ) : (-2 * x + 1 < 7 ↔ x > -3) ∧ (-2 * 0 + 1 : ℝ) < 7 ∧ ¬ (-2 * (-5) + 1 : ℝ) < 7 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  calc -2 * x + 1 < 7 ↔ -2 * x < 6 := lt_of_sub (by ring)
    _ ↔ x > -3 := lt_of_mul_neg (k := -1 / 2) (by norm_num) (by ring)

/-- Razlaga 4, tabela: {x | x > a} = (a, ∞), {x | x ≥ a} = [a, ∞), {x | x < a} = (−∞, a), {x | x ≤ a} = (−∞, a];
krajišče a je v [a, ∞) in (−∞, a], ni pa v (a, ∞) in (−∞, a).
trditev: MAT-SS-1/linearne-neenacbe#intervali
besedilo: »| $x > a$ | $(a, \infty)$ | | $x \ge a$ | $[a, \infty)$ | | $x < a$ | $(-\infty, a)$ | | $x \le a$ | $(-\infty, a]$ |« -/
theorem intervali (a : ℝ) : {x : ℝ | x > a} = Ioi a ∧ {x : ℝ | x ≥ a} = Ici a ∧ {x : ℝ | x < a} = Iio a ∧
    {x : ℝ | x ≤ a} = Iic a ∧ a ∉ Ioi a ∧ a ∈ Ici a ∧ a ∉ Iio a ∧ a ∈ Iic a := by
  refine ⟨rfl, rfl, rfl, rfl, lt_irrefl a, le_refl a, lt_irrefl a, le_refl a⟩

/-- Razlaga 4, preglednica: rešitve x > a so (a, ∞): a je spodnje krajišče (natančna spodnja meja), ki ni v množici,
navzgor množica ni omejena.
trditev: MAT-SS-1/linearne-neenacbe#interval-vecji
besedilo: »| $x > a$ | $(a, \infty)$ |« -/
theorem interval_vecji (a : ℝ) : {x : ℝ | x > a} = Ioi a ∧ IsGLB {x : ℝ | x > a} a ∧ a ∉ Ioi a ∧
    ¬ BddAbove (Ioi a) := ⟨rfl, isGLB_Ioi, lt_irrefl a, not_bddAbove_Ioi a⟩

/-- Razlaga 4, preglednica: rešitve x ≥ a so [a, ∞): a je najmanjši element, navzgor množica ni omejena.
trditev: MAT-SS-1/linearne-neenacbe#interval-vecji-enak
besedilo: »| $x \ge a$ | $[a, \infty)$ |« -/
theorem interval_vecji_enak (a : ℝ) : {x : ℝ | x ≥ a} = Ici a ∧ IsLeast {x : ℝ | x ≥ a} a ∧
    ¬ BddAbove (Ici a) := ⟨rfl, isLeast_Ici, not_bddAbove_Ici a⟩

/-- Razlaga 4, preglednica: rešitve x < a so (−∞, a): a je zgornje krajišče (natančna zgornja meja), ki ni v množici,
navzdol množica ni omejena.
trditev: MAT-SS-1/linearne-neenacbe#interval-manjsi
besedilo: »| $x < a$ | $(-\infty, a)$ |« -/
theorem interval_manjsi (a : ℝ) : {x : ℝ | x < a} = Iio a ∧ IsLUB {x : ℝ | x < a} a ∧ a ∉ Iio a ∧
    ¬ BddBelow (Iio a) := ⟨rfl, isLUB_Iio, lt_irrefl a, not_bddBelow_Iio a⟩

/-- Razlaga 4, preglednica: rešitve x ≤ a so (−∞, a]: a je največji element, navzdol množica ni omejena.
trditev: MAT-SS-1/linearne-neenacbe#interval-manjsi-enak
besedilo: »| $x \le a$ | $(-\infty, a]$ |« -/
theorem interval_manjsi_enak (a : ℝ) : {x : ℝ | x ≤ a} = Iic a ∧ IsGreatest {x : ℝ | x ≤ a} a ∧
    ¬ BddBelow (Iic a) := ⟨rfl, isGreatest_Iic, not_bddBelow_Iic a⟩

/-- Razlaga 4: pri okroglem oklepaju (strogi znaki) krajišči a in b nista v množici: a < x < b, x > a, x < b.
trditev: MAT-SS-1/linearne-neenacbe#okrogli
besedilo: »**Oklepaj** $($ ali $)$ pomeni, da krajišče **ni** v množici (pri strogih znakih $<$, $>$)« -/
theorem okrogli (a b : ℝ) : a ∉ {x : ℝ | a < x ∧ x < b} ∧ b ∉ {x : ℝ | a < x ∧ x < b} ∧
    {x : ℝ | a < x ∧ x < b} = Ioo a b ∧ a ∉ {x : ℝ | x > a} ∧ b ∉ {x : ℝ | x < b} :=
  ⟨fun h => lt_irrefl a h.1, fun h => lt_irrefl b h.2, rfl, lt_irrefl a, lt_irrefl b⟩

/-- Razlaga 4: pri oglatem oklepaju (≤, ≥) sta krajišči a ≤ b v množici: a ≤ x ≤ b, x ≥ a, x ≤ b.
trditev: MAT-SS-1/linearne-neenacbe#oglati
besedilo: »**Oglati oklepaj** $[$ ali $]$ pomeni, da krajišče **je** v množici (pri $\le$, $\ge$)« -/
theorem oglati (a b : ℝ) (hab : a ≤ b) : a ∈ {x : ℝ | a ≤ x ∧ x ≤ b} ∧ b ∈ {x : ℝ | a ≤ x ∧ x ≤ b} ∧
    {x : ℝ | a ≤ x ∧ x ≤ b} = Icc a b ∧ a ∈ {x : ℝ | x ≥ a} ∧ b ∈ {x : ℝ | x ≤ b} :=
  ⟨⟨le_rfl, hab⟩, ⟨hab, le_rfl⟩, rfl, le_refl a, le_refl b⟩
/-- Predpostavka trditve `oglati` se da izpolniti ([0, 6]). -/
example := oglati 0 6 (by norm_num)

/-- Razlaga 4 (hitro preveri): rešitve x ≤ 7 so (−∞, 7]; 7 je največja rešitev, navzdol množica ni omejena.
trditev: MAT-SS-1/linearne-neenacbe#do-sedem
besedilo: »$x \le 7$? ($(-\infty, 7]$.)« -/
theorem do_sedem : {x : ℝ | x ≤ 7} = Iic 7 ∧ IsGreatest {x : ℝ | x ≤ 7} 7 ∧ ¬ BddBelow {x : ℝ | x ≤ 7} :=
  interval_manjsi_enak 7

/-- Razlaga 4 (hitro preveri), Ustno vprašanje 2, Ponovitev: x ≤ 7 je (−∞, 7]; x ≤ 3 je (−∞, 3], x > 3 je
(3, ∞); x > 4 je (4, ∞), x ≤ 4 je (−∞, 4].
trditev: MAT-SS-1/linearne-neenacbe#intervali-primeri
besedilo: »Rešitev neenačbe $x \le 3$ je na primer interval $(-\infty, 3]$, rešitev neenačbe $x > 3$ pa interval $(3, \infty)$.« -/
theorem intervali_primeri : {x : ℝ | x ≤ 7} = Iic 7 ∧ {x : ℝ | x ≤ 3} = Iic 3 ∧ {x : ℝ | x > 3} = Ioi 3 ∧
    {x : ℝ | x > 4} = Ioi 4 ∧ {x : ℝ | x ≤ 4} = Iic 4 := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Pogoste napake 3: rešitev x > 4 ni (−∞, 4), ampak (4, ∞).
trditev: MAT-SS-1/linearne-neenacbe#napacna-smer
besedilo: »Pri $x > 4$ rešitev ni $(-\infty, 4)$.« -/
theorem napacna_smer : Ioi (4 : ℝ) ≠ Iio 4 := by
  intro h
  have : (5 : ℝ) ∈ Ioi 4 := by norm_num
  rw [h] at this; norm_num at this

/-- Razlaga 5: 0·x < 5 velja za vsak x (rešitev ℝ), 0·x > 5 za noben x.
trditev: MAT-SS-1/linearne-neenacbe#razlaga5
besedilo: »Če je resnična, je rešitev vsako realno število $(-\infty, \infty)$; če ni, rešitev ni (prazna množica).« -/
theorem razlaga5 : {x : ℝ | 0 * x < 5} = univ ∧ {x : ℝ | 0 * x > 5} = ∅ := by
  constructor
  · ext x; simp
  · ext x; simp

/-- Razlaga 5, Premisli: 2x + 1 < 2x − 3 nima rešitve; leva stran je vedno za 4 večja.
trditev: MAT-SS-1/linearne-neenacbe#premisli-brez
besedilo: »Nima. Ko na obeh straneh odšteješ $2x$, ostane $1 < -3$, kar ni res za noben $x$. Leva stran je pri vsakem $x$ za $4$ večja od desne.« -/
theorem premisli_brez (x : ℝ) : (2 * x + 1) - (2 * x - 3) = 4 ∧ ¬ (2 * x + 1 < 2 * x - 3) := by
  refine ⟨by ring, fun h => ?_⟩
  linarith

/-- Ustno vprašanje 3, RACUN: x + 2 < x nima rešitve (2 < 0), x + 2 > x reši vsako realno število (2 > 0).
trditev: MAT-SS-1/linearne-neenacbe#ustno3
besedilo: »Pri neenačbi $x + 2 < x$ po odštevanju $x$ dobimo $2 < 0$, kar ni res, zato neenačba nima rešitve. Pri neenačbi $x + 2 > x$ dobimo $2 > 0$, kar je vedno res, zato jo reši vsako realno število.« -/
theorem ustno3 : {x : ℝ | x + 2 < x} = ∅ ∧ {x : ℝ | x + 2 > x} = univ := by
  constructor
  · ext x; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_lt]; linarith
  · ext x; simp only [mem_ofPred_eq, mem_univ, iff_true]; linarith

/-! ## Rešeni primeri -/

/-- Primer 1, pravilo: p < q ⇔ p − c < q − c; za a > 0 je ax < b ⇔ x < b/a.
trditev: MAT-SS-1/linearne-neenacbe#formula1
besedilo: »Odštevanje istega števila in deljenje s pozitivnim številom znaka ne spremenita: iz $ax < b$ sledi $x < \dfrac{b}{a}$, če je $a > 0$.« -/
theorem formula1 (a b x : ℝ) (ha : 0 < a) : (∀ p q c : ℝ, p < q ↔ p - c < q - c) ∧
    (a * x < b ↔ x < b / a) :=
  ⟨fun p q c => lt_of_sub (by ring), by rw [lt_div_iff₀ ha, mul_comm]⟩
/-- Predpostavka trditve `formula1` se da izpolniti (2x < 8 pri x = 0). -/
example := formula1 2 8 0 two_pos

/-- Primer 1, 1. korak: na obeh straneh 2x + 3 < 11 odštejemo 3.
trditev: MAT-SS-1/linearne-neenacbe#primer1-k1
besedilo: »Odštejemo $3$ na obeh straneh, da ločimo člen z $x$: $2x < 8$.« -/
theorem primer1_k1 (x : ℝ) : (2 * x + 3 < 11 ↔ 2 * x + 3 - 3 < 11 - 3) ∧
    (2 * x + 3 - 3 < 11 - 3 ↔ 2 * x < 8) := ⟨lt_of_sub (by ring), lt_of_sub (by ring)⟩

/-- Primer 1, 2. korak: 2 > 0, zato 2x < 8 ⇔ 2x/2 < 8/2 ⇔ x < 4 (znak ostane).
trditev: MAT-SS-1/linearne-neenacbe#primer1-k2
besedilo: »Delimo z $2$. Ker je $2$ pozitivno število, se znak **ne** obrne: $x < 4$.« -/
theorem primer1_k2 (x : ℝ) : (0 : ℝ) < 2 ∧ (2 * x < 8 ↔ 2 * x / 2 < 8 / 2) ∧ (2 * x / 2 < 8 / 2 ↔ x < 4) :=
  ⟨two_pos, lt_of_mul (k := 1 / 2) (by norm_num) (by ring), lt_of_sub (by ring)⟩

/-- Primer 1: 2x + 3 < 11 ⇔ 2x < 8 ⇔ x < 4, množica rešitev je (−∞, 4).
trditev: MAT-SS-1/linearne-neenacbe#primer1
besedilo: »Odgovor: rešitve so vsa realna števila, manjša od $4$, torej interval $(-\infty, 4)$.« -/
theorem primer1 : (∀ x : ℝ, 2 * x + 3 < 11 ↔ x < 4) ∧ {x : ℝ | 2 * x + 3 < 11} = Iio 4 := by
  have h : ∀ x : ℝ, 2 * x + 3 < 11 ↔ x < 4 := fun x => by
    calc 2 * x + 3 < 11 ↔ 2 * x < 8 := lt_of_sub (by ring)
      _ ↔ x < 4 := lt_of_mul (k := 1 / 2) (by norm_num) (by ring)
  exact ⟨h, Set.ext h⟩

/-- Primer 1, preizkus: x = 0 da 3 < 11, x = 4 da 11 < 11, kar ne drži.
trditev: MAT-SS-1/linearne-neenacbe#primer1-preizkus
besedilo: »Preizkus: $x = 0$ da $3 < 11$ ✓. $x = 4$ da $11 < 11$, kar ne drži, zato $4$ ni rešitev ✓.« -/
theorem primer1_preizkus : (2 * 0 + 3 : ℝ) < 11 ∧ ¬ (2 * 4 + 3 : ℝ) < 11 := by norm_num

/-- Primer 2, pravilo: za a < 0 je ax ≤ b ⇔ x ≥ b/a.
trditev: MAT-SS-1/linearne-neenacbe#formula2
besedilo: »Deljenje z negativnim številom obrne znak: iz $ax \le b$ sledi $x \ge \dfrac{b}{a}$, če je $a < 0$.« -/
theorem formula2 (a b x : ℝ) (ha : a < 0) : a * x ≤ b ↔ x ≥ b / a := by
  rw [ge_iff_le, div_le_iff_of_neg ha, mul_comm]
/-- Predpostavka trditve `formula2` se da izpolniti (−3x ≤ 9 pri x = 0). -/
example := formula2 (-3) 9 0 (by norm_num)

/-- Primer 2, 1. korak: na obeh straneh 5 − 3x ≤ 14 odštejemo 5.
trditev: MAT-SS-1/linearne-neenacbe#primer2-k1
besedilo: »Odštejemo $5$: $-3x \le 9$.« -/
theorem primer2_k1 (x : ℝ) : (5 - 3 * x ≤ 14 ↔ 5 - 3 * x - 5 ≤ 14 - 5) ∧
    (5 - 3 * x - 5 ≤ 14 - 5 ↔ -3 * x ≤ 9) := ⟨le_of_sub (by ring), le_of_sub (by ring)⟩

/-- Primer 2, 2. korak: −3 < 0, zato −3x ≤ 9 ⇔ −3x/(−3) ≥ 9/(−3) ⇔ x ≥ −3 (znak se obrne).
trditev: MAT-SS-1/linearne-neenacbe#primer2-k2
besedilo: »Delimo z $-3$. Ker delimo z negativnim številom, se znak **obrne**: $x \ge -3$.« -/
theorem primer2_k2 (x : ℝ) : (-3 : ℝ) < 0 ∧ (-3 * x ≤ 9 ↔ -3 * x / -3 ≥ 9 / -3) ∧
    (-3 * x / -3 ≥ 9 / -3 ↔ x ≥ -3) :=
  ⟨by norm_num, le_of_mul_neg (k := -1 / 3) (by norm_num) (by ring), le_of_sub (by ring)⟩

/-- Primer 2: 5 − 3x ≤ 14 ⇔ −3x ≤ 9 ⇔ x ≥ −3, množica rešitev je [−3, ∞).
trditev: MAT-SS-1/linearne-neenacbe#primer2
besedilo: »Odgovor: rešitev je interval $[-3, \infty)$.« -/
theorem primer2 : (∀ x : ℝ, 5 - 3 * x ≤ 14 ↔ x ≥ -3) ∧ {x : ℝ | 5 - 3 * x ≤ 14} = Ici (-3) := by
  have h : ∀ x : ℝ, 5 - 3 * x ≤ 14 ↔ x ≥ -3 := fun x => by
    calc 5 - 3 * x ≤ 14 ↔ -3 * x ≤ 9 := le_of_sub (by ring)
      _ ↔ x ≥ -3 := le_of_mul_neg (k := -1 / 3) (by norm_num) (by ring)
  exact ⟨h, Set.ext h⟩

/-- Primer 2, 3. korak: rešitve 5 − 3x ≤ 14 so [−3, ∞), −3 je (najmanjša) rešitev.
trditev: MAT-SS-1/linearne-neenacbe#primer2-k3
besedilo: »Interval: $[-3, \infty)$. Znak je $\ge$, zato je $-3$ rešitev (poln krožec).« -/
theorem primer2_k3 : {x : ℝ | 5 - 3 * x ≤ 14} = Ici (-3) ∧ IsLeast {x : ℝ | 5 - 3 * x ≤ 14} (-3) := by
  rw [primer2.2]; exact ⟨rfl, isLeast_Ici⟩

/-- Primer 2, preizkus: x = −3 da 5 + 9 = 14 ≤ 14, x = 0 da 5 ≤ 14, x = −4 da 17 ≤ 14, kar ne drži.
trditev: MAT-SS-1/linearne-neenacbe#primer2-preizkus
besedilo: »Preizkus: $x = -3$ da $5 + 9 = 14 \le 14$ ✓. $x = 0$ da $5 \le 14$ ✓. $x = -4$ da $5 + 12 = 17 \le 14$ ne drži, zato $-4$ ni rešitev ✓.« -/
theorem primer2_preizkus : (5 - 3 * (-3) : ℝ) = 5 + 9 ∧ (5 + 9 : ℝ) ≤ 14 ∧ (5 - 3 * 0 : ℝ) ≤ 14 ∧
    (5 - 3 * (-4) : ℝ) = 17 ∧ ¬ (17 : ℝ) ≤ 14 := by norm_num

/-- Primer 3, obrazec: račun za n letev (dostava in n-krat cena) ne presega denarja natanko tedaj, ko je
dostava + cena·n ≤ denar; število letev je n ≥ 0.
trditev: MAT-SS-1/linearne-neenacbe#letve-obrazec
besedilo: »dostava $+$ cena letve $\cdot\, x \le$ denar, pri tem $x \ge 0$« -/
theorem letve_obrazec (dostava cena denar : ℝ) (n : ℕ) :
    (dostava + ∑ _i ∈ Finset.range n, cena ≤ denar ↔ dostava + cena * n ≤ denar) ∧ (0 : ℝ) ≤ n := by
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm]
  exact ⟨trivial, Nat.cast_nonneg n⟩

/-- Primer 3, 1. korak: če je x število letev (naravno število ali 0), je x ≥ 0; −1 ni število letev.
trditev: MAT-SS-1/linearne-neenacbe#letve-neznanka
besedilo: »Naj bo $x$ število letev. Velja $x \ge 0$, saj negativnega števila letev ni.« -/
theorem letve_neznanka : (∀ x : ℝ, (∃ n : ℕ, (n : ℝ) = x) → x ≥ 0) ∧ ¬ ∃ n : ℕ, (n : ℝ) = -1 := by
  have h : ∀ x : ℝ, (∃ n : ℕ, (n : ℝ) = x) → x ≥ 0 := by rintro x ⟨n, rfl⟩; exact Nat.cast_nonneg n
  exact ⟨h, fun hn => by have := h (-1) hn; norm_num at this⟩
/-- Predpostavka trditve `letve_neznanka` se da izpolniti (6 letev). -/
example := letve_neznanka.1 6 ⟨6, by norm_num⟩

/-- Primer 3, 2. korak: račun za x letev po 4,50 € z dostavo 6 € je 6 + 4,5x in ne preseže 33 natanko tedaj, ko je
6 + 4,5x ≤ 33.
trditev: MAT-SS-1/linearne-neenacbe#letve-neenacba
besedilo: »Račun je $6 + 4{,}5x$ in ne sme preseči $33$, torej $6 + 4{,}5x \le 33$« -/
theorem letve_neenacba (x : ℕ) : (6 : ℝ) + ∑ _i ∈ Finset.range x, (4.5 : ℝ) = 6 + 4.5 * x ∧
    (¬ (6 : ℝ) + ∑ _i ∈ Finset.range x, (4.5 : ℝ) > 33 ↔ (6 : ℝ) + 4.5 * x ≤ 33) := by
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm, not_lt, true_and]

/-- Primer 3, 3. korak: 6 + 4,5x ≤ 33 ⇔ 4,5x ≤ 33 − 6 = 27.
trditev: MAT-SS-1/linearne-neenacbe#letve-k3
besedilo: »Odštejemo $6$, da ostane le člen z $x$: $4{,}5x \le 27$.« -/
theorem letve_k3 (x : ℝ) : 6 + 4.5 * x ≤ 33 ↔ 4.5 * x ≤ 27 := le_of_sub (by ring)

/-- Primer 3, 4. korak: 4,5 > 0, zato 4,5x ≤ 27 ⇔ x ≤ 27/4,5 = 6.
trditev: MAT-SS-1/linearne-neenacbe#letve-k4
besedilo: »Delimo s $4{,}5$, ki je pozitivno, zato znak ostane: $x \le 6$.« -/
theorem letve_k4 (x : ℝ) : (0 : ℝ) < 4.5 ∧ (4.5 * x ≤ 27 ↔ x ≤ 27 / 4.5) ∧ (27 / 4.5 : ℝ) = 6 :=
  ⟨by norm_num, by rw [le_div_iff₀ (by norm_num), mul_comm], by norm_num⟩

/-- Primer 3, 5. korak: x ≥ 0 in x ≤ 6 skupaj da interval [0, 6].
trditev: MAT-SS-1/linearne-neenacbe#letve-k5
besedilo: »Upoštevamo še $x \ge 0$: matematična rešitev je interval $[0, 6]$.« -/
theorem letve_k5 : {x : ℝ | x ≥ 0 ∧ x ≤ 6} = Icc 0 6 ∧ {x : ℝ | x ≥ 0 ∧ 6 + 4.5 * x ≤ 33} = Icc 0 6 := by
  refine ⟨rfl, Set.ext fun x => ?_⟩
  have h : 6 + 4.5 * x ≤ 33 ↔ x ≤ 6 := by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  simp only [mem_ofPred_eq, mem_Icc, h, ge_iff_le]

/-- Primer 3, preizkus: 6 + 4,5·6 = 33 ≤ 33, 6 + 4,5·7 = 37,5 > 33.
trditev: MAT-SS-1/linearne-neenacbe#letve-k7
besedilo: »Preizkus: pri $6$ letvah je račun $6 + 4{,}5 \cdot 6 = 33\,\text{€}$, kar še gre. Pri $7$ bi bil $37{,}5\,\text{€}$.« -/
theorem letve_k7 : (6 + 4.5 * 6 : ℝ) = 33 ∧ ¬ (6 + 4.5 * 6 : ℝ) > 33 ∧ (6 + 4.5 * 7 : ℝ) = 37.5 ∧
    (6 + 4.5 * 7 : ℝ) > 33 := by norm_num

/-- Primer 3: 6 + 4,5x ≤ 33 ⇔ 4,5x ≤ 27 ⇔ x ≤ 6; z x ≥ 0 je rešitev [0, 6]; med celimi števili letev je največ 6
(račun pri 6 letvah je 33 €, pri 7 pa 37,5 €).
trditev: MAT-SS-1/linearne-neenacbe#primer3
besedilo: »**Odgovor.** Naročiš lahko največ $6$ letev.« -/
theorem primer3 : (∀ x : ℝ, 6 + 4.5 * x ≤ 33 ↔ x ≤ 6) ∧ {x : ℝ | 0 ≤ x ∧ 6 + 4.5 * x ≤ 33} = Icc 0 6 ∧
    IsGreatest {n : ℕ | (6 : ℝ) + 4.5 * n ≤ 33} 6 ∧ (6 + 4.5 * 6 : ℝ) = 33 ∧ (6 + 4.5 * 7 : ℝ) = 37.5 := by
  have h : ∀ x : ℝ, 6 + 4.5 * x ≤ 33 ↔ x ≤ 6 := fun x => by
    calc 6 + 4.5 * x ≤ 33 ↔ 4.5 * x ≤ 27 := by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
      _ ↔ x ≤ 6 := by constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  refine ⟨h, ?_, ⟨by norm_num, fun n hn => ?_⟩, by norm_num, by norm_num⟩
  · ext x; simp only [mem_ofPred_eq, mem_Icc, h]
  · have : (n : ℝ) ≤ 6 := (h n).mp hn
    exact_mod_cast this

/-- Primer 4, pravilo: a(x − b) = ax − ab; pri deljenju neenačbe p ≥ q z negativnim c dobimo p/c ≤ q/c.
trditev: MAT-SS-1/linearne-neenacbe#formula4
besedilo: »$a(x - b) = ax - ab$; pri deljenju z negativnim številom se znak obrne.« -/
theorem formula4 (a b x : ℝ) : a * (x - b) = a * x - a * b ∧
    ∀ p q c : ℝ, c < 0 → (p ≥ q ↔ p / c ≤ q / c) :=
  ⟨by ring, fun _ _ _ hc => le_of_mul_neg (one_div_neg.mpr hc) (by ring)⟩
/-- Predpostavka trditve `formula4` se da izpolniti (p = −2·(−6), q = 10, c = −2). -/
example := (formula4 3 2 (-5)).2 12 10 (-2) (by norm_num)

/-- Primer 4, 1. korak: 3(x − 2) = 3x − 6.
trditev: MAT-SS-1/linearne-neenacbe#primer4-k1
besedilo: »Odpravimo oklepaj, da so vsi členi vidni: $3x - 6 \ge 5x + 4$.« -/
theorem primer4_k1 (x : ℝ) : 3 * (x - 2) = 3 * x - 6 ∧ (3 * (x - 2) ≥ 5 * x + 4 ↔ 3 * x - 6 ≥ 5 * x + 4) :=
  ⟨by ring, le_of_sub (by ring)⟩

/-- Primer 4, 2. korak: 3x − 6 ≥ 5x + 4 ⇔ 3x − 5x ≥ 4 + 6 ⇔ −2x ≥ 10.
trditev: MAT-SS-1/linearne-neenacbe#primer4-k2
besedilo: »Člene z $x$ zberemo levo, števila desno: $3x - 5x \ge 4 + 6$, torej $-2x \ge 10$.« -/
theorem primer4_k2 (x : ℝ) : (3 * x - 6 ≥ 5 * x + 4 ↔ 3 * x - 5 * x ≥ 4 + 6) ∧
    (3 * x - 5 * x ≥ 4 + 6 ↔ -2 * x ≥ 10) := ⟨le_of_sub (by ring), le_of_sub (by ring)⟩

/-- Primer 4: 3(x − 2) ≥ 5x + 4 ⇔ 3x − 6 ≥ 5x + 4 ⇔ 3x − 5x ≥ 4 + 6 ⇔ −2x ≥ 10 ⇔ x ≤ −5, rešitev (−∞, −5].
trditev: MAT-SS-1/linearne-neenacbe#primer4
besedilo: »Delimo z $-2$, zato se znak obrne: $x \le -5$. Interval je $(-\infty, -5]$, krajišče $-5$ je vključeno.« -/
theorem primer4 : (∀ x : ℝ, 3 * (x - 2) ≥ 5 * x + 4 ↔ x ≤ -5) ∧ {x : ℝ | 3 * (x - 2) ≥ 5 * x + 4} = Iic (-5) := by
  have h : ∀ x : ℝ, 3 * (x - 2) ≥ 5 * x + 4 ↔ x ≤ -5 := fun x => by
    calc 3 * (x - 2) ≥ 5 * x + 4 ↔ 3 * x - 6 ≥ 5 * x + 4 := le_of_sub (by ring)
      _ ↔ 3 * x - 5 * x ≥ 4 + 6 := le_of_sub (by ring)
      _ ↔ -2 * x ≥ 10 := le_of_sub (by ring)
      _ ↔ x ≤ -5 := le_of_mul_neg (k := -1 / 2) (by norm_num) (by ring)
  exact ⟨h, Set.ext h⟩

/-- Primer 4, preizkus: pri x = −5 sta obe strani −21.
trditev: MAT-SS-1/linearne-neenacbe#primer4-preizkus
besedilo: »Preizkus: pri $x = -5$ sta obe strani $-21$ ✓.« -/
theorem primer4_preizkus : (3 * (-5 - 2) : ℝ) = -21 ∧ (5 * (-5) + 4 : ℝ) = -21 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 1, Ponovitev: −2x < 6 ⇔ x > −3 (ne x < −3: x = −4 izpolni x < −3, ni pa rešitev).
trditev: MAT-SS-1/linearne-neenacbe#napaka-obrnitev
besedilo: »Iz $-2x < 6$ sledi $x > -3$, ne $x < -3$.« -/
theorem napaka_obrnitev : (∀ x : ℝ, -2 * x < 6 ↔ x > -3) ∧ (-4 : ℝ) < -3 ∧ ¬ (-2 * (-4) : ℝ) < 6 := by
  refine ⟨fun x => lt_of_mul_neg (k := -1 / 2) (by norm_num) (by ring), by norm_num, by norm_num⟩

/-- Pogoste napake 2: pri x < a in x > a krajišče a ni rešitev (interval (−∞, a), (a, ∞)), pri x ≤ a in x ≥ a je
rešitev (interval (−∞, a], [a, ∞)).
trditev: MAT-SS-1/linearne-neenacbe#napaka-oklepaj
besedilo: »Pri $<$ in $>$ krajišče ni rešitev, zato okrogel oklepaj; pri $\le$ in $\ge$ oglati.« -/
theorem napaka_oklepaj (a : ℝ) : (a ∉ {x : ℝ | x < a} ∧ {x : ℝ | x < a} = Iio a) ∧
    (a ∉ {x : ℝ | x > a} ∧ {x : ℝ | x > a} = Ioi a) ∧ (a ∈ {x : ℝ | x ≤ a} ∧ {x : ℝ | x ≤ a} = Iic a) ∧
    (a ∈ {x : ℝ | x ≥ a} ∧ {x : ℝ | x ≥ a} = Ici a) :=
  ⟨⟨lt_irrefl a, rfl⟩, ⟨lt_irrefl a, rfl⟩, ⟨le_refl a, rfl⟩, ⟨le_refl a, rfl⟩⟩

/-- Pogoste napake 4: neenačba ax + b < c (a ≠ 0) ima neskončno rešitev, zato množica rešitev ni {y} za noben y; pri
2x + 3 < 11 rešitev ni zapis x = 4.
trditev: MAT-SS-1/linearne-neenacbe#napaka-enacba
besedilo: »Rešitev ni eno število, ampak množica. Zapis $x = 4$ pri neenačbi je napačen.« -/
theorem napaka_enacba : (∀ a b c : ℝ, a ≠ 0 → {x : ℝ | a * x + b < c}.Infinite ∧
    ∀ y, {x : ℝ | a * x + b < c} ≠ {y}) ∧ {x : ℝ | 2 * x + 3 < 11} ≠ {4} := by
  have h : ∀ a b c : ℝ, a ≠ 0 → {x : ℝ | a * x + b < c}.Infinite := fun a b c ha => by
    rcases lt_or_gt_of_ne ha with h | h
    · rw [show {x : ℝ | a * x + b < c} = Ioi ((c - b) / a) from Set.ext fun x => (splosna a b c x).2 h]
      exact Ioi_infinite _
    · rw [show {x : ℝ | a * x + b < c} = Iio ((c - b) / a) from Set.ext fun x => (splosna a b c x).1 h]
      exact Iio_infinite _
  have k : ∀ a b c : ℝ, a ≠ 0 → ∀ y, {x : ℝ | a * x + b < c} ≠ {y} := fun a b c ha y e =>
    h a b c ha (e ▸ finite_singleton y)
  exact ⟨fun a b c ha => ⟨h a b c ha, k a b c ha⟩, k 2 3 11 two_ne_zero 4⟩
/-- Predpostavka trditve `napaka_enacba` se da izpolniti (5 − 3x < 14). -/
example := napaka_enacba.1 (-3) 5 14 (by norm_num)

/-- Pogoste napake 5: pri celih kosih iz x ≤ 10,5 sledi največ 10, ne 11 (11 > 10,5).
trditev: MAT-SS-1/linearne-neenacbe#napaka-zaokrozevanje
besedilo: »Iz $x \le 10{,}5$ pri celih kosih sledi največ $10$, ne $11$: pri $11$ bi bil pogoj že prekršen.« -/
theorem napaka_zaokrozevanje : IsGreatest {n : ℕ | (n : ℝ) ≤ 10.5} 10 ∧ ¬ ((11 : ℕ) : ℝ) ≤ 10.5 := by
  refine ⟨⟨by norm_num, fun n hn => ?_⟩, by norm_num⟩
  have h : (n : ℝ) < 11 := by simp only [mem_ofPred_eq] at hn; linarith
  exact Nat.lt_succ_iff.mp (by exact_mod_cast h)

/-! ## Povzetek in Ponovitev -/

/-- Povzetek: neenačbo px + q < rx + s (enako >, ≤, ≥) prevedemo na obliko ax + b < c z a = p − r, b = q, c = s.
trditev: MAT-SS-1/linearne-neenacbe#povzetek-oblika
besedilo: »**Linearna neenačba** ima obliko $ax + b < c$ (ali z znakom $>$, $\le$, $\ge$).« -/
theorem povzetek_oblika (p q r s x : ℝ) : (p * x + q < r * x + s ↔ (p - r) * x + q < s) ∧
    (p * x + q > r * x + s ↔ (p - r) * x + q > s) ∧ (p * x + q ≤ r * x + s ↔ (p - r) * x + q ≤ s) ∧
    (p * x + q ≥ r * x + s ↔ (p - r) * x + q ≥ s) :=
  ⟨lt_of_sub (by ring), lt_of_sub (by ring), le_of_sub (by ring), le_of_sub (by ring)⟩

/-- Povzetek: pri ≤ in ≥ je krajišče rešitev, zato oglati oklepaj: (−∞, a] in [a, ∞).
trditev: MAT-SS-1/linearne-neenacbe#povzetek-oglati
besedilo: »Oglati oklepaj pišemo pri $\le$, $\ge$.« -/
theorem povzetek_oglati (a : ℝ) : ({x : ℝ | x ≤ a} = Iic a ∧ a ∈ Iic a) ∧ ({x : ℝ | x ≥ a} = Ici a ∧ a ∈ Ici a) :=
  ⟨⟨rfl, le_refl a⟩, ⟨rfl, le_refl a⟩⟩

/-- Ponovitev: množenje in deljenje s c > 0 ohrani znak (< in ≤).
trditev: MAT-SS-1/linearne-neenacbe#ponovitev-poz
besedilo: »Množenje ali deljenje s $c > 0$: znak ostane« -/
theorem ponovitev_poz (a b c : ℝ) (hc : c > 0) : (a < b ↔ a * c < b * c) ∧ (a < b ↔ a / c < b / c) ∧
    (a ≤ b ↔ a * c ≤ b * c) ∧ (a ≤ b ↔ a / c ≤ b / c) :=
  ⟨lt_of_mul hc (by ring), lt_of_mul (one_div_pos.mpr hc) (by ring), le_of_mul hc (by ring),
    le_of_mul (one_div_pos.mpr hc) (by ring)⟩
/-- Predpostavka trditve `ponovitev_poz` se da izpolniti (2 < 5, c = 3). -/
example := ponovitev_poz 2 5 3 (by norm_num)

/-- Ponovitev: s c < 0 se znak obrne; iz −2x < 6 sledi (in je enakovredno) x > −3.
trditev: MAT-SS-1/linearne-neenacbe#ponovitev-neg
besedilo: »S $c < 0$ se znak obrne: $-2x < 6 \Rightarrow x > -3$« -/
theorem ponovitev_neg : (∀ a b c : ℝ, c < 0 → (a < b ↔ a * c > b * c) ∧ (a < b ↔ a / c > b / c)) ∧
    ∀ x : ℝ, (-2 * x < 6 ↔ x > -3) :=
  ⟨fun a b c hc => ⟨(negativno a b c hc).1, (negativno a b c hc).2.1⟩,
    fun x => lt_of_mul_neg (k := -1 / 2) (by norm_num) (by ring)⟩
/-- Predpostavka trditve `ponovitev_neg` se da izpolniti (−2x < 6 pri x = 0, c = −2). -/
example := ponovitev_neg.1 0 6 (-2) (by norm_num)

/-- Ponovitev: x > 4 je (4, ∞) brez krajišča 4, x ≤ 4 je (−∞, 4] s krajiščem 4; množici sta komplementarni.
trditev: MAT-SS-1/linearne-neenacbe#ponovitev-intervala
besedilo: »$x > 4$: $(4, \infty)$; $x \le 4$: $(-\infty, 4]$« -/
theorem ponovitev_intervala : {x : ℝ | x > 4} = Ioi 4 ∧ (4 : ℝ) ∉ Ioi 4 ∧ {x : ℝ | x ≤ 4} = Iic 4 ∧
    (4 : ℝ) ∈ Iic 4 ∧ (Ioi (4 : ℝ))ᶜ = Iic 4 := ⟨rfl, lt_irrefl 4, rfl, le_refl 4, compl_Ioi⟩

/-- Ponovitev, Pazi na: pri <, > krajišče ni rešitev, pri ≤, ≥ je; množice x > a, x ≥ a navzgor (∞) in x < a, x ≤ a
navzdol (−∞) niso omejene, zato tam ni krajišča (največjega oz. najmanjšega elementa).
trditev: MAT-SS-1/linearne-neenacbe#ponovitev-oklepaja
besedilo: »Okrogel oklepaj pri $<$, $>$ in $\pm\infty$, oglati pri $\le$, $\ge$.« -/
theorem ponovitev_oklepaja (a : ℝ) : a ∉ {x : ℝ | x < a} ∧ a ∉ {x : ℝ | x > a} ∧ a ∈ {x : ℝ | x ≤ a} ∧
    a ∈ {x : ℝ | x ≥ a} ∧ ¬ BddAbove {x : ℝ | x > a} ∧ ¬ BddAbove {x : ℝ | x ≥ a} ∧
    ¬ BddBelow {x : ℝ | x < a} ∧ ¬ BddBelow {x : ℝ | x ≤ a} :=
  ⟨lt_irrefl a, lt_irrefl a, le_refl a, le_refl a, not_bddAbove_Ioi a, not_bddAbove_Ici a, not_bddBelow_Iio a,
    not_bddBelow_Iic a⟩

/-- Ponovitev, Pazi na: rešitve x > 4 so (4, ∞): 4 je spodnje krajišče, navzgor množica ni omejena.
trditev: MAT-SS-1/linearne-neenacbe#ponovitev-smer
besedilo: »$x > 4$ je $(4, \infty)$« -/
theorem ponovitev_smer : {x : ℝ | x > 4} = Ioi 4 ∧ IsGLB {x : ℝ | x > 4} 4 ∧ ¬ BddAbove {x : ℝ | x > 4} :=
  ⟨rfl, isGLB_Ioi, not_bddAbove_Ioi 4⟩

/-! ## Za maturo -/

/-- Naloga 1, 1. korak: množenje s 6 > 0 ohrani znak; (x − 1)/3·6 = 2(x − 1), (x + 2)/2·6 = 3(x + 2).
trditev: MAT-SS-1/linearne-neenacbe#naloga1-k1
besedilo: »Pomnožimo s pozitivnim številom $6$, znak ostane: $2(x - 1) - 3(x + 2) \ge x - 6$.« -/
theorem naloga1_k1 (x : ℝ) : (0 : ℝ) < 6 ∧ 6 * ((x - 1) / 3 - (x + 2) / 2) = 2 * (x - 1) - 3 * (x + 2) ∧
    ((x - 1) / 3 - (x + 2) / 2 ≥ x / 6 - 1 ↔ 2 * (x - 1) - 3 * (x + 2) ≥ x - 6) :=
  ⟨by norm_num, by ring, le_of_mul (k := 6) (by norm_num) (by ring)⟩

/-- Naloga 1, 2. korak: 2x − 2 − 3x − 6 ≥ x − 6 ⇔ −x − 8 ≥ x − 6 ⇔ −2x ≥ 2.
trditev: MAT-SS-1/linearne-neenacbe#naloga1-k2
besedilo: »Odpremo oklepaje: $2x - 2 - 3x - 6 \ge x - 6$, torej $-x - 8 \ge x - 6$ in $-2x \ge 2$.« -/
theorem naloga1_k2 (x : ℝ) :
    (2 * (x - 1) - 3 * (x + 2) ≥ x - 6 ↔ 2 * x - 2 - 3 * x - 6 ≥ x - 6) ∧
    (2 * x - 2 - 3 * x - 6 ≥ x - 6 ↔ -x - 8 ≥ x - 6) ∧ (-x - 8 ≥ x - 6 ↔ -2 * x ≥ 2) :=
  ⟨le_of_sub (by ring), le_of_sub (by ring), le_of_sub (by ring)⟩

/-- Naloga 1: (x − 1)/3 − (x + 2)/2 ≥ x/6 − 1 ⇔ 2(x − 1) − 3(x + 2) ≥ x − 6 ⇔ 2x − 2 − 3x − 6 ≥ x − 6
⇔ −x − 8 ≥ x − 6 ⇔ −2x ≥ 2 ⇔ x ≤ −1; rešitev (−∞, −1].
trditev: MAT-SS-1/linearne-neenacbe#naloga1
besedilo: »Delimo z negativnim številom $-2$, zato se znak obrne: $x \le -1$.« -/
theorem naloga1 : (∀ x : ℝ, (x - 1) / 3 - (x + 2) / 2 ≥ x / 6 - 1 ↔ x ≤ -1) ∧
    {x : ℝ | (x - 1) / 3 - (x + 2) / 2 ≥ x / 6 - 1} = Iic (-1) := by
  have h : ∀ x : ℝ, (x - 1) / 3 - (x + 2) / 2 ≥ x / 6 - 1 ↔ x ≤ -1 := fun x => by
    calc (x - 1) / 3 - (x + 2) / 2 ≥ x / 6 - 1 ↔ 2 * (x - 1) - 3 * (x + 2) ≥ x - 6 :=
          le_of_mul (k := 6) (by norm_num) (by ring)
      _ ↔ 2 * x - 2 - 3 * x - 6 ≥ x - 6 := le_of_sub (by ring)
      _ ↔ -x - 8 ≥ x - 6 := le_of_sub (by ring)
      _ ↔ -2 * x ≥ 2 := le_of_sub (by ring)
      _ ↔ x ≤ -1 := le_of_mul_neg (k := -1 / 2) (by norm_num) (by ring)
  exact ⟨h, Set.ext h⟩

/-- Naloga 1, preizkus: pri x = −1 sta strani −2/3 − 1/2 = −7/6 in −1/6 − 1 = −7/6; pri x = 0 je leva stran
−1/3 − 1 = −4/3, kar ni ≥ −1.
trditev: MAT-SS-1/linearne-neenacbe#naloga1-preizkus
besedilo: »Preizkus: pri $x = -1$ je leva stran $-\dfrac{2}{3} - \dfrac{1}{2} = -\dfrac{7}{6}$ in desna $-\dfrac{1}{6} - 1 = -\dfrac{7}{6}$, zato je $-1$ rešitev. Pri $x = 0$ dobimo $-\dfrac{1}{3} - 1 = -\dfrac{4}{3}$, kar ni večje ali enako $-1$, zato $0$ ni rešitev.« -/
theorem naloga1_preizkus : ((-1 - 1) / 3 - (-1 + 2) / 2 : ℝ) = -2 / 3 - 1 / 2 ∧ (-2 / 3 - 1 / 2 : ℝ) = -7 / 6 ∧
    ((-1) / 6 - 1 : ℝ) = -7 / 6 ∧ ((0 - 1) / 3 - (0 + 2) / 2 : ℝ) = -1 / 3 - 1 ∧ (-1 / 3 - 1 : ℝ) = -4 / 3 ∧
    ¬ (-4 / 3 : ℝ) ≥ 0 / 6 - 1 := by norm_num

/-- Naloga 2 a): dobiček 11,70x − (1350 + 4,20x) = 11,70x − 4,20x − 1350 = 7,50x − 1350.
trditev: MAT-SS-1/linearne-neenacbe#naloga2a
besedilo: »Dobiček je $11{,}70x - 4{,}20x - 1350 = 7{,}50x - 1350$ (v evrih).« -/
theorem naloga2a (x : ℝ) : 11.70 * x - (1350 + 4.20 * x) = 11.70 * x - 4.20 * x - 1350 ∧
    11.70 * x - 4.20 * x - 1350 = 7.50 * x - 1350 := by
  constructor
  · ring
  · norm_num; ring

/-- Naloga 2 b), reševanje: 7,50x − 1350 > 0 ⇔ 7,50x > 1350 ⇔ x > 1350/7,50 = 180 (7,50 > 0).
trditev: MAT-SS-1/linearne-neenacbe#naloga2b-koraki
besedilo: »b) $7{,}50x - 1350 > 0$, torej $7{,}50x > 1350$. Delimo s pozitivnim številom, znak ostane: $x > 180$.« -/
theorem naloga2b_koraki (x : ℝ) : (7.50 * x - 1350 > 0 ↔ 7.50 * x > 1350) ∧ (0 : ℝ) < 7.50 ∧
    (7.50 * x > 1350 ↔ x > 1350 / 7.50) ∧ (1350 / 7.50 : ℝ) = 180 :=
  ⟨lt_of_sub (by ring), by norm_num, by rw [gt_iff_lt, gt_iff_lt, div_lt_iff₀ (by norm_num), mul_comm],
    by norm_num⟩

/-- Naloga 2 b): 7,50x − 1350 > 0 ⇔ 7,50x > 1350 ⇔ x > 180; pri 180 majicah je dobiček 0, najmanjše celo število
majic s pozitivnim dobičkom je 181.
trditev: MAT-SS-1/linearne-neenacbe#naloga2b
besedilo: »Pri $180$ majicah je dobiček $0\,\text{€}$, zato mora podjetje prodati najmanj $181$ majic.« -/
theorem naloga2b : (∀ x : ℝ, 7.50 * x - 1350 > 0 ↔ 7.50 * x > 1350) ∧ (∀ x : ℝ, 7.50 * x > 1350 ↔ x > 180) ∧
    (7.50 * 180 - 1350 : ℝ) = 0 ∧ IsLeast {n : ℕ | (7.50 : ℝ) * n - 1350 > 0} 181 := by
  have h2 : ∀ x : ℝ, 7.50 * x > 1350 ↔ x > 180 := fun x => by
    constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  refine ⟨fun x => lt_of_sub (by ring), h2, by norm_num, ⟨by norm_num, fun n hn => ?_⟩⟩
  have : (180 : ℝ) < n := (h2 n).mp (by simp only [mem_ofPred_eq] at hn; linarith)
  have : 180 < n := by exact_mod_cast this
  omega

/-- Naloga 2 c), neenačba: 20 % prihodka je 20/100·11,70x = 2,34x; dobiček (prihodek − stroški) je vsaj toliko
natanko tedaj, ko je 7,50x − 1350 ≥ 2,34x.
trditev: MAT-SS-1/linearne-neenacbe#naloga2c-neenacba
besedilo: »c) $20\,\%$ prihodka je $0{,}2 \cdot 11{,}70x = 2{,}34x$. Neenačba: $7{,}50x - 1350 \ge 2{,}34x$.« -/
theorem naloga2c_neenacba (x : ℝ) : 20 / 100 * (11.70 * x) = 0.2 * (11.70 * x) ∧ 0.2 * (11.70 * x) = 2.34 * x ∧
    (11.70 * x - (1350 + 4.20 * x) ≥ 20 / 100 * (11.70 * x) ↔ 7.50 * x - 1350 ≥ 2.34 * x) := by
  refine ⟨by norm_num, by norm_num; ring, ?_⟩
  constructor <;> intro h <;> norm_num at h ⊢ <;> linarith

/-- Naloga 2 c), meja: 7,50x − 1350 ≥ 2,34x ⇔ 5,16x ≥ 1350 ⇔ x ≥ 1350/5,16, kar je med 261,627 in 261,628, na dve
decimalki 261,63 (napaka manjša od 0,005).
trditev: MAT-SS-1/linearne-neenacbe#naloga2c-meja
besedilo: »c) $5{,}16x \ge 1350$, torej $x \ge \dfrac{1350}{5{,}16} = 261{,}627\ldots \approx 261{,}63$.« -/
theorem naloga2c_meja (x : ℝ) : (7.50 * x - 1350 ≥ 2.34 * x ↔ 5.16 * x ≥ 1350) ∧
    (5.16 * x ≥ 1350 ↔ x ≥ 1350 / 5.16) ∧ (261.627 : ℝ) < 1350 / 5.16 ∧ (1350 / 5.16 : ℝ) < 261.628 ∧
    |(1350 / 5.16 : ℝ) - 261.63| < 0.005 := by
  refine ⟨?_, by rw [ge_iff_le, ge_iff_le, div_le_iff₀ (by norm_num), mul_comm], by norm_num, by norm_num, ?_⟩
  · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · rw [abs_lt]; constructor <;> norm_num

/-- Naloga 2 c): 0,2·11,70x = 2,34x; 7,50x − 1350 ≥ 2,34x ⇔ 5,16x ≥ 1350 ⇔ x ≥ 1350/5,16 = 11250/43
(= 261,627…, |1350/5,16 − 261,63| < 0,005); najmanjše celo število majic je 262; preizkus: pri 262 je dobiček
615 € ≥ 613,08 €, pri 261 je 607,50 € < 610,74 €.
trditev: MAT-SS-1/linearne-neenacbe#naloga2c
besedilo: »Število majic je celo, zato je najmanjše tako število $262$.« -/
theorem naloga2c : (∀ x : ℝ, 0.2 * (11.70 * x) = 2.34 * x) ∧
    (∀ x : ℝ, 7.50 * x - 1350 ≥ 2.34 * x ↔ 5.16 * x ≥ 1350) ∧ (∀ x : ℝ, 5.16 * x ≥ 1350 ↔ x ≥ 1350 / 5.16) ∧
    (1350 / 5.16 : ℝ) = 11250 / 43 ∧ |(1350 / 5.16 : ℝ) - 261.63| < 0.005 ∧
    IsLeast {n : ℕ | (7.50 : ℝ) * n - 1350 ≥ 2.34 * n} 262 ∧ (7.50 * 262 - 1350 : ℝ) = 615 ∧
    (2.34 * 262 : ℝ) = 613.08 ∧ (7.50 * 261 - 1350 : ℝ) = 607.5 ∧ (2.34 * 261 : ℝ) = 610.74 := by
  have h2 : ∀ x : ℝ, 7.50 * x - 1350 ≥ 2.34 * x ↔ 5.16 * x ≥ 1350 := fun x => by
    constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  refine ⟨fun x => by norm_num; ring, h2, fun x => ?_, by norm_num, ?_, ⟨by norm_num, fun n hn => ?_⟩,
    by norm_num, by norm_num, by norm_num, by norm_num⟩
  · rw [ge_iff_le, ge_iff_le, div_le_iff₀ (by norm_num), mul_comm]
  · rw [abs_lt]; constructor <;> norm_num
  · have h3 : (5.16 : ℝ) * n ≥ 1350 := (h2 n).mp hn
    have : (261 : ℝ) < n := by norm_num at h3; linarith
    have : 261 < n := by exact_mod_cast this
    omega

/-- Naloga 3: funkciji f(x) = (x + 7)/2 in g(x) = (4x − 2)/3. -/
noncomputable def f (x : ℝ) : ℝ := (x + 7) / 2

/-- Naloga 3: funkcija g(x) = (4x − 2)/3. -/
noncomputable def g (x : ℝ) : ℝ := (4 * x - 2) / 3

/-- Naloga 3 a), 1. korak: f(x) ≥ g(x) ⇔ 3(x + 7) ≥ 2(4x − 2) ⇔ 3x + 21 ≥ 8x − 4.
trditev: MAT-SS-1/linearne-neenacbe#naloga3a-k1
besedilo: »a) Pomnožimo s $6$: $3(x + 7) \ge 2(4x - 2)$, torej $3x + 21 \ge 8x - 4$.« -/
theorem naloga3a_k1 (x : ℝ) : (f x ≥ g x ↔ 3 * (x + 7) ≥ 2 * (4 * x - 2)) ∧
    (3 * (x + 7) ≥ 2 * (4 * x - 2) ↔ 3 * x + 21 ≥ 8 * x - 4) :=
  ⟨le_of_mul (k := 6) (by norm_num) (by unfold f g; ring), le_of_sub (by ring)⟩

/-- Naloga 3 a): f(x) ≥ g(x) ⇔ 3(x + 7) ≥ 2(4x − 2) ⇔ 3x + 21 ≥ 8x − 4 ⇔ −5x ≥ −25 ⇔ x ≤ 5; rešitev (−∞, 5].
trditev: MAT-SS-1/linearne-neenacbe#naloga3a
besedilo: »Delimo z negativnim številom $-5$ in znak obrnemo: $x \le 5$, torej $x \in (-\infty, 5]$.« -/
theorem naloga3a : (∀ x, f x ≥ g x ↔ x ≤ 5) ∧ {x | f x ≥ g x} = Iic 5 := by
  have h : ∀ x, f x ≥ g x ↔ x ≤ 5 := fun x => by
    unfold f g
    calc (x + 7) / 2 ≥ (4 * x - 2) / 3 ↔ 3 * (x + 7) ≥ 2 * (4 * x - 2) := le_of_mul (k := 6) (by norm_num) (by ring)
      _ ↔ 3 * x + 21 ≥ 8 * x - 4 := le_of_sub (by ring)
      _ ↔ -5 * x ≥ -25 := le_of_sub (by ring)
      _ ↔ x ≤ 5 := le_of_mul_neg (k := -1 / 5) (by norm_num) (by ring)
  exact ⟨h, Set.ext h⟩

/-- Naloga 3 b): f(5) = g(5) = 6 (presečišče (5, 6)); levo od 5 je graf f nad grafom g, desno pod njim.
trditev: MAT-SS-1/linearne-neenacbe#naloga3b
besedilo: »Pri $x = 5$ je $f(5) = g(5) = 6$, zato se grafa sekata v točki $(5, 6)$. Levo od presečišča leži graf funkcije $f$ nad grafom funkcije $g$, desno od njega pa pod njim.« -/
theorem naloga3b : f 5 = 6 ∧ g 5 = 6 ∧ (∀ x, x < 5 → g x < f x) ∧ (∀ x, 5 < x → f x < g x) := by
  unfold f g
  refine ⟨by norm_num, by norm_num, fun x hx => ?_, fun x hx => ?_⟩ <;>
    · rw [div_lt_div_iff₀ (by norm_num) (by norm_num)]; linarith
/-- Predpostavki trditve `naloga3b` se dasta izpolniti (x = 0 in x = 6). -/
example : g 0 < f 0 ∧ f 6 < g 6 := ⟨naloga3b.2.2.1 0 (by norm_num), naloga3b.2.2.2 6 (by norm_num)⟩

/-- Naloga 3 c), posamezna pogoja: f(x) > 0 ⇔ x + 7 > 0 ⇔ x > −7; g(x) > 0 ⇔ 4x − 2 > 0 ⇔ x > 1/2.
trditev: MAT-SS-1/linearne-neenacbe#naloga3c-pogoja
besedilo: »c) $f(x) > 0$ velja za $x + 7 > 0$, torej $x > -7$. $g(x) > 0$ velja za $4x - 2 > 0$, torej $x > \dfrac{1}{2}$.« -/
theorem naloga3c_pogoja (x : ℝ) : (f x > 0 ↔ x + 7 > 0) ∧ (x + 7 > 0 ↔ x > -7) ∧ (g x > 0 ↔ 4 * x - 2 > 0) ∧
    (4 * x - 2 > 0 ↔ x > 1 / 2) :=
  ⟨lt_of_mul (k := 2) two_pos (by unfold f; ring), lt_of_sub (by ring),
    lt_of_mul (k := 3) (by norm_num) (by unfold g; ring), lt_of_mul (k := 1 / 4) (by norm_num) (by ring)⟩

/-- Naloga 3 c): f(x) > 0 ⇔ x > −7, g(x) > 0 ⇔ x > 1/2, obe vrednosti pozitivni ⇔ x > 1/2, tj. (1/2, ∞).
trditev: MAT-SS-1/linearne-neenacbe#naloga3c
besedilo: »Obe vrednosti sta pozitivni, ko velja oboje, torej za $x > \dfrac{1}{2}$ oziroma $x \in \left(\dfrac{1}{2}, \infty\right)$.« -/
theorem naloga3c : (∀ x, f x > 0 ↔ x > -7) ∧ (∀ x, g x > 0 ↔ x > 1 / 2) ∧ {x | f x > 0 ∧ g x > 0} = Ioi (1 / 2) := by
  have hf : ∀ x, f x > 0 ↔ x > -7 := fun x => by
    unfold f; rw [gt_iff_lt, div_pos_iff_of_pos_right two_pos]; constructor <;> intro h <;> linarith
  have hg : ∀ x, g x > 0 ↔ x > 1 / 2 := fun x => by
    unfold g; rw [gt_iff_lt, div_pos_iff_of_pos_right (by norm_num)]; constructor <;> intro h <;> linarith
  refine ⟨hf, hg, ?_⟩
  ext x
  simp only [mem_ofPred_eq, mem_Ioi, hf, hg]
  constructor
  · exact fun h => h.2
  · intro h; exact ⟨by linarith, h⟩

/-- Naloga 3 d): pogoja iz a) in c) hkrati izpolnjujejo natanko x ∈ (1/2, 5].
trditev: MAT-SS-1/linearne-neenacbe#naloga3d
besedilo: »Presek intervalov $(-\infty, 5]$ in $\left(\dfrac{1}{2}, \infty\right)$ je $\left(\dfrac{1}{2}, 5\right]$.« -/
theorem naloga3d : {x | f x ≥ g x ∧ f x > 0 ∧ g x > 0} = Ioc (1 / 2) 5 := by
  ext x
  simp only [mem_ofPred_eq, mem_Ioc, naloga3a.1, naloga3c.1, naloga3c.2.1]
  constructor
  · rintro ⟨h1, _, h3⟩; exact ⟨h3, h1⟩
  · rintro ⟨h1, h2⟩; exact ⟨h2, by linarith, h1⟩

/-- Naloga 3 e): f(x) ≥ g(x) + p ⇔ 3x + 21 ≥ 8x − 4 + 6p ⇔ −5x ≥ 6p − 25 ⇔ x ≤ (25 − 6p)/5.
trditev: MAT-SS-1/linearne-neenacbe#naloga3e-resitev
besedilo: »$3x + 21 \ge 8x - 4 + 6p$, torej $-5x \ge 6p - 25$ in po deljenju z $-5$ (znak se obrne) $x \le \dfrac{25 - 6p}{5}$.« -/
theorem naloga3e_resitev (p x : ℝ) : f x ≥ g x + p ↔ x ≤ (25 - 6 * p) / 5 := by
  unfold f g
  calc (x + 7) / 2 ≥ (4 * x - 2) / 3 + p ↔ 3 * x + 21 ≥ 8 * x - 4 + 6 * p :=
        le_of_mul (k := 6) (by norm_num) (by ring)
    _ ↔ -5 * x ≥ 6 * p - 25 := le_of_sub (by ring)
    _ ↔ x ≤ (25 - 6 * p) / 5 := by rw [le_div_iff₀ (by norm_num)]; constructor <;> intro h <;> linarith

/-- Naloga 3 e): množica rešitev f(x) ≥ g(x) + p je (−∞, 2] natanko pri p = 5/2 ((25 − 6p)/5 = 2 ⇔ 25 − 6p = 10
⇔ p = 5/2); preizkus f(2) = 9/2 = 2 + 5/2 = g(2) + 5/2.
trditev: MAT-SS-1/linearne-neenacbe#naloga3e
besedilo: »Zahtevamo $\dfrac{25 - 6p}{5} = 2$, torej $25 - 6p = 10$ in $p = \dfrac{5}{2}$.« -/
theorem naloga3e (p : ℝ) : ({x | f x ≥ g x + p} = Iic 2 ↔ p = 5 / 2) ∧
    ((25 - 6 * p) / 5 = 2 ↔ 25 - 6 * p = 10) ∧ (25 - 6 * p = 10 ↔ p = 5 / 2) ∧
    f 2 = 9 / 2 ∧ g 2 + 5 / 2 = 2 + 5 / 2 ∧ (2 + 5 / 2 : ℝ) = 9 / 2 := by
  have hs : {x | f x ≥ g x + p} = Iic ((25 - 6 * p) / 5) := Set.ext fun x => naloga3e_resitev p x
  have e1 : (25 - 6 * p) / 5 = 2 ↔ 25 - 6 * p = 10 := by rw [div_eq_iff (by norm_num)]; norm_num
  have e2 : 25 - 6 * p = 10 ↔ p = 5 / 2 := by constructor <;> intro h <;> linarith
  refine ⟨?_, e1, e2, by unfold f; norm_num, by unfold g; norm_num, by norm_num⟩
  rw [hs, Iic_inj, e1, e2]

/-- Naloga 3 e), preizkus: f(2) = 9/2, g(2) + 5/2 = 2 + 5/2 = 9/2; pri p = 5/2 je 2 krajišče (največja rešitev).
trditev: MAT-SS-1/linearne-neenacbe#naloga3e-preizkus
besedilo: »e) Preizkus: $f(2) = \dfrac{9}{2}$ in $g(2) + \dfrac{5}{2} = 2 + \dfrac{5}{2} = \dfrac{9}{2}$, zato je $2$ krajišče intervala rešitev.« -/
theorem naloga3e_preizkus : f 2 = 9 / 2 ∧ g 2 + 5 / 2 = 2 + 5 / 2 ∧ (2 + 5 / 2 : ℝ) = 9 / 2 ∧
    IsGreatest {x | f x ≥ g x + 5 / 2} 2 := by
  refine ⟨(naloga3e 0).2.2.2.1, (naloga3e 0).2.2.2.2.1, by norm_num, ?_⟩
  rw [(naloga3e (5 / 2)).1.mpr rfl]; exact isGreatest_Iic

/-- Naloga 3, odgovor: a) rešitve so (−∞, 5]; b) za x ≤ 5 je f(x) ≥ g(x), grafa imata natanko eno skupno točko (5, 6);
c) (1/2, ∞); d) (1/2, 5]; e) množica rešitev je (−∞, 2] natanko pri p = 5/2.
trditev: MAT-SS-1/linearne-neenacbe#naloga3-odgovor
besedilo: »Odgovor: a) $(-\infty, 5]$; b) za $x \le 5$ graf funkcije $f$ leži nad grafom funkcije $g$ ali ga seka, presečišče je $(5, 6)$; c) $\left(\dfrac{1}{2}, \infty\right)$; d) $\left(\dfrac{1}{2}, 5\right]$; e) $p = \dfrac{5}{2}$.« -/
theorem naloga3_odgovor : {x | f x ≥ g x} = Iic 5 ∧ (∀ x, x ≤ 5 → f x > g x ∨ f x = g x) ∧
    {t : ℝ × ℝ | t.2 = f t.1 ∧ t.2 = g t.1} = {(5, 6)} ∧ {x | f x > 0 ∧ g x > 0} = Ioi (1 / 2) ∧
    {x | f x ≥ g x ∧ f x > 0 ∧ g x > 0} = Ioc (1 / 2) 5 ∧
    ∀ p : ℝ, ({x | f x ≥ g x + p} = Iic 2 ↔ p = 5 / 2) := by
  refine ⟨naloga3a.2, fun x hx => ((naloga3a.1 x).mpr hx).lt_or_eq.imp id Eq.symm, ?_, naloga3c.2.2, naloga3d,
    fun p => (naloga3e p).1⟩
  ext ⟨u, v⟩
  simp only [mem_ofPred_eq, mem_singleton_iff, Prod.mk.injEq]
  constructor
  · rintro ⟨h1, h2⟩
    have hu : u = 5 := by rw [h1] at h2; unfold f g at h2; linarith
    subst hu; exact ⟨rfl, h1.trans naloga3b.1⟩
  · rintro ⟨rfl, rfl⟩; exact ⟨naloga3b.1.symm, naloga3b.2.1.symm⟩
/-- Predpostavka trditve `naloga3_odgovor` se da izpolniti (x = 5). -/
example := naloga3_odgovor.2.1 5 le_rfl

/-! ## Drugače -/

/-- Na sliki: rešitve x < 4 so (−∞, 4), vse levo od 4 do 4 (natančna zgornja meja), 4 pa ni rešitev (prazen krožec).
trditev: MAT-SS-1/linearne-neenacbe#slika-prazen
besedilo: »Za $x < 4$ pobarvamo vse levo od $4$ in v $4$ narišemo prazen krožec, ker $4$ ni rešitev.« -/
theorem slika_prazen : {x : ℝ | x < 4} = Iio 4 ∧ IsLUB {x : ℝ | x < 4} 4 ∧ (4 : ℝ) ∉ {x : ℝ | x < 4} :=
  ⟨rfl, isLUB_Iio, fun h => lt_irrefl (4 : ℝ) h⟩

/-- Na sliki: rešitve x ≥ −3 so [−3, ∞), vse desno od −3, −3 je najmanjša rešitev (poln krožec).
trditev: MAT-SS-1/linearne-neenacbe#slika-poln
besedilo: »Za $x \ge -3$ pobarvamo vse desno od $-3$ in v $-3$ narišemo poln krožec.« -/
theorem slika_poln : {x : ℝ | x ≥ -3} = Ici (-3) ∧ IsLeast {x : ℝ | x ≥ -3} (-3) := ⟨rfl, isLeast_Ici⟩

/-- Na sliki: 2x + 3 je naraščajoča, 5 − 3x padajoča; graf y = 2x + 3 seka y = 11 pri x = 4 (2·4 + 3 = 11).
trditev: MAT-SS-1/linearne-neenacbe#na-sliki
besedilo: »Graf in premica se sekata pri $x = 4$.« -/
theorem na_sliki : StrictMono (fun x : ℝ => 2 * x + 3) ∧ StrictAnti (fun x : ℝ => 5 - 3 * x) ∧
    (2 * 4 + 3 : ℝ) = 11 ∧ (5 - 3 * (-3) : ℝ) = 14 := by
  refine ⟨fun a b h => by simp only; linarith, fun a b h => by simp only; linarith, by norm_num, by norm_num⟩

/-- Dvigalo: oseba (70 kg) in x škatel po 45 kg ne presežejo 600 kg natanko tedaj, ko je 70 + 45x ≤ 600.
trditev: MAT-SS-1/linearne-neenacbe#dvigalo-neenacba
besedilo: »$$70 + 45x \le 600$$« -/
theorem dvigalo_neenacba (x : ℕ) :
    ((70 : ℝ) + ∑ _i ∈ Finset.range x, (45 : ℝ) ≤ 600) ↔ (70 : ℝ) + 45 * x ≤ 600 := by
  simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm]

/-- Iz vsakdanjega življenja: 70 + 45x ≤ 600 ⇔ 45x ≤ 530 ⇔ x ≤ 530/45 (11,77 < 530/45 < 11,78, torej 11,77…); največ 11 škatel
(565 ≤ 600, 610 > 600).
trditev: MAT-SS-1/linearne-neenacbe#dvigalo
besedilo: »Ker škatel ne moremo deliti, je največ $11$ škatel.« -/
theorem dvigalo : (∀ x : ℝ, 70 + 45 * x ≤ 600 ↔ 45 * x ≤ 530) ∧ (∀ x : ℝ, 45 * x ≤ 530 ↔ x ≤ 530 / 45) ∧
    (11.77 : ℝ) < 530 / 45 ∧ (530 / 45 : ℝ) < 11.78 ∧ IsGreatest {n : ℕ | (70 : ℝ) + 45 * n ≤ 600} 11 ∧
    (70 + 45 * 11 : ℝ) = 565 ∧ (70 + 45 * 12 : ℝ) = 610 ∧ (610 : ℝ) > 600 := by
  refine ⟨fun x => le_of_sub (by ring), fun x => by rw [le_div_iff₀ (by norm_num), mul_comm], by norm_num,
    by norm_num, ⟨by norm_num, fun n hn => ?_⟩, by norm_num, by norm_num, by norm_num⟩
  have h : (n : ℝ) < 12 := by simp only [mem_ofPred_eq] at hn; linarith
  have : n < 12 := by exact_mod_cast h
  omega

/-- Dvigalo: realne rešitve so x ≤ 530/45 (11,77…), za število škatel pa ostanejo le 0, 1, …, 11; množici nista
enaki (x = 1/2 je realna rešitev, ni pa število škatel).
trditev: MAT-SS-1/linearne-neenacbe#dvigalo-smiselno
besedilo: »matematična rešitev ($x \le 11{,}77\ldots$) in rešitev v resničnem svetu ($x \in \{0, 1, \dots, 11\}$) nista vedno enaki.« -/
theorem dvigalo_smiselno : {x : ℝ | 70 + 45 * x ≤ 600} = Iic (530 / 45) ∧ (11.77 : ℝ) < 530 / 45 ∧
    (530 / 45 : ℝ) < 11.78 ∧ {n : ℕ | (70 : ℝ) + 45 * n ≤ 600} = ↑(Finset.range 12) ∧
    {x : ℝ | 70 + 45 * x ≤ 600} ≠ (fun n : ℕ => (n : ℝ)) '' {n : ℕ | (70 : ℝ) + 45 * n ≤ 600} := by
  refine ⟨Set.ext fun x => (dvigalo.1 x).trans (dvigalo.2.1 x), by norm_num, by norm_num, ?_, fun h => ?_⟩
  · ext n
    simp only [mem_ofPred_eq, Finset.coe_range, mem_Iio]
    refine ⟨fun hn => Nat.lt_succ_of_le (dvigalo.2.2.2.2.1.2 hn), fun hn => ?_⟩
    have : (n : ℝ) ≤ 11 := by exact_mod_cast Nat.le_of_lt_succ hn
    linarith
  · have h1 : (1 / 2 : ℝ) ∈ {x : ℝ | 70 + 45 * x ≤ 600} := by simp only [mem_ofPred_eq]; norm_num
    rw [h] at h1
    obtain ⟨n, -, hn⟩ := h1
    have h2 : (2 : ℝ) * n = 1 := by simp only at hn; linarith
    have h3 : 2 * n = 1 := by exact_mod_cast h2
    omega

/-- Korak za korakom: 4 − 2x > 10 ⇔ −2x > 6 ⇔ x < −3, rešitev (−∞, −3); x = −5 da 14 > 10, x = −3 da 10 (ni > 10),
x = 0 da 4.
trditev: MAT-SS-1/linearne-neenacbe#korak
besedilo: »Samo števila, manjša od $-3$, ustrezajo, kar se ujema z rešitvijo.« -/
theorem korak : (∀ x : ℝ, 4 - 2 * x > 10 ↔ x < -3) ∧ {x : ℝ | 4 - 2 * x > 10} = Iio (-3) ∧
    (4 - 2 * (-5) : ℝ) = 14 ∧ (14 : ℝ) > 10 ∧ (4 - 2 * (-3) : ℝ) = 10 ∧ ¬ (10 : ℝ) > 10 ∧ (4 - 2 * 0 : ℝ) = 4 ∧
    ¬ (4 : ℝ) > 10 := by
  have h : ∀ x : ℝ, 4 - 2 * x > 10 ↔ x < -3 := fun x => by
    calc 4 - 2 * x > 10 ↔ -2 * x > 6 := lt_of_sub (by ring)
      _ ↔ x < -3 := lt_of_mul_neg (k := -1 / 2) (by norm_num) (by ring)
  exact ⟨h, Set.ext h, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Korak za korakom 2: 4 − 2x > 10 ⇔ 4 − 2x − 4 > 10 − 4 ⇔ −2x > 6.
trditev: MAT-SS-1/linearne-neenacbe#korak2
besedilo: »| 2 | $-2x > 6$ | odšteli $4$ |« -/
theorem korak2 (x : ℝ) : (4 - 2 * x > 10 ↔ 4 - 2 * x - 4 > 10 - 4) ∧ (4 - 2 * x - 4 > 10 - 4 ↔ -2 * x > 6) :=
  ⟨lt_of_sub (by ring), lt_of_sub (by ring)⟩

/-- Korak za korakom 3: −2x > 6 ⇔ −2x/(−2) < 6/(−2) ⇔ x < −3 (znak se obrne).
trditev: MAT-SS-1/linearne-neenacbe#korak3
besedilo: »| 3 | $x < -3$ | delili z $-2$, znak se obrne |« -/
theorem korak3 (x : ℝ) : (-2 * x > 6 ↔ -2 * x / -2 < 6 / -2) ∧ (-2 * x / -2 < 6 / -2 ↔ x < -3) :=
  ⟨lt_of_mul_neg (k := -1 / 2) (by norm_num) (by ring), lt_of_sub (by ring)⟩

/-- Bolj natančno: za a > 0 je množica rešitev ax + b < c interval (−∞, (c − b)/a).
trditev: MAT-SS-1/linearne-neenacbe#splosna-poz
besedilo: »za $a > 0$: $x < \dfrac{c - b}{a}$, torej interval $\left(-\infty, \dfrac{c - b}{a}\right)$;« -/
theorem splosna_poz (a b c : ℝ) (ha : a > 0) : {x : ℝ | a * x + b < c} = Iio ((c - b) / a) :=
  Set.ext fun x => (splosna a b c x).1 ha
/-- Predpostavka trditve `splosna_poz` se da izpolniti (2x + 3 < 11). -/
example := splosna_poz 2 3 11 two_pos

/-- Bolj natančno: za a < 0 je množica rešitev ax + b < c interval ((c − b)/a, ∞).
trditev: MAT-SS-1/linearne-neenacbe#splosna-neg
besedilo: »za $a < 0$: $x > \dfrac{c - b}{a}$, torej interval $\left(\dfrac{c - b}{a}, \infty\right)$.« -/
theorem splosna_neg (a b c : ℝ) (ha : a < 0) : {x : ℝ | a * x + b < c} = Ioi ((c - b) / a) :=
  Set.ext fun x => (splosna a b c x).2 ha
/-- Predpostavka trditve `splosna_neg` se da izpolniti (−2x + 1 < 7). -/
example := splosna_neg (-2) 1 7 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 1: rešitve x ≤ 2 so (−∞, 2], krajišče 2 je rešitev, števila desno od 2 niso.
trditev: MAT-SS-1/linearne-neenacbe#preveri1
besedilo: »Pri $\le$ je krajišče vključeno (poln krožec), rešitve so manjše od $2$ (levo). Interval: $(-\infty, 2]$.« -/
theorem preveri1 : {x : ℝ | x ≤ 2} = Iic 2 ∧ (2 : ℝ) ∈ Iic 2 ∧ (3 : ℝ) ∉ Iic 2 := by
  refine ⟨rfl, by norm_num, by norm_num⟩

/-- Preveri se 1: slika s praznim krožcem je (−∞, 2) brez 2; 2 je rešitev x ≤ 2, zato slika ni prava.
trditev: MAT-SS-1/linearne-neenacbe#preveri1-prazen
besedilo: »Prazen krožec pomeni, da $2$ ni rešitev. Pri $\le$ je $2$ rešitev, zato je krožec poln.« -/
theorem preveri1_prazen : (2 : ℝ) ∉ Iio 2 ∧ (2 : ℝ) ∈ {x : ℝ | x ≤ 2} ∧ {x : ℝ | x ≤ 2} ≠ Iio 2 :=
  ⟨fun h => lt_irrefl (2 : ℝ) h, le_refl (2 : ℝ), fun h => lt_irrefl (2 : ℝ) (h ▸ le_refl (2 : ℝ) : (2 : ℝ) ∈ Iio 2)⟩

/-- Preveri se 1: števila x > 2 niso rešitve x ≤ 2, levo od 2 (x < 2) so vsa rešitve; del desno od 2 ni množica rešitev.
trditev: MAT-SS-1/linearne-neenacbe#preveri1-desno
besedilo: »Desno so števila, večja od $2$. Znak $\le$ zahteva manjša števila, torej levo.« -/
theorem preveri1_desno : (∀ x : ℝ, x > 2 → ¬ x ≤ 2) ∧ (∀ x : ℝ, x < 2 → x ≤ 2) ∧ {x : ℝ | x ≤ 2} ≠ Ici 2 := by
  refine ⟨fun x h => not_le.mpr h, fun x h => h.le, fun h => ?_⟩
  have : (3 : ℝ) ∈ Ici 2 := by norm_num
  rw [← h] at this; simp only [mem_ofPred_eq] at this; norm_num at this
/-- Predpostavki trditve `preveri1_desno` se dasta izpolniti (x = 3 in x = 0). -/
example := And.intro (preveri1_desno.1 3 (by norm_num)) (preveri1_desno.2.1 0 (by norm_num))

/-- Preveri se 2: −4x < 12 ⇔ x > −3; x = 0 je rešitev (0 < 12).
trditev: MAT-SS-1/linearne-neenacbe#preveri2
besedilo: »Isto se zgodi pri deljenju z $-4$, zato $x > -3$. Preizkus: $x = 0$ da $0 < 12$ ✓.« -/
theorem preveri2 : (∀ x : ℝ, -4 * x < 12 ↔ x > -3) ∧ (-4 * 0 : ℝ) < 12 :=
  ⟨fun x => lt_of_mul_neg (k := -1 / 4) (by norm_num) (by ring), by norm_num⟩

/-- Preveri se 2: pri deljenju z 2 > 0 znak ostane (2x < 8 ⇔ x < 4); deljenje obrne znak neenačbe a < b (za vse a, b)
natanko pri negativnem delitelju c.
trditev: MAT-SS-1/linearne-neenacbe#preveri2-pozitivno
besedilo: »Pri deljenju s pozitivnim številom ($2x < 8$ v $x < 4$) znak ostane. Obrne se le pri negativnem.« -/
theorem preveri2_pozitivno : (∀ x : ℝ, 2 * x < 8 ↔ x < 4) ∧ (∀ a b c : ℝ, c > 0 → (a < b ↔ a / c < b / c)) ∧
    ∀ c : ℝ, (∀ a b : ℝ, a < b → a / c > b / c) ↔ c < 0 := by
  refine ⟨fun x => lt_of_mul (k := 1 / 2) (by norm_num) (by ring), fun a b c hc => (ponovitev_poz a b c hc).2.1,
    fun c => ⟨fun h => ?_, fun hc a b hab => (negativno a b c hc).2.1.mp hab⟩⟩
  have := h 0 1 one_pos
  rw [zero_div] at this; exact one_div_neg.mp this
/-- Predpostavka trditve `preveri2_pozitivno` se da izpolniti (6 < 8, c = 2). -/
example := preveri2_pozitivno.2.1 6 8 2 two_pos

/-- Preveri se 3: 7 − x > 2 ⇔ x < 5 (rešitev (−∞, 5)); 7 − x < 2 ⇔ x > 5; 7 − x ≥ 2 ⇔ x ≤ 5.
trditev: MAT-SS-1/linearne-neenacbe#preveri3
besedilo: »Odštejemo $7$: $-x > -5$. Delimo z $-1$ in obrnemo znak: $x < 5$.« -/
theorem preveri3 : {x : ℝ | 7 - x > 2} = Iio 5 ∧ {x : ℝ | 7 - x < 2} = Ioi 5 ∧ {x : ℝ | 7 - x ≥ 2} = Iic 5 := by
  refine ⟨Set.ext fun x => ?_, Set.ext fun x => ?_, Set.ext fun x => ?_⟩
  · calc 7 - x > 2 ↔ -x > -5 := lt_of_sub (by ring)
      _ ↔ x < 5 := lt_of_mul_neg (k := -1) (by norm_num) (by ring)
  · calc 7 - x < 2 ↔ -x < -5 := lt_of_sub (by ring)
      _ ↔ 5 < x := lt_of_mul_neg (k := -1) (by norm_num) (by ring)
  · calc 7 - x ≥ 2 ↔ -x ≥ -5 := le_of_sub (by ring)
      _ ↔ x ≤ 5 := le_of_mul_neg (k := -1) (by norm_num) (by ring)

/-- Preveri se 3: 7 − x < 2 ⇔ −x < −5 ⇔ x > 5, rešitev je (5, ∞), ne (−∞, 5).
trditev: MAT-SS-1/linearne-neenacbe#preveri3-prvi
besedilo: »Iz te dobiš $-x < -5$ in $x > 5$, torej $(5, \infty)$. Pri deljenju z $-1$ se znak obrne.« -/
theorem preveri3_prvi : (∀ x : ℝ, 7 - x < 2 ↔ -x < -5) ∧ (∀ x : ℝ, -x < -5 ↔ x > 5) ∧
    {x : ℝ | 7 - x < 2} = Ioi 5 ∧ Ioi (5 : ℝ) ≠ Iio 5 := by
  refine ⟨fun x => lt_of_sub (by ring), fun x => lt_of_mul_neg (k := -1) (by norm_num) (by ring), preveri3.2.1,
    fun h => ?_⟩
  have : (6 : ℝ) ∈ Ioi 5 := by norm_num
  rw [h] at this; norm_num at this

/-- Preveri se 3: 7 − x ≥ 2 ⇔ x ≤ 5, rešitev je (−∞, 5] s krajiščem 5, zato ni (−∞, 5).
trditev: MAT-SS-1/linearne-neenacbe#preveri3-tretji
besedilo: »Ta da $x \le 5$, torej $(-\infty, 5]$: zaradi $\ge$ je $5$ vključen, oklepaj bi bil oglat.« -/
theorem preveri3_tretji : (∀ x : ℝ, 7 - x ≥ 2 ↔ x ≤ 5) ∧ {x : ℝ | 7 - x ≥ 2} = Iic 5 ∧
    (5 : ℝ) ∈ {x : ℝ | 7 - x ≥ 2} ∧ {x : ℝ | 7 - x ≥ 2} ≠ Iio 5 := by
  have h5 : (5 : ℝ) ∈ {x : ℝ | 7 - x ≥ 2} := by rw [preveri3.2.2]; exact le_refl (5 : ℝ)
  exact ⟨fun x => le_of_mul_neg (k := -1) (by norm_num) (by ring), preveri3.2.2, h5,
    fun h => lt_irrefl (5 : ℝ) (h ▸ h5 : (5 : ℝ) ∈ Iio 5)⟩

/-- Preveri se 4, RACUN: 32x ≤ 250 ⇔ x ≤ 125/16 (= 7,8125); največ 7 celih kosov (224 ≤ 250, 256 > 250).
trditev: MAT-SS-1/linearne-neenacbe#preveri4
besedilo: »Ocena: $7 \cdot 32 = 224 \le 250$, $8 \cdot 32 = 256 > 250$. Največ $7$ kosov.« -/
theorem preveri4 : (∀ x : ℝ, 32 * x ≤ 250 ↔ x ≤ 125 / 16) ∧ (125 / 16 : ℝ) = 7.8125 ∧
    IsGreatest {n : ℕ | (32 : ℝ) * n ≤ 250} 7 ∧ (7 * 32 : ℝ) = 224 ∧ (8 * 32 : ℝ) = 256 ∧ (256 : ℝ) > 250 := by
  refine ⟨fun x => le_of_mul (k := 1 / 32) (by norm_num) (by ring), by norm_num, ⟨by norm_num, fun n hn => ?_⟩,
    by norm_num, by norm_num, by norm_num⟩
  have h : (n : ℝ) < 8 := by simp only [mem_ofPred_eq] at hn; linarith
  have : n < 8 := by exact_mod_cast h
  omega

/-- Preveri se 4: meja neenačbe 32x ≤ 250 je 250/32 (med 7,8 in 7,9); 7,8 ni celo število, največje celo število v
intervalu je 7.
trditev: MAT-SS-1/linearne-neenacbe#preveri4-meja
besedilo: »To je meja $x \le 7{,}8\ldots$ iz neenačbe, kosi pa so celi. Vzameš največje celo število v intervalu.« -/
theorem preveri4_meja : (∀ x : ℝ, 32 * x ≤ 250 ↔ x ≤ 250 / 32) ∧ (7.8 : ℝ) < 250 / 32 ∧ (250 / 32 : ℝ) < 7.9 ∧
    (¬ ∃ n : ℤ, (n : ℝ) = 7.8) ∧ IsGreatest {n : ℤ | (n : ℝ) ≤ 250 / 32} 7 := by
  refine ⟨fun x => by rw [le_div_iff₀ (by norm_num), mul_comm], by norm_num, by norm_num, ?_, ⟨by norm_num, ?_⟩⟩
  · rintro ⟨n, hn⟩
    have h1 : (7 : ℝ) < n := by rw [hn]; norm_num
    have h2 : (n : ℝ) < 8 := by rw [hn]; norm_num
    have h1' : 7 < n := by exact_mod_cast h1
    have h2' : n < 8 := by exact_mod_cast h2
    omega
  · intro n hn
    have h : (n : ℝ) < 8 := lt_of_le_of_lt hn (by norm_num)
    have : n < 8 := by exact_mod_cast h
    omega

/-- Preveri se 4: 250 : 32 ≈ 7,8 (na eno decimalko), 8 kosov pa potrebuje 8·32 = 256 > 250.
trditev: MAT-SS-1/linearne-neenacbe#preveri4-osem
besedilo: »$250 : 32 \approx 7{,}8$; zaokrožil si navzgor, a $8 \cdot 32 = 256\,\text{cm}$ je že več od $250\,\text{cm}$.« -/
theorem preveri4_osem : |(250 / 32 : ℝ) - 7.8| < 0.05 ∧ (8 * 32 : ℝ) = 256 ∧ (256 : ℝ) > 250 ∧
    8 ∉ {n : ℕ | (32 : ℝ) * n ≤ 250} := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, by norm_num, by norm_num, fun h => ?_⟩
  simp only [mem_ofPred_eq] at h; norm_num at h

/-- Preveri se 5, RACUN: 0,3 + 0,2x ≤ 2,4 ⇔ 0,2x ≤ 2,1 ⇔ x ≤ 10,5; največ 10 vrst (pri 11 vrstah 2,5 m > 2,4 m);
2,4 : 0,2 = 12.
trditev: MAT-SS-1/linearne-neenacbe#preveri5
besedilo: »$0{,}3 + 0{,}2x \le 2{,}4$, odštejemo $0{,}3$: $0{,}2x \le 2{,}1$, delimo z $0{,}2$: $x \le 10{,}5$. Vrste so cele, zato največ $10$.« -/
theorem preveri5 : (∀ x : ℝ, 0.3 + 0.2 * x ≤ 2.4 ↔ 0.2 * x ≤ 2.1) ∧ (∀ x : ℝ, 0.2 * x ≤ 2.1 ↔ x ≤ 10.5) ∧
    IsGreatest {n : ℕ | (0.3 : ℝ) + 0.2 * n ≤ 2.4} 10 ∧ (0.3 + 0.2 * 11 : ℝ) = 2.5 ∧ (2.5 : ℝ) > 2.4 ∧
    (2.4 / 0.2 : ℝ) = 12 := by
  have h1 : ∀ x : ℝ, 0.3 + 0.2 * x ≤ 2.4 ↔ 0.2 * x ≤ 2.1 := fun x => by
    constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  have h2 : ∀ x : ℝ, 0.2 * x ≤ 2.1 ↔ x ≤ 10.5 := fun x => by
    constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  refine ⟨h1, h2, ⟨by norm_num, fun n hn => ?_⟩, by norm_num, by norm_num, by norm_num⟩
  have h : (n : ℝ) ≤ 10.5 := (h2 n).mp ((h1 n).mp hn)
  have h' : (n : ℝ) < 11 := by norm_num at h; linarith
  have : n < 11 := by exact_mod_cast h'
  omega

/-- Preveri se 5: 0,3 + 0,2x ≤ 2,4 ⇔ x ≤ 10,5; 10,5 ni celo število, največje celo število v intervalu je 10.
trditev: MAT-SS-1/linearne-neenacbe#preveri5-meja
besedilo: »To je meja $x \le 10{,}5$ iz neenačbe, vrste pa so cele. Vzameš največje celo število v intervalu.« -/
theorem preveri5_meja : (∀ x : ℝ, 0.3 + 0.2 * x ≤ 2.4 ↔ x ≤ 10.5) ∧ (¬ ∃ n : ℤ, (n : ℝ) = 10.5) ∧
    IsGreatest {n : ℤ | (n : ℝ) ≤ 10.5} 10 := by
  refine ⟨fun x => (preveri5.1 x).trans (preveri5.2.1 x), ?_, ⟨by norm_num, ?_⟩⟩
  · rintro ⟨n, hn⟩
    have h1 : (10 : ℝ) < n := by rw [hn]; norm_num
    have h2 : (n : ℝ) < 11 := by rw [hn]; norm_num
    have h1' : 10 < n := by exact_mod_cast h1
    have h2' : n < 11 := by exact_mod_cast h2
    omega
  · intro n hn
    have h : (n : ℝ) < 11 := lt_of_le_of_lt hn (by norm_num)
    have : n < 11 := by exact_mod_cast h
    omega

/-- Preveri se 5: 2,4 : 0,2 = 12 je rešitev brez temelja (0,2x ≤ 2,4 ⇔ x ≤ 12); s temeljem (0,3) je višina x vrst
0,3 + 0,2x in pri 12 vrstah preseže 2,4.
trditev: MAT-SS-1/linearne-neenacbe#preveri5-temelj
besedilo: »To je $2{,}4 : 0{,}2$: pozabil si odšteti temelj. Neenačba je $0{,}3 + 0{,}2x \le 2{,}4$.« -/
theorem preveri5_temelj : (2.4 / 0.2 : ℝ) = 12 ∧ (∀ x : ℝ, 0.2 * x ≤ 2.4 ↔ x ≤ 12) ∧
    (∀ x : ℕ, (0.3 : ℝ) + ∑ _i ∈ Finset.range x, (0.2 : ℝ) ≤ 2.4 ↔ (0.3 : ℝ) + 0.2 * x ≤ 2.4) ∧
    ¬ (0.3 + 0.2 * 12 : ℝ) ≤ 2.4 := by
  refine ⟨by norm_num, fun x => ?_, fun x => ?_, by norm_num⟩
  · constructor <;> intro h <;> norm_num at h ⊢ <;> linarith
  · simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_comm]

/-- Preveri se 5: 11 > 10,5; pri 11 vrstah je stena visoka 0,3 + 0,2·11 = 2,5 m > 2,4 m.
trditev: MAT-SS-1/linearne-neenacbe#preveri5-enajst
besedilo: »Iz $x \le 10{,}5$ si zaokrožil navzgor. Pri $11$ vrstah bi bila stena $2{,}5\,\text{m}$, kar je preveč.« -/
theorem preveri5_enajst : ¬ (11 : ℝ) ≤ 10.5 ∧ (0.3 + 0.2 * 11 : ℝ) = 2.5 ∧ (2.5 : ℝ) > 2.4 := by norm_num

/-! ## RACUN -/

/-- Blok RACUN: neenacba vrstice so v `naloga1`, `naloga2b`, `naloga2c`, `naloga3a`, `naloga3c`, `naloga3e`,
`ustno3`, `preveri4`, `preveri5`; −2x ≥ 2 ⇔ x ≤ −1; 15/2·x − 1350 ≥ 234/100·x ⇔ x ≥ 11250/43; vrednosti tu.
pomozno – vrednosti skritega bloka RACUN, ki ga učenec ne vidi -/
theorem racun : (∀ x : ℝ, -2 * x ≥ 2 ↔ x ≤ -1) ∧
    (∀ x : ℝ, 15 / 2 * x - 1350 ≥ 234 / 100 * x ↔ x ≥ 11250 / 43) ∧
    ((-1 - 1) / 3 - (-1 + 2) / 2 : ℝ) = -7 / 6 ∧ (-1 / 6 - 1 : ℝ) = -7 / 6 ∧
    (∀ x : ℝ, 11.7 * x - 4.2 * x - 1350 = 7.5 * x - 1350) ∧ ((5 + 7) / 2 : ℝ) = 6 ∧ ((4 * 5 - 2) / 3 : ℝ) = 6 ∧
    (∀ p : ℝ, (25 - 6 * p) / 5 = 2 ↔ p = 5 / 2) := by
  refine ⟨fun x => le_of_mul_neg (k := -1 / 2) (by norm_num) (by ring), fun x => ?_, by norm_num, by norm_num,
    fun x => by norm_num; ring, by norm_num, by norm_num, fun p => ?_⟩
  · show _ ↔ 11250 / 43 ≤ x; rw [div_le_iff₀ (by norm_num)]; constructor <;> intro h <;> linarith
  · rw [div_eq_iff (by norm_num)]; constructor <;> intro h <;> linarith

end Evklid.Lekcije.MAT_SS_1.LinearneNeenacbe
