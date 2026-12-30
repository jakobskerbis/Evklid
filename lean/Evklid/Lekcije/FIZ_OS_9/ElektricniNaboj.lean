/-
vir: content/lessons/FIZ-OS-9/elektricni-naboj.md
sha256: d75cd05353f709f38a1ab63d19971367061eaf3ccc7b1765538390cd1b7bb15d
Model: telo ima p protonov in n elektronov (naravni števili), elektrina je `q p n` = (p − n)·e₀, e₀ = 1,6·10⁻¹⁹ As (vrednost lekcije). Drgnjenje je prehod k elektronov z enega
telesa na drugo, protoni ostanejo. Sila med nabojema je po Coulombovem zakonu `F k e₁ e₂ r` = k·e₁·e₂/r² s k > 0, r > 0; pozitivna pomeni odboj, negativna
privlak (predznak je dogovor modela, velikost je |F|). Influenca: nevtralno telo ima na bližnji strani (razdalja r) naboj a, na oddaljeni (razdalja R > r)
naboj −a, a je nabojem telesa raznoimenski. Količine so realna števila v osnovnih enotah SI.
Ni v Leanu: zgradba atoma, da se premikajo le elektroni (predpostavka modela), kdo pri drgnjenju elektrone prejme (tabela, triboelektrična vrsta), Coulombov zakon kot
izkustveno dejstvo in vrednost k, zakaj se naboj v snovi premakne, prevodniki, izolatorji, ozemljitev, elektroskop, uhajanje naboja, poskusi, risba, zgodbe, simulacija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.ElektricniNaboj

/-- Osnovni naboj v As. -/
noncomputable def e₀ : ℝ := 1.6 * 10 ^ (-19 : ℤ)
/-- Elektrina telesa s p protoni in n elektroni. -/
noncomputable def q (p n : ℕ) : ℝ := ((p : ℝ) - n) * e₀
/-- Coulombova sila s predznakom: pozitivna je odbojna, negativna privlačna. -/
noncomputable def F (k e₁ e₂ r : ℝ) : ℝ := k * (e₁ * e₂ / r ^ 2)

/-- pomozno -/
theorem e₀_poz : 0 < e₀ := by unfold e₀; positivity

