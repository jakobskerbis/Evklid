/-
vir: content/lessons/MAT-OS-9/statisticna-raziskava.md
sha256: a13c9d03b715ca96c8e8e66fe5736bafe641c7c6cbc423bc781208633a1992b9
Model: podatki so seznami celih števil (`List ℤ`); računa se na njihovi preslikavi v ℝ (`R l`). `sr l` je
vsota/število, `med s` je mediana seznama s, ki je urejen (srednji podatek pri lihem n, sredina obeh srednjih pri
sodem). »Urejeni podatki« so seznam s, ki je permutacija podatkov (`List.Perm`) in je urejen
(`List.Pairwise (· ≤ ·)`), oboje z `decide`. Modus v nalogah: podatek, ki se pojavi največkrat (`List.count`), vsaka druga
vrednost redkeje. Frekvenčna tabela je seznam parov (podatek, f), razpisana v seznam
podatkov (`razpisi`). Frekvenca podatka a je `List.count`, dokazano enaka številu mest v seznamu, kjer stoji a;
relativna frekvenca je `fr l a` = f/n. Kot izseka je `kot l a` = f_r · 360. `Modus l a`: a se pojavi vsaj dvakrat in se noben
podatek ne pojavi pogosteje; če se vsak podatek pojavi enkrat, modusa ni (`modus_obstaja`).
»≈ a« na eno decimalko je |x − a| < 1/20. Neštevilski podatki
(vreme, smer vetra) so naštevni tipi.
Ni v Leanu: koraki raziskave, vrste zbiranja podatkov, izbira prikaza (stolpčni, krožni, črtni diagram) in izbira
srednje vrednosti (Razlaga 5, Povzetek) kot navodila; »modus je edina srednja vrednost za neštevilske, neurejene podatke« in
kviz 5 o povprečju/mediani smeri (pomen, ne trditev; dokazan je le modus); »en izstopajoč podatek močno premakne
povprečje, mediane skoraj ne« splošno (opis; dokazano na tednih iz Razlage 3, Primeru 1 in kvizu 4); simulacija
»Srednje vrednosti podatkov« (pik ni v besedilu); zgodba o Tini (podatki niso dani, le »okoli 19«); kviz 1
(definicija mediane); kviz 3 in Pogoste napake kot razlaga (dokazani so računi); ponujeni odgovori v Preveri se.
Lean: x/0 = 0; splošne trditve o sredini imajo zato neprazen seznam.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.StatisticnaRaziskava

/-- Podatki kot realna števila. -/
noncomputable def R (l : List ℤ) : List ℝ := l.map (↑)

/-- Aritmetična sredina (povprečje) seznama. -/
noncomputable def sr (l : List ℝ) : ℝ := l.sum / l.length

/-- Mediana urejenega seznama: srednji podatek (lih n) ali sredina obeh srednjih (sod n). -/
noncomputable def med (s : List ℝ) : ℝ :=
  if s.length % 2 = 1 then s.getD (s.length / 2) 0 else (s.getD (s.length / 2 - 1) 0 + s.getD (s.length / 2) 0) / 2

/-- Frekvenčna tabela (pari podatek, frekvenca), razpisana v seznam podatkov. -/
def razpisi (t : List (ℤ × ℕ)) : List ℤ := t.flatMap fun p => List.replicate p.2 p.1

/-! ## Splošne trditve -/

/-- Relativna frekvenca podatka a: delež f/n. -/
def fr {α : Type*} [DecidableEq α] (l : List α) (a : α) : ℚ := (l.count a : ℚ) / l.length

/-- Kot izseka podatka a v krožnem diagramu (v stopinjah). -/
def kot {α : Type*} [DecidableEq α] (l : List α) (a : α) : ℚ := fr l a * 360

/-- a je modus: se ponovi (vsaj dvakrat) in noben podatek se ne pojavi pogosteje; če se vsak podatek pojavi enkrat, modusa ni. -/
def Modus {α : Type*} [DecidableEq α] (l : List α) (a : α) : Prop := 1 < l.count a ∧ ∀ b ∈ l, l.count b ≤ l.count a

/-- `List.count` prešteje mesta i v seznamu, na katerih stoji a.
pomozno – opravičilo definicije frekvence -/
theorem frekvenca_mesta {α : Type*} [DecidableEq α] (l : List α) (a : α) :
    l.count a = (Finset.univ.filter fun i : Fin l.length => l.get i = a).card := by
  induction l with
  | nil => simp
  | cons b l ih =>
    rw [List.count_cons, ih]
    refine Eq.trans ?_ (Fin.card_filter_univ_succ (n := l.length) fun i => (b :: l).get i = a).symm
    simp only [List.get_eq_getElem, List.length_cons, Fin.val_zero, List.getElem_cons_zero, Fin.val_succ,
      List.getElem_cons_succ, beq_iff_eq]
    split_ifs <;> omega

