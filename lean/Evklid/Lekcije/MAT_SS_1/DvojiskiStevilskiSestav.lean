/-
vir: content/lessons/MAT-SS-1/dvojiski-stevilski-sestav.md
sha256: 3bc935db5078cfe4fdfc50b987c0f32265c919ba30836cdeac84248576790140
Model: dvojiški zapis je seznam števk, napisan kot v lekciji (skrajno leva števka prva), njegova vrednost je
`dv l = Nat.ofDigits 2 l.reverse`; dvojiški zapis števila n je `zapis n = (Nat.digits 2 n).reverse` (brez vodilnih
ničel). `Nat.digits 2 n` je seznam ostankov pri zaporednem deljenju z 2 od zgoraj navzdol, `zapis n` torej ostanke bere
od spodaj navzgor. `Del a q r` pomeni a = q · 2 + r z ostankom r ∈ {0, 1}; `Biti k L` pomeni seznam L s k števkami 0 ali 1
(spredaj so lahko ničle). Napaka »mestne vrednosti od 2 naprej« je vrednost zapisa z dodatno ničlo na koncu.
Ni v Leanu: zgodbe (Matic, sonda, Arecibo, Eva, števec v avtu) kot besedilo, njihove številke so dokazane;
razlaga »zakaj računalniki« (šum, napetost: tehnični opis); risbe in simulacija; zapis z indeksom (2) in branje
»ena nič ena ena« (dogovor o zapisu); »števec prenaša« (opis; dokazana sta tabela štetja in podvajanje
mestnih vrednosti); tabela mestnih vrednosti po vrsticah (dokazana v `mestne_vrednosti`); besedila nalog, vprašanja,
ponujeni odgovori, navodila za postopek in točkovanje.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_SS_1.DvojiskiStevilskiSestav

/-- Vrednost dvojiškega zapisa, napisanega kot v lekciji (skrajno leva števka prva). -/
def dv (l : List ℕ) : ℕ := Nat.ofDigits 2 l.reverse

/-- Dvojiški zapis števila n (skrajno leva števka prva, brez vodilnih ničel). -/
def zapis (n : ℕ) : List ℕ := (Nat.digits 2 n).reverse

/-- Deljenje z 2 z ostankom: a = q · 2 + r, ostanek r je 0 ali 1. -/
def Del (a q r : ℕ) : Prop := a = q * 2 + r ∧ (r = 0 ∨ r = 1)

/-- Zapis s k biti: seznam k števk, vsaka je 0 ali 1. -/
def Biti (k : ℕ) (L : List ℕ) : Prop := L.length = k ∧ ∀ d ∈ L, d < 2

/-- Skrajno leva števka c pred zapisom L prispeva c · 2^(dolžina L).
pomozno -/
theorem dv_cons (c : ℕ) (L : List ℕ) : dv (c :: L) = c * 2 ^ L.length + dv L := by
  simp only [dv, List.reverse_cons, Nat.ofDigits_append, List.length_reverse, Nat.ofDigits_singleton]
  ring

/-- Števka d, dodana na koncu zapisa L: vrednost je 2 · L + d.
pomozno -/
theorem dv_konec (L : List ℕ) (d : ℕ) : dv (L ++ [d]) = 2 * dv L + d := by
  simp only [dv, List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append, List.singleton_append,
    Nat.ofDigits_cons]
  ring

/-- Zapis s k števkami a_{k−1} … a_1 a_0 ima vrednost ∑ a_i · 2ⁱ (i < k).
pomozno -/
theorem dv_vsota (a : ℕ → ℕ) (k : ℕ) :
    dv ((List.range k).reverse.map a) = ∑ i ∈ Finset.range k, a i * 2 ^ i := by
  induction k with
  | zero => simp [dv]
  | succ k ih =>
    rw [List.range_succ, List.reverse_append, List.reverse_singleton, List.singleton_append, List.map_cons, dv_cons,
      ih, Finset.sum_range_succ]
    simp [add_comm]

/-- Količnik in ostanek pri deljenju z 2 sta natanko določena: a / 2 in a % 2.
pomozno -/
theorem del_iff (a q r : ℕ) : Del a q r ↔ q = a / 2 ∧ r = a % 2 := by
  unfold Del; omega

/-! ## Razlaga -/

/-- Razlaga 1: 307 = 3 · 100 + 0 · 10 + 7 · 1; brez ničle bi bilo 37.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#desetisko
besedilo: »Število $307$ pomeni $3$ stotice, $0$ desetic in $7$ enic: $3 \cdot 100 + 0 \cdot 10 + 7 \cdot 1 = 307$.« -/
theorem desetisko : 307 = 3 * 100 + 0 * 10 + 7 * 1 ∧ Nat.ofDigits 10 [7, 0, 3] = 307 ∧ Nat.ofDigits 10 [7, 3] = 37 := by
  norm_num [Nat.ofDigits]

/-- Razlaga 2 (tabela štetja) in premisli: 1, 10, 11, 100, 101, 110, 111, 1000 so 1, …, 8; 16 = 10000₍₂₎,
1111₍₂₎ = 8 + 4 + 2 + 1 = 15.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#stetje
besedilo: »Zapis $1111$ je število tik pred tem: $8 + 4 + 2 + 1 = 15$.« -/
theorem stetje : zapis 1 = [1] ∧ zapis 2 = [1, 0] ∧ zapis 3 = [1, 1] ∧ zapis 4 = [1, 0, 0] ∧ zapis 5 = [1, 0, 1] ∧
    zapis 6 = [1, 1, 0] ∧ zapis 7 = [1, 1, 1] ∧ zapis 8 = [1, 0, 0, 0] ∧ zapis 16 = [1, 0, 0, 0, 0] ∧
    dv [1, 1, 1, 1] = 8 + 4 + 2 + 1 ∧ 8 + 4 + 2 + 1 = 15 := by
  norm_num [zapis, dv, Nat.ofDigits]

/-- Razlaga 2: zapis z enico in k ničlami je 2ᵏ; vsak naslednji je dvakrat večji.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#enica-nicle
besedilo: »Vsak naslednji zapis z eno enico in samimi ničlami za njo pomeni **dvakrat** večje število od prejšnjega.« -/
theorem enica_nicle (k : ℕ) : dv (1 :: List.replicate k 0) = 2 ^ k ∧ 2 ^ (k + 1) = 2 * 2 ^ k := by
  refine ⟨?_, pow_succ' 2 k⟩
  simp only [dv, List.reverse_cons, List.reverse_replicate, Nat.ofDigits_append, Nat.ofDigits_replicate_zero,
    List.length_replicate, Nat.ofDigits_singleton]
  simp

/-- Razlaga 3: enica na i-tem mestu od desne (šteto od 0) je vredna 2ⁱ; 2⁰ = 1, 2¹ = 2, 2² = 4, 2³ = 8.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#mestne-od-desne
besedilo: »Mestne vrednosti so od desne proti levi $2^0 = 1$, $2^1 = 2$, $2^2 = 4$, $2^3 = 8$« -/
theorem mestne_od_desne : (∀ i : ℕ, dv (1 :: List.replicate i 0) = 2 ^ i) ∧ (2 : ℕ) ^ 0 = 1 ∧ (2 : ℕ) ^ 1 = 2 ∧
    (2 : ℕ) ^ 2 = 4 ∧ (2 : ℕ) ^ 3 = 8 := ⟨fun i => (enica_nicle i).1, by norm_num⟩

/-- Razlaga 3 (tabela): mestne vrednosti 2⁰, …, 2⁷ so 1, 2, 4, 8, 16, 32, 64, 128.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#mestne-vrednosti
besedilo: »**Mestne vrednosti** od desne so $1, 2, 4, 8, 16, 32, 64, 128$ …, to je $2^0, 2^1, 2^2, \dots$« -/
theorem mestne_vrednosti : (2 : ℕ) ^ 0 = 1 ∧ (2 : ℕ) ^ 1 = 2 ∧ (2 : ℕ) ^ 2 = 4 ∧ (2 : ℕ) ^ 3 = 8 ∧
    (2 : ℕ) ^ 4 = 16 ∧ (2 : ℕ) ^ 5 = 32 ∧ (2 : ℕ) ^ 6 = 64 ∧ (2 : ℕ) ^ 7 = 128 := by norm_num

/-- Razlaga 3 in Ustno vprašanje 1: vrednost zapisa a_k … a_1 a_0 je a_k · 2ᵏ + … + a_1 · 2 + a_0
(po mestih: števka na mestu i, šteto od desne od 0, prispeva a_i · 2ⁱ).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#vrednost-zapisa
besedilo: »Število z zapisom $a_k \dots a_1 a_0$ ima vrednost $n = a_k \cdot 2^k + \dots + a_1 \cdot 2 + a_0$.« -/
theorem vrednost_zapisa (L : List ℕ) :
    dv L = ((L.reverse).mapIdx fun i a => a * 2 ^ i).sum := by
  rw [dv, Nat.ofDigits_eq_sum_mapIdx]

/-- Razlaga 3: zapis a_k … a_2 a_1 a_0 ima vrednost n = a_k · 2ᵏ + … + a_2 · 2² + a_1 · 2 + a_0 (∑ a_i · 2ⁱ, i ≤ k); zadnji
trije členi so izpisani.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#vrednost-vsota
besedilo: »$$n = a_k \cdot 2^k + \dots + a_2 \cdot 2^2 + a_1 \cdot 2 + a_0$$« -/
theorem vrednost_vsota (a : ℕ → ℕ) (k : ℕ) :
    dv ((List.range (k + 1)).reverse.map a) = ∑ i ∈ Finset.range (k + 1), a i * 2 ^ i ∧
    (2 ≤ k → ∑ i ∈ Finset.range (k + 1), a i * 2 ^ i =
      ∑ i ∈ Finset.Ico 3 (k + 1), a i * 2 ^ i + a 2 * 2 ^ 2 + a 1 * 2 + a 0) := by
  refine ⟨dv_vsota a (k + 1), fun hk => ?_⟩
  rw [← Finset.sum_range_add_sum_Ico _ (show 3 ≤ k + 1 by omega)]
  simp [Finset.sum_range_succ]; ring

/-- Predpostavka `vrednost_vsota` se da izpolniti (k = 3, same enice: 1111₍₂₎). -/
example := (vrednost_vsota (fun _ => 1) 3).2 (by norm_num)

