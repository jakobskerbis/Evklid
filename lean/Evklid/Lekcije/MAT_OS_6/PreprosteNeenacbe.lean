/-
vir: content/lessons/MAT-OS-6/preproste-neenacbe.md
sha256: 2e187a585f6920ecf9b73fcd8971d4c5f39f9f6dcaed444d8b23678775266592
Model: neznanka je naravno število, x ≥ 1 (kot v lekciji, brez ničle); `R p` je množica naravnih rešitev pogoja p.
Množice s tremi pikami so poltraki, npr. {8, 9, 10, …} = `Set.Ici 8`. Neenačba z deljenjem x : 3 ≤ 8 je mišljena z
realnim količnikom. Splošne trditve o meji in strani so za strogo monotone (naraščajoče ali padajoče) realne funkcije;
leve strani iz lekcije (x + a, a·x, x : a za pozitiven a) so naraščajoče. Enote (km, m, ure, osebe) so izpuščene.
Ni v Leanu: definicija neenačbe, množice rešitev in branje znakov < in > (zapis; za ≤ in ≥ je dokazano, da
pomenita »ne več kot« in »ne manj kot«); mamljiva bližnjica z enačbo kot besedilo (dokazano je, zakaj ne zadošča); risba premice s krožci in simulacija kot orodje; zgodbe; navodila
(»mejo vedno vstavi in preveri«); besedila nalog, glave tabel in ponujeni odgovori kvizov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_6.PreprosteNeenacbe

/-- Množica naravnih rešitev (x = 1, 2, 3, …) pogoja p. -/
def R (p : ℕ → Prop) : Set ℕ := {x | 1 ≤ x ∧ p x}

/-! ## Razlaga 1–3 -/

/-- Naravne rešitve x + 2 ≤ 9 so 1, …, 7.
pomozno -/
theorem kombi : R (fun x => x + 2 ≤ 9) = {1, 2, 3, 4, 5, 6, 7} := by
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Naravne rešitve x + 2 < 9 so 1, …, 6.
pomozno -/
theorem kombi_manj : R (fun x => x + 2 < 9) = {1, 2, 3, 4, 5, 6} := by
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Naravne rešitve x + 3 > 10 so 8, 9, 10, …
pomozno -/
theorem nad_sedem : R (fun x => x + 3 > 10) = Set.Ici 8 := by
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_Ici]
  omega

/-- Razlaga 1: enačba x + 2 = 9 ima eno samo rešitev, 7, in to je meja: x + 2 ≤ 9 natanko za x ≤ 7; pogoj »največ 9« ima
zato še druge rešitve (npr. 5).
trditev: MAT-OS-6/preproste-neenacbe#mamljiva-bliznjica
besedilo: »Enačba nam je dala mejo, ne vseh odgovorov.« -/
theorem mamljiva_bliznjica (x : ℕ) : (x + 2 = 9 ↔ x = 7) ∧ (x + 2 ≤ 9 ↔ x ≤ 7) ∧ 5 + 2 ≤ 9 ∧ 5 ≠ 7 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩ <;> omega

/-- Razlaga 1: 7 je največja rešitev, ni pa edina (3 + 2 = 5, 5 + 2 = 7, 7 + 2 = 9 so največ 9, 8 + 2 = 10 ni).
trditev: MAT-OS-6/preproste-neenacbe#sedem-najvecji
besedilo: »Število $7$ ni edini odgovor, je le **največji**.« -/
theorem sedem_najvecji : IsGreatest (R (fun x => x + 2 ≤ 9)) 7 ∧ 3 ∈ R (fun x => x + 2 ≤ 9) ∧
    5 ∈ R (fun x => x + 2 ≤ 9) ∧ 8 ∉ R (fun x => x + 2 ≤ 9) := by
  rw [kombi]
  refine ⟨⟨by simp, ?_⟩, by simp, by simp, by simp⟩
  intro x hx
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hx
  omega

/-- Razlaga 2: »največ 9« (torej ne več kot 9) je isto kot ≤ 9, to je manjše od 9 ali enako 9.
trditev: MAT-OS-6/preproste-neenacbe#najvec-9
besedilo: »Pogoj »največ $9$« zapišemo z znakom $\le$ (manjše ali enako):« -/
theorem najvec_9 (n : ℕ) : (¬ n > 9 ↔ n ≤ 9) ∧ (n ≤ 9 ↔ n < 9 ∨ n = 9) := ⟨not_lt, le_iff_lt_or_eq⟩

/-- Razlaga 2: množica naravnih rešitev neenačbe x + 2 ≤ 9.
trditev: MAT-OS-6/preproste-neenacbe#kombi
besedilo: »Za kombi je množica rešitev $\{1, 2, 3, 4, 5, 6, 7\}$.« -/
theorem kombi_mnozica : R (fun x => x + 2 ≤ 9) = {1, 2, 3, 4, 5, 6, 7} := kombi

/-- Razlaga 3 (tabela): a ≤ b pomeni manjše ali enako, to je »ne več kot b« (največ b).
trditev: MAT-OS-6/preproste-neenacbe#znak-najvec
besedilo: »| $\le$ | je manjše ali enako | največ |« -/
theorem znak_najvec (a b : ℝ) : (a ≤ b ↔ a < b ∨ a = b) ∧ (a ≤ b ↔ ¬ a > b) := ⟨le_iff_lt_or_eq, not_lt.symm⟩

/-- Razlaga 3 (tabela): a ≥ b pomeni večje ali enako, to je »ne manj kot b« (vsaj b).
trditev: MAT-OS-6/preproste-neenacbe#znak-vsaj
besedilo: »| $\ge$ | je večje ali enako | vsaj, najmanj |« -/
theorem znak_vsaj (a b : ℝ) : (a ≥ b ↔ a > b ∨ a = b) ∧ (a ≥ b ↔ ¬ a < b) :=
  ⟨by rw [ge_iff_le, le_iff_lt_or_eq, eq_comm (a := b)], not_lt.symm⟩

