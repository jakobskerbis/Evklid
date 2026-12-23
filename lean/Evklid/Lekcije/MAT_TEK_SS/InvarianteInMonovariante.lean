/-
vir: content/lessons/MAT-TEK-SS/invariante-in-monovariante.md
sha256: de7a8a65483f555b93076c45f51115533a4cad362f267cb9ba346ba73beb3981
Model: polje je par (vrstica, stolpec) naravnih števil, šteto od 1; ploščica 1 × k je množica k zaporednih polj v vrstici ali
stolpcu; pokritje je množica disjunktnih ploščic, katerih unija so natanko dana polja. Barva polja (i, j) je ostanek i + j pri
deljenju s številom barv (2: 0 = bela, 1 = črna; 4: barve 0–3). Tabla s števili je multimnožica celih števil, police z dleti je
seznam širin, ploščice treh barv so trojica števil (beli, sivi, črni); zaporedje potez je refleksivno-tranzitivna ovojnica
poteze ali veriga k potez. Enote (mm, m, cm, s) so izpuščene.
Ni v Leanu: zgodbe, simulacija, risbe; obstoj pokritja, kadar cevi stojita na sosednjih poljih (lekcija ga ne trdi za vsak
položaj, dokazano je ujemanje barv); nasveti, kako poiskati invarianto; »poskusi niso dokaz«; vprašanje o n > 10 (dokazan je
odgovor); vrstice razdelka o simbolih.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_SS.InvarianteInMonovariante

open Finset

/-! ## Barvanje in ploščice -/

/-- Ploščica 1 × k z začetkom v polju (i, j): ležeča (v vrstici) ali pokončna (v stolpcu). -/
def ploscica (k : ℕ) (lezeca : Bool) (i j : ℕ) : Finset (ℕ × ℕ) :=
  (range k).image fun s => if lezeca then (i, j + s) else (i + s, j)

/-- Polja množice B z barvo c pri barvanju z ostanki i + j pri deljenju s k. -/
def barva (k c : ℕ) (B : Finset (ℕ × ℕ)) : Finset (ℕ × ℕ) := B.filter fun p => (p.1 + p.2) % k = c

/-- T je pokritje polj B s ploščicami 1 × k: ploščice se ne prekrivajo in pokrijejo natanko B. -/
def Pokritje (k : ℕ) (B : Finset (ℕ × ℕ)) (T : Finset (Finset (ℕ × ℕ))) : Prop :=
  (∀ t ∈ T, ∃ l i j, t = ploscica k l i j) ∧ (T : Set (Finset (ℕ × ℕ))).PairwiseDisjoint id ∧ T.biUnion id = B

/-- Kvadratna tla n × n (vrstice in stolpci od 1 do n). -/
def tla (n : ℕ) : Finset (ℕ × ℕ) := Finset.Icc 1 n ×ˢ Finset.Icc 1 n

/-- Pomožno: med k zaporednimi števili je natanko eno z ostankom c < k.
pomozno -/
theorem en_ostanek {k c : ℕ} (hc : c < k) (m : ℕ) : #((range k).filter fun s => (m + s) % k = c) = 1 := by
  have hk : 0 < k := by omega
  rw [card_eq_one]
  refine ⟨(c + (k - m % k)) % k, ?_⟩
  have hm := Nat.mod_lt m hk
  ext s
  simp only [mem_filter, mem_range, mem_singleton]
  rw [Nat.add_mod m s k]
  constructor
  · rintro ⟨hs, h⟩
    rw [Nat.mod_eq_of_lt hs] at h
    rcases Nat.lt_or_ge (m % k + s) k with h1 | h1
    · rw [Nat.mod_eq_of_lt h1] at h
      rw [show c + (k - m % k) = s + k by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hs]
    · rw [Nat.mod_eq_sub_mod h1, Nat.mod_eq_of_lt (by omega)] at h
      rw [show c + (k - m % k) = s by omega, Nat.mod_eq_of_lt hs]
  · rintro rfl
    refine ⟨Nat.mod_lt _ hk, ?_⟩
    rw [Nat.mod_mod, Nat.add_mod_mod, show m % k + (c + (k - m % k)) = c + k by omega, Nat.add_mod_right, Nat.mod_eq_of_lt hc]

/-- Pomožno: ploščica 1 × k pokrije natanko eno polje vsake od k barv.
pomozno -/
theorem ploscica_barva {k c : ℕ} (hc : c < k) (l : Bool) (i j : ℕ) : #(barva k c (ploscica k l i j)) = 1 := by
  rw [barva, ploscica, filter_image, card_image_of_injective]
  · rw [← en_ostanek hc (i + j)]
    congr 1
    ext s
    cases l <;> simp [Nat.add_comm, Nat.add_left_comm]
  · intro a b h
    cases l <;> simpa using h

/-- Pomožno: pri pokritju s ploščicami 1 × k je polj vsake barve toliko, kot je ploščic.
pomozno -/
theorem pokritje_barve {k : ℕ} {B : Finset (ℕ × ℕ)} {T : Finset (Finset (ℕ × ℕ))} (h : Pokritje k B T) {c : ℕ}
    (hc : c < k) : #(barva k c B) = #T := by
  obtain ⟨h1, h2, rfl⟩ := h
  rw [barva, filter_biUnion, card_biUnion]
  · rw [card_eq_sum_ones]
    refine sum_congr rfl fun t ht => ?_
    obtain ⟨l, i, j, rfl⟩ := h1 t ht
    exact ploscica_barva hc l i j
  · intro s hs t ht hst
    exact disjoint_filter_filter (h2 hs ht hst)

/-- Razlaga: sosednji polji imata različni barvi, zato ploščica 1 × 2 vedno pokrije natanko eno belo in eno črno polje.
trditev: MAT-TEK-SS/invariante-in-monovariante#domina
besedilo: »Sosednji polji imata vedno različni barvi. Ploščica $1 \times 2$ zato vedno pokrije natanko eno belo in eno črno polje, ne glede na to, kam in kako jo položimo.« -/
theorem domina (l : Bool) (i j : ℕ) :
    ((i + j) % 2 ≠ (i + (j + 1)) % 2 ∧ (i + j) % 2 ≠ (i + 1 + j) % 2) ∧
      #(barva 2 0 (ploscica 2 l i j)) = 1 ∧ #(barva 2 1 (ploscica 2 l i j)) = 1 :=
  ⟨by omega, ploscica_barva (by norm_num) l i j, ploscica_barva (by norm_num) l i j⟩

/-- Kvadrat 8 × 8 brez dveh nasprotnih vogalov. -/
def brezVogalov : Finset (ℕ × ℕ) := tla 8 \ {(1, 1), (8, 8)}

/-- Uvod: ostane 62 polj, za 31 ploščic 1 × 2, pa vendar pokritja ni.
trditev: MAT-TEK-SS/invariante-in-monovariante#uvod-62
besedilo: »Števila se lepo izidejo: $62$ polj, $31$ ploščic. Pa vendar ne gre.« -/
theorem uvod_62 : #brezVogalov = 62 ∧ 62 = 31 * 2 ∧ ¬ ∃ T, Pokritje 2 brezVogalov T := by
  refine ⟨by decide +kernel, rfl, fun ⟨T, hT⟩ => ?_⟩
  have h0 := pokritje_barve hT (c := 0) (by norm_num)
  have h1 := pokritje_barve hT (c := 1) (by norm_num)
  have e0 : #(barva 2 0 brezVogalov) = 30 := by decide +kernel
  have e1 : #(barva 2 1 brezVogalov) = 32 := by decide +kernel
  omega