/-- Predznak elektrine določa razlika med protoni in elektroni.
pomozno -/
theorem predznak (p n : ℕ) : (q p n = 0 ↔ p = n) ∧ (q p n < 0 ↔ p < n) ∧ (0 < q p n ↔ n < p) := by
  have h := e₀_poz
  unfold q
  refine ⟨?_, ?_, ?_⟩
  · rw [mul_eq_zero, or_iff_left h.ne', sub_eq_zero]; exact Nat.cast_inj
  · rw [mul_neg_iff]; simp [h, h.not_gt]
  · rw [mul_pos_iff_of_pos_right h, sub_pos]; exact Nat.cast_lt

/-- Prej nevtralno telo (p = n) po prejemu oziroma oddaji N elektronov.
pomozno -/
theorem prenos (p N : ℕ) : q p (p + N) = -(N * e₀) ∧ (N ≤ p → q p (p - N) = N * e₀) := by
  unfold q
  refine ⟨by push_cast; ring, fun h => ?_⟩
  rw [Nat.cast_sub h]; ring

/-- pomozno -/
theorem sila_predznak {k r : ℝ} (hk : 0 < k) (hr : 0 < r) (a b : ℝ) : (0 < F k a b r ↔ 0 < a * b) ∧ (F k a b r < 0 ↔ a * b < 0) := by
  have h : F k a b r = k / r ^ 2 * (a * b) := by unfold F; ring
  have h0 : 0 < k / r ^ 2 := by positivity
  rw [h]
  refine ⟨mul_pos_iff_of_pos_left h0, ?_⟩
  rw [mul_neg_iff]; simp [h0, h0.not_gt]

/-- Influenca: vsota privlaka na bližnjo in odboja na oddaljeno stran je privlak.
pomozno -/
theorem influenca {k e a r R : ℝ} (hk : 0 < k) (hr : 0 < r) (hR : r < R) (h : e * a < 0) :
    F k e a r < 0 ∧ 0 < F k e (-a) R ∧ |F k e (-a) R| < |F k e a r| ∧ F k e a r + F k e (-a) R < 0 := by
  have hR0 : 0 < R := hr.trans hR
  have h1 := (sila_predznak hk hr e a).2.2 h
  have h2 := (sila_predznak hk hR0 e (-a)).1.2 (by linarith)
  have e1 : F k e a r = -(k * -(e * a) / r ^ 2) := by unfold F; ring
  have e2 : F k e (-a) R = k * -(e * a) / R ^ 2 := by unfold F; ring
  have h3 : k * -(e * a) / R ^ 2 < k * -(e * a) / r ^ 2 :=
    div_lt_div_of_pos_left (mul_pos hk (by linarith)) (by positivity) (pow_lt_pow_left₀ hR hr.le (by norm_num))
  refine ⟨h1, h2, ?_, by rw [e1, e2]; linarith⟩
  rw [abs_of_pos h2, abs_of_neg h1, e1, e2]; linarith

/-! ## Razlaga -/

/-- 1. Enako protonov in elektronov: elektrina 0.
trditev: FIZ-OS-9/elektricni-naboj#nevtralen
besedilo: »Atom ima enako protonov kot elektronov, zato je navzven **nevtralen**: pozitivni in negativni naboji se izničijo.« -/
theorem nevtralen (p n : ℕ) (h : p = n) : q p n = 0 ∧ (p : ℝ) * e₀ + n * (-e₀) = 0 := by
  subst h; unfold q; constructor <;> ring

example := nevtralen 6 6 rfl

/-- 2. Prej nevtralno telo, ki prejme N > 0 elektronov.
trditev: FIZ-OS-9/elektricni-naboj#prejelo
besedilo: »Telo, ki je elektrone **prejelo**, ima presežek elektronov: je **negativno** nabito.« -/
theorem prejelo (p N : ℕ) (hN : 0 < N) : p < p + N ∧ q p (p + N) < 0 := ⟨by omega, (predznak _ _).2.1.2 (by omega)⟩

example := prejelo 50 3 (by norm_num)

/-- 2. Prej nevtralno telo, ki odda N > 0 elektronov (N ≤ p).
trditev: FIZ-OS-9/elektricni-naboj#oddalo
besedilo: »Telo, ki je elektrone **oddalo**, ima primanjkljaj elektronov: je **pozitivno** nabito.« -/
theorem oddalo (p N : ℕ) (hN : 0 < N) (hp : N ≤ p) : p - N < p ∧ 0 < q p (p - N) := ⟨by omega, (predznak _ _).2.2.2 (by omega)⟩

example := oddalo 50 3 (by norm_num) (by norm_num)

/-- 2. Prehod N elektronov s prvega na drugo telo ne spremeni skupne elektrine; prej nevtralni telesi sta nato nasprotno in enako močno nabiti.
trditev: FIZ-OS-9/elektricni-naboj#nasprotno-enako
besedilo: »Naboj se pri drgnjenju ne ustvari, ampak se le **prerazporedi**. Kolikor elektronov eno telo izgubi, toliko jih drugo dobi. Zato sta telesi po drgnjenju nabiti **nasprotno in enako močno**.« -/
theorem nasprotno_enako (p₁ p₂ N : ℕ) (h : N ≤ p₁) : q p₁ (p₁ - N) + q p₂ (p₂ + N) = q p₁ p₁ + q p₂ p₂ ∧
    q p₂ (p₂ + N) = -q p₁ (p₁ - N) ∧ |q p₂ (p₂ + N)| = |q p₁ (p₁ - N)| := by
  have a := (prenos p₁ N).2 h
  have b := (prenos p₂ N).1
  have z := fun p => (predznak p p).1.2 rfl
  have e : q p₂ (p₂ + N) = -q p₁ (p₁ - N) := by rw [a, b]
  exact ⟨by rw [z, z, e]; ring, e, by rw [e, abs_neg]⟩

example := nasprotno_enako 60 50 7 (by norm_num)

/-- 3. Elektrina je celo število osnovnih nabojev; velikost pri N prejetih ali oddanih elektronih je N·e₀.
trditev: FIZ-OS-9/elektricni-naboj#celo-stevilo
besedilo: »Naboj telesa je vedno celo število osnovnih nabojev.« -/
theorem celo_stevilo (p n N : ℕ) : (∃ z : ℤ, q p n = z * e₀) ∧ |q p (p + N)| = N * e₀ ∧ (N ≤ p → |q p (p - N)| = N * e₀) := by
  have h : 0 ≤ (N : ℝ) * e₀ := mul_nonneg (Nat.cast_nonneg _) e₀_poz.le
  refine ⟨⟨(p : ℤ) - n, by unfold q; push_cast; ring⟩, by rw [(prenos p N).1, abs_neg, abs_of_nonneg h], fun hp => ?_⟩
  rw [(prenos p N).2 hp, abs_of_nonneg h]

example := (celo_stevilo 50 53 3).2.2 (by norm_num)

/-- 3. Obrazec: velikost elektrine e prej nevtralnega telesa po prejemu ali oddaji N elektronov.
trditev: FIZ-OS-9/elektricni-naboj#elektrina
besedilo: »$$e = N \cdot e_0$$« -/
theorem elektrina (p n N : ℕ) (e : ℝ) (h : n = p + N ∨ p = n + N) (he : e = |q p n|) : e = N * e₀ := by
  have h0 : 0 ≤ (N : ℝ) * e₀ := mul_nonneg (Nat.cast_nonneg _) e₀_poz.le
  rcases h with rfl | rfl
  · rw [he, (celo_stevilo p p N).2.1]
  · rw [he, q, show ((n + N : ℕ) : ℝ) - n = N by push_cast; ring, abs_of_nonneg h0]

example := elektrina 50 53 3 _ (Or.inl rfl) rfl

/-- 3. Za 1 As je potrebnih 1/e₀ elektronov, to je več kot 6·10⁹·10⁹.
trditev: FIZ-OS-9/elektricni-naboj#ena-as
besedilo: »Za $1\,\mathrm{As}$ bi moral premakniti več kot šest milijard milijard elektronov.« -/
theorem ena_as (N : ℕ) (h : (N : ℝ) * e₀ = 1) : (N : ℝ) = 1 / e₀ ∧ (6 : ℝ) * 10 ^ 9 * 10 ^ 9 < N := by
  have a : (N : ℝ) = 1 / e₀ := by rw [eq_div_iff e₀_poz.ne', h]
  exact ⟨a, by rw [a]; unfold e₀; norm_num⟩

example := ena_as 6250000000000000000 (by unfold e₀; norm_num)

/-- 3. Polovice osnovnega naboja nima nobeno telo.
trditev: FIZ-OS-9/elektricni-naboj#pol-naboja
besedilo: »Ne, elektrona ne moreš razdeliti.« -/
theorem pol_naboja (p n : ℕ) : q p n ≠ 0.5 * e₀ := by
  intro h
  have a : (p : ℝ) - n = 0.5 := mul_right_cancel₀ e₀_poz.ne' h
  have b : 2 * (p : ℝ) = 2 * n + 1 := by linarith
  have c : 2 * p = 2 * n + 1 := by exact_mod_cast b
  omega

/-- 4. Istoimenska naboja: odboj (F > 0); pri nabojih, ki nista 0, velja tudi obratno.
trditev: FIZ-OS-9/elektricni-naboj#istoimenska
besedilo: »**Istoimenska** naboja ($+$ in $+$ ali $-$ in $-$) se **odbijata**.« -/
theorem istoimenska (k a b r : ℝ) (hk : 0 < k) (hr : 0 < r) : ((0 < a ∧ 0 < b) ∨ (a < 0 ∧ b < 0)) ↔ 0 < F k a b r := by
  rw [(sila_predznak hk hr a b).1, mul_pos_iff]

example := istoimenska 1 1 2 1 (by norm_num) (by norm_num)

/-- 4. Raznoimenska naboja: privlak (F < 0).
trditev: FIZ-OS-9/elektricni-naboj#raznoimenska
besedilo: »**Raznoimenska** naboja ($+$ in $-$) se **privlačita**.« -/
theorem raznoimenska (k a b r : ℝ) (hk : 0 < k) (hr : 0 < r) : ((0 < a ∧ b < 0) ∨ (a < 0 ∧ 0 < b)) ↔ F k a b r < 0 := by
  rw [(sila_predznak hk hr a b).2, mul_neg_iff]

example := raznoimenska 1 1 (-2) 1 (by norm_num) (by norm_num)

/-- 4. Večja naboja ali manjša razdalja (velikosti a, b > 0) pomenita večjo silo.
trditev: FIZ-OS-9/elektricni-naboj#vecja-sila
besedilo: »Sila je večja, če sta naboja večja, in hitro slabi, ko se telesi oddaljujeta.« -/
theorem vecja_sila (k a b a' b' r R : ℝ) (hk : 0 < k) (ha : 0 < a) (hb : 0 < b) (ha' : a < a') (hb' : b < b') (hr : 0 < r) (hR : r < R) :
    F k a b r < F k a' b' r ∧ F k a b R < F k a b r := by
  unfold F
  constructor
  · exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right (mul_lt_mul'' ha' hb' ha.le hb.le) (by positivity)) hk
  · exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_left (by positivity) (by positivity) (pow_lt_pow_left₀ hR hr.le (by norm_num))) hk

