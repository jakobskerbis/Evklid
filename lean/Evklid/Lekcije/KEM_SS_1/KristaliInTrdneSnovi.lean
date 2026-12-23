/-
vir: content/lessons/KEM-SS-1/kristali-in-trdne-snovi.md
sha256: cb85d65e51ced6cfb21c4c3640ddd8598d89d9dce0458e7c11a2faa84c3040c3
Model: polmeri ionov so števila v pm (podatki lekcije), razmerje je r₊/r₋. `ks x` je pravilo lekcije: nad 0,732 je KŠ 8, od 0,414 do
0,732 KŠ 6, pod 0,414 KŠ 4. Mreže so točke s celimi koordinatami: v NaCl je Na⁺ na točkah s sodo in Cl⁻ na točkah z liho vsoto
koordinat (enota je pol roba celice), premik med nasprotnima ionoma ima torej liho vsoto; v CsCl in v mreži železa je sosed na (x, y, z) z lihimi koordinatami, če je opazovani delec v izhodišču
(enota je pol roba kocke); tesni sklad so točke s sodo vsoto koordinat. Najbližji sosedi so točke z najmanjšim kvadratom razdalje od delca v
izhodišču. Ioni so v izpeljavi mej kroglice, ki se dotikajo. Vrsta kristala iz formule je pravilo Primera 1 (kovine in izjeme so podane).
Ni v Leanu: tališča, trdota, prevodnost, topnost in njihovi vzroki, amorfne snovi, laboratorijski vzorci A–D (»nizko« in »zelo visoko«
tališče nimata številske meje), alotropija, uporaba; da imajo snovi res te mreže in da pravilo velja (sama lekcija navaja izjemo KCl);
risbe in simulacije. Vrednosti razmerij so v lekciji zapisane z »=«, dokazane pa so kot zaokrožene na tri decimalke.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_1.KristaliInTrdneSnovi

open Classical in
/-- Koordinacijsko število kationa po pravilu lekcije iz razmerja polmerov. -/
noncomputable def ks (x : ℝ) : ℕ := if 0.732 < x then 8 else if 0.414 ≤ x then 6 else 4

