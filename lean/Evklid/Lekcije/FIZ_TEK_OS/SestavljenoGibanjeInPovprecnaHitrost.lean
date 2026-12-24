/-
vir: content/lessons/FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost.md
sha256: b532c270f8d747182e2c2ff66bee7e7f5bf6980fcc9d24be10a3e4c35754efb6
Model: odsek gibanja je par (pot, čas); `povp` je celotna pot, deljena s celotnim časom, postanek je odsek s potjo 0. Odsek
s stalno hitrostjo v je `poCasu v t` = (v·t, t) ali `poPoti v s` = (s, s/v). Dve telesi na isti premici sta legi
`lega x₀ v t` = x₀ + v·t; srečanje ali dohitevanje je čas, ko sta legi enaki, razmik je razlika leg. Hitrosti so stalne in pozitivne
(pogoji so v izrekih), količine so realna števila v enotah vrstice; enote so izpuščene, 1 min = 60 s, 1 h = 60 min. »≈« je
dokazan z mejami, ki ustrezajo zapisanim mestom.
Ni v Leanu: izmerjeni podatki (hitrosti, razdalje), zgodbe, risbe in simulacija kot orodje, nasveti za reševanje, opisi vzrokov pri
pogostih napakah brez števil, obnašanje resničnih teles (stalna hitrost je privzetek).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.SestavljenoGibanjeInPovprecnaHitrost

/-- Celotna pot odsekov (pot, čas). -/
def potSk (l : List (ℝ × ℝ)) : ℝ := (l.map Prod.fst).sum

/-- Celoten čas odsekov. -/
def casSk (l : List (ℝ × ℝ)) : ℝ := (l.map Prod.snd).sum

/-- Povprečna hitrost: celotna pot, deljena s celotnim časom. -/
noncomputable def povp (l : List (ℝ × ℝ)) : ℝ := potSk l / casSk l

/-- Odsek s hitrostjo v, ki traja t. -/
def poCasu (v t : ℝ) : ℝ × ℝ := (v * t, t)

/-- Odsek s hitrostjo v in potjo s. -/
noncomputable def poPoti (v s : ℝ) : ℝ × ℝ := (s, s / v)

/-- Postanek, ki traja t. -/
def postanek (t : ℝ) : ℝ × ℝ := (0, t)

/-- Lega na premici ob času t pri stalni hitrosti v (predznak je smer). -/
def lega (x₀ v t : ℝ) : ℝ := x₀ + v * t

/-- Razmik teles, ki gresta drugo proti drugemu. -/
def nasproti (d v₁ v₂ t : ℝ) : ℝ := lega d (-v₂) t - lega 0 v₁ t

/-- Razmik do ubežnika, ki ga lovi zasledovalec. -/
def lovljenje (d v₁ v₂ t : ℝ) : ℝ := lega d v₂ t - lega 0 v₁ t

/-- pomozno -/
theorem nas (d v₁ v₂ t : ℝ) : nasproti d v₁ v₂ t = d - (v₁ + v₂) * t := by unfold nasproti lega; ring

/-- pomozno -/
theorem lov (d v₁ v₂ t : ℝ) : lovljenje d v₁ v₂ t = d - (v₁ - v₂) * t := by unfold lovljenje lega; ring