/-- Razlaga 3: če je m meja (leva stran f(m) je enaka desni c), je m rešitev pri ≤ in ≥, pri < in > ne.
trditev: MAT-OS-6/preproste-neenacbe#meja-spada
besedilo: »Pri $\le$ in $\ge$ meja **spada** med rešitve, pri $<$ in $>$ ne.« -/
theorem meja_spada (f : ℝ → ℝ) (m c : ℝ) (h : f m = c) :
    m ∈ {x | f x ≤ c} ∧ m ∈ {x | f x ≥ c} ∧ m ∉ {x | f x < c} ∧ m ∉ {x | f x > c} := by
  subst h
  exact ⟨le_refl (f m), le_refl (f m), lt_irrefl (f m), lt_irrefl (f m)⟩

example := meja_spada (fun x => x + 2) 7 9 (by norm_num)

/-- Razlaga 3 (premisli): pri x + 2 < 9 število 7 ni rešitev (9 < 9 ne drži), rešitve so 1, …, 6.
trditev: MAT-OS-6/preproste-neenacbe#manj-kot-9
besedilo: »Ne. Zdaj je pogoj $x + 2 < 9$. Pri $x = 7$ dobimo $9 < 9$, kar ne drži. Rešitve so $1, 2, 3, 4, 5, 6$.« -/
theorem manj_kot_9 : 7 + 2 = 9 ∧ ¬ (9 < 9) ∧ 7 ∉ R (fun x => x + 2 < 9) ∧
    R (fun x => x + 2 < 9) = {1, 2, 3, 4, 5, 6} := by
  refine ⟨by norm_num, by norm_num, ?_, kombi_manj⟩
  rw [kombi_manj]
  simp

/-! ## Razlaga 4–6: meja, stran, število rešitev -/

/-- Razlaga 4: meja pri x + 3 > 10 je 7; 5 + 3 = 8 > 10 ne drži, 8 + 3 = 11 > 10 drži; x + 3 > 10 natanko za x > 7.
trditev: MAT-OS-6/preproste-neenacbe#druga-past
besedilo: »Pri $x + 3 > 10$ je meja $7$ (ker je $7 + 3 = 10$). Kdor rešitve kar avtomatsko išče pod mejo, se zmoti: $5 + 3 = 8$, in $8 > 10$ ne drži. Prava stran je nad mejo: $8 + 3 = 11 > 10$.« -/
theorem druga_past (x : ℕ) : 7 + 3 = 10 ∧ 5 + 3 = 8 ∧ ¬ (8 > 10) ∧ 8 + 3 = 11 ∧ 11 > 10 ∧ (x + 3 > 10 ↔ x > 7) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  omega

/-- Razlaga 5, korak 2: za strogo monotono levo stran f z mejo m zadošča en preizkus t < m: če neenačba pri t drži, so
rešitve natanko števila pod mejo, sicer natanko števila nad mejo (dokazano za < in >).
trditev: MAT-OS-6/preproste-neenacbe#stran
besedilo: »Vstavi eno število, ki je manjše od meje. Če neenačba drži, so rešitve pod mejo, sicer nad njo.« -/
theorem stran {f : ℝ → ℝ} {m t : ℝ} (hf : StrictMono f ∨ StrictAnti f) (ht : t < m) :
    (f t < f m → ∀ x, f x < f m ↔ x < m) ∧ (¬ f t < f m → ∀ x, f x < f m ↔ m < x) ∧
      (f t > f m → ∀ x, f x > f m ↔ x < m) ∧ (¬ f t > f m → ∀ x, f x > f m ↔ m < x) := by
  rcases hf with hf | hf
  · have h := hf ht
    exact ⟨fun _ x => hf.lt_iff_lt, fun h' => absurd h h', fun h' => absurd h h'.not_gt, fun _ x => hf.lt_iff_lt⟩
  · have h := hf ht
    exact ⟨fun h' => absurd h h'.not_gt, fun _ x => hf.lt_iff_gt, fun _ x => hf.lt_iff_gt, fun h' => absurd h h'⟩

example := (stran (f := fun x => x + 2) (m := 7) (t := 1)
  (Or.inl fun a b h => by dsimp only; linarith) (by norm_num)).1 (by norm_num) 5
example := (stran (f := fun x => x + 3) (m := 7) (t := 5)
  (Or.inl fun a b h => by dsimp only; linarith) (by norm_num)).2.2.2 (by norm_num) 8

/-- Razlaga 5, korak 3: meja f(m) = c izpolni ≤ in ≥, ne pa < in >.
trditev: MAT-OS-6/preproste-neenacbe#meja-sama
besedilo: »**Meja sama.** Pri $\le$ in $\ge$ jo vzemi zraven, pri $<$ in $>$ ne.« -/
theorem meja_sama (f : ℝ → ℝ) (m c : ℝ) (h : f m = c) : f m ≤ c ∧ f m ≥ c ∧ ¬ f m < c ∧ ¬ f m > c :=
  ⟨h.le, h.ge, h.not_lt, h.not_gt⟩

example := meja_sama (fun x => x + 3) 7 10 (by norm_num)

/-- Razlaga 5 (simulacija): pri x + 2 ≤ 8 sta 5 in 6 rešitvi, 7 ne več.
trditev: MAT-OS-6/preproste-neenacbe#simulacija
besedilo: »Premikaj »preizkusi x« od $5$ do $7$ in beri, kdaj se izpis zamenja iz »je rešitev« v »ni rešitev«.« -/
theorem simulacija : 5 + 2 ≤ 8 ∧ 6 + 2 ≤ 8 ∧ ¬ (7 + 2 ≤ 8) ∧ ∀ x : ℝ, x + 2 ≤ 8 ↔ x ≤ 6 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun x => ?_⟩
  constructor <;> intro h <;> linarith