/-- Pravilo, zapisano s pogoji.
pomozno -/
theorem ks_pravilo (x : ℝ) : (0.732 < x → ks x = 8) ∧ (0.414 ≤ x → x ≤ 0.732 → ks x = 6) := by
  refine ⟨fun h => ?_, fun h h' => ?_⟩
  · rw [ks, ite_eq_left h]
  · rw [ks, ite_eq_right (not_lt.mpr h'), ite_eq_left h]

/-- Kvadrat razdalje točke od izhodišča. -/
def d2 (p : ℤ × ℤ × ℤ) : ℤ := p.1 ^ 2 + p.2.1 ^ 2 + p.2.2 ^ 2

/-- Koordinate točke s kvadratom razdalje največ 3 so med −1 in 1.
pomozno -/
theorem meje_koordinat {x y z : ℤ} (h : x ^ 2 + y ^ 2 + z ^ 2 ≤ 3) :
    (-1 ≤ x ∧ x ≤ 1) ∧ (-1 ≤ y ∧ y ≤ 1) ∧ (-1 ≤ z ∧ z ≤ 1) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> nlinarith [sq_nonneg x, sq_nonneg y, sq_nonneg z]

/-- Najbližji sosedi ene vrste točk. Točka p izpolnjuje pogoj P, nobena točka s P ni bližja.
pomozno -/
def najblizji (P : ℤ × ℤ × ℤ → Prop) : Set (ℤ × ℤ × ℤ) := {p | P p ∧ ∀ q, P q → d2 p ≤ d2 q}

/-- Števili sta različne parnosti natanko tedaj, ko je razlika liha (iona nasprotnega naboja vidita drug drugega z lihim premikom).
pomozno -/
theorem parnost (a b : ℤ) : (Even a ∧ Odd b ∨ Odd a ∧ Even b) ↔ Odd (b - a) := by
  simp only [Int.even_iff, Int.odd_iff]
  omega

/-! ## Razlaga -/

/-- Razlaga 3: če je vsak silicij vezan na štiri kisike in vsak kisik na dva silicija, je vezi 4·Si = 2·O, torej je razmerje Si : O = 1 : 2,
kot pove formula SiO₂.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kremen-razmerje
besedilo: »V kremenu $\mathrm{SiO_2}$ je vsak silicij vezan na štiri kisike, vsak kisik na dva silicija; formula pove le razmerje« -/
theorem kremen_razmerje (si o vezi : ℕ) (h1 : vezi = si * 4) (h2 : vezi = o * 2) : o = 2 * si := by omega

example := kremen_razmerje 1 2 4 (by norm_num) (by norm_num)

/-- Razlaga 7: Na⁺ v izhodišču ima natanko šest najbližjih Cl⁻ (točk z liho vsoto koordinat): levo, desno, spredaj, zadaj, zgoraj,
spodaj. Premik med Na⁺ (soda vsota) in Cl⁻ (liha vsota) ima v obe smeri liho vsoto, zato velja isto štetje tudi za sosede Na⁺ okoli Cl⁻.
trditev: KEM-SS-1/kristali-in-trdne-snovi#nacl-sest
besedilo: »Ion $\mathrm{Na^+}$ v središču ima šest najbližjih $\mathrm{Cl^-}$: levo, desno, zgoraj, spodaj, spredaj in zadaj. Tudi vsak $\mathrm{Cl^-}$ ima šest sosedov $\mathrm{Na^+}$. KŠ je $6$.« -/
theorem nacl_sest : najblizji (fun p => Odd (p.1 + p.2.1 + p.2.2)) =
    ({(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)} : Finset (ℤ × ℤ × ℤ)) ∧
      (najblizji (fun p => Odd (p.1 + p.2.1 + p.2.2))).ncard = 6 ∧
      ∀ a b : ℤ, (Even a ∧ Odd b ∨ Odd a ∧ Even b) ↔ Odd (b - a) := by
  have e : najblizji (fun p => Odd (p.1 + p.2.1 + p.2.2)) =
      ({(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)} : Finset (ℤ × ℤ × ℤ)) := by
    ext ⟨x, y, z⟩
    constructor
    · rintro ⟨ho, hm⟩
      have h1 := hm (1, 0, 0) (by decide)
      simp only [d2] at h1 ho
      obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩ := meje_koordinat (x := x) (y := y) (z := z) (by linarith)
      interval_cases x <;> interval_cases y <;> interval_cases z <;> first
        | (exfalso; revert h1; norm_num; done)
        | (exfalso; revert ho; decide)
        | simp
    · intro h
      have hs : ∀ q : ℤ × ℤ × ℤ, Odd (q.1 + q.2.1 + q.2.2) → 1 ≤ d2 q := by
        rintro ⟨a, b, c⟩ ho
        by_contra hc
        simp only [d2, not_le] at hc ho
        have ha : a = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c]
        have hb : b = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c]
        have hc' : c = 0 := by nlinarith [sq_nonneg a, sq_nonneg b, sq_nonneg c]
        subst ha hb hc'
        exact absurd ho (by decide)
      have key : ∀ p ∈ ({(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)} : Finset (ℤ × ℤ × ℤ)),
          Odd (p.1 + p.2.1 + p.2.2) ∧ d2 p = 1 := by decide
      exact ⟨(key _ h).1, fun q hq => (key _ h).2.le.trans (hs q hq)⟩
  refine ⟨e, ?_, parnost⟩
  rw [e, Set.ncard_coe_finset]
  rfl