/-- Razlaga: vogala sta iste (bele) barve; ostane 32 črnih in 30 belih polj, 31 ploščic pa bi pokrilo 31 belih in 31 črnih;
pokritja ni.
trditev: MAT-TEK-SS/invariante-in-monovariante#vogala
besedilo: »Nasprotna vogala sta iste barve, recimo bela. Po odstranitvi ostane $32$ črnih in $30$ belih polj. Vseh $31$ ploščic bi pokrilo $31$ belih in $31$ črnih polj. Takega pokritja torej ni.« -/
theorem vogala :
    ((1 + 1) % 2 = 0 ∧ (8 + 8) % 2 = 0) ∧ #(barva 2 1 brezVogalov) = 32 ∧ #(barva 2 0 brezVogalov) = 30 ∧
      (∀ B T, Pokritje 2 B T → #T = 31 → #(barva 2 0 B) = 31 ∧ #(barva 2 1 B) = 31) ∧
      ¬ ∃ T, Pokritje 2 brezVogalov T :=
  ⟨by decide, by decide +kernel, by decide +kernel,
    fun _ _ h h31 => ⟨(pokritje_barve h (by norm_num)).trans h31, (pokritje_barve h (by norm_num)).trans h31⟩,
    uvod_62.2.2⟩

/-- Pomožno: ena ležeča domina je pokritje svojih dveh polj.
pomozno -/
theorem ena_ploscica (k : ℕ) (l : Bool) (i j : ℕ) : Pokritje k (ploscica k l i j) {ploscica k l i j} :=
  ⟨fun t ht => ⟨l, i, j, by simpa using ht⟩, by simp, by simp⟩

/-- Pomožno: vrsta n pokončnih domin v vrsticah 1 in 2.
pomozno -/
theorem vrsta_domin (n : ℕ) :
    Pokritje 2 ((range n).biUnion fun j => ploscica 2 false 1 j) ((range n).image fun j => ploscica 2 false 1 j) := by
  refine ⟨?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨j, -, rfl⟩ := mem_image.mp ht
    exact ⟨false, 1, j, rfl⟩
  · intro s hs t ht hst
    obtain ⟨a, -, rfl⟩ := mem_image.mp (Finset.mem_coe.mp hs)
    obtain ⟨b, -, rfl⟩ := mem_image.mp (Finset.mem_coe.mp ht)
    refine Finset.disjoint_left.mpr fun p hp hq => hst ?_
    simp only [id, ploscica, mem_image] at hp hq
    obtain ⟨x, -, rfl⟩ := hp
    obtain ⟨y, -, h⟩ := hq
    simp only [Bool.false_eq_true, ite_false, Prod.mk.injEq] at h
    rw [h.2]
  · rw [image_biUnion]; rfl

example := vogala.2.2.2.1 _ _ (vrsta_domin 31) (by decide +kernel)

/-- Razlaga: razlika med številom pokritih črnih in pokritih belih polj je pred prvo ploščico 0 in vsaka nova (disjunktna)
ploščica jo ohrani; pri popolnem pokritju bi morala biti 32 − 30 = 2.
trditev: MAT-TEK-SS/invariante-in-monovariante#razlika-barv
besedilo: »Razlika med številom pokritih črnih in pokritih belih polj. Pred prvo ploščico je $0$ in vsaka nova ploščica jo pusti pri $0$. Pri popolnem pokritju bi morala biti $32 - 30 = 2$.« -/
theorem razlika_barv (P : Finset (ℕ × ℕ)) (l : Bool) (i j : ℕ) (h : Disjoint P (ploscica 2 l i j)) :
    (#(barva 2 1 ∅) : ℤ) - #(barva 2 0 ∅) = 0 ∧
      (#(barva 2 1 (P ∪ ploscica 2 l i j)) : ℤ) - #(barva 2 0 (P ∪ ploscica 2 l i j)) =
        #(barva 2 1 P) - #(barva 2 0 P) ∧
      (#(barva 2 1 brezVogalov) : ℤ) - #(barva 2 0 brezVogalov) = 32 - 30 ∧ (32 : ℤ) - 30 = 2 := by
  refine ⟨rfl, ?_, ?_, by norm_num⟩
  · have key : ∀ c < 2, #(barva 2 c (P ∪ ploscica 2 l i j)) = #(barva 2 c P) + 1 := by
      intro c hc
      rw [← ploscica_barva hc l i j, barva, filter_union, card_union_of_disjoint (disjoint_filter_filter h)]
      rfl
    rw [key 0 (by norm_num), key 1 (by norm_num)]
    push_cast; ring
  · rw [vogala.2.1, vogala.2.2.1]; norm_num

example := razlika_barv (∅ : Finset (ℕ × ℕ)) true 1 1 (Finset.disjoint_empty_left _)

/-- Razlaga (premisli): če odstranimo dve sosednji polji (domino) kvadrata 8 × 8, ostane 31 belih in 31 črnih polj.
trditev: MAT-TEK-SS/invariante-in-monovariante#sosednji-polji
besedilo: »Sosednji polji sta različnih barv, zato ostane $31$ belih in $31$ črnih polj.« -/
theorem sosednji_polji (l : Bool) (i j : ℕ) (h : ploscica 2 l i j ⊆ tla 8) :
    #(barva 2 0 (tla 8 \ ploscica 2 l i j)) = 31 ∧ #(barva 2 1 (tla 8 \ ploscica 2 l i j)) = 31 := by
  have key : ∀ c < 2, #(barva 2 c (tla 8)) = 32 → #(barva 2 c (tla 8 \ ploscica 2 l i j)) = 31 := by
    intro c hc h32
    have h1 : barva 2 c (tla 8 \ ploscica 2 l i j) = barva 2 c (tla 8) \ barva 2 c (ploscica 2 l i j) := by
      ext p; simp only [barva, mem_filter, mem_sdiff]; tauto
    have h2 : barva 2 c (ploscica 2 l i j) ⊆ barva 2 c (tla 8) := filter_subset_filter _ h
    rw [h1, card_sdiff_of_subset h2, h32, ploscica_barva hc]
  exact ⟨key 0 (by norm_num) (by decide +kernel), key 1 (by norm_num) (by decide +kernel)⟩

example := sosednji_polji true 1 1 (by decide)

/-- Pogoste napake, Povzetek: enako število barv je potreben, ne zadosten pogoj: vsako pokritje z dominami ima enako belih in
črnih polj, množica polj {(1, 1), (3, 4)} pa ima eno belo in eno črno in pokritja nima.
trditev: MAT-TEK-SS/invariante-in-monovariante#potreben-pogoj
besedilo: »Enako število belih in črnih polj je potreben, ne zadosten pogoj.« -/
theorem potreben_pogoj :
    (∀ B T, Pokritje 2 B T → #(barva 2 0 B) = #(barva 2 1 B)) ∧
      ∃ B, #(barva 2 0 B) = #(barva 2 1 B) ∧ ¬ ∃ T, Pokritje 2 B T := by
  refine ⟨fun B T h => (pokritje_barve h (by norm_num)).trans (pokritje_barve h (by norm_num)).symm,
    {(1, 1), (3, 4)}, by decide, ?_⟩
  rintro ⟨T, hT⟩
  have h1 : ((1, 1) : ℕ × ℕ) ∈ T.biUnion id := by rw [hT.2.2]; decide
  obtain ⟨t, ht, hp⟩ := mem_biUnion.mp h1
  obtain ⟨l, i, j, rfl⟩ := hT.1 t ht
  have hsub : ∀ p ∈ ploscica 2 l i j, p = (1, 1) ∨ p = (3, 4) := by
    intro p hp
    have : p ∈ T.biUnion id := mem_biUnion.mpr ⟨_, ht, hp⟩
    rw [hT.2.2] at this
    simpa using this
  have a := hsub (i, j) (mem_image.mpr ⟨0, by decide, by cases l <;> simp⟩)
  have b := hsub (if l then (i, j + 1) else (i + 1, j)) (mem_image.mpr ⟨1, by decide, rfl⟩)
  cases l <;> simp only [Prod.mk.injEq, Bool.false_eq_true, ite_false, ite_true] at a b <;> omega

example := potreben_pogoj.1 _ _ (vrsta_domin 31)

/-- Razlaga: vsota vrstice in stolpca soda (ostanek 0) je bela, liha (ostanek 1) črna.
trditev: MAT-TEK-SS/invariante-in-monovariante#barva-je-parnost
besedilo: »Soda vsota (ostanek $0$ pri deljenju z $2$) je bela, liha (ostanek $1$) črna.« -/
theorem barva_je_parnost (B : Finset (ℕ × ℕ)) (p : ℕ × ℕ) (hp : p ∈ B) :
    (p ∈ barva 2 0 B ↔ Even (p.1 + p.2)) ∧ (p ∈ barva 2 1 B ↔ Odd (p.1 + p.2)) := by
  simp [barva, hp, Nat.even_iff, Nat.odd_iff]

example := barva_je_parnost {(1, 1)} (1, 1) (by decide)

/-! ## Monovarianta -/

/-- Razlaga: pri a_{n+1} = q·a_n + d, 0 < q < 1, in ravnovesju L = q·L + d se razdalja do L vsakič pomnoži s q, torej
zmanjša, če je a₀ ≠ L (pri a₀ = L so vsi členi L); zaporedje gre proti L; pri q = 0,5 in začetni razdalji 1 je 1; 0,5; 0,25.
trditev: MAT-TEK-SS/invariante-in-monovariante#rekurzija
besedilo: »Pri rekurziji $a_{n+1} = q a_n + d$ z $0 < q < 1$ se razdalja do ravnovesja $L$, vrednosti, h kateri se zaporedje bliža, vsakič zmanjša, razen če začnemo že pri $L$. Pri $q = 0{,}5$ je na primer $1$; $0{,}5$; $0{,}25$; …« -/
theorem rekurzija (q d L : ℝ) (a : ℕ → ℝ) (hq0 : 0 < q) (hq1 : q < 1) (hL : L = q * L + d)
    (ha : ∀ n, a (n + 1) = q * a n + d) :
    (∀ n, |a (n + 1) - L| = q * |a n - L|) ∧ (a 0 ≠ L → ∀ n, |a (n + 1) - L| < |a n - L|) ∧ (a 0 = L → ∀ n, a n = L) ∧
      Filter.Tendsto a Filter.atTop (nhds L) ∧ ((0.5 : ℝ) * 1 = 0.5 ∧ (0.5 : ℝ) * 0.5 = 0.25) := by
  have h1 : ∀ n, a (n + 1) - L = q * (a n - L) := fun n => by rw [ha]; linarith
  have h2 : ∀ n, a n - L = q ^ n * (a 0 - L) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [h1, ih]; ring
  have e : ∀ n, |a (n + 1) - L| = q * |a n - L| := fun n => by rw [h1, abs_mul, abs_of_pos hq0]
  refine ⟨e, fun h0 n => ?_, fun h0 n => ?_, ?_, by norm_num, by norm_num⟩
  · have h3 : 0 < |a n - L| := abs_pos.mpr (by
      rw [h2]; exact mul_ne_zero (pow_ne_zero _ hq0.ne') (sub_ne_zero.mpr h0))
    rw [e]; nlinarith
  · have := h2 n
    rw [h0, sub_self, mul_zero] at this
    exact sub_eq_zero.mp this
  · have h4 := ((tendsto_pow_atTop_nhds_zero_of_lt_one hq0.le hq1).mul_const (a 0 - L)).add_const L
    rw [zero_mul, zero_add] at h4
    exact h4.congr fun n => by rw [← h2]; ring

example := rekurzija (1 / 2) 0 0 (fun n => (1 / 2) ^ n) (by norm_num) (by norm_num) (by norm_num)
  (fun n => by ring)

/-- Razlaga: če celoštevilska nenegativna količina z začetno vrednostjo M pri vsaki od k potez pade, je k ≤ M.
trditev: MAT-TEK-SS/invariante-in-monovariante#najvec-m-potez
besedilo: »$$k \le M$$«
besedilo-kratko: v prikazani formuli stoji samo ta neenakost -/
theorem najvec_m_potez (Q : ℕ → ℤ) (M : ℤ) (k : ℕ) (hM : Q 0 = M) (h0 : ∀ n, 0 ≤ Q n) (h : ∀ n < k, Q (n + 1) < Q n) :
    (k : ℤ) ≤ M := by
  have key : ∀ n ≤ k, Q n ≤ M - n := by
    intro n
    induction n with
    | zero => intro _; simp [hM]
    | succ n ih => intro hn; have := ih (by omega); have := h n (by omega); push_cast; omega
  have := key k le_rfl
  have := h0 k
  omega

example := najvec_m_potez (fun n => max 0 (3 - n)) 3 3 (by norm_num) (fun n => le_max_left _ _) (by decide)

/-- Razlaga: pri nenegativni celoštevilski monovarianti se postopek konča (ne more padati v nedogled); padec je vsaj 1, zato
iz začetne vrednosti M pade največ M-krat.
trditev: MAT-TEK-SS/invariante-in-monovariante#postopek-se-konca
besedilo: »Če je poleg tega **nenegativno celo število**, se mora postopek končati. Vsak padec jo zmanjša vsaj za $1$, zato z začetne vrednosti $M$ pade največ $M$-krat:« -/
theorem postopek_se_konca (Q : ℕ → ℤ) (h0 : ∀ n, 0 ≤ Q n) :
    (¬ ∀ n, Q (n + 1) < Q n) ∧ (∀ n, Q (n + 1) < Q n → Q (n + 1) ≤ Q n - 1) ∧
      ∀ k : ℕ, (∀ n < k, Q (n + 1) < Q n) → (k : ℤ) ≤ Q 0 := by
  refine ⟨fun h => ?_, fun n hn => by omega, fun k hk => najvec_m_potez Q _ k rfl h0 hk⟩
  have := najvec_m_potez Q _ ((Q 0).toNat + 1) rfl h0 fun n _ => h n
  have := h0 0
  omega

example := (postopek_se_konca (fun n => max 0 (3 - n)) (fun _ => le_max_left _ _)).2.2 3 (by decide)

/-- Razlaga (premisli): 1; 0,5; 0,25; 0,125; … pada v nedogled, čeprav noben člen ni negativen.
trditev: MAT-TEK-SS/invariante-in-monovariante#realno-pada-v-nedogled
besedilo: »Vsak člen je manjši od prejšnjega in nobeden ni negativen, a postopek se ne konča.« -/
theorem realno_pada_v_nedogled :
    ((0.5 : ℝ) ^ 0 = 1 ∧ (0.5 : ℝ) ^ 1 = 0.5 ∧ (0.5 : ℝ) ^ 2 = 0.25 ∧ (0.5 : ℝ) ^ 3 = 0.125) ∧
      ∀ n : ℕ, (0.5 : ℝ) ^ (n + 1) < 0.5 ^ n ∧ 0 ≤ (0.5 : ℝ) ^ n := by
  refine ⟨by norm_num, fun n => ⟨?_, by positivity⟩⟩
  have : (0 : ℝ) < 0.5 ^ n := by positivity
  rw [pow_succ]; linarith

/-! ## Primer 1: tabla s števili -/

/-- Poteza: zbrišemo števili a in b ter zapišemo |a − b|. -/
def Poteza (s t : Multiset ℤ) : Prop := ∃ a b r, s = a ::ₘ b ::ₘ r ∧ t = |a - b| ::ₘ r

/-- Števila 1, 2, …, n na tabli. -/
def tabla (n : ℕ) : Multiset ℤ := (Multiset.range n).map fun i => (i : ℤ) + 1

/-- Primer 1, obrazec: a + b in |a − b| se razlikujeta za dvakratnik manjšega, zato imata enako parnost; parnost vsote na
tabli se pri potezi ne spremeni.
trditev: MAT-TEK-SS/invariante-in-monovariante#parnost-vsote
besedilo: »Števili $a + b$ in $|a - b|$ se razlikujeta za dvakratnik manjšega od $a$ in $b$, zato imata enako parnost. Parnost vsote vseh števil na tabli je invarianta.« -/
theorem parnost_vsote :
    (∀ a b : ℤ, a + b - |a - b| = 2 * min a b ∧ (a + b) % 2 = |a - b| % 2) ∧
      ∀ s t, Poteza s t → s.sum % 2 = t.sum % 2 := by
  have key : ∀ a b : ℤ, a + b - |a - b| = 2 * min a b := by
    intro a b
    rcases le_total a b with h | h
    · rw [abs_of_nonpos (by omega), min_eq_left h]; ring
    · rw [abs_of_nonneg (by omega), min_eq_right h]; ring
  refine ⟨fun a b => ⟨key a b, by have := key a b; omega⟩, ?_⟩
  rintro s t ⟨a, b, r, rfl, rfl⟩
  have := key a b
  simp only [Multiset.sum_cons]
  omega

example := parnost_vsote.2 {1, 2} {1} ⟨1, 2, 0, rfl, by decide⟩

/-- Pomožno: parnost vsote se ohrani pri vsakem zaporedju potez.
pomozno -/
theorem parnost_zaporedja {s t : Multiset ℤ} (h : Relation.ReflTransGen Poteza s t) : s.sum % 2 = t.sum % 2 := by
  induction h with
  | refl => rfl
  | tail _ h ih => exact ih.trans (parnost_vsote.2 _ _ h)

/-- Pomožno: vsota 1 + 2 + … + n: dvakratnik je n(n + 1).
pomozno -/
theorem vsota_table (n : ℕ) : 2 * (tabla n).sum = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have : (tabla (n + 1)).sum = (n + 1) + (tabla n).sum := by simp [tabla, Multiset.range_succ]
    rw [this, mul_add, ih]; push_cast; ring

/-- Primer 1, korak 1: vsota 1 + … + 10 = 10 · 11/2 = 55 je liha.
trditev: MAT-TEK-SS/invariante-in-monovariante#vsota-55
besedilo: »Vsota na začetku: $\frac{10 \cdot 11}{2} = 55$, kar je liho.« -/
theorem vsota_55 : (tabla 10).sum = 10 * 11 / 2 ∧ (10 : ℤ) * 11 / 2 = 55 ∧ Odd (55 : ℤ) := by decide

/-- Primer 1, korak 2: razlika med odvzetim a + b in dodanim |a − b| je soda, parnost vsote se ne spremeni.
trditev: MAT-TEK-SS/invariante-in-monovariante#razlika-soda
besedilo: »Poteza odvzame $a + b$ in doda $|a - b|$. Razlika med njima je soda, zato se parnost vsote ne spremeni.« -/
theorem razlika_soda (a b v : ℤ) : Even (a + b - |a - b|) ∧ (Even (v - (a + b) + |a - b|) ↔ Even v) := by
  have h := (parnost_vsote.1 a b).1
  refine ⟨⟨min a b, by omega⟩, ?_⟩
  rw [Int.even_iff, Int.even_iff]; omega

/-- Primer 1, korak 3: vsaka poteza zmanjša število števil na tabli za 1, zato po 9 potezah iz 1, …, 10 ostane eno samo število
x, vsota je kar x in je liha, ker je bila liha vsota na začetku.
trditev: MAT-TEK-SS/invariante-in-monovariante#po-devetih-potezah
besedilo: »Po $9$ potezah je vsota kar zadnje število. Biti mora liho, kot je bila vsota na začetku.« -/
theorem po_devetih_potezah (s : ℕ → Multiset ℤ) (h0 : s 0 = tabla 10) (h : ∀ n < 9, Poteza (s n) (s (n + 1))) :
    (∀ u v, Poteza u v → u.card = v.card + 1) ∧ Odd (s 0).sum ∧ ∃ x, s 9 = {x} ∧ (s 9).sum = x ∧ Odd x := by
  have key : ∀ u v, Poteza u v → u.card = v.card + 1 := by
    rintro u v ⟨a, b, r, rfl, rfl⟩; simp
  have h1 : ∀ n ≤ 9, (s n).card + n = 10 ∧ (s n).sum % 2 = 1 := by
    intro n
    induction n with
    | zero => intro _; rw [h0]; decide
    | succ n ih =>
      intro hn
      have := ih (by omega)
      have := key _ _ (h n (by omega))
      have := parnost_vsote.2 _ _ (h n (by omega))
      omega
  obtain ⟨x, hx⟩ := Multiset.card_eq_one.mp (show (s 9).card = 1 by have := h1 9 le_rfl; omega)
  have h2 := (h1 9 le_rfl).2
  rw [hx, Multiset.sum_singleton] at h2
  exact ⟨key, Int.odd_iff.mpr (h1 0 (by norm_num)).2, x, hx, by rw [hx, Multiset.sum_singleton], Int.odd_iff.mpr h2⟩

example := po_devetih_potezah (fun n => ([tabla 10, {1, 1, 4, 5, 6, 7, 8, 9, 10}, {1, 1, 1, 6, 7, 8, 9, 10},
    {1, 1, 1, 1, 8, 9, 10}, {1, 1, 1, 1, 1, 10}, {0, 1, 1, 1, 10}, {0, 0, 1, 10}, {0, 1, 10}, {1, 10}, {9}] :
    List (Multiset ℤ)).getD n 0) rfl (by
  intro n hn
  interval_cases n
  · exact ⟨2, 3, {1, 4, 5, 6, 7, 8, 9, 10}, by decide, by decide⟩
  · exact ⟨4, 5, {1, 1, 6, 7, 8, 9, 10}, by decide, by decide⟩
  · exact ⟨6, 7, {1, 1, 1, 8, 9, 10}, by decide, by decide⟩
  · exact ⟨8, 9, {1, 1, 1, 1, 10}, by decide, by decide⟩
  · exact ⟨1, 1, {1, 1, 1, 10}, by decide, by decide⟩
  · exact ⟨1, 1, {0, 1, 10}, by decide, by decide⟩
  · exact ⟨0, 0, {1, 10}, by decide, by decide⟩
  · exact ⟨0, 1, {10}, by decide, by decide⟩
  · exact ⟨1, 10, 0, by decide, by decide⟩)

/-- Primer 1, odgovor: katero koli zaporedje potez iz 1, …, 10, ki pusti eno število, pusti liho število, torej ne 0.
trditev: MAT-TEK-SS/invariante-in-monovariante#primer-1-odgovor
besedilo: »Odgovor: zadnje število ne more biti $0$, ker je vedno liho.« -/
theorem primer_1_odgovor (x : ℤ) (h : Relation.ReflTransGen Poteza (tabla 10) {x}) : Odd x ∧ x ≠ 0 := by
  have h1 := parnost_zaporedja h
  have h2 : (tabla 10).sum = 55 := by decide
  rw [h2, Multiset.sum_singleton] at h1
  exact ⟨Int.odd_iff.mpr (by omega), by rintro rfl; omega⟩

/-- Pomožno: poteza na začetnih dveh številih zapisa table.
pomozno -/
theorem korak (a b c : ℤ) (r u : Multiset ℤ) (hc : |a - b| = c) (h : Relation.ReflTransGen Poteza (c ::ₘ r) u) :
    Relation.ReflTransGen Poteza (a ::ₘ b ::ₘ r) u :=
  Relation.ReflTransGen.head ⟨a, b, r, rfl, by rw [hc]⟩ h

/-- Pomožno: iz 1, …, 10 se da priti do enega števila (tu 9).
pomozno -/
theorem deset_do_devet : Relation.ReflTransGen Poteza (tabla 10) {9} := by
  rw [show tabla 10 = (2 : ℤ) ::ₘ 3 ::ₘ {4, 5, 6, 7, 8, 9, 10, 1} by decide]
  refine korak 2 3 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {4, 5, 6, 7, 8, 9, 10, 1} = (4 : ℤ) ::ₘ 5 ::ₘ {6, 7, 8, 9, 10, 1, 1} by decide]
  refine korak 4 5 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {6, 7, 8, 9, 10, 1, 1} = (6 : ℤ) ::ₘ 7 ::ₘ {8, 9, 10, 1, 1, 1} by decide]
  refine korak 6 7 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {8, 9, 10, 1, 1, 1} = (8 : ℤ) ::ₘ 9 ::ₘ {10, 1, 1, 1, 1} by decide]
  refine korak 8 9 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {10, 1, 1, 1, 1} = (1 : ℤ) ::ₘ 1 ::ₘ {1, 1, 1, 10} by decide]
  refine korak 1 1 0 _ _ (by decide) ?_
  rw [show (0 : ℤ) ::ₘ {1, 1, 1, 10} = (1 : ℤ) ::ₘ 1 ::ₘ {0, 1, 10} by decide]
  refine korak 1 1 0 _ _ (by decide) ?_
  refine korak 0 0 0 _ _ (by decide) ?_
  refine korak 0 1 1 _ _ (by decide) ?_
  exact korak 1 10 9 0 _ (by decide) .refl

example := primer_1_odgovor 9 deset_do_devet

/-! ## Primer 2: inverzije -/

/-- Število inverzij: parov, pri katerih stoji širše dleto levo od ožjega. -/
def inverzije : List ℕ → ℕ
  | [] => 0
  | a :: l => l.countP (fun b => b < a) + inverzije l

/-- Zamenjava sosednjih dlet a, b, pri katerih je levo širše (b < a). -/
def Zamenjava (l l' : List ℕ) : Prop := ∃ p a b s, b < a ∧ l = p ++ a :: b :: s ∧ l' = p ++ b :: a :: s

/-- Primer 2, obrazec in korak 1: vsaka dovoljena zamenjava zmanjša število inverzij natanko za 1.
trditev: MAT-TEK-SS/invariante-in-monovariante#zamenjava
besedilo: »Ena zamenjava sosednjih dlet v napačnem vrstnem redu zmanjša $I$ natanko za $1$.« -/
theorem zamenjava (l l' : List ℕ) (h : Zamenjava l l') : inverzije l = inverzije l' + 1 := by
  obtain ⟨p, a, b, s, hab, rfl, rfl⟩ := h
  induction p with
  | nil =>
    have : ¬ a < b := by omega
    simp [inverzije, hab, this]; omega
  | cons c p ih =>
    have hp : (p ++ a :: b :: s).countP (fun b => decide (b < c)) = (p ++ b :: a :: s).countP (fun b => decide (b < c)) :=
      ((List.Perm.swap b a s).append_left p).countP_eq _
    simp only [List.cons_append, inverzije, hp, ih]; omega

example := zamenjava [2, 1] [1, 2] ⟨[], 2, 1, [], by norm_num, rfl, rfl⟩

/-- k dovoljenih zamenjav vodi od l do l'. -/
inductive Zamenjave : ℕ → List ℕ → List ℕ → Prop
  | nic (l) : Zamenjave 0 l l
  | se {k l l' l''} : Zamenjave k l l' → Zamenjava l' l'' → Zamenjave (k + 1) l l''

/-- Pomožno: po k zamenjavah je inverzij k manj.
pomozno -/
theorem po_k_zamenjavah {k : ℕ} {l l' : List ℕ} (h : Zamenjave k l l') : inverzije l = inverzije l' + k := by
  induction h with
  | nic => rfl
  | se _ h ih => have := zamenjava _ _ h; omega

/-- Pomožno: če ni sosednjega para v napačnem vrstnem redu, je seznam urejen.
pomozno -/
theorem urejen_ko_ni_zamenjave (l : List ℕ) (h : ∀ l', ¬ Zamenjava l l') : l.Pairwise (· ≤ ·) := by
  rw [← List.isChain_iff_pairwise]
  induction l with
  | nil => simp
  | cons a t ih =>
    rcases t with _ | ⟨b, t⟩
    · simp
    · refine List.isChain_cons_cons.mpr ⟨?_, ih fun l' ⟨p, x, y, s, hxy, h1, h2⟩ => ?_⟩
      · by_contra hab
        exact h _ ⟨[], a, b, t, by omega, rfl, rfl⟩
      · exact h (a :: l') ⟨a :: p, x, y, s, hxy, by rw [h1]; rfl, by rw [h2]; rfl⟩

/-- Pomožno: urejen seznam nima inverzij.
pomozno -/
theorem urejen_brez_inverzij (l : List ℕ) (h : l.Pairwise (· ≤ ·)) : inverzije l = 0 := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    rw [List.pairwise_cons] at h
    rw [inverzije, ih h.2, add_zero, List.countP_eq_zero]
    intro b hb
    have := h.1 b hb
    simpa using this

/-- Širine dlet na polici od leve proti desni. -/
def dleta : List ℕ := [12, 6, 25, 10, 20, 16]

/-- Primer 2, korak 2: ožjih dlet desno: 12 ima 2 (6 in 10), 6 nič, 25 ima 3, 10 nič, 20 ima 1, 16 nič.
trditev: MAT-TEK-SS/invariante-in-monovariante#ozja-desno
besedilo: »Za vsako dleto preštej ožja dleta desno od njega: $12$ ima $2$ ($6$ in $10$), $6$ nima nobenega, $25$ ima $3$, $10$ nobenega, $20$ ima $1$, $16$ nobenega.« -/
theorem ozja_desno :
    [6, 25, 10, 20, 16].filter (fun b => b < 12) = [6, 10] ∧ [25, 10, 20, 16].filter (fun b => b < 6) = [] ∧
      ([10, 20, 16].filter (fun b => b < 25)).length = 3 ∧ [20, 16].filter (fun b => b < 10) = [] ∧
      ([16].filter (fun b => b < 20)).length = 1 ∧ ([] : List ℕ).filter (fun b => b < 16) = [] := by
  decide

/-- Primer 2, korak 3: I = 2 + 0 + 3 + 0 + 1 + 0 = 6.
trditev: MAT-TEK-SS/invariante-in-monovariante#sest-inverzij
besedilo: »Skupaj: $I = 2 + 0 + 3 + 0 + 1 + 0 = 6$.« -/
theorem sest_inverzij : inverzije dleta = 2 + 0 + 3 + 0 + 1 + 0 ∧ 2 + 0 + 3 + 0 + 1 + 0 = 6 := by decide

/-- Primer 2, korak 4: vsaka zamenjava zmanjša nenegativno celo število I, zato je zamenjav največ I; ko ni več sosednjega
para v napačnem vrstnem redu, so dleta urejena in I = 0.
trditev: MAT-TEK-SS/invariante-in-monovariante#konec-urejanja
besedilo: »$I$ je nenegativno celo število in vsaka poteza ga zmanjša, zato je monovarianta. Postopek se konča, ko ni več sosednjega para v napačnem vrstnem redu. Tedaj so dleta urejena in $I = 0$.« -/
theorem konec_urejanja (l : List ℕ) :
    (∀ l', Zamenjava l l' → inverzije l' < inverzije l) ∧ (∀ k l', Zamenjave k l l' → k ≤ inverzije l) ∧
      ((∀ l', ¬ Zamenjava l l') → l.Pairwise (· ≤ ·) ∧ inverzije l = 0) :=
  ⟨fun l' h => by have := zamenjava l l' h; omega, fun k l' h => by have := po_k_zamenjavah h; omega,
    fun h => ⟨urejen_ko_ni_zamenjave l h, urejen_brez_inverzij l (urejen_ko_ni_zamenjave l h)⟩⟩

example := And.intro ((konec_urejanja [2, 1]).1 [1, 2] ⟨[], 2, 1, [], by norm_num, rfl, rfl⟩)
  (And.intro ((konec_urejanja [2, 1]).2.1 1 [1, 2] (.se (.nic _) ⟨[], 2, 1, [], by norm_num, rfl, rfl⟩))
    ((konec_urejanja [1, 2]).2.2 (by
      rintro l' ⟨p, a, b, s, hab, h, -⟩
      have := zamenjava _ _ ⟨p, a, b, s, hab, rfl, rfl⟩
      rw [← h] at this
      simp [inverzije] at this)))

/-- Primer 2, odgovor: če se urejanje dlet (kakor koli izbira pare) konča po k zamenjavah, je k = 6; nobeno urejanje ni daljše
od 6 zamenjav in vsako se da nadaljevati do konca.
trditev: MAT-TEK-SS/invariante-in-monovariante#natanko-sest
besedilo: »Odgovor: postopek se zagotovo konča, in to po natanko $6$ zamenjavah.« -/
theorem natanko_sest (k : ℕ) (l : List ℕ) (h : Zamenjave k dleta l) :
    k ≤ 6 ∧ ((∀ l', ¬ Zamenjava l l') ↔ k = 6) := by
  have h1 := po_k_zamenjavah h
  have h2 : inverzije dleta = 6 := by decide
  refine ⟨by omega, fun hl => ?_, fun hk l' hl => ?_⟩
  · have := ((konec_urejanja l).2.2 hl).2; omega
  · have := zamenjava l l' hl; omega

example := natanko_sest 0 dleta (.nic _)

/-! ## Primer 3: ploščice 1 × 4 na tleh 10 × 10 -/

/-- Primer 3, korak 1: 100/4 = 25 ploščic.
trditev: MAT-TEK-SS/invariante-in-monovariante#stevilo-ploscic
besedilo: »Število ploščic: $\frac{100}{4} = 25$. Števila sama ne izključijo tlakovanja.« -/
theorem stevilo_ploscic : #(tla 10) = 100 ∧ (100 : ℚ) / 4 = 25 ∧ 4 ∣ 100 := ⟨by decide +kernel, by norm_num, by norm_num⟩

/-- Primer 3, korak 2: vsaka ploščica 1 × 4 pokrije po en kvadrat vsake od barv 0, 1, 2, 3.
trditev: MAT-TEK-SS/invariante-in-monovariante#ploscica-stiri-barve
besedilo: »Vsote $i + j$ so tam štiri zaporedna števila, ki dajo vse štiri ostanke. Vsaka ploščica zato pokrije po en kvadrat vsake barve.« -/
theorem ploscica_stiri_barve (l : Bool) (i j : ℕ) :
    (∀ s, (if l then (i, j + s) else (i + s, j)).1 + (if l then (i, j + s) else (i + s, j)).2 = i + j + s) ∧
      ∀ c ∈ range 4, #(barva 4 c (ploscica 4 l i j)) = 1 :=
  ⟨fun s => by cases l <;> simp <;> omega, fun c hc => ploscica_barva (mem_range.mp hc) l i j⟩

example := (ploscica_stiri_barve true 1 1).2 3 (by decide)

/-- Primer 3, korak 3: pokritje s 25 ploščicami bi imelo vsake barve natanko 25 kvadratov.
trditev: MAT-TEK-SS/invariante-in-monovariante#petindvajset-vsake
besedilo: »Pri $25$ ploščicah bi bilo torej vsake barve natanko $25$ kvadratov.« -/
theorem petindvajset_vsake (B : Finset (ℕ × ℕ)) (T : Finset (Finset (ℕ × ℕ))) (h : Pokritje 4 B T) (h25 : #T = 25) :
    ∀ c ∈ range 4, #(barva 4 c B) = 25 := fun _ hc => (pokritje_barve h (mem_range.mp hc)).trans h25

/-- Pomožno: n ležečih ploščic 1 × 4 v vrsticah 0, …, n − 1.
pomozno -/
theorem stolpec_ploscic (n : ℕ) :
    Pokritje 4 ((range n).biUnion fun i => ploscica 4 true i 1) ((range n).image fun i => ploscica 4 true i 1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro t ht
    obtain ⟨j, -, rfl⟩ := mem_image.mp ht
    exact ⟨true, j, 1, rfl⟩
  · intro s hs t ht hst
    obtain ⟨a, -, rfl⟩ := mem_image.mp (Finset.mem_coe.mp hs)
    obtain ⟨b, -, rfl⟩ := mem_image.mp (Finset.mem_coe.mp ht)
    refine Finset.disjoint_left.mpr fun p hp hq => hst ?_
    simp only [id, ploscica, mem_image] at hp hq
    obtain ⟨x, -, rfl⟩ := hp
    obtain ⟨y, -, h⟩ := hq
    simp only [ite_true, Prod.mk.injEq] at h
    rw [h.1]
  · rw [image_biUnion]; rfl

example := petindvajset_vsake _ _ (stolpec_ploscic 25) (by decide +kernel) 0 (by decide)

/-- Primer 3, korak 4: v levih 8 stolpcih je v vsaki vrstici vsak ostanek dvakrat, skupaj 10 · 2 = 20 kvadratov vsake barve.
trditev: MAT-TEK-SS/invariante-in-monovariante#levih-osem
besedilo: »Levih $8$ stolpcev: v vsaki vrstici je $8$ zaporednih vsot, vsak ostanek dvakrat. To da $10 \cdot 2 = 20$ kvadratov vsake barve.« -/
theorem levih_osem :
    (∀ i ∈ Finset.Icc 1 10, ∀ c ∈ range 4, #((Finset.Icc 1 8).filter fun j => (i + j) % 4 = c) = 2) ∧ 10 * 2 = 20 ∧
      ∀ c ∈ range 4, #(barva 4 c (Finset.Icc 1 10 ×ˢ Finset.Icc 1 8)) = 20 :=
  ⟨by decide +kernel, rfl, by decide +kernel⟩

example := And.intro (levih_osem.1 1 (by decide) 0 (by decide)) (levih_osem.2.2 0 (by decide))

/-- Primer 3, korak 5: vsote i + 9 so števila od 10 do 19, vsote i + 10 od 11 do 20.
trditev: MAT-TEK-SS/invariante-in-monovariante#desna-dva
besedilo: »Desna dva stolpca: vsote $i + 9$ so števila od $10$ do $19$, vsote $i + 10$ od $11$ do $20$.« -/
theorem desna_dva :
    (Finset.Icc 1 10).image (fun i => i + 9) = Finset.Icc 10 19 ∧
      (Finset.Icc 1 10).image (fun i => i + 10) = Finset.Icc 11 20 := by
  decide

/-- Primer 3, tabela: desna 2 stolpca imata barv 0, 1, 2, 3 po 5, 4, 5, 6, skupaj z levimi 20 je to 25, 24, 25, 26.
trditev: MAT-TEK-SS/invariante-in-monovariante#tabela-barv
besedilo: »Barve $3$ je $26$ kvadratov, barve $1$ samo $24$. Ploščice bi jih morale pokriti po $25$.« -/
theorem tabela_barv :
    ((List.range 4).map fun c => #(barva 4 c (Finset.Icc 1 10 ×ˢ Finset.Icc 9 10))) = [5, 4, 5, 6] ∧
      ((List.range 4).map fun c => #(barva 4 c (tla 10))) = [25, 24, 25, 26] ∧
      (20 + 5 = 25 ∧ 20 + 4 = 24 ∧ 20 + 6 = 26 ∧ 25 + 24 + 25 + 26 = 100) ∧
      ∀ B T, Pokritje 4 B T → #T = 25 → #(barva 4 3 B) = 25 ∧ #(barva 4 1 B) = 25 :=
  ⟨by decide +kernel, by decide +kernel, by decide,
    fun B T h h25 => ⟨petindvajset_vsake B T h h25 3 (by decide), petindvajset_vsake B T h h25 1 (by decide)⟩⟩

example := tabela_barv.2.2.2 _ _ (stolpec_ploscic 25) (by decide +kernel)

/-- Primer 3, odgovor: tlakovanje tal 10 × 10 s ploščicami 1 × 4 ne obstaja, čeprav je 100 deljivo s 4.
trditev: MAT-TEK-SS/invariante-in-monovariante#primer-3-odgovor
besedilo: »Odgovor: tlakovanje ni mogoče, čeprav je $100$ deljivo s $4$.« -/
theorem primer_3_odgovor : (¬ ∃ T, Pokritje 4 (tla 10) T) ∧ 4 ∣ 100 := by
  refine ⟨fun ⟨T, hT⟩ => ?_, by norm_num⟩
  have h1 := pokritje_barve hT (c := 1) (by norm_num)
  have h3 := pokritje_barve hT (c := 3) (by norm_num)
  have e1 : #(barva 4 1 (tla 10)) = 24 := by decide +kernel
  have e3 : #(barva 4 3 (tla 10)) = 26 := by decide +kernel
  omega

/-- Pogoste napake: šahovsko barvanje za ploščice 1 × 4 ne loči: vsaka pokrije dve beli in dve črni polji.
trditev: MAT-TEK-SS/invariante-in-monovariante#sahovsko-ne-loci
besedilo: »Šahovsko barvanje za ploščice $1 \times 4$ ne pove ničesar, ker vsaka pokrije dve beli in dve črni polji.« -/
theorem sahovsko_ne_loci (l : Bool) (i j : ℕ) :
    #(barva 2 0 (ploscica 4 l i j)) = 2 ∧ #(barva 2 1 (ploscica 4 l i j)) = 2 := by
  have key : ∀ c, #(barva 2 c (ploscica 4 l i j)) = #((range 4).filter fun s => ((i + j) % 2 + s) % 2 = c) := by
    intro c
    rw [barva, ploscica, filter_image, card_image_of_injective]
    · congr 1
      ext s
      cases l <;> simp <;> omega
    · intro a b h
      cases l <;> simpa using h
  rw [key, key]
  rcases Nat.mod_two_eq_zero_or_one (i + j) with h | h <;> rw [h] <;> decide

/-- Na sliki: vrstica i = 1 ima barve 2, 3, 0, 1, 2, 3, 0, 1, 2, 3 (ostanek 1 + j pri deljenju s 4, j = 1, …, 10).
trditev: MAT-TEK-SS/invariante-in-monovariante#vrstica-na-sliki
besedilo: »V vsakem kvadratu je njegova barva, ostanek $1 + j$ pri deljenju s $4$:« -/
theorem vrstica_na_sliki :
    ((List.range' 1 10).map fun j => (1 + j) % 4) = [2, 3, 0, 1, 2, 3, 0, 1, 2, 3] ∧
      ∀ j ∈ Finset.Icc 1 10, (1, j) ∈ barva 4 ((1 + j) % 4) (tla 10) :=
  ⟨by decide, by decide +kernel⟩

example := vrstica_na_sliki.2 3 (by decide)

/-! ## Primer 4: tri barve ploščic -/

/-- Poteza v peči: dve ploščici različnih barv postaneta dve ploščici tretje barve (stanje: bele, sive, črne). -/
inductive Pec : ℤ × ℤ × ℤ → ℤ × ℤ × ℤ → Prop
  | bs (b s c) : 1 ≤ b → 1 ≤ s → Pec (b, s, c) (b - 1, s - 1, c + 2)
  | bc (b s c) : 1 ≤ b → 1 ≤ c → Pec (b, s, c) (b - 1, s + 2, c - 1)
  | sc (b s c) : 1 ≤ s → 1 ≤ c → Pec (b, s, c) (b + 2, s - 1, c - 1)

/-- Primer 4, korak 2: pri vsaki potezi se ohrani, ali je posamezna razlika deljiva s 3 (za koliko se razlike spremenijo, pove
`razlike_vseh_potez`).
trditev: MAT-TEK-SS/invariante-in-monovariante#razlike-mod-3
besedilo: »Zato se pri nobeni razliki ne spremeni, ali je deljiva s $3$. To je invarianta.« -/
theorem razlike_mod_3 (u v : ℤ × ℤ × ℤ) (h : Pec u v) :
    (3 ∣ v.1 - v.2.1 ↔ 3 ∣ u.1 - u.2.1) ∧ (3 ∣ v.1 - v.2.2 ↔ 3 ∣ u.1 - u.2.2) ∧
      (3 ∣ v.2.1 - v.2.2 ↔ 3 ∣ u.2.1 - u.2.2) := by
  cases h <;> dsimp only <;> omega

example := razlike_mod_3 _ _ (Pec.bs 13 15 17 (by norm_num) (by norm_num))

/-- Primer 4, korak 1: pri potezi bela in siva → dve črni ostane razlika belih in sivih enaka, razliki s črnimi se spremenita
za 3.
trditev: MAT-TEK-SS/invariante-in-monovariante#bela-in-siva
besedilo: »Pri potezi bela in siva → dve črni se števila spremenijo za $-1$, $-1$ in $+2$. Razlika belih in sivih ostane enaka, razliki s črnimi se spremenita za $3$.« -/
theorem bela_in_siva (b s c : ℤ) :
    (b - 1) - (s - 1) = b - s ∧ (c + 2) - (b - 1) = (c - b) + 3 ∧ (c + 2) - (s - 1) = (c - s) + 3 := by
  refine ⟨by ring, by ring, by ring⟩

/-- Primer 4, korak 1: pri vsaki od treh potez ostane razlika barv, ki ju poteza porabi, enaka, razliki s tretjo barvo (ki ji doda
dve ploščici) pa se spremenita za 3.
trditev: MAT-TEK-SS/invariante-in-monovariante#razlike-vseh-potez
besedilo: »Enako velja za drugi dve potezi.« -/
theorem razlike_vseh_potez (u v : ℤ × ℤ × ℤ) (h : Pec u v) :
    (v.2.2 = u.2.2 + 2 ∧ v.1 - v.2.1 = u.1 - u.2.1 ∧ v.2.2 - v.1 = u.2.2 - u.1 + 3 ∧ v.2.2 - v.2.1 = u.2.2 - u.2.1 + 3) ∨
      (v.2.1 = u.2.1 + 2 ∧ v.1 - v.2.2 = u.1 - u.2.2 ∧ v.2.1 - v.1 = u.2.1 - u.1 + 3 ∧
        v.2.1 - v.2.2 = u.2.1 - u.2.2 + 3) ∨
      (v.1 = u.1 + 2 ∧ v.2.1 - v.2.2 = u.2.1 - u.2.2 ∧ v.1 - v.2.1 = u.1 - u.2.1 + 3 ∧
        v.1 - v.2.2 = u.1 - u.2.2 + 3) := by
  cases h <;> dsimp only <;> omega

example := razlike_vseh_potez _ _ (Pec.bc 13 15 17 (by norm_num) (by norm_num))

/-- Primer 4, odgovor: začetne razlike 2, 2, 4 niso deljive s 3 in nikoli ne bodo; ker bi bila na cilju ena razlika 0,
stanje z vsemi ploščicami iste barve (dve barvi z 0 ploščicami) ni dosegljivo.
trditev: MAT-TEK-SS/invariante-in-monovariante#primer-4-odgovor
besedilo: »Razlike so $15 - 13 = 2$, $17 - 15 = 2$ in $17 - 13 = 4$. Nobena ni deljiva s $3$ in tudi nikoli ne bo. Na cilju pa bi bila ena razlika $0$. Keramičar zato nikoli ne more doseči, da bi bile vse ploščice iste barve.« -/
theorem primer_4_odgovor :
    ((15 : ℤ) - 13 = 2 ∧ (17 : ℤ) - 15 = 2 ∧ (17 : ℤ) - 13 = 4) ∧
      ∀ b s c, Relation.ReflTransGen Pec (13, 15, 17) (b, s, c) →
        (¬ 3 ∣ b - s ∧ ¬ 3 ∣ b - c ∧ ¬ 3 ∣ s - c) ∧ ¬ (b = 0 ∧ s = 0) ∧ ¬ (b = 0 ∧ c = 0) ∧ ¬ (s = 0 ∧ c = 0) := by
  refine ⟨by norm_num, fun b s c h => ?_⟩
  have key : ∀ v, Relation.ReflTransGen Pec (13, 15, 17) v →
      ¬ 3 ∣ v.1 - v.2.1 ∧ ¬ 3 ∣ v.1 - v.2.2 ∧ ¬ 3 ∣ v.2.1 - v.2.2 := by
    intro v hv
    induction hv with
    | refl => decide
    | tail _ h ih => have := razlike_mod_3 _ _ h; tauto
  have := key _ h
  dsimp only at this
  refine ⟨this, ?_, ?_, ?_⟩ <;> rintro ⟨rfl, rfl⟩ <;> omega

example := primer_4_odgovor.2 12 14 19 (.single (Pec.bs 13 15 17 (by norm_num) (by norm_num)))

/-! ## Povzetek in vsakdanje življenje -/

/-- Povzetek: če poteza (relacija R) ohrani količino I in ima cilj drugačno vrednost kot začetek, cilj ni dosegljiv.
trditev: MAT-TEK-SS/invariante-in-monovariante#invarianta
besedilo: »Invarianta je količina ali lastnost, ki je nobena dovoljena poteza ne spremeni. Če se na začetku in na cilju razlikuje, cilj ni dosegljiv.« -/
theorem invarianta {α β : Type*} (R : α → α → Prop) (I : α → β) (hI : ∀ x y, R x y → I x = I y) (z c : α)
    (h : I z ≠ I c) : ¬ Relation.ReflTransGen R z c := by
  intro hr
  apply h
  induction hr with
  | refl => rfl
  | tail _ h' ih => exact (not_ne_iff.mp fun hne => hne ((not_ne_iff.mp fun h2 => hne (absurd ih (by simpa using h2))).trans (hI _ _ h')))

example := invarianta (fun x y : ℤ => y = x + 2) (fun x => x % 2) (by rintro x y rfl; omega) 0 1 (by decide)

/-- V zaporedju nenegativnih celih števil Q₀, Q₁, … se najpozneje po Q₀ korakih zgodi korak, pri katerem vrednost ne pade.
pomozno -/
theorem korak_brez_padca (Q : ℕ → ℤ) (h0 : ∀ n, 0 ≤ Q n) : ∃ n : ℕ, (n : ℤ) ≤ Q 0 ∧ ¬ Q (n + 1) < Q n := by
  by_contra h
  push Not at h
  have := najvec_m_potez Q _ ((Q 0).toNat + 1) rfl h0 fun n hn => h n (by have := h0 0; omega)
  have := h0 0
  omega

/-- Povzetek: poteza je relacija R, monovarianta Q je nenegativno celo število in pri vsaki potezi strogo pade. Tedaj ima vsako
zaporedje k potez z začetkom x₀ največ M = Q(x₀) potez in neskončnega zaporedja potez ni: postopek se konča.
trditev: MAT-TEK-SS/invariante-in-monovariante#povzetek-monovarianta
besedilo: »Če strogo pada in je nenegativno celo število z začetno vrednostjo $M$, se postopek konča po največ $M$ potezah.« -/
theorem povzetek_monovarianta {α : Type*} (R : α → α → Prop) (Q : α → ℤ) (h0 : ∀ x, 0 ≤ Q x)
    (h : ∀ x y, R x y → Q y < Q x) :
    (∀ (x : ℕ → α) (k : ℕ), (∀ n < k, R (x n) (x (n + 1))) → (k : ℤ) ≤ Q (x 0)) ∧
      ¬ ∃ x : ℕ → α, ∀ n, R (x n) (x (n + 1)) := by
  refine ⟨fun x k hx => najvec_m_potez (fun n => Q (x n)) _ k rfl (fun n => h0 _) fun n hn => h _ _ (hx n hn), ?_⟩
  rintro ⟨x, hx⟩
  obtain ⟨n, -, hn⟩ := korak_brez_padca (fun n => Q (x n)) fun n => h0 _
  exact hn (h _ _ (hx n))

example := (povzetek_monovarianta (fun x y : ℕ => y < x) (fun x => (x : ℤ)) (fun _ => Int.natCast_nonneg _)
  (fun _ _ h => by exact_mod_cast h)).1 (fun n => 3 - n) 3 (by decide)

/-- Povzetek: zamenjava sosednjih elementov v napačnem vrstnem redu zmanjša število inverzij za natanko 1.
trditev: MAT-TEK-SS/invariante-in-monovariante#povzetek-inverzije
besedilo: »Število inverzij je monovarianta pri menjavah sosednjih elementov v napačnem vrstnem redu: vsaka taka zamenjava ga zmanjša za natanko $1$.« -/
theorem povzetek_inverzije (p s : List ℕ) (a b : ℕ) (h : b < a) :
    inverzije (p ++ b :: a :: s) = inverzije (p ++ a :: b :: s) - 1 ∧
      inverzije (p ++ b :: a :: s) < inverzije (p ++ a :: b :: s) := by
  have := zamenjava _ _ ⟨p, a, b, s, h, rfl, rfl⟩
  omega

example := povzetek_inverzije [] [] 2 1 (by norm_num)

/-- Menjalno stikalo: luč, zjutraj ugasnjena, po 15 preklopih gori; o stanju odloča le parnost števila preklopov.
trditev: MAT-TEK-SS/invariante-in-monovariante#stikalo
besedilo: »Če je bila zjutraj ugasnjena in je bilo čez dan $15$ preklopov, zvečer gori, kdor koli je preklapljal. Odloča le parnost števila preklopov.« -/
theorem stikalo : not^[15] false = true ∧ ∀ n, not^[n] false = true ↔ Odd n := by
  refine ⟨rfl, fun n => ?_⟩
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', Nat.odd_add_one, ← ih]
    cases not^[n] false <;> simp

/-- Pospravljanje: če je na tleh 14 orodij in vsak večer, dokler tla niso čista, pospraviš vsaj eno (novih ne odlagaš), so tla
čista najkasneje čez 14 večerov.
trditev: MAT-TEK-SS/invariante-in-monovariante#pospravljanje
besedilo: »Če jih je danes $14$, bodo tla čista najkasneje čez $14$ večerov.« -/
theorem pospravljanje (t : ℕ → ℕ) (h0 : t 0 = 14) (h : ∀ n, t (n + 1) ≤ t n - 1) : t 14 = 0 := by
  have h1 := h 0; have h2 := h 1; have h3 := h 2; have h4 := h 3; have h5 := h 4; have h6 := h 5; have h7 := h 6
  have h8 := h 7; have h9 := h 8; have h10 := h 9; have h11 := h 10; have h12 := h 11; have h13 := h 12; have h14 := h 13
  norm_num at h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 h12 h13 h14
  omega

example := pospravljanje (fun n => 14 - n) rfl (fun n => by omega)

/-! ## Preveri se -/

/-- Preveri se: na tleh 4 × 4 brez polj (1, 1) in (2, 2) ostane 6 belih in 8 črnih polj, zato pokritja z dominami ni.
trditev: MAT-TEK-SS/invariante-in-monovariante#kviz-stiri-krat-stiri
besedilo: »Obe zasedeni polji sta beli. Ostane $6$ belih in $8$ črnih polj, vsaka ploščica pa pokrije eno belo in eno črno, zato pokritje ni mogoče.« -/
theorem kviz_stiri_krat_stiri :
    ((1 + 1) % 2 = 0 ∧ (2 + 2) % 2 = 0) ∧ #(barva 2 0 (tla 4 \ {(1, 1), (2, 2)})) = 6 ∧
      #(barva 2 1 (tla 4 \ {(1, 1), (2, 2)})) = 8 ∧
      (∀ l i j, #(barva 2 0 (ploscica 2 l i j)) = 1 ∧ #(barva 2 1 (ploscica 2 l i j)) = 1) ∧
      ¬ ∃ T, Pokritje 2 (tla 4 \ {(1, 1), (2, 2)}) T := by
  have e0 : #(barva 2 0 (tla 4 \ {(1, 1), (2, 2)})) = 6 := by decide +kernel
  have e1 : #(barva 2 1 (tla 4 \ {(1, 1), (2, 2)})) = 8 := by decide +kernel
  refine ⟨by decide, e0, e1, fun l i j => (domina l i j).2, fun ⟨T, hT⟩ => ?_⟩
  have := pokritje_barve hT (c := 0) (by norm_num)
  have := pokritje_barve hT (c := 1) (by norm_num)
  omega

/-- Pomožno: v strogo padajočem seznamu dolžine n je vsak par inverzija: 2I = n(n − 1).
pomozno -/
theorem obratni_red (l : List ℕ) (h : l.Pairwise (· > ·)) : 2 * inverzije l + l.length = l.length * l.length := by
  induction l with
  | nil => rfl
  | cons a t ih =>
    rw [List.pairwise_cons] at h
    have h1 : t.countP (fun b => decide (b < a)) = t.length :=
      List.countP_eq_length.mpr fun b hb => by simpa using h.1 b hb
    rw [inverzije, h1, List.length_cons]
    nlinarith [ih h.2]

/-- Preveri se: 100 dlet v obratnem vrstnem redu ima 100 · 99/2 = 4950 inverzij, urejanje je končano natanko po 4950 zamenjavah;
4950 · 3 = 14850 sekund je 247,5 minute.
trditev: MAT-TEK-SS/invariante-in-monovariante#kviz-sto-dlet
besedilo: »V obratnem vrstnem redu je vsak par inverzija: $\frac{100 \cdot 99}{2} = 4950$ inverzij. Vsaka zamenjava jih odpravi natanko eno, zato je $4950 \cdot 3 = 14850$ sekund, kar je $247{,}5$ minute.« -/
theorem kviz_sto_dlet (l : List ℕ) (hl : l.length = 100) (h : l.Pairwise (· > ·)) (k : ℕ) (l' : List ℕ)
    (hk : Zamenjave k l l') :
    inverzije l = 100 * 99 / 2 ∧ 100 * 99 / 2 = 4950 ∧
      ((∀ l'', ¬ Zamenjava l' l'') ↔ k = 4950) ∧
      4950 * 3 = 14850 ∧ (14850 : ℚ) / 60 = 247.5 := by
  have h1 := obratni_red l h
  rw [hl] at h1
  have h2 := po_k_zamenjavah hk
  refine ⟨by omega, by norm_num, ⟨fun hl' => ?_, fun he l'' hz => ?_⟩, by norm_num, by norm_num⟩
  · have := ((konec_urejanja l').2.2 hl').2; omega
  · have := zamenjava l' l'' hz; omega

example := kviz_sto_dlet ((List.range 100).reverse) (by simp) (by
  rw [List.pairwise_reverse]; exact List.pairwise_lt_range) 0 _ (.nic _)

/-- Preveri se: ničla je mogoča le pri sodi vsoti 1 + … + n. Parnost n ne odloča: n = 10 in n = 12 sta soda, vsota pa je pri
n = 10 liha (55), pri n = 12 soda (78); pri lihem n = 11 je vsota že soda (66).
trditev: MAT-TEK-SS/invariante-in-monovariante#kviz-parnost-vsote
besedilo: »Ne gre za parnost števila $n$, ampak za parnost vsote $1 + 2 + \dots + n$. Pri $n = 11$ je vsota že soda.« -/
theorem kviz_parnost_vsote :
    (∀ n, Relation.ReflTransGen Poteza (tabla n) {0} → Even (tabla n).sum) ∧
      (Even 10 ∧ (tabla 10).sum = 55 ∧ Odd (tabla 10).sum) ∧ (Even 12 ∧ (tabla 12).sum = 78 ∧ Even (tabla 12).sum) ∧
      Odd 11 ∧ (tabla 11).sum = 66 ∧ Even (tabla 11).sum := by
  refine ⟨fun n h => ?_, by decide, by decide, by decide⟩
  have := parnost_zaporedja h
  rw [Int.even_iff, this]; rfl

/-- Pomožno: tabla 1, …, 11 pripelje do ničle: pari (2, 3), …, (10, 11) dajo pet enic, s številom 1 šest enic, te tri ničle, te
ničlo.
pomozno -/
theorem enajst_do_nic : Relation.ReflTransGen Poteza (tabla 11) {0} := by
  have e : tabla 11 = (2 : ℤ) ::ₘ 3 ::ₘ {4, 5, 6, 7, 8, 9, 10, 11, 1} := by decide
  rw [e]
  refine korak 2 3 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {4, 5, 6, 7, 8, 9, 10, 11, 1} = (4 : ℤ) ::ₘ 5 ::ₘ {6, 7, 8, 9, 10, 11, 1, 1} by decide]
  refine korak 4 5 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {6, 7, 8, 9, 10, 11, 1, 1} = (6 : ℤ) ::ₘ 7 ::ₘ {8, 9, 10, 11, 1, 1, 1} by decide]
  refine korak 6 7 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {8, 9, 10, 11, 1, 1, 1} = (8 : ℤ) ::ₘ 9 ::ₘ {10, 11, 1, 1, 1, 1} by decide]
  refine korak 8 9 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {10, 11, 1, 1, 1, 1} = (10 : ℤ) ::ₘ 11 ::ₘ {1, 1, 1, 1, 1} by decide]
  refine korak 10 11 1 _ _ (by decide) ?_
  rw [show (1 : ℤ) ::ₘ {1, 1, 1, 1, 1} = (1 : ℤ) ::ₘ 1 ::ₘ {1, 1, 1, 1} by decide]
  refine korak 1 1 0 _ _ (by decide) ?_
  rw [show (0 : ℤ) ::ₘ {1, 1, 1, 1} = (1 : ℤ) ::ₘ 1 ::ₘ {1, 1, 0} by decide]
  refine korak 1 1 0 _ _ (by decide) ?_
  rw [show (0 : ℤ) ::ₘ {1, 1, 0} = (1 : ℤ) ::ₘ 1 ::ₘ {0, 0} by decide]
  refine korak 1 1 0 _ _ (by decide) ?_
  rw [show (0 : ℤ) ::ₘ {0, 0} = (0 : ℤ) ::ₘ 0 ::ₘ {0} by decide]
  refine korak 0 0 0 _ _ (by decide) ?_
  exact korak 0 0 0 0 _ (by decide) .refl

example := kviz_parnost_vsote.1 11 enajst_do_nic

/-- Preveri se: zadnje število ima parnost vsote n(n + 1)/2, zato mora biti vsota soda, da je 0; pri n = 11 je vsota 66 in
ničla je dosegljiva; najmanjši n > 10 je 11.
trditev: MAT-TEK-SS/invariante-in-monovariante#kviz-najmanjsi-n
besedilo: »Zadnje število ima parnost vsote $\frac{n(n+1)}{2}$, zato mora biti vsota soda. Pri $n = 11$ je vsota $66$. Ničla je res dosegljiva: pari $(2, 3)$, $(4, 5)$, …, $(10, 11)$ dajo pet enic, skupaj z $1$ je to šest enic, te dajo tri ničle, ničle pa ničlo.« -/
theorem kviz_najmanjsi_n :
    (∀ (n : ℕ) (x : ℤ), Relation.ReflTransGen Poteza (tabla n) {x} → (Even x ↔ Even ((n : ℤ) * (n + 1) / 2))) ∧
      (tabla 11).sum = 66 ∧ Relation.ReflTransGen Poteza (tabla 11) {0} ∧
      IsLeast {n : ℕ | 10 < n ∧ Relation.ReflTransGen Poteza (tabla n) {0}} 11 := by
  refine ⟨fun n x h => ?_, by decide, enajst_do_nic, ⟨by norm_num, enajst_do_nic⟩, fun n hn => hn.1⟩
  have h1 := parnost_zaporedja h
  have h2 := vsota_table n
  rw [Multiset.sum_singleton] at h1
  rw [← h2, Int.mul_ediv_cancel_left _ (by norm_num), Int.even_iff, Int.even_iff, h1]

example := kviz_najmanjsi_n.1 11 0 enajst_do_nic

/-- Skok skakača: 2 polji v eno smer in 1 v pravokotno. -/
def Skok (p q : ℤ × ℤ) : Prop :=
  (|q.1 - p.1| = 2 ∧ |q.2 - p.2| = 1) ∨ (|q.1 - p.1| = 1 ∧ |q.2 - p.2| = 2)

/-- Preveri se: skok premakne skakača za 2 + 1 = 3 polja, vsota vrstice in stolpca se spremeni za liho število, barva se
zamenja; po 25 skokih je barva druga kot na začetku, zato skakač ni na začetnem polju.
trditev: MAT-TEK-SS/invariante-in-monovariante#kviz-skakac
besedilo: »Skok premakne skakača za $2 + 1 = 3$ polja, zato se vsota številk vrstice in stolpca spremeni za liho število in barva se zamenja. Po $25$ skokih je barva druga kot na začetku.« -/
theorem kviz_skakac :
    (∀ p q, Skok p q → |q.1 - p.1| + |q.2 - p.2| = 3 ∧ Odd ((q.1 + q.2) - (p.1 + p.2)) ∧
      (q.1 + q.2) % 2 ≠ (p.1 + p.2) % 2) ∧
      ∀ s : ℕ → ℤ × ℤ, (∀ n < 25, Skok (s n) (s (n + 1))) →
        ((s 25).1 + (s 25).2) % 2 ≠ ((s 0).1 + (s 0).2) % 2 ∧ s 25 ≠ s 0 := by
  have key : ∀ p q, Skok p q → |q.1 - p.1| + |q.2 - p.2| = 3 ∧ Odd ((q.1 + q.2) - (p.1 + p.2)) ∧
      (q.1 + q.2) % 2 ≠ (p.1 + p.2) % 2 := by
    intro p q h
    rw [Int.odd_iff]
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2] <;> refine ⟨by norm_num, ?_⟩ <;>
      rcases (abs_eq (by norm_num)).mp h1 with h1 | h1 <;> rcases (abs_eq (by norm_num)).mp h2 with h2 | h2 <;> omega
  refine ⟨key, fun s hs => ?_⟩
  have h : ∀ n ≤ 25, ((s n).1 + (s n).2) % 2 = ((s 0).1 + (s 0).2 + n) % 2 := by
    intro n
    induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      have h1 := ih (by omega)
      have h2 := (key _ _ (hs n (by omega))).2.2
      push_cast; omega
  have h25 := h 25 le_rfl
  have h' : ((s 25).1 + (s 25).2) % 2 ≠ ((s 0).1 + (s 0).2) % 2 := by push_cast at h25; omega
  exact ⟨h', fun he => h' (by rw [he])⟩

example := And.intro (kviz_skakac.1 (0, 0) (2, 1) (by left; decide))
  (kviz_skakac.2 (fun n => (2 * n, n)) (fun n _ => by left; constructor <;> simp [mul_add]))

end Evklid.Lekcije.MAT_TEK_SS.InvarianteInMonovariante