/-- Zakaj se tega učimo in Razlaga 3: z dvema števkama zapišeš vsako naravno število, in to na en sam način
(brez vodilnih ničel).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#vsako-stevilo
besedilo: »z dvema števkama zapišeš vsako naravno število« -/
theorem vsako_stevilo (n : ℕ) :
    (∀ d ∈ zapis n, d < 2) ∧ dv (zapis n) = n ∧
    ∀ L : List ℕ, (∀ d ∈ L, d < 2) → (L ≠ [] → L.head? ≠ some 0) → dv L = n → L = zapis n := by
  refine ⟨fun d hd => Nat.digits_lt_base (by norm_num) (List.mem_reverse.mp hd), ?_, ?_⟩
  · simp [dv, zapis, Nat.ofDigits_digits]
  · intro L hL h0 hv
    have hd : Nat.digits 2 (Nat.ofDigits 2 L.reverse) = L.reverse := by
      refine Nat.digits_ofDigits 2 (by norm_num) _ (fun d hd => hL d (List.mem_reverse.mp hd)) ?_
      intro hne
      rw [List.getLast_reverse]
      have hL' : L ≠ [] := fun h => hne (by simp [h])
      have := h0 hL'
      rw [List.head?_eq_some_head hL'] at this
      exact fun h => this (by rw [h])
    rw [zapis, ← hv, dv, hd, List.reverse_reverse]

/-- Predpostavke `vsako_stevilo` se dajo izpolniti (5 = 101₍₂₎). -/
example := And.intro ((vsako_stevilo 5).1 0 (by norm_num [zapis]))
  ((vsako_stevilo 5).2.2 [1, 0, 1] (by decide) (by decide) (by norm_num [dv, Nat.ofDigits]))

/-- Primer 1, obrazec: šestmestni zapis a₅a₄a₃a₂a₁a₀ ima vrednost a₅ · 2⁵ + a₄ · 2⁴ + a₃ · 2³ + a₂ · 2² + a₁ · 2 + a₀.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer1-obrazec
besedilo: »$n = a_5 \cdot 2^5 + a_4 \cdot 2^4 + a_3 \cdot 2^3 + a_2 \cdot 2^2 + a_1 \cdot 2 + a_0$« -/
theorem primer1_obrazec (a₅ a₄ a₃ a₂ a₁ a₀ : ℕ) : dv [a₅, a₄, a₃, a₂, a₁, a₀] =
    a₅ * 2 ^ 5 + a₄ * 2 ^ 4 + a₃ * 2 ^ 3 + a₂ * 2 ^ 2 + a₁ * 2 + a₀ := by
  simp only [dv_cons, List.length_cons, List.length_nil]; simp [dv]; ring

/-- Primer 1, korak 2: 101101₍₂₎ = 1 · 32 + 0 · 16 + 1 · 8 + 1 · 4 + 0 · 2 + 1 · 1 = 45.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer1-vstavimo
besedilo: »Vstavimo števke: $1 \cdot 32 + 0 \cdot 16 + 1 \cdot 8 + 1 \cdot 4 + 0 \cdot 2 + 1 \cdot 1 = 45$.« -/
theorem primer1_vstavimo : dv [1, 0, 1, 1, 0, 1] = 1 * 32 + 0 * 16 + 1 * 8 + 1 * 4 + 0 * 2 + 1 * 1 ∧
    1 * 32 + 0 * 16 + 1 * 8 + 1 * 4 + 0 * 2 + 1 * 1 = 45 := by rw [primer1_obrazec]; norm_num

/-- Razlaga 4 in Primer 1: 101101₍₂₎ = 1 · 32 + 0 · 16 + 1 · 8 + 1 · 4 + 0 · 2 + 1 · 1 = 32 + 8 + 4 + 1 = 45.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer1
besedilo: »Seštejemo $32 + 8 + 4 + 1 = 45$. Torej je $101101_{(2)}$ število $45$.« -/
theorem primer1 : dv [1, 0, 1, 1, 0, 1] = 1 * 2 ^ 5 + 0 * 2 ^ 4 + 1 * 2 ^ 3 + 1 * 2 ^ 2 + 0 * 2 + 1 ∧
    1 * 2 ^ 5 + 0 * 2 ^ 4 + 1 * 2 ^ 3 + 1 * 2 ^ 2 + 0 * 2 + 1 = 32 + 8 + 4 + 1 ∧ 32 + 8 + 4 + 1 = 45 := by
  norm_num [dv, Nat.ofDigits]

/-- Razlaga 5: 45 − 32 = 13, 13 − 8 = 5, 5 − 4 = 1; 45 = 32 + 8 + 4 + 1 in zapis(45) = 101101.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#vsota-potenc-45
besedilo: »Torej $45 = 32 + 8 + 4 + 1$.« -/
theorem vsota_potenc_45 : 45 - 32 = 13 ∧ 13 - 8 = 5 ∧ 5 - 4 = 1 ∧ 45 = 32 + 8 + 4 + 1 ∧
    zapis 45 = [1, 0, 1, 1, 0, 1] := by norm_num [zapis]

/-- Razlaga 6, osnovni izrek o deljenju: za naravni števili a in b (b > 0) obstaja natanko en par (q, r) z a = q · b + r in
0 ≤ r < b.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#izrek-o-deljenju
besedilo: »$$a = q \cdot b + r, \quad 0 \le r < b$$« -/
theorem izrek_o_deljenju (a b : ℕ) (hb : 0 < b) : ∃! p : ℕ × ℕ, a = p.1 * b + p.2 ∧ 0 ≤ p.2 ∧ p.2 < b := by
  refine ⟨(a / b, a % b), ⟨(Nat.div_add_mod' a b).symm, Nat.zero_le _, Nat.mod_lt a hb⟩, ?_⟩
  rintro ⟨q, r⟩ ⟨h, -, hr⟩
  simp only at h hr
  have h1 : a / b = q := by rw [h, Nat.mul_comm, Nat.mul_add_div hb, Nat.div_eq_of_lt hr, Nat.add_zero]
  have h2 : a % b = r := by rw [h, Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hr]
  rw [h1, h2]

/-- Predpostavka `izrek_o_deljenju` se da izpolniti (a = 45, b = 2). -/
example := izrek_o_deljenju 45 2 (by norm_num)

/-- Razlaga 6 in Ustno vprašanje 2: pri deljenju z 2 je ostanek 0 ali 1 in je zadnja števka zapisa, količnik pa
ima ostale števke (zapis(n) = zapis(n / 2) ++ [n % 2] za n > 0); število je sodo natanko pri zadnji števki 0.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#deljenje-z-2
besedilo: »**Zadnja števka** je ostanek pri deljenju z $2$: $0$ pri sodem, $1$ pri lihem številu.« -/
theorem deljenje_z_2 (n : ℕ) (hn : 0 < n) :
    (n % 2 = 0 ∨ n % 2 = 1) ∧ n = n / 2 * 2 + n % 2 ∧ zapis n = zapis (n / 2) ++ [n % 2] ∧
    (2 ∣ n ↔ n % 2 = 0) := by
  refine ⟨Nat.mod_two_eq_zero_or_one n, by omega, ?_, Nat.dvd_iff_mod_eq_zero⟩
  rw [zapis, zapis, Nat.digits_def' (by norm_num) hn, List.reverse_cons]

/-- Predpostavke `deljenje_z_2` se dajo izpolniti (n = 45). -/
example := deljenje_z_2 45 (by norm_num)

/-- Razlaga 6: 45 = 101101₍₂₎, 45 : 2 da količnik 22 = 10110₍₂₎ in ostanek 1 (zadnja enica odpade).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer-45-22
besedilo: »$45 = 101101_{(2)}$ deljeno z $2$ da količnik $22 = 10110_{(2)}$ in ostanek $1$« -/
theorem primer_45_22 : 45 = 22 * 2 + 1 ∧ zapis 22 = [1, 0, 1, 1, 0] := by norm_num [zapis]

/-- Razlaga 6, premisli, Naloga 1 d): zapis, ki se konča z dvema (tremi) ničlama, je deljiv s 4 (z 8).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#koncne-nicle
besedilo: »Deljivo je s $4$. Vse mestne vrednosti od tretjega mesta naprej ($4$, $8$, $16$ …) so večkratniki števila $4$, zadnji dve mesti pa ne prispevata ničesar.« -/
theorem koncne_nicle (L : List ℕ) : dv (L ++ [0, 0]) = 4 * dv L ∧ dv (L ++ [0, 0, 0]) = 8 * dv L := by
  simp only [dv, List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
    Nat.ofDigits_cons]
  constructor <;> ring

/-- Razlaga 7, Ustno vprašanje 3, Primer 3: s k biti zapišeš natanko števila od 0 do 2ᵏ − 1; vseh zapisov je 2ᵏ,
največji (same enice) je 2ᵏ − 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#k-bitov
besedilo: »S $k$ biti zapišeš števila od $0$ do $2^k - 1$, to je $2^k$ različnih števil« -/
theorem k_bitov (k : ℕ) :
    (∀ L : List ℕ, L.length = k → (∀ d ∈ L, d < 2) → dv L < 2 ^ k) ∧
    (∀ n, n < 2 ^ k → ∃ L : List ℕ, L.length = k ∧ (∀ d ∈ L, d < 2) ∧ dv L = n) ∧
    Fintype.card (Fin k → Fin 2) = 2 ^ k ∧ dv (List.replicate k 1) = 2 ^ k - 1 := by
  refine ⟨fun L hL hd => ?_, fun n hn => ?_, by simp, ?_⟩
  · have := Nat.ofDigits_lt_base_pow_length (b := 2) (l := L.reverse) (by norm_num)
      (fun x hx => hd x (List.mem_reverse.mp hx))
    rw [List.length_reverse, hL] at this; exact this
  · have hlen : (Nat.digits 2 n).length ≤ k := (Nat.digits_length_le_iff (by norm_num) n).mpr hn
    refine ⟨(Nat.digits 2 n ++ List.replicate (k - (Nat.digits 2 n).length) 0).reverse, ?_, ?_, ?_⟩
    · simp only [List.length_reverse, List.length_append, List.length_replicate]; omega
    · intro d hd
      simp only [List.mem_reverse, List.mem_append, List.mem_replicate] at hd
      rcases hd with hd | ⟨-, rfl⟩
      · exact Nat.digits_lt_base (by norm_num) hd
      · norm_num
    · rw [dv, List.reverse_reverse, Nat.ofDigits_append_replicate_zero, Nat.ofDigits_digits]
  · simp only [dv, List.reverse_replicate]
    induction k with
    | zero => simp
    | succ k ih =>
      rw [List.replicate_succ, Nat.ofDigits_cons, ih, pow_succ]
      have h1 : 1 ≤ 2 ^ k := Nat.one_le_two_pow
      omega

/-- Predpostavke `k_bitov` se dajo izpolniti (k = 3, 101₍₂₎ = 5). -/
example := And.intro ((k_bitov 3).1 [1, 0, 1] rfl (by decide)) ((k_bitov 3).2.1 5 (by norm_num))

/-- Primer 3, obrazec: največje k-mestno dvojiško število so same enice, njegova vrednost je 2ᵏ − 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#najvecje-k-mestno
besedilo: »Največje $k$-mestno dvojiško število so same enice: $2^k - 1$.« -/
theorem najvecje_k_mestno (k : ℕ) : Biti k (List.replicate k 1) ∧ (∀ L, Biti k L → dv L ≤ dv (List.replicate k 1)) ∧
    dv (List.replicate k 1) = 2 ^ k - 1 := by
  have h := k_bitov k
  refine ⟨⟨by simp, fun d hd => by rw [List.eq_of_mem_replicate hd]; norm_num⟩, fun L hL => ?_, h.2.2.2⟩
  have := h.1 L hL.1 hL.2
  rw [h.2.2.2]; omega

/-- Predpostavka `najvecje_k_mestno` se da izpolniti (k = 3, 101₍₂₎). -/
example := (najvecje_k_mestno 3).2.1 [1, 0, 1] ⟨rfl, by decide⟩

/-- S k biti je zapisljivo natanko vsako število od 0 do 2ᵏ − 1.
pomozno -/
theorem zapisljiva (k n : ℕ) : (∃ L, Biti k L ∧ dv L = n) ↔ n ≤ 2 ^ k - 1 := by
  have h2 : 1 ≤ 2 ^ k := Nat.one_le_two_pow
  constructor
  · rintro ⟨L, hL, rfl⟩
    have := (k_bitov k).1 L hL.1 hL.2; omega
  · intro hn
    obtain ⟨L, h, hd, hv⟩ := (k_bitov k).2.1 n (by omega)
    exact ⟨L, ⟨h, hd⟩, hv⟩

/-! ## Rešeni primeri -/

/-- Primer 2, obrazec: a = q · 2 + r z r ∈ {0, 1} velja za natanko en q in r (a / 2 in a % 2); seznam ostankov od zgoraj
navzdol je a % 2 in nato ostanki količnika, zapis pa jih bere od spodaj navzgor (a > 0).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-obrazec
besedilo: »$a = q \cdot 2 + r$ z $r \in \{0, 1\}$; ostanke beremo od spodaj navzgor.« -/
theorem primer2_obrazec (a : ℕ) (ha : 0 < a) : (∀ q r, (a = q * 2 + r ∧ (r = 0 ∨ r = 1)) ↔ q = a / 2 ∧ r = a % 2) ∧
    Nat.digits 2 a = a % 2 :: Nat.digits 2 (a / 2) ∧ zapis a = (Nat.digits 2 a).reverse :=
  ⟨fun q r => del_iff a q r, Nat.digits_def' (by norm_num) ha, rfl⟩

/-- Predpostavka `primer2_obrazec` se da izpolniti (a = 89). -/
example := primer2_obrazec 89 (by norm_num)

/-- Primer 2, korak 1: 89 = 44 · 2 + 1, ostanek 1 je zadnja števka zapisa; 89 je liho.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-1
besedilo: »$89 = 44 \cdot 2 + 1$, ostanek $1$ (zadnja števka; $89$ je liho).« -/
theorem primer2_1 : Del 89 44 1 ∧ zapis 89 = zapis 44 ++ [1] ∧ Odd 89 :=
  ⟨by norm_num [Del], by norm_num [zapis], by decide⟩

/-- Primer 2, korak 2: 44 = 22 · 2 + 0, ostanek 0 je zadnja števka zapisa 44.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-2
besedilo: »$44 = 22 \cdot 2 + 0$, ostanek $0$.« -/
theorem primer2_2 : Del 44 22 0 ∧ zapis 44 = zapis 22 ++ [0] := by norm_num [Del, zapis]

/-- Primer 2, korak 3: 22 = 11 · 2 + 0, ostanek 0 je zadnja števka zapisa 22.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-3
besedilo: »$22 = 11 \cdot 2 + 0$, ostanek $0$.« -/
theorem primer2_3 : Del 22 11 0 ∧ zapis 22 = zapis 11 ++ [0] := by norm_num [Del, zapis]

/-- Primer 2, korak 4: 11 = 5 · 2 + 1, ostanek 1 je zadnja števka zapisa 11.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-4
besedilo: »$11 = 5 \cdot 2 + 1$, ostanek $1$.« -/
theorem primer2_4 : Del 11 5 1 ∧ zapis 11 = zapis 5 ++ [1] := by norm_num [Del, zapis]

/-- Primer 2, korak 5: 5 = 2 · 2 + 1, ostanek 1 je zadnja števka zapisa 5.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-5
besedilo: »$5 = 2 \cdot 2 + 1$, ostanek $1$.« -/
theorem primer2_5 : Del 5 2 1 ∧ zapis 5 = zapis 2 ++ [1] := by norm_num [Del, zapis]

/-- Primer 2, korak 6: 2 = 1 · 2 + 0, ostanek 0 je zadnja števka zapisa 2.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-6
besedilo: »$2 = 1 \cdot 2 + 0$, ostanek $0$.« -/
theorem primer2_6 : Del 2 1 0 ∧ zapis 2 = zapis 1 ++ [0] := by norm_num [Del, zapis]

/-- Primer 2, korak 7: 1 = 0 · 2 + 1, ostanek 1; količnik je 0 in nima več števk, zato je zapis končan.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-7
besedilo: »$1 = 0 \cdot 2 + 1$, ostanek $1$; količnik je $0$, zato končamo.« -/
theorem primer2_7 : Del 1 0 1 ∧ zapis 1 = zapis 0 ++ [1] ∧ zapis 0 = [] := by norm_num [Del, zapis]

/-- Primer 2, korak 8: ostanki od zgoraj navzdol so 1, 0, 0, 1, 1, 0, 1, od zadnjega proti prvemu pa 1011001₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-8
besedilo: »Ostanke beremo od zadnjega proti prvemu: $1011001_{(2)}$.« -/
theorem primer2_8 : Nat.digits 2 89 = [1, 0, 0, 1, 1, 0, 1] ∧ [1, 0, 0, 1, 1, 0, 1].reverse = [1, 0, 1, 1, 0, 0, 1] ∧
    zapis 89 = [1, 0, 1, 1, 0, 0, 1] := by norm_num [zapis]

/-- Primer 2, korak 9: 1011001₍₂₎ ima vrednost 64 + 16 + 8 + 1 = 89.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2-9
besedilo: »Preizkus z mestnimi vrednostmi: $64 + 16 + 8 + 1 = 89$.« -/
theorem primer2_9 : dv [1, 0, 1, 1, 0, 0, 1] = 64 + 16 + 8 + 1 ∧ 64 + 16 + 8 + 1 = 89 := by
  norm_num [dv, Nat.ofDigits]

/-- Primer 2: 89 = 44 · 2 + 1, 44 = 22 · 2 + 0, 22 = 11 · 2 + 0, 11 = 5 · 2 + 1, 5 = 2 · 2 + 1, 2 = 1 · 2 + 0,
1 = 0 · 2 + 1; od spodaj navzgor 1011001₍₂₎; preizkus 64 + 16 + 8 + 1 = 89.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer2
besedilo: »Odgovor: $89$ meteorjev zapišemo kot $1011001_{(2)}$.« -/
theorem primer2 :
    89 = 44 * 2 + 1 ∧ 44 = 22 * 2 + 0 ∧ 22 = 11 * 2 + 0 ∧ 11 = 5 * 2 + 1 ∧ 5 = 2 * 2 + 1 ∧ 2 = 1 * 2 + 0 ∧
    1 = 0 * 2 + 1 ∧ zapis 89 = [1, 0, 1, 1, 0, 0, 1] ∧ dv [1, 0, 1, 1, 0, 0, 1] = 64 + 16 + 8 + 1 ∧
    64 + 16 + 8 + 1 = 89 := by
  norm_num [zapis, dv, Nat.ofDigits]

/-- Primer 3: največje 8-bitno število 11111111₍₂₎ = 128 + 64 + … + 1 = 2⁸ − 1 = 255 < 300; 256 ≤ 300 < 512,
300 = 256 + 32 + 8 + 4 = 100101100₍₂₎ ima 9 mest; z največ 8 biti 300 ni mogoče zapisati.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer3
besedilo: »Odgovor: z $8$ biti lahko pošlje največ $255$; za $300$ km potrebuje $9$ bitov.« -/
theorem primer3 :
    dv (List.replicate 8 1) = 128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 ∧ 128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255 ∧
    2 ^ 8 - 1 = 255 ∧ 255 < 300 ∧ (256 ≤ 300 ∧ 300 < 512) ∧ 300 = 256 + 32 + 8 + 4 ∧
    zapis 300 = [1, 0, 0, 1, 0, 1, 1, 0, 0] ∧ (zapis 300).length = 9 ∧
    (∀ k ≤ 8, ∀ L : List ℕ, L.length = k → (∀ d ∈ L, d < 2) → dv L ≠ 300) := by
  refine ⟨by norm_num [dv, Nat.ofDigits], by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num [zapis], by norm_num [zapis], fun k hk L hL hd h => ?_⟩
  have h1 := (k_bitov k).1 L hL hd
  have h2 : 2 ^ k ≤ 2 ^ 8 := Nat.pow_le_pow_right (by norm_num) hk
  norm_num at h2
  omega

/-- Predpostavke `primer3` se dajo izpolniti (k = 3, 101₍₂₎). -/
example := primer3.2.2.2.2.2.2.2.2 3 (by norm_num) [1, 0, 1] rfl (by decide)

/-- Primer 3, korak 1: med zapisi z 8 biti ima največjo vrednost 11111111₍₂₎ (same enice).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer3-najvecje
besedilo: »Največje je $11111111_{(2)}$, same enice.« -/
theorem primer3_najvecje : Biti 8 [1, 1, 1, 1, 1, 1, 1, 1] ∧ ∀ L, Biti 8 L → dv L ≤ dv [1, 1, 1, 1, 1, 1, 1, 1] :=
  ⟨(najvecje_k_mestno 8).1, (najvecje_k_mestno 8).2.1⟩

/-- Predpostavka `primer3_najvecje` se da izpolniti (00000101₍₂₎). -/
example := primer3_najvecje.2 [0, 0, 0, 0, 0, 1, 0, 1] ⟨rfl, by decide⟩

/-- Primer 3, korak 2: 11111111₍₂₎ = 128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255; za 1 večje je 100000000₍₂₎ = 2⁸ = 256,
zato je 2⁸ − 1 = 255.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer3-vsota
besedilo: »Seštejemo mestne vrednosti: $128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255$. Hitreje: za $1$ večje bi bilo $100000000_{(2)}$, to je $2^8 = 256$, zato je $2^8 - 1 = 255$.« -/
theorem primer3_vsota : dv [1, 1, 1, 1, 1, 1, 1, 1] = 128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 ∧
    128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 255 ∧
    dv [1, 1, 1, 1, 1, 1, 1, 1] + 1 = dv [1, 0, 0, 0, 0, 0, 0, 0, 0] ∧
    dv [1, 0, 0, 0, 0, 0, 0, 0, 0] = 2 ^ 8 ∧ 2 ^ 8 = 256 ∧ 2 ^ 8 - 1 = 255 := by norm_num [dv, Nat.ofDigits]

/-- Primer 3, korak 3: 300 > 255, zato noben zapis z 8 biti nima vrednosti 300.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer3-ne-zadosca
besedilo: »Ker je $300 > 255$, osem bitov ne zadošča.« -/
theorem primer3_ne_zadosca : 300 > 255 ∧ ¬ ∃ L, Biti 8 L ∧ dv L = 300 := by
  rw [zapisljiva]; norm_num

/-- Primer 3, korak 4: 256 ≤ 300 < 512 in 256 = 2⁸; zapis 300 ima 9 mest, na devetem mestu od desne je enica.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer3-mesta
besedilo: »Velja $256 \le 300 < 512$, zato je najvišja enica na mestu z vrednostjo $256 = 2^8$, to je deveto mesto.« -/
theorem primer3_mesta : 256 ≤ 300 ∧ 300 < 512 ∧ 256 = 2 ^ 8 ∧ (zapis 300).length = 9 ∧
    (zapis 300).head? = some 1 ∧ (Nat.digits 2 300)[8]? = some 1 := by norm_num [zapis]

/-- Primer 3, korak 5: 300 = 256 + 32 + 8 + 4, zapis je 100101100₍₂₎ in ima 9 mest.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer3-zapis
besedilo: »$300 = 256 + 32 + 8 + 4$, torej $100101100_{(2)}$, kar ima res $9$ mest.« -/
theorem primer3_zapis : 300 = 256 + 32 + 8 + 4 ∧ zapis 300 = [1, 0, 0, 1, 0, 1, 1, 0, 0] ∧
    dv [1, 0, 0, 1, 0, 1, 1, 0, 0] = 256 + 32 + 8 + 4 ∧ (zapis 300).length = 9 := by
  norm_num [zapis, dv, Nat.ofDigits]

/-- Primer 4, korak 1: potence 2ⁱ, ki niso večje od 58, so natanko tiste z i ≤ 5, največja je 2⁵ = 32; 58 − 32 = 26.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer4-prva
besedilo: »Največja potenca, ki ni večja od $58$, je $32$: $58 - 32 = 26$.« -/
theorem primer4_prva : (∀ i : ℕ, 2 ^ i ≤ 58 ↔ i ≤ 5) ∧ 2 ^ 5 = 32 ∧ 58 - 32 = 26 := by
  refine ⟨fun i => ⟨fun h => ?_, fun h => ?_⟩, by norm_num, by norm_num⟩
  · by_contra hi
    have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show 6 ≤ i by omega)
    omega
  · have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) h
    omega