/-- Razlaga 6: naravnih števil pod mejo m (z mejo ali brez) je končno mnogo, nad mejo neskončno mnogo.
trditev: MAT-OS-6/preproste-neenacbe#koncno-neskoncno
besedilo: »Če so rešitve pod mejo, jih je med naravnimi števili končno mnogo, saj se ustavimo pri $1$. Če so nad mejo, jih je neskončno mnogo.« -/
theorem koncno_neskoncno (m : ℝ) :
    (R (fun x => (x : ℝ) ≤ m)).Finite ∧ (R (fun x => (x : ℝ) < m)).Finite ∧
      (R (fun x => (x : ℝ) > m)).Infinite ∧ (R (fun x => (x : ℝ) ≥ m)).Infinite := by
  have h1 : (R (fun x => (x : ℝ) ≤ m)).Finite :=
    (Set.finite_Iic ⌊m⌋₊).subset fun x hx => Nat.le_floor hx.2
  have h2 : (R (fun x => (x : ℝ) > m)).Infinite := by
    refine (Set.Ici_infinite (⌈m⌉₊ + 1)).mono fun x hx => ?_
    have hx' : ⌈m⌉₊ + 1 ≤ x := hx
    exact ⟨by omega, Nat.lt_of_ceil_lt hx'⟩
  have h3 : R (fun x => (x : ℝ) < m) ⊆ R (fun x => (x : ℝ) ≤ m) := fun _ hx => ⟨hx.1, le_of_lt hx.2⟩
  have h4 : R (fun x => (x : ℝ) > m) ⊆ R (fun x => (x : ℝ) ≥ m) := fun _ hx => ⟨hx.1, le_of_lt hx.2⟩
  exact ⟨h1, h1.subset h3, h2, h2.mono h4⟩

/-- Razlaga 6 (premisli): z vsako rešitvijo x + 3 > 10 je rešitev tudi x + 1, zato največje ni; rešitve so 8, 9, 10, …
trditev: MAT-OS-6/preproste-neenacbe#ni-najvecje
besedilo: »Nima. Za vsako rešitev je tudi naslednje število rešitev, ker je $x + 3$ še večje. Zato pišemo $\{8, 9, 10, \dots\}$.« -/
theorem ni_najvecje : (∀ x ∈ R (fun x => x + 3 > 10), x + 1 ∈ R (fun x => x + 3 > 10)) ∧
    (¬ ∃ m, IsGreatest (R (fun x => x + 3 > 10)) m) ∧ R (fun x => x + 3 > 10) = Set.Ici 8 := by
  rw [nad_sedem]
  have h : ∀ x ∈ Set.Ici 8, x + 1 ∈ Set.Ici 8 := fun x hx => le_trans (Set.mem_Ici.mp hx) (Nat.le_succ x)
  refine ⟨h, ?_, rfl⟩
  rintro ⟨m, hm, hmax⟩
  have := hmax (h m hm)
  omega

example := ni_najvecje.1 8 ⟨by norm_num, by norm_num⟩

/-! ## Rešeni primeri -/

/-- Primer 1 (formula): x + 5 = 12 natanko za x = 7; 7 ne izpolni x + 5 < 12.
trditev: MAT-OS-6/preproste-neenacbe#primer-1-formula
besedilo: »Meja je rešitev enačbe $x + 5 = 12$. Znak $<$ meje ne vključuje.« -/
theorem primer1_formula (x : ℕ) : (x + 5 = 12 ↔ x = 7) ∧ ¬ (7 + 5 < 12) ∧ (x + 5 < 12 ↔ x < 7) := by
  omega

/-- Primer 1, korak 1.
trditev: MAT-OS-6/preproste-neenacbe#primer-1-meja
besedilo: »Meja: $x = 12 - 5 = 7$, ker je odštevanje obratno seštevanju.« -/
theorem primer1_meja (x a b : ℝ) : (x + a = b ↔ x = b - a) ∧ (12 - 5 : ℝ) = 7 := ⟨eq_sub_iff_add_eq.symm, by norm_num⟩

/-- Primer 1, korak 2: 1 + 5 = 6 < 12; rešitve so natanko pod mejo 7.
trditev: MAT-OS-6/preproste-neenacbe#primer-1-stran
besedilo: »Stran: pri $x = 1$ je $1 + 5 = 6 < 12$, drži. Rešitve so pod mejo.« -/
theorem primer1_stran (x : ℕ) : 1 + 5 = 6 ∧ 6 < 12 ∧ (x + 5 < 12 ↔ x < 7) := by omega

/-- Primer 1, korak 3: 12 < 12 ne drži; zadnja (največja) rešitev je 6, 6 + 5 = 11 < 12.
trditev: MAT-OS-6/preproste-neenacbe#primer-1-meja-sama
besedilo: »Meja sama: $7 + 5 = 12 < 12$ ne drži, zato $7$ ni rešitev. Zadnja rešitev je $6$, saj je $6 + 5 = 11 < 12$.« -/
theorem primer1_meja_sama : 7 + 5 = 12 ∧ ¬ (12 < 12) ∧ 7 ∉ R (fun x => x + 5 < 12) ∧ 6 + 5 = 11 ∧ 11 < 12 ∧
    IsGreatest (R (fun x => x + 5 < 12)) 6 := by
  refine ⟨by norm_num, by norm_num, fun h => ?_, by norm_num, by norm_num, ⟨⟨by norm_num, by norm_num⟩, ?_⟩⟩
  · have := h.2
    norm_num at this
  · rintro x ⟨_, hx⟩
    omega

/-- Primer 1: naravne rešitve x + 5 < 12.
trditev: MAT-OS-6/preproste-neenacbe#primer-1
besedilo: »Odgovor: množica rešitev je $\{1, 2, 3, 4, 5, 6\}$.« -/
theorem primer1 : R (fun x => x + 5 < 12) = {1, 2, 3, 4, 5, 6} := by
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Primer 2 (formula): »vsaj 7« (ne manj kot 7) je x + 4 ≥ 7.
trditev: MAT-OS-6/preproste-neenacbe#primer-2-formula
besedilo: »»Vsaj« pomeni $\ge$: $x + 4 \ge 7$« -/
theorem primer2_formula (x : ℕ) : ¬ x + 4 < 7 ↔ x + 4 ≥ 7 := not_lt

/-- Primer 2, korak 1.
trditev: MAT-OS-6/preproste-neenacbe#primer-2-meja
besedilo: »1. Meja: $x = 7 - 4 = 3$.« -/
theorem primer2_meja (x : ℝ) : (x + 4 = 7 ↔ x = 7 - 4) ∧ (7 - 4 : ℝ) = 3 := ⟨eq_sub_iff_add_eq.symm, by norm_num⟩