example := vecja_sila 1 1 1 2 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Premisli: balona, ki sta prejela N in M elektronov.
trditev: FIZ-OS-9/elektricni-naboj#balona
besedilo: »Razmaknila se bosta. Oba sta prejela elektrone, zato sta oba negativna. Istoimenska naboja se odbijata.« -/
theorem balona (k r : ℝ) (p s N M : ℕ) (hk : 0 < k) (hr : 0 < r) (hN : 0 < N) (hM : 0 < M) :
    q p (p + N) < 0 ∧ q s (s + M) < 0 ∧ 0 < F k (q p (p + N)) (q s (s + M)) r := by
  have a := (prejelo p N hN).2
  have b := (prejelo s M hM).2
  exact ⟨a, b, (istoimenska k _ _ r hk hr).1 (Or.inr ⟨a, b⟩)⟩

example := balona 1 1 50 60 3 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 5. Influenca: bližnja stran (razdalja r) z nabojem a raznoimenskim naboju e, oddaljena (R > r) z −a; skupna sila je privlačna.
trditev: FIZ-OS-9/elektricni-naboj#influenca
besedilo: »Bližnja stran je bliže, zato je privlak nanjo močnejši od odboja na oddaljeno stran. Nevtralno telo je zato vedno **privlačeno**, nikoli odbijano.« -/
theorem influenca_privlak (k e a r R : ℝ) (hk : 0 < k) (hr : 0 < r) (hR : r < R) (h : e * a < 0) :
    |F k e (-a) R| < |F k e a r| ∧ F k e a r + F k e (-a) R < 0 := (influenca hk hr hR h).2.2