/-- Primer 4, korak 2: največja potenca 2ⁱ, ki ni večja od 26, je 2⁴ = 16; 26 − 16 = 10.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer4-druga
besedilo: »Naslednja je $16$: $26 - 16 = 10$.« -/
theorem primer4_druga : (∀ i : ℕ, 2 ^ i ≤ 26 ↔ i ≤ 4) ∧ 2 ^ 4 = 16 ∧ 26 - 16 = 10 := by
  refine ⟨fun i => ⟨fun h => ?_, fun h => ?_⟩, by norm_num, by norm_num⟩
  · by_contra hi
    have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show 5 ≤ i by omega)
    omega
  · have := Nat.pow_le_pow_right (show 0 < 2 by norm_num) h
    omega

/-- Primer 4 in premisli: 58 − 32 = 26, 26 − 16 = 10, 10 = 8 + 2; 58 = 32 + 16 + 8 + 2 = 111010₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#primer4
besedilo: »$10 = 8 + 2$, torej $58 = 32 + 16 + 8 + 2$. Mesta $4$ in $1$ dobita ničlo: $111010_{(2)}$.« -/
theorem primer4 : 58 - 32 = 26 ∧ 26 - 16 = 10 ∧ 10 = 8 + 2 ∧ 58 = 32 + 16 + 8 + 2 ∧ zapis 58 = [1, 1, 1, 0, 1, 0] := by
  norm_num [zapis]