/-- Točke z lihimi koordinatami: osem najbližjih oglišč kocke.
pomozno -/
theorem osem : najblizji (fun p => Odd p.1 ∧ Odd p.2.1 ∧ Odd p.2.2) =
    (({-1, 1} : Finset ℤ) ×ˢ (({-1, 1} : Finset ℤ) ×ˢ ({-1, 1} : Finset ℤ)) : Finset (ℤ × ℤ × ℤ)) := by
  ext ⟨x, y, z⟩
  constructor
  · rintro ⟨⟨hx, hy, hz⟩, hm⟩
    have h1 := hm (1, 1, 1) (by decide)
    simp only [d2] at h1 hx hy hz
    obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩ := meje_koordinat (x := x) (y := y) (z := z) (by linarith)
    have g : ∀ t : ℤ, Odd t → -1 ≤ t → t ≤ 1 → t = -1 ∨ t = 1 := by
      rintro t ⟨k, rfl⟩ _ _
      omega
    simpa using ⟨g x hx a b, g y hy c d, g z hz e f⟩
  · intro h
    have hs : ∀ t : ℤ, Odd t → 1 ≤ t ^ 2 := by
      rintro t ⟨k, rfl⟩
      have : 0 ≤ k * (k + 1) := by rcases le_or_gt 0 k with h | h <;> nlinarith
      nlinarith
    have key : ∀ p ∈ (({-1, 1} : Finset ℤ) ×ˢ (({-1, 1} : Finset ℤ) ×ˢ ({-1, 1} : Finset ℤ)) : Finset (ℤ × ℤ × ℤ)),
        (Odd p.1 ∧ Odd p.2.1 ∧ Odd p.2.2) ∧ d2 p = 3 := by decide
    refine ⟨(key _ h).1, fun q hq => (key _ h).2.le.trans ?_⟩
    have a := hs _ hq.1
    have b := hs _ hq.2.1
    have c := hs _ hq.2.2
    simp only [d2]
    linarith

/-- Razlaga 7: Cs⁺ v središču kocke (izhodišče) ima osem najbližjih Cl⁻, natanko oglišča (±1, ±1, ±1). Cs⁺ ima sode, Cl⁻
lihe koordinate, premik je v obe smeri po vseh koordinatah lih, zato velja isto štetje za Cs⁺ okoli Cl⁻.
trditev: KEM-SS-1/kristali-in-trdne-snovi#cscl-osem
besedilo: »Ion $\mathrm{Cs^+}$ sedi v središču kocke iz osmih $\mathrm{Cl^-}$ in vsak $\mathrm{Cl^-}$ v središču kocke iz osmih $\mathrm{Cs^+}$. KŠ je $8$.« -/
theorem cscl_osem : (∀ p : ℤ × ℤ × ℤ, p ∈ najblizji (fun p => Odd p.1 ∧ Odd p.2.1 ∧ Odd p.2.2) ↔
    (p.1 = -1 ∨ p.1 = 1) ∧ (p.2.1 = -1 ∨ p.2.1 = 1) ∧ (p.2.2 = -1 ∨ p.2.2 = 1)) ∧
      (najblizji (fun p => Odd p.1 ∧ Odd p.2.1 ∧ Odd p.2.2)).ncard = 8 ∧
      ∀ a b : ℤ, (Even a ∧ Odd b ∨ Odd a ∧ Even b) ↔ Odd (b - a) := by
  rw [osem]
  refine ⟨fun p => by simp, ?_, parnost⟩
  rw [Set.ncard_coe_finset]
  rfl

/-- Razlaga 7: v tesnem skladu (točke s sodo vsoto koordinat, brez izhodišča) ima atom 12 najbližjih sosedov; najmanjši kvadrat razdalje je 2.
trditev: KEM-SS-1/kristali-in-trdne-snovi#tesni-sklad
besedilo: »V **tesnem skladu** ima atom $12$ sosedov« -/
theorem tesni_sklad : (najblizji (fun p => Even (p.1 + p.2.1 + p.2.2) ∧ p ≠ (0, 0, 0))).ncard = 12 := by
  have e : najblizji (fun p => Even (p.1 + p.2.1 + p.2.2) ∧ p ≠ (0, 0, 0)) =
      ((Finset.Icc (-1 : ℤ) 1 ×ˢ (Finset.Icc (-1 : ℤ) 1 ×ˢ Finset.Icc (-1 : ℤ) 1)).filter fun p => d2 p = 2 :
        Finset (ℤ × ℤ × ℤ)) := by
    have hs : ∀ q : ℤ × ℤ × ℤ, Even (q.1 + q.2.1 + q.2.2) → q ≠ (0, 0, 0) → 2 ≤ d2 q := by
      rintro ⟨x, y, z⟩ he hq
      by_contra hc
      simp only [d2, not_le] at hc he
      obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩ := meje_koordinat (x := x) (y := y) (z := z) (by linarith)
      interval_cases x <;> interval_cases y <;> interval_cases z <;> first
        | (revert hc; norm_num; done)
        | (revert he; decide)
        | exact hq rfl
    ext ⟨x, y, z⟩
    constructor
    · rintro ⟨⟨he, h0⟩, hm⟩
      have h1 := hm (1, 1, 0) (by decide)
      have h2 := hs _ he h0
      have h3 : d2 (x, y, z) = 2 := le_antisymm h1 h2
      have h4 : x ^ 2 + y ^ 2 + z ^ 2 = 2 := h3
      obtain ⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩ := meje_koordinat (x := x) (y := y) (z := z) (by linarith)
      simp only [Finset.coe_filter, Finset.mem_product, Finset.mem_Icc]
      exact ⟨⟨⟨a, b⟩, ⟨c, d⟩, ⟨e, f⟩⟩, h3⟩
    · intro h
      have key : ∀ p ∈ ((Finset.Icc (-1 : ℤ) 1 ×ˢ (Finset.Icc (-1 : ℤ) 1 ×ˢ Finset.Icc (-1 : ℤ) 1)).filter fun p => d2 p = 2),
          (Even (p.1 + p.2.1 + p.2.2) ∧ p ≠ (0, 0, 0)) ∧ d2 p = 2 := by decide
      exact ⟨(key _ h).1, fun q hq => (key _ h).2.le.trans (hs q hq.1 hq.2)⟩
  rw [e, Set.ncard_coe_finset]
  decide