example := influenca_privlak 1 (-2) 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1: prej nevtralen zaslon (p protonov) odda 2·10¹⁰ elektronov.
trditev: FIZ-OS-9/elektricni-naboj#zaslon-velikost
besedilo: »Velikost: $e = 2 \cdot 10^{10} \cdot 1{,}6 \cdot 10^{-19}\,\mathrm{As} = 3{,}2 \cdot 10^{-9}\,\mathrm{As}$, ker vsak elektron odnese en osnovni naboj.« -/
theorem zaslon_velikost (p : ℕ) (hp : 2 * 10 ^ 10 ≤ p) : |q p (p - 2 * 10 ^ 10)| = 2 * 10 ^ 10 * (1.6 * 10 ^ (-19 : ℤ)) ∧
    (2 : ℝ) * 10 ^ 10 * (1.6 * 10 ^ (-19 : ℤ)) = 3.2 * 10 ^ (-9 : ℤ) := by
  refine ⟨?_, by norm_num⟩
  rw [(celo_stevilo p p _).2.2 hp]; unfold e₀; push_cast; ring

example := zaslon_velikost (10 ^ 11) (by norm_num)

/-- Primer 1: predznak.
trditev: FIZ-OS-9/elektricni-naboj#zaslon-predznak
besedilo: »Predznak: zaslon je elektrone oddal, zato mu jih manjka in je pozitiven.« -/
theorem zaslon_predznak (p : ℕ) (hp : 2 * 10 ^ 10 ≤ p) : p - 2 * 10 ^ 10 < p ∧ 0 < q p (p - 2 * 10 ^ 10) := oddalo p _ (by norm_num) hp

example := zaslon_predznak (10 ^ 11) (by norm_num)

/-- Primer 1, odgovor.
trditev: FIZ-OS-9/elektricni-naboj#zaslon-odgovor
besedilo: »Odgovor: elektrina zaslona je $+3{,}2 \cdot 10^{-9}\,\mathrm{As}$.« -/
theorem zaslon_odgovor (p : ℕ) (hp : 2 * 10 ^ 10 ≤ p) : q p (p - 2 * 10 ^ 10) = 3.2 * 10 ^ (-9 : ℤ) := by
  rw [(prenos p _).2 hp]; unfold e₀; push_cast; norm_num

example := zaslon_odgovor (10 ^ 11) (by norm_num)

/-- Primer 2: B privlači C, C je negativen; oba sta nabita (sila po Coulombovem zakonu).
trditev: FIZ-OS-9/elektricni-naboj#ovitek-b
besedilo: »B privlači C. Ker sta oba nabita, imata različna predznaka, zato je B pozitiven.« -/
theorem ovitek_b (k r B C : ℝ) (hk : 0 < k) (hr : 0 < r) (hC : C < 0) (h : F k B C r < 0) : 0 < B := by
  rcases (raznoimenska k B C r hk hr).2 h with a | a
  · exact a.1
  · linarith [a.2]

example := ovitek_b 1 1 1 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num [F])

/-- Primer 2: A odbija pozitivni B.
trditev: FIZ-OS-9/elektricni-naboj#ovitek-a
besedilo: »A odbija B, zato ima enak predznak kot B: A je pozitiven.« -/
theorem ovitek_a (k r A B : ℝ) (hk : 0 < k) (hr : 0 < r) (hB : 0 < B) (h : 0 < F k A B r) : 0 < A := by
  rcases (istoimenska k A B r hk hr).2 h with a | a
  · exact a.1
  · linarith [a.2]

example := ovitek_a 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [F])

/-- Primer 2, odgovor: natanko ta predznaka ustrezata pogojem.
trditev: FIZ-OS-9/elektricni-naboj#ovitka
besedilo: »Odgovor: A in B sta pozitivna.« -/
theorem ovitka (k r s A B C : ℝ) (hk : 0 < k) (hr : 0 < r) (hs : 0 < s) (hC : C < 0) : (0 < F k A B r ∧ F k B C s < 0) ↔ (0 < A ∧ 0 < B) := by
  constructor
  · rintro ⟨h₁, h₂⟩
    have hB := ovitek_b k s B C hk hs hC h₂
    exact ⟨ovitek_a k r A B hk hr hB h₁, hB⟩
  · rintro ⟨hA, hB⟩
    exact ⟨(istoimenska k A B r hk hr).1 (Or.inl ⟨hA, hB⟩), (raznoimenska k B C s hk hs).1 (Or.inl ⟨hB, hC⟩)⟩

example := ovitka 1 1 1 1 1 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, opomba: nabito telo C ≠ 0 privlači nevtralno telo z nabojema a in −a na bližnji in oddaljeni strani (a raznoimenski C).
trditev: FIZ-OS-9/elektricni-naboj#ovitek-nevtralen
besedilo: »nabito telo privlači tudi nevtralna telesa.« -/
theorem ovitek_nevtralen (k r R C : ℝ) (hk : 0 < k) (hr : 0 < r) (hR : r < R) (hC : C ≠ 0) (s : ℝ) (hs : 0 < s) :
    s * -C + -(s * -C) = 0 ∧ F k C (s * -C) r + F k C (-(s * -C)) R < 0 := by
  refine ⟨by ring, (influenca hk hr hR ?_).2.2.2⟩
  have : 0 < s * (C * C) := mul_pos hs (mul_self_pos.2 hC)
  linarith