/-! ## Pogoste napake -/

/-- Pogoste napake: ostanki 89 od zgoraj navzdol dajo 1001101₍₂₎ = 77; mestne vrednosti od 2 naprej dajo za
101101₍₂₎ 90 = 2 · 45; 40 = 32 + 8 = 101000₍₂₎, ne 11₍₂₎ = 3; 1100₍₂₎ = 8 + 4 = 12.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#pogoste-napake
besedilo: »Pri $89$ dobi $1001101_{(2)}$, to pa je $77$.« -/
theorem pogoste_napake :
    dv [1, 0, 0, 1, 1, 0, 1] = 64 + 8 + 4 + 1 ∧ 64 + 8 + 4 + 1 = 77 ∧ 2 * dv [1, 0, 1, 1, 0, 1] = 90 ∧
    40 = 32 + 8 ∧ zapis 40 = [1, 0, 1, 0, 0, 0] ∧ dv [1, 1] = 3 ∧ dv [1, 1, 0, 0] = 8 + 4 ∧ 8 + 4 = 12 := by
  norm_num [zapis, dv, Nat.ofDigits]

/-- Pogoste napake 2: če mestne vrednosti začneš z 2 (zapis premakneš za eno mesto), je vsaka vrednost dvakrat prevelika;
101101₍₂₎ da 90 namesto 45; skrajno desno mesto je 2⁰ = 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#napaka-od-2
besedilo: »vse vrednosti so dvakrat prevelike: $101101_{(2)}$ mu da $90$ namesto $45$. Skrajno desno mesto je $2^0 = 1$.« -/
theorem napaka_od_2 : (∀ L, dv (L ++ [0]) = 2 * dv L) ∧ dv ([1, 0, 1, 1, 0, 1] ++ [0]) = 90 ∧
    dv [1, 0, 1, 1, 0, 1] = 45 ∧ 2 ^ 0 = 1 ∧ dv [1] = 1 :=
  ⟨fun L => dv_konec L 0, by norm_num [dv, Nat.ofDigits]⟩

/-- Pogoste napake 3: 40 = 32 + 8; zapis 11₍₂₎ brez ničel je le 3, pravilni zapis z ničlami je 101000₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#napaka-nicle
besedilo: »**Pozabljene ničle.** Iz $40 = 32 + 8$ dijak zapiše $11_{(2)}$, kar je le $3$. Vsaka manjkajoča potenca med $32$ in $1$ dobi ničlo: $101000_{(2)}$.« -/
theorem napaka_nicle : 40 = 32 + 8 ∧ dv [1, 1] = 3 ∧ zapis 40 = [1, 0, 1, 0, 0, 0] := by
  norm_num [zapis, dv, Nat.ofDigits]

/-- Pogoste napake 4: prve mestne vrednosti so 1, 2, 4, 8, 16 (ne 1, 2, 3, 4 ne 2, 4, 6, 8); vsaka je dvakrat večja od
prejšnje.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#napaka-podvajanje
besedilo: »Mestne vrednosti niso $1, 2, 3, 4$ ali $2, 4, 6, 8$, ampak $1, 2, 4, 8, 16$: vsaka je **dvakrat** večja od prejšnje.« -/
theorem napaka_podvajanje : (List.range 5).map (2 ^ ·) = [1, 2, 4, 8, 16] ∧
    (List.range 4).map (2 ^ ·) ≠ [1, 2, 3, 4] ∧ (List.range 4).map (2 ^ ·) ≠ [2, 4, 6, 8] ∧
    ∀ i : ℕ, 2 ^ (i + 1) = 2 * 2 ^ i := ⟨by decide, by decide, by decide, fun i => pow_succ' 2 i⟩

/-- Pogoste napake 5: 1100₍₂₎ ni 1100, ampak 8 + 4 = 12.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#napaka-desetisko
besedilo: »V resnici je $8 + 4 = 12$« -/
theorem napaka_desetisko : dv [1, 1, 0, 0] = 8 + 4 ∧ 8 + 4 = 12 ∧ dv [1, 1, 0, 0] ≠ 1100 := by
  norm_num [dv, Nat.ofDigits]

/-! ## Povzetek in ponovitev -/

/-- Povzetek, način (b): pri a > 0 je a = q · 2 + r s q = a / 2, r = a % 2 in zapis(a) je zapis(q), ki mu na konec dodamo
ostanek r (prvi ostanek je zadnja števka).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#povzetek-deljenje
besedilo: »Način (b): zaporedno deli z $2$ po izreku $a = q \cdot b + r$; ostanke beri od spodaj navzgor.« -/
theorem povzetek_deljenje (a : ℕ) (ha : 0 < a) : Del a (a / 2) (a % 2) ∧ zapis a = zapis (a / 2) ++ [a % 2] :=
  ⟨(del_iff _ _ _).2 ⟨rfl, rfl⟩, (deljenje_z_2 a ha).2.2.1⟩

/-- Predpostavka `povzetek_deljenje` se da izpolniti (a = 89). -/
example := povzetek_deljenje 89 (by norm_num)

/-- Povzetek: s k biti je zapisljivo natanko vsako število od 0 do 2ᵏ − 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#povzetek-biti
besedilo: »S $k$ biti zapišeš števila od $0$ do $2^k - 1$.« -/
theorem povzetek_biti (k n : ℕ) : (∃ L, Biti k L ∧ dv L = n) ↔ 0 ≤ n ∧ n ≤ 2 ^ k - 1 := by
  rw [zapisljiva]; simp

/-- Ponovitev: i-ta mestna vrednost od desne (šteto od 0) je 2ⁱ; prve štiri so 1, 2, 4, 8.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ponovitev-mestne
besedilo: »Mestne vrednosti od desne: $2^0, 2^1, 2^2, \dots = 1, 2, 4, 8, \dots$« -/
theorem ponovitev_mestne : (∀ i : ℕ, dv (1 :: List.replicate i 0) = 2 ^ i) ∧
    (List.range 4).map (2 ^ ·) = [1, 2, 4, 8] := ⟨fun i => (enica_nicle i).1, by decide⟩

/-- Ponovitev: 1011₍₂₎ = 8 + 2 + 1 = 11.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ponovitev-1011
besedilo: »$1011_{(2)} = 8 + 2 + 1 = 11$« -/
theorem ponovitev_1011 : dv [1, 0, 1, 1] = 8 + 2 + 1 ∧ 8 + 2 + 1 = 11 := by norm_num [dv, Nat.ofDigits]