/-- Primer 2, korak 2: 1 + 4 = 5 ≥ 7 ne drži; vsaka rešitev je 3 ali več.
trditev: MAT-OS-6/preproste-neenacbe#primer-2-stran
besedilo: »Stran: pri $x = 1$ je $1 + 4 = 5$, in $5 \ge 7$ ne drži. Rešitve so nad mejo.« -/
theorem primer2_stran (x : ℕ) : 1 + 4 = 5 ∧ ¬ (5 ≥ 7) ∧ (x + 4 ≥ 7 ↔ x ≥ 3) := by omega

/-- Primer 2, korak 3: 3 + 4 = 7 ≥ 7.
trditev: MAT-OS-6/preproste-neenacbe#primer-2-meja-sama
besedilo: »Meja sama: $3 + 4 = 7 \ge 7$ drži, ker znak $\ge$ dovoli enakost. Število $3$ je rešitev.« -/
theorem primer2_meja_sama : 3 + 4 = 7 ∧ 7 ≥ 7 ∧ 3 ∈ R (fun x => x + 4 ≥ 7) :=
  ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 2: naravne rešitve x + 4 ≥ 7 so 3, 4, 5, …; najmanjša je 3.
trditev: MAT-OS-6/preproste-neenacbe#primer-2
besedilo: »Odgovor: pred njimi so še vsaj $3$ postanki, množica rešitev je $\{3, 4, 5, \dots\}$.« -/
theorem primer2 : R (fun x => x + 4 ≥ 7) = Set.Ici 3 ∧ IsLeast (R (fun x => x + 4 ≥ 7)) 3 := by
  have h : R (fun x => x + 4 ≥ 7) = Set.Ici 3 := by
    ext x
    simp only [R, Set.mem_ofPred_eq, Set.mem_Ici]
    omega
  exact ⟨h, by rw [h]; exact isLeast_Ici⟩

/-- Primer 3 (formula): x dni po 25 km je 25·x km; »vsaj 110« (ne manj) je 25·x ≥ 110.
trditev: MAT-OS-6/preproste-neenacbe#primer-3-formula
besedilo: »V $x$ dneh prevozijo $25 \cdot x$ kilometrov, to mora biti vsaj pot: $25 \cdot x \ge 110$« -/
theorem primer3_formula (x : ℕ) : (List.replicate x 25).sum = 25 * x ∧ (¬ 25 * x < 110 ↔ 25 * x ≥ 110) :=
  ⟨by simp [mul_comm], not_lt⟩

/-- Primer 3, korak 1: 25·x = 110 natanko za x = 110 : 25 = 4,4, kar ni naravno število.
trditev: MAT-OS-6/preproste-neenacbe#primer-3-meja
besedilo: »Meja: $x = 110 : 25 = 4{,}4$. Meja ni naravno število, zato jo moramo pozorno obravnavati.« -/
theorem primer3_meja (x : ℝ) : (25 * x = 110 ↔ x = 110 / 25) ∧ (110 / 25 : ℝ) = 4.4 ∧
    ¬ ∃ n : ℕ, (n : ℝ) = 4.4 := by
  refine ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num, ?_⟩
  rintro ⟨n, hn⟩
  have h : (5 * n : ℝ) = 22 := by rw [hn]; norm_num
  have h' : 5 * n = 22 := by exact_mod_cast h
  omega

/-- Primer 3, korak 2: 25·4 = 100 ni vsaj 110, 25·5 = 125 je.
trditev: MAT-OS-6/preproste-neenacbe#primer-3-soseda
besedilo: »Preverimo naravni števili ob meji: $25 \cdot 4 = 100$, in $100 \ge 110$ ne drži. $25 \cdot 5 = 125$, in $125 \ge 110$ drži.« -/
theorem primer3_soseda : 25 * 4 = 100 ∧ ¬ (100 ≥ 110) ∧ 25 * 5 = 125 ∧ 125 ≥ 110 := by norm_num

/-- Naravne rešitve 25·x ≥ 110 so 5, 6, 7, …
pomozno -/
theorem kolesarji : R (fun x => 25 * x ≥ 110) = Set.Ici 5 := by
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_Ici]
  omega

/-- Primer 3, korak 3: množica rešitev {5, 6, 7, …}; v 4 dneh ostane 110 − 100 = 10.
trditev: MAT-OS-6/preproste-neenacbe#primer-3-mnozica
besedilo: »Rešitve so nad mejo: $\{5, 6, 7, \dots\}$.« -/
theorem primer3_mnozica : R (fun x => 25 * x ≥ 110) = Set.Ici 5 ∧ 110 - 25 * 4 = 10 := ⟨kolesarji, by norm_num⟩

/-- Primer 3: najmanjše število dni je 5.
trditev: MAT-OS-6/preproste-neenacbe#primer-3
besedilo: »Odgovor: kolesarji potrebujejo najmanj $5$ dni.« -/
theorem primer3 : IsLeast (R (fun x => 25 * x ≥ 110)) 5 := by
  rw [kolesarji]
  exact isLeast_Ici

/-- Pomožno: x : 3 ≤ 8 natanko za x ≤ 24 (naravni x, realni količnik).
pomozno -/
theorem tretjina (x : ℕ) : ((x : ℝ) / 3 ≤ 8 ↔ x ≤ 24) := by
  rw [div_le_iff₀ (by norm_num), show (8 * 3 : ℝ) = ((24 : ℕ) : ℝ) by norm_num, Nat.cast_le]

/-- Primer 4 (formula): trije enaki dnevi po x : 3 dajo skupaj x; »ne več kot 8« je x : 3 ≤ 8.
trditev: MAT-OS-6/preproste-neenacbe#primer-4-formula
besedilo: »Na dan prehodi $x : 3$ kilometrov: $x : 3 \le 8$« -/
theorem primer4_formula (x : ℝ) : x / 3 + x / 3 + x / 3 = x ∧ (¬ x / 3 > 8 ↔ x / 3 ≤ 8) := ⟨by ring, not_lt⟩

