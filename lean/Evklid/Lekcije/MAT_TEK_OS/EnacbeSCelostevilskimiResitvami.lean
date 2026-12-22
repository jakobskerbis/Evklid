/-
vir: content/lessons/MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami.md
sha256: 3ae3159ce586c93dbabadabbb543ca792a3b6ef5a56231e55b2e690685f7574a
Model: števila vozovnic, čolnov, etap, sob so naravna (ℕ, z 0); kjer lekcija dovoli negativna števila, so cela (ℤ).
Rešitev naloge je `enačba (in pogoji) ↔ seznam vseh rešitev`; število nenegativnih rešitev enačbe ax + by = c je
`St a b c` (moč množice parov naravnih števil). Pri parku so kvadratki pari (i, j), stranice na robu pa vodoravne
(x spodaj, x zgoraj) in navpične (y levo, y desno). Enote (€, km) so izpuščene.
»Približno c/(ab)« nenegativnih rešitev pomeni: število se od c/(ab) razlikuje največ za 1.
Ni v Leanu: zgodbe kot besedilo; simulacija »Celoštevilske rešitve enačbe ax + by = c« (navodilo; dokazano je, da je
6x + 9y = c rešljiva natanko pri c, deljivem s 3); nasveti (»pogoje beri na začetku in na koncu«);
vprašanja in ponujeni odgovori kviza; tabela simbolov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.EnacbeSCelostevilskimiResitvami

/-- Število nenegativnih celoštevilskih rešitev (x, y) enačbe ax + by = c. -/
noncomputable def St (a b c : ℕ) : ℕ := Set.ncard {p : ℕ × ℕ | a * p.1 + b * p.2 = c}

/-! ## Uvod in Anina naloga -/