/-- Ponovitev: za vsako naravno število a obstaja natanko en par (q, r) z a = q · 2 + r in r ∈ {0, 1}.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ponovitev-deljenje
besedilo: »Deljenje z ostankom: $a = q \cdot 2 + r$, $r \in \{0, 1\}$« -/
theorem ponovitev_deljenje (a : ℕ) : ∃! p : ℕ × ℕ, a = p.1 * 2 + p.2 ∧ p.2 ∈ ({0, 1} : Finset ℕ) := by
  refine ⟨(a / 2, a % 2), ?_, ?_⟩
  · simp only [Finset.mem_insert, Finset.mem_singleton]; omega
  · rintro ⟨q, r⟩ h
    simp only [Finset.mem_insert, Finset.mem_singleton] at h
    ext <;> simp only <;> omega

/-- Ponovitev: skrajno desna števka d zapisa ima mestno vrednost 2⁰ = 1 (in ne 2): zapis …d ima vrednost
2 · (preostanek) + d · 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ponovitev-desno
besedilo: »Skrajno desno mesto je $2^0 = 1$, ne $2$.« -/
theorem ponovitev_desno : 2 ^ 0 = 1 ∧ 2 ^ 0 ≠ 2 ∧ ∀ (L : List ℕ) (d : ℕ), dv (L ++ [d]) = 2 * dv L + d * 2 ^ 0 :=
  ⟨by norm_num, by norm_num, fun L d => by rw [dv_konec, pow_zero, mul_one]⟩

/-- Ponovitev: 40 = 101000₍₂₎; enici sta na mestih 32 in 8, mesta 16, 4, 2, 1 dobijo ničlo.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ponovitev-nicle
besedilo: »Manjkajoče potence dobijo ničlo: $40 = 101000_{(2)}$.« -/
theorem ponovitev_nicle : zapis 40 = [1, 0, 1, 0, 0, 0] ∧
    40 = 1 * 32 + 0 * 16 + 1 * 8 + 0 * 4 + 0 * 2 + 0 * 1 := by norm_num [zapis]

/-! ## Za maturo -/

/-- Naloga 1 a): zapis 1110011₍₂₎ ima 7 mest z vrednostmi 64, 32, …, 1 od leve; enice so na 64, 32, 16, 2, 1, zato je
vrednost 64 + 32 + 16 + 2 + 1 = 115.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga1-a
besedilo: »Zapis ima $7$ mest, mestne vrednosti od leve so $64$, $32$, $16$, $8$, $4$, $2$, $1$. Enice stojijo na mestih $64$, $32$, $16$, $2$ in $1$: $64 + 32 + 16 + 2 + 1 = 115$.« -/
theorem naloga1_a : [1, 1, 1, 0, 0, 1, 1].length = 7 ∧
    (List.range 7).reverse.map (2 ^ ·) = [64, 32, 16, 8, 4, 2, 1] ∧
    dv [1, 1, 1, 0, 0, 1, 1] = 1 * 64 + 1 * 32 + 1 * 16 + 0 * 8 + 0 * 4 + 1 * 2 + 1 * 1 ∧
    dv [1, 1, 1, 0, 0, 1, 1] = 64 + 32 + 16 + 2 + 1 ∧ 64 + 32 + 16 + 2 + 1 = 115 :=
  ⟨rfl, by decide, by norm_num [dv, Nat.ofDigits], by norm_num [dv, Nat.ofDigits], by norm_num⟩

/-- Naloga 1 b): zaporedna deljenja 200, 100, 50, 25, 12, 6, 3, 1 z 2 z ostanki 0, 0, 0, 1, 0, 0, 1, 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga1-b
besedilo: »b) $200 = 100 \cdot 2 + 0$, $100 = 50 \cdot 2 + 0$, $50 = 25 \cdot 2 + 0$, $25 = 12 \cdot 2 + 1$, $12 = 6 \cdot 2 + 0$, $6 = 3 \cdot 2 + 0$, $3 = 1 \cdot 2 + 1$, $1 = 0 \cdot 2 + 1$.« -/
theorem naloga1_b : Del 200 100 0 ∧ Del 100 50 0 ∧ Del 50 25 0 ∧ Del 25 12 1 ∧ Del 12 6 0 ∧ Del 6 3 0 ∧ Del 3 1 1 ∧
    Del 1 0 1 ∧ Nat.digits 2 200 = [0, 0, 0, 1, 0, 0, 1, 1] := by norm_num [Del]

/-- Naloga 1 b): ostanki od spodaj navzgor dajo 200 = 11001000₍₂₎; preizkus 128 + 64 + 8 = 200.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga1-b-zapis
besedilo: »b) Ostanke beremo od spodaj navzgor: $200 = 11001000_{(2)}$. Preizkus: $128 + 64 + 8 = 200$.« -/
theorem naloga1_b_zapis : zapis 200 = [1, 1, 0, 0, 1, 0, 0, 0] ∧ dv [1, 1, 0, 0, 1, 0, 0, 0] = 128 + 64 + 8 ∧
    128 + 64 + 8 = 200 := by norm_num [zapis, dv, Nat.ofDigits]

/-- Naloga 1 c): od 200 obiskovalcev jih je 115 prišlo do opoldneva, popoldne x z 115 + x = 200, torej x = 200 − 115 = 85;
85 = 64 + 16 + 4 + 1 = 1010101₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga1-c
besedilo: »c) Popoldne je prišlo $200 - 115 = 85$ obiskovalcev. Ker je $85 = 64 + 16 + 4 + 1$, je $85 = 1010101_{(2)}$.« -/
theorem naloga1_c : (∀ x : ℕ, dv [1, 1, 1, 0, 0, 1, 1] + x = 200 ↔ x = 200 - 115) ∧ 200 - 115 = 85 ∧
    85 = 64 + 16 + 4 + 1 ∧ zapis 85 = [1, 0, 1, 0, 1, 0, 1] := by
  refine ⟨fun x => ?_, by norm_num, by norm_num, by norm_num [zapis]⟩
  rw [naloga1_a.2.2.2.1]; omega

/-- Naloga 1 d): 11001000₍₂₎ se konča s tremi ničlami; mestne vrednosti 2ⁱ z i ≥ 3 so večkratniki 8, zadnja tri mesta
prispevajo 0, zato je 200 deljivo z 8.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga1-d
besedilo: »d) Zapis $11001000_{(2)}$ se konča s tremi ničlami. Vse mestne vrednosti od četrtega mesta naprej ($8$, $16$, $32$ …) so večkratniki števila $8$, zadnja tri mesta pa ne prispevajo ničesar. Zato je $200$ deljivo z $8$.« -/
theorem naloga1_d : zapis 200 = [1, 1, 0, 0, 1] ++ [0, 0, 0] ∧ (∀ i : ℕ, 8 ∣ 2 ^ (i + 3)) ∧
    (∀ L, 8 ∣ dv (L ++ [0, 0, 0])) ∧ 8 ∣ 200 := by
  refine ⟨by norm_num [zapis], fun i => ⟨2 ^ i, by rw [pow_add]; ring⟩, fun L => ⟨dv L, (koncne_nicle L).2⟩, by norm_num⟩

/-- Naloga 1: a) 1110011₍₂₎ = 64 + 32 + 16 + 2 + 1 = 115; b) deljenja 200, 100, 50, 25, 12, 6, 3, 1 in
200 = 11001000₍₂₎ (128 + 64 + 8); c) 200 − 115 = 85 = 64 + 16 + 4 + 1 = 1010101₍₂₎; d) tri končne ničle:
11001000₍₂₎ = 8 · 11001₍₂₎ = 8 · 25 = 200, zato je 200 deljivo z 8.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga1
besedilo: »Odgovor: do opoldneva je prišlo $115$ obiskovalcev, popoldne $85 = 1010101_{(2)}$; $200 = 11001000_{(2)}$ je deljivo z $8$.« -/
theorem naloga1 :
    dv [1, 1, 1, 0, 0, 1, 1] = 64 + 32 + 16 + 2 + 1 ∧ 64 + 32 + 16 + 2 + 1 = 115 ∧
    (200 = 100 * 2 + 0 ∧ 100 = 50 * 2 + 0 ∧ 50 = 25 * 2 + 0 ∧ 25 = 12 * 2 + 1 ∧ 12 = 6 * 2 + 0 ∧ 6 = 3 * 2 + 0 ∧
      3 = 1 * 2 + 1 ∧ 1 = 0 * 2 + 1) ∧
    zapis 200 = [1, 1, 0, 0, 1, 0, 0, 0] ∧ 128 + 64 + 8 = 200 ∧ 200 - 115 = 85 ∧ 85 = 64 + 16 + 4 + 1 ∧
    zapis 85 = [1, 0, 1, 0, 1, 0, 1] ∧ dv ([1, 1, 0, 0, 1] ++ [0, 0, 0]) = 8 * dv [1, 1, 0, 0, 1] ∧ dv [1, 1, 0, 0, 1] = 25 ∧
    200 = 8 * 25 ∧ 8 ∣ 200 := by
  refine ⟨by norm_num [dv, Nat.ofDigits], by norm_num, by norm_num, by norm_num [zapis], by norm_num, by norm_num,
    by norm_num, by norm_num [zapis], (koncne_nicle _).2, by norm_num [dv, Nat.ofDigits], by norm_num,
    by norm_num⟩

/-- Naloga 2 a), b): z 9 biti 2⁹ = 512 številk, največja 2⁹ − 1 = 511; 512 < 700 ≤ 1024 = 2¹⁰, zato je potrebnih
najmanj 10 bitov (z 9 ali manj biti ni mogoče zapisati 699, z 10 biti je).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-ab
besedilo: »Z $9$ biti je le $512$ številk, kar je manj od $700$. Z $10$ biti je $2^{10} = 1\,024 \ge 700$ številk, največja je $1\,023 \ge 699$. Šola potrebuje najmanj $10$ bitov.« -/
theorem naloga2_ab :
    Fintype.card (Fin 9 → Fin 2) = 2 ^ 9 ∧ (2 : ℕ) ^ 9 = 512 ∧ dv (List.replicate 9 1) = 511 ∧ 512 < 700 ∧
    (2 : ℕ) ^ 10 = 1024 ∧ 700 ≤ 1024 ∧ 699 ≤ 1023 ∧
    (∀ k ≤ 9, ∀ L : List ℕ, L.length = k → (∀ d ∈ L, d < 2) → dv L ≠ 699) ∧
    (∃ L : List ℕ, L.length = 10 ∧ (∀ d ∈ L, d < 2) ∧ dv L = 699) := by
  refine ⟨by simp, by norm_num, by rw [(k_bitov 9).2.2.2]; norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num, fun k hk L hL hd h => ?_, (k_bitov 10).2.1 699 (by norm_num)⟩
  have h1 := (k_bitov k).1 L hL hd
  have h2 : 2 ^ k ≤ 2 ^ 9 := Nat.pow_le_pow_right (by norm_num) hk
  norm_num at h2
  omega

/-- Predpostavke `naloga2_ab` se dajo izpolniti (k = 3, 101₍₂₎). -/
example := naloga2_ab.2.2.2.2.2.2.2.1 3 (by norm_num) [1, 0, 1] rfl (by decide)