/-- Primer 4, korak 1: x : 3 = 8 natanko za x = 8·3 = 24.
trditev: MAT-OS-6/preproste-neenacbe#primer-4-meja
besedilo: »Meja: iz $x : 3 = 8$ dobimo $x = 8 \cdot 3 = 24$, ker je množenje obratno deljenju.« -/
theorem primer4_meja (x : ℝ) : (x / 3 = 8 ↔ x = 8 * 3) ∧ (8 * 3 : ℝ) = 24 := ⟨div_eq_iff (by norm_num), by norm_num⟩

/-- Primer 4, korak 2: 3 : 3 = 1 ≤ 8; rešitve so pod mejo 24.
trditev: MAT-OS-6/preproste-neenacbe#primer-4-stran
besedilo: »Stran: pri $x = 3$ je $3 : 3 = 1 \le 8$, drži. Rešitve so pod mejo.« -/
theorem primer4_stran (x : ℝ) : (3 / 3 : ℝ) = 1 ∧ (1 : ℝ) ≤ 8 ∧ (x / 3 ≤ 8 ↔ x ≤ 24) := by
  refine ⟨by norm_num, by norm_num, ⟨fun h => by linarith, fun h => by linarith⟩⟩

/-- Primer 4: 24 : 3 = 8 ≤ 8; naravne rešitve x : 3 ≤ 8 so 1, …, 24, največja je 24.
trditev: MAT-OS-6/preproste-neenacbe#primer-4
besedilo: »Je, ker je $24 : 3 = 8 \le 8$.« -/
theorem primer4 : (24 / 3 : ℝ) = 8 ∧ (8 : ℝ) ≤ 8 ∧ R (fun x => (x : ℝ) / 3 ≤ 8) = Set.Icc 1 24 ∧
    IsGreatest (R (fun x => (x : ℝ) / 3 ≤ 8)) 24 := by
  have h : R (fun x => (x : ℝ) / 3 ≤ 8) = Set.Icc 1 24 := by
    ext x
    simp only [R, Set.mem_ofPred_eq, Set.mem_Icc, tretjina]
  exact ⟨by norm_num, by norm_num, h, by rw [h]; exact isGreatest_Icc (by norm_num)⟩

/-! ## Pogoste napake -/

/-- Pogoste napake 1: enačba x + 2 = 9 da le mejo 7; pogoj x + 2 ≤ 9 izpolnita tudi 5 in 3.
trditev: MAT-OS-6/preproste-neenacbe#napaka-ena-resitev
besedilo: »Učenec neenačbo reši kot enačbo in napiše $x = 7$. Toda $7$ je le meja, tudi $5$ ali $3$ izpolnita pogoj.« -/
theorem napaka_ena_resitev (x : ℕ) : (x + 2 = 9 ↔ x = 7) ∧ 5 ∈ R (fun x => x + 2 ≤ 9) ∧
    3 ∈ R (fun x => x + 2 ≤ 9) :=
  ⟨by omega, ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩

/-- Pogoste napake 2: pri x + 2 < 9 meja 7 ni rešitev, saj 9 < 9 ne drži.
trditev: MAT-OS-6/preproste-neenacbe#napaka-meja
besedilo: »Pri znaku $<$ meja ne spada zraven, saj $9 < 9$ ne drži.« -/
theorem napaka_meja : ¬ (9 < 9) ∧ 7 + 2 = 9 ∧ 7 ∉ R (fun x => x + 2 < 9) :=
  ⟨manj_kot_9.2.1, manj_kot_9.1, manj_kot_9.2.2.1⟩

/-- Pogoste napake 3: nobeno od števil 1, …, 6 ne izpolni x + 3 > 10, rešitve so 8, 9, 10, …
trditev: MAT-OS-6/preproste-neenacbe#napaka-stran
besedilo: »Znak $>$ zahteva večje vrednosti.« -/
theorem napaka_stran : Disjoint (Set.Icc 1 6) (R (fun x => x + 3 > 10)) ∧ R (fun x => x + 3 > 10) = Set.Ici 8 := by
  refine ⟨?_, nad_sedem⟩
  rw [nad_sedem, Set.disjoint_left]
  intro x hx hx'
  simp only [Set.mem_Icc, Set.mem_Ici] at hx hx'
  omega

/-- Pogoste napake 4: 25·4 = 100 < 110, zato 4 ni rešitev, 5 pa je.
trditev: MAT-OS-6/preproste-neenacbe#napaka-zaokrozevanje
besedilo: »Toda $25 \cdot 4 = 100$ je premalo. Kadar meja ni naravno število, preveri obe sosednji naravni števili.« -/
theorem napaka_zaokrozevanje : 25 * 4 = 100 ∧ 100 < 110 ∧ 4 ∉ R (fun x => 25 * x ≥ 110) ∧
    5 ∈ R (fun x => 25 * x ≥ 110) := by
  rw [kolesarji]
  refine ⟨by norm_num, by norm_num, by simp, by simp⟩

/-- Pogoste napake 5: 0 sicer izpolni x + 5 < 12, a ni naravno število; najmanjša naravna rešitev je 1.
trditev: MAT-OS-6/preproste-neenacbe#napaka-nicla
besedilo: »Ničla ni naravno število, zato se množica rešitev začne z $1$.« -/
theorem napaka_nicla : 0 + 5 < 12 ∧ 0 ∉ R (fun x => x + 5 < 12) ∧ IsLeast (R (fun x => x + 5 < 12)) 1 := by
  refine ⟨by norm_num, fun h => ?_, ⟨by norm_num, by norm_num⟩, fun x hx => hx.1⟩
  have := h.1
  norm_num at this

/-! ## Povzetek -/

/-- Povzetek: »največ b« (ne več kot b) je a ≤ b, »vsaj b« (ne manj kot b) je a ≥ b.
trditev: MAT-OS-6/preproste-neenacbe#povzetek-najvec-vsaj
besedilo: »»največ« je $\le$, »vsaj« je $\ge$.« -/
theorem povzetek_najvec_vsaj (a b : ℝ) : (¬ a > b ↔ a ≤ b) ∧ (¬ a < b ↔ a ≥ b) := ⟨not_lt, not_lt⟩