/-- Razlaga 8 (premisli): če se kation dotika osmih anionov v ogliščih kocke, je prostorska diagonala kocke √3·a = 2(r₊ + r₋); rob a je
krajši od 2r₋ (sosednja aniona bi se prekrivala) natanko tedaj, ko je r₊/r₋ < √3 − 1.
trditev: KEM-SS-1/kristali-in-trdne-snovi#majhen-kation
besedilo: »Osem velikih anionov bi se dotaknilo drug drugega, preden bi se dotaknili kationa.« -/
theorem majhen_kation (rp rm a : ℝ) (hm : 0 < rm) (dotik : √3 * a = 2 * (rp + rm)) :
    a < 2 * rm ↔ rp / rm < √3 - 1 := by
  have h3 : 0 < √3 := Real.sqrt_pos.mpr (by norm_num)
  rw [div_lt_iff₀ hm, ← mul_lt_mul_iff_right₀ h3, dotik]
  constructor <;> intro h <;> linarith

example := majhen_kation (√3 - 1) 1 2 (by norm_num) (by ring)

/-! ## Primer 1 -/

/-- Elementi iz Primera 1. -/
inductive El | Na | Cl | C | H | O | Al | Si
  deriving DecidableEq

/-- Vrste kristalov. -/
inductive Kristal | ionski | molekulski | kovalentni | kovinski
  deriving DecidableEq

/-- Kovine med elementi Primera 1. -/
def kovina : El → Bool
  | .Na | .Al => true
  | _ => false

/-- Pravilo Primera 1 za množico elementov v formuli: same kovine kovinski, kovina in nekovina ionski, same nekovine molekulski, razen
izjem C, Si, SiO₂ in SiC (kovalentni). -/
def kristal (f : List El) : Kristal :=
  if f.all kovina then .kovinski else if f.any kovina then .ionski
  else if f ∈ [[El.C], [.Si], [.Si, .O], [.Si, .C]] then .kovalentni else .molekulski

/-- Primer 1, odgovor: po pravilu je NaCl ionski, C₁₂H₂₂O₁₁ molekulski, Al kovinski in SiO₂ kovalentni kristal.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kuhinja
besedilo: »sol je ionski, sladkor molekulski, folija kovinski in kremen kovalentni kristal« -/
theorem kuhinja : kristal [.Na, .Cl] = .ionski ∧ kristal [.C, .H, .O] = .molekulski ∧ kristal [.Al] = .kovinski ∧
    kristal [.Si, .O] = .kovalentni := by
  decide

/-! ## Primera 2 in 4: razmerje polmerov -/

/-- Primer 2, 1. korak: 102/181 je na tri decimalke 0,564; razmerje ni odvisno od enote dolžine (faktor c ≠ 0).
trditev: KEM-SS-1/kristali-in-trdne-snovi#nacl-razmerje
besedilo: »$\mathrm{NaCl}$: $102\,\mathrm{pm} / 181\,\mathrm{pm} = 0{,}564$ (enoti se pokrajšata).« -/
theorem nacl_razmerje : |(102 : ℝ) / 181 - 0.564| < 0.0005 ∧ ∀ c : ℝ, c ≠ 0 → (102 * c) / (181 * c) = 102 / 181 := by
  refine ⟨?_, fun c hc => mul_div_mul_right _ _ hc⟩
  rw [abs_lt]
  norm_num

