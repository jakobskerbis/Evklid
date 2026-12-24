/-
vir: content/lessons/MAT-OS-9/verjetnost.md
sha256: f47263b73b4c70476f7ea1239cd80ec7fbcbb4a12a020c93977b62fa5e6ac36b
Model: izidi so elementi končne množice Ω (polja kolesa 0–7, pike na kocki 1–6, kuponi 0–39 z napisom `napis`, srečke v
bobnu `boben d p` z d dobitnimi in p praznimi, meta dveh kovancev kot pari); dogodek je predikat na Ω, P(A) = `P Ω A` =
#ugodnih/#vseh. »Enako verjetni izidi«: `formula_iz_enakih` pokaže, da vsaka razdelitev verjetnosti z enakimi deleži in vsoto 1
da ravno to formulo; `mera_dogodka` jo poveže z Mathlibovo `Measure.uniformOfFinset`. Ponavljanje poskusa je zaporedje
neodvisnih izidov (neskončni produkt `Measure.infinitePi`); relativna frekvenca po n poskusih je (število i < n, pri katerih
se je dogodek zgodil)/n. »Praviloma blizu verjetnosti« je zakon velikih števil: z verjetnostjo 1 gre relativna frekvenca
proti P(A), ko gre n → ∞; hitrost približevanja ni dokazana.
Ni v Leanu: risba premice in simulacija kot sliki; pojmi poskus, izid, dogodek, slučajni dogodek kot
poimenovanja (Preveri se 1, »kaj je dogodek«, je poimenovanje); vprašanje o 60 metih kocke in ponujeni odgovori;
»pri malo poskusih se lahko močno razlikujeta«,
»8 ali 13 šestic je običajno«, »45 ali 56 šestic je običajno« in »pri 6000 metih bližje« (statistične
ocene, niso formalizirane; dokazano je pričakovano število 60·1/6 = 10 in 300·1/6 = 50), srečke brez
vračanja (omenjene v oklepaju); zgodba z Luko kot zgodba (dokazana sta računa 100/400 = 1/4 in
400/2 = 200); postopek v korakih kot navodilo; besedilo napačnih odgovorov (dokazano je, da napačne vrednosti
niso pravilne). Odstotki so zapisani kot ulomki (25 % = 25/100), približki kot |točna − približek| < pol
enote zadnjega mesta. Lean deli z 0 kot x/0 = 0, zato imajo pravila pogoj, da je Ω neprazna,
razen `mera_dogodka`, `boben_formula` in `relativna_frekvenca_poskusi`, ki pri 0 izidih veljajo kot 0 = 0.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_9.Verjetnost

/-- Razlaga 4: verjetnost dogodka p pri enako verjetnih izidih iz končne množice Ω:
P = (število ugodnih izidov)/(število vseh izidov). -/
def P {α : Type*} (Ω : Finset α) (p : α → Prop) [DecidablePred p] : ℚ :=
  ((Ω.filter p).card : ℚ) / Ω.card

/-- Boben z d dobitnimi (levi seštevanec) in p praznimi srečkami (desni). -/
abbrev boben (d p : ℕ) : Finset (Fin d ⊕ Fin p) := Finset.univ

/-- Dogodek »srečka je dobitna«. -/
abbrev dobitna {d p : ℕ} (x : Fin d ⊕ Fin p) : Prop := x.isLeft = true

/-! ## Razlaga 4–6: splošna pravila -/

open scoped Classical in
/-- Razlaga 4 (enako verjetni izidi): pri enakomerni porazdelitvi na Ω ima vsak izid verjetnost 1/#Ω, dogodek
t pa #(ugodnih)/#Ω; to je formula P(A) = ugodni/vsi.
trditev: MAT-OS-9/verjetnost#enakomerna
besedilo: »Če so vsi izidi poskusa enako verjetni, je verjetnost dogodka $A$: $$P(A) = \frac{\text{število ugodnih izidov}}{\text{število vseh izidov}}$$« -/
theorem enakomerna {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α] (Ω : Finset α) (a : α)
    (ha : a ∈ Ω) (t : Set α) :
    MeasureTheory.Measure.uniformOfFinset Ω {a} = (Ω.card : ENNReal)⁻¹ ∧
      MeasureTheory.Measure.uniformOfFinset Ω t = ((Ω.filter (· ∈ t)).card : ENNReal) / Ω.card :=
  ⟨MeasureTheory.Measure.uniformOfFinset_apply_singleton_of_mem ha,
    MeasureTheory.Measure.uniformOfFinset_apply t⟩

/-- Predpostavka `enakomerna` se da izpolniti (Ω = {1, …, 6}, a = 6). -/
example := enakomerna (Finset.Icc 1 6) 6 (by decide) {x | x % 2 = 0}

/-- Razlaga 4 (obrazec): naj ima vsak izid x ∈ Ω verjetnost w x, skupaj 1. Če so vsi izidi enako verjetni, je verjetnost dogodka
(vsota verjetnosti ugodnih izidov) enaka številu ugodnih izidov, deljenemu s številom vseh.
trditev: MAT-OS-9/verjetnost#formula-iz-enakih
besedilo: »$$P(A) = \frac{\text{število ugodnih izidov}}{\text{število vseh izidov}}$$« -/
theorem formula_iz_enakih {α : Type*} (Ω : Finset α) (w : α → ℚ) (h1 : ∑ x ∈ Ω, w x = 1)
    (he : ∀ x ∈ Ω, ∀ y ∈ Ω, w x = w y) (p : α → Prop) [DecidablePred p] :
    ∑ x ∈ Ω.filter p, w x = ((Ω.filter p).card : ℚ) / Ω.card := by
  have hne : Ω.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    simp [h] at h1
  obtain ⟨a, ha⟩ := hne
  have hc : (Ω.card : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Finset.card_pos.mpr ⟨a, ha⟩).ne'
  rw [Finset.sum_congr rfl fun x hx => he x hx a ha, Finset.sum_const, nsmul_eq_mul] at h1
  rw [Finset.sum_congr rfl fun x hx => he x (Finset.mem_of_mem_filter x hx) a ha, Finset.sum_const, nsmul_eq_mul,
    eq_div_iff hc]
  linear_combination ((Ω.filter p).card : ℚ) * h1
/-- Predpostavke trditve `formula_iz_enakih` se dajo izpolniti (poštena kocka, sodo število). -/
example := formula_iz_enakih (Finset.Icc 1 6) (fun _ : ℕ => 1 / 6) (by norm_num) (fun _ _ _ _ => rfl) (fun x => x % 2 = 0)

open MeasureTheory ProbabilityTheory in
/-- Povzetek (enako verjetni izidi): pri enakomerni porazdelitvi na Ω je verjetnost dogodka p enaka
(število ugodnih izidov)/(število vseh izidov), torej `P Ω p`.
trditev: MAT-OS-9/verjetnost#povzetek-formula
besedilo: »Pri enako verjetnih izidih: $P(A) = \dfrac{\text{ugodni izidi}}{\text{vsi izidi}}$.« -/
theorem mera_dogodka {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α] (Ω : Finset α)
    (p : α → Prop) [DecidablePred p] :
    Measure.uniformOfFinset Ω {x | p x} = (((Ω.filter p).card : ENNReal) / Ω.card) ∧
      (Measure.uniformOfFinset Ω {x | p x}).toReal = P Ω p := by
  have h : Measure.uniformOfFinset Ω {x | p x} = (((Ω.filter p).card : ENNReal) / Ω.card) := by
    classical
    rw [Measure.uniformOfFinset_apply]
    congr
  refine ⟨h, ?_⟩
  rw [h, ENNReal.toReal_div, P]
  push_cast
  simp