/-- Povzetek: za strogo monotono levo stran f, mejo m (f(m) = c) in en preizkus t < m: če pri t drži f(t) ≤ c, so rešitve
f(x) ≤ c natanko x ≤ m, sicer x ≥ m; enako za ≥. Meja je vedno zraven.
trditev: MAT-OS-6/preproste-neenacbe#povzetek-postopek
besedilo: »Postopek: mejo dobiš z enačbo, stran ugotoviš z enim preizkusom, pri $\le$ in $\ge$ meja spada zraven.« -/
theorem povzetek_postopek {f : ℝ → ℝ} {m t c : ℝ} (hf : StrictMono f ∨ StrictAnti f) (hm : f m = c) (ht : t < m) :
    (f t ≤ c → ∀ x, f x ≤ c ↔ x ≤ m) ∧ (¬ f t ≤ c → ∀ x, f x ≤ c ↔ m ≤ x) ∧
      (f t ≥ c → ∀ x, f x ≥ c ↔ x ≤ m) ∧ (¬ f t ≥ c → ∀ x, f x ≥ c ↔ m ≤ x) ∧ f m ≤ c ∧ f m ≥ c := by
  subst hm
  rcases hf with hf | hf
  · have h := hf ht
    exact ⟨fun _ x => hf.le_iff_le, fun h' => absurd h.le h', fun h' => absurd h h'.not_gt,
      fun _ x => hf.le_iff_le, le_rfl, le_rfl⟩
  · have h := hf ht
    exact ⟨fun h' => absurd h h'.not_gt, fun _ x => hf.le_iff_ge, fun _ x => hf.le_iff_ge,
      fun h' => absurd h.le h', le_rfl, le_rfl⟩

example := (povzetek_postopek (f := fun x => x + 2) (m := 7) (t := 1) (c := 9)
  (Or.inl fun a b h => by dsimp only; linarith) (by norm_num) (by norm_num)).1 (by norm_num) 5
example := (povzetek_postopek (f := fun x => 25 * x) (m := 4.4) (t := 1) (c := 110)
  (Or.inl fun a b h => by dsimp only; linarith) (by norm_num) (by norm_num)).2.2.2.1 (by norm_num) 5