example := nacl_razmerje.2 1000 (by norm_num)

/-- Primer 2, 2. korak: 0,564 je med 0,414 in 0,732, zato je KŠ 6 (tudi za nezaokroženo razmerje).
trditev: KEM-SS-1/kristali-in-trdne-snovi#nacl-ks
besedilo: »Razmerje $0{,}564$ leži med $0{,}414$ in $0{,}732$, zato je KŠ $6$.« -/
theorem nacl_ks : (0.414 : ℝ) < 0.564 ∧ (0.564 : ℝ) < 0.732 ∧ ks 0.564 = 6 ∧ ks (102 / 181) = 6 :=
  ⟨by norm_num, by norm_num, (ks_pravilo _).2 (by norm_num) (by norm_num), (ks_pravilo _).2 (by norm_num) (by norm_num)⟩

/-- Primer 2, 3. korak: 167/181 je na tri decimalke 0,923.
trditev: KEM-SS-1/kristali-in-trdne-snovi#cscl-razmerje
besedilo: »$\mathrm{CsCl}$: $167\,\mathrm{pm} / 181\,\mathrm{pm} = 0{,}923$.« -/
theorem cscl_razmerje : |(167 : ℝ) / 181 - 0.923| < 0.0005 := by
  rw [abs_lt]
  norm_num

/-- Primer 2, 4. korak: 0,923 > 0,732, zato je KŠ 8.
trditev: KEM-SS-1/kristali-in-trdne-snovi#cscl-ks
besedilo: »Razmerje $0{,}923$ je večje od $0{,}732$, zato je KŠ $8$.« -/
theorem cscl_ks : (0.923 : ℝ) > 0.732 ∧ ks 0.923 = 8 ∧ ks (167 / 181) = 8 :=
  ⟨by norm_num, (ks_pravilo _).1 (by norm_num), (ks_pravilo _).1 (by norm_num)⟩

/-- Primer 2, odgovor: napovedi 6 in 8 iz razmerij se ujemata s preštetimi najbližjimi sosedi v osnovnih celicah.
trditev: KEM-SS-1/kristali-in-trdne-snovi#razmerji-odgovor
besedilo: »Odgovor: $\mathrm{NaCl}$ ima razmerje $0{,}564$ in KŠ $6$, $\mathrm{CsCl}$ razmerje $0{,}923$ in KŠ $8$, kot kažeta osnovni celici.« -/
theorem razmerji_odgovor : |(102 : ℝ) / 181 - 0.564| < 0.0005 ∧ |(167 : ℝ) / 181 - 0.923| < 0.0005 ∧
    ks (102 / 181) = (najblizji fun p => Odd (p.1 + p.2.1 + p.2.2)).ncard ∧ ks (102 / 181) = 6 ∧
    ks (167 / 181) = (najblizji fun p => Odd p.1 ∧ Odd p.2.1 ∧ Odd p.2.2).ncard ∧ ks (167 / 181) = 8 := by
  rw [nacl_sest.2.1, cscl_osem.2.1]
  exact ⟨nacl_razmerje.1, cscl_razmerje, nacl_ks.2.2.2, nacl_ks.2.2.2, cscl_ks.2.2, cscl_ks.2.2⟩

/-- Primer 4: 72/140 je na tri decimalke 0,514, med 0,414 in 0,732, zato KŠ 6 kot NaCl.
trditev: KEM-SS-1/kristali-in-trdne-snovi#mgo
besedilo: »$72\,\mathrm{pm} / 140\,\mathrm{pm} = 0{,}514$. Razmerje leži med $0{,}414$ in $0{,}732$, zato je KŠ $6$ in $\mathrm{MgO}$ ima mrežo kot $\mathrm{NaCl}$.« -/
theorem mgo : |(72 : ℝ) / 140 - 0.514| < 0.0005 ∧ (0.414 : ℝ) < 72 / 140 ∧ (72 : ℝ) / 140 < 0.732 ∧ ks (72 / 140) = 6 ∧
    ks (72 / 140) = ks (102 / 181) := by
  have e : ks (72 / 140) = 6 := (ks_pravilo _).2 (by norm_num) (by norm_num)
  refine ⟨?_, by norm_num, by norm_num, e, by rw [e, nacl_ks.2.2.2]⟩
  rw [abs_lt]
  norm_num