/-- Naloga 2 a): zapisov z 9 biti je 2⁹ = 512; največji so same enice, 111111111₍₂₎ = 2⁹ − 1 = 511.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-a
besedilo: »a) Vsak od $9$ bitov je $0$ ali $1$, zato je različnih zapisov $2^9 = 512$. Največji so same enice, $111111111_{(2)} = 2^9 - 1 = 511$.« -/
theorem naloga2_a : Fintype.card (Fin 9 → Fin 2) = 2 ^ 9 ∧ 2 ^ 9 = 512 ∧
    (∀ L, Biti 9 L → dv L ≤ dv [1, 1, 1, 1, 1, 1, 1, 1, 1]) ∧ dv [1, 1, 1, 1, 1, 1, 1, 1, 1] = 2 ^ 9 - 1 ∧
    2 ^ 9 - 1 = 511 :=
  ⟨by simp, by norm_num, (najvecje_k_mestno 9).2.1, (najvecje_k_mestno 9).2.2, by norm_num⟩

/-- Predpostavka `naloga2_a` se da izpolniti (000000101₍₂₎). -/
example := naloga2_a.2.2.1 [0, 0, 0, 0, 0, 0, 1, 0, 1] ⟨rfl, by decide⟩

/-- Naloga 2 c): zapis 1001011010₍₂₎ ima 10 mest z vrednostmi 512, …, 1 od leve; enice so na 512, 64, 16, 8, 2, zato je
vrednost 512 + 64 + 16 + 8 + 2 = 602.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-c
besedilo: »Mestne vrednosti desetmestnega zapisa od leve so $512$, $256$, $128$, $64$, $32$, $16$, $8$, $4$, $2$, $1$. Enice stojijo na mestih $512$, $64$, $16$, $8$ in $2$: $512 + 64 + 16 + 8 + 2 = 602$.« -/
theorem naloga2_c : [1, 0, 0, 1, 0, 1, 1, 0, 1, 0].length = 10 ∧
    (List.range 10).reverse.map (2 ^ ·) = [512, 256, 128, 64, 32, 16, 8, 4, 2, 1] ∧
    dv [1, 0, 0, 1, 0, 1, 1, 0, 1, 0] =
      1 * 512 + 0 * 256 + 0 * 128 + 1 * 64 + 0 * 32 + 1 * 16 + 1 * 8 + 0 * 4 + 1 * 2 + 0 * 1 ∧
    dv [1, 0, 0, 1, 0, 1, 1, 0, 1, 0] = 512 + 64 + 16 + 8 + 2 ∧ 512 + 64 + 16 + 8 + 2 = 602 :=
  ⟨rfl, by decide, by norm_num [dv, Nat.ofDigits], by norm_num [dv, Nat.ofDigits], by norm_num⟩

/-- Naloga 2 d): zaporedna deljenja 699, 349, 174, 87, 43, 21, 10, 5, 2, 1 z 2 z ostanki 1, 1, 0, 1, 1, 1, 0, 1, 0, 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-d
besedilo: »d) $699 = 349 \cdot 2 + 1$, $349 = 174 \cdot 2 + 1$, $174 = 87 \cdot 2 + 0$, $87 = 43 \cdot 2 + 1$, $43 = 21 \cdot 2 + 1$, $21 = 10 \cdot 2 + 1$, $10 = 5 \cdot 2 + 0$, $5 = 2 \cdot 2 + 1$, $2 = 1 \cdot 2 + 0$, $1 = 0 \cdot 2 + 1$.« -/
theorem naloga2_d : Del 699 349 1 ∧ Del 349 174 1 ∧ Del 174 87 0 ∧ Del 87 43 1 ∧ Del 43 21 1 ∧ Del 21 10 1 ∧
    Del 10 5 0 ∧ Del 5 2 1 ∧ Del 2 1 0 ∧ Del 1 0 1 ∧ Nat.digits 2 699 = [1, 1, 0, 1, 1, 1, 0, 1, 0, 1] := by
  norm_num [Del]

/-- Naloga 2 c), d): 1001011010₍₂₎ = 512 + 64 + 16 + 8 + 2 = 602; deljenja 699, 349, 174, 87, 43, 21, 10, 5, 2, 1 in
699 = 1010111011₍₂₎ (512 + 128 + 32 + 16 + 8 + 2 + 1).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-cd
besedilo: »Ostanke beremo od spodaj navzgor: $699 = 1010111011_{(2)}$.« -/
theorem naloga2_cd :
    dv [1, 0, 0, 1, 0, 1, 1, 0, 1, 0] = 512 + 64 + 16 + 8 + 2 ∧ 512 + 64 + 16 + 8 + 2 = 602 ∧
    (699 = 349 * 2 + 1 ∧ 349 = 174 * 2 + 1 ∧ 174 = 87 * 2 + 0 ∧ 87 = 43 * 2 + 1 ∧ 43 = 21 * 2 + 1 ∧
      21 = 10 * 2 + 1 ∧ 10 = 5 * 2 + 0 ∧ 5 = 2 * 2 + 1 ∧ 2 = 1 * 2 + 0 ∧ 1 = 0 * 2 + 1) ∧
    zapis 699 = [1, 0, 1, 0, 1, 1, 1, 0, 1, 1] ∧ 512 + 128 + 32 + 16 + 8 + 2 + 1 = 699 := by
  refine ⟨by norm_num [dv, Nat.ofDigits], by norm_num, by norm_num, by norm_num [zapis], by norm_num⟩

/-- Naloga 2 e): če je n = a_k · 2ᵏ + … + a_0, je 2n zapis z ničlo na koncu (števke se premaknejo v levo);
2 · 602 = 1204 = 10010110100₍₂₎ (1024 + 128 + 32 + 16 + 4).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-e
besedilo: »Dvakratnik številke $1001011010_{(2)}$ je zato $10010110100_{(2)}$.« -/
theorem naloga2_e (L : List ℕ) :
    dv (L ++ [0]) = 2 * dv L ∧ dv [1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0] = 2 * 602 ∧ 2 * 602 = 1204 ∧
    1024 + 128 + 32 + 16 + 4 = 1204 := by
  refine ⟨?_, by norm_num [dv, Nat.ofDigits], by norm_num, by norm_num⟩
  simp only [dv, List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append, List.singleton_append,
    Nat.ofDigits_cons]
  ring

/-- Naloga 2 e), utemeljitev: če je n = ∑ a_i · 2ⁱ (i ≤ k), je 2n = ∑ a_i · 2ⁱ⁺¹ + 0; to je vrednost istih števk,
premaknjenih za eno mesto v levo, z 0 na zadnjem mestu.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-e-premik
besedilo: »Če je $n = a_k \cdot 2^k + \dots + a_1 \cdot 2 + a_0$, je $2n = a_k \cdot 2^{k+1} + \dots + a_1 \cdot 2^2 + a_0 \cdot 2 + 0$. Vsaka števka se premakne za eno mesto v levo, na zadnje mesto pride $0$.« -/
theorem naloga2_e_premik (a : ℕ → ℕ) (k n : ℕ) (hn : n = ∑ i ∈ Finset.range (k + 1), a i * 2 ^ i) :
    2 * n = ∑ i ∈ Finset.range (k + 1), a i * 2 ^ (i + 1) + 0 ∧ n = dv ((List.range (k + 1)).reverse.map a) ∧
    2 * n = dv ((List.range (k + 1)).reverse.map a ++ [0]) := by
  have h := dv_vsota a (k + 1)
  refine ⟨?_, by rw [h, hn], by rw [dv_konec, h, hn, add_zero]⟩
  rw [hn, Finset.mul_sum, add_zero]
  exact Finset.sum_congr rfl fun i _ => by rw [pow_succ]; ring

/-- Predpostavka `naloga2_e_premik` se da izpolniti (n = 1 + 2 + 4 = 7). -/
example := naloga2_e_premik (fun _ => 1) 2 7 (by decide)

/-- Naloga 2, odgovor: 512 zapisov z 9 biti, največja številka 511; k bitov zadošča za številke od 0 do 699 natanko pri
k ≥ 10; 1001011010₍₂₎ = 602; 699 = 1010111011₍₂₎; 2 · 602 = 10010110100₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#naloga2-odgovor
besedilo: »Odgovor: z $9$ biti je $512$ številk, največja je $511$; šola potrebuje $10$ bitov; dijakinja ima številko $602$; $699 = 1010111011_{(2)}$; dvakratnik številke $602$ je $10010110100_{(2)}$.« -/
theorem naloga2_odgovor : Fintype.card (Fin 9 → Fin 2) = 512 ∧ dv (List.replicate 9 1) = 511 ∧
    (∀ k, (∀ n ≤ 699, ∃ L, Biti k L ∧ dv L = n) ↔ 10 ≤ k) ∧ dv [1, 0, 0, 1, 0, 1, 1, 0, 1, 0] = 602 ∧
    zapis 699 = [1, 0, 1, 0, 1, 1, 1, 0, 1, 1] ∧ zapis (2 * 602) = [1, 0, 0, 1, 0, 1, 1, 0, 1, 0, 0] := by
  refine ⟨by simp, naloga2_ab.2.2.1, fun k => ⟨fun h => ?_, fun hk n hn => ?_⟩, naloga2_c.2.2.2.1.trans (by norm_num),
    by norm_num [zapis], by norm_num [zapis]⟩
  · by_contra hk
    have h1 := (zapisljiva k 699).1 (h 699 le_rfl)
    have h2 := Nat.pow_le_pow_right (show 0 < 2 by norm_num) (show k ≤ 9 by omega)
    omega
  · have h2 := Nat.pow_le_pow_right (show 0 < 2 by norm_num) hk
    exact (zapisljiva k n).2 (by omega)

/-- Predpostavki `naloga2_odgovor` se dajo izpolniti (k = 10, n = 602). -/
example := (naloga2_odgovor.2.2.1 10).2 le_rfl 602 (by norm_num)

/-! ## Ustna vprašanja in »Drugače« -/

/-- Ustno vprašanje 2: a = q · 2 + r z r ∈ {0, 1}; mestne vrednosti 2ⁱ⁺¹ so sode, zato je ostanek zadnja števka zapisa,
količnik pa ima vse ostale števke (a > 0).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ustno2-utemeljitev
besedilo: »Število delimo z $2$ z ostankom po izreku $a = q \cdot 2 + r$, kjer je ostanek $r$ enak $0$ ali $1$. Ostanek je zadnja dvojiška števka, ker so vse mestne vrednosti razen $1$ sode. Količnik ima ostale števke, premaknjene za eno mesto v desno« -/
theorem ustno2_utemeljitev (a q r : ℕ) (ha : 0 < a) (h : Del a q r) : (r = 0 ∨ r = 1) ∧ (∀ i : ℕ, 2 ∣ 2 ^ (i + 1)) ∧
    (zapis a).getLast? = some r ∧ zapis q = (zapis a).dropLast := by
  obtain ⟨rfl, rfl⟩ := (del_iff _ _ _).1 h
  have e := (deljenje_z_2 a ha).2.2.1
  exact ⟨h.2, fun i => dvd_pow_self 2 (by omega), by rw [e]; simp, by rw [e]; simp⟩