/-- pomozno -/
theorem srecanje_t {d v₁ v₂ : ℝ} (h : 0 < v₁ + v₂) (t : ℝ) :
    lega 0 v₁ t = lega d (-v₂) t ↔ t = d / (v₁ + v₂) := by
  rw [eq_div_iff h.ne']; unfold lega; constructor <;> intro h <;> linarith

/-- pomozno -/
theorem dohitevanje_t {d v₁ v₂ : ℝ} (h : v₂ < v₁) (t : ℝ) :
    lega 0 v₁ t = lega d v₂ t ↔ t = d / (v₁ - v₂) := by
  rw [eq_div_iff (sub_pos.2 h).ne']; unfold lega; constructor <;> intro h <;> linarith

/-- Povprečje pri enakih poteh.
pomozno -/
theorem enaki_poti_povp {v₁ v₂ s : ℝ} (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hs : 0 < s) :
    povp [poPoti v₁ s, poPoti v₂ s] = 2 * v₁ * v₂ / (v₁ + v₂) := by
  have : v₁ + v₂ ≠ 0 := by positivity
  simp only [povp, potSk, casSk, poPoti, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  field_simp
  ring

/-- pomozno -/
theorem harm_lt {v₁ v₂ : ℝ} (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    2 * v₁ * v₂ / (v₁ + v₂) ≤ (v₁ + v₂) / 2 ∧ (2 * v₁ * v₂ / (v₁ + v₂) = (v₁ + v₂) / 2 ↔ v₁ = v₂) := by
  have h : 0 < v₁ + v₂ := by positivity
  rw [div_le_div_iff₀ h two_pos, div_eq_div_iff h.ne' two_ne_zero]
  refine ⟨by nlinarith [sq_nonneg (v₁ - v₂)], fun h => ?_, fun h => by subst h; ring⟩
  have : (v₁ - v₂) ^ 2 = 0 := by linarith
  exact sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 this)

/-! ## Uvod in trije poskusi -/

/-- Uvod: 5 m v 10 s in 5 m v 2,5 s; sredina hitrosti je 1,25, povprečna hitrost pa 0,8.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#uvod
besedilo: »Njeni hitrosti sta bili $0{,}5\,\mathrm{m/s}$ in $2\,\mathrm{m/s}$. Kolikšna je bila povprečna hitrost za pot tja in nazaj? Skoraj vsi rečejo $1{,}25\,\mathrm{m/s}$, saj je to sredina obeh hitrosti. Pravilno je $0{,}8\,\mathrm{m/s}$.« -/
theorem uvod : (5 : ℝ) / 10 = 0.5 ∧ (5 : ℝ) / 2.5 = 2 ∧ ((0.5 : ℝ) + 2) / 2 = 1.25 ∧
    povp [(5, 10), (5, 2.5)] = 0.8 ∧ (0.8 : ℝ) ≠ 1.25 := by
  norm_num [povp, potSk, casSk]

/-- Prvi poskus: 4 s s hitrostjo 0,5 in 4 s s hitrostjo 2 je 2 + 8 = 10, toliko kot 5 tja in 5 nazaj.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#prvi-poskus
besedilo: »Pri prvem hodiš $4\,\mathrm{s}$ počasi ($0{,}5\,\mathrm{m/s}$) in nato $4\,\mathrm{s}$ hitro ($2\,\mathrm{m/s}$); skupaj prehodiš $2\,\mathrm{m} + 8\,\mathrm{m} = 10\,\mathrm{m}$, enako kot tja in nazaj.« -/
theorem prvi_poskus : (poCasu 0.5 4).1 = 2 ∧ (poCasu 2 4).1 = 8 ∧ (2 : ℝ) + 8 = 10 ∧
    potSk [poCasu 0.5 4, poCasu 2 4] = 10 ∧ potSk [poPoti 0.5 5, poPoti 2 5] = 10 := by
  norm_num [potSk, poCasu, poPoti]

/-- Tabela: enaka časa.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-enaka-casa
besedilo: »| enaka časa | $10$ | $8$ | $1{,}25$ |« -/
theorem tabela_enaka_casa : potSk [poCasu 0.5 4, poCasu 2 4] = 10 ∧ casSk [poCasu 0.5 4, poCasu 2 4] = 8 ∧
    povp [poCasu 0.5 4, poCasu 2 4] = 1.25 := by
  norm_num [povp, potSk, casSk, poCasu]

/-- Tabela: enaki poti.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-enaki-poti
besedilo: »| enaki poti | $10$ | $12{,}5$ | $0{,}8$ |« -/
theorem tabela_enaki_poti : potSk [poPoti 0.5 5, poPoti 2 5] = 10 ∧ casSk [poPoti 0.5 5, poPoti 2 5] = 12.5 ∧
    povp [poPoti 0.5 5, poPoti 2 5] = 0.8 := by
  norm_num [povp, potSk, casSk, poPoti]

/-- Tabela: postanek 5 s; 0,57 je zaokrožena vrednost.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-postanek
besedilo: »| postanek | $10$ | $17{,}5$ | $0{,}57$ |« -/
theorem tabela_postanek : potSk [poPoti 0.5 5, postanek 5, poPoti 2 5] = 10 ∧
    casSk [poPoti 0.5 5, postanek 5, poPoti 2 5] = 17.5 ∧
    |povp [poPoti 0.5 5, postanek 5, poPoti 2 5] - 0.57| < 0.005 := by
  norm_num [povp, potSk, casSk, poPoti, postanek, abs_lt]

/-- Pri enakih časih je povprečje sredina hitrosti (splošno); pri enakih poteh je v poskusu manjše, počasni del traja štirikrat dlje.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primerjava
besedilo: »Ko oba dela trajata enako dolgo, dobiš res sredino hitrosti. Ko sta enaki poti, je rezultat manjši: počasni del traja štirikrat dlje kot hitri« -/
theorem primerjava : (∀ v₁ v₂ t : ℝ, t ≠ 0 → povp [poCasu v₁ t, poCasu v₂ t] = (v₁ + v₂) / 2) ∧
    povp [poPoti 0.5 5, poPoti 2 5] < (0.5 + 2) / 2 ∧ (poPoti 0.5 5).2 = 4 * (poPoti 2 5).2 := by
  refine ⟨fun v₁ v₂ t ht => ?_, by norm_num [povp, potSk, casSk, poPoti], by norm_num [poPoti]⟩
  simp only [povp, potSk, casSk, poCasu, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  field_simp
  ring

example := primerjava.1 0.5 2 4 (by norm_num)

/-- Postanek p > 0: pot ostane, čas se podaljša, povprečna hitrost se zmanjša.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#postanek-zmanjsa
besedilo: »Postanek poti ne podaljša, čas pa. Zato povprečno hitrost še zmanjša.« -/
theorem postanek_zmanjsa (l : List (ℝ × ℝ)) (p : ℝ) (hs : 0 < potSk l) (ht : 0 < casSk l) (hp : 0 < p) :
    potSk (postanek p :: l) = potSk l ∧ casSk l < casSk (postanek p :: l) ∧ povp (postanek p :: l) < povp l := by
  have h1 : potSk (postanek p :: l) = potSk l := by simp [potSk, postanek]
  have h2 : casSk (postanek p :: l) = p + casSk l := by simp [casSk, postanek]
  refine ⟨h1, by linarith, ?_⟩
  rw [povp, povp, h1, h2]
  exact div_lt_div_of_pos_left hs ht (by linarith)

example := postanek_zmanjsa [(5, 10), (5, 2.5)] 5 (by norm_num [potSk]) (by norm_num [casSk]) (by norm_num)

/-! ## Pravilo -/

/-- Povprečna hitrost s/t je natanko tista stalna hitrost, s katero v času t prideš enako daleč.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#povprecna-hitrost
besedilo: »$$\bar v = \frac{s}{t}$$« -/
theorem povprecna_hitrost (s t v : ℝ) (ht : 0 < t) : v = s / t ↔ s = v * t := by
  rw [eq_div_iff ht.ne']; exact eq_comm

example := povprecna_hitrost 10 12.5 0.8 (by norm_num)

/-- Več odsekov: vsota poti, deljena z vsoto časov, je natanko tista stalna hitrost, s katero vsi odseki skupaj dajo enako pot.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#vec-odsekov
besedilo: »$$\bar v = \frac{s_1 + s_2 + \dots}{t_1 + t_2 + \dots}$$« -/
theorem vec_odsekov (l : List (ℝ × ℝ)) (ht : 0 < (l.map Prod.snd).sum) (v : ℝ) :
    v = (l.map Prod.fst).sum / (l.map Prod.snd).sum ↔ (l.map Prod.fst).sum = potSk (l.map fun o => poCasu v o.2) := by
  have : potSk (l.map fun o => poCasu v o.2) = v * (l.map Prod.snd).sum := by
    clear ht
    unfold potSk
    induction l with
    | nil => simp
    | cons a l ih => rw [List.map_cons, List.map_cons, List.sum_cons, ih, List.map_cons, List.sum_cons, poCasu]; ring
  rw [this, eq_div_iff ht.ne']; exact eq_comm

example := vec_odsekov [(5, 10), (5, 2.5)] (by norm_num) 0.8

/-- Čas odseka iz poti in hitrosti; pri različnih hitrostih je sredina pravilna natanko pri enakih časih.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#cas-odseka-in-sredina
besedilo: »Čas posameznega odseka dobiš iz njegove poti in hitrosti, na primer $t_1 = \dfrac{s_1}{v_1}$. Sredina hitrosti $\dfrac{v_1 + v_2}{2}$ je pri različnih hitrostih pravilna samo takrat, ko sta odseka trajala enako dolgo.« -/
theorem cas_odseka_in_sredina (v₁ v₂ s₁ t₁ t₂ : ℝ) (h₁ : 0 < v₁) (hv : v₁ ≠ v₂) (ht₁ : 0 < t₁) (ht₂ : 0 < t₂) :
    (s₁ = v₁ * t₁ ↔ t₁ = s₁ / v₁) ∧ (povp [poCasu v₁ t₁, poCasu v₂ t₂] = (v₁ + v₂) / 2 ↔ t₁ = t₂) := by
  refine ⟨by rw [eq_div_iff h₁.ne', mul_comm t₁]; exact eq_comm, ?_⟩
  simp only [povp, potSk, casSk, poCasu, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero]
  rw [div_eq_div_iff (by positivity) two_ne_zero]
  constructor
  · intro h
    have : (v₁ - v₂) * (t₁ - t₂) = 0 := by linarith
    rcases mul_eq_zero.1 this with h | h
    · exact absurd (sub_eq_zero.1 h) hv
    · exact sub_eq_zero.1 h
  · rintro rfl; ring

example := cas_odseka_in_sredina 0.5 2 5 10 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pri enakih poteh je povprečje vedno manjše od sredine (različni hitrosti), enako le pri v₁ = v₂; počasnejši del traja dlje.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#vedno-manjsa
besedilo: »Vedno manjša. S počasnejšo hitrostjo hodiš dlje časa, zato ta hitrost v celotnem času prevlada. Enaki bi bili le pri $v_1 = v_2$.« -/
theorem vedno_manjsa (v₁ v₂ s : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hs : 0 < s) :
    (v₁ ≠ v₂ → povp [poPoti v₁ s, poPoti v₂ s] < (v₁ + v₂) / 2) ∧ (v₁ < v₂ → (poPoti v₂ s).2 < (poPoti v₁ s).2) ∧
    (povp [poPoti v₁ s, poPoti v₂ s] = (v₁ + v₂) / 2 ↔ v₁ = v₂) := by
  rw [enaki_poti_povp h₁ h₂ hs]
  obtain ⟨h, h'⟩ := harm_lt h₁ h₂
  exact ⟨fun hn => lt_of_le_of_ne h fun e => hn (h'.1 e), fun hv => div_lt_div_of_pos_left hs h₁ hv, h'⟩

example := (vedno_manjsa 0.5 2 5 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (vedno_manjsa 0.5 2 5 (by norm_num) (by norm_num) (by norm_num)).2.1 (by norm_num)

/-- Enaki poti: vstavljena časa, pot se pokrajša (rezultat je za vsaki poti s, s' isti).
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#pot-se-pokrajsa
besedilo: »Kadar sta poti enaki ($s$ tja in $s$ nazaj), vstavi $t_1 = \dfrac{s}{v_1}$ in $t_2 = \dfrac{s}{v_2}$ v $\bar v = \dfrac{2s}{t_1 + t_2}$. Pot $s$ se pokrajša in ostane zapis brez poti, uporaben pri vprašanjih »tja in nazaj«:« -/
theorem pot_se_pokrajsa (v₁ v₂ s s' t₁ t₂ : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hs : 0 < s) (hs' : 0 < s')
    (e₁ : t₁ = s / v₁) (e₂ : t₂ = s / v₂) :
    povp [poPoti v₁ s, poPoti v₂ s] = 2 * s / (t₁ + t₂) ∧
    2 * s / (t₁ + t₂) = povp [poPoti v₁ s', poPoti v₂ s'] := by
  have : povp [poPoti v₁ s, poPoti v₂ s] = 2 * s / (t₁ + t₂) := by
    simp [povp, potSk, casSk, poPoti, e₁, e₂, two_mul]
  exact ⟨this, by rw [← this, enaki_poti_povp h₁ h₂ hs, enaki_poti_povp h₁ h₂ hs']⟩

example := pot_se_pokrajsa 0.5 2 5 7 10 2.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povprečna hitrost tja in nazaj po isti poti.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tja-in-nazaj
besedilo: »$$\bar v = \frac{2 v_1 v_2}{v_1 + v_2}$$« -/
theorem tja_in_nazaj (v₁ v₂ s : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hs : 0 < s) :
    povp [poPoti v₁ s, poPoti v₂ s] = 2 * v₁ * v₂ / (v₁ + v₂) := enaki_poti_povp h₁ h₂ hs

example := tja_in_nazaj 0.5 2 5 (by norm_num) (by norm_num) (by norm_num)

/-- Kuhinjski poskus po obrazcu.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#kuhinja-obrazec
besedilo: »Za kuhinjski poskus: $\dfrac{2 \cdot 0{,}5 \cdot 2}{0{,}5 + 2} = 0{,}8$, enako kot v tabeli.« -/
theorem kuhinja_obrazec : (2 * 0.5 * 2 : ℝ) / (0.5 + 2) = 0.8 ∧ povp [poPoti 0.5 5, poPoti 2 5] = 0.8 := by
  norm_num [povp, potSk, casSk, poPoti]

/-! ## Dve telesi hkrati -/

/-- Mravlji ob času 10.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#mravlji-10
besedilo: »| $10$ | $150$ | $190$ |« -/
theorem mravlji_10 : nasproti 200 3 2 10 = 150 ∧ lovljenje 200 3 2 10 = 190 := by norm_num [nas, lov]

/-- Mravlji ob času 20.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#mravlji-20
besedilo: »| $20$ | $100$ | $180$ |« -/
theorem mravlji_20 : nasproti 200 3 2 20 = 100 ∧ lovljenje 200 3 2 20 = 180 := by norm_num [nas, lov]

/-- Mravlji ob času 40.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#mravlji-40
besedilo: »| $40$ | $0$ | $160$ |« -/
theorem mravlji_40 : nasproti 200 3 2 40 = 0 ∧ lovljenje 200 3 2 40 = 160 := by norm_num [nas, lov]

/-- V vsaki sekundi se razmik zmanjša za 3 + 2 = 5 oziroma za 3 − 2 = 1.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#razmik-na-sekundo
besedilo: »V stolpcu »nasproti« se razmik vsako sekundo zmanjša za $5\,\mathrm{cm}$, kar je $3 + 2$. Vsaka mravlja prileze svoj del in oba dela se seštejeta. V stolpcu »lovljenje« se zmanjša le za $1\,\mathrm{cm}$, kar je $3 - 2$: hitrejša se v sekundi približa za $3\,\mathrm{cm}$, počasnejša pa se ji za $2\,\mathrm{cm}$ odmakne.« -/
theorem razmik_na_sekundo : (∀ t, nasproti 200 3 2 t - nasproti 200 3 2 (t + 1) = 5) ∧ (5 : ℝ) = 3 + 2 ∧
    (∀ t, lovljenje 200 3 2 t - lovljenje 200 3 2 (t + 1) = 1) ∧ (1 : ℝ) = 3 - 2 ∧
    (∀ t, lega 0 3 (t + 1) - lega 0 3 t = 3) ∧ (∀ t, lega 200 2 (t + 1) - lega 200 2 t = 2) := by
  simp only [nas, lov, lega]
  exact ⟨fun t => by ring, by norm_num, fun t => by ring, by norm_num, fun t => by ring, fun t => by ring⟩

/-- Srečevanje: začetni razmik d, razmik se v času h zmanjša za (v₁ + v₂)·h.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#srecevanje-razmik
besedilo: »Telesi se gibljeta drugo proti drugemu, začetni razmik je $d$. Razmik se manjša s hitrostjo $v_1 + v_2$« -/
theorem srecevanje_razmik (d v₁ v₂ : ℝ) : nasproti d v₁ v₂ 0 = d ∧
    ∀ t h, nasproti d v₁ v₂ t - nasproti d v₁ v₂ (t + h) = (v₁ + v₂) * h := by
  simp only [nas]; exact ⟨by ring, fun t h => by ring⟩

/-- Srečanje: legi sta enaki natanko ob t = d/(v₁ + v₂).
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#srecanje
besedilo: »$$t = \frac{d}{v_1 + v_2}$$« -/
theorem srecanje (d v₁ v₂ t : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    lega 0 v₁ t = lega d (-v₂) t ↔ t = d / (v₁ + v₂) := srecanje_t (by linarith) t

example := srecanje 200 3 2 40 (by norm_num) (by norm_num)

/-- Dohitevanje: razmik se v času h zmanjša za (v₁ − v₂)·h.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#dohitevanje-razmik
besedilo: »Telesi se gibljeta v isto smer, hitrejše ($v_1$) je zadaj. Razmik se manjša z razliko hitrosti« -/
theorem dohitevanje_razmik (d v₁ v₂ : ℝ) : lovljenje d v₁ v₂ 0 = d ∧
    ∀ t h, lovljenje d v₁ v₂ t - lovljenje d v₁ v₂ (t + h) = (v₁ - v₂) * h := by
  simp only [lov]; exact ⟨by ring, fun t h => by ring⟩

/-- Dohitevanje: legi sta enaki natanko ob t = d/(v₁ − v₂), če je v₁ > v₂.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#dohitevanje
besedilo: »$$t = \frac{d}{v_1 - v_2}$$« -/
theorem dohitevanje (d v₁ v₂ t : ℝ) (h : v₂ < v₁) : lega 0 v₁ t = lega d v₂ t ↔ t = d / (v₁ - v₂) := dohitevanje_t h t

example := dohitevanje 200 3 2 200 (by norm_num)

/-- Pri v₁ ≤ v₂ in razmiku d > 0 zasledovalec ubežnika nikoli ne dohiti.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#nikoli-ne-dohiti
besedilo: »Pri $v_1 \le v_2$ do dohitevanja nikoli ne pride.« -/
theorem nikoli_ne_dohiti (d v₁ v₂ : ℝ) (hd : 0 < d) (h : v₁ ≤ v₂) (t : ℝ) (ht : 0 ≤ t) :
    lega 0 v₁ t < lega d v₂ t := by
  unfold lega; nlinarith

example := nikoli_ne_dohiti 200 2 3 (by norm_num) (by norm_num) 5 (by norm_num)

/-- Zamik: ubežnik je ob štartu zasledovalca v₂·t₀ pred njim; od tam se računa z razliko hitrosti.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#prednost
besedilo: »Če zasledovalec krene iz istega kraja $t_0$ pozneje, ima ubežnik takrat **prednost** $d = v_2 \cdot t_0$. Šele od tega trenutka naprej računaš z razliko hitrosti.« -/
theorem prednost (v₁ v₂ t₀ t : ℝ) (h : v₂ < v₁) : lega 0 v₂ t₀ - 0 = v₂ * t₀ ∧
    (lega 0 v₁ t = lega 0 v₂ (t₀ + t) ↔ t = v₂ * t₀ / (v₁ - v₂)) := by
  refine ⟨by unfold lega; ring, ?_⟩
  rw [← dohitevanje_t h]; unfold lega; constructor <;> intro h <;> linarith

example := prednost 6 1.5 240 80 (by norm_num)

/-- Obe mravlji za 1 hitrejši: še vedno po 200, razlika hitrosti 4 − 3 = 1 = 3 − 2.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#obe-hitrejsi
besedilo: »Ob istem času, po $200\,\mathrm{s}$. Razmik se manjša z razliko hitrosti, $4 - 3 = 1\,\mathrm{cm/s}$, ta pa je enaka kot prej.« -/
theorem obe_hitrejsi : (∀ t, lega 0 3 t = lega 200 2 t ↔ t = 200) ∧ (∀ t, lega 0 4 t = lega 200 3 t ↔ t = 200) ∧
    (4 : ℝ) - 3 = 1 ∧ (3 : ℝ) - 2 = 1 := by
  refine ⟨fun t => ?_, fun t => ?_, by norm_num, by norm_num⟩ <;> rw [dohitevanje_t (by norm_num)] <;> norm_num

/-- Avto A dohiti avto B po 2 h; če obe hitrosti povečaš za 20 (ali za poljuben c), se čas ne spremeni.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#avta
besedilo: »izberi »Dohitevanje« in nastavi $v_1 = 60\,\mathrm{km/h}$, $v_2 = 40\,\mathrm{km/h}$ ter razdaljo $40\,\mathrm{km}$. Avto A dohiti avto B po $2\,\mathrm{h}$. Nato obe hitrosti povečaj za $20\,\mathrm{km/h}$. Opazi, da se čas ne spremeni.« -/
theorem avta : (∀ t, lega 0 60 t = lega 40 40 t ↔ t = 2) ∧ (∀ t, lega 0 (60 + 20) t = lega 40 (40 + 20) t ↔ t = 2) ∧
    ∀ c t : ℝ, lega 0 (60 + c) t = lega 40 (40 + c) t ↔ t = 2 := by
  have h : ∀ c t : ℝ, lega 0 (60 + c) t = lega 40 (40 + c) t ↔ t = 2 := fun c t => by
    rw [dohitevanje_t (by linarith), show 60 + c - (40 + c) = 20 by ring]; norm_num
  exact ⟨fun t => by simpa using h 0 t, h 20, h⟩

/-! ## Primer 1 -/

/-- Primer 1, obrazec: iz hitrosti na odsekih sledita časa, povprečje šteje tudi postanek.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-obrazec
besedilo: »$\bar v = \dfrac{s_1 + s_2}{t_1 + t_2 + t_3}$, pri tem je $t_1 = \dfrac{s_1}{v_1}$ in $t_2 = \dfrac{s_2}{v_2}$« -/
theorem primer1_obrazec (s₁ s₂ v₁ v₂ t₁ t₂ t₃ : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (e₁ : s₁ = v₁ * t₁) (e₂ : s₂ = v₂ * t₂) :
    povp [(s₁, t₁), postanek t₃, (s₂, t₂)] = (s₁ + s₂) / (t₁ + t₂ + t₃) ∧ t₁ = s₁ / v₁ ∧ t₂ = s₂ / v₂ := by
  refine ⟨?_, by rw [e₁]; field_simp, by rw [e₂]; field_simp⟩
  simp only [povp, potSk, casSk, postanek, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, zero_add]
  congr 1; ring

example := primer1_obrazec 720 720 1.2 0.8 600 900 300 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Minuta v sekundah. -/
def minuta : ℝ := 60

/-- Primer 1, korak 1.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-postanek
besedilo: »Pretvorimo postanek v sekunde: $t_3 = 5 \cdot 60\,\mathrm{s} = 300\,\mathrm{s}$.« -/
theorem primer1_postanek : 5 * minuta = 5 * 60 ∧ 5 * minuta = 300 := by norm_num [minuta]

/-- Primer 1, korak 2: edini čas, v katerem s hitrostjo 1,2 prehodi 720.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-tja
besedilo: »Čas poti tja: $t_1 = \dfrac{720\,\mathrm{m}}{1{,}2\,\mathrm{m/s}} = 600\,\mathrm{s}$.« -/
theorem primer1_tja (t : ℝ) : (1.2 * t = 720 ↔ t = 720 / 1.2) ∧ (720 : ℝ) / 1.2 = 600 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 1, korak 3; nazaj traja dlje kot tja.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-nazaj
besedilo: »Čas poti nazaj: $t_2 = \dfrac{720\,\mathrm{m}}{0{,}8\,\mathrm{m/s}} = 900\,\mathrm{s}$. Nazaj hodi počasneje, zato dlje.« -/
theorem primer1_nazaj (t : ℝ) : (0.8 * t = 720 ↔ t = 720 / 0.8) ∧ (720 : ℝ) / 0.8 = 900 ∧ (0.8 : ℝ) < 1.2 ∧ (600 : ℝ) < 900 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by norm_num⟩

/-- Primer 1, korak 4: čas izleta s postankom.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-cas
besedilo: »Celoten čas s postankom, ker je del izleta: $t = 600\,\mathrm{s} + 900\,\mathrm{s} + 300\,\mathrm{s} = 1800\,\mathrm{s}$.« -/
theorem primer1_cas : casSk [poPoti 1.2 720, postanek 300, poPoti 0.8 720] = 600 + 900 + 300 ∧
    (600 : ℝ) + 900 + 300 = 1800 := by
  norm_num [casSk, poPoti, postanek]

/-- Primer 1, korak 5: pot izleta.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-pot
besedilo: »Celotna pot: $s = 2 \cdot 720\,\mathrm{m} = 1440\,\mathrm{m}$.« -/
theorem primer1_pot : potSk [poPoti 1.2 720, postanek 300, poPoti 0.8 720] = 2 * 720 ∧ (2 : ℝ) * 720 = 1440 := by
  norm_num [potSk, poPoti, postanek]

/-- Primer 1, korak 6: povprečna hitrost izleta.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-povprecna
besedilo: »$\bar v = \dfrac{1440\,\mathrm{m}}{1800\,\mathrm{s}} = 0{,}8\,\mathrm{m/s}$.« -/
theorem primer1_povprecna : povp [poPoti 1.2 720, postanek 300, poPoti 0.8 720] = 1440 / 1800 ∧ (1440 : ℝ) / 1800 = 0.8 := by
  norm_num [povp, potSk, casSk, poPoti, postanek]

/-- Primer 1, odgovor: 0,8; brez postanka 0,96; sredina 1.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer1-odgovor
besedilo: »Majina povprečna hitrost je $0{,}8\,\mathrm{m/s}$. Brez postanka bi bila $0{,}96\,\mathrm{m/s}$, sredina hitrosti pa je $1\,\mathrm{m/s}$; nobena od teh dveh vrednosti ni odgovor.« -/
theorem primer1_odgovor : povp [poPoti 1.2 720, postanek (5 * minuta), poPoti 0.8 720] = 0.8 ∧
    povp [poPoti 1.2 720, poPoti 0.8 720] = 0.96 ∧ ((1.2 : ℝ) + 0.8) / 2 = 1 ∧ (0.96 : ℝ) ≠ 0.8 ∧ (1 : ℝ) ≠ 0.8 := by
  norm_num [povp, potSk, casSk, poPoti, postanek, minuta]

/-! ## Primer 2 -/

/-- Primer 2, obrazec: ob srečanju je čas d/(v₁ + v₂), prvi je pri v₁·t.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer2-obrazec
besedilo: »$t = \dfrac{d}{v_1 + v_2}$, nato $s_1 = v_1 \cdot t$« -/
theorem primer2_obrazec (d v₁ v₂ t s₁ : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    (lega 0 v₁ t = lega d (-v₂) t ∧ s₁ = lega 0 v₁ t) ↔ (t = d / (v₁ + v₂) ∧ s₁ = v₁ * t) := by
  rw [srecanje_t (by linarith)]; simp [lega]

example := primer2_obrazec 900 1.8 1.2 300 540 (by norm_num) (by norm_num)

/-- Primer 2, korak 1.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer2-razmik
besedilo: »Gibljeta se drug proti drugemu, zato se razmik manjša s hitrostjo $v_1 + v_2 = 3\,\mathrm{m/s}$.« -/
theorem primer2_razmik : (1.8 : ℝ) + 1.2 = 3 ∧ ∀ t, nasproti 900 1.8 1.2 t - nasproti 900 1.8 1.2 (t + 1) = 3 := by
  simp only [nas]; exact ⟨by norm_num, fun t => by ring⟩

/-- Primer 2, korak 2.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer2-cas
besedilo: »$t = \dfrac{900\,\mathrm{m}}{3\,\mathrm{m/s}} = 300\,\mathrm{s}$, to je $5\,\mathrm{min}$.« -/
theorem primer2_cas : (∀ t, lega 0 1.8 t = lega 900 (-1.2) t ↔ t = 900 / 3) ∧ (900 : ℝ) / 3 = 300 ∧ 300 = 5 * minuta := by
  refine ⟨fun t => ?_, by norm_num, by norm_num [minuta]⟩
  rw [srecanje_t (by norm_num)]; norm_num

/-- Primer 2, korak 3.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer2-mama
besedilo: »Mama v tem času prehodi $s_1 = 1{,}8\,\mathrm{m/s} \cdot 300\,\mathrm{s} = 540\,\mathrm{m}$.« -/
theorem primer2_mama : lega 0 1.8 300 = 1.8 * 300 ∧ (1.8 : ℝ) * 300 = 540 := by norm_num [lega]

/-- Primer 2, korak 4.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer2-preizkus
besedilo: »Preverimo z Jakovo potjo: $s_2 = 1{,}2\,\mathrm{m/s} \cdot 300\,\mathrm{s} = 360\,\mathrm{m}$, skupaj $540\,\mathrm{m} + 360\,\mathrm{m} = 900\,\mathrm{m}$.« -/
theorem primer2_preizkus : 900 - lega 900 (-1.2) 300 = 1.2 * 300 ∧ (1.2 : ℝ) * 300 = 360 ∧ (540 : ℝ) + 360 = 900 := by
  norm_num [lega]

/-- Primer 2, odgovor: edino srečanje je po 5 min, 540 od doma.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer2-odgovor
besedilo: »srečata se po $5\,\mathrm{min}$, $540\,\mathrm{m}$ od doma.« -/
theorem primer2_odgovor (t x : ℝ) : (x = lega 0 1.8 t ∧ x = lega 900 (-1.2) t) ↔ (t = 5 * minuta ∧ x = 540) := by
  unfold lega minuta
  constructor
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 3 -/

/-- Primer 3, obrazec: prednost v₂·t₀, nato čas dohitevanja.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-obrazec
besedilo: »prednost $d = v_2 \cdot t_0$, nato $t = \dfrac{d}{v_1 - v_2}$« -/
theorem primer3_obrazec (v₁ v₂ t₀ t d : ℝ) (h : v₂ < v₁) (hd : d = lega 0 v₂ t₀) :
    d = v₂ * t₀ ∧ (lega 0 v₁ t = lega 0 v₂ (t₀ + t) ↔ t = d / (v₁ - v₂)) := by
  have e : d = v₂ * t₀ := by rw [hd]; unfold lega; ring
  rw [e]; exact ⟨rfl, (prednost v₁ v₂ t₀ t h).2⟩

example := primer3_obrazec 6 1.5 240 80 360 (by norm_num) (by norm_num [lega])

/-- Primer 3, korak 1.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-zamik
besedilo: »Zamik v sekundah: $t_0 = 4 \cdot 60\,\mathrm{s} = 240\,\mathrm{s}$.« -/
theorem primer3_zamik : 4 * minuta = 4 * 60 ∧ 4 * minuta = 240 := by norm_num [minuta]

/-- Primer 3, korak 2.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-prednost
besedilo: »Timova prednost, ko mama krene: $d = 1{,}5\,\mathrm{m/s} \cdot 240\,\mathrm{s} = 360\,\mathrm{m}$.« -/
theorem primer3_prednost : lega 0 1.5 240 = 1.5 * 240 ∧ (1.5 : ℝ) * 240 = 360 := by norm_num [lega]

/-- Primer 3, korak 3.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-razlika
besedilo: »Gibljeta se v isto smer, zato se razmik manjša z razliko hitrosti: $v_1 - v_2 = 4{,}5\,\mathrm{m/s}$.« -/
theorem primer3_razlika : (6 : ℝ) - 1.5 = 4.5 ∧ ∀ t, lovljenje 360 6 1.5 t - lovljenje 360 6 1.5 (t + 1) = 6 - 1.5 := by
  simp only [lov]; exact ⟨by norm_num, fun t => by ring⟩

/-- Primer 3, korak 4.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-cas
besedilo: »$t = \dfrac{360\,\mathrm{m}}{4{,}5\,\mathrm{m/s}} = 80\,\mathrm{s}$.« -/
theorem primer3_cas : (∀ t, lega 0 6 t = lega 360 1.5 t ↔ t = 360 / 4.5) ∧ (360 : ℝ) / 4.5 = 80 := by
  refine ⟨fun t => ?_, by norm_num⟩
  rw [dohitevanje_t (by norm_num)]; norm_num

/-- Primer 3, korak 5.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-kraj
besedilo: »Kraj: mama prevozi $6\,\mathrm{m/s} \cdot 80\,\mathrm{s} = 480\,\mathrm{m}$, kar je manj kot $800\,\mathrm{m}$.« -/
theorem primer3_kraj : lega 0 6 80 = 6 * 80 ∧ (6 : ℝ) * 80 = 480 ∧ (480 : ℝ) < 800 := by norm_num [lega]

/-- Primer 3, korak 6: Tim je takrat na istem mestu.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-preizkus
besedilo: »Preverimo s Timom: $360\,\mathrm{m} + 1{,}5\,\mathrm{m/s} \cdot 80\,\mathrm{s} = 480\,\mathrm{m}$. Ujema se.« -/
theorem primer3_preizkus : lega 360 1.5 80 = 360 + 1.5 * 80 ∧ (360 : ℝ) + 1.5 * 80 = 480 ∧ lega 360 1.5 80 = lega 0 6 80 := by
  norm_num [lega]

/-- Primer 3, odgovor: Tim krene 4 min prej; edino dohitevanje je po 80 s vožnje, 480 od doma, pred trgovino pri 800.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer3-odgovor
besedilo: »mama Tima dohiti po $80\,\mathrm{s}$ vožnje, $480\,\mathrm{m}$ od doma, torej še pred trgovino.« -/
theorem primer3_odgovor (t x : ℝ) : ((x = lega 0 6 t ∧ x = lega 0 1.5 (4 * minuta + t)) ↔ (t = 80 ∧ x = 480)) ∧
    (480 : ℝ) < 800 := by
  unfold lega minuta
  refine ⟨⟨?_, ?_⟩, by norm_num⟩
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-! ## Primer 4 -/

/-- Primer 4, obrazca: splošni in za enaki poti.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer4-obrazec
besedilo: »$\bar v = \dfrac{s_1 + s_2}{t_1 + t_2}$ ali za enaki poti $\bar v = \dfrac{2 v_1 v_2}{v_1 + v_2}$« -/
theorem primer4_obrazec (s₁ s₂ v₁ v₂ t₁ t₂ : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hs : 0 < s₁) (e₁ : s₁ = v₁ * t₁) (e₂ : s₂ = v₂ * t₂) :
    povp [(s₁, t₁), (s₂, t₂)] = (s₁ + s₂) / (t₁ + t₂) ∧
    (s₁ = s₂ → povp [(s₁, t₁), (s₂, t₂)] = 2 * v₁ * v₂ / (v₁ + v₂)) := by
  refine ⟨by simp [povp, potSk, casSk], fun h => ?_⟩
  have h1 : t₁ = s₁ / v₁ := by rw [e₁]; field_simp
  have h2 : t₂ = s₁ / v₂ := by rw [h, e₂]; field_simp
  rw [← h, h1, h2]; exact enaki_poti_povp h₁ h₂ hs

example := (primer4_obrazec 1200 1200 6 3 200 400 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)).2 rfl

/-- Primer 4, korak 1: rezultat ni odvisen od izbrane poti: pogoj za povprečje 4 je pri vsaki poti s enak kot pri 1200.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer4-izbira-poti
besedilo: »Dolžina poti ni dana, rezultat pa od nje ni odvisen. Zato si jo izberemo sami, tako da bodo števila lepa: $s_1 = s_2 = 1200\,\mathrm{m}$.« -/
theorem primer4_izbira_poti (s v : ℝ) (hs : 0 < s) (hv : 0 < v) :
    povp [poPoti 6 s, poPoti v s] = 4 ↔ povp [poPoti 6 1200, poPoti v 1200] = 4 := by
  rw [enaki_poti_povp (by norm_num) hv hs, enaki_poti_povp (by norm_num) hv (by norm_num)]

example := primer4_izbira_poti 500 3 (by norm_num) (by norm_num)

/-- Primer 4, korak 2.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer4-tja
besedilo: »Čas poti tja: $t_1 = \dfrac{1200\,\mathrm{m}}{6\,\mathrm{m/s}} = 200\,\mathrm{s}$.« -/
theorem primer4_tja (t : ℝ) : (6 * t = 1200 ↔ t = 1200 / 6) ∧ (1200 : ℝ) / 6 = 200 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num⟩

/-- Primer 4, korak 3.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer4-cas
besedilo: »Za povprečje $4\,\mathrm{m/s}$ mora cela pot trajati $t = \dfrac{2400\,\mathrm{m}}{4\,\mathrm{m/s}} = 600\,\mathrm{s}$.« -/
theorem primer4_cas (t : ℝ) (ht : 0 < t) : ((1200 + 1200) / t = 4 ↔ t = 2400 / 4) ∧ (2400 : ℝ) / 4 = 600 := by
  refine ⟨?_, by norm_num⟩
  rw [div_eq_iff ht.ne']; constructor <;> intro h <;> linarith

example := primer4_cas 600 (by norm_num)

/-- Primer 4, rešitev: v₂ = 3 je edina hitrost nazaj s povprečjem 4; sredina bi zahtevala 2, kar je napačno.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#primer4-resitev
besedilo: »$t_2 = 600\,\mathrm{s} - 200\,\mathrm{s} = 400\,\mathrm{s}$ in $v_2 = \dfrac{1200\,\mathrm{m}}{400\,\mathrm{s}} = 3\,\mathrm{m/s}$. Preizkus s formulo: $\dfrac{2 \cdot 6 \cdot 3}{6 + 3} = 4$. Sredina hitrosti bi napačno dala $2\,\mathrm{m/s}$.« -/
theorem primer4_resitev : (600 : ℝ) - 200 = 400 ∧ (1200 : ℝ) / 400 = 3 ∧ (2 * 6 * 3 : ℝ) / (6 + 3) = 4 ∧
    (∀ s v : ℝ, 0 < s → 0 < v → (povp [poPoti 6 s, poPoti v s] = 4 ↔ v = 3)) ∧
    (∀ v : ℝ, (6 + v) / 2 = 4 ↔ v = 2) ∧ povp [poPoti 6 1200, poPoti 2 1200] ≠ 4 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun s v hs hv => ?_, fun v => ?_, by norm_num [povp, potSk, casSk, poPoti]⟩
  · rw [enaki_poti_povp (by norm_num) hv hs, div_eq_iff (by positivity)]
    constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

example := primer4_resitev.2.2.2.1 1200 3 (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Tja 4, nazaj 6: sredina 5 velja pri enakih časih, pri enakih poteh je povprečje 4,8, počasni del traja dlje.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#napaka-sredina
besedilo: »»Tja $4\,\mathrm{km/h}$, nazaj $6\,\mathrm{km/h}$, torej povprečno $5\,\mathrm{km/h}$.« -/
theorem napaka_sredina (s t : ℝ) (hs : 0 < s) (ht : 0 < t) : ((4 : ℝ) + 6) / 2 = 5 ∧
    povp [poCasu 4 t, poCasu 6 t] = 5 ∧ (poPoti 6 s).2 < (poPoti 4 s).2 ∧ povp [poPoti 4 s, poPoti 6 s] = 4.8 := by
  refine ⟨by norm_num, by rw [primerjava.1 _ _ _ ht.ne']; norm_num, div_lt_div_of_pos_left hs (by norm_num) (by norm_num), ?_⟩
  rw [enaki_poti_povp (by norm_num) (by norm_num) hs]; norm_num

example := napaka_sredina 12 1 (by norm_num) (by norm_num)

/-- Ko zasledovalec krene, je ubežnik pri v₂·t₀; račun z razdaljo D do cilja namesto prednosti da pravi čas le pri D = v₂·t₀.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#napaka-prednost
besedilo: »Pri zamiku nekateri delijo kar razdaljo do cilja z razliko hitrosti ali čas merijo od napačnega trenutka. Najprej izračunaj, kje je ubežnik, ko zasledovalec krene: $d = v_2 \cdot t_0$.« -/
theorem napaka_prednost (v₁ v₂ t₀ D : ℝ) (h : v₂ < v₁) : lega 0 v₂ t₀ = v₂ * t₀ ∧
    (lega 0 v₁ (D / (v₁ - v₂)) = lega 0 v₂ (t₀ + D / (v₁ - v₂)) ↔ D = v₂ * t₀) := by
  refine ⟨by unfold lega; ring, ?_⟩
  rw [(prednost v₁ v₂ t₀ _ h).2, div_left_inj₀ (sub_pos.2 h).ne']

example := napaka_prednost 6 1.5 240 800 (by norm_num)

/-- Povzetek: povprečna hitrost seznama odsekov je s/t; postanek se prišteje k času, pot ostane.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#povzetek-povprecna
besedilo: »Povprečna hitrost je celotna pot, deljena s celotnim časom: $\bar v = \dfrac{s}{t}$; postanki štejejo v čas.« -/
theorem povzetek_povprecna (l : List (ℝ × ℝ)) (p : ℝ) (h : 0 < casSk l) (hp : 0 ≤ p) :
    potSk l = povp l * casSk l ∧ povp (postanek p :: l) = potSk l / (casSk l + p) ∧
    potSk l = povp (postanek p :: l) * (casSk l + p) := by
  have h0 : casSk l + p ≠ 0 := by positivity
  have h1 : povp (postanek p :: l) = potSk l / (casSk l + p) := by
    simp [povp, potSk, casSk, postanek, add_comm]
  exact ⟨by unfold povp; field_simp, h1, by rw [h1]; field_simp⟩

example := povzetek_povprecna [(5, 10), (5, 2.5)] 5 (by norm_num [casSk]) (by norm_num)

/-- Povzetek: pri različnih hitrostih sredina velja le pri enakih časih; pri enakih poteh velja 2v₁v₂/(v₁ + v₂), kar je manj.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#povzetek-sredina
besedilo: »Sredina hitrosti velja le pri enakih časih odsekov; pri enakih poteh je $\bar v = \dfrac{2 v_1 v_2}{v_1 + v_2}$ in je manjša od sredine.« -/
theorem povzetek_sredina (v₁ v₂ s t₁ t₂ : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (hv : v₁ ≠ v₂) (hs : 0 < s) (ht₁ : 0 < t₁) (ht₂ : 0 < t₂) :
    (povp [poCasu v₁ t₁, poCasu v₂ t₂] = (v₁ + v₂) / 2 ↔ t₁ = t₂) ∧
    povp [poPoti v₁ s, poPoti v₂ s] = 2 * v₁ * v₂ / (v₁ + v₂) ∧ 2 * v₁ * v₂ / (v₁ + v₂) < (v₁ + v₂) / 2 := by
  obtain ⟨h, h'⟩ := harm_lt h₁ h₂
  exact ⟨(cas_odseka_in_sredina v₁ v₂ 0 t₁ t₂ h₁ hv ht₁ ht₂).2, enaki_poti_povp h₁ h₂ hs, lt_of_le_of_ne h fun e => hv (h'.1 e)⟩

example := povzetek_sredina 4 6 12 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek, srečevanje: razmik ob t je d − (v₁ + v₂)t in je 0 natanko ob t = d/(v₁ + v₂).
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#povzetek-srecevanje
besedilo: »Srečevanje: razmik $d$ se manjša z $v_1 + v_2$, zato $t = \dfrac{d}{v_1 + v_2}$.« -/
theorem povzetek_srecevanje (d v₁ v₂ t : ℝ) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    nasproti d v₁ v₂ t = d - (v₁ + v₂) * t ∧ (nasproti d v₁ v₂ t = 0 ↔ t = d / (v₁ + v₂)) := by
  refine ⟨nas .., ?_⟩
  rw [← srecanje_t (by linarith), nasproti, sub_eq_zero]; exact eq_comm

example := povzetek_srecevanje 200 3 2 40 (by norm_num) (by norm_num)

/-- Povzetek, dohitevanje: razmik ob t je d − (v₁ − v₂)t in je 0 natanko ob t = d/(v₁ − v₂); pri zamiku je prednost v₂·t₀.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#povzetek-dohitevanje
besedilo: »Dohitevanje: razmik se manjša z $v_1 - v_2$, zato $t = \dfrac{d}{v_1 - v_2}$; pri zamiku je prednost $d = v_2 \cdot t_0$.« -/
theorem povzetek_dohitevanje (d v₁ v₂ t t₀ : ℝ) (h : v₂ < v₁) :
    lovljenje d v₁ v₂ t = d - (v₁ - v₂) * t ∧ (lovljenje d v₁ v₂ t = 0 ↔ t = d / (v₁ - v₂)) ∧
    lega 0 v₂ t₀ - lega 0 v₁ 0 = v₂ * t₀ := by
  refine ⟨lov .., ?_, by unfold lega; ring⟩
  rw [← dohitevanje_t h, lovljenje, sub_eq_zero]; exact eq_comm

example := povzetek_dohitevanje 360 6 1.5 80 240 (by norm_num)

/-! ## S številkami in zgodba -/

/-- Tim in mama v 20 s; Tim je na začetku 360 pred mamo.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#korak-dvajset-sekund
besedilo: »Tim ima $360\,\mathrm{m}$ prednosti in v $20\,\mathrm{s}$ prehodi $30\,\mathrm{m}$, mama pa prevozi $120\,\mathrm{m}$.« -/
theorem korak_dvajset_sekund : lega 360 1.5 0 - lega 0 6 0 = 360 ∧
    (∀ t, lega 360 1.5 (t + 20) - lega 360 1.5 t = 30) ∧ ∀ t, lega 0 6 (t + 20) - lega 0 6 t = 120 := by
  unfold lega; exact ⟨by norm_num, fun t => by ring, fun t => by ring⟩

/-- Tabela ob 20 s.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-20
besedilo: »| $20$ | $390$ | $120$ | $270$ |« -/
theorem tabela_20 : lega 360 1.5 20 = 390 ∧ lega 0 6 20 = 120 ∧ lovljenje 360 6 1.5 20 = 270 := by norm_num [lovljenje, lega]

/-- Tabela ob 40 s.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-40
besedilo: »| $40$ | $420$ | $240$ | $180$ |« -/
theorem tabela_40 : lega 360 1.5 40 = 420 ∧ lega 0 6 40 = 240 ∧ lovljenje 360 6 1.5 40 = 180 := by norm_num [lovljenje, lega]

/-- Tabela ob 60 s.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-60
besedilo: »| $60$ | $450$ | $360$ | $90$ |« -/
theorem tabela_60 : lega 360 1.5 60 = 450 ∧ lega 0 6 60 = 360 ∧ lovljenje 360 6 1.5 60 = 90 := by norm_num [lovljenje, lega]

/-- Tabela ob 80 s.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tabela-80
besedilo: »| $80$ | $480$ | $480$ | $0$ |« -/
theorem tabela_80 : lega 360 1.5 80 = 480 ∧ lega 0 6 80 = 480 ∧ lovljenje 360 6 1.5 80 = 0 := by norm_num [lovljenje, lega]

/-- Razmik: vsakih 20 s za 90 manj, 4,5 na sekundo; nič je natanko ob času iz obrazca.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#razmik-90
besedilo: »Razmik se vsakih $20\,\mathrm{s}$ zmanjša za enakih $90\,\mathrm{m}$, to je $4{,}5\,\mathrm{m}$ na sekundo. Ko pade na nič, je mama Tima dohitela. Formula $t = \dfrac{d}{v_1 - v_2}$ samo preskoči vse vrstice naenkrat.« -/
theorem razmik_90 : (∀ t, lovljenje 360 6 1.5 t - lovljenje 360 6 1.5 (t + 20) = 90) ∧ (90 : ℝ) / 20 = 4.5 ∧
    (∀ t, lovljenje 360 6 1.5 t = 0 ↔ lega 0 6 t = lega 360 1.5 t) ∧
    ∀ t, lovljenje 360 6 1.5 t = 0 ↔ t = 360 / (6 - 1.5) := by
  refine ⟨fun t => by simp only [lov]; ring, by norm_num, fun t => ?_, fun t => (povzetek_dohitevanje 360 6 1.5 t 0 (by norm_num)).2.1⟩
  rw [lovljenje, sub_eq_zero]; exact eq_comm

/-- Zgodba: pot tja vzame 0,5 ure, za povprečje 60 na poti 30 je vsega na voljo 0,5 ure, za vrnitev ostane 0; nobena hitrost nazaj ne zadošča.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#teta-meta
besedilo: »Pot tja ji je vzela $\dfrac{15}{30} = 0{,}5$ ure. Za celo pot, $30\,\mathrm{km}$, s povprečjem $60\,\mathrm{km/h}$ bi smela porabiti prav tako $0{,}5$ ure. Ta čas je že porabila za pot tja. Za vrnitev ji ne ostane nič, zato bi morala nazaj priti v trenutku.« -/
theorem teta_meta : (15 : ℝ) / 30 = 0.5 ∧ (30 : ℝ) / 60 = 0.5 ∧ (0.5 : ℝ) - 0.5 = 0 ∧
    ∀ v : ℝ, 0 < v → povp [poPoti 30 15, poPoti v 15] < 60 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun v hv => ?_⟩
  rw [enaki_poti_povp (by norm_num) hv (by norm_num), div_lt_iff₀ (by positivity)]; linarith

example := teta_meta.2.2.2 100 (by norm_num)

/-! ## Preveri se -/

/-- Natakarja: razmik se vsako sekundo zmanjša za 1,5 + 1 = 2,5.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#natakarja
besedilo: »Hitrost približevanja je $1{,}5 + 1 = 2{,}5\,\mathrm{m/s}$, ker se razmik krajša z obeh koncev hkrati.« -/
theorem natakarja (d : ℝ) : (1.5 : ℝ) + 1 = 2.5 ∧ ∀ t, nasproti d 1.5 1 t - nasproti d 1.5 1 (t + 1) = 1.5 + 1 := by
  simp only [nas]; exact ⟨by norm_num, fun t => by ring⟩

/-- Bratov čas hoje: od 4 do 10 min je 6 min, kar ni Anin čas 10.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#brat-napacen-cas
besedilo: »Toliko časa je hodil brat (od $4$ do $10\,\mathrm{min}$)« -/
theorem brat_napacen_cas : (10 : ℝ) - 4 = 6 ∧ lega 0 100 6 = lega 0 60 10 ∧ (6 : ℝ) ≠ 10 := by norm_num [lega]

/-- Točka P je edino presečišče premic s = 60t in s = 100(t − 4).
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#tocka-p
besedilo: »Točka P leži pri $t = 10\,\mathrm{min}$ in $s = 600\,\mathrm{m}$. Preizkus: Ana v $10\,\mathrm{min}$ prehodi $60 \cdot 10 = 600\,\mathrm{m}$, brat v $6\,\mathrm{min}$ prehodi $100 \cdot 6 = 600\,\mathrm{m}$.« -/
theorem tocka_p : (∀ t s : ℝ, (s = 60 * t ∧ s = 100 * (t - 4)) ↔ (t = 10 ∧ s = 600)) ∧ (60 * 10 : ℝ) = 600 ∧
    (10 : ℝ) - 4 = 6 ∧ (100 * 6 : ℝ) = 600 := by
  refine ⟨fun t s => ⟨?_, ?_⟩, by norm_num, by norm_num, by norm_num⟩
  · rintro ⟨h1, h2⟩; constructor <;> linarith
  · rintro ⟨rfl, rfl⟩; norm_num

/-- Napačnih 48: šteta je le pot do mize; pot za krožnik je 16.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#krozniki-48
besedilo: »Šteješ samo pot do mize. Po vsak naslednji krožnik se moraš vrniti, zato je pot za krožnik $16\,\mathrm{m}$.« -/
theorem krozniki_48 : (6 * 8 : ℝ) / 1 = 48 ∧ (2 * 8 : ℝ) = 16 ∧ (48 : ℝ) ≠ 6 * (16 / 1 + 4) := by norm_num

/-- Napačnih 96: manjkajo postanki.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#krozniki-96
besedilo: »Pozabil si na postanke. Med nalaganjem in odlaganjem čas teče, čeprav stojiš.« -/
theorem krozniki_96 : (6 * 2 * 8 : ℝ) / 1 = 96 ∧ (96 : ℝ) + 6 * 4 = 120 ∧ (96 : ℝ) ≠ 120 := by norm_num

/-- Krožniki: 96 s hoje in 24 s postankov je 120 s = 2 min; brez zadnje vrnitve 11 poti po 8 da 112 s.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#krozniki
besedilo: »Pot: $6 \cdot 2 \cdot 8\,\mathrm{m} = 96\,\mathrm{m}$, pri $1\,\mathrm{m/s}$ je to $96\,\mathrm{s}$. Postanki: $6 \cdot 4\,\mathrm{s} = 24\,\mathrm{s}$. Skupaj približno $120\,\mathrm{s}$, torej dve minuti. Če zadnje vrnitve v kuhinjo ne šteješ, dobiš $112\,\mathrm{s}$« -/
theorem krozniki : (6 * 2 * 8 : ℝ) = 96 ∧ (96 : ℝ) / 1 = 96 ∧ (6 * 4 : ℝ) = 24 ∧ (96 + 24 : ℝ) = 120 ∧ 120 = 2 * minuta ∧
    casSk (List.replicate 6 (poPoti 1 (2 * 8)) ++ List.replicate 6 (postanek 4)) = 120 ∧
    ((6 * 2 - 1) * 8 / 1 + 24 : ℝ) = 112 := by
  norm_num [minuta, casSk, poPoti, postanek, List.replicate]

/-- Napačnih 24: sredina velja le pri enakih časih, v klanec pa vozi trikrat dlje.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#dostavljavec-24
besedilo: »To je sredina hitrosti. Veljala bi le, če bi oba dela trajala enako dolgo, v klanec pa vozi trikrat dlje kot navzdol.« -/
theorem dostavljavec_24 : ((12 : ℝ) + 36) / 2 = 24 ∧
    (∀ t₁ t₂ : ℝ, 0 < t₁ → 0 < t₂ → (povp [poCasu 12 t₁, poCasu 36 t₂] = 24 ↔ t₁ = t₂)) ∧
    ∀ s : ℝ, (poPoti 12 s).2 = 3 * (poPoti 36 s).2 := by
  refine ⟨by norm_num, fun t₁ t₂ h₁ h₂ => ?_, fun s => by simp only [poPoti]; ring⟩
  have h := (cas_odseka_in_sredina 12 36 0 t₁ t₂ (by norm_num) (by norm_num) h₁ h₂).2
  rwa [show ((12 : ℝ) + 36) / 2 = 24 by norm_num] at h

example := dostavljavec_24.2.1 3 1 (by norm_num) (by norm_num)

/-- Dostavljavec: 18 za vsako pot s; z 12 km v vsako smer 60 min in 20 min, skupaj 24 km v 80 min.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#dostavljavec
besedilo: »Poti sta enaki, zato $\bar v = \dfrac{2 \cdot 12 \cdot 36}{12 + 36} = 18\,\mathrm{km/h}$. Brez formule: izberi $12\,\mathrm{km}$ v vsako smer. Tja vozi $60\,\mathrm{min}$, nazaj $20\,\mathrm{min}$, torej $24\,\mathrm{km}$ v $80\,\mathrm{min}$.« -/
theorem dostavljavec : (∀ s : ℝ, 0 < s → povp [poPoti 12 s, poPoti 36 s] = 2 * 12 * 36 / (12 + 36)) ∧
    (2 * 12 * 36 : ℝ) / (12 + 36) = 18 ∧ (poPoti 12 12).2 * 60 = 60 ∧ (poPoti 36 12).2 * 60 = 20 ∧
    (12 + 12 : ℝ) = 24 ∧ (60 + 20 : ℝ) = 80 ∧ (24 : ℝ) / (80 / 60) = 18 :=
  ⟨fun s hs => enaki_poti_povp (by norm_num) (by norm_num) hs, by norm_num, by norm_num [poPoti], by norm_num [poPoti],
    by norm_num, by norm_num, by norm_num⟩

example := dostavljavec.1 12 (by norm_num)

/-- Napačne 4: to je vsota hitrosti, sinova je za 1,5 manjša.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#sin-4
besedilo: »To je hitrost, s katero se manjša razmik, $v_1 + v_2$. Odšteti moraš še maminih $1{,}5\,\mathrm{m/s}$.« -/
theorem sin_4 (v t : ℝ) (h : lega 0 1.5 120 = lega 480 (-v) 120) :
    nasproti 480 1.5 v t - nasproti 480 1.5 v (t + 1) = 4 ∧ 1.5 + v = 4 ∧ v = 4 - 1.5 := by
  unfold lega at h
  have hv : v = 4 - 1.5 := by linarith
  rw [nas, nas, hv]; exact ⟨by ring, by norm_num, rfl⟩

example := sin_4 2.5 0 (by norm_num [lega])

/-- Napačnih 5,5: prišteta mamina hitrost; prav je 4 − 1,5.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#sin-55
besedilo: »Mamino hitrost si prištel. Razmik se manjša z vsoto hitrosti, zato je sinova hitrost $4 - 1{,}5$.« -/
theorem sin_55 : (4 : ℝ) + 1.5 = 5.5 ∧ (∀ v : ℝ, 1.5 + v = 480 / 120 ↔ v = 4 - 1.5) ∧ (5.5 : ℝ) ≠ 4 - 1.5 := by
  refine ⟨by norm_num, fun v => ?_, by norm_num⟩
  constructor <;> intro h <;> linarith

/-- Napačnih 238,5: čas 2 namesto 120.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#sin-2385
besedilo: »Čas $2\,\mathrm{min}$ si vstavil kot $2$ namesto $120\,\mathrm{s}$.« -/
theorem sin_2385 : (480 : ℝ) / 2 - 1.5 = 238.5 ∧ 2 * minuta = 120 ∧ (480 : ℝ) / 120 - 1.5 ≠ 238.5 := by norm_num [minuta]

/-- Mama in sin se po 120 s srečata natanko pri sinovi hitrosti 2,5.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#sin
besedilo: »$v_1 + v_2 = \dfrac{480\,\mathrm{m}}{120\,\mathrm{s}} = 4\,\mathrm{m/s}$, zato je sinova hitrost $4 - 1{,}5 = 2{,}5\,\mathrm{m/s}$.« -/
theorem sin : (∀ v : ℝ, lega 0 1.5 120 = lega 480 (-v) 120 ↔ 1.5 + v = 480 / 120) ∧ (480 : ℝ) / 120 = 4 ∧
    (∀ v : ℝ, 1.5 + v = 4 ↔ v = 4 - 1.5) ∧ (4 : ℝ) - 1.5 = 2.5 := by
  unfold lega
  refine ⟨fun v => ?_, by norm_num, fun v => ?_, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Po 60 min je veliki kazalec spet na 12 (poln krog), mali pri 30°, to je na 1; veliki ga še ni dohitel.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#ura-60
besedilo: »Po eni uri je veliki kazalec spet na 12, mali pa se je medtem premaknil na 1« -/
theorem ura_60 : (6 * 60 : ℝ) = 360 ∧ (0.5 * 60 : ℝ) = 360 / 12 ∧ (6 * 60 - 0.5 * 60 : ℝ) < 360 := by norm_num

/-- Kazalca se po 12.00 prvič pokrijeta (kot med njima je večkratnik 360°) ob t = 360/5,5 ≈ 65,5, med 13.05 in 13.06.
trditev: FIZ-TEK-OS/sestavljeno-gibanje-in-povprecna-hitrost#ura
besedilo: »To je dohitevanje: veliki kazalec mora malega »prehiteti za cel krog«, $360^\circ$. Razmik se manjša s $6 - 0{,}5 = 5{,}5^\circ$ na minuto, zato $t = \dfrac{360}{5{,}5} \approx 65{,}5\,\mathrm{min}$, malo po 13.05.« -/
theorem ura : (6 : ℝ) - 0.5 = 5.5 ∧ (∀ t : ℝ, 6 * t = 0.5 * t + 360 ↔ t = 360 / 5.5) ∧
    (∀ t : ℝ, 0 < t → (∃ k : ℤ, 6 * t - 0.5 * t = 360 * k) → 360 / 5.5 ≤ t) ∧
    |(360 : ℝ) / 5.5 - 65.5| < 0.05 ∧ (60 + 5 : ℝ) < 360 / 5.5 ∧ (360 : ℝ) / 5.5 < 60 + 6 := by
  refine ⟨by norm_num, fun t => by constructor <;> intro h <;> linarith, fun t ht => ?_, by norm_num [abs_lt], by norm_num, by norm_num⟩
  rintro ⟨k, hk⟩
  have h0 : (0 : ℝ) < k := by linarith
  have h1 : (1 : ℝ) ≤ k := by
    have h2 : (0 : ℤ) < k := by exact_mod_cast h0
    exact_mod_cast h2
  linarith

example := ura.2.2.1 (360 / 5.5) (by norm_num) ⟨1, by norm_num⟩

end Evklid.Lekcije.FIZ_TEK_OS.SestavljenoGibanjeInPovprecnaHitrost
