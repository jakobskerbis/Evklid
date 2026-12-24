/-
vir: content/lessons/MAT-OS-8/zapis-z-desetiskimi-potencami.md
sha256: f44aa5633935cda1be056f8d0fc28e5e1786ed32b92c20477a486ae81e3225e6
Model: števila so realna, decimalna števila točni ulomki (4,5 = 45/10, 0,0032 = 32/10000); desetiška potenca s
celim eksponentom je `zpow` v ℝ ((10 : ℝ) ^ (n : ℤ)); enote (Hz, s, m, €) so le v docstringih. »Število ničel« in
»število števk« sta šteta v desetiških števkah naravnega števila (`Nat.digits 10`). Primer 3, »približno 95 let«:
leto je 365 dni (365 · 24 · 3600 s). »Zato bo a = 3,5« pomeni: v vsakem zapisu števila kot a · 10ⁿ z 1 ≤ a < 10 in celim n je a = 3,5.
Ni v Leanu: »premik decimalne vejice« kot postopek (recept v štirih korakih, »vejico postavimo za trojko«, štetje
premikov) — dokazane so le enakosti, ki jih da (npr. 4 500 000 = 4,5 · 10⁶); fizikalni podatki (premik bobniča,
frekvence, valovne dolžine, debelina membrane) kot meritve — dokazani so le njihovi zapisi; simulacija »Od atoma do
galaksije« in »točka se pomakne levo od 10⁰« (dokazano je 0 < 10⁻² < 1 < 10²); »ta zapis je pregleden« in
»znanstveni zapis« (ime); trditvi o števkah »a ima pred vejico natanko eno
neničelno števko« in »pri 10⁻ⁿ stoji enica na n-tem mestu za vejico« (dokazano je 1 ≤ a < 10 oz. 10⁻ⁿ = 1/10ⁿ);
»kolikokrat pomnožiti (pri negativnem n deliti) z 10« kot postopek (dokazana je enakost premika za en korak); »10⁰ = 1 in 10⁻ⁿ = 1/10ⁿ« je v lekciji dogovor, v Leanu pa izrek o `zpow`.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.ZapisZDesetiskimiPotencami

/-! ## Splošna pravila -/

/-- Razlaga 3 in Povzetek: 10⁰ = 1 in 10⁻ⁿ = 1/10ⁿ.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#potenca-nic-in-negativna
besedilo: »Zato se dogovorimo: $10^0 = 1$ in $10^{-n} = \dfrac{1}{10^n}$.« -/
theorem potenca_nic_in_negativna (n : ℕ) : (10 : ℝ) ^ (0 : ℤ) = 1 ∧ (10 : ℝ) ^ (-(n : ℤ)) = 1 / 10 ^ n := by
  refine ⟨zpow_zero _, ?_⟩
  rw [zpow_neg, zpow_natCast, one_div]

/-- Razlaga 3 (tabela): vsak korak navzdol deli z 10 in zmanjša eksponent za 1: 10ⁿ⁻¹ = 10ⁿ/10 za vsak cel n.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#korak-navzdol
besedilo: »Vsak korak navzdol deli z $10$, eksponent pa se zmanjša za $1$« -/
theorem korak_navzdol (n : ℤ) : (10 : ℝ) ^ (n - 1) = 10 ^ n / 10 := by
  rw [zpow_sub_one₀ (by norm_num), div_eq_mul_inv]

/-- Razlaga 3, Pogoste napake, Povzetek in Preveri se 3: negativen eksponent da pozitivno število: 10ⁿ > 0 za vsak
cel n; pri n < 0 je 10ⁿ med 0 in 1.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#potenca-pozitivna
besedilo: »negativen eksponent da majhno pozitivno število« -/
theorem potenca_pozitivna (n : ℤ) : 0 < (10 : ℝ) ^ n ∧ (n < 0 → (10 : ℝ) ^ n < 1) := by
  refine ⟨zpow_pos (by norm_num) n, fun h => ?_⟩
  exact zpow_lt_one_of_neg₀ (by norm_num) h
/-- Predpostavke trditve `potenca_pozitivna` se dajo izpolniti. -/
example := (potenca_pozitivna (-3)).2 (by norm_num)

/-- Razlaga 3, Premisli in Pogoste napake (zadnja): večji eksponent da večje število; pri negativnih eksponentih je
10⁻⁶ < 10⁻⁵ in 10⁻⁶ = 10⁻⁵/10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#vecji-eksponent
besedilo: »Pri negativnih eksponentih je število tem manjše, čim večja je absolutna vrednost eksponenta.« -/
theorem vecji_eksponent (m n : ℤ) (h : m < n) : (10 : ℝ) ^ m < 10 ^ n := zpow_lt_zpow_right₀ (by norm_num) h

/-- Predpostavka `vecji_eksponent` se da izpolniti (m = −6, n = −5). -/
example := vecji_eksponent (-6) (-5) (by norm_num)

/-- Razlaga 3, Premisli: 10⁻⁶ < 10⁻⁵ = 0,00001 in 10⁻⁶ = 10⁻⁵/10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#premisli-6-5
besedilo: »Večje je $10^{-5} = 0{,}00001$. Število $10^{-6}$ dobiš tako, da $10^{-5}$ deliš z $10$, zato je desetkrat manjše.« -/
theorem premisli_6_5 :
    (10 : ℝ) ^ (-6 : ℤ) < 10 ^ (-5 : ℤ) ∧ (10 : ℝ) ^ (-5 : ℤ) = 1 / 100000 ∧
      (10 : ℝ) ^ (-6 : ℤ) = 10 ^ (-5 : ℤ) / 10 := by
  refine ⟨vecji_eksponent _ _ (by norm_num), by norm_num, by norm_num⟩

/-- Razlaga 6 in Povzetek (primerjava): pri 1 ≤ a, b < 10 in m < n je a · 10ᵐ < b · 10ⁿ (najprej odloča
eksponent).
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primerjava-eksponent
besedilo: »Pri pozitivnih številih najprej primerjaš eksponenta: večji eksponent pomeni večje število.« -/
theorem primerjava_eksponent (a b : ℝ) (m n : ℤ) (ha : 1 ≤ a ∧ a < 10) (hb : 1 ≤ b ∧ b < 10) (h : m < n) :
    a * 10 ^ m < b * 10 ^ n := by
  have hm : 0 < (10 : ℝ) ^ m := zpow_pos (by norm_num) m
  have hn : 0 < (10 : ℝ) ^ n := zpow_pos (by norm_num) n
  have h1 : (10 : ℝ) ^ (m + 1) ≤ 10 ^ n := zpow_le_zpow_right₀ (by norm_num) (by omega)
  have h2 : (10 : ℝ) ^ (m + 1) = 10 * 10 ^ m := by rw [zpow_add_one₀ (by norm_num)]; ring
  calc a * 10 ^ m < 10 * 10 ^ m := by nlinarith
    _ = 10 ^ (m + 1) := h2.symm
    _ ≤ 10 ^ n := h1
    _ ≤ b * 10 ^ n := by nlinarith