/-- Predpostavki `ustno2_utemeljitev` se dajo izpolniti (45 = 22 · 2 + 1). -/
example := ustno2_utemeljitev 45 22 1 (by norm_num) (by norm_num [Del])

/-- Ustno vprašanje 3: s k biti so zapisljiva natanko števila 0, …, 2ᵏ − 1 (2ᵏ števil), vseh zapisov je 2ᵏ; same enice
so največje, z 1 več dobimo enico s k ničlami, to je 2ᵏ, zato je največje število 2ᵏ − 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#ustno3-utemeljitev
besedilo: »S $k$ biti zapišemo števila od $0$ do $2^k - 1$, to je $2^k$ različnih števil. Vsak bit je neodvisno od drugih $0$ ali $1$, zato je vseh zapisov $2 \cdot 2 \cdots 2 = 2^k$. Največje je število iz samih enic. Če mu prištejemo $1$, dobimo enico s $k$ ničlami, to je $2^k$, zato je največje število $2^k - 1$.« -/
theorem ustno3_utemeljitev (k : ℕ) : (∀ n, (∃ L, Biti k L ∧ dv L = n) ↔ n ∈ Finset.Icc 0 (2 ^ k - 1)) ∧
    (Finset.Icc 0 (2 ^ k - 1)).card = 2 ^ k ∧ Fintype.card (Fin k → Fin 2) = ∏ _i : Fin k, 2 ∧
    ∏ _i : Fin k, 2 = 2 ^ k ∧ (∀ L, Biti k L → dv L ≤ dv (List.replicate k 1)) ∧
    dv (List.replicate k 1) + 1 = dv (1 :: List.replicate k 0) ∧ dv (1 :: List.replicate k 0) = 2 ^ k ∧
    dv (List.replicate k 1) = 2 ^ k - 1 := by
  have h2 : 1 ≤ 2 ^ k := Nat.one_le_two_pow
  have h := najvecje_k_mestno k
  refine ⟨fun n => by rw [zapisljiva]; simp, by rw [Nat.card_Icc]; omega, by simp, by simp, h.2.1, ?_,
    (enica_nicle k).1, h.2.2⟩
  rw [(enica_nicle k).1, h.2.2]; omega

/-- Predpostavka `ustno3_utemeljitev` se da izpolniti (k = 3, 101₍₂₎). -/
example := (ustno3_utemeljitev 3).2.2.2.2.1 [1, 0, 1] ⟨rfl, by decide⟩

/-- Korak za korakom: 150 = 75 · 2 + 0, 75 = 37 · 2 + 1, 37 = 18 · 2 + 1, 18 = 9 · 2 + 0, 9 = 4 · 2 + 1,
4 = 2 · 2 + 0, 2 = 1 · 2 + 0, 1 = 0 · 2 + 1; 150 = 10010110₍₂₎ (8 mest, 128 + 16 + 4 + 2); sodo, zadnja števka 0.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#korak-150
besedilo: »Ostanke beremo od spodnje vrstice navzgor: $10010110_{(2)}$.« -/
theorem korak_150 :
    (150 = 75 * 2 + 0 ∧ 75 = 37 * 2 + 1 ∧ 37 = 18 * 2 + 1 ∧ 18 = 9 * 2 + 0 ∧ 9 = 4 * 2 + 1 ∧ 4 = 2 * 2 + 0 ∧
      2 = 1 * 2 + 0 ∧ 1 = 0 * 2 + 1) ∧
    zapis 150 = [1, 0, 0, 1, 0, 1, 1, 0] ∧ (2 : ℕ) ^ 7 = 128 ∧ 128 + 16 + 4 + 2 = 150 ∧ 150 % 2 = 0 := by
  refine ⟨by norm_num, by norm_num [zapis], by norm_num, by norm_num, by norm_num⟩

/-- Korak za korakom, preizkus: zapis 10010110₍₂₎ ima 8 mest, skrajno leva enica je vredna 2⁷ = 128; vrednost je
128 + 16 + 4 + 2 = 150.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#korak-preizkus
besedilo: »Zapis ima $8$ mest, zato je mestna vrednost skrajno leve enice $2^7 = 128$. Enice stojijo na mestih $128$, $16$, $4$ in $2$: $128 + 16 + 4 + 2 = 150$« -/
theorem korak_preizkus : (zapis 150).length = 8 ∧ (zapis 150).head? = some 1 ∧ 2 ^ 7 = 128 ∧
    zapis 150 = [1, 0, 0, 1, 0, 1, 1, 0] ∧ dv [1, 0, 0, 1, 0, 1, 1, 0] = 128 + 16 + 4 + 2 ∧
    128 + 16 + 4 + 2 = 150 := by norm_num [zapis, dv, Nat.ofDigits]

/-- Korak za korakom, kontrola: 150 je sodo; zapis vsakega sodega n > 0 se konča z 0, tudi zapis 150.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#korak-kontrola
besedilo: »$150$ je sodo, zato se zapis konča z $0$« -/
theorem korak_kontrola : Even 150 ∧ (∀ n, 0 < n → Even n → (zapis n).getLast? = some 0) ∧
    (zapis 150).getLast? = some 0 := by
  have h : ∀ n, 0 < n → Even n → (zapis n).getLast? = some 0 := fun n hn he => by
    rw [(deljenje_z_2 n hn).2.2.1, Nat.even_iff.1 he]; simp
  exact ⟨by decide, h, h 150 (by norm_num) (by decide)⟩

/-- Predpostavki `korak_kontrola` se dajo izpolniti (n = 6). -/
example := korak_kontrola.2.1 6 (by norm_num) (by decide)

/-- Kot zgodba: dan 2 je 10₍₂₎; pet prstov da do 16 + 8 + 4 + 2 + 1 = 31, deset prstov do 2¹⁰ − 1 = 1023 dni
(med dvema in tremi leti po 365 dni).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kot-zgodba
besedilo: »Ko vzame še drugo roko, deset prstov prešteje do $2^{10} - 1 = 1023$ dni« -/
theorem kot_zgodba : zapis 2 = [1, 0] ∧ dv (List.replicate 5 1) = 16 + 8 + 4 + 2 + 1 ∧ 16 + 8 + 4 + 2 + 1 = 31 ∧
    dv (List.replicate 10 1) = 2 ^ 10 - 1 ∧ 2 ^ 10 - 1 = 1023 ∧ 2 * 365 < 1023 ∧ 1023 < 3 * 365 := by
  refine ⟨by norm_num [zapis], by norm_num [dv, Nat.ofDigits], by norm_num, (k_bitov 10).2.2.2, by norm_num,
    by norm_num, by norm_num⟩

/-! ## Preveri se -/

/-- Preveri se 1: vsaka mestna vrednost je dvakrat večja od tiste desno od nje; skrajno desna je 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz1
besedilo: »Mestne vrednosti so potence števila $2$: $1, 2, 4, 8, 16$ …; vsaka je dvakrat večja od prejšnje.« -/
theorem kviz1 (i : ℕ) : 2 ^ (i + 1) = 2 * 2 ^ i ∧ 2 ^ 0 = 1 := ⟨pow_succ' 2 i, pow_zero 2⟩

/-- Preveri se 1, napačna pot: skrajno desno mesto je 2⁰ = 1, v desetiškem 10⁰ = 1 (mesto enic): v obeh zapisih zadnja
števka d prispeva d · 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz1-desno
besedilo: »Skrajno desno mesto je $2^0 = 1$, tako kot je v desetiškem sestavu skrajno desno mesto enic.« -/
theorem kviz1_desno : 2 ^ 0 = 1 ∧ 10 ^ 0 = 1 ∧ (∀ (L : List ℕ) (d : ℕ), dv (L ++ [d]) = 2 * dv L + d * 1) ∧
    ∀ (L : List ℕ) (d : ℕ), Nat.ofDigits 10 (L ++ [d]).reverse = 10 * Nat.ofDigits 10 L.reverse + d * 1 := by
  refine ⟨by norm_num, by norm_num, fun L d => by rw [dv_konec, mul_one], fun L d => ?_⟩
  simp only [List.reverse_append, List.reverse_cons, List.reverse_nil, List.nil_append, List.singleton_append,
    Nat.ofDigits_cons]
  ring

/-- Preveri se 1, napačna pot: 1, 10, 100, 1000 so desetiške mestne vrednosti 10ⁱ; kot dvojiški zapisi pomenijo 1, 2, 4, 8.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz1-desetiski
besedilo: »To so mestne vrednosti desetiškega sestava. V dvojiškem so to le zapisi števil $1, 2, 4, 8$.« -/
theorem kviz1_desetiski : (List.range 4).map (10 ^ ·) = [1, 10, 100, 1000] ∧ dv [1] = 1 ∧ dv [1, 0] = 2 ∧
    dv [1, 0, 0] = 4 ∧ dv [1, 0, 0, 0] = 8 :=
  ⟨by decide, by norm_num [dv, Nat.ofDigits]⟩

/-- Preveri se 1, napačna pot: vsaka naslednja mestna vrednost je dvakrat večja (1, 2, 4, 8), ne za 1 večja.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz1-podvajanje
besedilo: »Vrednosti se ne povečujejo za $1$, ampak se podvajajo: $1, 2, 4, 8$ …« -/
theorem kviz1_podvajanje : (∀ i : ℕ, 2 ^ (i + 1) = 2 * 2 ^ i) ∧ (List.range 4).map (2 ^ ·) = [1, 2, 4, 8] ∧
    ¬ ∀ i : ℕ, 2 ^ (i + 1) = 2 ^ i + 1 := by
  refine ⟨fun i => pow_succ' 2 i, by decide, fun h => ?_⟩
  have := h 1; norm_num at this

/-- Preveri se 2: 110110₍₂₎ = 32 + 16 + 4 + 2 = 54; napačni 108 = 2 · 54 in 011011₍₂₎ = 27.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz2
besedilo: »Enice stojijo na mestih $32$, $16$, $4$ in $2$: $32 + 16 + 4 + 2 = 54$.« -/
theorem kviz2 : dv [1, 1, 0, 1, 1, 0] = 32 + 16 + 4 + 2 ∧ 32 + 16 + 4 + 2 = 54 ∧ 2 * 54 = 108 ∧
    dv [0, 1, 1, 0, 1, 1] = 27 := by
  norm_num [dv, Nat.ofDigits]