/-- Vsota relativnih frekvenc vseh različnih podatkov je 1.
pomozno – orodje za frekvenčno tabelo in kote izsekov -/
theorem fr_vsota {α : Type*} [DecidableEq α] (l : List α) (hl : l ≠ []) : ∑ a ∈ l.toFinset, fr l a = 1 := by
  unfold fr
  rw [← Finset.sum_div, ← Nat.cast_sum, List.sum_toFinset_count_eq_length]
  exact div_self (Nat.cast_ne_zero.mpr (List.length_pos_of_ne_nil hl).ne')
/-- Predpostavka trditve `fr_vsota` se da izpolniti. -/
example := fr_vsota [2, 3, 3, 4] (by simp)

/-- Razlaga 1, korak 3: frekvenca f podatka a je število mest, na katerih se pojavi; relativna frekvenca je delež f/n (n je
število vseh podatkov). Frekvence vseh različnih podatkov dajo skupaj n, relativne frekvence pa 1.
trditev: MAT-OS-9/statisticna-raziskava#relativna-frekvenca
besedilo: »**Frekvenca** $f$ pove, kolikokrat se podatek pojavi. **Relativna frekvenca** je delež: $f_r = \dfrac{f}{n}$, kjer je $n$ število vseh podatkov.« -/
theorem relativna_frekvenca {α : Type*} [DecidableEq α] (l : List α) (hl : l ≠ []) (a : α) :
    fr l a = ((Finset.univ.filter fun i : Fin l.length => l.get i = a).card : ℚ) / l.length ∧
      ∑ b ∈ l.toFinset, l.count b = l.length ∧ ∑ b ∈ l.toFinset, fr l b = 1 :=
  ⟨by rw [← frekvenca_mesta]; rfl, List.sum_toFinset_count_eq_length l, fr_vsota l hl⟩
/-- Predpostavka trditve `relativna_frekvenca` se da izpolniti (podatki 2, 3, 3, 4). -/
example := relativna_frekvenca [2, 3, 3, 4] (by simp) 3

/-- Povzetek: frekvenca f je število mest, na katerih je podatek a; relativna frekvenca f/n je med 0 in 1 in n · f_r = f.
trditev: MAT-OS-9/statisticna-raziskava#povzetek-frekvenca
besedilo: »Frekvenca $f$ pove, kolikokrat se podatek pojavi; relativna frekvenca $f_r = \dfrac{f}{n}$.« -/
theorem povzetek_frekvenca {α : Type*} [DecidableEq α] (l : List α) (hl : l ≠ []) (a : α) :
    l.count a = (Finset.univ.filter fun i : Fin l.length => l.get i = a).card ∧ fr l a = (l.count a : ℚ) / l.length ∧
      l.length * fr l a = l.count a ∧ 0 ≤ fr l a ∧ fr l a ≤ 1 := by
  have hn : (0 : ℚ) < l.length := Nat.cast_pos.mpr (List.length_pos_of_ne_nil hl)
  refine ⟨frekvenca_mesta l a, rfl, by unfold fr; field_simp, by unfold fr; positivity, ?_⟩
  unfold fr
  rw [div_le_one hn]
  exact_mod_cast List.count_le_length
/-- Predpostavka trditve `povzetek_frekvenca` se da izpolniti (podatki 2, 3, 3, 4). -/
example := povzetek_frekvenca [2, 3, 3, 4] (by simp) 3

/-- Razlaga 3: povprečje x̄ = vsota/število je edino število c, ki bi pri n enakih podatkih dalo isto vsoto:
c + c + ⋯ + c (n-krat) = vsota vseh podatkov.
trditev: MAT-OS-9/statisticna-raziskava#povprecje-obrazec
besedilo: »$$\bar{x} = \frac{\text{vsota vseh podatkov}}{\text{število podatkov}}$$« -/
theorem povprecje_obrazec (l : List ℝ) (hl : l ≠ []) (c : ℝ) :
    c = l.sum / l.length ↔ (List.replicate l.length c).sum = l.sum := by
  have hn : (l.length : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (List.length_pos_of_ne_nil hl).ne'
  rw [List.sum_replicate, nsmul_eq_mul, eq_div_iff hn, mul_comm]
/-- Predpostavka trditve `povprecje_obrazec` se da izpolniti (teden iz uganke). -/
example := povprecje_obrazec [22, 23, 24, 25, 6] (by simp) 20

/-- Modus obstaja natanko tedaj, ko se vsaj en podatek ponovi.
pomozno – obstoj najpogostejšega podatka -/
theorem modus_obstaja {α : Type*} [DecidableEq α] (l : List α) : (∃ a, Modus l a) ↔ ¬ l.Nodup := by
  rw [List.nodup_iff_count_le_one, not_forall]
  refine ⟨fun ⟨a, h, _⟩ => ⟨a, by omega⟩, fun ⟨c, hc⟩ => ?_⟩
  have hc' : c ∈ l := List.count_pos_iff.1 (by omega)
  obtain ⟨a, _, h⟩ := l.toFinset.exists_max_image (fun a => l.count a) ⟨c, List.mem_toFinset.2 hc'⟩
  have := h c (List.mem_toFinset.2 hc')
  exact ⟨a, by omega, fun b hb => h b (List.mem_toFinset.2 hb)⟩

/-- Zgleda za `modus_obstaja`: pri 0, 4, 0 modus je, pri 7, 2, 9, 4, 5 ga ni. -/
example : (∃ a, Modus [0, 4, 0] a) ∧ ¬ ∃ a, Modus [7, 2, 9, 4, 5] a := by
  rw [modus_obstaja, modus_obstaja]; decide

/-- V urejenem seznamu je podatek na mestu j vsaj tolikšen kot podatek na zgodnejšem mestu i.
pomozno – orodje za mediano -/
theorem urejen_mesta (s : List ℝ) (hu : s.Pairwise (· ≤ ·)) (i j : ℕ) (hij : i ≤ j) (hj : j < s.length) :
    s.getD i 0 ≤ s.getD j 0 := by
  rw [List.getD_eq_getElem _ _ (hij.trans_lt hj), List.getD_eq_getElem _ _ hj]
  rcases hij.eq_or_lt with rfl | h
  · exact le_rfl
  · exact List.pairwise_iff_getElem.mp hu i j (hij.trans_lt hj) hj h
/-- Predpostavke trditve `urejen_mesta` se dajo izpolniti. -/
example := urejen_mesta [0, 3, 9] (by norm_num) 0 2 (by norm_num) (by simp)

/-- Urejanje ne spremeni povprečja: za permutacijo s podatkov l je sr s = sr l.
pomozno – orodje (urejanje ne spremeni povprečja); lekcija tega ne pove kot trditev -/
theorem sr_perm {l s : List ℤ} (h : l.Perm s) : sr (R l) = sr (R s) := by
  unfold sr R
  rw [(h.map _).sum_eq, (h.map _).length_eq]

/-- Predpostavka `sr_perm` se da izpolniti (Primer 1). -/
example := sr_perm (l := [0, 4, 0, 12, 3, 0, 9]) (s := [0, 0, 0, 3, 4, 9, 12]) (by decide)

/-- Razlaga 3, Primer 3 (formula): iz x̄ = vsota/n sledi vsota = x̄ · n (n ≠ 0).
trditev: MAT-OS-9/statisticna-raziskava#vsota-iz-sredine
besedilo: »Iz $\bar{x} = \dfrac{\text{vsota}}{n}$ sledi $\text{vsota} = \bar{x} \cdot n$.« -/
theorem vsota_iz_sredine (l : List ℝ) (hl : l.length ≠ 0) : l.sum = sr l * l.length := by
  unfold sr
  have : (l.length : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hl
  field_simp

/-- Predpostavka `vsota_iz_sredine` se da izpolniti. -/
example := vsota_iz_sredine [22, 23, 24, 25, 6] (by simp)

/-- Primer 1 (obrazec) za n = 2k + 1 urejenih podatkov s: povprečje · n je vsota; mediana je srednji podatek (na mestu k,
šteto od 0): k podatkov pred njim ni večjih, k podatkov za njim ni manjših; modus (najpogostejši podatek)
obstaja natanko, ko se kateri podatek ponovi.
trditev: MAT-OS-9/statisticna-raziskava#srednje-vrednosti
besedilo: »$\bar{x} = \dfrac{\text{vsota podatkov}}{n}$; mediana je srednji podatek urejenih podatkov; modus je najpogostejši podatek.« -/
theorem srednje_vrednosti (s : List ℝ) (k : ℕ) (hn : s.length = 2 * k + 1) (hu : s.Pairwise (· ≤ ·)) :
    sr s = s.sum / (2 * k + 1) ∧ s.sum = sr s * (2 * k + 1) ∧ med s = s.getD k 0 ∧ (∀ i < k, s.getD i 0 ≤ med s) ∧
      (∀ j, k < j → j < 2 * k + 1 → med s ≤ s.getD j 0) ∧ ((∃ a, Modus s a) ↔ ¬ s.Nodup) := by
  have hm : med s = s.getD k 0 := by
    unfold med
    rw [ite_eq_left (by omega), show s.length / 2 = k by omega]
  have hv := vsota_iz_sredine s (by omega)
  have hc : (s.length : ℝ) = 2 * k + 1 := by rw [hn]; push_cast; ring
  refine ⟨by unfold sr; rw [hc], by rw [← hc]; exact hv, hm, fun i hi => ?_, fun j hj hj' => ?_, modus_obstaja s⟩
  · rw [hm]; exact urejen_mesta s hu i k hi.le (by omega)
  · rw [hm]; exact urejen_mesta s hu k j hj.le (by omega)
/-- Predpostavke trditve `srednje_vrednosti` se dajo izpolniti (urejeni podatki Primera 1). -/
example := srednje_vrednosti [0, 0, 0, 3, 4, 9, 12] 3 (by simp) (by norm_num)

/-- Primer 4 (obrazec) za n = 2k > 0 urejenih podatkov s: srednja podatka sta na mestih k − 1 in k (šteto od 0), mediana je
njuna aritmetična sredina; prvih k podatkov ni večjih, zadnjih k ni manjših od nje. Povprečje je vsota/n.
trditev: MAT-OS-9/statisticna-raziskava#mediana-sodo
besedilo: »Pri sodem številu podatkov je mediana aritmetična sredina obeh srednjih podatkov; $\bar{x} = \dfrac{\text{vsota}}{n}$.« -/
theorem mediana_sodo (s : List ℝ) (k : ℕ) (hk : 0 < k) (hn : s.length = 2 * k) (hu : s.Pairwise (· ≤ ·)) :
    med s = sr [s.getD (k - 1) 0, s.getD k 0] ∧ (∀ i < k, s.getD i 0 ≤ med s) ∧
      (∀ j, k ≤ j → j < 2 * k → med s ≤ s.getD j 0) ∧ sr s = s.sum / (2 * k) ∧ s.sum = sr s * (2 * k) := by
  have hm : med s = (s.getD (k - 1) 0 + s.getD k 0) / 2 := by
    unfold med
    rw [ite_eq_right (by omega), show s.length / 2 = k by omega]
  have hc : (s.length : ℝ) = 2 * k := by rw [hn]; push_cast; ring
  have h0 := urejen_mesta s hu (k - 1) k (by omega) (by omega)
  refine ⟨by rw [hm]; norm_num [sr], fun i hi => ?_, fun j hj hj' => ?_, by unfold sr; rw [hc],
    by rw [← hc]; exact vsota_iz_sredine s (by omega)⟩
  · have := urejen_mesta s hu i (k - 1) (by omega) (by omega)
    rw [hm]; linarith
  · have := urejen_mesta s hu k j hj (by omega)
    rw [hm]; linarith
/-- Predpostavke trditve `mediana_sodo` se dajo izpolniti (urejeni podatki Primera 4). -/
example := mediana_sodo [-4, -3, -1, 0, 1, 2] 3 (by norm_num) (by simp) (by norm_num)

/-- Primer 2 (formula za frekvenčno tabelo): vsota razpisanih podatkov je vsota (podatek · f), število podatkov
je vsota frekvenc.
trditev: MAT-OS-9/statisticna-raziskava#tabela-vsota
besedilo: »Vsak podatek pomnožimo s frekvenco, ker se ponovi tolikokrat.« -/
theorem tabela_vsota (t : List (ℤ × ℕ)) :
    (razpisi t).sum = (t.map fun p => (p.2 : ℤ) * p.1).sum ∧ (razpisi t).length = (t.map Prod.snd).sum := by
  induction t with
  | nil => simp [razpisi]
  | cons p t ih =>
    obtain ⟨ih1, ih2⟩ := ih
    simp only [razpisi, List.flatMap_cons, List.sum_append, List.length_append, List.map_cons,
      List.sum_cons, List.sum_replicate, List.length_replicate, nsmul_eq_mul] at ih1 ih2 ⊢
    exact ⟨by rw [ih1], by rw [ih2]⟩

/-- Povprečje razpisane frekvenčne tabele je vsota (podatek · f), deljena z vsoto frekvenc.
pomozno – skupna lema za obe navedbi obrazca -/
theorem tabela_povprecje (t : List (ℤ × ℕ)) :
    sr (R (razpisi t)) = ((t.map fun p => p.1 * (p.2 : ℤ)).sum : ℤ) / ((t.map Prod.snd).sum : ℕ) := by
  obtain ⟨h1, h2⟩ := tabela_vsota t
  unfold sr R
  rw [List.length_map, h2, show (fun p : ℤ × ℕ => p.1 * (p.2 : ℤ)) = fun p => (p.2 : ℤ) * p.1 from
    funext fun p => mul_comm _ _, ← h1]
  congr 1
  exact (map_list_sum (Int.castRingHom ℝ) _).symm

/-- Primer 2 (obrazec): za podatke iz frekvenčne tabele t je x̄ = vsota (podatek · f)/n, n je vsota frekvenc. Kot izseka
podatka a s frekvenco f je f/n · 360°; izseki vseh različnih podatkov sestavijo poln krog 360°.
trditev: MAT-OS-9/statisticna-raziskava#tabela-obrazec
besedilo: »Pri frekvenčni tabeli: $\bar{x} = \dfrac{\text{vsota (podatek} \cdot f)}{n}$; kot izseka $= \dfrac{f}{n} \cdot 360°$« -/
theorem tabela_obrazec (t : List (ℤ × ℕ)) (ht : razpisi t ≠ []) (a : ℤ) :
    sr (R (razpisi t)) = ((t.map fun p => p.1 * (p.2 : ℤ)).sum : ℤ) / ((t.map Prod.snd).sum : ℕ) ∧
      kot (razpisi t) a = ((razpisi t).count a : ℚ) / ((t.map Prod.snd).sum : ℕ) * 360 ∧
      ∑ b ∈ (razpisi t).toFinset, kot (razpisi t) b = 360 := by
  refine ⟨tabela_povprecje t, by rw [← (tabela_vsota t).2]; rfl, ?_⟩
  unfold kot
  rw [← Finset.sum_mul, fr_vsota _ ht, one_mul]
/-- Predpostavka trditve `tabela_obrazec` se da izpolniti (gnezda iz Primera 2). -/
example := tabela_obrazec [(2, 2), (3, 5), (4, 8), (5, 5)] (by decide) 4

/-- Povzetek (povprečje): vsota = x̄ · n; pri frekvenčni tabeli vsak podatek pomnožimo s frekvenco, vsoto pa delimo z vsoto
frekvenc.
trditev: MAT-OS-9/statisticna-raziskava#povzetek-povprecje
besedilo: »Povprečje $\bar{x} = \dfrac{\text{vsota}}{n}$; pri tabeli vsak podatek pomnožimo s frekvenco.« -/
theorem povzetek_povprecje (l : List ℤ) (hl : l ≠ []) (t : List (ℤ × ℕ)) :
    sr (R l) = (l.sum : ℤ) / l.length ∧ (R l).sum = sr (R l) * l.length ∧
      sr (R (razpisi t)) = ((t.map fun p => p.1 * (p.2 : ℤ)).sum : ℤ) / ((t.map Prod.snd).sum : ℕ) := by
  have hlen : (R l).length = l.length := List.length_map _
  refine ⟨?_, ?_, tabela_povprecje t⟩
  · unfold sr
    rw [hlen]
    congr 1
    exact (map_list_sum (Int.castRingHom ℝ) l).symm
  · have := vsota_iz_sredine (R l) (by rw [hlen]; exact (List.length_pos_of_ne_nil hl).ne')
    rwa [hlen] at this
/-- Predpostavka trditve `povzetek_povprecje` se da izpolniti (zimski teden, gnezda). -/
example := povzetek_povprecje [-3, 1, -1, 2, -4, 0] (by simp) [(2, 2), (3, 5), (4, 8), (5, 5)]

/-- Korak za korakom, 7. korak (preveri): povprečje leži med najmanjšim in največjim podatkom — če so vsi
podatki nepraznega seznama med a in b, je a ≤ x̄ ≤ b.
trditev: MAT-OS-9/statisticna-raziskava#sr-med-mejama
besedilo: »povprečje mora biti med najmanjšim ($2$) in največjim ($9$) podatkom« -/
theorem sr_med_mejama (l : List ℝ) (hl : l ≠ []) (a b : ℝ) (h : ∀ x ∈ l, a ≤ x ∧ x ≤ b) :
    a ≤ sr l ∧ sr l ≤ b := by
  unfold sr
  have hn : (0 : ℝ) < l.length := by exact_mod_cast List.length_pos_of_ne_nil hl
  have h1 : l.length • a ≤ l.sum := List.length_nsmul_le_sum l a fun x hx => (h x hx).1
  have h2 : l.sum ≤ l.length • b := List.sum_le_length_nsmul l b fun x hx => (h x hx).2
  rw [nsmul_eq_mul] at h1 h2
  constructor
  · rw [le_div_iff₀ hn]; linarith
  · rw [div_le_iff₀ hn]; linarith

/-- Predpostavke `sr_med_mejama` se dajo izpolniti (sončne ure 2, 4, 5, 7, 9 med 2 in 9). -/
example := sr_med_mejama [2, 4, 5, 7, 9] (by simp) 2 9 (by
  intro x hx
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
  rcases hx with rfl | rfl | rfl | rfl | rfl <;> norm_num)

/-- Razlaga 4, Premisli 2 (dež): pet suhih dni (0 mm) in dva deževna (0 < a ≤ b): urejeni podatki
0, 0, 0, 0, 0, a, b imajo mediano 0, povprečje pa je večje od 0, torej večje od mediane.
trditev: MAT-OS-9/statisticna-raziskava#suhi-dnevi
besedilo: »Mediana je $0\,\mathrm{mm}$, ker je več kot polovica dni suhih. Dva deževna dneva pa dvigneta vsoto, zato je povprečje večje od $0$.« -/
theorem suhi_dnevi (a b : ℝ) (ha : 0 < a) (hab : a ≤ b) :
    [0, 0, 0, 0, 0, a, b].Pairwise (· ≤ ·) ∧ med [0, 0, 0, 0, 0, a, b] = 0 ∧
    med [0, 0, 0, 0, 0, a, b] < sr [0, 0, 0, 0, 0, a, b] := by
  have hm : med [0, 0, 0, 0, 0, a, b] = 0 := by norm_num [med]
  refine ⟨?_, hm, ?_⟩
  · have h1 := ha.le
    have h2 := ha.le.trans hab
    simp [h1, h2, hab]
  · rw [hm]
    unfold sr
    norm_num
    linarith

/-- Predpostavke `suhi_dnevi` se dajo izpolniti (a = 9, b = 12). -/
example := suhi_dnevi 9 12 (by norm_num) (by norm_num)

/-- Primer 3, korak 1: vsakih šest dni s povprečjem 14 ima vsoto 14 · 6 = 84, čeprav posameznih temperatur ne poznamo.
trditev: MAT-OS-9/statisticna-raziskava#primer3-korak1
besedilo: »Vsota prvih šestih dni: $14 \cdot 6 = 84$, torej $84\,°\mathrm{C}$. Posameznih temperatur ne poznamo, vsoto pa lahko izračunamo iz povprečja.« -/
theorem primer3_korak1 (l : List ℝ) (hn : l.length = 6) (h6 : sr l = 14) : l.sum = 14 * 6 ∧ (14:ℝ) * 6 = 84 := by
  rw [vsota_iz_sredine l (by omega), h6, hn]; norm_num
/-- Predpostavke trditve `primer3_korak1` se dajo izpolniti (šest dni s povprečjem 14). -/
example := primer3_korak1 [14, 12, 16, 13, 15, 14] (by simp) (by norm_num [sr])

/-- Primer 3, korak 2: vsakih sedem dni s povprečjem 15 ima vsoto 15 · 7 = 105.
trditev: MAT-OS-9/statisticna-raziskava#primer3-korak2
besedilo: »Vsota vseh sedmih dni: $15 \cdot 7 = 105$, torej $105\,°\mathrm{C}$.« -/
theorem primer3_korak2 (l : List ℝ) (hn : l.length = 7) (h7 : sr l = 15) : l.sum = 15 * 7 ∧ (15:ℝ) * 7 = 105 := by
  rw [vsota_iz_sredine l (by omega), h7, hn]; norm_num
/-- Predpostavke trditve `primer3_korak2` se dajo izpolniti (šest dni s povprečjem 14 in sedmi 21). -/
example := primer3_korak2 [14, 12, 16, 13, 15, 14, 21] (by simp) (by norm_num [sr])

/-- Primer 3, korak 3: sedmi dan t je razlika vsote sedmih in vsote prvih šestih dni: 105 − 84 = 21.
trditev: MAT-OS-9/statisticna-raziskava#primer3-korak3
besedilo: »Sedmi dan je razlika vsot: $105 - 84 = 21$, torej $21\,°\mathrm{C}$.« -/
theorem primer3_korak3 (l : List ℝ) (t : ℝ) (hn : l.length = 6) (h6 : sr l = 14) (h7 : sr (l ++ [t]) = 15) :
    t = (l ++ [t]).sum - l.sum ∧ (l ++ [t]).sum - l.sum = 105 - 84 ∧ t = 21 := by
  have h1 := primer3_korak1 l hn h6
  have h2 := primer3_korak2 (l ++ [t]) (by simp [hn]) h7
  have h3 : (l ++ [t]).sum = l.sum + t := by simp
  refine ⟨by linarith, by linarith, by linarith⟩
/-- Predpostavke trditve `primer3_korak3` se dajo izpolniti. -/
example := primer3_korak3 [14, 12, 16, 13, 15, 14] 21 (by simp) (by norm_num [sr]) (by norm_num [sr])

/-- Primer 3 (manjkajoči dan), splošno: če je povprečje šestih dni 14, je povprečje sedmih dni (sedmi dan t)
enako 15 natanko pri t = 21 (vsota 6 dni 14 · 6 = 84, vsota 7 dni 15 · 7 = 105, 105 − 84 = 21).
trditev: MAT-OS-9/statisticna-raziskava#primer3
besedilo: »Odgovor: sedmi dan je bilo $21\,°\mathrm{C}$.« -/
theorem primer3 (l : List ℝ) (t : ℝ) (hn : l.length = 6) (h6 : sr l = 14) : sr (l ++ [t]) = 15 ↔ t = 21 := by
  have hs : l.sum = 84 := by
    rw [vsota_iz_sredine l (by omega), h6, hn]; norm_num
  unfold sr
  rw [List.sum_append, List.length_append, hs, hn]
  norm_num
  constructor <;> intro h <;> linarith

/-- Predpostavke `primer3` se dajo izpolniti (šest dni po 14 °C). -/
example := primer3 [14, 12, 16, 13, 15, 14] 21 (by simp) (by norm_num [sr])

/-- Primer 3, koraki: 14 · 6 = 84, 15 · 7 = 105, 105 − 84 = 21 > 14.
trditev: MAT-OS-9/statisticna-raziskava#primer3-koraki
besedilo: »$14 \cdot 6 = 84$, torej $84\,°\mathrm{C}$. Posameznih temperatur ne poznamo, vsoto pa lahko izračunamo iz povprečja. 2. Vsota vseh sedmih dni: $15 \cdot 7 = 105$, torej $105\,°\mathrm{C}$. 3. Sedmi dan je razlika vsot: $105 - 84 = 21$, torej $21\,°\mathrm{C}$. 4. Preverimo smiselnost: sedmi dan je toplejši od starega povprečja« -/
theorem primer3_koraki : (14 : ℝ) * 6 = 84 ∧ (15 : ℝ) * 7 = 105 ∧ (105 : ℝ) - 84 = 21 ∧ (14 : ℝ) < 21 := by
  norm_num

/-! ## Uganka in Razlaga -/

/-- Zakaj se tega učimo (uganka): 22, 23, 24, 25, 6 imajo povprečje 20, štirje od petih dni so toplejši od 20.
trditev: MAT-OS-9/statisticna-raziskava#uganka
besedilo: »Rešitev obstaja: $22$, $23$, $24$, $25$ in $6\,°\mathrm{C}$.« -/
theorem uganka : sr (R [22, 23, 24, 25, 6]) = 20 ∧
    ([22, 23, 24, 25, 6] : List ℤ).countP (fun x => decide (20 < x)) = 4 := by
  refine ⟨by norm_num [sr, R], by decide⟩

/-- Razlaga 2 (vreme 10 dni): 5 + 3 + 2 = 10; relativne frekvence 50 %, 30 %, 20 %; koti 180°, 108°, 72°
(skupaj 360°).
trditev: MAT-OS-9/statisticna-raziskava#vreme-tabela
besedilo: »| sončno | $5$ | $50\,\%$ | $180°$ | | oblačno | $3$ | $30\,\%$ | $108°$ | | deževno | $2$ | $20\,\%$ | $72°$ |« -/
theorem vreme_tabela : (5 : ℝ) + 3 + 2 = 10 ∧ (5 : ℝ) / 10 = 50 / 100 ∧ (3 : ℝ) / 10 = 30 / 100 ∧
    (2 : ℝ) / 10 = 20 / 100 ∧ (5 : ℝ) / 10 * 360 = 180 ∧ (3 : ℝ) / 10 * 360 = 108 ∧ (2 : ℝ) / 10 * 360 = 72 ∧
    (180 : ℝ) + 108 + 72 = 360 := by
  norm_num

/-- Vreme (neštevilski podatek). -/
inductive Vreme
  | soncno
  | oblacno
  | dezevno
  deriving DecidableEq

/-- Razlaga 4: modus vremena iz tabele je »sončno« (5-krat, drugo redkeje).
trditev: MAT-OS-9/statisticna-raziskava#vreme-modus
besedilo: »Lahko pa povemo, kaj se je zgodilo največkrat: sončno vreme.« -/
theorem vreme_modus :
    let l := List.replicate 5 Vreme.soncno ++ List.replicate 3 Vreme.oblacno ++ List.replicate 2 Vreme.dezevno
    l.count Vreme.soncno = 5 ∧ ∀ v ∈ l, v ≠ Vreme.soncno → l.count v < 5 := by
  decide

/-- Povzetek (krožni diagram): kot izseka je f_r · 360°, zato je izsek tolikšen del polnega kota, kolikršen je delež podatka;
pogostejši podatek ima večji kot. Za deset dni vremena iz Razlage 2 dobimo 180°, 108° in 72°.
trditev: MAT-OS-9/statisticna-raziskava#povzetek-kot
besedilo: »kot $= f_r \cdot 360°$« -/
theorem povzetek_kot {α : Type*} [DecidableEq α] (l : List α) (hl : l ≠ []) (a b : α) :
    kot l a / 360 = (l.count a : ℚ) / l.length ∧ (kot l a < kot l b ↔ l.count a < l.count b) ∧
      (let v := List.replicate 5 Vreme.soncno ++ List.replicate 3 Vreme.oblacno ++ List.replicate 2 Vreme.dezevno
       kot v Vreme.soncno = 180 ∧ kot v Vreme.oblacno = 108 ∧ kot v Vreme.dezevno = 72) := by
  have hn : (0 : ℚ) < l.length := Nat.cast_pos.mpr (List.length_pos_of_ne_nil hl)
  refine ⟨by unfold kot fr; field_simp, ?_, ?_⟩
  · unfold kot fr
    rw [mul_lt_mul_iff_left₀ (by norm_num), div_lt_div_iff_of_pos_right hn, Nat.cast_lt]
  · norm_num [kot, fr, List.count_append, List.count_replicate]
/-- Predpostavka trditve `povzetek_kot` se da izpolniti. -/
example := povzetek_kot [2, 3, 3, 4] (by simp) 2 3

/-- Razlaga 3: maj (18, 20, 21, 19, 22) in teden iz uganke (22, 23, 24, 25, 6) imata vsoto 100 in povprečje
20; urejena sta 18, 19, 20, 21, 22 in 6, 22, 23, 24, 25, mediani sta 20 in 23.
trditev: MAT-OS-9/statisticna-raziskava#dva-tedna
besedilo: »V obeh tednih je vsota temperatur $100$. Ko jo delimo s $5$, dobimo $20$.« -/
theorem dva_tedna :
    (R [18, 20, 21, 19, 22]).sum = 100 ∧ (R [22, 23, 24, 25, 6]).sum = 100 ∧
    sr (R [18, 20, 21, 19, 22]) = 20 ∧ sr (R [22, 23, 24, 25, 6]) = 20 ∧
    ([18, 20, 21, 19, 22] : List ℤ).Perm [18, 19, 20, 21, 22] ∧ ([18, 19, 20, 21, 22] : List ℤ).Pairwise (· ≤ ·) ∧
    ([22, 23, 24, 25, 6] : List ℤ).Perm [6, 22, 23, 24, 25] ∧ ([6, 22, 23, 24, 25] : List ℤ).Pairwise (· ≤ ·) ∧
    med (R [18, 19, 20, 21, 22]) = 20 ∧ med (R [6, 22, 23, 24, 25]) = 23 := by
  refine ⟨by norm_num [R], by norm_num [R], by norm_num [sr, R], by norm_num [sr, R], by decide, by decide,
    by decide, by decide, by norm_num [med, R], by norm_num [med, R]⟩

/-- Razlaga 3, Premisli 1: s šestim dnem 26 so urejeni podatki 6, 22, 23, 24, 25, 26 in mediana je
(23 + 24)/2 = 23,5.
trditev: MAT-OS-9/statisticna-raziskava#sesti-dan
besedilo: »Urejeni podatki so $6$, $22$, $23$, $24$, $25$, $26$. Na sredini sta $23$ in $24$, zato je mediana $\dfrac{23 + 24}{2} = 23{,}5\,°\mathrm{C}$.« -/
theorem sesti_dan : ([22, 23, 24, 25, 6, 26] : List ℤ).Perm [6, 22, 23, 24, 25, 26] ∧
    ([6, 22, 23, 24, 25, 26] : List ℤ).Pairwise (· ≤ ·) ∧ med (R [6, 22, 23, 24, 25, 26]) = (23 + 24) / 2 ∧
    ((23 : ℝ) + 24) / 2 = 235 / 10 := by
  refine ⟨by decide, by decide, by norm_num [med, R], by norm_num⟩

/-- Razlaga 4: podatki imajo lahko več modusov (npr. 1, 1, 2, 2, 3: 1 in 2 sta oba najpogostejša).
trditev: MAT-OS-9/statisticna-raziskava#vec-modusov
besedilo: »Podatki imajo lahko tudi več modusov« -/
theorem vec_modusov : ([1, 1, 2, 2, 3] : List ℤ).count 1 = 2 ∧ ([1, 1, 2, 2, 3] : List ℤ).count 2 = 2 ∧
    ∀ v ∈ ([1, 1, 2, 2, 3] : List ℤ), ([1, 1, 2, 2, 3] : List ℤ).count v ≤ 2 := by
  decide
/-- Predpostavke trditve `vec_modusov` se dajo izpolniti. -/
example := vec_modusov.2.2 3 (by decide)

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: vsota sedmih meritev (med njimi trije suhi dnevi po 0 mm) je 28; meritev je 7, deževni dnevi so le 4.
trditev: MAT-OS-9/statisticna-raziskava#primer1-korak1
besedilo: »Vsota: $0 + 4 + 0 + 12 + 3 + 0 + 9 = 28$. Suhe dni štejemo zraven, saj so tudi to meritve.« -/
theorem primer1_korak1 : ([0, 4, 0, 12, 3, 0, 9] : List ℤ).sum = 0 + 4 + 0 + 12 + 3 + 0 + 9 ∧
    ([0, 4, 0, 12, 3, 0, 9] : List ℤ).sum = 28 ∧ ([0, 4, 0, 12, 3, 0, 9] : List ℤ).length = 7 ∧
    ([0, 4, 0, 12, 3, 0, 9] : List ℤ).count 0 = 3 ∧
    (([0, 4, 0, 12, 3, 0, 9] : List ℤ).filter (· ≠ 0)).length = 4 := by
  decide

/-- Primer 1, korak 2: povprečje sedmih meritev je 28/7 = 4.
trditev: MAT-OS-9/statisticna-raziskava#primer1-korak2
besedilo: »Povprečje: $\bar{x} = \dfrac{28}{7} = 4$, torej $4\,\mathrm{mm}$.« -/
theorem primer1_korak2 : sr (R [0, 4, 0, 12, 3, 0, 9]) = 28 / 7 ∧ (28 : ℝ) / 7 = 4 := by
  refine ⟨by norm_num [sr, R], by norm_num⟩

/-- Primer 1 (dež): vsota 0 + 4 + 0 + 12 + 3 + 0 + 9 = 28, povprečje 28/7 = 4; urejeni 0, 0, 0, 3, 4, 9, 12,
mediana (četrti) 3; modus 0 (trikrat, drugi po enkrat).
trditev: MAT-OS-9/statisticna-raziskava#primer1
besedilo: »Odgovor: povprečje je $4\,\mathrm{mm}$, mediana $3\,\mathrm{mm}$, modus $0\,\mathrm{mm}$« -/
theorem primer1 :
    (R [0, 4, 0, 12, 3, 0, 9]).sum = 28 ∧ sr (R [0, 4, 0, 12, 3, 0, 9]) = 28 / 7 ∧ (28 : ℝ) / 7 = 4 ∧
    ([0, 4, 0, 12, 3, 0, 9] : List ℤ).Perm [0, 0, 0, 3, 4, 9, 12] ∧
    ([0, 0, 0, 3, 4, 9, 12] : List ℤ).Pairwise (· ≤ ·) ∧ med (R [0, 0, 0, 3, 4, 9, 12]) = 3 ∧
    ([0, 4, 0, 12, 3, 0, 9] : List ℤ).count 0 = 3 ∧
    ∀ v ∈ ([0, 4, 0, 12, 3, 0, 9] : List ℤ), v ≠ 0 → ([0, 4, 0, 12, 3, 0, 9] : List ℤ).count v = 1 := by
  refine ⟨by norm_num [R], by norm_num [sr, R], by norm_num, by decide, by decide, by norm_num [med, R],
    by decide, by decide⟩
/-- Predpostavke trditve `primer1` se dajo izpolniti. -/
example := primer1.2.2.2.2.2.2.2 4 (by decide) (by decide)

/-- Pogoste napake (pozabljene ničle): deljenje vsote 28 s štirimi deževnimi dnevi da 7, ne 4.
pomozno – lekcija napačnega računa 28/4 = 7 ne zapiše, le opiše napako -/
theorem napaka_nicle : (28 : ℝ) / 4 = 7 ∧ (28 : ℝ) / 4 ≠ 28 / 7 := by norm_num

/-- Primer 2: tabela gnezd (2 jajci 2-krat, 3 5-krat, 4 8-krat, 5 5-krat). -/
def gnezda : List (ℤ × ℕ) := [(2, 2), (3, 5), (4, 8), (5, 5)]

/-- Primer 2 (jajca): 20 gnezd; 2 · 2 + 3 · 5 + 4 · 8 + 5 · 5 = 76; povprečje 76/20 = 3,8; razpisani podatki so
urejeni, 2 + 5 = 7, 7 + 8 = 15, 10. in 11. podatek sta 4, mediana 4; modus 4 (8-krat, drugi redkeje; 8 ni
podatek); delež 8/20 = 0,4, kot 0,4 · 360 = 144°.
trditev: MAT-OS-9/statisticna-raziskava#primer2
besedilo: »Odgovor: povprečje je $3{,}8$ jajca, mediana in modus sta $4$ jajca, izsek meri $144°$.« -/
theorem primer2 :
    (razpisi gnezda).length = 20 ∧ (2 : ℤ) * 2 + 3 * 5 + 4 * 8 + 5 * 5 = 76 ∧ (razpisi gnezda).sum = 76 ∧
    sr (R (razpisi gnezda)) = 76 / 20 ∧ (76 : ℝ) / 20 = 38 / 10 ∧
    (razpisi gnezda).Pairwise (· ≤ ·) ∧ 2 + 5 = 7 ∧ 7 + 8 = 15 ∧
    (razpisi gnezda).getD 9 0 = 4 ∧ (razpisi gnezda).getD 10 0 = 4 ∧ med (R (razpisi gnezda)) = 4 ∧
    (razpisi gnezda).count 4 = 8 ∧ (∀ v ∈ razpisi gnezda, v ≠ 4 → (razpisi gnezda).count v < 8) ∧
    (8 : ℤ) ∉ razpisi gnezda ∧ (8 : ℝ) / 20 = 4 / 10 ∧ (4 : ℝ) / 10 * 360 = 144 := by
  refine ⟨by decide, by norm_num, by decide, ?_, by norm_num, by decide, rfl, rfl, by decide, by decide, ?_,
    by decide, by decide, by decide, by norm_num, by norm_num⟩
  · norm_num [sr, R, razpisi, gnezda]
  · norm_num [med, R, razpisi, gnezda]
/-- Predpostavke trditve `primer2` se dajo izpolniti. -/
example := primer2.2.2.2.2.2.2.2.2.2.2.2.2.1 3 (by decide) (by decide)

/-- Primer 2, korak 2: povprečje dvajsetih gnezd iz tabele je 76/20 = 3,8.
trditev: MAT-OS-9/statisticna-raziskava#primer2-korak2
besedilo: »Povprečje: $\bar{x} = \dfrac{76}{20} = 3{,}8$ jajca.« -/
theorem primer2_korak2 : sr (R (razpisi gnezda)) = 76 / 20 ∧ (76 : ℝ) / 20 = 38 / 10 :=
  ⟨by norm_num [sr, R, razpisi, gnezda], by norm_num⟩

/-- Primer 2, korak 3: podatkov je 20 in so urejeni; prvih 2 + 5 = 7 gnezd ima največ 3 jajca, gnezda od 8. do 15.
(7 + 8 = 15) imajo 4 jajca; 10. in 11. podatek (mesti 9 in 10, šteto od 0) sta 4, mediana je 4.
trditev: MAT-OS-9/statisticna-raziskava#primer2-korak3
besedilo: »Mediana: gnezda si mislimo urejena po številu jajc. Podatkov je $20$, na sredini sta $10.$ in $11.$ podatek. Prvih $2 + 5 = 7$ gnezd ima največ $3$ jajca, gnezda od $8.$ do $15.$ ($7 + 8 = 15$) pa imajo $4$ jajca. Oba srednja podatka sta $4$, mediana je $4$.« -/
theorem primer2_korak3 : (razpisi gnezda).length = 20 ∧ (razpisi gnezda).Pairwise (· ≤ ·) ∧
    (∀ x ∈ (razpisi gnezda).take (2 + 5), x ≤ 3) ∧ ((razpisi gnezda).drop 7).take 8 = List.replicate 8 4 ∧ 7 + 8 = 15 ∧
    (razpisi gnezda).getD 9 0 = 4 ∧ (razpisi gnezda).getD 10 0 = 4 ∧ med (R (razpisi gnezda)) = 4 := by
  refine ⟨by decide, by decide, by decide, by decide, rfl, by decide, by decide, ?_⟩
  norm_num [med, R, razpisi, gnezda]
/-- Predpostavka trditve `primer2_korak3` se da uporabiti (prvo gnezdo z 2 jajcema). -/
example := primer2_korak3.2.2.1 2 (by decide)

/-- Primer 2, korak 5: delež gnezd s štirimi jajci je 8/20 = 0,4, kot izseka 0,4 · 360 = 144°.
trditev: MAT-OS-9/statisticna-raziskava#primer2-korak5
besedilo: »Delež gnezd s štirimi jajci: $\dfrac{8}{20} = 0{,}4$, kot: $0{,}4 \cdot 360 = 144$, torej $144°$.« -/
theorem primer2_korak5 : fr (razpisi gnezda) 4 = 8 / 20 ∧ (8 : ℚ) / 20 = 4 / 10 ∧ (4 : ℚ) / 10 * 360 = 144 ∧
    kot (razpisi gnezda) 4 = 144 := by
  have h : fr (razpisi gnezda) 4 = 8 / 20 := by
    unfold fr
    rw [show (razpisi gnezda).count 4 = 8 by decide, show (razpisi gnezda).length = 20 by decide]
    norm_num
  exact ⟨h, by norm_num, by norm_num, by rw [kot, h]; norm_num⟩

/-- Pogoste napake (povprečje brez frekvenc): (2 + 3 + 4 + 5)/4 = 3,5 ≠ 3,8.
trditev: MAT-OS-9/statisticna-raziskava#napaka-brez-frekvenc
besedilo: »$\dfrac{2 + 3 + 4 + 5}{4} = 3{,}5$ je napačno, ker vsako število jajc šteje le enkrat.« -/
theorem napaka_brez_frekvenc : ((2 : ℝ) + 3 + 4 + 5) / 4 = 35 / 10 ∧ (35 / 10 : ℝ) ≠ 38 / 10 := by norm_num

/-- Primer 4, korak 3: vsota šestih temperatur v zapisanem vrstnem redu je −5.
trditev: MAT-OS-9/statisticna-raziskava#primer4-vsota
besedilo: »Vsota vseh podatkov je $-3 + 1 - 1 + 2 - 4 + 0 = -5$.« -/
theorem primer4_vsota : ([-3, 1, -1, 2, -4, 0] : List ℤ).sum = -3 + 1 - 1 + 2 - 4 + 0 ∧
    ([-3, 1, -1, 2, -4, 0] : List ℤ).sum = -5 := by decide

/-- Primer 4 (zimski teden): urejeni podatki −4, −3, −1, 0, 1, 2; tretji in četrti sta −1 in 0; vsota
−3 + 1 − 1 + 2 − 4 + 0 = −5; mediana (−1 + 0)/2 = −0,5; povprečje −5/6 ≈ −0,8.
trditev: MAT-OS-9/statisticna-raziskava#primer4
besedilo: »Mediana: $\dfrac{-1 + 0}{2} = -0{,}5\,°\mathrm{C}$. Povprečje: $\dfrac{-5}{6} \approx -0{,}8\,°\mathrm{C}$.« -/
theorem primer4 :
    ([-3, 1, -1, 2, -4, 0] : List ℤ).Perm [-4, -3, -1, 0, 1, 2] ∧ ([-4, -3, -1, 0, 1, 2] : List ℤ).Pairwise (· ≤ ·) ∧
    ([-4, -3, -1, 0, 1, 2] : List ℤ).getD 2 0 = -1 ∧ ([-4, -3, -1, 0, 1, 2] : List ℤ).getD 3 0 = 0 ∧
    (R [-3, 1, -1, 2, -4, 0]).sum = -5 ∧ med (R [-4, -3, -1, 0, 1, 2]) = (-1 + 0) / 2 ∧
    ((-1 : ℝ) + 0) / 2 = -5 / 10 ∧ sr (R [-3, 1, -1, 2, -4, 0]) = -5 / 6 ∧ |(-5 : ℝ) / 6 - (-8 / 10)| < 1 / 20 := by
  refine ⟨by decide, by decide, by decide, by decide, by norm_num [R], by norm_num [med, R], by norm_num,
    by norm_num [sr, R], by norm_num [abs_lt]⟩

/-! ## Pogoste napake, Korak za korakom, Preveri se -/

/-- Pogoste napake, Korak za korakom, Preveri se 3 (sončne ure 7, 2, 9, 4, 5): srednji podatek zapisa je 9, po
urejanju 2, 4, 5, 7, 9 pa je mediana 5; n = 5, vsota 27, povprečje 27/5 = 5,4 (med 2 in 9); modusa ni (vsak
podatek enkrat).
trditev: MAT-OS-9/statisticna-raziskava#soncne-ure
besedilo: »**Preštej** podatke: $n = 5$. 2. **Uredi** jih: $2$, $4$, $5$, $7$, $9$. 3. **Mediana**: $n$ je liho, srednji je tretji podatek, $5$ ur. 4. **Seštej**: $2 + 4 + 5 + 7 + 9 = 27$. 5. **Povprečje**: $\dfrac{27}{5} = 5{,}4$ ure. 6. **Modus**: vsak podatek se pojavi enkrat, zato modusa ni (ali: vsi so enako pogosti). 7. **Preveri**: povprečje mora biti med najmanjšim ($2$) in največjim ($9$) podatkom. $5{,}4$ je med njima.« -/
theorem soncne_ure :
    (R [7, 2, 9, 4, 5]).getD 2 0 = 9 ∧ ([7, 2, 9, 4, 5] : List ℤ).Perm [2, 4, 5, 7, 9] ∧
    ([2, 4, 5, 7, 9] : List ℤ).Pairwise (· ≤ ·) ∧ med (R [2, 4, 5, 7, 9]) = 5 ∧
    ([7, 2, 9, 4, 5] : List ℤ).length = 5 ∧ (R [2, 4, 5, 7, 9]).sum = 27 ∧ sr (R [2, 4, 5, 7, 9]) = 27 / 5 ∧
    (27 : ℝ) / 5 = 54 / 10 ∧ (2 : ℝ) ≤ 54 / 10 ∧ (54 / 10 : ℝ) ≤ 9 ∧
    ∀ v ∈ ([7, 2, 9, 4, 5] : List ℤ), ([7, 2, 9, 4, 5] : List ℤ).count v = 1 := by
  refine ⟨by norm_num [R], by decide, by decide, by norm_num [med, R], rfl, by norm_num [R], by norm_num [sr, R],
    by norm_num, by norm_num, by norm_num, by decide⟩
/-- Predpostavke trditve `soncne_ure` se dajo izpolniti. -/
example := soncne_ure.2.2.2.2.2.2.2.2.2.2 7 (by decide)

/-- Korak za korakom, 1. korak: podatkov 7, 2, 9, 4, 5 je pet.
trditev: MAT-OS-9/statisticna-raziskava#korak-prestej
besedilo: »**Preštej** podatke: $n = 5$.« -/
theorem korak_prestej : ([7, 2, 9, 4, 5] : List ℤ).length = 5 := rfl

/-- Korak za korakom, 4. korak: vsota urejenih podatkov je 27, enako kot vsota zapisanih (urejanje je ne spremeni).
trditev: MAT-OS-9/statisticna-raziskava#korak-sestej
besedilo: »**Seštej**: $2 + 4 + 5 + 7 + 9 = 27$.« -/
theorem korak_sestej : ([2, 4, 5, 7, 9] : List ℤ).sum = 2 + 4 + 5 + 7 + 9 ∧ ([2, 4, 5, 7, 9] : List ℤ).sum = 27 ∧
    ([7, 2, 9, 4, 5] : List ℤ).sum = ([2, 4, 5, 7, 9] : List ℤ).sum := by decide

/-- Korak za korakom, 5. korak: povprečje podatkov 7, 2, 9, 4, 5 je 27/5 = 5,4.
trditev: MAT-OS-9/statisticna-raziskava#korak-povprecje
besedilo: »**Povprečje**: $\dfrac{27}{5} = 5{,}4$ ure.« -/
theorem korak_povprecje : sr (R [7, 2, 9, 4, 5]) = 27 / 5 ∧ (27 : ℝ) / 5 = 54 / 10 :=
  ⟨by norm_num [sr, R], by norm_num⟩

/-- Korak za korakom: s šestim dnem 0 ur je vsota še 27, povprečje 27/6 = 4,5, urejeni 0, 2, 4, 5, 7, 9 in
mediana (4 + 5)/2 = 4,5.
trditev: MAT-OS-9/statisticna-raziskava#soncne-ure-sesti
besedilo: »bi bila vsota še vedno $27$, a deliš s $6$: povprečje pade na $4{,}5$. Mediana postane sredina $4$ in $5$, torej $4{,}5$.« -/
theorem soncne_ure_sesti :
    (R [7, 2, 9, 4, 5, 0]).sum = 27 ∧ sr (R [7, 2, 9, 4, 5, 0]) = 45 / 10 ∧
    ([7, 2, 9, 4, 5, 0] : List ℤ).Perm [0, 2, 4, 5, 7, 9] ∧ ([0, 2, 4, 5, 7, 9] : List ℤ).Pairwise (· ≤ ·) ∧
    med (R [0, 2, 4, 5, 7, 9]) = 45 / 10 := by
  refine ⟨by norm_num [R], by norm_num [sr, R], by decide, by decide, by norm_num [med, R]⟩

/-- Preveri se 2 (sneg 12, 15, 0, 9, 14): vsota 50, povprečje 50/5 = 10; napačni odgovori: 50/4 = 12,5
(brez ničle), mediana 12 (urejeni 0, 9, 12, 14, 15), vsota 50.
trditev: MAT-OS-9/statisticna-raziskava#kviz2
besedilo: »Vsota je $12 + 15 + 0 + 9 + 14 = 50$, povprečje $\dfrac{50}{5} = 10\,\mathrm{cm}$.« -/
theorem kviz2 : (R [12, 15, 0, 9, 14]).sum = 50 ∧ sr (R [12, 15, 0, 9, 14]) = 10 ∧ (50 : ℝ) / 4 = 125 / 10 ∧
    ([12, 15, 0, 9, 14] : List ℤ).Perm [0, 9, 12, 14, 15] ∧ ([0, 9, 12, 14, 15] : List ℤ).Pairwise (· ≤ ·) ∧
    med (R [0, 9, 12, 14, 15]) = 12 := by
  refine ⟨by norm_num [R], by norm_num [sr, R], by norm_num, by decide, by decide, by norm_num [med, R]⟩

/-- Preveri se 4 (veter): A 10, 12, 11, 13, 54 in B 20, 21, 19, 20, 20 imata povprečje 20; mediana A je 12,
mediana B 20; vsi dnevi na A razen dneva s 54 (torej štirje dnevi) so mirnejši od vseh dni na B (najmanj 19).
trditev: MAT-OS-9/statisticna-raziskava#kviz4
besedilo: »Mediana A je $12\,\mathrm{km/h}$, mediana B $20\,\mathrm{km/h}$.« -/
theorem kviz4 : sr (R [10, 12, 11, 13, 54]) = 20 ∧ sr (R [20, 21, 19, 20, 20]) = 20 ∧
    ([10, 12, 11, 13, 54] : List ℤ).Perm [10, 11, 12, 13, 54] ∧ ([10, 11, 12, 13, 54] : List ℤ).Pairwise (· ≤ ·) ∧
    med (R [10, 11, 12, 13, 54]) = 12 ∧
    ([20, 21, 19, 20, 20] : List ℤ).Perm [19, 20, 20, 20, 21] ∧ ([19, 20, 20, 20, 21] : List ℤ).Pairwise (· ≤ ·) ∧
    med (R [19, 20, 20, 20, 21]) = 20 ∧
    ∀ a ∈ ([10, 12, 11, 13, 54] : List ℤ), a ≠ 54 → ∀ b ∈ ([20, 21, 19, 20, 20] : List ℤ), a < b := by
  refine ⟨by norm_num [sr, R], by norm_num [sr, R], by decide, by decide, by norm_num [med, R], by decide,
    by decide, by norm_num [med, R], by decide⟩
/-- Predpostavke trditve `kviz4` se dajo izpolniti. -/
example := kviz4.2.2.2.2.2.2.2.2 13 (by decide) (by decide) 19 (by decide)

/-- Smer vetra (neštevilski podatek). -/
inductive Smer
  | sever
  | jug
  | vzhod
  | zahod
  deriving DecidableEq

/-- Preveri se 5 (smer vetra 30 dni): sever 4, jug 7, vzhod 3, zahod 16; modus je zahod (16-krat, drugi
redkeje).
trditev: MAT-OS-9/statisticna-raziskava#kviz5
besedilo: »podatek z največjo frekvenco: zahod ($16$-krat)« -/
theorem kviz5 :
    let l := List.replicate 4 Smer.sever ++ List.replicate 7 Smer.jug ++ List.replicate 3 Smer.vzhod ++
      List.replicate 16 Smer.zahod
    l.length = 30 ∧ l.count Smer.zahod = 16 ∧ ∀ v ∈ l, v ≠ Smer.zahod → l.count v < 16 := by
  decide

end Evklid.Lekcije.MAT_OS_9.StatisticnaRaziskava