/-- Uvod: linearna enačba z realnima neznankama (a, b ne oba 0) ima neskončno rešitev, med drugim 3x + 5y = 31.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#neskoncno
besedilo: »za kateri velja $3x + 5y = 31$. Ena enačba z dvema neznankama ima običajno neskončno mnogo rešitev.« -/
theorem neskoncno (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : {p : ℝ × ℝ | a * p.1 + b * p.2 = c}.Infinite ∧
    {p : ℝ × ℝ | 3 * p.1 + 5 * p.2 = 31}.Infinite := by
  have key (a b c : ℝ) (h : a ≠ 0 ∨ b ≠ 0) : {p : ℝ × ℝ | a * p.1 + b * p.2 = c}.Infinite := by
    have hs : a ^ 2 + b ^ 2 ≠ 0 := by
      rcases h with h | h <;> positivity
    refine Set.infinite_of_injective_forall_mem
      (f := fun t : ℝ => (a * c / (a ^ 2 + b ^ 2) - b * t, b * c / (a ^ 2 + b ^ 2) + a * t)) ?_ ?_
    · intro s t hst
      simp only [Prod.mk.injEq, sub_right_inj, add_right_inj] at hst
      rcases h with h | h
      · exact mul_left_cancel₀ h hst.2
      · exact mul_left_cancel₀ h hst.1
    · intro t
      simp only [Set.mem_ofPred_eq]
      field_simp
      ring
  exact ⟨key a b c h, key 3 5 31 (by norm_num)⟩

example := neskoncno 3 5 31 (by norm_num)

/-- Razlaga: meja za y.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#meja-vlak
besedilo: »že same stanejo $5y$ €, to pa ne sme preseči $31$, torej je $y$ največ $6$.« -/
theorem meja_vlak (y : ℕ) : 5 * y ≤ 31 ↔ y ≤ 6 := by omega

/-- Tabela: celotna tabela za y = 0, …, 6: deljivost ostanka 31 − 5y s 3 je le pri y = 2 (x = 7) in y = 5 (x = 2).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#tabela
besedilo: »$2$ | $21$ | da | $7$« -/
theorem tabela : (List.range 7).map (fun y => 31 - 5 * y) = [31, 26, 21, 16, 11, 6, 1] ∧
    (∀ y : Fin 7, 3 ∣ 31 - 5 * (y : ℕ) ↔ y = 2 ∨ y = 5) ∧ 31 - 5 * 2 = 21 ∧ 21 = 3 * 7 ∧ 31 - 5 * 5 = 3 * 2 := by
  decide

/-- Razlaga: vse nenegativne rešitve enačbe 3x + 5y = 31 sta (7, 2) in (2, 5).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#anina-resitev
besedilo: »Rešitvi sta dve: $7$ avtobusnih in $2$ vlakovni vozovnici ali $2$ avtobusni in $5$ vlakovnih. Obe preverimo: $21 + 10 = 31$ in $6 + 25 = 31$.« -/
theorem anina_resitev : (∀ x y : ℕ, 3 * x + 5 * y = 31 ↔ (x = 7 ∧ y = 2) ∨ (x = 2 ∧ y = 5)) ∧
    3 * 7 = 21 ∧ 5 * 2 = 10 ∧ 21 + 10 = 31 ∧ 3 * 2 = 6 ∧ 5 * 5 = 25 ∧ 6 + 25 = 31 :=
  ⟨fun x y => by omega, by norm_num⟩

/-- Omejevanje: za nenegativna x, y noben člen ne preseže 31; 5y ≤ 31 natanko za y ≤ 6; rešitev je končno mnogo.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#omejevanje
besedilo: »Neznanke so nenegativne, zato noben člen leve strani ne sme preseči desne. Iz $5y \le 31$ sledi $y \le 6$. Tako iz neskončno mnogo možnosti nastane končen seznam.« -/
theorem omejevanje : (∀ x y : ℕ, 3 * x + 5 * y = 31 → 3 * x ≤ 31 ∧ 5 * y ≤ 31) ∧ (∀ y : ℕ, 5 * y ≤ 31 ↔ y ≤ 6) ∧
    {y : ℕ | 5 * y ≤ 31}.Finite :=
  ⟨fun x y h => by omega, fun y => by omega, (Set.finite_Iic 6).subset fun y hy => by
    simp only [Set.mem_ofPred_eq, Set.mem_Iic] at *; omega⟩

example := omejevanje.1 7 2 (by norm_num)

/-- Preizkušanje: za y je 7 možnosti (0–6), za x 11 (0–10).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#manj-moznosti
besedilo: »za $y$ jih je $7$, za $x$ bi jih bilo $11$ (od $0$ do $10$).« -/
theorem manj_moznosti : ({y ∈ Finset.range 32 | 5 * y ≤ 31}.card = 7) ∧ ({x ∈ Finset.range 32 | 3 * x ≤ 31}.card = 11) ∧
    (∀ x : ℕ, 3 * x ≤ 31 ↔ x ≤ 10) ∧ ∀ y : ℕ, 5 * y ≤ 31 ↔ y ≤ 6 :=
  ⟨by decide, by decide, fun x => by omega, fun y => by omega⟩

/-- Krajšanje z ostanki: 31 − 5y je deljivo s 3 natanko pri y z ostankom 2 pri 3; ostanki imajo periodo 3.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#vsak-tretji
besedilo: »je $31 - 5y$ deljivo s $3$ le pri vsakem tretjem $y$. To ni naključje: ostanki pri deljenju s $3$ se pri večanju $y$ ponavljajo v krogu dolžine $3$.« -/
theorem vsak_tretji (y : ℤ) : (3 ∣ 31 - 5 * y ↔ y % 3 = 2) ∧ (31 - 5 * (y + 3)) % 3 = (31 - 5 * y) % 3 := by omega

/-- Premisli: zamenjava 5 vozovnic po 3 € za 3 po 5 €; naslednji korak da x = −3; drugih rešitev ni.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#zamenjava
besedilo: »$5 \cdot 3 = 15$ in $3 \cdot 5 = 15$: oba paketa staneta $15$ €. Iz rešitve $(7, 2)$ odvzameš $5$ avtobusnih in dodaš $3$ vlakovne, pa dobiš $(2, 5)$. Še en tak korak bi dal $x = -3$, kar ni dovoljeno, zato drugih rešitev ni.« -/
theorem zamenjava : 5 * 3 = 15 ∧ 3 * 5 = 15 ∧ ((7 : ℤ) - 5, (2 : ℤ) + 3) = (2, 5) ∧ (2 : ℤ) - 5 = -3 ∧
    ∀ x y : ℤ, (3 * x + 5 * y = 31 ∧ 0 ≤ x ∧ 0 ≤ y) ↔ (x = 7 ∧ y = 2) ∨ (x = 2 ∧ y = 5) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, fun x y => by omega⟩

/-- Kdaj rešitve ni: 6x + 9y je vedno deljivo s 3, 31 pa ne; brez celoštevilskih rešitev, tudi negativnih.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#ni-resitve
besedilo: »Vzemimo $6x + 9y = 31$. Oba člena leve strani sta deljiva s $3$, zato je deljiva s $3$ tudi vsota. Število $31$ pa ni deljivo s $3$. Enačba nima nobene celoštevilske rešitve, niti negativne« -/
theorem ni_resitve : (∀ x y : ℤ, 3 ∣ 6 * x ∧ 3 ∣ 9 * y ∧ 3 ∣ 6 * x + 9 * y) ∧ ¬ (3 : ℤ) ∣ 31 ∧
    ∀ x y : ℤ, 6 * x + 9 * y ≠ 31 := ⟨fun x y => by omega, by norm_num, fun x y => by omega⟩

/-- Simulacija: 6x + 9y = c ima celoštevilsko rešitev natanko tedaj, ko 3 deli c.
pomozno -/
theorem resljiva_6_9 (c : ℤ) : (∃ x y : ℤ, 6 * x + 9 * y = c) ↔ 3 ∣ c :=
  ⟨fun ⟨x, y, h⟩ => by omega, fun ⟨k, hk⟩ => ⟨-k, k, by omega⟩⟩

/-- Premisli: 6x + 9y = 30 je enakovredno 2x + 3y = 10; nenegativni rešitvi sta (5, 0) in (2, 2).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#trideset
besedilo: »Zdaj $3$ deli tudi $30$, zato enačbo smemo deliti s $3$: $2x + 3y = 10$. Rešitvi sta $x = 5$, $y = 0$ in $x = 2$, $y = 2$.« -/
theorem trideset : 3 ∣ 30 ∧ ∀ x y : ℕ, (6 * x + 9 * y = 30 ↔ 2 * x + 3 * y = 10) ∧
    (6 * x + 9 * y = 30 ↔ (x = 5 ∧ y = 0) ∨ (x = 2 ∧ y = 2)) := ⟨by norm_num, fun x y => by omega⟩

/-! ## Primer 1 -/

/-- Primer 1, enačba: vse nenegativne rešitve.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p1-enacba
besedilo: »$4x + 3y = 23$, $x, y$ celi in nenegativni« -/
theorem p1_enacba (x y : ℤ) : (4 * x + 3 * y = 23 ∧ 0 ≤ x ∧ 0 ≤ y) ↔ (x = 2 ∧ y = 5) ∨ (x = 5 ∧ y = 1) := by omega

/-- Primer 1, korak 1.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p1-meja
besedilo: »Omejimo: $4x \le 23$, zato je $x$ največ $5$. Preizkusimo $x = 0, 1, \dots, 5$.« -/
theorem p1_meja (x : ℕ) : (4 * x ≤ 23 ↔ x ≤ 5) ∧ (4 * x ≤ 23 ↔ x ∈ ({0, 1, 2, 3, 4, 5} : Finset ℕ)) := by
  simp only [Finset.mem_insert, Finset.mem_singleton]
  omega

/-- Primer 1, korak 2.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p1-ostane
besedilo: »Ostane $23 - 4x$ ljudi za trisede: $23, 19, 15, 11, 7, 3$.« -/
theorem p1_ostane : (List.range 6).map (fun x => 23 - 4 * x) = [23, 19, 15, 11, 7, 3] := by decide

/-- Primer 1, korak 3.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p1-deljivi
besedilo: »Deljivi s $3$ sta le $15$ (pri $x = 2$) in $3$ (pri $x = 5$). Torej $y = 5$ oziroma $y = 1$.« -/
theorem p1_deljivi : (∀ x : Fin 6, 3 ∣ 23 - 4 * (x : ℕ) ↔ x = 2 ∨ x = 5) ∧ 23 - 4 * 2 = 15 ∧ 23 - 4 * 5 = 3 ∧
    15 = 3 * 5 ∧ 3 = 3 * 1 := by decide

/-- Primer 1, korak 4.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p1-preizkus
besedilo: »Preverimo: $8 + 15 = 23$ in $20 + 3 = 23$.« -/
theorem p1_preizkus : 4 * 2 + 3 * 5 = 8 + 15 ∧ 8 + 15 = 23 ∧ 4 * 5 + 3 * 1 = 20 + 3 ∧ 20 + 3 = 23 := by norm_num

/-- Vse rešitve 4x + 3y = 23 kot množica.
pomozno -/
theorem St_4_3_23 : St 4 3 23 = 2 := by
  have : {p : ℕ × ℕ | 4 * p.1 + 3 * p.2 = 23} = (({(2, 5), (5, 1)} : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
    ext ⟨x, y⟩; simp; omega
  rw [St, this, Set.ncard_coe_finset]; rfl

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p1-odgovor
besedilo: »Odgovor: na dva načina, $2$ štiriseda in $5$ trisedov ali $5$ štirisedov in $1$ trised.« -/
theorem p1_odgovor : St 4 3 23 = 2 ∧ ∀ x y : ℕ, 4 * x + 3 * y = 23 ↔ (x = 2 ∧ y = 5) ∨ (x = 5 ∧ y = 1) :=
  ⟨St_4_3_23, fun x y => by omega⟩

/-! ## Primer 2 -/

/-- Primer 2, enačba: y obstaja natanko tedaj, ko je 65 − 7x deljivo s 4.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-enacba
besedilo: »$7x + 4y = 65$; $65 - 7x$ mora biti deljivo s $4$« -/
theorem p2_enacba (x : ℤ) : (∃ y : ℤ, 7 * x + 4 * y = 65) ↔ 4 ∣ 65 - 7 * x :=
  ⟨fun ⟨y, h⟩ => ⟨y, by omega⟩, fun ⟨y, h⟩ => ⟨y, by omega⟩⟩

/-- Primer 2, korak 1.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-meja
besedilo: »Omejimo: $7x \le 65$, zato je $x$ največ $9$.« -/
theorem p2_meja (x : ℕ) : 7 * x ≤ 65 ↔ x ≤ 9 := by omega

/-- Primer 2, korak 2.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-ostanek
besedilo: »Ker mora biti $65 - 7x$ deljivo s $4$, morata $65$ in $7x$ dati enak ostanek. Število $65$ da ostanek $1$, $7x = 4x + 3x$ pa enak ostanek kot $3x$.« -/
theorem p2_ostanek (x : ℤ) : (4 ∣ 65 - 7 * x ↔ (65 : ℤ) % 4 = 7 * x % 4) ∧ (65 : ℤ) % 4 = 1 ∧ 7 * x = 4 * x + 3 * x ∧
    7 * x % 4 = 3 * x % 4 := by omega

/-- Primer 2, korak 3: 3x ima pri 4 ostanek 1 natanko za x = 3, 7, 11 …; do meje 9 sta to 3 in 7.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-vsak-cetrti
besedilo: »Potrebujemo $3x$ z ostankom $1$ pri $4$: $3 \cdot 1 = 3$, $3 \cdot 2 = 6$ (ostanek $2$), $3 \cdot 3 = 9$ (ostanek $1$). Ustreza $x = 3$, nato vsak četrti: $x = 3$ ali $x = 7$.« -/
theorem p2_vsak_cetrti : 3 * 1 = 3 ∧ 3 % 4 = 3 ∧ 3 * 2 = 6 ∧ 6 % 4 = 2 ∧ 3 * 3 = 9 ∧ 9 % 4 = 1 ∧
    (∀ x : ℕ, 3 * x % 4 = 1 ↔ x % 4 = 3) ∧ ∀ x : ℕ, (x ≤ 9 ∧ 3 * x % 4 = 1) ↔ x = 3 ∨ x = 7 :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun x => by omega,
    fun x => by omega⟩

/-- Primer 2, korak 4.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-y
besedilo: »Pri $x = 3$: $4y = 65 - 21 = 44$, $y = 11$. Pri $x = 7$: $4y = 65 - 49 = 16$, $y = 4$.« -/
theorem p2_y (y : ℤ) : (7 * 3 + 4 * y = 65 ↔ 4 * y = 65 - 21) ∧ (65 : ℤ) - 21 = 44 ∧ (4 * y = 44 ↔ y = 11) ∧
    (7 * 7 + 4 * y = 65 ↔ 4 * y = 65 - 49) ∧ (65 : ℤ) - 49 = 16 ∧ (4 * y = 16 ↔ y = 4) := by omega

/-- Primer 2, korak 5: med rešitvama enačbe pogoj y > x izpolni le (3, 11).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-pogoj
besedilo: »Pogoj »več otrok kot odraslih« izpolni le prva rešitev: $11 > 3$, medtem ko je $4 < 7$.« -/
theorem p2_pogoj : (∀ x y : ℕ, 7 * x + 4 * y = 65 ↔ (x = 3 ∧ y = 11) ∨ (x = 7 ∧ y = 4)) ∧ 11 > 3 ∧ 4 < 7 :=
  ⟨fun x y => by omega, by norm_num, by norm_num⟩

/-- Primer 2, odgovor.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p2-odgovor
besedilo: »Odgovor: $3$ odrasli in $11$ otrok.« -/
theorem p2_odgovor (x y : ℕ) : (7 * x + 4 * y = 65 ∧ y > x) ↔ x = 3 ∧ y = 11 := by omega

/-! ## Primer 3 -/

/-- Primer 3: število kvadratkov pravokotnika x × y je xy, enotskih stranic na robu (vodoravne na višinah 0 in y,
navpične na 0 in x) je 2x + 2y.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-enacba
besedilo: »Kvadratkov je $x \cdot y$, stranic na robu $2x + 2y$; enačba $xy = 2x + 2y$« -/
theorem p3_enacba (x y : ℕ) (hx : 0 < x) (hy : 0 < y) :
    (Finset.range x ×ˢ Finset.range y).card = x * y ∧
    (Finset.range x ×ˢ ({0, y} : Finset ℕ)).card + (({0, x} : Finset ℕ) ×ˢ Finset.range y).card = 2 * x + 2 * y := by
  simp only [Finset.card_product, Finset.card_range, Finset.card_pair hx.ne, Finset.card_pair hy.ne]
  exact ⟨trivial, by ring⟩

example := p3_enacba 3 6 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: enačba je simetrična; vsaka rešitev je do zamenjave x in y rešitev z x ≤ y.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-simetrija
besedilo: »Pravokotnik $x \times y$ je enak $y \times x$, zato smemo vzeti $x \le y$.« -/
theorem p3_simetrija (x y : ℕ) : (x * y = 2 * x + 2 * y ↔ y * x = 2 * y + 2 * x) ∧ (x ≤ y ∨ y ≤ x) := by
  rw [mul_comm y x, add_comm (2 * y)]
  exact ⟨Iff.rfl, le_total x y⟩

/-- Primer 3, korak 2.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-meja
besedilo: »Omejimo: ker je $x \le y$, je $2x + 2y \le 4y$. Torej $xy \le 4y$ in po deljenju z $y$: $x \le 4$.« -/
theorem p3_meja (x y : ℕ) (hy : 0 < y) (hxy : x ≤ y) (h : x * y = 2 * x + 2 * y) :
    2 * x + 2 * y ≤ 4 * y ∧ x * y ≤ 4 * y ∧ x ≤ 4 := by
  have h1 : 2 * x + 2 * y ≤ 4 * y := by omega
  have h2 : x * y ≤ 4 * y := h ▸ h1
  exact ⟨h1, h2, Nat.le_of_mul_le_mul_right h2 hy⟩

example := p3_meja 3 6 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 3: za x ≤ y so edini kandidati x = 1, 2, 3, 4.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-kandidati
besedilo: »Preizkusimo $x = 1, 2, 3, 4$ v $xy = 2x + 2y$.« -/
theorem p3_kandidati (x y : ℕ) (hx : 0 < x) (hxy : x ≤ y) (h : x * y = 2 * x + 2 * y) :
    x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by
  have := (p3_meja x y (by omega) hxy h).2.2
  omega

example := p3_kandidati 3 6 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 4.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-ena-dva
besedilo: »$x = 1$: $y = 2 + 2y$, kar da $y = -2$, ni dovoljeno. $x = 2$: $2y = 4 + 2y$, kar da $0 = 4$, nemogoče.« -/
theorem p3_ena_dva (y : ℤ) : (1 * y = 2 * 1 + 2 * y ↔ y = 2 + 2 * y) ∧ (y = 2 + 2 * y ↔ y = -2) ∧ ¬ (0 : ℤ) < -2 ∧
    (2 * y = 2 * 2 + 2 * y ↔ 2 * y = 4 + 2 * y) ∧ (2 * y = 4 + 2 * y ↔ (0 : ℤ) = 4) ∧ (0 : ℤ) ≠ 4 := by omega

/-- Primer 3, korak 5.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-tri
besedilo: »$x = 3$: $3y = 6 + 2y$, torej $y = 6$. Preverimo: $3 \cdot 6 = 18$ in $6 + 12 = 18$.« -/
theorem p3_tri : (∀ y : ℤ, 3 * y = 6 + 2 * y ↔ y = 6) ∧ 3 * 6 = 18 ∧ 2 * 3 + 2 * 6 = 6 + 12 ∧ 6 + 12 = 18 :=
  ⟨fun y => by omega, by norm_num⟩

/-- Primer 3, korak 6.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-stiri
besedilo: »$x = 4$: $4y = 8 + 2y$, torej $y = 4$. Preverimo: $4 \cdot 4 = 16$ in $8 + 8 = 16$.« -/
theorem p3_stiri : (∀ y : ℤ, 4 * y = 8 + 2 * y ↔ y = 4) ∧ 4 * 4 = 16 ∧ 2 * 4 + 2 * 4 = 8 + 8 ∧ 8 + 8 = 16 :=
  ⟨fun y => by omega, by norm_num⟩

/-- Primer 3, odgovor: vse naravne rešitve z x ≤ y sta (3, 6) in (4, 4).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p3-odgovor
besedilo: »Odgovor: park meri $3 \times 6$ ali $4 \times 4$ kvadratkov.« -/
theorem p3_odgovor (x y : ℕ) :
    (0 < x ∧ x ≤ y ∧ x * y = 2 * x + 2 * y) ↔ (x = 3 ∧ y = 6) ∨ (x = 4 ∧ y = 4) := by
  constructor
  · rintro ⟨hx, hxy, h⟩
    rcases p3_kandidati x y hx hxy h with rfl | rfl | rfl | rfl <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num

/-! ## Primer 4 -/

/-- Primer 4, enačba.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p4-enacba
besedilo: »$40x + 55y = 500$, po deljenju s $5$: $8x + 11y = 100$« -/
theorem p4_enacba (x y : ℤ) : 40 * x + 55 * y = 500 ↔ 8 * x + 11 * y = 100 := by omega

/-- Primer 4, korak 1.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p4-deljenje
besedilo: »Vsa tri števila so deljiva s $5$, zato enačbo delimo: $8x + 11y = 100$.« -/
theorem p4_deljenje : 40 = 5 * 8 ∧ 55 = 5 * 11 ∧ 500 = 5 * 100 ∧
    ∀ x y : ℤ, 40 * x + 55 * y = 500 ↔ 8 * x + 11 * y = 100 :=
  ⟨by norm_num, by norm_num, by norm_num, p4_enacba⟩

/-- Primer 4, korak 2.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p4-meja
besedilo: »Omejimo: $11y \le 100$, torej je $y$ največ $9$.« -/
theorem p4_meja (y : ℕ) : 11 * y ≤ 100 ↔ y ≤ 9 := by omega

/-- Primer 4, korak 3.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p4-parnost
besedilo: »Parnost: $8x$ in $100$ sta soda, zato mora biti sod tudi $11y$, torej $y$. Ostanejo $y = 0, 2, 4, 6, 8$.« -/
theorem p4_parnost : (∀ x : ℕ, 2 ∣ 8 * x) ∧ 2 ∣ 100 ∧ (∀ x y : ℕ, 8 * x + 11 * y = 100 → 2 ∣ 11 * y ∧ 2 ∣ y) ∧
    ∀ y : ℕ, (y ≤ 9 ∧ 2 ∣ y) ↔ y = 0 ∨ y = 2 ∨ y = 4 ∨ y = 6 ∨ y = 8 :=
  ⟨fun x => by omega, by norm_num, fun x y h => by omega, fun y => by omega⟩

example := p4_parnost.2.2.1 7 4 (by norm_num)

/-- Primer 4, odgovor.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#p4-odgovor
besedilo: »Vrednosti $100 - 11y$ so $100, 78, 56, 34, 12$. Z $8$ je deljivo le $56$ pri $y = 4$, torej $x = 7$. Tura ima $7$ kratkih in $4$ dolge etape: $280 + 220 = 500$.« -/
theorem p4_odgovor : [0, 2, 4, 6, 8].map (fun y => 100 - 11 * y) = [100, 78, 56, 34, 12] ∧
    [100, 78, 56, 34, 12].filter (8 ∣ ·) = [56] ∧ 100 - 11 * 4 = 56 ∧ 56 = 8 * 7 ∧
    40 * 7 = 280 ∧ 55 * 4 = 220 ∧ 280 + 220 = 500 ∧ ∀ x y : ℕ, 40 * x + 55 * y = 500 ↔ x = 7 ∧ y = 4 :=
  ⟨by decide, by decide, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun x y => by omega⟩

/-! ## Pogoste napake -/

/-- Necela rešitev enačbe: 2,5 in 4,7 nista celi števili.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#necela
besedilo: »Par $x = 2{,}5$, $y = 4{,}7$ res da $3x + 5y = 31$, a pol vozovnice ne obstaja.« -/
theorem necela : 3 * (2.5 : ℚ) + 5 * 4.7 = 31 ∧ (¬ ∃ n : ℤ, (n : ℚ) = 2.5) ∧ ¬ ∃ n : ℤ, (n : ℚ) = 4.7 := by
  refine ⟨by norm_num, ?_, ?_⟩
  · rintro ⟨n, hn⟩
    have : (2 * n : ℚ) = 5 := by rw [hn]; norm_num
    have : 2 * n = 5 := by exact_mod_cast this
    omega
  · rintro ⟨n, hn⟩
    have : (10 * n : ℚ) = 47 := by rw [hn]; norm_num
    have : 10 * n = 47 := by exact_mod_cast this
    omega

/-- Napačna meja: y = 6 še ustreza 5y ≤ 31; pri 4x + 3y = 23 je krajna vrednost x = 5 rešitev.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#napacna-meja
besedilo: »Iz $5y \le 31$ sledi $y \le 6$, ne $y < 6$. Kdor izpusti krajno vrednost, lahko izgubi rešitev, kot je $x = 5$ pri $4x + 3y = 23$« -/
theorem napacna_meja : (∀ y : ℕ, 5 * y ≤ 31 ↔ y ≤ 6) ∧ ¬ (∀ y : ℕ, 5 * y ≤ 31 → y < 6) ∧
    (∀ x : ℕ, 4 * x ≤ 23 ↔ x ≤ 5) ∧ 4 * 5 + 3 * 1 = 23 :=
  ⟨fun y => by omega, fun h => by have := h 6 (by norm_num); omega, fun x => by omega, by norm_num⟩

/-- Rešljivost ax + by = c v celih številih.
pomozno -/
theorem resljivost (a b c : ℤ) : (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := by
  constructor
  · rintro ⟨x, y, rfl⟩
    exact dvd_add (Dvd.dvd.mul_right (Int.gcd_dvd_left ..) x) (Dvd.dvd.mul_right (Int.gcd_dvd_right ..) y)
  · rintro ⟨k, rfl⟩
    refine ⟨Int.gcdA a b * k, Int.gcdB a b * k, ?_⟩
    rw [Int.gcd_eq_gcd_ab]; ring

/-- Spregledan skupni delitelj: če kak skupni delitelj d koeficientov ne deli c, enačba nima celoštevilskih rešitev.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#skupni-delitelj
besedilo: »Kdor pri $6x + 9y = 31$ začne preizkušati, izgublja čas. Če skupni delitelj koeficientov ne deli desne strani, rešitve ni.« -/
theorem skupni_delitelj (a b c d : ℤ) (ha : d ∣ a) (hb : d ∣ b) (hc : ¬ d ∣ c) : (∀ x y : ℤ, a * x + b * y ≠ c) ∧
    ∀ x y : ℤ, 6 * x + 9 * y ≠ 31 := by
  refine ⟨fun x y h => hc (h ▸ dvd_add (ha.mul_right x) (hb.mul_right y)), fun x y => by omega⟩

example := skupni_delitelj 6 9 31 3 (by norm_num) (by norm_num) (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: meja iz nenegativnosti.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#povzetek-omejevanje
besedilo: »Omejevanje: iz nenegativnosti dobiš mejo, npr. $5y \le 31$ da $y \le 6$.« -/
theorem povzetek_omejevanje : (∀ x y : ℕ, 3 * x + 5 * y = 31 → y ≤ 6) ∧ ∀ y : ℕ, 5 * y ≤ 31 ↔ y ≤ 6 :=
  ⟨fun x y h => by omega, fun y => by omega⟩

example := povzetek_omejevanje.1 7 2 (by norm_num)

/-- Vse celoštevilske rešitve enačbe ax + by = c iz ene (x₀, y₀), D = gcd(a, b) ≠ 0.
pomozno -/
theorem vse_resitve (a b c x₀ y₀ : ℤ) (hab : a ≠ 0 ∨ b ≠ 0) (h₀ : a * x₀ + b * y₀ = c) (x y : ℤ) :
    a * x + b * y = c ↔ ∃ t : ℤ, x = x₀ + b / (Int.gcd a b : ℤ) * t ∧ y = y₀ - a / (Int.gcd a b : ℤ) * t := by
  have hD : 0 < Int.gcd a b := Int.gcd_pos_iff.2 hab
  have hD' : (Int.gcd a b : ℤ) ≠ 0 := by exact_mod_cast hD.ne'
  obtain ⟨a', ha⟩ : (Int.gcd a b : ℤ) ∣ a := Int.gcd_dvd_left ..
  obtain ⟨b', hb⟩ : (Int.gcd a b : ℤ) ∣ b := Int.gcd_dvd_right ..
  have ha' : a / (Int.gcd a b : ℤ) = a' := Int.ediv_eq_of_eq_mul_right hD' ha
  have hb' : b / (Int.gcd a b : ℤ) = b' := Int.ediv_eq_of_eq_mul_right hD' hb
  have hco : IsCoprime a' b' := by
    rw [← ha', ← hb', Int.isCoprime_iff_gcd_eq_one]
    exact Int.gcd_ediv_gcd_ediv_gcd hD
  rw [ha', hb']
  generalize (Int.gcd a b : ℤ) = D at *
  subst ha hb h₀
  constructor
  · intro h
    have h1 : a' * (x - x₀) = b' * (y₀ - y) := by
      apply mul_left_cancel₀ hD'
      linear_combination h
    obtain ⟨u, v, huv⟩ := hco
    refine ⟨v * (x - x₀) + u * (y₀ - y), ?_, ?_⟩
    · linear_combination -(x - x₀) * huv + u * h1
    · linear_combination (y₀ - y) * huv + v * h1
  · rintro ⟨t, rfl, rfl⟩
    ring

/-- Povzetek: če sta a in b tuji, se rešitve razlikujejo za večkratnike koraka (−b, +a).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#povzetek-korak
besedilo: »Pri $ax + by = c$ se rešitve ponavljajo: $x$ se zmanjša za $b$, $y$ pa poveča za $a$, ali obratno (če $a$ in $b$ nimata skupnega delitelja, večjega od $1$).« -/
theorem povzetek_korak (a b c x₀ y₀ : ℤ) (hab : Int.gcd a b = 1) (h₀ : a * x₀ + b * y₀ = c) :
    a * (x₀ - b) + b * (y₀ + a) = c ∧ a * (x₀ + b) + b * (y₀ - a) = c ∧
    ∀ x y : ℤ, a * x + b * y = c ↔ ∃ t : ℤ, x = x₀ - b * t ∧ y = y₀ + a * t := by
  have hne : a ≠ 0 ∨ b ≠ 0 := Int.gcd_pos_iff.1 (by omega)
  refine ⟨by linear_combination h₀, by linear_combination h₀, fun x y => ?_⟩
  rw [vse_resitve a b c x₀ y₀ hne h₀, hab]
  simp only [Nat.cast_one, Int.ediv_one]
  constructor <;> rintro ⟨t, rfl, rfl⟩ <;> exact ⟨-t, by ring, by ring⟩

example := povzetek_korak 3 5 31 7 2 (by norm_num) (by norm_num)

/-- Povzetek: če največji skupni delitelj (ali kateri koli skupni delitelj) ne deli c, rešitve ni.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#povzetek-ni-resitve
besedilo: »Če skupni delitelj $a$ in $b$ ne deli $c$, rešitve ni.« -/
theorem povzetek_ni_resitve (a b c d : ℤ) (ha : d ∣ a) (hb : d ∣ b) (hc : ¬ d ∣ c) :
    ¬ ∃ x y : ℤ, a * x + b * y = c := fun ⟨x, y, h⟩ => (skupni_delitelj a b c d ha hb hc).1 x y h

example := povzetek_ni_resitve 6 9 31 3 (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: pri xy = k(x + y) in x ≤ y dobimo mejo x ≤ 2k za manjšo neznanko (v primeru 3 je k = 2, meja 4).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#povzetek-xy
besedilo: »Pri $xy$ v enačbi uredi neznanki ($x \le y$) in iz tega dobiš mejo za manjšo.« -/
theorem povzetek_xy (k x y : ℕ) (hy : 0 < y) (hxy : x ≤ y) (h : x * y = k * x + k * y) : x ≤ 2 * k := by
  refine Nat.le_of_mul_le_mul_right (c := y) ?_ hy
  have := Nat.mul_le_mul_left k hxy
  rw [h]; linarith

example := povzetek_xy 2 3 6 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Analogija: 5 vozovnic po 3 € in 3 po 5 € sta vredni 15 €.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#menjava
besedilo: »Za $5$ avtobusnih vozovnic po $3$ € ti brez doplačila da $3$ vlakovne po $5$ €, saj je oboje vredno $15$ €.« -/
theorem menjava : 5 * 3 = 15 ∧ 3 * 5 = 15 ∧ ∀ x y : ℤ, 3 * (x - 5) + 5 * (y + 3) = 3 * x + 5 * y :=
  ⟨by norm_num, by norm_num, fun x y => by ring⟩

/-- Analogija: menjava iz (7, 2) da (2, 5).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#menjava-prva
besedilo: »$(7, 2)$ → zamenjaš $5$ avtobusnih za $3$ vlakovne → $(2, 5)$« -/
theorem menjava_prva : (7 - 5, 2 + 3) = (2, 5) ∧ 3 * 7 + 5 * 2 = 3 * 2 + 5 * 5 := by norm_num

/-- Bolj natančno: ax + by = c je v celih številih rešljiva natanko tedaj, ko D = gcd(a, b) deli c; vse rešitve dobimo iz
ene (x₀, y₀).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#natancno-resljivost
besedilo: »Enačba $ax + by = c$ ima celoštevilske rešitve natanko tedaj, ko $D$ deli $c$.« -/
theorem natancno_resljivost (a b c : ℤ) : (∃ x y : ℤ, a * x + b * y = c) ↔ (Int.gcd a b : ℤ) ∣ c := resljivost a b c

/-- Bolj natančno: formula za vse rešitve (a in b nista oba 0).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#natancno-vse
besedilo: »$$x = x_0 + \frac{b}{D}\,t, \qquad y = y_0 - \frac{a}{D}\,t,$$« -/
theorem natancno_vse (a b c x₀ y₀ : ℤ) (hab : a ≠ 0 ∨ b ≠ 0) (h₀ : a * x₀ + b * y₀ = c) (x y : ℤ) :
    a * x + b * y = c ↔ ∃ t : ℤ, x = x₀ + b / (Int.gcd a b : ℤ) * t ∧ y = y₀ - a / (Int.gcd a b : ℤ) * t :=
  vse_resitve a b c x₀ y₀ hab h₀ x y

example := natancno_vse 6 9 30 5 0 (by norm_num) (by norm_num) 2 2

/-- 3x + 5y = 31 ima 2 nenegativni rešitvi.
pomozno -/
theorem St_3_5_31 : St 3 5 31 = 2 := by
  have : {p : ℕ × ℕ | 3 * p.1 + 5 * p.2 = 31} = (({(7, 2), (2, 5)} : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
    ext ⟨x, y⟩; simp; omega
  rw [St, this, Set.ncard_coe_finset]; rfl

/-- Pomožno: pri tujih pozitivnih a, b in pozitivnem c se število nenegativnih rešitev od c/(ab) razlikuje največ za 1.
pomozno -/
theorem st_ocena (a b c : ℕ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) (hab : Int.gcd a b = 1) :
    |(St a b c : ℝ) - c / (a * b)| ≤ 1 := by
  obtain ⟨x₀, y₀, h₀⟩ := (natancno_resljivost a b c).2 (by rw [hab]; simp)
  have hv := (povzetek_korak a b c x₀ y₀ hab h₀).2.2
  have ha' : (0 : ℝ) < a := by exact_mod_cast ha
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have hc' : (0 : ℝ) < c := by exact_mod_cast hc
  have haz : (0 : ℤ) < a := by exact_mod_cast ha
  have hm : ∀ t : ℤ, t ∈ Set.Icc ⌈-(y₀ : ℝ) / a⌉ ⌊(x₀ : ℝ) / b⌋ ↔ 0 ≤ x₀ - b * t ∧ 0 ≤ y₀ + a * t := by
    intro t
    rw [Set.mem_Icc, Int.ceil_le, Int.le_floor, div_le_iff₀ ha', le_div_iff₀ hb', and_comm]
    refine and_congr ⟨fun h => ?_, fun h => ?_⟩ ⟨fun h => ?_, fun h => ?_⟩
    · have : t * (b : ℤ) ≤ x₀ := by exact_mod_cast h
      linarith
    · have : t * (b : ℤ) ≤ x₀ := by linarith
      exact_mod_cast this
    · have : -y₀ ≤ t * (a : ℤ) := by exact_mod_cast h
      linarith
    · have : -y₀ ≤ t * (a : ℤ) := by linarith
      exact_mod_cast this
  have hS : {p : ℕ × ℕ | a * p.1 + b * p.2 = c} = (fun t : ℤ => ((x₀ - b * t).toNat, (y₀ + a * t).toNat)) ''
      Set.Icc ⌈-(y₀ : ℝ) / a⌉ ⌊(x₀ : ℝ) / b⌋ := by
    ext ⟨x, y⟩
    constructor
    · intro h
      have h : a * x + b * y = c := h
      obtain ⟨t, h1, h2⟩ := (hv x y).1 (by exact_mod_cast h)
      refine ⟨t, (hm t).2 ⟨by omega, by omega⟩, ?_⟩
      simp only [← h1, ← h2, Int.toNat_natCast]
    · rintro ⟨t, ht, h⟩
      obtain ⟨h1, h2⟩ := (hm t).1 ht
      simp only [Prod.mk.injEq] at h
      have e := (hv x y).2 ⟨t, by omega, by omega⟩
      show a * x + b * y = c
      exact_mod_cast e
  have hi : Set.InjOn (fun t : ℤ => ((x₀ - b * t).toNat, (y₀ + a * t).toNat))
      (Set.Icc ⌈-(y₀ : ℝ) / a⌉ ⌊(x₀ : ℝ) / b⌋) := by
    intro s hs t ht h
    have h1 := ((hm s).1 hs).2
    have h2 := ((hm t).1 ht).2
    simp only [Prod.mk.injEq] at h
    have : (a : ℤ) * s = a * t := by omega
    exact mul_left_cancel₀ haz.ne' this
  have hN : St a b c = (⌊(x₀ : ℝ) / b⌋ + 1 - ⌈-(y₀ : ℝ) / a⌉).toNat := by
    rw [St, hS, hi.ncard_image, ← Finset.coe_Icc, Set.ncard_coe_finset, Int.card_Icc]
  have hq : (x₀ : ℝ) / b - -(y₀ : ℝ) / a = c / (a * b) := by
    have : (a : ℝ) * x₀ + b * y₀ = c := by exact_mod_cast h₀
    rw [← this]; field_simp; ring
  have hq0 : (0 : ℝ) < c / (a * b) := by positivity
  have u1 := Int.floor_le ((x₀ : ℝ) / b)
  have u2 := Int.lt_floor_add_one ((x₀ : ℝ) / b)
  have l1 := Int.le_ceil (-(y₀ : ℝ) / a)
  have l2 := Int.ceil_lt_add_one (-(y₀ : ℝ) / a)
  have hnn : 0 ≤ ⌊(x₀ : ℝ) / b⌋ + 1 - ⌈-(y₀ : ℝ) / a⌉ := by
    have : (-1 : ℝ) < ((⌊(x₀ : ℝ) / b⌋ + 1 - ⌈-(y₀ : ℝ) / a⌉ : ℤ) : ℝ) := by push_cast; linarith
    have : (-1 : ℤ) < ⌊(x₀ : ℝ) / b⌋ + 1 - ⌈-(y₀ : ℝ) / a⌉ := by exact_mod_cast this
    omega
  have hNr : (St a b c : ℝ) = ((⌊(x₀ : ℝ) / b⌋ + 1 - ⌈-(y₀ : ℝ) / a⌉ : ℤ) : ℝ) := by
    rw [hN]; exact_mod_cast Int.toNat_of_nonneg hnn
  rw [hNr, abs_le]
  push_cast
  constructor <;> linarith

example := st_ocena 3 5 31 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Bolj natančno: pri pozitivnih a, b ustreza pogojema x ≥ 0, y ≥ 0 le končno mnogo t; če je še c > 0 in D = 1, se število
nenegativnih rešitev od c/(ab) razlikuje največ za 1; pri 3x + 5y = 31 sta rešitvi 2, 31/15 pa je od 2 oddaljeno manj kot 0,1.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#natancno-koncno
besedilo: »Če so $a$, $b$ in $c$ pozitivni, pogoj $x \ge 0$, $y \ge 0$ omeji $t$ na končno mnogo vrednosti. Pri $D = 1$ je takrat nenegativnih rešitev približno $\dfrac{c}{ab}$, pri $3x + 5y = 31$ torej približno $2$.« -/
theorem natancno_koncno (a b x₀ y₀ : ℤ) (ha : 0 < a) (hb : 0 < b) :
    {t : ℤ | 0 ≤ x₀ + b / (Int.gcd a b : ℤ) * t ∧ 0 ≤ y₀ - a / (Int.gcd a b : ℤ) * t}.Finite ∧
    (∀ a b c : ℕ, 0 < a → 0 < b → 0 < c → Int.gcd a b = 1 → |(St a b c : ℝ) - c / (a * b)| ≤ 1) ∧
    St 3 5 31 = 2 ∧ |(31 / (3 * 5) : ℝ) - 2| < 0.1 := by
  refine ⟨?_, st_ocena, St_3_5_31, by rw [abs_lt]; constructor <;> norm_num⟩
  have hD : (0 : ℤ) < Int.gcd a b := by exact_mod_cast Int.gcd_pos_iff.2 (Or.inl ha.ne')
  have h1 : 0 < b / (Int.gcd a b : ℤ) := Int.ediv_pos_of_pos_of_dvd hb hD.le (Int.gcd_dvd_right ..)
  have h2 : 0 < a / (Int.gcd a b : ℤ) := Int.ediv_pos_of_pos_of_dvd ha hD.le (Int.gcd_dvd_left ..)
  refine (Set.finite_Icc (-|x₀|) |y₀|).subset ?_
  rintro t ⟨hx, hy⟩
  have hx0 := le_abs_self x₀
  have hy0 := le_abs_self y₀
  have hx1 := abs_nonneg x₀
  have hy1 := abs_nonneg y₀
  constructor
  · by_contra hc
    nlinarith
  · by_contra hc
    nlinarith

example := natancno_koncno 3 5 7 2 (by norm_num) (by norm_num)
example := (natancno_koncno 3 5 7 2 (by norm_num) (by norm_num)).2.1 3 5 31 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Bolj natančno: razcep enačbe iz primera 3.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#razcep-iz
besedilo: »Iz $xy - 2x - 2y = 0$ dobiš, ko obema stranema prišteješ $4$:« -/
theorem razcep_iz (x y : ℤ) : (x * y = 2 * x + 2 * y ↔ x * y - 2 * x - 2 * y = 0) ∧
    (x * y - 2 * x - 2 * y = 0 ↔ x * y - 2 * x - 2 * y + 4 = 4) := by
  constructor <;> constructor <;> intro h <;> linarith

/-- Bolj natančno: leva stran je (x − 2)(y − 2).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#razcep
besedilo-kratko: enačba v samostojni vrstici
besedilo: »$$(x - 2)(y - 2) = 4.$$« -/
theorem razcep (x y : ℤ) : x * y - 2 * x - 2 * y + 4 = (x - 2) * (y - 2) ∧
    (x * y - 2 * x - 2 * y = 0 ↔ (x - 2) * (y - 2) = 4) := by
  refine ⟨by ring, ?_⟩
  constructor <;> intro h <;> linear_combination h

/-- Bolj natančno: celi faktorji števila 4 in rešitve v naravnih številih.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#razcep-resitve
besedilo: »Zmnožek dveh celih števil je $4$: možnosti so $1 \cdot 4$, $2 \cdot 2$, $4 \cdot 1$ (negativni pari dajo $x \le 1$ ali $y \le 1$, kar ne ustreza). Dobiš $(3, 6)$, $(4, 4)$, $(6, 3)$.« -/
theorem razcep_resitve : (∀ u v : ℤ, u * v = 4 ↔ (u = 1 ∧ v = 4) ∨ (u = 2 ∧ v = 2) ∨ (u = 4 ∧ v = 1) ∨
      (u = -1 ∧ v = -4) ∨ (u = -2 ∧ v = -2) ∨ (u = -4 ∧ v = -1)) ∧
    (∀ x y : ℤ, ((x - 2) * (y - 2) = 4 ∧ x - 2 < 0) → x ≤ 1 ∧ y ≤ 1 ∧ ¬ (0 < x ∧ 0 < y)) ∧
    ∀ x y : ℤ, (0 < x ∧ 0 < y ∧ (x - 2) * (y - 2) = 4) ↔ (x = 3 ∧ y = 6) ∨ (x = 4 ∧ y = 4) ∨ (x = 6 ∧ y = 3) := by
  have key : ∀ u v : ℤ, u * v = 4 ↔ (u = 1 ∧ v = 4) ∨ (u = 2 ∧ v = 2) ∨ (u = 4 ∧ v = 1) ∨
      (u = -1 ∧ v = -4) ∨ (u = -2 ∧ v = -2) ∨ (u = -4 ∧ v = -1) := by
    intro u v
    constructor
    · intro h
      have hd : u ∣ 4 := ⟨v, h.symm⟩
      have h1 : u ≤ 4 := Int.le_of_dvd (by norm_num) hd
      have h2 : -u ≤ 4 := Int.le_of_dvd (by norm_num) ((neg_dvd).2 hd)
      have h3 : -4 ≤ u := by omega
      interval_cases u <;> omega
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
  refine ⟨key, ?_, ?_⟩
  · rintro x y ⟨h, hx⟩
    rw [key] at h
    omega
  · intro x y
    rw [key]
    omega

example := razcep_resitve.2.1 1 (-2) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: par (12, −1) reši enačbo, a ni nenegativen.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-negativno
besedilo: »$36 - 5 = 31$ drži, a negativno število vozovnic nima smisla.« -/
theorem kviz_negativno : (3 : ℤ) * 12 + 5 * (-1) = 36 - 5 ∧ (36 : ℤ) - 5 = 31 ∧ ¬ (0 : ℤ) ≤ -1 := by norm_num

/-- Kviz 1: par (5, 3) da 30.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-trideset
besedilo-kratko: račun v povratni informaciji
besedilo: »$15 + 15 = 30$, ne $31$.« -/
theorem kviz_trideset : 3 * 5 + 5 * 3 = 15 + 15 ∧ 15 + 15 = 30 ∧ 30 ≠ 31 := by norm_num

/-- Kviz 1: par (2, 5).
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-par
besedilo: »$3 \cdot 2 + 5 \cdot 5 = 6 + 25 = 31$, obe števili sta celi in nenegativni.« -/
theorem kviz_par : (3 : ℤ) * 2 + 5 * 5 = 6 + 25 ∧ (6 : ℤ) + 25 = 31 ∧ (0 : ℤ) ≤ 2 ∧ (0 : ℤ) ≤ 5 := by norm_num

/-- 6x + 9y = 31 nima rešitev.
pomozno -/
theorem St_6_9_31 : St 6 9 31 = 0 := by
  have : {p : ℕ × ℕ | 6 * p.1 + 9 * p.2 = 31} = ∅ := by
    ext ⟨x, y⟩; simp; omega
  rw [St, this, Set.ncard_empty]

/-- x + y = 4 ima 5 nenegativnih rešitev.
pomozno -/
theorem St_1_1_4 : St 1 1 4 = 5 := by
  have : {p : ℕ × ℕ | 1 * p.1 + 1 * p.2 = 4} =
      (({(0, 4), (1, 3), (2, 2), (3, 1), (4, 0)} : Finset (ℕ × ℕ)) : Set (ℕ × ℕ)) := by
    ext ⟨x, y⟩; simp; omega
  rw [St, this, Set.ncard_coe_finset]; rfl

/-- Kviz 2: A nima rešitev.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-a
besedilo: »A nima nobene rešitve: leva stran je deljiva s $3$, $31$ pa ne.« -/
theorem kviz_a : St 6 9 31 = 0 ∧ (∀ x y : ℕ, 3 ∣ 6 * x + 9 * y) ∧ ¬ 3 ∣ 31 :=
  ⟨St_6_9_31, fun x y => by omega, by norm_num⟩

/-- Kviz 2: pri x + y = 4 ustreza natanko vsak x od 0 do 4.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-c
besedilo: »Pri $x + y = 4$ ustreza vsak $x$ od $0$ do $4$, to je $5$ rešitev.« -/
theorem kviz_c : (∀ x : ℕ, (∃ y : ℕ, x + y = 4) ↔ x ≤ 4) ∧ St 1 1 4 = 5 :=
  ⟨fun x => ⟨fun ⟨y, h⟩ => by omega, fun h => ⟨4 - x, by omega⟩⟩, St_1_1_4⟩

/-- Kviz 2: B in C.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-b-c
besedilo: »B ima le $2$ rešitvi, C pa $5$.« -/
theorem kviz_b_c : St 3 5 31 = 2 ∧ St 1 1 4 = 5 := ⟨St_3_5_31, St_1_1_4⟩

/-- Kviz 2: števila rešitev vseh treh enačb.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-a-b-c
besedilo: »A: $0$ rešitev, B: $2$ rešitvi, C: $5$ rešitev.« -/
theorem kviz_a_b_c : St 6 9 31 = 0 ∧ St 3 5 31 = 2 ∧ St 1 1 4 = 5 ∧ 0 < 2 ∧ 2 < 5 :=
  ⟨St_6_9_31, St_3_5_31, St_1_1_4, by norm_num, by norm_num⟩

/-- Kviz 3 (splošno): če desno stran enačbe 3x + 5y = c povečamo za 15, dobimo natanko eno novo rešitev.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-paket
besedilo: »En paket prinese eno novo rešitev.« -/
theorem kviz_paket (c : ℕ) : St 3 5 (c + 15) = St 3 5 c + 1 := by
  have hfin : {p : ℕ × ℕ | 3 * p.1 + 5 * p.2 = c}.Finite := by
    refine ((Finset.range (c + 1) ×ˢ Finset.range (c + 1)).finite_toSet).subset ?_
    rintro ⟨x, y⟩ h
    simp only [Set.mem_ofPred_eq] at h
    simp only [Finset.coe_product, Set.mem_prod, Finset.mem_coe, Finset.mem_range]
    omega
  have hinj : Function.Injective (fun p : ℕ × ℕ => (p.1 + 5, p.2)) := by
    rintro ⟨x, y⟩ ⟨u, v⟩ h
    simp only [Prod.mk.injEq] at h ⊢
    omega
  have hset : {p : ℕ × ℕ | 3 * p.1 + 5 * p.2 = c + 15} =
      insert (2 * c % 5, (c + 15 - 3 * (2 * c % 5)) / 5)
        ((fun p : ℕ × ℕ => (p.1 + 5, p.2)) '' {p : ℕ × ℕ | 3 * p.1 + 5 * p.2 = c}) := by
    ext ⟨x, y⟩
    simp only [Set.mem_ofPred_eq, Set.mem_insert_iff, Prod.mk.injEq, Set.mem_image, Prod.exists]
    constructor
    · intro h
      by_cases hx : x < 5
      · left; omega
      · right; exact ⟨x - 5, y, by omega, by omega, rfl⟩
    · rintro (⟨hx, hy⟩ | ⟨u, v, h, rfl, rfl⟩) <;> omega
  rw [St, St, hset, Set.ncard_insert_of_notMem _ (hfin.image _), Set.ncard_image_of_injective _ hinj]
  simp only [Set.mem_image, Set.mem_ofPred_eq, Prod.mk.injEq, Prod.exists, not_exists, not_and]
  intro u v _ hu
  omega

/-- Kviz 3: rast števila rešitev; 46 ni dvakrat 31.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-rast
besedilo: »$46$ ni dvakrat $31$, in število rešitev raste z zneskom le počasi, za eno na vsakih $15$ €.« -/
theorem kviz_rast : 46 ≠ 2 * 31 ∧ ∀ c k : ℕ, St 3 5 (c + 15 * k) = St 3 5 c + k := by
  refine ⟨by norm_num, fun c k => ?_⟩
  induction k with
  | zero => rfl
  | succ k ih => rw [show c + 15 * (k + 1) = c + 15 * k + 15 by ring, kviz_paket, ih, add_assoc]

/-- Kviz 3: rešitve 3x + 5y = 46.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-46
besedilo: »Rešitve so $(12, 2)$, $(7, 5)$, $(2, 8)$: tri namesto dveh.« -/
theorem kviz_46 : (∀ x y : ℕ, 3 * x + 5 * y = 46 ↔ (x = 12 ∧ y = 2) ∨ (x = 7 ∧ y = 5) ∨ (x = 2 ∧ y = 8)) ∧
    St 3 5 46 = 3 ∧ St 3 5 31 = 2 := by
  refine ⟨fun x y => by omega, ?_, St_3_5_31⟩
  have := kviz_paket 31
  rw [St_3_5_31] at this
  exact this

/-- Kviz 4: možnost y = 5, x = 2 in meja y ≤ 6.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-hostel-meja
besedilo: »Verjetno si izpustil zadnjo možnost $y = 5$, $x = 2$. Iz $6y \le 38$ sledi $y \le 6$, zato preveri vse $y$ do $6$.« -/
theorem kviz_hostel_meja : 4 * 2 + 6 * 5 = 38 ∧ (∀ x y : ℕ, 4 * x + 6 * y = 38 → y ≤ 5) ∧ ∀ y : ℕ, 6 * y ≤ 38 ↔ y ≤ 6 :=
  ⟨by norm_num, fun x y h => by omega, fun y => by omega⟩

example := kviz_hostel_meja.2.1 2 5 (by norm_num)

/-- Kviz 4: hostel, vse tri rešitve.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-hostel
besedilo: »$4x + 6y = 38$ oziroma $2x + 3y = 19$. $y$ mora biti lih: $y = 1, 3, 5$ da $x = 8, 5, 2$.« -/
theorem kviz_hostel (x y : ℕ) : (4 * x + 6 * y = 38 ↔ 2 * x + 3 * y = 19) ∧ (2 * x + 3 * y = 19 → y % 2 = 1) ∧
    (2 * x + 3 * y = 19 ↔ (y = 1 ∧ x = 8) ∨ (y = 3 ∧ x = 5) ∨ (y = 5 ∧ x = 2)) := by omega

example := (kviz_hostel 8 1).2.1 (by norm_num)

/-- Kviz 5: prva rešitev ima 12 etap.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-pot-prva
besedilo: »To je prva najdena rešitev ($10$ kratkih in $2$ dolgi).« -/
theorem kviz_pot_prva : 5 * 10 + 8 * 2 = 66 ∧ 10 + 2 = 12 := by norm_num

/-- Kviz 5: 66 : 8 zaokroženo da 8, 8 · 8 = 64.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-pot-zaokrozeno
besedilo: »$66 : 8$ zaokroženo da $8$, a $8 \cdot 8 = 64$, ne $66$.« -/
theorem kviz_pot_zaokrozeno : round ((66 : ℚ) / 8) = 8 ∧ 8 * 8 = 64 ∧ 64 ≠ 66 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [round_eq, Int.floor_eq_iff]
  norm_num

/-- Kviz 5: vse rešitve in najmanjše število etap 9.
trditev: MAT-TEK-OS/enacbe-s-celostevilskimi-resitvami#kviz-pot
besedilo: »$5x + 8y = 66$ ima rešitvi $(10, 2)$ in $(2, 7)$. Druga ima $2 + 7 = 9$ etap.« -/
theorem kviz_pot : (∀ x y : ℕ, 5 * x + 8 * y = 66 ↔ (x = 10 ∧ y = 2) ∨ (x = 2 ∧ y = 7)) ∧ 2 + 7 = 9 ∧
    IsLeast {n : ℕ | ∃ x y : ℕ, 5 * x + 8 * y = 66 ∧ n = x + y} 9 := by
  refine ⟨fun x y => by omega, by norm_num, ⟨2, 7, by norm_num, by norm_num⟩, ?_⟩
  rintro n ⟨x, y, h, rfl⟩
  omega

end Evklid.Lekcije.MAT_TEK_OS.EnacbeSCelostevilskimiResitvami