/-- Preveri se 2, napačna pot: z začetno vrednostjo 2 dobiš dvakratnik, 108 = 2 · 54, pravilno je 54.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz2-dvakrat
besedilo: »Začel si z mestno vrednostjo $2$ namesto $1$, zato je rezultat dvakrat prevelik.« -/
theorem kviz2_dvakrat : dv ([1, 1, 0, 1, 1, 0] ++ [0]) = 108 ∧ 108 = 2 * dv [1, 1, 0, 1, 1, 0] ∧
    dv [1, 1, 0, 1, 1, 0] ≠ 108 := by norm_num [dv, Nat.ofDigits]

/-- Preveri se 2, napačna pot: obrnjeni zapis 011011₍₂₎ ima vrednost 27 in ne 54.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz2-obrnjeno
besedilo: »Bral si števke v obratnem vrstnem redu ($011011_{(2)}$). Skrajno desna števka ima vrednost $1$.« -/
theorem kviz2_obrnjeno : [1, 1, 0, 1, 1, 0].reverse = [0, 1, 1, 0, 1, 1] ∧ dv [0, 1, 1, 0, 1, 1] = 27 ∧
    dv [1, 1, 0, 1, 1, 0] ≠ 27 ∧ 2 ^ 0 = 1 := by norm_num [dv, Nat.ofDigits]

/-- Preveri se 3: Lukova deljenja so pravilna, ostanki od spodaj navzgor dajo 10110₍₂₎ = 16 + 4 + 2 = 22;
01101₍₂₎ = 1101₍₂₎ = 13.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz3
besedilo: »Prvi ostanek je zadnja števka. Od spodaj navzgor: $10110_{(2)}$, preizkus $16 + 4 + 2 = 22$.« -/
theorem kviz3 : 22 = 11 * 2 + 0 ∧ 11 = 5 * 2 + 1 ∧ 5 = 2 * 2 + 1 ∧ 2 = 1 * 2 + 0 ∧ 1 = 0 * 2 + 1 ∧
    zapis 22 = [1, 0, 1, 1, 0] ∧ 16 + 4 + 2 = 22 ∧ dv [0, 1, 1, 0, 1] = 13 ∧ dv [1, 1, 0, 1] = 13 := by
  norm_num [zapis, dv, Nat.ofDigits]

/-- Preveri se 3, napačna pot: 22 je sodo, zato je pri deljenju z 2 ostanek 0 (22 = 11 · 2 + 0).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz3-prvo
besedilo: »$22$ je sodo, zato je ostanek $0$ pravilen.« -/
theorem kviz3_prvo : Even 22 ∧ Del 22 11 0 ∧ ∀ q r, Del 22 q r → r = 0 :=
  ⟨by decide, by norm_num [Del], fun q r h => ((del_iff _ _ _).1 h).2⟩

/-- Predpostavka `kviz3_prvo` se da izpolniti (22 = 11 · 2 + 0). -/
example := kviz3_prvo.2.2 11 0 (by norm_num [Del])

/-- Preveri se 3, napačna pot: 5 = 2 · 2 + 1, edini možni ostanek je 1.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz3-pet
besedilo: »$5 = 2 \cdot 2 + 1$, ostanek $1$ je pravilen.« -/
theorem kviz3_pet : Del 5 2 1 ∧ ∀ q r, Del 5 q r → r = 1 :=
  ⟨by norm_num [Del], fun q r h => ((del_iff _ _ _).1 h).2⟩

/-- Predpostavka `kviz3_pet` se da izpolniti (5 = 2 · 2 + 1). -/
example := kviz3_pet.2 2 1 (by norm_num [Del])

/-- Preveri se 3, napačna pot: brez vodilne ničle je 1101₍₂₎ = 13, ne 22; to so ostanki števila 22 v napačnem vrstnem redu
(01101 namesto 10110).
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz3-brez-nicle
besedilo: »Brez ničle dobiš $1101_{(2)} = 13$, ne $22$. Napaka je v vrstnem redu ostankov.« -/
theorem kviz3_brez_nicle : dv [1, 1, 0, 1] = 13 ∧ dv [1, 1, 0, 1] ≠ 22 ∧ Nat.digits 2 22 = [0, 1, 1, 0, 1] ∧
    zapis 22 = [1, 0, 1, 1, 0] := by norm_num [zapis, dv, Nat.ofDigits]

/-- Preveri se 4: 111111₍₂₎ = 63, 1000000₍₂₎ = 2⁶ = 64, 1100₍₂₎ = 12; največje je 1000000₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz4
besedilo: »$1000000_{(2)} = 2^6 = 64$, kar je več od $63$, $60$ in $12$.« -/
theorem kviz4 : dv [1, 1, 1, 1, 1, 1] = 32 + 16 + 8 + 4 + 2 + 1 ∧ 32 + 16 + 8 + 4 + 2 + 1 = 63 ∧
    dv [1, 0, 0, 0, 0, 0, 0] = 2 ^ 6 ∧ (2 : ℕ) ^ 6 = 64 ∧ dv [1, 1, 0, 0] = 12 ∧ 63 < 64 ∧ 60 < 64 ∧ 12 < 64 := by
  norm_num [dv, Nat.ofDigits]

/-- Preveri se 4, napačna pot: 111111₍₂₎ = 32 + 16 + 8 + 4 + 2 + 1 = 63; mestna vrednost 2ᵏ je večja od vsote vseh nižjih.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz4-prevlada
besedilo: »Ima največ enic, a je $32 + 16 + 8 + 4 + 2 + 1 = 63$. Ena višja mestna vrednost prevlada nad vsemi nižjimi skupaj.« -/
theorem kviz4_prevlada : dv [1, 1, 1, 1, 1, 1] = 32 + 16 + 8 + 4 + 2 + 1 ∧ 32 + 16 + 8 + 4 + 2 + 1 = 63 ∧
    ∀ k : ℕ, ∑ i ∈ Finset.range k, 2 ^ i < 2 ^ k := by
  refine ⟨by norm_num [dv, Nat.ofDigits], by norm_num, fun k => ?_⟩
  induction k with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, pow_succ]; omega

/-- Preveri se 4, napačna pot: 60 < 64 = 1000000₍₂₎.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz4-sestdeset
besedilo: »To je desetiško $60$, kar je manj od $64$.« -/
theorem kviz4_sestdeset : 60 < 64 ∧ dv [1, 0, 0, 0, 0, 0, 0] = 64 := by norm_num [dv, Nat.ofDigits]

/-- Preveri se 4, napačna pot: 1100₍₂₎ = 8 + 4 = 12, ne 1100.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz4-dvanajst
besedilo: »Ne beri ga kot »tisoč sto«: $1100_{(2)} = 8 + 4 = 12$.« -/
theorem kviz4_dvanajst : dv [1, 1, 0, 0] = 8 + 4 ∧ 8 + 4 = 12 ∧ dv [1, 1, 0, 0] ≠ 1100 := napaka_desetisko

/-- Preveri se 5: lučke 1100101₍₂₎ = 64 + 32 + 4 + 1 = 101; od desne prebrano 1010011₍₂₎ = 83; od 2 naprej 202.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz5
besedilo: »$1100101_{(2)}$: enice na mestih $64$, $32$, $4$ in $1$, torej $64 + 32 + 4 + 1 = 101$.« -/
theorem kviz5 : dv [1, 1, 0, 0, 1, 0, 1] = 64 + 32 + 4 + 1 ∧ 64 + 32 + 4 + 1 = 101 ∧
    dv [1, 0, 1, 0, 0, 1, 1] = 83 ∧ 2 * 101 = 202 := by
  norm_num [dv, Nat.ofDigits]

/-- Preveri se 5, napačna pot: brano od desne proti levi je 1010011₍₂₎ = 83, pravilno je 101; skrajno desna lučka je vredna
2⁰ = 1, skrajno leva 2⁶ = 64.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz5-obrnjeno
besedilo: »Bral si od desne proti levi. Skrajno desna lučka ima vrednost $1$, skrajno leva $64$.« -/
theorem kviz5_obrnjeno : dv [1, 1, 0, 0, 1, 0, 1].reverse = 83 ∧ dv [1, 1, 0, 0, 1, 0, 1] ≠ 83 ∧
    dv [0, 0, 0, 0, 0, 0, 1] = 1 ∧ dv [1, 0, 0, 0, 0, 0, 0] = 64 := by norm_num [dv, Nat.ofDigits]

/-- Preveri se 5, napačna pot: z začetno vrednostjo 2 dobiš dvakratnik, 202 = 2 · 101.
trditev: MAT-SS-1/dvojiski-stevilski-sestav#kviz5-dvakrat
besedilo: »Začel si z vrednostjo $2$ namesto $1$, zato je rezultat dvakrat prevelik.« -/
theorem kviz5_dvakrat : dv ([1, 1, 0, 0, 1, 0, 1] ++ [0]) = 202 ∧ 202 = 2 * dv [1, 1, 0, 0, 1, 0, 1] ∧
    dv [1, 1, 0, 0, 1, 0, 1] ≠ 202 := by norm_num [dv, Nat.ofDigits]

/-- RACUN: vse vrstice bloka.
pomozno – računi skritega bloka RACUN (ni vidno besedilo) -/
theorem racun : 8 + 4 + 2 + 1 = 15 ∧ 1 * 2 ^ 5 + 0 * 2 ^ 4 + 1 * 2 ^ 3 + 1 * 2 ^ 2 + 0 * 2 + 1 = 45 ∧
    44 * 2 + 1 = 89 ∧ 64 + 16 + 8 + 1 = 89 ∧ 2 ^ 8 - 1 = 255 ∧ 256 + 32 + 8 + 4 = 300 ∧ 32 + 16 + 8 + 2 = 58 ∧
    64 + 8 + 4 + 1 = 77 ∧ 32 + 16 + 4 + 2 = 54 ∧ 16 + 4 + 2 = 22 ∧ 64 + 32 + 4 + 1 = 101 ∧
    128 + 16 + 4 + 2 = 150 ∧ 2 ^ 10 - 1 = 1023 ∧ 32 + 16 + 8 + 4 + 2 + 1 = 63 ∧ 64 + 32 + 16 + 2 + 1 = 115 ∧
    128 + 64 + 8 = 200 ∧ 200 - 115 = 85 ∧ 64 + 16 + 4 + 1 = 85 ∧ 200 / 8 = 25 ∧ 2 ^ 9 = 512 ∧ 2 ^ 9 - 1 = 511 ∧
    2 ^ 10 = 1024 ∧ 512 + 64 + 16 + 8 + 2 = 602 ∧ 512 + 128 + 32 + 16 + 8 + 2 + 1 = 699 ∧ 2 * 602 = 1204 ∧
    1024 + 128 + 32 + 16 + 4 = 1204 := by norm_num

end Evklid.Lekcije.MAT_SS_1.DvojiskiStevilskiSestav