/-- Predpostavke `primerjava_eksponent` se dajo izpolniti (a = 9, b = 1,2, m = 4, n = 5). -/
example := primerjava_eksponent 9 (12 / 10) 4 5 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 6 in Povzetek (primerjava): pri enakih eksponentih odloča a: a < b ⇒ a · 10ⁿ < b · 10ⁿ.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primerjava-a
besedilo: »Šele pri enakih eksponentih odloča $a$.« -/
theorem primerjava_a (a b : ℝ) (n : ℤ) (h : a < b) : a * 10 ^ n < b * 10 ^ n :=
  mul_lt_mul_of_pos_right h (zpow_pos (by norm_num) n)

/-- Predpostavka `primerjava_a` se da izpolniti (a = 1,5, b = 3). -/
example := primerjava_a (15 / 10) 3 (-2) (by norm_num)

/-- Razlaga 2, Premisli (en sam zapis): vsako pozitivno število x ima natanko en zapis x = a · 10ⁿ z 1 ≤ a < 10 in
celim n.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#en-sam-zapis
besedilo: »Pogoj $1 \le a < 10$ poskrbi, da ima vsako število en sam zapis« -/
theorem en_sam_zapis (x : ℝ) (hx : 0 < x) : ∃! p : ℝ × ℤ, (1 ≤ p.1 ∧ p.1 < 10) ∧ x = p.1 * 10 ^ p.2 := by
  -- n je edino celo število z 10ⁿ ≤ x < 10ⁿ⁺¹
  have key : ∀ (a : ℝ) (n : ℤ), (1 ≤ a ∧ a < 10) → x = a * 10 ^ n → 10 ^ n ≤ x ∧ x < 10 ^ (n + 1) := by
    intro a n ha hxa
    have hp : 0 < (10 : ℝ) ^ n := zpow_pos (by norm_num) n
    rw [zpow_add_one₀ (by norm_num), hxa]
    constructor <;> nlinarith
  have uniq_n : ∀ n n' : ℤ, (10 ^ n ≤ x ∧ x < 10 ^ (n + 1)) → (10 ^ n' ≤ x ∧ x < 10 ^ (n' + 1)) → n = n' := by
    intro n n' h h'
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have : (10 : ℝ) ^ (n + 1) ≤ 10 ^ n' := zpow_le_zpow_right₀ (by norm_num) (by omega)
      linarith [h.2, h'.1]
    · have : (10 : ℝ) ^ (n' + 1) ≤ 10 ^ n := zpow_le_zpow_right₀ (by norm_num) (by omega)
      linarith [h.1, h'.2]
  set n := Int.log 10 x with hn
  have hlo : (10 : ℝ) ^ n ≤ x := by
    have := Int.zpow_log_le_self (b := 10) (by norm_num) hx; exact_mod_cast this
  have hhi : x < (10 : ℝ) ^ (n + 1) := by
    have := Int.lt_zpow_succ_log_self (b := 10) (by norm_num) x; exact_mod_cast this
  have hp : 0 < (10 : ℝ) ^ n := zpow_pos (by norm_num) n
  have h10 : (10 : ℝ) ^ (n + 1) = 10 * 10 ^ n := by rw [zpow_add_one₀ (by norm_num)]; ring
  refine ⟨(x / 10 ^ n, n), ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
  · rw [le_div_iff₀ hp]; linarith
  · rw [div_lt_iff₀ hp]; linarith
  · simp only; field_simp
  · rintro ⟨a, m⟩ ⟨ha, hxa⟩
    have hm := key a m ha hxa
    have e : m = n := uniq_n m n hm ⟨hlo, hhi⟩
    simp only at e hxa ⊢
    subst e
    have hp' : (10 : ℝ) ^ n ≠ 0 := hp.ne'
    rw [Prod.mk.injEq]
    refine ⟨?_, rfl⟩
    rw [hxa]; field_simp

/-- Predpostavka `en_sam_zapis` se da izpolniti (x = 4 500 000). -/
example := en_sam_zapis 4500000 (by norm_num)

/-- Zapisa a · 10ᵐ in b · 10ⁿ istega števila z 1 ≤ a, b < 10 imata enaki števili in enaka eksponenta.
pomozno -/
theorem enaka_zapisa (a b : ℝ) (m n : ℤ) (ha : 1 ≤ a ∧ a < 10) (hb : 1 ≤ b ∧ b < 10)
    (h : a * 10 ^ m = b * 10 ^ n) : a = b ∧ m = n := by
  have hx : 0 < a * (10 : ℝ) ^ m := mul_pos (by linarith [ha.1]) (zpow_pos (by norm_num) m)
  have e := (en_sam_zapis _ hx).unique (y₁ := (a, m)) (y₂ := (b, n)) ⟨ha, rfl⟩ ⟨hb, h⟩
  exact Prod.mk.inj e

/-- Razlaga 2, obrazec: vsako pozitivno število se da zapisati v obliki a · 10ⁿ z 1 ≤ a < 10 in celim n.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#oblika
besedilo: »$$a \cdot 10^n, \qquad 1 \le a < 10$$« -/
theorem oblika (x : ℝ) (hx : 0 < x) : ∃ (a : ℝ) (n : ℤ), x = a * 10 ^ n ∧ 1 ≤ a ∧ a < 10 := by
  obtain ⟨⟨a, n⟩, ⟨h1, h2⟩, -⟩ := en_sam_zapis x hx
  exact ⟨a, n, h2, h1⟩
/-- Predpostavka trditve `oblika` se da izpolniti (0,0032). -/
example := oblika (32 / 10000) (by norm_num)

/-- Povzetek 1: natanko pozitivna števila imajo zapis a · 10ⁿ z 1 ≤ a < 10 in celim eksponentom n.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#povzetek-oblika
besedilo: »Zapis z desetiško potenco: $a \cdot 10^n$, kjer je $1 \le a < 10$ in $n$ celo število.« -/
theorem povzetek_oblika (x : ℝ) : (∃ (a : ℝ) (n : ℤ), x = a * 10 ^ n ∧ 1 ≤ a ∧ a < 10) ↔ 0 < x := by
  refine ⟨?_, oblika x⟩
  rintro ⟨a, n, rfl, h1, -⟩
  exact mul_pos (by linarith) (zpow_pos (by norm_num) n)

/-- Povzetek, Primer 1 in 2 (3. korak), Korak za korakom (4. korak): če je x = a · 10ⁿ z 1 ≤ a < 10, je x < 1
natanko tedaj, ko je n < 0, in x ≥ 10 natanko tedaj, ko je n > 0.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#predznak-eksponenta
besedilo: »Če je bilo število $10$ ali večje, je eksponent pozitiven; če je manjše od $1$, negativen.« -/
theorem predznak_eksponenta (a : ℝ) (n : ℤ) (ha : 1 ≤ a ∧ a < 10) :
    (a * 10 ^ n < 1 ↔ n < 0) ∧ (10 ≤ a * 10 ^ n ↔ 0 < n) := by
  have hp : 0 < (10 : ℝ) ^ n := zpow_pos (by norm_num) n
  have h10 : (10 : ℝ) ^ (n + 1) = 10 * 10 ^ n := by rw [zpow_add_one₀ (by norm_num)]; ring
  have hlo : (10 : ℝ) ^ n ≤ a * 10 ^ n := by nlinarith
  have hhi : a * 10 ^ n < 10 ^ (n + 1) := by rw [h10]; nlinarith
  constructor
  · constructor
    · intro h
      by_contra hn
      have : (10 : ℝ) ^ (0 : ℤ) ≤ 10 ^ n := zpow_le_zpow_right₀ (by norm_num) (by omega)
      rw [zpow_zero] at this; linarith
    · intro hn
      have : (10 : ℝ) ^ (n + 1) ≤ 10 ^ (0 : ℤ) := zpow_le_zpow_right₀ (by norm_num) (by omega)
      rw [zpow_zero] at this; linarith
  · constructor
    · intro h
      by_contra hn
      have : (10 : ℝ) ^ (n + 1) ≤ 10 ^ (1 : ℤ) := zpow_le_zpow_right₀ (by norm_num) (by omega)
      rw [zpow_one] at this; linarith
    · intro hn
      have : (10 : ℝ) ^ (1 : ℤ) ≤ 10 ^ n := zpow_le_zpow_right₀ (by norm_num) (by omega)
      rw [zpow_one] at this; linarith

/-- Predpostavka `predznak_eksponenta` se da izpolniti (a = 1). -/
example := predznak_eksponenta (23 / 10) (-3) (by norm_num)

/-- Primer 3 (formula) in Povzetek: 10ᵐ · 10ⁿ = 10ᵐ⁺ⁿ; pri množenju množiš števili a in seštevaš eksponenta.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#mnozenje
besedilo: »Pri množenju množiš števili $a$ in seštevaš eksponenta.« -/
theorem mnozenje (a b : ℝ) (m n : ℤ) :
    (10 : ℝ) ^ m * 10 ^ n = 10 ^ (m + n) ∧ (a * 10 ^ m) * (b * 10 ^ n) = (a * b) * 10 ^ (m + n) := by
  have h : (10 : ℝ) ^ m * 10 ^ n = 10 ^ (m + n) := (zpow_add₀ (by norm_num) m n).symm
  exact ⟨h, by rw [← h]; ring⟩

/-! ## Zakaj se tega učimo in Razlaga -/

/-- Zakaj se tega učimo: 0,00000000001 = 10⁻¹¹ in 2 500 000 000 = 2,5 · 10⁹.
pomozno – lekcija števil iz uvoda ne zapiše s potencami -/
theorem uvod : (1 : ℝ) / 100000000000 = 10 ^ (-11 : ℤ) ∧ (2500000000 : ℝ) = 25 / 10 * 10 ^ (9 : ℤ) := by
  norm_num

/-- Razlaga 1: 10³ = 1000 in 10⁶ = 1 000 000 imata 3 oz. 6 ničel; 4 500 000 ima 5 ničel, a
4,5 · 10⁵ = 450 000 ≠ 4 500 000 = 4,5 · 1 000 000 = 4,5 · 10⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#stetje-nicel
besedilo: »$10^3 = 1000$ ima tri ničle, $10^6 = 1\,000\,000$ jih ima šest. Zato se zdi, da velja vedno. Poglej pa število $4\,500\,000$. Ima pet ničel, a ni enako $4{,}5 \cdot 10^5 = 450\,000$. Pravilno je $4\,500\,000 = 4{,}5 \cdot 10^6$, ker je $4{,}5 \cdot 1\,000\,000 = 4\,500\,000$.« -/
theorem stetje_nicel :
    (10 : ℕ) ^ 3 = 1000 ∧ (Nat.digits 10 1000).count 0 = 3 ∧ (10 : ℕ) ^ 6 = 1000000 ∧
      (Nat.digits 10 1000000).count 0 = 6 ∧ (Nat.digits 10 4500000).count 0 = 5 ∧
      (45 : ℝ) / 10 * 10 ^ (5 : ℤ) = 450000 ∧ (450000 : ℝ) ≠ 4500000 ∧
      (45 : ℝ) / 10 * 1000000 = 4500000 ∧ (4500000 : ℝ) = 45 / 10 * 10 ^ (6 : ℤ) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num,
    by norm_num⟩

/-- Razlaga 1: pri potencah števila 10 je eksponent število ničel: 10³ = 1000 ima tri, 10⁶ = 1 000 000 šest ničel, splošno ima
10ⁿ natanko n ničel.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#nicle-potenc
besedilo: »Pri potencah števila $10$ to drži: $10^3 = 1000$ ima tri ničle, $10^6 = 1\,000\,000$ jih ima šest.« -/
theorem nicle_potenc : (∀ n : ℕ, (Nat.digits 10 (10 ^ n)).count 0 = n) ∧ (10 : ℕ) ^ 3 = 1000 ∧
    (Nat.digits 10 1000).count 0 = 3 ∧ (10 : ℕ) ^ 6 = 1000000 ∧ (Nat.digits 10 1000000).count 0 = 6 := by
  refine ⟨fun n => ?_, by norm_num, by norm_num, by norm_num, by norm_num⟩
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Nat.digits_def' (by norm_num) (by positivity), Nat.mul_mod_right,
      Nat.mul_div_cancel_left _ (by norm_num), List.count_cons_self, ih]

/-- Razlaga 1: 4 500 000 ima pet ničel, a ni 4,5 · 10⁵ = 450 000; pravilno je 4 500 000 = 4,5 · 1 000 000 = 4,5 · 10⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#pet-nicel
besedilo: »Ima pet ničel, a ni enako $4{,}5 \cdot 10^5 = 450\,000$. Pravilno je $4\,500\,000 = 4{,}5 \cdot 10^6$, ker je $4{,}5 \cdot 1\,000\,000 = 4\,500\,000$.« -/
theorem pet_nicel : (Nat.digits 10 4500000).count 0 = 5 ∧ (45 : ℝ) / 10 * 10 ^ (5 : ℤ) = 450000 ∧
    (4500000 : ℝ) ≠ 45 / 10 * 10 ^ (5 : ℤ) ∧ (4500000 : ℝ) = 45 / 10 * 10 ^ (6 : ℤ) ∧
    (45 : ℝ) / 10 * 1000000 = 4500000 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Razlaga 2, Premisli: 45 · 10⁵ = 4 500 000, a 45 ni manjši od 10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#premisli45
besedilo: »Ker $a = 45$ ni manjši od $10$.« -/
theorem premisli45 : (45 : ℝ) * 10 ^ (5 : ℤ) = 4500000 ∧ ¬ (45 : ℝ) < 10 := by norm_num

/-- Razlaga 3 (tabela): 10² = 100, 10¹ = 10, 10⁰ = 1, 10⁻¹ = 0,1 = 1/10, 10⁻² = 0,01 = 1/100,
10⁻³ = 0,001 = 1/1000.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#tabela
besedilo: »| $10^2$ | $100$ | | | $10^1$ | $10$ | | | $10^0$ | $1$ | | | $10^{-1}$ | $0{,}1$ | $\frac{1}{10}$ | | $10^{-2}$ | $0{,}01$ | $\frac{1}{100}$ | | $10^{-3}$ | $0{,}001$ | $\frac{1}{1000}$ |« -/
theorem tabela :
    (10 : ℝ) ^ (2 : ℤ) = 100 ∧ (10 : ℝ) ^ (1 : ℤ) = 10 ∧ (10 : ℝ) ^ (0 : ℤ) = 1 ∧
      (10 : ℝ) ^ (-1 : ℤ) = 1 / 10 ∧ (10 : ℝ) ^ (-2 : ℤ) = 1 / 100 ∧ (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 := by
  norm_num

/-- Razlaga 3 in Pogoste napake: 10⁻³ = 1/1000 = 0,001, ni −1000 = −10³.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#minus-v-eksponentu
besedilo: »Minus v eksponentu pomeni deljenje: $10^{-3} = \dfrac{1}{1000} = 0{,}001$. Ne zamenjaj ga z $-10^3 = -1000$.« -/
theorem minus_v_eksponentu : (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 ∧ (10 : ℝ) ^ (-3 : ℤ) ≠ -1000 ∧ -(10 : ℝ) ^ 3 = -1000 := by
  norm_num

/-- Razlaga 4: 0,0032 = 3,2 · 10⁻³, in to je edini zapis z 1 ≤ a < 10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#majhno-stevilo
besedilo: »$$0{,}0032 = 3{,}2 \cdot 10^{-3}$$« -/
theorem majhno_stevilo : (32 : ℝ) / 10000 = 32 / 10 * 10 ^ (-3 : ℤ) ∧ ∀ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 →
    (32 : ℝ) / 10000 = a * 10 ^ n → a = 32 / 10 ∧ n = -3 :=
  ⟨by norm_num, fun a n ha h => enaka_zapisa a (32 / 10) n (-3) ha (by norm_num) (by rw [← h]; norm_num)⟩
/-- Predpostavki trditve `majhno_stevilo` se dasta izpolniti (3,2 in −3). -/
example := majhno_stevilo.2 (32 / 10) (-3) (by norm_num) (by norm_num)

/-- Razlaga 4 in 5: 0,0032 = 3,2 · 10⁻³; 3 · 10⁴ = 30 000; 7 · 10⁻² = 0,07.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#razlaga4-5
besedilo: »$3 \cdot 10^4 = 30\,000$, $7 \cdot 10^{-2} = 0{,}07$« -/
theorem razlaga4_5 :
    (32 : ℝ) / 10000 = 32 / 10 * 10 ^ (-3 : ℤ) ∧ (3 : ℝ) * 10 ^ (4 : ℤ) = 30000 ∧
      (7 : ℝ) * 10 ^ (-2 : ℤ) = 7 / 100 := by norm_num

/-- Razlaga 6 in Pogoste napake: 1,2 · 10⁵ > 9 · 10⁴, čeprav 9 > 1,2 (90 000 < 120 000).
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#razlaga6
besedilo: »Zato je $1{,}2 \cdot 10^5$ večje od $9 \cdot 10^4$, čeprav je $9 > 1{,}2$.« -/
theorem razlaga6 :
    (9 : ℝ) * 10 ^ (4 : ℤ) < 12 / 10 * 10 ^ (5 : ℤ) ∧ (12 : ℝ) / 10 < 9 ∧ (9 : ℝ) * 10 ^ (4 : ℤ) = 90000 ∧
      (12 : ℝ) / 10 * 10 ^ (5 : ℤ) = 120000 := by norm_num

/-- Razlaga 6 (simulacija): 10⁻² je pozitiven, med 0 in 1, in levo od 10⁰ = 1 < 10² = 100.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#simulacija
besedilo: »število ne postane negativno, ampak majhno pozitivno (med $0$ in $1$). Točka na premici se pomakne levo od $10^0$.« -/
theorem simulacija : (0 : ℝ) < 10 ^ (-2 : ℤ) ∧ (10 : ℝ) ^ (-2 : ℤ) < 10 ^ (0 : ℤ) ∧ (10 : ℝ) ^ (0 : ℤ) < 10 ^ (2 : ℤ) := by
  norm_num

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: prva števka števila 3 500 000 je 3 in v vsakem zapisu a · 10ⁿ z 1 ≤ a < 10 je a = 3,5.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer1-a
besedilo: »Prva števka je $3$, zato bo $a = 3{,}5$« -/
theorem primer1_a : (Nat.digits 10 3500000).getLast? = some 3 ∧ ∀ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 →
    (3500000 : ℝ) = a * 10 ^ n → a = 35 / 10 :=
  ⟨by norm_num, fun a n ha h => (enaka_zapisa a (35 / 10) n 6 ha (by norm_num) (by rw [← h]; norm_num)).1⟩
/-- Predpostavki trditve `primer1_a` se dasta izpolniti (3,5 in 6). -/
example := primer1_a.2 (35 / 10) 6 (by norm_num) (by norm_num)

/-- Primer 1, korak 3: 3 500 000 > 10, zato je eksponent v zapisu a · 10ⁿ pozitiven, in sicer n = 6.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer1-n
besedilo: »Število je večje od $10$, zato je eksponent pozitiven: $n = 6$.« -/
theorem primer1_n : (3500000 : ℝ) > 10 ∧ (∀ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 → a * 10 ^ n > 10 → 0 < n) ∧
    ∀ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 → (3500000 : ℝ) = a * 10 ^ n → n = 6 :=
  ⟨by norm_num, fun a n ha h => (predznak_eksponenta a n ha).2.1 h.le,
    fun a n ha h => (enaka_zapisa a (35 / 10) n 6 ha (by norm_num) (by rw [← h]; norm_num)).2⟩
/-- Predpostavke trditve `primer1_n` se dajo izpolniti (3,5 in 6). -/
example : (0 : ℤ) < 6 ∧ (6 : ℤ) = 6 := ⟨primer1_n.2.1 (35 / 10) 6 (by norm_num) (by norm_num),
  primer1_n.2.2 (35 / 10) 6 (by norm_num) (by norm_num)⟩

/-- Primer 1 (ultrazvok): 3,5 · 10⁶ = 3,5 · 1 000 000 = 3 500 000, 1 ≤ 3,5 < 10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer1
besedilo: »Preverimo: $3{,}5 \cdot 10^6 = 3{,}5 \cdot 1\,000\,000 = 3\,500\,000$.« -/
theorem primer1 :
    (35 : ℝ) / 10 * 10 ^ (6 : ℤ) = 35 / 10 * 1000000 ∧ (35 : ℝ) / 10 * 1000000 = 3500000 ∧
      1 ≤ (35 : ℝ) / 10 ∧ (35 : ℝ) / 10 < 10 := by norm_num

/-- Primer 2, korak 1: prva neničelna števka števila 0,0023 je 2 (na tretjem mestu za vejico: 0,0023 · 10² < 1 in
2 ≤ 0,0023 · 10³ < 3); v vsakem zapisu a · 10ⁿ z 1 ≤ a < 10 je a = 2,3.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer2-a
besedilo: »Prva neničelna števka je $2$, zato bo $a = 2{,}3$.« -/
theorem primer2_a : ((23 : ℝ) / 10000 * 10 ^ 2 < 1 ∧ 2 ≤ (23 : ℝ) / 10000 * 10 ^ 3 ∧ (23 : ℝ) / 10000 * 10 ^ 3 < 3) ∧
    ∀ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 → (23 : ℝ) / 10000 = a * 10 ^ n → a = 23 / 10 :=
  ⟨by norm_num, fun a n ha h => (enaka_zapisa a (23 / 10) n (-3) ha (by norm_num) (by rw [← h]; norm_num)).1⟩
/-- Predpostavki trditve `primer2_a` se dasta izpolniti (2,3 in −3). -/
example := primer2_a.2 (23 / 10) (-3) (by norm_num) (by norm_num)

/-- Primer 2 (nihaj strune): 2,3 · 10⁻³ = 2,3 · 0,001 = 0,0023.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer2
besedilo: »Preverimo: $2{,}3 \cdot 10^{-3} = 2{,}3 \cdot 0{,}001 = 0{,}0023$.« -/
theorem primer2 :
    (23 : ℝ) / 10 * 10 ^ (-3 : ℤ) = 23 / 10 * (1 / 1000) ∧ (23 : ℝ) / 10 * (1 / 1000) = 23 / 10000 ∧
      1 ≤ (23 : ℝ) / 10 ∧ (23 : ℝ) / 10 < 10 := by norm_num

/-- Primer 3, obrazec: 10ᵐ · 10ⁿ = 10ᵐ⁺ⁿ za vsaka cela m in n (tudi negativna).
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer3-obrazec
besedilo: »$10^m \cdot 10^n = 10^{m+n}$« -/
theorem primer3_obrazec (m n : ℤ) : (10 : ℝ) ^ m * 10 ^ n = 10 ^ (m + n) := (mnozenje 1 1 m n).1

/-- Primer 3, korak 1: 200 = 2 · 10² in 15 000 000 = 1,5 · 10⁷, števili 2 in 1,5 sta med 1 in 10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer3-zapisa
besedilo: »$200 = 2 \cdot 10^2$ in $15\,000\,000 = 1{,}5 \cdot 10^7$.« -/
theorem primer3_zapisa : (200 : ℝ) = 2 * 10 ^ (2 : ℤ) ∧ (15000000 : ℝ) = 15 / 10 * 10 ^ (7 : ℤ) ∧
    (1 ≤ (2 : ℝ) ∧ (2 : ℝ) < 10) ∧ 1 ≤ (15 : ℝ) / 10 ∧ (15 : ℝ) / 10 < 10 := by norm_num

/-- Primer 3, korak 2: (a · p)(b · q) = (a · b)(p · q), torej (2 · 10²)(1,5 · 10⁷) = (2 · 1,5)(10² · 10⁷), in 2 · 1,5 = 3.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer3-premesamo
besedilo: »Množenje lahko premešamo: števili posebej in potenci posebej. $2 \cdot 1{,}5 = 3$.« -/
theorem primer3_premesamo : (∀ a b p q : ℝ, a * p * (b * q) = a * b * (p * q)) ∧
    (2 : ℝ) * 10 ^ (2 : ℤ) * (15 / 10 * 10 ^ (7 : ℤ)) = 2 * (15 / 10) * (10 ^ (2 : ℤ) * 10 ^ (7 : ℤ)) ∧
    (2 : ℝ) * (15 / 10) = 3 := ⟨fun a b p q => by ring, by ring, by norm_num⟩

/-- Primer 3, korak 3: 10² · 10⁷ = 10²⁺⁷ = 10⁹.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer3-eksponenta
besedilo: »Potenci z enako osnovo množimo tako, da eksponenta seštejemo: $10^2 \cdot 10^7 = 10^9$.« -/
theorem primer3_eksponenta : (∀ m n : ℤ, (10 : ℝ) ^ m * 10 ^ n = 10 ^ (m + n)) ∧
    (10 : ℝ) ^ (2 : ℤ) * 10 ^ (7 : ℤ) = 10 ^ (9 : ℤ) :=
  ⟨fun m n => (mnozenje 1 1 m n).1, by norm_num⟩

/-- Primer 3 (pesem): 200 = 2 · 10², 15 000 000 = 1,5 · 10⁷, 2 · 1,5 = 3, 10² · 10⁷ = 10⁹; skupaj
200 · 15 000 000 = 3 · 10⁹.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer3
besedilo: »Odgovor: poslušalci so slišali $3 \cdot 10^9\,\text{s}$ glasbe.« -/
theorem primer3 : (200 : ℝ) * 15000000 = 3 * 10 ^ (9 : ℤ) := by
  calc (200 : ℝ) * 15000000 = (2 * 10 ^ (2 : ℤ)) * (15 / 10 * 10 ^ (7 : ℤ)) := by norm_num
    _ = (2 * (15 / 10)) * (10 ^ (2 : ℤ) * 10 ^ (7 : ℤ)) := by ring
    _ = 3 * 10 ^ ((2 : ℤ) + 7) := by rw [(mnozenje 1 1 2 7).1]; norm_num
    _ = 3 * 10 ^ (9 : ℤ) := by norm_num

/-- Primer 3, »približno 95 let«: 3 · 10⁹ s je med 95 in 96 let po 365 dni (365 · 24 · 3600 = 31 536 000 s).
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer3-leta
besedilo: »To je približno $95$ let neprekinjenega poslušanja.« -/
theorem primer3_leta :
    (365 : ℝ) * 24 * 3600 = 31536000 ∧ (95 : ℝ) < 3 * 10 ^ (9 : ℤ) / 31536000 ∧
      (3 : ℝ) * 10 ^ (9 : ℤ) / 31536000 < 96 := by norm_num

/-- Primer 4, korak 1: prva neničelna števka števila 0,017 je 1 (na drugem mestu za vejico: 0,017 · 10 < 1 in
1 ≤ 0,017 · 10² < 2); v vsakem zapisu a · 10ⁿ z 1 ≤ a < 10 je a = 1,7.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer4-a
besedilo: »Prva neničelna števka je $1$, zato bo $a = 1{,}7$.« -/
theorem primer4_a : ((17 : ℝ) / 1000 * 10 < 1 ∧ 1 ≤ (17 : ℝ) / 1000 * 10 ^ 2 ∧ (17 : ℝ) / 1000 * 10 ^ 2 < 2) ∧
    ∀ (a : ℝ) (n : ℤ), 1 ≤ a ∧ a < 10 → (17 : ℝ) / 1000 = a * 10 ^ n → a = 17 / 10 :=
  ⟨by norm_num, fun a n ha h => (enaka_zapisa a (17 / 10) n (-2) ha (by norm_num) (by rw [← h]; norm_num)).1⟩
/-- Predpostavki trditve `primer4_a` se dasta izpolniti (1,7 in −2). -/
example := primer4_a.2 (17 / 10) (-2) (by norm_num) (by norm_num)

/-- Primer 4 (najvišji ton): 0,017 = 1,7 · 10⁻²; preizkus 1,7 · 0,01 = 0,017.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#primer4
besedilo: »$0{,}017\,\text{m} = 1{,}7 \cdot 10^{-2}\,\text{m}$. Preizkus: $1{,}7 \cdot 0{,}01 = 0{,}017$.« -/
theorem primer4 :
    (17 : ℝ) / 1000 = 17 / 10 * 10 ^ (-2 : ℤ) ∧ (17 : ℝ) / 10 * (1 / 100) = 17 / 1000 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (a zunaj meja): 25 · 10⁵ = 2,5 · 10⁶ in 0,5 · 10⁻⁵ = 5 · 10⁻⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#a-zunaj-meja
besedilo: »$25 \cdot 10^5$ ali $0{,}5 \cdot 10^{-5}$ imata pravo vrednost, a nista pravilno zapisana, ker $a$ ni med $1$ in $10$. Popravi: $2{,}5 \cdot 10^6$ in $5 \cdot 10^{-6}$.« -/
theorem a_zunaj_meja :
    (25 : ℝ) * 10 ^ (5 : ℤ) = 25 / 10 * 10 ^ (6 : ℤ) ∧ (5 : ℝ) / 10 * 10 ^ (-5 : ℤ) = 5 * 10 ^ (-6 : ℤ) := by
  norm_num

/-- Pogoste napake (primerjanje samo a): 9 > 1,2, a 9 · 10⁴ = 90 000 < 120 000 = 1,2 · 10⁵; splošno pri 1 ≤ a, b < 10 odloča
večji eksponent ne glede na a in b.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#samo-a
besedilo: »Eksponent pove velikost bolj kot $a$: $90\,000 < 120\,000$.« -/
theorem samo_a : (9 : ℝ) > 12 / 10 ∧ (9 : ℝ) * 10 ^ (4 : ℤ) = 90000 ∧ (12 : ℝ) / 10 * 10 ^ (5 : ℤ) = 120000 ∧
    (90000 : ℝ) < 120000 ∧ ∀ (a b : ℝ) (m n : ℤ), 1 ≤ a ∧ a < 10 → 1 ≤ b ∧ b < 10 → m < n → a * 10 ^ m < b * 10 ^ n :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, primerjava_eksponent⟩
/-- Predpostavke trditve `samo_a` se dajo izpolniti (9 · 10⁴ in 1,2 · 10⁵). -/
example := samo_a.2.2.2.2 9 (12 / 10) 4 5 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Kot zgodba: 1,2 · 10⁷ = 12 000 000 in 5 · 10⁻⁹ = 0,000000005.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#zgodba
besedilo: »Dobi $12\,000\,000$, dvanajst milijonov vzorcev.« -/
theorem zgodba : (12 : ℝ) / 10 * 10 ^ (7 : ℤ) = 12000000 ∧ (5 : ℝ) * 10 ^ (-9 : ℤ) = 5 / 1000000000 := by
  norm_num

/-- Korak za korakom (tabela): 6300 = 6,3 · 10³, 520 000 = 5,2 · 10⁵, 4,8 = 4,8 · 10⁰, 0,07 = 7 · 10⁻²,
0,000091 = 9,1 · 10⁻⁵.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#recept-tabela
besedilo: »| $6\,300$ | $3$ mesta levo | $6{,}3 \cdot 10^3$ | | $520\,000$ | $5$ mest levo | $5{,}2 \cdot 10^5$ | | $4{,}8$ | ni premika | $4{,}8 \cdot 10^0$ | | $0{,}07$ | $2$ mesti desno | $7 \cdot 10^{-2}$ | | $0{,}000091$ | $5$ mest desno | $9{,}1 \cdot 10^{-5}$ |« -/
theorem recept_tabela :
    (6300 : ℝ) = 63 / 10 * 10 ^ (3 : ℤ) ∧ (520000 : ℝ) = 52 / 10 * 10 ^ (5 : ℤ) ∧
      (48 : ℝ) / 10 = 48 / 10 * 10 ^ (0 : ℤ) ∧ (7 : ℝ) / 100 = 7 * 10 ^ (-2 : ℤ) ∧
      (91 : ℝ) / 1000000 = 91 / 10 * 10 ^ (-5 : ℤ) := by norm_num

/-- Korak za korakom: 10⁰ = 1; število x z 1 ≤ x < 10 ima v zapisu a · 10ⁿ eksponent n = 0 in a = x (vejice ne premikamo),
npr. 4,8 = 4,8 · 10⁰.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#brez-premika
besedilo: »Vrstica s $4{,}8$ pokaže, zakaj potrebujemo $10^0 = 1$: pri številu med $1$ in $10$ vejice ne premikamo.« -/
theorem brez_premika : (10 : ℝ) ^ (0 : ℤ) = 1 ∧ ∀ (x a : ℝ) (n : ℤ), 1 ≤ x ∧ x < 10 → 1 ≤ a ∧ a < 10 →
    (x = a * 10 ^ n ↔ a = x ∧ n = 0) := by
  refine ⟨zpow_zero _, fun x a n hx ha => ⟨fun h => ?_, ?_⟩⟩
  · exact enaka_zapisa a x n 0 ha hx (by rw [zpow_zero, mul_one]; exact h.symm)
  · rintro ⟨rfl, rfl⟩; simp
/-- Predpostavki trditve `brez_premika` se dasta izpolniti (4,8). -/
example := brez_premika.2 (48 / 10) (48 / 10) 0 (by norm_num) (by norm_num)

/-- Bolj natančno, obrazec: 4 500 000 ima na mestu 10⁶ števko 4, na mestu 10⁵ števko 5, drugod ničle, zato je
4 500 000 = 4 · 10⁶ + 5 · 10⁵.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#mestni-zapis
besedilo: »$$4\,500\,000 = 4 \cdot 10^6 + 5 \cdot 10^5$$« -/
theorem mestni_zapis : Nat.digits 10 4500000 = [0, 0, 0, 0, 0, 5, 4] ∧
    4500000 = 4 * 10 ^ 6 + 5 * 10 ^ 5 := by norm_num

/-- Bolj natančno: 10⁵ = 10⁶ : 10, zato je 5 · 10⁵ = 0,5 · 10⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#desetina
besedilo: »Ker je $10^5$ desetina od $10^6$, je $5 \cdot 10^5 = 0{,}5 \cdot 10^6$« -/
theorem desetina : (10 : ℝ) ^ (5 : ℤ) = 10 ^ (6 : ℤ) / 10 ∧ (5 : ℝ) * 10 ^ (5 : ℤ) = 5 / 10 * 10 ^ (6 : ℤ) := by
  norm_num

/-- Bolj natančno, obrazec: izpostavimo 10⁶: 4 · 10⁶ + 0,5 · 10⁶ = (4 + 0,5) · 10⁶ = 4,5 · 10⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#izpostavimo
besedilo: »$$4 \cdot 10^6 + 0{,}5 \cdot 10^6 = 4{,}5 \cdot 10^6$$« -/
theorem izpostavimo : (4 : ℝ) * 10 ^ (6 : ℤ) + 5 / 10 * 10 ^ (6 : ℤ) = (4 + 5 / 10) * 10 ^ (6 : ℤ) ∧
    (4 + 5 / 10 : ℝ) * 10 ^ (6 : ℤ) = 45 / 10 * 10 ^ (6 : ℤ) := by norm_num

/-- Bolj natančno: 4 500 000 = 4 · 10⁶ + 5 · 10⁵, 5 · 10⁵ = 0,5 · 10⁶, 4 · 10⁶ + 0,5 · 10⁶ = 4,5 · 10⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#mestne-vrednosti
besedilo: »4\,500\,000 = 4 \cdot 10^6 + 5 \cdot 10^5$$ Ker je $10^5$ desetina od $10^6$, je $5 \cdot 10^5 = 0{,}5 \cdot 10^6$. Izpostavimo $10^6$: $$4 \cdot 10^6 + 0{,}5 \cdot 10^6 = 4{,}5 \cdot 10^6« -/
theorem mestne_vrednosti :
    (4500000 : ℝ) = 4 * 10 ^ (6 : ℤ) + 5 * 10 ^ (5 : ℤ) ∧ (5 : ℝ) * 10 ^ (5 : ℤ) = 5 / 10 * 10 ^ (6 : ℤ) ∧
      (4 : ℝ) * 10 ^ (6 : ℤ) + 5 / 10 * 10 ^ (6 : ℤ) = 45 / 10 * 10 ^ (6 : ℤ) := by norm_num

/-- Bolj natančno: 0,0032 = 3 · 10⁻³ + 2 · 10⁻⁴ = 3,2 · 10⁻³ (10⁻⁴ je desetina od 10⁻³).
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#mestne-vrednosti-majhno
besedilo: »$0{,}0032 = 3 \cdot 10^{-3} + 2 \cdot 10^{-4}$, in ker je $10^{-4}$ desetina od $10^{-3}$, je to $3{,}2 \cdot 10^{-3}$« -/
theorem mestne_vrednosti_majhno :
    (32 : ℝ) / 10000 = 3 * 10 ^ (-3 : ℤ) + 2 * 10 ^ (-4 : ℤ) ∧ (10 : ℝ) ^ (-4 : ℤ) = 10 ^ (-3 : ℤ) / 10 ∧
      (3 : ℝ) * 10 ^ (-3 : ℤ) + 2 * 10 ^ (-4 : ℤ) = 32 / 10 * 10 ^ (-3 : ℤ) := by norm_num

/-- Bolj natančno: premik vejice za eno mesto pomnoži z 10, eksponent pa to popravi za 1:
a · 10ⁿ = (a/10) · 10ⁿ⁺¹ = (10a) · 10ⁿ⁻¹.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#premik-vejice
besedilo: »Vsak premik vejice za eno mesto število pomnoži ali deli z $10$, eksponent pa to popravi za $1$.« -/
theorem premik_vejice (a : ℝ) (n : ℤ) : a * 10 ^ n = a / 10 * 10 ^ (n + 1) ∧ a * 10 ^ n = 10 * a * 10 ^ (n - 1) := by
  constructor
  · rw [zpow_add_one₀ (by norm_num)]; ring
  · rw [zpow_sub_one₀ (by norm_num)]; field_simp

/-! ## Preveri se -/

/-- Preveri se 1: 4,8 · 10⁴ = 4,8 · 10 000 = 48 000; 10⁴ = 10 · 10 · 10 · 10; 48 000 ima 3 ničle in 5 števk.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz1
besedilo: »$4{,}8 \cdot 10^4 = 4{,}8 \cdot 10\,000 = 48\,000$« -/
theorem kviz1 :
    (48 : ℝ) / 10 * 10 ^ (4 : ℤ) = 48 / 10 * 10000 ∧ (48 : ℝ) / 10 * 10000 = 48000 ∧
      (10 : ℝ) ^ (4 : ℤ) = 10 * 10 * 10 * 10 ∧ (Nat.digits 10 48000).count 0 = 3 ∧
      (Nat.digits 10 48000).length = 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 2: 8 · 10⁻³ < 1,5 · 10⁻² < 3 · 10⁻² (0,008 < 0,015 < 0,03).
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz2
besedilo: »V običajnem zapisu: $0{,}008 < 0{,}015 < 0{,}03$.« -/
theorem kviz2 :
    (8 : ℝ) * 10 ^ (-3 : ℤ) < 15 / 10 * 10 ^ (-2 : ℤ) ∧ (15 : ℝ) / 10 * 10 ^ (-2 : ℤ) < 3 * 10 ^ (-2 : ℤ) ∧
      (8 : ℝ) * 10 ^ (-3 : ℤ) = 8 / 1000 ∧ (15 : ℝ) / 10 * 10 ^ (-2 : ℤ) = 15 / 1000 ∧
      (3 : ℝ) * 10 ^ (-2 : ℤ) = 3 / 100 := by norm_num

/-- Preveri se 2, prvi napačni odgovor: 10⁻³ = 0,001 < 0,01 = 10⁻², zato 3 · 10⁻² < 8 · 10⁻³ ne velja, čeprav je 3 < 8.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz2-samo-a
besedilo: »Velja obratno: $10^{-3} = 0{,}001 < 0{,}01$.« -/
theorem kviz2_samo_a : (10 : ℝ) ^ (-3 : ℤ) = 1 / 1000 ∧ (1 : ℝ) / 1000 < 1 / 100 ∧ (10 : ℝ) ^ (-2 : ℤ) = 1 / 100 ∧
    ¬ (3 : ℝ) * 10 ^ (-2 : ℤ) < 8 * 10 ^ (-3 : ℤ) := by norm_num

/-- Preveri se 2, drugi napačni odgovor: pri enakem eksponentu odloča a: a · 10ⁿ < b · 10ⁿ natanko tedaj, ko je a < b; ker je
1,5 < 3, je 1,5 · 10⁻² < 3 · 10⁻², obratno pa ne.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz2-enak-eksponent
besedilo: »pri enakem eksponentu odloča $a$: $1{,}5 < 3$.« -/
theorem kviz2_enak_eksponent : (∀ (a b : ℝ) (n : ℤ), a * 10 ^ n < b * 10 ^ n ↔ a < b) ∧ (15 : ℝ) / 10 < 3 ∧
    ¬ (3 : ℝ) * 10 ^ (-2 : ℤ) < 15 / 10 * 10 ^ (-2 : ℤ) :=
  ⟨fun a b n => mul_lt_mul_iff_left₀ (zpow_pos (by norm_num) n), by norm_num, by norm_num⟩

/-- Preveri se 3: 2 · 10⁻⁴ = (2 · 10⁻³)/10 = 0,0002 > 0 (desetkrat manjše, ne negativno); 2 · 10⁻³ = 0,002.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz3
besedilo: »$2 \cdot 10^{-3} = 0{,}002$; $2 \cdot 10^{-4} = 0{,}0002$.« -/
theorem kviz3 :
    (2 : ℝ) * 10 ^ (-4 : ℤ) = 2 * 10 ^ (-3 : ℤ) / 10 ∧ (2 : ℝ) * 10 ^ (-3 : ℤ) = 2 / 1000 ∧
      (2 : ℝ) * 10 ^ (-4 : ℤ) = 2 / 10000 ∧ (0 : ℝ) < 2 * 10 ^ (-4 : ℤ) := by norm_num

/-- Preveri se 3, napačni odgovor »postane negativno«: a · 10ⁿ je pri a > 0 pozitivno za vsak cel n; 2 · 10⁻⁴ = 0,0002 > 0.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz3-negativno
besedilo: »Negativen eksponent ne da negativnega števila. $2 \cdot 10^{-4} = 0{,}0002$ je pozitivno.« -/
theorem kviz3_negativno : (∀ (a : ℝ) (n : ℤ), 0 < a → 0 < a * 10 ^ n) ∧ (2 : ℝ) * 10 ^ (-4 : ℤ) = 2 / 10000 ∧
    (0 : ℝ) < 2 / 10000 := ⟨fun _ n h => mul_pos h (zpow_pos (by norm_num) n), by norm_num, by norm_num⟩
/-- Predpostavka trditve `kviz3_negativno` se da izpolniti (2 · 10⁻⁴). -/
example := kviz3_negativno.1 2 (-4) (by norm_num)

/-- Preveri se 4: 0,000005 = 5 · 10⁻⁶; ni 5 · 10⁻⁵ in ni 5 · 10⁶ = 5 000 000; 0,5 · 10⁻⁵ ima pravo vrednost.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz4
besedilo: »Vejico premaknemo za $6$ mest v desno, da stoji za petico: $0{,}000005 = 5 \cdot 10^{-6}$.« -/
theorem kviz4 :
    (5 : ℝ) / 1000000 = 5 * 10 ^ (-6 : ℤ) ∧ (5 : ℝ) / 1000000 ≠ 5 * 10 ^ (-5 : ℤ) ∧
      (5 : ℝ) * 10 ^ (6 : ℤ) = 5000000 ∧ (5 : ℝ) / 10 * 10 ^ (-5 : ℤ) = 5 / 1000000 := by norm_num

/-- Preveri se 4, napačni odgovor 0,5 · 10⁻⁵: vrednost je 0,000005, a 0,5 ni med 1 in 10; pravi zapis je 5 · 10⁻⁶.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz4-a-premajhen
besedilo: »Vrednost je prava, a $a = 0{,}5$ ni med $1$ in $10$.« -/
theorem kviz4_a_premajhen : (5 : ℝ) / 10 * 10 ^ (-5 : ℤ) = 5 / 1000000 ∧ ¬ (1 ≤ (5 : ℝ) / 10 ∧ (5 : ℝ) / 10 < 10) ∧
    (5 : ℝ) / 10 * 10 ^ (-5 : ℤ) = 5 * 10 ^ (-6 : ℤ) := by norm_num

/-- Preveri se 5: 4 · 10⁴ · 5 · 10¹ = 20 · 10⁵ = 2 · 10⁶ = 2 000 000 (4 · 5 = 20, 10⁴ · 10¹ = 10⁵); ni 9 · 10⁵ in
ni 2 · 10⁵.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz5
besedilo: »$4 \cdot 5 = 20$ in $10^4 \cdot 10^1 = 10^5$, torej $20 \cdot 10^5 = 2 \cdot 10^6 = 2\,000\,000$« -/
theorem kviz5 :
    (4 : ℝ) * 10 ^ (4 : ℤ) * (5 * 10 ^ (1 : ℤ)) = 20 * 10 ^ (5 : ℤ) ∧ (20 : ℝ) * 10 ^ (5 : ℤ) = 2 * 10 ^ (6 : ℤ) ∧
      (2 : ℝ) * 10 ^ (6 : ℤ) = 2000000 ∧ (2 : ℝ) * 10 ^ (6 : ℤ) ≠ 9 * 10 ^ (5 : ℤ) ∧
      (2 : ℝ) * 10 ^ (6 : ℤ) ≠ 2 * 10 ^ (5 : ℤ) := by norm_num

/-- Preveri se 5, napačni odgovor 9 · 10⁵: 9 = 4 + 5 je vsota; produkt je 4 · 5 = 20 in izkupiček ni 9 · 10⁵.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz5-vsota
besedilo: »Števili $4$ in $5$ si seštel. Pri množenju ju zmnožiš: $4 \cdot 5 = 20$.« -/
theorem kviz5_vsota : (4 : ℝ) + 5 = 9 ∧ (4 : ℝ) * 5 = 20 ∧
    (4 : ℝ) * 10 ^ (4 : ℤ) * (5 * 10 ^ (1 : ℤ)) = 4 * 5 * 10 ^ (5 : ℤ) ∧
    (4 : ℝ) * 10 ^ (4 : ℤ) * (5 * 10 ^ (1 : ℤ)) ≠ 9 * 10 ^ (5 : ℤ) := by norm_num

/-- Preveri se 5, napačni odgovor 2 · 10⁵: 20 = 2 · 10¹, zato je 20 · 10⁵ = 2 · 10⁵⁺¹ in ne 2 · 10⁵.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz5-eksponent
besedilo: »$20 = 2 \cdot 10^1$, zato eksponent zraste za $1$.« -/
theorem kviz5_eksponent : (20 : ℝ) = 2 * 10 ^ (1 : ℤ) ∧ (∀ n : ℤ, (20 : ℝ) * 10 ^ n = 2 * 10 ^ (n + 1)) ∧
    (20 : ℝ) * 10 ^ (5 : ℤ) ≠ 2 * 10 ^ (5 : ℤ) := by
  refine ⟨by norm_num, fun n => ?_, by norm_num⟩
  rw [zpow_add_one₀ (by norm_num)]; ring

/-- Preveri se 5, napačni odgovor 20 · 10⁵: vrednost izkupička je prava, a 20 ni manjši od 10; 20 = 2 · 10.
trditev: MAT-OS-8/zapis-z-desetiskimi-potencami#kviz5-a-prevelik
besedilo: »Vrednost je prava, a $a = 20$ ni manjši od $10$. Zapiši $20 = 2 \cdot 10$.« -/
theorem kviz5_a_prevelik : (4 : ℝ) * 10 ^ (4 : ℤ) * (5 * 10 ^ (1 : ℤ)) = 20 * 10 ^ (5 : ℤ) ∧ ¬ (20 : ℝ) < 10 ∧
    (20 : ℝ) = 2 * 10 := by norm_num

end Evklid.Lekcije.MAT_OS_8.ZapisZDesetiskimiPotencami