/-! ## Bolj natančno: od kod meji -/

/-- √2 na štiri decimalke.
pomozno -/
theorem koren2 : 1.4142 < √2 ∧ √2 < 1.4143 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- √3 na štiri decimalke.
pomozno -/
theorem koren3 : 1.732 < √3 ∧ √3 < 1.7321 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).mpr (by norm_num)⟩

/-- Bolj natančno: v kvadratu s stranico 2r₋ (aniona se dotikata) in diagonalo D = 2(r₊ + r₋) (kation se dotika obeh anionov) je po Pitagorovem
izreku D = √2·2r₋, zato r₊ + r₋ = √2·r₋ in r₊/r₋ = √2 − 1 ≈ 0,414. V kocki z robom 2r₋ in prostorsko diagonalo 2(r₊ + r₋) je
r₊/r₋ = √3 − 1 ≈ 0,732.
trditev: KEM-SS-1/kristali-in-trdne-snovi#meji
besedilo: »Ko se anioni dotikajo med seboj in kationa, je stranica kvadrata $2r_-$, diagonala pa $2(r_+ + r_-)$. Diagonala je $\sqrt{2}$-krat daljša od stranice, zato je $r_+ + r_- = \sqrt{2}\,r_-$ in $r_+/r_- = \sqrt{2} - 1 = 0{,}414$. Pri KŠ $8$ se anioni dotikajo vzdolž roba kocke, kation pa vzdolž prostorske diagonale, ki je $\sqrt{3}$-krat daljša od roba: $r_+/r_- = \sqrt{3} - 1 = 0{,}732$« -/
theorem meji (rp rm : ℝ) (hp : 0 < rp) (hm : 0 < rm) :
    ((2 * (rp + rm)) ^ 2 = (2 * rm) ^ 2 + (2 * rm) ^ 2 → 2 * (rp + rm) = √2 * (2 * rm) ∧ rp + rm = √2 * rm ∧ rp / rm = √2 - 1) ∧
      ((2 * (rp + rm)) ^ 2 = (2 * rm) ^ 2 + (2 * rm) ^ 2 + (2 * rm) ^ 2 → 2 * (rp + rm) = √3 * (2 * rm) ∧ rp / rm = √3 - 1) ∧
      |√2 - 1 - 0.414| < 0.0005 ∧ |√3 - 1 - 0.732| < 0.0005 := by
  have g : ∀ c : ℝ, 0 ≤ c → (2 * (rp + rm)) ^ 2 = c * (2 * rm) ^ 2 → 2 * (rp + rm) = √c * (2 * rm) := by
    intro c hc h
    have h2 : (2 * (rp + rm)) ^ 2 = (√c * (2 * rm)) ^ 2 := by rw [h, mul_pow (√c), Real.sq_sqrt hc]
    exact (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).mp h2
  refine ⟨fun h => ?_, fun h => ?_, ?_, ?_⟩
  · have e := g 2 (by norm_num) (by linarith)
    refine ⟨e, by linarith, ?_⟩
    rw [div_eq_iff hm.ne']
    linarith
  · have e := g 3 (by norm_num) (by linarith)
    refine ⟨e, ?_⟩
    rw [div_eq_iff hm.ne']
    linarith
  · rw [abs_lt]
    constructor <;> linarith [koren2.1, koren2.2]
  · rw [abs_lt]
    constructor <;> linarith [koren3.1, koren3.2]

example := (meji (√2 - 1) 1 (by linarith [koren2.1]) (by norm_num)).1 (by
  have := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  linear_combination 4 * this)

/-- Bolj natančno: 138/181 je na tri decimalke 0,762, kar je nad mejo; pravilo bi za KCl napovedalo KŠ 8, mreža NaCl pa ima KŠ 6.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kcl
besedilo: »Kalijev klorid ima razmerje $138\,\mathrm{pm} / 181\,\mathrm{pm} = 0{,}762$« -/
theorem kcl : |(138 : ℝ) / 181 - 0.762| < 0.0005 ∧ (0.732 : ℝ) < 138 / 181 ∧ ks (138 / 181) = 8 ∧
    (najblizji fun p => Odd (p.1 + p.2.1 + p.2.2)).ncard ≠ ks (138 / 181) := by
  have e : ks (138 / 181) = 8 := (ks_pravilo _).1 (by norm_num)
  refine ⟨?_, by norm_num, e, ?_⟩
  · rw [abs_lt]
    norm_num
  · rw [nacl_sest.2.1, e]
    decide

/-! ## Preveri se -/

/-- Kviz 7, napačen odgovor 4: štirje od šestih najbližjih Cl⁻ so v ravnini z = 0, po eden pa pred njo in za njo.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kviz-ravnina
besedilo: »Šteješ le sosede v ravnini. En $\mathrm{Cl^-}$ je še pred ravnino, eden za njo.« -/
theorem kviz_ravnina : let s : Finset (ℤ × ℤ × ℤ) :=
      {(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)}
    najblizji (fun p => Odd (p.1 + p.2.1 + p.2.2)) = s ∧ (s.filter fun p => p.2.2 = 0).card = 4 ∧
      (s.filter fun p => 0 < p.2.2).card = 1 ∧ (s.filter fun p => p.2.2 < 0).card = 1 :=
  ⟨nacl_sest.1, by decide, by decide, by decide⟩

/-- Kviz 7, napačen odgovor 8: toliko sosedov ima ion v mreži CsCl, v mreži NaCl jih je 6.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kviz-osem
besedilo: »Osem sosedov ima $\mathrm{Cs^+}$ v cezijevem kloridu, ne $\mathrm{Na^+}$.« -/
theorem kviz_osem : (najblizji fun p => Odd p.1 ∧ Odd p.2.1 ∧ Odd p.2.2).ncard = 8 ∧
    (najblizji fun p => Odd (p.1 + p.2.1 + p.2.2)).ncard ≠ 8 := by
  rw [cscl_osem.2.1, nacl_sest.2.1]
  decide

/-- Kviz 7: 4 sosedi v ravnini in po eden pred njo in za njo, skupaj 6.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kviz-sest
besedilo: »Štirje sosedi v ravnini ter po eden pred njo in za njo: KŠ je $6$.« -/
theorem kviz_sest : (najblizji fun p => Odd (p.1 + p.2.1 + p.2.2)).ncard = 4 + 1 + 1 ∧
    (najblizji fun p => Odd (p.1 + p.2.1 + p.2.2)).ncard = 6 := by
  rw [nacl_sest.2.1]
  decide

/-- Kviz 8, napačen odgovor 1,17: obrnjeno razmerje 196/167.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kviz-csbr-obrnjeno
besedilo: »Obrnil si razmerje. Polmer kationa gre v števec.« -/
theorem kviz_csbr_obrnjeno : |(196 : ℝ) / 167 - 1.17| < 0.005 ∧ (196 : ℝ) / 167 = 1 / (167 / 196) := by
  refine ⟨?_, by norm_num⟩
  rw [abs_lt]
  norm_num

/-- Kviz 8: 167/196 je na tri decimalke 0,852, več kot 0,732, zato KŠ 8 kot CsCl.
trditev: KEM-SS-1/kristali-in-trdne-snovi#kviz-csbr
besedilo: »$167\,\mathrm{pm} / 196\,\mathrm{pm} = 0{,}852$, več kot $0{,}732$: $\mathrm{CsBr}$ ima KŠ $8$ in mrežo kot $\mathrm{CsCl}$.« -/
theorem kviz_csbr : |(167 : ℝ) / 196 - 0.852| < 0.0005 ∧ (0.732 : ℝ) < 167 / 196 ∧ ks (167 / 196) = 8 ∧
    ks (167 / 196) = ks (167 / 181) := by
  have e : ks (167 / 196) = 8 := (ks_pravilo _).1 (by norm_num)
  refine ⟨?_, by norm_num, e, by rw [e, cscl_ks.2.2]⟩
  rw [abs_lt]
  norm_num

end Evklid.Lekcije.KEM_SS_1.KristaliInTrdneSnovi