/-- Predpostavke trditve `mera_dogodka` se dajo izpolniti (kocka, sodo število). -/
example := mera_dogodka (Finset.Icc 1 6) (fun x : ℕ => x % 2 = 0)

/-- Primer 4 (obrazec), za vsak dogodek p in vsako neprazno Ω: P(A) je število, ki pomnoženo s številom vseh izidov da število
ugodnih; vsak posamezen izid ima verjetnost 1/(število vseh).
trditev: MAT-OS-9/verjetnost#formula-izidi
besedilo: »$P(A) = \dfrac{\text{število ugodnih izidov}}{\text{število vseh izidov}}$« -/
theorem formula_izidi {α : Type*} [DecidableEq α] (Ω : Finset α) (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p] :
    P Ω p = ((Ω.filter p).card : ℚ) / Ω.card ∧ P Ω p * Ω.card = (Ω.filter p).card ∧
      (∀ a ∈ Ω, P Ω (fun x => x = a) = 1 / Ω.card) ∧ P Ω p = ∑ a ∈ Ω.filter p, P Ω (fun x => x = a) := by
  have hc : (Ω.card : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hΩ.card_pos.ne'
  have h1 : ∀ a ∈ Ω, P Ω (fun x => x = a) = 1 / Ω.card := fun a ha => by
    rw [P, Finset.filter_eq' Ω a, ite_eq_left ha, Finset.card_singleton, Nat.cast_one]
  refine ⟨rfl, by unfold P; field_simp, h1, ?_⟩
  rw [Finset.sum_congr rfl fun a ha => h1 a (Finset.mem_of_mem_filter a ha), Finset.sum_const, nsmul_eq_mul, P, mul_one_div]
/-- Predpostavka trditve `formula_izidi` se da izpolniti (dva kovanca, natanko en grb). -/
example := formula_izidi (Finset.univ : Finset (Bool × Bool)) (by decide) (fun x => x.1 ≠ x.2)

/-- V bobnu z d dobitnimi in p praznimi srečkami je P(dobitna) = d/(d + p), P(prazna) = p/(d + p).
trditev: MAT-OS-9/verjetnost#boben-formula
besedilo: »$P = \dfrac{\text{dobitne srečke}}{\text{vse srečke}}$« -/
theorem boben_formula (d p : ℕ) : P (boben d p) dobitna = (d : ℚ) / (d + p) ∧
    P (boben d p) (fun x => ¬ dobitna x) = (p : ℚ) / (d + p) := by
  have h1 : ((boben d p).filter dobitna).card = d := by
    rw [Finset.card_filter, Fintype.sum_sum_type]; simp [dobitna]
  have h2 : ((boben d p).filter fun x => ¬ dobitna x).card = p := by
    rw [Finset.card_filter, Fintype.sum_sum_type]; simp [dobitna]
  have h : ((boben d p).card : ℚ) = d + p := by simp [boben]
  exact ⟨by rw [P, h1, h], by rw [P, h2, h]⟩

/-- Razlaga 5 in Povzetek: 0 ≤ P(A) ≤ 1.
trditev: MAT-OS-9/verjetnost#med-0-in-1
besedilo: »Ugodnih izidov ni nikoli manj kot $0$ in nikoli več kot vseh, zato je $$0 \le P(A) \le 1$$« -/
theorem med_0_in_1 {α : Type*} (Ω : Finset α) (p : α → Prop) [DecidablePred p] :
    0 ≤ P Ω p ∧ P Ω p ≤ 1 := by
  unfold P
  refine ⟨by positivity, div_le_one_of_le₀ ?_ (by positivity)⟩
  exact_mod_cast Finset.card_filter_le Ω p

/-- Razlaga 5 (obrazec) za neprazno Ω: število ugodnih je med 0 in številom vseh, zato 0 ≤ P(A) ≤ 1; P(A) = 0 natanko, ko ni
ugodnega izida, in P(A) = 1 natanko, ko so ugodni vsi.
trditev: MAT-OS-9/verjetnost#med-0-in-1-obrazec
besedilo: »$$0 \le P(A) \le 1$$« -/
theorem med_0_in_1_obrazec {α : Type*} (Ω : Finset α) (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p] :
    0 ≤ P Ω p ∧ P Ω p ≤ 1 ∧ (P Ω p = 0 ↔ ∀ x ∈ Ω, ¬ p x) ∧ (P Ω p = 1 ↔ ∀ x ∈ Ω, p x) := by
  have hc : (Ω.card : ℚ) ≠ 0 := by exact_mod_cast hΩ.card_pos.ne'
  refine ⟨(med_0_in_1 Ω p).1, (med_0_in_1 Ω p).2, ?_, ?_⟩
  · rw [P, div_eq_zero_iff, or_iff_left hc, Nat.cast_eq_zero, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  · rw [P, div_eq_one_iff_eq hc, Nat.cast_inj, Finset.card_filter_eq_iff]
/-- Predpostavka trditve `med_0_in_1_obrazec` se da izpolniti (kocka, »večje od 4«). -/
example := med_0_in_1_obrazec (Finset.Icc 1 6) (by decide) (fun x => 4 < x)

/-- Razlaga 3 in Povzetek: nemogoč dogodek (ne zgodi se pri nobenem izidu) ima verjetnost 0.
trditev: MAT-OS-9/verjetnost#nemogoc
besedilo: »nemogoč dogodek ima $0$« -/
theorem nemogoc {α : Type*} (Ω : Finset α) (p : α → Prop) [DecidablePred p] (h : ∀ x ∈ Ω, ¬ p x) :
    P Ω p = 0 := by
  unfold P
  rw [Finset.filter_false_of_mem h]
  simp

/-- Predpostavka `nemogoc` se da izpolniti (»pade 7« pri kocki). -/
example := nemogoc (Finset.Icc 1 6) (fun x => x = 7) (by decide)

/-- Razlaga 3 in Povzetek: gotov dogodek (zgodi se pri vsakem izidu) ima verjetnost 1 (Ω neprazna).
trditev: MAT-OS-9/verjetnost#gotov
besedilo: »gotov $1$«
besedilo-kratko: Povzetek pove »gotov dogodek ima verjetnost 1« le kot »gotov $1$« za vejico; daljši izsek bi trdil še nemogoč dogodek -/
theorem gotov {α : Type*} (Ω : Finset α) (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p]
    (h : ∀ x ∈ Ω, p x) : P Ω p = 1 := by
  unfold P
  rw [Finset.filter_true_of_mem h]
  have : (Ω.card : ℚ) ≠ 0 := by exact_mod_cast hΩ.card_pos.ne'
  exact div_self this

/-- Predpostavke `gotov` se dajo izpolniti (»izvlečem kupon« iz 40 kuponov). -/
example := gotov (Finset.range 40) (by simp) (fun x => x < 40) (by decide)

/-- Razlaga 6 in Povzetek: P(ne A) = 1 − P(A) (Ω neprazna).
trditev: MAT-OS-9/verjetnost#nasprotni
besedilo: »Ugodni so zanj vsi izidi, ki za $A$ niso ugodni, zato $$P(\text{ne } A) = 1 - P(A)$$« -/
theorem nasprotni {α : Type*} (Ω : Finset α) (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p] :
    P Ω (fun x => ¬ p x) = 1 - P Ω p := by
  unfold P
  have hc := Finset.card_filter_add_card_filter_not (s := Ω) p
  have : (Ω.card : ℚ) ≠ 0 := by exact_mod_cast hΩ.card_pos.ne'
  rw [eq_sub_iff_add_eq, ← add_div, div_eq_one_iff_eq this, add_comm]
  exact_mod_cast hc

/-- Predpostavka `nasprotni` se da izpolniti (Ω = 40 kuponov). -/
example := nasprotni (Finset.range 40) (by simp) (fun x => x < 10)

/-- Razlaga 6 (obrazec): ugodni za »ne A« so natanko izidi iz Ω, ki niso ugodni za A; P(A) + P(ne A) = 1, torej
P(ne A) = 1 − P(A).
trditev: MAT-OS-9/verjetnost#nasprotni-obrazec
besedilo: »$$P(\text{ne } A) = 1 - P(A)$$« -/
theorem nasprotni_obrazec {α : Type*} [DecidableEq α] (Ω : Finset α) (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p] :
    Ω.filter (fun x => ¬ p x) = Ω \ Ω.filter p ∧ P Ω p + P Ω (fun x => ¬ p x) = 1 ∧ P Ω (fun x => ¬ p x) = 1 - P Ω p := by
  have h := nasprotni Ω hΩ p
  refine ⟨by ext x; simp; tauto, by rw [h]; ring, h⟩
/-- Predpostavka trditve `nasprotni_obrazec` se da izpolniti (kocka, »pade 6«). -/
example := nasprotni_obrazec (Finset.Icc 1 6) (by decide) (fun x => x = 6)

/-- Povzetek (nasprotni dogodek), tudi za izide, ki niso enako verjetni: če imajo izidi verjetnosti w x z vsoto 1, je verjetnost
»ne A« enaka 1 minus verjetnost A.
trditev: MAT-OS-9/verjetnost#povzetek-nasprotni
besedilo: »Nasprotni dogodek: $P(\text{ne } A) = 1 - P(A)$.« -/
theorem povzetek_nasprotni {α : Type*} (Ω : Finset α) (w : α → ℚ) (h1 : ∑ x ∈ Ω, w x = 1) (p : α → Prop)
    [DecidablePred p] : ∑ x ∈ Ω.filter (fun x => ¬ p x), w x = 1 - ∑ x ∈ Ω.filter p, w x := by
  rw [← h1, ← Finset.sum_filter_add_sum_filter_not Ω p w]; ring
/-- Predpostavka trditve `povzetek_nasprotni` se da izpolniti (»dobim« 1/4, »ne dobim« 3/4). -/
example := povzetek_nasprotni {true, false} (fun x : Bool => if x then 1 / 4 else 3 / 4) (by norm_num) (fun x => x = true)

/-- Primer 2 (obrazec): P(A) je število ugodnih, deljeno s številom vseh, in P(ne A) = 1 − P(A) (Ω neprazna).
trditev: MAT-OS-9/verjetnost#formula-in-nasprotni
besedilo: »$P(A) = \dfrac{\text{število ugodnih izidov}}{\text{število vseh izidov}}$ in $P(\text{ne } A) = 1 - P(A)$« -/
theorem formula_in_nasprotni {α : Type*} (Ω : Finset α) (hΩ : Ω.Nonempty) (w : α → ℚ) (h1 : ∑ x ∈ Ω, w x = 1)
    (he : ∀ x ∈ Ω, ∀ y ∈ Ω, w x = w y) (p : α → Prop) [DecidablePred p] :
    ∑ x ∈ Ω.filter p, w x = P Ω p ∧ ∑ x ∈ Ω.filter (fun x => ¬ p x), w x = 1 - P Ω p ∧
      P Ω (fun x => ¬ p x) = 1 - P Ω p := by
  have h := formula_iz_enakih Ω w h1 he p
  exact ⟨h, by rw [povzetek_nasprotni Ω w h1 p, h, P], nasprotni Ω hΩ p⟩
/-- Predpostavke trditve `formula_in_nasprotni` se dajo izpolniti (40 enako verjetnih kuponov, prvih 24 »Hvala«). -/
example := formula_in_nasprotni (Finset.range 40) (by simp) (fun _ => 1 / 40) (by norm_num) (fun _ _ _ _ => rfl)
  (fun x => x < 24)

/-- Korak za korakom, 4. korak: P = ugodni/vsi okrajšamo z največjim skupnim deliteljem g; dobljeni števec in imenovalec sta si
tuja, vrednost pa ostane enaka.
trditev: MAT-OS-9/verjetnost#okrajsaj
besedilo: »$P = \dfrac{\text{ugodni}}{\text{vsi}}$ in okrajšaj« -/
theorem okrajsaj {α : Type*} (Ω : Finset α) (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p] :
    let u := (Ω.filter p).card
    let g := u.gcd Ω.card
    P Ω p = (u : ℚ) / Ω.card ∧ P Ω p = ((u / g : ℕ) : ℚ) / ((Ω.card / g : ℕ) : ℚ) ∧ (u / g).Coprime (Ω.card / g) := by
  intro u g
  have hg : 0 < g := Nat.gcd_pos_of_pos_right _ hΩ.card_pos
  have hg' : (g : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hg.ne'
  refine ⟨rfl, ?_, Nat.coprime_div_gcd_div_gcd hg⟩
  rw [Nat.cast_div (Nat.gcd_dvd_left _ _) hg', Nat.cast_div (Nat.gcd_dvd_right _ _) hg', div_div_div_cancel_right₀ hg']
  rfl
/-- Predpostavka trditve `okrajsaj` se da izpolniti (praštevila na kocki: 3/6 = 1/2). -/
example := okrajsaj (Finset.Icc 1 6) (by decide) Nat.Prime

/-! ## Uvod in Razlaga 1: kolo sreče in škatla -/

/-- Kolo sreče z 8 polji, dobitni polji 0 in 1. -/
abbrev kolo : Finset ℕ := Finset.range 8

/-- Zakaj se tega učimo, Razlaga 1 in 4: P(darilo) = 2/8 = 1/4, P(ne dobim) = 6/8 = 3/4 ≠ 1/2 (»dobim« in
»ne dobim« nista enako verjetna).
trditev: MAT-OS-9/verjetnost#kolo-darilo
besedilo: »Napaka je v tem, da »dobim« in »ne dobim« nista **enako verjetni** možnosti: »ne dobim« pokrije $6$ polj, »dobim« samo $2$.« -/
theorem kolo_darilo : P kolo (fun x => x < 2) = 2 / 8 ∧ (2:ℚ) / 8 = 1 / 4 ∧
    P kolo (fun x => ¬ x < 2) = 6 / 8 ∧ (6:ℚ) / 8 = 3 / 4 ∧ (3:ℚ) / 4 ≠ 1 / 2 := by
  refine ⟨?_, by norm_num, ?_, by norm_num, by norm_num⟩
  · rw [P, show (kolo.filter fun x => x < 2).card = 2 from by decide,
      show kolo.card = 8 from by decide]
    norm_num
  · rw [P, show (kolo.filter fun x => ¬ x < 2).card = 6 from by decide,
      show kolo.card = 8 from by decide]
    norm_num

/-- Zakaj se tega učimo, Razlaga 4: škatla 10/40 = 1/4 = kolo 2/8; 80 vrtenj · 1/4 = 20, ne 40.
trditev: MAT-OS-9/verjetnost#skatla
besedilo: »A pri škatli je dobitna četrtina kuponov ($10$ od $40$), pri kolesu pa četrtina polj ($2$ od $8$). Možnosti so enake.« -/
theorem skatla : (10:ℚ) / 40 = 1 / 4 ∧ (10:ℚ) / 40 = 2 / 8 ∧ (80:ℚ) * (1 / 4) = 20 ∧ (20:ℚ) ≠ 40 := by
  norm_num

/-- Škatla iz uvoda: 40 kuponov, s popustom jih je 10 (kuponi 0–9). -/
abbrev skatla40 : Finset ℕ := Finset.range 40

/-- Razlaga 4: na kolesu z 8 polji sta dobitni 2, P(darilo) = 2/8 = 1/4; v škatli s 40 kuponi jih ima popust 10,
P(popust) = 10/40 = 1/4.
trditev: MAT-OS-9/verjetnost#kolo-in-skatla
besedilo: »Pri kolesu: $P(\text{darilo}) = \dfrac{2}{8} = \dfrac{1}{4}$. Pri škatli: $P(\text{popust}) = \dfrac{10}{40} = \dfrac{1}{4}$.« -/
theorem kolo_in_skatla : P kolo (fun x => x < 2) = 2 / 8 ∧ (2:ℚ) / 8 = 1 / 4 ∧ P skatla40 (fun x => x < 10) = 10 / 40 ∧
    (10:ℚ) / 40 = 1 / 4 := by
  refine ⟨kolo_darilo.1, by norm_num, ?_, by norm_num⟩
  rw [P, show (skatla40.filter fun x => x < 10).card = 10 from by decide, show skatla40.card = 40 from by decide]
  norm_num

/-- Razlaga 4, Premisli: kolo X 1/4 in kolo Y 3/12 sta enako verjetna.
trditev: MAT-OS-9/verjetnost#kolesi-xy
besedilo: »Pri obeh enako: $\dfrac{1}{4} = \dfrac{3}{12}$.« -/
theorem kolesi_xy : P (boben 1 3) dobitna = 1 / 4 ∧ P (boben 3 9) dobitna = 3 / 12 ∧ (1:ℚ) / 4 = 3 / 12 := by
  rw [(boben_formula 1 3).1, (boben_formula 3 9).1]; norm_num

/-! ## Razlaga 3 in 5: kocka, tabela -/

/-- Kocka z izidi 1, …, 6. -/
abbrev kocka : Finset ℕ := Finset.Icc 1 6

/-- Razlaga 2 in 3: pri kocki je 6 izidov; za »pade sodo število« so ugodni natanko 2, 4, 6; »pade 7« je
nemogoč (P = 0).
trditev: MAT-OS-9/verjetnost#kocka-dogodki
besedilo: »Za »pade sodo število« so ugodni izidi $2$, $4$ in $6$.« -/
theorem kocka_dogodki : kocka.card = 6 ∧ kocka.filter (fun x => x % 2 = 0) = {2, 4, 6} ∧
    P kocka (fun x => x = 7) = 0 := by
  refine ⟨by decide, by decide, nemogoc _ _ (by decide)⟩

/-- Razlaga 5 (tabela): 0/40 = 0, 10/40 = 0,25, 1/2 = 0,5, 40/40 = 1; 1/4 = 0,25 = 25 %.
trditev: MAT-OS-9/verjetnost#tabela
besedilo: »Verjetnost zapišemo kot ulomek, decimalno število ali v odstotkih: $\dfrac{1}{4} = 0{,}25 = 25\,\%$.« -/
theorem tabela : (0:ℚ) / 40 = 0 ∧ (10:ℚ) / 40 = 0.25 ∧ (1:ℚ) / 2 = 0.5 ∧ (40:ℚ) / 40 = 1 ∧
    (1:ℚ) / 4 = 0.25 ∧ (0.25:ℚ) = 25 / 100 := by norm_num

/-- Razlaga 6: P(brez popusta) = 1 − 1/4 = 3/4.
trditev: MAT-OS-9/verjetnost#brez-popusta
besedilo: »Pri škatli: $P(\text{brez popusta}) = 1 - \dfrac{1}{4} = \dfrac{3}{4}$.« -/
theorem brez_popusta : P skatla40 (fun x => ¬ x < 10) = 1 - 1 / 4 ∧ (1:ℚ) - 1 / 4 = 3 / 4 := by
  rw [nasprotni _ (by simp), kolo_in_skatla.2.2.1]; norm_num

/-! ## Razlaga 7: relativna frekvenca -/

/-- Razlaga 7: naj bo izidi i izid i-tega od n poskusov in f število poskusov, pri katerih se je dogodek p zgodil. Potem je f vsota
enic po uspelih poskusih, f_r = f/n pa ravno delež poskusov, pri katerih se je dogodek zgodil (`P` na množici poskusov).
trditev: MAT-OS-9/verjetnost#relativna-frekvenca-poskusi
besedilo: »Iz statistike poznaš relativno frekvenco $f_r = \dfrac{f}{n}$: kolikokrat se je dogodek zgodil ($f$), deljeno s številom poskusov ($n$).« -/
theorem relativna_frekvenca_poskusi {α : Type*} (n : ℕ) (izidi : Fin n → α) (p : α → Prop) [DecidablePred p] :
    P (Finset.univ : Finset (Fin n)) (fun i => p (izidi i)) =
      ((Finset.univ.filter fun i => p (izidi i)).card : ℚ) / n ∧
    (Finset.univ.filter fun i => p (izidi i)).card = ∑ i, if p (izidi i) then 1 else 0 := by
  refine ⟨by rw [P, Finset.card_univ, Fintype.card_fin], by rw [Finset.card_filter]⟩

open MeasureTheory ProbabilityTheory Filter Topology in
/-- Povzetek (zakon velikih števil): poskus z enako verjetnimi izidi iz Ω neodvisno ponavljamo; ω i je izid i-tega poskusa.
Z verjetnostjo 1 se relativna frekvenca f/n dogodka p, ko n raste, približa verjetnosti P(p).
trditev: MAT-OS-9/verjetnost#velika-stevila
besedilo: »Relativna frekvenca $f_r = \dfrac{f}{n}$ je izmerjena; pri veliko poskusih je praviloma blizu verjetnosti.« -/
theorem velika_stevila {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α] [Countable α] (Ω : Finset α)
    (hΩ : Ω.Nonempty) (p : α → Prop) [DecidablePred p] :
    ∀ᵐ ω ∂(Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω),
      Tendsto (fun n : ℕ => (((Finset.range n).filter fun i => p (ω i)).card : ℝ) / n) atTop (𝓝 (P Ω p : ℝ)) := by
  have hν : IsProbabilityMeasure (Measure.uniformOfFinset Ω) := ⟨by
    classical
    rw [Measure.uniformOfFinset_apply]
    simp only [Set.mem_univ, Finset.filter_true]
    exact ENNReal.div_self (by simpa using hΩ.ne_empty) (ENNReal.natCast_ne_top _)⟩
  set f : α → ℝ := Set.indicator {x | p x} 1 with hf
  have mf : Measurable f := measurable_one.indicator (Set.to_countable _).measurableSet
  have hi := iIndepFun_infinitePi (P := fun _ : ℕ => Measure.uniformOfFinset Ω) (X := fun _ : ℕ => f) fun _ => mf
  have hid : ∀ i : ℕ, IdentDistrib (fun ω : ℕ → α => f (ω i)) (fun ω => f (ω 0))
      (Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω)
      (Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω) := fun i =>
    IdentDistrib.comp (f := fun ω : ℕ → α => ω i) (g := fun ω : ℕ → α => ω 0)
      ⟨(measurable_pi_apply i).aemeasurable, (measurable_pi_apply 0).aemeasurable, by
        rw [show (fun ω : ℕ → α => ω i) = Function.eval i from rfl, show (fun ω : ℕ → α => ω 0) = Function.eval 0 from rfl,
          Measure.infinitePi_map_eval, Measure.infinitePi_map_eval]⟩ mf
  have hint : Integrable (fun ω : ℕ → α => f (ω 0)) (Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω) := by
    refine Integrable.of_bound (C := 1) (mf.comp (measurable_pi_apply 0)).aestronglyMeasurable (ae_of_all _ fun ω => ?_)
    rw [hf]
    by_cases h : p (ω 0) <;> simp [Set.indicator, h]
  have hE : ∫ ω, f (ω 0) ∂(Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω) = (P Ω p : ℝ) := by
    have h1 := (measurePreserving_eval_infinitePi (fun _ : ℕ => Measure.uniformOfFinset Ω) 0).map_eq
    have h2 := integral_map (μ := Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω)
      (measurable_pi_apply (0:ℕ)).aemeasurable (f := f) mf.aestronglyMeasurable
    rw [← h2, show (fun a : ℕ → α => a 0) = Function.eval 0 from rfl, h1, hf,
      integral_indicator_one (Set.to_countable _).measurableSet]
    exact (mera_dogodka Ω p).2
  filter_upwards [strong_law_ae_real _ hint (fun i j h => hi.indepFun h) hid] with ω hω
  rw [hE] at hω
  refine hω.congr fun n => ?_
  congr 1
  rw [Finset.card_filter]
  push_cast
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [hf, Set.indicator]
/-- Predpostavka trditve `velika_stevila` se da izpolniti (kocka, »pade 6«). -/
example := velika_stevila (Finset.Icc 1 6) (by decide) (fun x => x = 6)

/-- Razlaga 7: relativna frekvenca f/n pri 0 ≤ f ≤ n je med 0 in 1.
pomozno – lekcija ne pove, da je relativna frekvenca med 0 in 1 (le definicija f/n) -/
theorem relativna_frekvenca (f n : ℕ) (h : f ≤ n) : 0 ≤ (f : ℚ) / n ∧ (f : ℚ) / n ≤ 1 :=
  ⟨by positivity, div_le_one_of_le₀ (by exact_mod_cast h) (by positivity)⟩

/-- Predpostavka `relativna_frekvenca` se da izpolniti (f = 13, n = 60). -/
example := relativna_frekvenca 13 60 (by norm_num)

/-- Razlaga 7, Premisli; Pogoste napake 5; Korak za korakom: pričakovano 60·1/6 = 10 šestic; 13/60 ≈ 0,217 in
1/6 ≈ 0,167 (na 0,0005); 13/60 ≠ 1/6.
trditev: MAT-OS-9/verjetnost#sestice
besedilo: »| $60$ | $13$ | $\dfrac{13}{60} \approx 0{,}217$ | $\dfrac{1}{6} \approx 0{,}167$ |« -/
theorem sestice :
    (60:ℚ) * (1 / 6) = 10 ∧ |(13:ℚ) / 60 - 0.217| < 0.0005 ∧ |(1:ℚ) / 6 - 0.167| < 0.0005 ∧
      (13:ℚ) / 60 ≠ 1 / 6 := by
  refine ⟨by norm_num, by norm_num [abs_lt], by norm_num [abs_lt], by norm_num⟩

open MeasureTheory ProbabilityTheory in
/-- Ponovitve so neodvisne: če se je v prvih n poskusih vsakič zgodil q (z neničelno verjetnostjo), ima dogodek p v naslednjem
poskusu še vedno verjetnost P(p).
pomozno – splošna oblika trditve, da si kolo ali kocka prejšnjih izidov ne zapomni -/
theorem ne_zapomni {α : Type*} [MeasurableSpace α] [MeasurableSingletonClass α] [Countable α] (Ω : Finset α)
    (hΩ : Ω.Nonempty) (p q : α → Prop) [DecidablePred p] [DecidablePred q] (n : ℕ) (hq : ∃ x ∈ Ω, q x) :
    ((Measure.infinitePi fun _ : ℕ => Measure.uniformOfFinset Ω)[{ω | p (ω n)} | {ω | ∀ i < n, q (ω i)}]).toReal = P Ω p := by
  have hν : IsProbabilityMeasure (Measure.uniformOfFinset Ω) := ⟨by
    classical
    rw [Measure.uniformOfFinset_apply]
    simp only [Set.mem_univ, Finset.filter_true]
    exact ENNReal.div_self (by simpa using hΩ.ne_empty) (ENNReal.natCast_ne_top _)⟩
  have hB : {ω : ℕ → α | ∀ i < n, q (ω i)} = Set.pi (Finset.range n) fun _ => {x | q x} := by
    ext ω; simp
  have hAB : {ω : ℕ → α | ∀ i < n, q (ω i)} ∩ {ω | p (ω n)} =
      Set.pi (Finset.range (n + 1)) fun i => if i = n then {x | p x} else {x | q x} := by
    ext ω
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_pi, Finset.coe_range, Set.mem_Iio]
    constructor
    · rintro ⟨h1, h2⟩ i hi
      by_cases h : i = n
      · subst h; simpa using h2
      · simpa [h] using h1 i (by omega)
    · intro h
      exact ⟨fun i hi => by simpa [hi.ne] using h i (by omega), by simpa using h n (by omega)⟩
  have ms : ∀ s : Set α, MeasurableSet s := fun s => (Set.to_countable s).measurableSet
  have mB : MeasurableSet {ω : ℕ → α | ∀ i < n, q (ω i)} := by
    rw [hB]; exact MeasurableSet.pi (Finset.countable_toSet _) fun _ _ => ms _
  have hp : ∏ i ∈ Finset.range n, Measure.uniformOfFinset Ω (if i = n then {x | p x} else {x | q x}) =
      ∏ _i ∈ Finset.range n, Measure.uniformOfFinset Ω {x | q x} :=
    Finset.prod_congr rfl fun i hi => by rw [ite_eq_right (Finset.mem_range.mp hi).ne]
  rw [cond_apply mB, hAB, hB, Measure.infinitePi_pi _ (fun _ _ => ms _), Measure.infinitePi_pi _ (fun _ _ => ms _),
    Finset.prod_range_succ, hp, ite_eq_left rfl, ← mul_assoc,
    ENNReal.inv_mul_cancel, one_mul]
  · exact (mera_dogodka Ω p).2
  · rw [Finset.prod_const, (mera_dogodka Ω q).1]
    refine pow_ne_zero _ (ENNReal.div_ne_zero.mpr ⟨?_, ENNReal.natCast_ne_top _⟩)
    obtain ⟨x, hx, hqx⟩ := hq
    exact Nat.cast_ne_zero.mpr (Finset.card_pos.mpr ⟨x, Finset.mem_filter.mpr ⟨hx, hqx⟩⟩).ne'
  · exact ENNReal.prod_ne_top fun _ _ => measure_ne_top _ _
/-- Predpostavke trditve `ne_zapomni` se dajo izpolniti (kocka: deset metov brez šestice, nato šestica). -/
example := ne_zapomni (Finset.Icc 1 6) (by decide) (fun x => x = 6) (fun x => x ≠ 6) 10 ⟨1, by decide, by decide⟩

/-! ## Rešeni primeri -/

/-- Primer 1 (obrazec): pri pošteni kocki (vseh šest izidov ima enako verjetnost, skupaj 1) ima vsak izid verjetnost 1/6 in vsak
dogodek A verjetnost (število ugodnih izidov)/6.
trditev: MAT-OS-9/verjetnost#primer1-obrazec
besedilo: »$P(A) = \dfrac{\text{število ugodnih izidov}}{\text{število vseh izidov}}$ (izidi enako verjetni)« -/
theorem primer1_obrazec (w : ℕ → ℚ) (h1 : ∑ x ∈ kocka, w x = 1) (he : ∀ x ∈ kocka, ∀ y ∈ kocka, w x = w y)
    (p : ℕ → Prop) [DecidablePred p] :
    (∀ x ∈ kocka, w x = 1 / 6) ∧ ∑ x ∈ kocka.filter p, w x = ((kocka.filter p).card : ℚ) / kocka.card ∧
      kocka.card = 6 := by
  refine ⟨fun x hx => ?_, formula_iz_enakih kocka w h1 he p, by decide⟩
  rw [Finset.sum_congr rfl fun y hy => he y hy x hx, Finset.sum_const, show kocka.card = 6 from by decide, nsmul_eq_mul] at h1
  push_cast at h1
  linarith
/-- Predpostavke trditve `primer1_obrazec` se dajo izpolniti (w = 1/6). -/
example := primer1_obrazec (fun _ => 1 / 6) (by norm_num) (fun _ _ _ _ => rfl) (fun x => 4 < x)

/-- Primer 1, korak 3: P(»pade več kot 4«) = 2/6 = 1/3.
trditev: MAT-OS-9/verjetnost#primer1-korak3
besedilo: »$P(A) = \dfrac{2}{6} = \dfrac{1}{3}$.« -/
theorem primer1_korak3 : P kocka (fun x => 4 < x) = 2 / 6 ∧ (2:ℚ) / 6 = 1 / 3 := by
  refine ⟨?_, by norm_num⟩
  rw [P, show (kocka.filter fun x => 4 < x).card = 2 from by decide, show kocka.card = 6 from by decide]
  norm_num

/-- Primer 1: ugodna izida za »večje od 4« sta natanko 5 in 6; P = 2/6 = 1/3 ∈ [0, 1]; ≈ 33 %.
trditev: MAT-OS-9/verjetnost#primer1
besedilo: »Verjetnost je $\dfrac{1}{3}$, približno $33\,\%$.« -/
theorem primer1 :
    kocka.filter (fun x => 4 < x) = {5, 6} ∧ P kocka (fun x => 4 < x) = 2 / 6 ∧ (2:ℚ) / 6 = 1 / 3 ∧
      (0:ℚ) ≤ 1 / 3 ∧ (1:ℚ) / 3 ≤ 1 ∧ |(1:ℚ) / 3 - 33 / 100| < 1 / 200 := by
  refine ⟨by decide, ?_, by norm_num, by norm_num, by norm_num, by norm_num [abs_lt]⟩
  rw [P, show (kocka.filter fun x => 4 < x).card = 2 from by decide, show kocka.card = 6 from by decide]
  norm_num

/-- Napisi na kuponih iz Primera 2. -/
inductive Napis
  | hvala
  | popust5
  | popust10
  | bon
  deriving DecidableEq

/-- Kupon i (0–39): prvih 24 ima »Hvala za nakup«, naslednjih 10 popust 5 %, naslednjih 5 popust 10 %, zadnji je bon. -/
def napis (i : ℕ) : Napis :=
  if i < 24 then Napis.hvala else if i < 34 then Napis.popust5 else if i < 39 then Napis.popust10 else Napis.bon

/-- Škatla s 40 kuponi. -/
abbrev kuponi : Finset ℕ := Finset.range 40

/-- Primer 2, korak 1: v škatli je 24 + 10 + 5 + 1 = 40 kuponov (toliko jih je z vsakim od štirih napisov); vsak posamezen kupon
ima verjetnost 1/40.
trditev: MAT-OS-9/verjetnost#primer2-korak1
besedilo: »Vseh kuponov je $24 + 10 + 5 + 1 = 40$. Vsak kupon je en enako verjeten izid.« -/
theorem primer2_korak1 :
    (kuponi.filter fun i => napis i = Napis.hvala).card = 24 ∧ (kuponi.filter fun i => napis i = Napis.popust5).card = 10 ∧
      (kuponi.filter fun i => napis i = Napis.popust10).card = 5 ∧ (kuponi.filter fun i => napis i = Napis.bon).card = 1 ∧
      kuponi.card = 24 + 10 + 5 + 1 ∧ 24 + 10 + 5 + 1 = 40 ∧ ∀ i ∈ kuponi, P kuponi (fun x => x = i) = 1 / 40 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by norm_num, fun i hi => ?_⟩
  rw [(formula_izidi kuponi (by simp) (fun x => x = i)).2.2.1 i hi, show kuponi.card = 40 from by decide]
  norm_num
/-- Predpostavka trditve `primer2_korak1` se da izpolniti (prvi kupon). -/
example := primer2_korak1.2.2.2.2.2.2 0 (by decide)

/-- Primer 2, korak 2: ugodni so kuponi s popustom 5 %, s popustom 10 % ali bonom (vsi, ki niso »Hvala«); teh je
10 + 5 + 1 = 16.
trditev: MAT-OS-9/verjetnost#primer2-korak2
besedilo: »Ugodni so vsi kuponi s popustom ali bonom: $10 + 5 + 1 = 16$.« -/
theorem primer2_korak2 :
    (kuponi.filter fun i => napis i = Napis.popust5 ∨ napis i = Napis.popust10 ∨ napis i = Napis.bon) =
        kuponi.filter (fun i => ¬ napis i = Napis.hvala) ∧
      (kuponi.filter fun i => napis i = Napis.popust5 ∨ napis i = Napis.popust10 ∨ napis i = Napis.bon).card = 10 + 5 + 1 ∧
      10 + 5 + 1 = 16 := by decide

/-- Primer 2, korak 3: P(popust ali bon) = 16/40 = 2/5 = 0,4.
trditev: MAT-OS-9/verjetnost#primer2-korak3
besedilo: »$P = \dfrac{16}{40} = \dfrac{2}{5} = 0{,}4$.« -/
theorem primer2_korak3 :
    P kuponi (fun i => napis i = Napis.popust5 ∨ napis i = Napis.popust10 ∨ napis i = Napis.bon) = 16 / 40 ∧
      (16:ℚ) / 40 = 2 / 5 ∧ (2:ℚ) / 5 = 0.4 := by
  refine ⟨?_, by norm_num, by norm_num⟩
  rw [P, primer2_korak2.2.1, show kuponi.card = 40 from by decide]
  norm_num

/-- Primer 2, korak 4: P(»Hvala«) = 24/40 = 3/5; popust ali bon je nasprotni dogodek, zato je P = 1 − 3/5 = 2/5.
trditev: MAT-OS-9/verjetnost#primer2-korak4
besedilo: »Preizkus z nasprotnim dogodkom: $P(\text{»Hvala«}) = \dfrac{24}{40} = \dfrac{3}{5}$, torej $P = 1 - \dfrac{3}{5} = \dfrac{2}{5}$.« -/
theorem primer2_korak4 : P kuponi (fun i => napis i = Napis.hvala) = 24 / 40 ∧ (24:ℚ) / 40 = 3 / 5 ∧
    P kuponi (fun i => ¬ napis i = Napis.hvala) = 1 - 3 / 5 ∧ (1:ℚ) - 3 / 5 = 2 / 5 := by
  have h : P kuponi (fun i => napis i = Napis.hvala) = 24 / 40 := by
    rw [P, primer2_korak1.1, show kuponi.card = 40 from by decide]; norm_num
  refine ⟨h, by norm_num, ?_, by norm_num⟩
  rw [nasprotni _ (by simp), h]; norm_num

/-- Primer 2: 24 + 10 + 5 + 1 = 40, ugodnih 10 + 5 + 1 = 16, P = 16/40 = 2/5 = 0,4 = 40 %; preizkus
24/40 = 3/5 in 1 − 3/5 = 2/5.
trditev: MAT-OS-9/verjetnost#primer2
besedilo: »Kupec dobi popust ali bon z verjetnostjo $\dfrac{2}{5}$, to je $40\,\%$.« -/
theorem primer2 :
    24 + 10 + 5 + 1 = 40 ∧ 10 + 5 + 1 = 16 ∧ (16:ℚ) / 40 = 2 / 5 ∧ (2:ℚ) / 5 = 0.4 ∧ (0.4:ℚ) = 40 / 100 ∧
      (24:ℚ) / 40 = 3 / 5 ∧ (1:ℚ) - 3 / 5 = 2 / 5 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Primer 3, korak 1: v bobnu z d > 0 dobitnimi in p praznimi srečkami je P(dobitna) = 1/8 natanko tedaj, ko so dobitne osmina
vseh.
trditev: MAT-OS-9/verjetnost#primer3-korak1
besedilo: »Dobitne srečke morajo biti osmina vseh, ker je $P = \dfrac{1}{8}$.« -/
theorem primer3_korak1 (d p : ℕ) (hd : 0 < d) :
    P (boben d p) dobitna = 1 / 8 ↔ (d : ℚ) = (boben d p).card / 8 := by
  have hc : ((boben d p).card : ℚ) = d + p := by simp [boben]
  have h0 : (0:ℚ) < d + p := by have : (0:ℚ) < d := Nat.cast_pos.mpr hd
                                positivity
  rw [(boben_formula d p).1, hc, div_eq_div_iff h0.ne' (by norm_num)]
  constructor <;> intro h <;> linarith
/-- Predpostavka trditve `primer3_korak1` se da izpolniti (5 dobitnih, 35 praznih). -/
example := primer3_korak1 5 35 (by norm_num)

/-- Primer 3, korak 2: pri 5 dobitnih je P(dobitna) = 1/8 natanko tedaj, ko je vseh srečk 8 · 5 = 40.
trditev: MAT-OS-9/verjetnost#primer3-korak2
besedilo: »Vseh srečk je zato $8 \cdot 5 = 40$.« -/
theorem primer3_korak2 (p : ℕ) :
    (P (boben 5 p) dobitna = 1 / 8 ↔ (boben 5 p).card = 8 * 5) ∧ 8 * 5 = 40 := by
  refine ⟨?_, by norm_num⟩
  rw [primer3_korak1 5 p (by norm_num), eq_div_iff (by norm_num)]
  constructor
  · intro h
    have h2 : ((5 * 8 : ℕ) : ℚ) = (boben 5 p).card := by push_cast; exact_mod_cast h
    exact (Nat.cast_injective h2).symm
  · intro h; rw [h]; norm_num

/-- Primer 3, korak 3: pri 5 dobitnih je P(dobitna) = 1/8 natanko pri 40 − 5 = 35 praznih srečkah.
trditev: MAT-OS-9/verjetnost#primer3-korak3
besedilo: »Praznih je $40 - 5 = 35$.« -/
theorem primer3_korak3 (p : ℕ) : (P (boben 5 p) dobitna = 1 / 8 ↔ p = 40 - 5) ∧ 40 - 5 = 35 := by
  refine ⟨?_, by norm_num⟩
  rw [(primer3_korak2 p).1, show (boben 5 p).card = 5 + p by simp [boben]]
  omega

/-- Primer 3, korak 4 (preizkus): v bobnu s 5 dobitnimi in 35 praznimi je P(dobitna) = 5/40 = 1/8.
trditev: MAT-OS-9/verjetnost#primer3-korak4
besedilo: »Preizkus: $\dfrac{5}{40} = \dfrac{1}{8}$.« -/
theorem primer3_korak4 : P (boben 5 35) dobitna = 5 / 40 ∧ (5:ℚ) / 40 = 1 / 8 := by
  rw [(boben_formula 5 35).1]; norm_num

/-- Primer 3: s 5 dobitnimi in x praznimi srečkami je P = 5/(5 + x) = 1/8 natanko pri x = 35 (vseh 8·5 = 40,
praznih 40 − 5 = 35); preizkus 5/40 = 1/8.
trditev: MAT-OS-9/verjetnost#primer3
besedilo: »Trgovec mora dodati $35$ praznih srečk.« -/
theorem primer3 (x : ℕ) :
    ((5:ℚ) / (5 + x) = 1 / 8 ↔ x = 35) ∧ 8 * 5 = 40 ∧ 40 - 5 = 35 ∧ (5:ℚ) / 40 = 1 / 8 := by
  refine ⟨⟨fun h => ?_, fun h => by subst h; norm_num⟩, by norm_num, by norm_num, by norm_num⟩
  have hpos : (5:ℚ) + x ≠ 0 := by positivity
  rw [div_eq_div_iff hpos (by norm_num)] at h
  have : (x:ℚ) = 35 := by linarith
  exact_mod_cast this

/-- Dva kovanca: izidi (prvi, drugi), true = grb. -/
abbrev kovanca : Finset (Bool × Bool) := Finset.univ

/-- Primer 4 in Premisli; Pogoste napake 2: vseh izidov je 4, »natanko en grb« ima ugodna GC in CG, P = 2/4 =
1/2; »0 grbov« in »2 grba« imata vsak 1/4, zato »0, 1, 2 grba« niso enako verjetni in 1/3 ni pravilno.
trditev: MAT-OS-9/verjetnost#primer4
besedilo: »Ugodna sta GC in CG, torej $2$ od $4$: $P = \dfrac{2}{4} = \dfrac{1}{2}$. Kdor šteje samo »$0$, $1$ ali $2$ grba«, dobi napačno $\dfrac{1}{3}$, ker ti trije izidi niso enako verjetni.« -/
theorem primer4 :
    kovanca.card = 4 ∧ kovanca.filter (fun x => x.1 ≠ x.2) = {(true, false), (false, true)} ∧
      P kovanca (fun x => x.1 ≠ x.2) = 2 / 4 ∧ (2:ℚ) / 4 = 1 / 2 ∧
      P kovanca (fun x => x.1 = false ∧ x.2 = false) = 1 / 4 ∧
      P kovanca (fun x => x.1 = true ∧ x.2 = true) = 1 / 4 ∧ (1:ℚ) / 3 ≠ 1 / 2 := by
  refine ⟨by decide, by decide, ?_, by norm_num, ?_, ?_, by norm_num⟩
  · rw [P, show (kovanca.filter fun x => x.1 ≠ x.2).card = 2 from by decide,
      show kovanca.card = 4 from by decide]
    norm_num
  · rw [P, show (kovanca.filter fun x => x.1 = false ∧ x.2 = false).card = 1 from by decide,
      show kovanca.card = 4 from by decide]
    norm_num
  · rw [P, show (kovanca.filter fun x => x.1 = true ∧ x.2 = true).card = 1 from by decide,
      show kovanca.card = 4 from by decide]
    norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake 3, Preveri se 4: 15 dobitnih in 45 praznih: P = 15/60 = 1/4, ne 15/45 = 1/3.
trditev: MAT-OS-9/verjetnost#napaka-imenovalec
besedilo: »Pri $15$ dobitnih in $45$ praznih kuponih verjetnost ni $\dfrac{15}{45}$. V imenovalcu so **vsi** izidi: $\dfrac{15}{60} = \dfrac{1}{4}$.« -/
theorem napaka_imenovalec : P (boben 15 45) dobitna = 15 / 60 ∧ (15:ℚ) / 60 = 1 / 4 ∧ (15:ℚ) / 45 = 1 / 3 ∧
    P (boben 15 45) dobitna ≠ 15 / 45 := by
  rw [(boben_formula 15 45).1]; norm_num

/-- Pogoste napake 4: kolo zavrtimo neodvisno večkrat (izid i-tega vrtenja je ω i). Če je bilo prvih šest vrtenj praznih, je
verjetnost dobitka v sedmem še vedno P(darilo) = 1/4 (pogojna verjetnost).
trditev: MAT-OS-9/verjetnost#kolo-ne-zapomni
besedilo: »Po šestih praznih vrtenjih kolesa je verjetnost dobitka še vedno $\dfrac{1}{4}$, ker si kolo prejšnjih vrtenj ne zapomni.« -/
theorem kolo_ne_zapomni :
    (ProbabilityTheory.cond (MeasureTheory.Measure.infinitePi fun _ : ℕ => MeasureTheory.Measure.uniformOfFinset kolo)
      {ω | ∀ i < 6, ¬ ω i < 2} {ω | ω 6 < 2}).toReal = 1 / 4 := by
  rw [ne_zapomni kolo (by decide) (fun x => x < 2) (fun x => ¬ x < 2) 6 ⟨2, by decide, by decide⟩, kolo_darilo.1]
  norm_num

/-- Pogoste napake 3: obrnjen ulomek da več kot 1: pri 0 < a < n je n/a > 1.
pomozno – lekcija pove obrat (»če dobiš več od 1, si ulomek obrnil«), izrek pa, da obrnjen ulomek a < n da n/a > 1 -/
theorem obrnjen_ulomek (a n : ℚ) (ha : 0 < a) (h : a < n) : 1 < n / a := (one_lt_div ha).mpr h

/-- Predpostavke `obrnjen_ulomek` se dajo izpolniti (a = 15, n = 60). -/
example := obrnjen_ulomek 15 60 (by norm_num) (by norm_num)

/-! ## Drugače: Kot zgodba, Korak za korakom -/

/-- Kot zgodba: 100/400 = 1/4 = 2/8, pri pol-pol bi bilo 400/2 = 200 daril.
trditev: MAT-OS-9/verjetnost#zgodba
besedilo: »Luka je izračunal: $\dfrac{100}{400} = \dfrac{1}{4}$.« -/
theorem zgodba : (100:ℚ) / 400 = 1 / 4 ∧ (2:ℚ) / 8 = 1 / 4 ∧ (400:ℚ) / 2 = 200 := by norm_num

/-- Korak za korakom: praštevila med 1, …, 6 so natanko 2, 3, 5 (1 ni praštevilo); P = 3/6 = 1/2.
trditev: MAT-OS-9/verjetnost#prastevila
besedilo: »Ugodni izidi so $2$, $3$ in $5$, vseh je $6$: $P = \dfrac{3}{6} = \dfrac{1}{2}$.« -/
theorem prastevila :
    kocka.filter Nat.Prime = {2, 3, 5} ∧ ¬ Nat.Prime 1 ∧ P kocka Nat.Prime = 3 / 6 ∧ (3:ℚ) / 6 = 1 / 2 := by
  have hf : kocka.filter Nat.Prime = {2, 3, 5} := by decide
  refine ⟨hf, Nat.not_prime_one, ?_, by norm_num⟩
  rw [P, hf, show kocka.card = 6 from by decide]
  norm_num

/-! ## Preveri se -/

/-- Preveri se 1: dogodek »kazalec se ustavi na dobitnem polju« ima 2 ugodna izida od 8, P = 1/4.
trditev: MAT-OS-9/verjetnost#preveri1
besedilo: »Zanj sta ugodna $2$ izida od $8$, zato je njegova verjetnost $\dfrac{1}{4}$.« -/
theorem preveri1 : (kolo.filter fun x => x < 2).card = 2 ∧ kolo.card = 8 ∧ P kolo (fun x => x < 2) = 1 / 4 := by
  refine ⟨by decide, by decide, ?_⟩
  rw [kolo_darilo.1]
  norm_num

/-- Preveri se 2: P(C) = 3/20 = 0,15 < P(A) = 1/6 < P(B) = 1/2; 1/6 ≈ 0,167. Pri kocki je P(6) = 1/6.
trditev: MAT-OS-9/verjetnost#preveri2
besedilo: »$P(C) = \dfrac{3}{20} = 0{,}15$, $P(A) = \dfrac{1}{6} \approx 0{,}167$, $P(B) = \dfrac{1}{2} = 0{,}5$.« -/
theorem preveri2 :
    P (boben 3 17) dobitna = 3 / 20 ∧ P (Finset.univ : Finset Bool) (fun x => x = true) = 1 / 2 ∧ (1:ℚ) / 2 = 0.5 ∧
    (3:ℚ) / 20 = 0.15 ∧ (3:ℚ) / 20 < 1 / 6 ∧ (1:ℚ) / 6 < 1 / 2 ∧ |(1:ℚ) / 6 - 0.167| < 0.0005 ∧
      P kocka (fun x => x = 6) = 1 / 6 := by
  refine ⟨by rw [(boben_formula 3 17).1]; norm_num, by simp [P, Finset.filter_eq'], by norm_num, by norm_num, by norm_num,
    by norm_num, by norm_num [abs_lt], ?_⟩
  rw [P, show (kocka.filter fun x => x = 6).card = 1 from by decide, show kocka.card = 6 from by decide]
  norm_num

/-- Preveri se 3: 5/(5 + 15) = 1/4, 5/(5 + 15 + 5) = 1/5 < 1/4; splošno: več vseh pri istih ugodnih ⇒ manjša
verjetnost (a/(n + m) < a/n pri a, n, m > 0).
trditev: MAT-OS-9/verjetnost#preveri3
besedilo: »Prej $\dfrac{5}{20} = \dfrac{1}{4}$, potem $\dfrac{5}{25} = \dfrac{1}{5}$. Ugodnih je enako, vseh več, zato je delež manjši.« -/
theorem preveri3 :
    P (boben 5 15) dobitna = 5 / 20 ∧ (5:ℚ) / 20 = 1 / 4 ∧ P (boben 5 (15 + 5)) dobitna = 5 / 25 ∧ (5:ℚ) / 25 = 1 / 5 ∧
      (1:ℚ) / 5 < 1 / 4 ∧ ∀ a n m : ℚ, 0 < a → 0 < n → 0 < m → a / (n + m) < a / n := by
  refine ⟨by rw [(boben_formula 5 15).1]; norm_num, by norm_num, by rw [(boben_formula 5 (15 + 5)).1]; norm_num,
    by norm_num, by norm_num, fun a n m ha hn hm => ?_⟩
  exact div_lt_div_of_pos_left ha hn (by linarith)
/-- Predpostavke trditve `preveri3` se dajo izpolniti. -/
example := preveri3.2.2.2.2.2 5 20 5 (by norm_num) (by norm_num) (by norm_num)

/-- Preveri se 4: brez popusta 60 − 15 = 45 kuponov, P = 45/60 = 3/4 = 1 − 15/60; napačni 1/4, 1/2, 1/3.
trditev: MAT-OS-9/verjetnost#preveri4
besedilo: »Brez popusta je $60 - 15 = 45$ kuponov, zato $P = \dfrac{45}{60} = \dfrac{3}{4}$. Enako dobimo z $1 - \dfrac{15}{60}$.« -/
theorem preveri4 :
    P (boben 15 (60 - 15)) (fun x => ¬ dobitna x) = 45 / 60 ∧ P (boben 15 (60 - 15)) dobitna = 15 / 60 ∧
    60 - 15 = 45 ∧ (45:ℚ) / 60 = 3 / 4 ∧ (1:ℚ) - 15 / 60 = 3 / 4 ∧ (3:ℚ) / 4 ≠ 1 / 4 ∧ (3:ℚ) / 4 ≠ 1 / 2 ∧
      (3:ℚ) / 4 ≠ 1 / 3 := by
  refine ⟨by rw [(boben_formula 15 (60 - 15)).2]; norm_num, by rw [(boben_formula 15 (60 - 15)).1]; norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se 5: pričakujemo 1/6·300 = 50 šestic (ne 150 in ne 6); »ne šestica« ima 5 izidov od 6.
trditev: MAT-OS-9/verjetnost#preveri5
besedilo: »$P(6) = \dfrac{1}{6}$, zato pričakujemo približno $\dfrac{1}{6} \cdot 300 = 50$ šestic.« -/
theorem preveri5 :
    (1:ℚ) / 6 * 300 = 50 ∧ (kocka.filter fun x => ¬ x = 6).card = 5 ∧ (50:ℚ) ≠ 150 ∧ (50:ℚ) ≠ 6 := by
  refine ⟨by norm_num, by decide, by norm_num, by norm_num⟩

end Evklid.Lekcije.MAT_OS_9.Verjetnost