/-- Povzetek: če meja m ≥ 1 ni naravno število, ležita ob njej sosednji naravni števili k < m < k + 1; k je največja naravna
rešitev pogoja n ≤ m, k + 1 pa najmanjša naravna rešitev pogoja m ≤ n (zato zadošča preveriti ti sosedi). Pri m < 1 levega
naravnega soseda ni.
trditev: MAT-OS-6/preproste-neenacbe#povzetek-soseda
besedilo: »Če meja ni naravno število, preveri obe sosednji naravni števili.« -/
theorem povzetek_soseda (m : ℝ) (hm : 1 ≤ m) (h : ∀ n : ℕ, (n : ℝ) ≠ m) :
    ∃ k : ℕ, (k : ℝ) < m ∧ m < k + 1 ∧ IsGreatest (R (fun n => (n : ℝ) ≤ m)) k ∧
      IsLeast (R (fun n => m ≤ (n : ℝ))) (k + 1) := by
  have h1 : ((⌊m⌋₊ : ℕ) : ℝ) < m := lt_of_le_of_ne (Nat.floor_le (by linarith)) (h _)
  have h2 : m < (⌊m⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one m
  refine ⟨⌊m⌋₊, h1, h2, ⟨⟨Nat.le_floor (by exact_mod_cast hm), h1.le⟩, fun n hn => Nat.le_floor hn.2⟩,
    ⟨⟨by omega, ?_⟩, fun n hn => ?_⟩⟩
  · push_cast
    exact h2.le
  · have h3 : ((⌊m⌋₊ : ℕ) : ℝ) < n := lt_of_lt_of_le h1 hn.2
    exact_mod_cast h3

example := povzetek_soseda (110 / 25) (by norm_num) (fun n hn => (primer3_meja 0).2.2 ⟨n, by rw [hn]; norm_num⟩)

/-! ## Drugače -/

/-- Kot zgodba: 7 + 4 = 11 > 10; x + 4 ≤ 10 ima rešitve 1, …, 6.
trditev: MAT-OS-6/preproste-neenacbe#zgodba
besedilo: »Zapis zgodbe je neenačba $x + 4 \le 10$ z rešitvami $\{1, 2, 3, 4, 5, 6\}$.« -/
theorem zgodba : R (fun x => x + 4 ≤ 10) = {1, 2, 3, 4, 5, 6} ∧ 7 + 4 = 11 ∧ 11 > 10 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Korak za korakom, korak 1.
trditev: MAT-OS-6/preproste-neenacbe#koraki-meja
besedilo: »1. Meja: $x = 10 - 6 = 4$.« -/
theorem koraki_meja (x : ℝ) : (x + 6 = 10 ↔ x = 10 - 6) ∧ (10 - 6 : ℝ) = 4 := ⟨eq_sub_iff_add_eq.symm, by norm_num⟩

/-- Korak za korakom, korak 2: naravna števila do vključno 4.
trditev: MAT-OS-6/preproste-neenacbe#koraki-nastej
besedilo: »Naravna števila do vključno $4$: $1, 2, 3, 4$.« -/
theorem koraki_nastej : R (fun x => x ≤ 4) = {1, 2, 3, 4} := by
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Korak za korakom (tabela): vrednosti x + 6 pri 1, 3, 4, 5, 8; rešitve x + 6 ≤ 10 so 1, 2, 3, 4; pri 4 velja, pri 5 ne.
trditev: MAT-OS-6/preproste-neenacbe#koraki
besedilo: »Tabela potrdi: rešitve so $\{1, 2, 3, 4\}$. Preizkus vedno naredi pri meji: pri $4$ še velja, pri $5$ ne več.« -/
theorem koraki : [1, 3, 4, 5, 8].map (· + 6) = [7, 9, 10, 11, 14] ∧
    [1, 3, 4, 5, 8].map (fun x => decide (x + 6 ≤ 10)) = [true, true, true, false, false] ∧
    R (fun x => x + 6 ≤ 10) = {1, 2, 3, 4} := by
  refine ⟨by decide, by decide, ?_⟩
  ext x
  simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-! ## Preveri se -/

/-- Kviz 1: 3 izpolni »največ 3« (3 ≤ 3), ne pa 3 < 3.
trditev: MAT-OS-6/preproste-neenacbe#kviz-1-manj
besedilo: »znak $<$ pa meje ne vključuje.« -/
theorem kviz1_manj : (3 : ℝ) ≤ 3 ∧ ¬ (3 : ℝ) < 3 := by norm_num

/-- Kviz 1: ≥ pomeni »vsaj« (ne manj kot); v ≥ 3 izpolnijo natanko višine 3 ali več.
trditev: MAT-OS-6/preproste-neenacbe#kviz-1-vsaj
besedilo: »Znak $\ge$ pomeni »vsaj«.« -/
theorem kviz1_vsaj (v : ℝ) : (v ≥ 3 ↔ ¬ v < 3) ∧ (v ≥ 3 ↔ v = 3 ∨ v > 3) :=
  ⟨not_lt.symm, by rw [ge_iff_le, le_iff_lt_or_eq, or_comm, eq_comm]⟩

/-- Kviz 1: »največ 3« (ne več kot 3) je v ≤ 3, to je v < 3 ali v = 3.
trditev: MAT-OS-6/preproste-neenacbe#kviz-1
besedilo: »»Največ« pomeni manjše ali enako, torej $v \le 3$.« -/
theorem kviz1 (v : ℝ) : (¬ v > 3 ↔ v ≤ 3) ∧ (v ≤ 3 ↔ v < 3 ∨ v = 3) := ⟨not_lt, le_iff_lt_or_eq⟩

/-- Naravne rešitve A: x + 3 < 7, B: x + 3 ≤ 7, C: x + 3 > 7.
pomozno – skupni izračun množic za tri povratne informacije kviza 2 -/
theorem kviz2_mnozice : R (fun x => x + 3 < 7) = {1, 2, 3} ∧ R (fun x => x + 3 ≤ 7) = {1, 2, 3, 4} ∧
    R (fun x => x + 3 > 7) = Set.Ici 5 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;>
    simp only [R, Set.mem_ofPred_eq, Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_Ici] <;> omega

/-- Kviz 2: B ima natanko eno rešitev več kot A (4 in 3), to je meja 4.
trditev: MAT-OS-6/preproste-neenacbe#kviz-2-meja
besedilo: »Znak $\le$ ima mejo zraven, zato ima B eno rešitev več kot A, ne manj.« -/
theorem kviz2_meja : R (fun x => x + 3 ≤ 7) = insert 4 (R (fun x => x + 3 < 7)) ∧ 4 ∉ R (fun x => x + 3 < 7) ∧
    (R (fun x => x + 3 ≤ 7)).ncard = (R (fun x => x + 3 < 7)).ncard + 1 := by
  have h1 : R (fun x => x + 3 ≤ 7) = insert 4 (R (fun x => x + 3 < 7)) := by
    rw [kviz2_mnozice.1, kviz2_mnozice.2.1]
    ext x
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    omega
  have h2 : 4 ∉ R (fun x => x + 3 < 7) := by rw [kviz2_mnozice.1]; simp
  have h3 : (R (fun x => x + 3 < 7)).Finite := by rw [kviz2_mnozice.1]; exact Set.toFinite _
  exact ⟨h1, h2, by rw [h1, Set.ncard_insert_of_notMem h2 h3]⟩

/-- Kviz 2: rešitve C so nad mejo, neskončno jih je.
trditev: MAT-OS-6/preproste-neenacbe#kviz-2-c
besedilo: »Pri C so rešitve nad mejo in jih je neskončno mnogo, ne najmanj.« -/
theorem kviz2_c : (∀ x ∈ R (fun x => x + 3 > 7), 4 < x) ∧ (R (fun x => x + 3 > 7)).Infinite := by
  rw [kviz2_mnozice.2.2]
  exact ⟨fun x hx => hx, Set.Ici_infinite 5⟩

example := kviz2_c.1 5 ⟨by norm_num, by norm_num⟩

/-- Kviz 2: meja povsod 4 (x + 3 = 7); A = {1, 2, 3}, B = {1, 2, 3, 4}, C = {5, 6, 7, …}, neskončna.
trditev: MAT-OS-6/preproste-neenacbe#kviz-2
besedilo: »Meja je povsod $4$. A: $\{1, 2, 3\}$, B: $\{1, 2, 3, 4\}$, C: $\{5, 6, 7, \dots\}$, kar je neskončno mnogo.« -/
theorem kviz2 : (∀ x : ℕ, x + 3 = 7 ↔ x = 4) ∧ R (fun x => x + 3 < 7) = {1, 2, 3} ∧
    R (fun x => x + 3 ≤ 7) = {1, 2, 3, 4} ∧ R (fun x => x + 3 > 7) = Set.Ici 5 ∧
    (R (fun x => x + 3 > 7)).Infinite :=
  ⟨fun x => by omega, kviz2_mnozice.1, kviz2_mnozice.2.1, kviz2_mnozice.2.2, kviz2_c.2⟩

/-- Kviz 3: meja x + 2 = 9 je še vedno 7, a 7 ne izpolni x + 2 < 9.
trditev: MAT-OS-6/preproste-neenacbe#kviz-3-meja
besedilo: »Meja je res še vedno $7$, a pri znaku $<$ ne spada več zraven.« -/
theorem kviz3_meja (x : ℕ) : (x + 2 = 9 ↔ x = 7) ∧ 7 ∈ R (fun x => x + 2 ≤ 9) ∧ 7 ∉ R (fun x => x + 2 < 9) :=
  ⟨by omega, ⟨by norm_num, by norm_num⟩, manj_kot_9.2.2.1⟩

/-- Kviz 3: 8 + 2 = 10 ni manjše od 9; znak < je strožji: vsaka rešitev z < je rešitev z ≤, obratno ne.
trditev: MAT-OS-6/preproste-neenacbe#kviz-3-osem
besedilo: »Pri $8$ je $8 + 2 = 10$, kar ni manjše od $9$. Znak $<$ je strožji, ne bolj ohlapen.« -/
theorem kviz3_osem : 8 + 2 = 10 ∧ ¬ (10 < 9) ∧ R (fun x => x + 2 < 9) ⊂ R (fun x => x + 2 ≤ 9) := by
  refine ⟨by norm_num, by norm_num, fun x hx => ⟨hx.1, hx.2.le⟩, fun h => ?_⟩
  exact manj_kot_9.2.2.1 (h ⟨by norm_num, by norm_num⟩)

/-- Kviz 3: rešitev je še vedno končno mnogo in vse so pod mejo 7.
trditev: MAT-OS-6/preproste-neenacbe#kviz-3-koncno
besedilo: »Rešitve so še vedno pod mejo, zato jih je končno mnogo.« -/
theorem kviz3_koncno : (∀ x ∈ R (fun x => x + 2 < 9), x < 7) ∧ (R (fun x => x + 2 < 9)).Finite := by
  refine ⟨fun x hx => ?_, by rw [kombi_manj]; exact Set.toFinite _⟩
  have := hx.2
  omega

example := kviz3_koncno.1 6 ⟨by norm_num, by norm_num⟩

/-- Kviz 3: z < množica izgubi natanko število 7: {1, …, 7} brez 7 je {1, …, 6}.
trditev: MAT-OS-6/preproste-neenacbe#kviz-3
besedilo: »Za $x + 2 < 9$ število $7$ ni več rešitev, ker $9 < 9$ ne drži. Rešitve so $\{1, 2, 3, 4, 5, 6\}$.« -/
theorem kviz3 : ¬ (9 < 9) ∧ 7 ∉ R (fun x => x + 2 < 9) ∧ R (fun x => x + 2 < 9) = {1, 2, 3, 4, 5, 6} ∧
    R (fun x => x + 2 < 9) = R (fun x => x + 2 ≤ 9) \ {7} := by
  refine ⟨by norm_num, manj_kot_9.2.2.1, kombi_manj, ?_⟩
  rw [kombi, kombi_manj]
  ext x
  simp only [Set.mem_sdiff, Set.mem_insert_iff, Set.mem_singleton_iff]
  omega

/-- Kviz 4: 4·8 = 32 ni manj kot 30.
trditev: MAT-OS-6/preproste-neenacbe#kviz-4-navzgor
besedilo: »Mejo $7{,}5$ si zaokrožil navzgor, a $4 \cdot 8 = 32$ ni manj kot $30$.« -/
theorem kviz4_navzgor : (7.5 : ℝ) < 8 ∧ 4 * 8 = 32 ∧ ¬ (32 < 30) := by norm_num

/-- Kviz 4: 7,5 ni naravno število in ne izpolni 4·x < 30, saj je 4·7,5 = 30.
trditev: MAT-OS-6/preproste-neenacbe#kviz-4-meja
besedilo: »$7{,}5$ je meja, ni pa naravno število in tudi ni rešitev, ker je $4 \cdot 7{,}5 = 30$.« -/
theorem kviz4_meja : (4 * 7.5 : ℝ) = 30 ∧ ¬ (4 * 7.5 : ℝ) < 30 ∧ ¬ ∃ n : ℕ, (n : ℝ) = 7.5 := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rintro ⟨n, hn⟩
  have h : (2 * n : ℝ) = 15 := by rw [hn]; norm_num
  have h' : 2 * n = 15 := by exact_mod_cast h
  omega

/-- Kviz 4: meja 30 : 4 = 7,5; 4·7 = 28 < 30 drži, 4·8 = 32 < 30 ne; največja naravna rešitev je 7.
trditev: MAT-OS-6/preproste-neenacbe#kviz-4
besedilo: »Meja: $30 : 4 = 7{,}5$. Preverimo sosednji naravni števili: $4 \cdot 7 = 28 < 30$ drži, $4 \cdot 8 = 32 < 30$ ne drži.« -/
theorem kviz4 : (30 / 4 : ℝ) = 7.5 ∧ 4 * 7 = 28 ∧ 28 < 30 ∧ 4 * 8 = 32 ∧ ¬ (32 < 30) ∧
    IsGreatest (R (fun x => 4 * x < 30)) 7 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ⟨by norm_num, by norm_num⟩, ?_⟩
  rintro x ⟨_, hx⟩
  omega

/-- Kviz 5: 60·4 = 240 < 270; meje 4,5 ne zaokrožimo na 4, ker 4 ni rešitev.
trditev: MAT-OS-6/preproste-neenacbe#kviz-5-navzdol
besedilo: »kar je premalo. Meje $4{,}5$ ne smeš zaokrožiti navzdol.« -/
theorem kviz5_navzdol : 60 * 4 = 240 ∧ 240 < 270 ∧ 4 ∉ R (fun x => 60 * x ≥ 270) := by
  refine ⟨by norm_num, by norm_num, fun h => ?_⟩
  have := h.2
  norm_num at this

/-- Kviz 5: 60·x ≥ 270, meja 270 : 60 = 4,5; prvo naravno število nad mejo je 5, 60·5 = 300 ≥ 270.
trditev: MAT-OS-6/preproste-neenacbe#kviz-5
besedilo: »Neenačba je $60 \cdot x \ge 270$, meja $270 : 60 = 4{,}5$. Prvo naravno število nad mejo je $5$: $60 \cdot 5 = 300 \ge 270$.« -/
theorem kviz5 : (270 / 60 : ℝ) = 4.5 ∧ 60 * 5 = 300 ∧ 300 ≥ 270 ∧ IsLeast (R (fun x => 60 * x ≥ 270)) 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ⟨by norm_num, by norm_num⟩, ?_⟩
  rintro x ⟨_, hx⟩
  omega

end Evklid.Lekcije.MAT_OS_6.PreprosteNeenacbe