example := ovitek_nevtralen 1 1 2 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) 0.1 (by norm_num)

/-- Primer 3: število elektronov iz velikosti elektrine; zaslon (p₁) in krpa (p₂) sta bila nevtralna, preide N elektronov.
trditev: FIZ-OS-9/elektricni-naboj#krpa-obrazec
besedilo: »$N = \dfrac{e}{e_0}$; naboj se ohranja: zaslon ima nasprotno enak naboj kot krpa.« -/
theorem krpa_obrazec (p₁ p₂ N : ℕ) (e : ℝ) (h : N ≤ p₁) (he : e = |q p₂ (p₂ + N)|) : N = e / e₀ ∧ q p₁ (p₁ - N) = -q p₂ (p₂ + N) := by
  refine ⟨?_, by rw [(nasprotno_enako p₁ p₂ N h).2.1, neg_neg]⟩
  rw [he, (celo_stevilo p₂ p₂ N).2.1, mul_div_cancel_right₀ _ e₀_poz.ne']

example := krpa_obrazec 60 50 7 _ (by norm_num) rfl

/-- Primer 3: telo z negativno elektrino ima več elektronov kot protonov; velikost elektrine krpe.
trditev: FIZ-OS-9/elektricni-naboj#krpa-negativna
besedilo: »Krpa je negativna, torej je elektrone prejela. Za štetje vzamemo le velikost: $e = 4{,}8 \cdot 10^{-9}\,\mathrm{As}$.« -/
theorem krpa_negativna (p n : ℕ) (h : q p n = -(4.8 * 10 ^ (-9 : ℤ))) : p < n ∧ |q p n| = 4.8 * 10 ^ (-9 : ℤ) := by
  refine ⟨(predznak p n).2.1.1 (by rw [h]; norm_num), by rw [h, abs_neg]; exact abs_of_pos (by norm_num)⟩

example := krpa_negativna 0 (3 * 10 ^ 10) (by unfold q e₀; norm_num)

/-- Primer 3: prej nevtralna krpa prejme N elektronov in ima −4,8·10⁻⁹ As.
trditev: FIZ-OS-9/elektricni-naboj#krpa-elektroni
besedilo: »$N = \dfrac{4{,}8 \cdot 10^{-9}\,\mathrm{As}}{1{,}6 \cdot 10^{-19}\,\mathrm{As}} = 3 \cdot 10^{10}$, saj vsak elektron prinese en osnovni naboj.« -/
theorem krpa_elektroni (p N : ℕ) (h : q p (p + N) = -(4.8 * 10 ^ (-9 : ℤ))) : (N : ℝ) = 4.8 * 10 ^ (-9 : ℤ) / (1.6 * 10 ^ (-19 : ℤ)) ∧
    (4.8 : ℝ) * 10 ^ (-9 : ℤ) / (1.6 * 10 ^ (-19 : ℤ)) = 3 * 10 ^ 10 := by
  refine ⟨?_, by norm_num⟩
  rw [(prenos p N).1] at h
  rw [eq_div_iff (by norm_num)]; unfold e₀ at h; linarith

example := krpa_elektroni 0 (3 * 10 ^ 10) (by unfold q e₀; norm_num)

/-- Primer 3: zaslon izgubi toliko elektronov, kot jih krpa dobi (skupno število je enako).
trditev: FIZ-OS-9/elektricni-naboj#zaslon-izgubi
besedilo: »Te elektrone je izgubil zaslon. Kolikor jih krpa dobi, toliko jih zaslon izgubi, zato je zaslon pozitiven.« -/
theorem zaslon_izgubi (p₁ p₂ N : ℕ) (hN : 0 < N) (h : N ≤ p₁) : (p₁ - N) + (p₂ + N) = p₁ + p₂ ∧ 0 < q p₁ (p₁ - N) :=
  ⟨by omega, (oddalo p₁ N hN h).2⟩

example := zaslon_izgubi 60 50 7 (by norm_num) (by norm_num)

/-- Primer 3, odgovor.
trditev: FIZ-OS-9/elektricni-naboj#krpa-odgovor
besedilo: »Odgovor: preskočilo je $3 \cdot 10^{10}$ elektronov, zaslon ima elektrino $+4{,}8 \cdot 10^{-9}\,\mathrm{As}$.« -/
theorem krpa_odgovor (p₁ p₂ N : ℕ) (hp : N ≤ p₁) (h : q p₂ (p₂ + N) = -(4.8 * 10 ^ (-9 : ℤ))) : N = 3 * 10 ^ 10 ∧ q p₁ (p₁ - N) = 4.8 * 10 ^ (-9 : ℤ) := by
  have a := krpa_elektroni p₂ N h
  refine ⟨by exact_mod_cast a.1.trans a.2, ?_⟩
  rw [(krpa_obrazec p₁ p₂ N _ hp rfl).2, h, neg_neg]

example := krpa_odgovor (10 ^ 11) 0 (3 * 10 ^ 10) (by norm_num) (by unfold q e₀; norm_num)

/-- Primer 4: predznaka balonov.
trditev: FIZ-OS-9/elektricni-naboj#balona-negativna
besedilo: »Oba balona sta elektrone prejela, zato sta oba negativna.« -/
theorem balona_negativna (p s : ℕ) : q p (p + 2 * 10 ^ 11) < 0 ∧ q s (s + 1 * 10 ^ 11) < 0 :=
  ⟨(prejelo p _ (by norm_num)).2, (prejelo s _ (by norm_num)).2⟩

/-- Primer 4: odboj in elektrina balona A.
trditev: FIZ-OS-9/elektricni-naboj#balon-a
besedilo: »Balona se odbijata, ker sta oba negativna. Da ima A večji naboj kot B, ni pomembno. $e_A = 2 \cdot 10^{11} \cdot 1{,}6 \cdot 10^{-19}\,\mathrm{As} = 3{,}2 \cdot 10^{-8}\,\mathrm{As}$, s predznakom $-3{,}2 \cdot 10^{-8}\,\mathrm{As}$.« -/
theorem balon_a (k r : ℝ) (p s : ℕ) (hk : 0 < k) (hr : 0 < r) : 0 < F k (q p (p + 2 * 10 ^ 11)) (q s (s + 1 * 10 ^ 11)) r ∧
    |q p (p + 2 * 10 ^ 11)| = 2 * 10 ^ 11 * (1.6 * 10 ^ (-19 : ℤ)) ∧ (2 : ℝ) * 10 ^ 11 * (1.6 * 10 ^ (-19 : ℤ)) = 3.2 * 10 ^ (-8 : ℤ) ∧
    q p (p + 2 * 10 ^ 11) = -(3.2 * 10 ^ (-8 : ℤ)) := by
  refine ⟨(balona k r p s _ _ hk hr (by norm_num) (by norm_num)).2.2, ?_, by norm_num, ?_⟩
  · rw [(celo_stevilo p p _).2.1]; unfold e₀; push_cast; ring
  · rw [(prenos p _).1]; unfold e₀; push_cast; norm_num

example := balon_a 1 1 0 0 (by norm_num) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: seštevek elektrin prej nevtralnih teles po prehodu N elektronov je 0.
trditev: FIZ-OS-9/elektricni-naboj#sestevek
besedilo: »Naboj se le prerazporedi. Če je eno telo negativno, je drugo enako močno pozitivno. Seštevek je še vedno nič.« -/
theorem sestevek (p₁ p₂ N : ℕ) (h : N ≤ p₁) : q p₁ (p₁ - N) + q p₂ (p₂ + N) = 0 ∧ (0 < N → q p₂ (p₂ + N) < 0 ∧ 0 < q p₁ (p₁ - N)) := by
  refine ⟨by rw [(nasprotno_enako p₁ p₂ N h).2.1]; ring, fun hN => ⟨(prejelo _ _ hN).2, (oddalo _ _ hN h).2⟩⟩

example := (sestevek 60 50 7 (by norm_num)).2 (by norm_num)

/-- Pogosta napaka: predznak določa razlika, ne število vseh delcev.
trditev: FIZ-OS-9/elektricni-naboj#razlika
besedilo: »Predznak ni odvisen od tega, koliko delcev je v telesu, ampak od razlike med protoni in elektroni. Več elektronov kot protonov: $-$. Manj elektronov kot protonov: $+$.« -/
theorem razlika (p n : ℕ) : (p < n ↔ q p n < 0) ∧ (n < p ↔ 0 < q p n) ∧ ∀ d : ℕ, q (p + d) (n + d) = q p n :=
  ⟨(predznak p n).2.1.symm, (predznak p n).2.2.symm, fun d => by unfold q; push_cast; ring⟩

/-- Povzetek: predznaka delcev in nevtralno telo.
trditev: FIZ-OS-9/elektricni-naboj#povzetek-nevtralno
besedilo: »Proton ima pozitiven, elektron negativen naboj; telo z enakim številom obeh je nevtralno.« -/
theorem povzetek_nevtralno (p n : ℕ) : 0 < q 1 0 ∧ q 0 1 < 0 ∧ (p = n → q p n = 0) :=
  ⟨(predznak 1 0).2.2.2 (by norm_num), (predznak 0 1).2.1.2 (by norm_num), (predznak p n).1.2⟩

example := (povzetek_nevtralno 6 6).2.2 rfl

/-- Povzetek: prejem in oddaja N > 0 elektronov, ohranitev skupne elektrine.
trditev: FIZ-OS-9/elektricni-naboj#povzetek-drgnjenje
besedilo: »Telo, ki jih prejme, je negativno, telo, ki jih odda, pozitivno. Naboj se ohranja.« -/
theorem povzetek_drgnjenje (p₁ p₂ N : ℕ) (hN : 0 < N) (h : N ≤ p₁) : q p₂ (p₂ + N) < 0 ∧ 0 < q p₁ (p₁ - N) ∧
    q p₁ (p₁ - N) + q p₂ (p₂ + N) = q p₁ p₁ + q p₂ p₂ :=
  ⟨(prejelo _ _ hN).2, (oddalo _ _ hN h).2, (nasprotno_enako p₁ p₂ N h).1⟩

example := povzetek_drgnjenje 60 50 7 (by norm_num) (by norm_num)

/-- Povzetek: velikost elektrine pri N prejetih elektronih (telo je bilo nevtralno).
trditev: FIZ-OS-9/elektricni-naboj#povzetek-elektrina
besedilo: »Osnovni naboj $e_0 = 1{,}6 \cdot 10^{-19}\,\mathrm{As}$; $e = N \cdot e_0$.« -/
theorem povzetek_elektrina (p N : ℕ) : e₀ = 1.6 * 10 ^ (-19 : ℤ) ∧ |q p (p + N)| = N * e₀ := ⟨rfl, (celo_stevilo p p N).2.1⟩

/-- Povzetek: odboj, privlak, večji naboj (a < a') in manjša razdalja (r < R).
trditev: FIZ-OS-9/elektricni-naboj#povzetek-sile
besedilo: »Istoimenska naboja se odbijata, raznoimenska privlačita; sila je večja pri večjem naboju in manjši razdalji.« -/
theorem povzetek_sile (k a b a' r R : ℝ) (hk : 0 < k) (ha : 0 < a) (hb : 0 < b) (ha' : a < a') (hr : 0 < r) (hR : r < R) :
    0 < F k a b r ∧ 0 < F k (-a) (-b) r ∧ F k a (-b) r < 0 ∧ |F k a (-b) r| < |F k a' (-b) r| ∧ |F k a (-b) R| < |F k a (-b) r| ∧
    F k a b r < F k a' b r ∧ F k a b R < F k a b r := by
  have hab : 0 < a * b := mul_pos ha hb
  have n : ∀ x s : ℝ, F k x (-b) s = -F k x b s := fun x s => by unfold F; ring
  have m : F k (-a) (-b) r = F k a b r := by unfold F; ring
  have p : ∀ x s : ℝ, 0 < x → 0 < s → 0 < F k x b s := fun x s hx hs => (sila_predznak hk hs x b).1.2 (mul_pos hx hb)
  have g1 : F k a b r < F k a' b r := by
    unfold F
    exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right (mul_lt_mul_of_pos_right ha' hb) (by positivity)) hk
  have g2 : F k a b R < F k a b r := by
    unfold F
    exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_left hab (by positivity) (pow_lt_pow_left₀ hR hr.le (by norm_num))) hk
  have p1 := p a r ha hr
  have p2 := p a' r (ha.trans ha') hr
  have p3 := p a R ha (hr.trans hR)
  rw [m, n a r, n a' r, n a R, abs_neg, abs_neg, abs_neg, abs_of_pos p1, abs_of_pos p2, abs_of_pos p3]
  exact ⟨p1, p1, by linarith, g1, g2, g1, g2⟩

example := povzetek_sile 1 1 1 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: nevtralno telo z influenco (naboja a in −a, a raznoimenski e) je privlačeno.
trditev: FIZ-OS-9/elektricni-naboj#povzetek-influenca
besedilo: »Nabito telo privlači tudi nevtralna telesa (influenca).« -/
theorem povzetek_influenca (k e a r R : ℝ) (hk : 0 < k) (hr : 0 < r) (hR : r < R) (h : e * a < 0) :
    a + -a = 0 ∧ F k e a r + F k e (-a) R < 0 := ⟨by ring, (influenca hk hr hR h).2.2.2⟩

example := povzetek_influenca 1 2 (-1) 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Bolj natančno -/

/-- Coulombov zakon: dvakraten en naboj.
trditev: FIZ-OS-9/elektricni-naboj#dvakrat-naboj
besedilo: »Če podvojiš en naboj, se sila podvoji.« -/
theorem dvakrat_naboj (k a b r : ℝ) : F k (2 * a) b r = 2 * F k a b r ∧ F k a (2 * b) r = 2 * F k a b r := by
  unfold F; constructor <;> ring

/-- Coulombov zakon: dvakratna razdalja (r ≠ 0).
trditev: FIZ-OS-9/elektricni-naboj#dvakrat-razdalja
besedilo: »Če podvojiš razdaljo, se sila zmanjša na četrtino, ker je $2^2 = 4$.« -/
theorem dvakrat_razdalja (k a b r : ℝ) (hr : r ≠ 0) : F k a b (2 * r) = F k a b r / 4 ∧ (2 : ℝ) ^ 2 = 4 := by
  refine ⟨?_, by norm_num⟩
  unfold F; field_simp; ring

example := dvakrat_razdalja 1 1 1 1 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: telo A (50, 50).
trditev: FIZ-OS-9/elektricni-naboj#kviz-a
besedilo: »A ima enako protonov in elektronov, zato je nevtralno, ne negativno.« -/
theorem kviz_a : q 50 50 = 0 ∧ ¬ q 50 50 < 0 := by
  have := (predznak 50 50).1.2 rfl
  exact ⟨this, by rw [this]; exact lt_irrefl _⟩

/-- Kviz 1: telo C (53, 50) ima enako delcev kot B (50, 53).
trditev: FIZ-OS-9/elektricni-naboj#kviz-c
besedilo: »C ima skupaj enako delcev kot B, a predznak določa razlika: elektronov je manj kot protonov, zato je C pozitiven.« -/
theorem kviz_c : 53 + 50 = 50 + 53 ∧ 50 < 53 ∧ 0 < q 53 50 := ⟨rfl, by norm_num, (predznak 53 50).2.2.2 (by norm_num)⟩

/-- Kviz 1: telo B (50, 53).
trditev: FIZ-OS-9/elektricni-naboj#kviz-b
besedilo: »B ima tri elektrone več, kot je protonov, zato prevladuje negativni naboj.« -/
theorem kviz_b : 53 = 50 + 3 ∧ q 50 53 < 0 := ⟨rfl, (predznak 50 53).2.1.2 (by norm_num)⟩

/-- Kviz 2: zmnožek z e₀ je približno 5·10⁻²⁷ (na celo število pred potenco); pravilno je deljenje.
trditev: FIZ-OS-9/elektricni-naboj#kviz-zmnozek
besedilo: »To dobiš, če elektrino pomnožiš z $e_0$. Število elektronov je $N = \dfrac{e}{e_0}$, deliti moraš.« -/
theorem kviz_zmnozek (p N : ℕ) (e : ℝ) (he : e = |q p (p + N)|) : |3.2 * 10 ^ (-8 : ℤ) * e₀ - 5 * 10 ^ (-27 : ℤ)| < 0.5 * 10 ^ (-27 : ℤ) ∧
    N = e / e₀ := by
  refine ⟨by unfold e₀; rw [abs_lt]; norm_num, ?_⟩
  rw [he, (celo_stevilo p p N).2.1, mul_div_cancel_right₀ _ e₀_poz.ne']

example := kviz_zmnozek 50 3 _ rfl

/-- Kviz 2: število prejetih elektronov.
trditev: FIZ-OS-9/elektricni-naboj#kviz-stevilo
besedilo: »$N = \dfrac{3{,}2 \cdot 10^{-8}\,\mathrm{As}}{1{,}6 \cdot 10^{-19}\,\mathrm{As}} = 2 \cdot 10^{11}$ elektronov.« -/
theorem kviz_stevilo (p N : ℕ) (h : |q p (p + N)| = 3.2 * 10 ^ (-8 : ℤ)) : (N : ℝ) = 3.2 * 10 ^ (-8 : ℤ) / (1.6 * 10 ^ (-19 : ℤ)) ∧
    (3.2 : ℝ) * 10 ^ (-8 : ℤ) / (1.6 * 10 ^ (-19 : ℤ)) = 2 * 10 ^ 11 := by
  refine ⟨?_, by norm_num⟩
  rw [← h, (celo_stevilo p p N).2.1]
  exact (mul_div_cancel_right₀ _ e₀_poz.ne').symm

example := kviz_stevilo 0 (2 * 10 ^ 11) (by rw [(celo_stevilo 0 0 _).2.1]; unfold e₀; norm_num)

/-- Kviz 3: bližnja stran z nabojem a, raznoimenskim glavniku e.
trditev: FIZ-OS-9/elektricni-naboj#kviz-papir
besedilo: »Pri influenci je bližnja stran nasprotno nabita in bliže, zato je privlak močnejši od odboja na oddaljeni strani.« -/
theorem kviz_papir (k e a r R : ℝ) (hk : 0 < k) (hr : 0 < r) (hR : r < R) (h : e * a < 0) : F k e a r < 0 ∧ 0 < F k e (-a) R ∧
    |F k e (-a) R| < |F k e a r| := ⟨(influenca hk hr hR h).1, (influenca hk hr hR h).2.1, (influenca hk hr hR h).2.2.1⟩

example := kviz_papir 1 (-2) 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 4: odboj ima za posledico, da A in B nista nevtralna.
trditev: FIZ-OS-9/elektricni-naboj#kviz-odboj
besedilo: »Odboj pomeni, da sta obe kroglici nabiti.« -/
theorem kviz_odboj (k r A B : ℝ) (h : 0 < F k A B r) : A ≠ 0 ∧ B ≠ 0 := by
  constructor <;> · rintro rfl; simp [F] at h

example := kviz_odboj 1 1 1 1 (by norm_num [F])

/-- Kviz 4: A odbija B, nabita B privlači negativno palico P.
trditev: FIZ-OS-9/elektricni-naboj#kviz-kroglici
besedilo: »Odboj pove, da sta A in B nabiti z enakim predznakom. B je torej nabita in privlači negativno palico, zato je pozitivna, prav tako A.« -/
theorem kviz_kroglici (k r s A B P : ℝ) (hk : 0 < k) (hr : 0 < r) (hs : 0 < s) (hP : P < 0) (h₁ : 0 < F k A B r) (h₂ : F k B P s < 0) :
    0 < A * B ∧ 0 < B ∧ 0 < A :=
  ⟨(sila_predznak hk hr A B).1.1 h₁, ((ovitka k r s A B P hk hr hs hP).1 ⟨h₁, h₂⟩).2, ((ovitka k r s A B P hk hr hs hP).1 ⟨h₁, h₂⟩).1⟩

example := kviz_kroglici 1 1 1 1 1 (-1) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [F]) (by norm_num [F])

end Evklid.Lekcije.FIZ_OS_9.ElektricniNaboj
