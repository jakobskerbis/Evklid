/-
vir: content/lessons/KEM-SS-4/kemijsko-racunanje.md
sha256: 8edb67a580ebd0651c6ee414b57fae6c20c522d7636c0cf034da361f865c31b8
Model: množine so realna števila v mol, mase v g, molske mase v g/mol (vrednosti iz lekcije), prostornine v L, tlak v kPa, temperatura v K;
enote so izpuščene, `mL` in `°C` sta pretvorbi (1 mL = 1/1000 L, T = t + 273). Zakon v predpostavkah: splošna plinska enačba `Plin p V n T`
(p V = n R T, R = 8,314) in ohranitev atomov (`Ohranitev`), iz katere sledijo razmerja množin. Formula snovi je preslikava elementov v število
atomov. `mozni a b nA nB` so obsegi reakcije, za katere zadoščata zalogi reaktantov; reakcija poteče do največjega. Zaokrožene vrednosti (v lekciji
z znakom »≈«) so dokazane z mejo pol enote zadnjega zapisanega mesta (≤).
Ni v Leanu: plinska enačba in ohranitev atomov kot naravna zakona, da reakcije potečejo do konca (izkustvo), barva glasu in hitrost zvoka v heliju,
sestava brona, gole definicije (molska masa, koncentracija), zgodba o valutah, simulacija, besedila nalog. Mase helija 0,833 g v Primeru 2 ne da
nezaokrožena množina (0,8323 g); dokazan je račun z zaokroženo množino 0,208 mol, kot ga zapiše lekcija. V zadnjem vprašanju kviza je n(HCl) = 2 · 0,0200 = 0,0400 mol
iz zaokroženega vmesnega izida (nezaokroženo 0,04007 mol, zato je tam meja 0,0001).
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section
namespace Evklid.Lekcije.KEM_SS_4.KemijskoRacunanje

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | C | O | F | S | He | Cl | Zn | Mg | Na

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Delec He: He:1. -/
def He : Snov | .He => 1 | _ => 0
/-- Delec SF6: S:1,F:6. -/
def SF6 : Snov | .S => 1 | .F => 6 | _ => 0
/-- Delec Zn: Zn:1. -/
def Zn : Snov | .Zn => 1 | _ => 0
/-- Delec HCl: H:1,Cl:1. -/
def HCl : Snov | .H => 1 | .Cl => 1 | _ => 0
/-- Delec ZnCl2: Zn:1,Cl:2. -/
def ZnCl2 : Snov | .Zn => 1 | .Cl => 2 | _ => 0
/-- Delec H2: H:2. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Delec O2: O:2. -/
def O2 : Snov | .O => 2 | _ => 0
/-- Delec H2O: H:2,O:1. -/
def H2O : Snov | .H => 2 | .O => 1 | _ => 0
/-- Delec CO2: C:1,O:2. -/
def CO2 : Snov | .C => 1 | .O => 2 | _ => 0
/-- Delec Mg: Mg:1. -/
def Mg : Snov | .Mg => 1 | _ => 0
/-- Delec MgCl2: Mg:1,Cl:2. -/
def MgCl2 : Snov | .Mg => 1 | .Cl => 2 | _ => 0
/-- Delec Abiet: C:20,H:30,O:2. -/
def Abiet : Snov | .C => 20 | .H => 30 | .O => 2 | _ => 0

/-- Število vseh atomov v enem delcu snovi. -/
def vseh (f : Snov) : ℕ := f .H + f .C + f .O + f .F + f .S + f .He + f .Cl + f .Zn + f .Mg + f .Na

/-- Splošna plinska konstanta v kPa·L/(mol·K). -/
noncomputable def R : ℝ := 8.314

/-- Splošna plinska enačba. -/
def Plin (p V n T : ℝ) : Prop := p * V = n * R * T

/-- Prostornina v litrih iz mililitrov. -/
noncomputable def mL (x : ℝ) : ℝ := x / 1000

/-- Absolutna temperatura iz Celzijevih stopinj. -/
noncomputable def kelvin (t : ℝ) : ℝ := t + 273

/-- Konjunkcija številskih enakosti in neenakosti: linearna aritmetika iz predpostavk. -/
local macro "racun" : tactic => `(tactic| (
  repeat' apply And.intro
  all_goals first
    | linarith
    | (norm_num; done)
    | (intro hx; linarith)
    | (norm_num at *; linarith)
    | (rw [abs_le]; constructor <;> linarith)
    | (rw [abs_le]; constructor <;> norm_num at * <;> linarith)))

/-- Ohranitev atomov (Zn, H, Cl) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_zn (a b c d : ℝ) :
    Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)] ↔ a = c ∧ b = 2 * d ∧ b = 2 * c := by
  constructor
  · intro h
    have hZn := h .Zn
    have hH := h .H
    have hCl := h .Cl
    simp [molAtomov, Zn, HCl, ZnCl2, H2] at hZn hH hCl
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, Zn, HCl, ZnCl2, H2] <;> linarith

/-- Ohranitev atomov (Mg, H, Cl) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_mg (a b c d : ℝ) :
    Ohranitev [(a, Mg), (b, HCl)] [(c, MgCl2), (d, H2)] ↔ a = c ∧ b = 2 * d ∧ b = 2 * c := by
  constructor
  · intro h
    have hMg := h .Mg
    have hH := h .H
    have hCl := h .Cl
    simp [molAtomov, Mg, HCl, MgCl2, H2] at hMg hH hCl
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, Mg, HCl, MgCl2, H2] <;> linarith

/-- Ohranitev atomov (H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_voda (a b c : ℝ) :
    Ohranitev [(a, H2), (b, O2)] [(c, H2O)] ↔ 2 * a = 2 * c ∧ 2 * b = c := by
  constructor
  · intro h
    have hH := h .H
    have hO := h .O
    simp [molAtomov, H2, O2, H2O] at hH hO
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, H2, O2, H2O] <;> linarith

/-- Ohranitev atomov (C, H, O) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_abiet (a b c d : ℝ) :
    Ohranitev [(a, Abiet), (b, O2)] [(c, CO2), (d, H2O)] ↔ 20 * a = c ∧ 30 * a = 2 * d ∧ 2 * a + 2 * b = 2 * c + d := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, Abiet, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2, h3⟩ e
    cases e <;> simp [molAtomov, Abiet, O2, CO2, H2O] <;> linarith

/-- Obsegi reakcije `a A + b B → …`, za katere zadoščata zalogi `nA` in `nB`. -/
def mozni (a b nA nB : ℝ) : Set ℝ := {ξ | a * ξ ≤ nA ∧ b * ξ ≤ nB}

/-- Največji možni obseg je manjši od obeh količnikov.
pomozno -/
theorem najvecji (a b nA nB : ℝ) (ha : 0 < a) (hb : 0 < b) : IsGreatest (mozni a b nA nB) (min (nA / a) (nB / b)) := by
  refine ⟨⟨?_, ?_⟩, fun ξ hξ => le_min ?_ ?_⟩
  · have := mul_le_mul_of_nonneg_left (min_le_left (nA / a) (nB / b)) ha.le
    rwa [show a * (nA / a) = nA by field_simp] at this
  · have := mul_le_mul_of_nonneg_left (min_le_right (nA / a) (nB / b)) hb.le
    rwa [show b * (nB / b) = nB by field_simp] at this
  · rw [le_div_iff₀ ha]; linarith [hξ.1]
  · rw [le_div_iff₀ hb]; linarith [hξ.2]

/-- Reaktant B z manjšim količnikom se porabi do konca, A ostane.
pomozno -/
theorem omejB (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hξ : IsGreatest (mozni a b nA nB) ξ) (h : nB / b < nA / a) :
    ξ = nB / b ∧ nB - b * ξ = 0 ∧ 0 < nA - a * ξ := by
  have h0 := hξ.unique (najvecji a b nA nB ha hb)
  rw [min_eq_right h.le] at h0
  have h1 : b * (nB / b) = nB := by field_simp
  have h2 : a * (nB / b) < nA := by
    have := mul_lt_mul_of_pos_left h ha
    rwa [show a * (nA / a) = nA by field_simp] at this
  rw [h0]; exact ⟨rfl, by linarith, by linarith⟩

/-- pomozno -/
theorem Rpoz : 0 < R := by norm_num [R]

/-! ## Razlaga -/

/-- Množina iz mase: `m = n · M` natanko tedaj, ko je `n = m / M`.
trditev: KEM-SS-4/kemijsko-racunanje#mnozina
besedilo: »$$n = \frac{m}{M}$$« -/
theorem mnozina (n m M : ℝ) (hM : 0 < M) : m = n * M ↔ n = m / M := by rw [eq_div_iff hM.ne', eq_comm]

example := mnozina 2 4 2 (by norm_num)

/-- 80 g bakra in 20 g kositra v 100 g brona.
trditev: KEM-SS-4/kemijsko-racunanje#bron-mnozini
besedilo: »$n(\mathrm{Cu}) = \dfrac{80\,\mathrm{g}}{63{,}55\,\mathrm{g/mol}} \approx 1{,}26\,\mathrm{mol}$, $n(\mathrm{Sn}) = \dfrac{20\,\mathrm{g}}{118{,}71\,\mathrm{g/mol}} \approx 0{,}168\,\mathrm{mol}$.« -/
theorem bron_mnozini (nCu nSn : ℝ) (h1 : 80 = nCu * 63.55) (h2 : 20 = nSn * 118.71) :
    nCu = 80 / 63.55 ∧ |nCu - 1.26| ≤ 0.005 ∧ nSn = 20 / 118.71 ∧ |nSn - 0.168| ≤ 0.0005 := by racun

example := bron_mnozini (80 / 63.55) (20 / 118.71) (by norm_num) (by norm_num)

/-- Delež kositrovih atomov v bronu z 20 % mase kositra je okoli 12 % (manj kot 20 %), en na osem do devet; atom kositra je
skoraj dvakrat težji.
trditev: KEM-SS-4/kemijsko-racunanje#bron-delez
besedilo: »Kositrovih atomov je torej le približno $12\,\%$, en na vsakih osem do devet atomov. Atom kositra je skoraj dvakrat težji od bakrovega, zato $20\,\%$ mase pomeni manj kot $20\,\%$ delcev.« -/
theorem bron_delez (nCu nSn : ℝ) (h1 : 80 = nCu * 63.55) (h2 : 20 = nSn * 118.71) :
    |nSn / (nCu + nSn) - 0.12| ≤ 0.005 ∧ 8 < (nCu + nSn) / nSn ∧ (nCu + nSn) / nSn < 9 ∧
      |118.71 / 63.55 - (1.9 : ℝ)| ≤ 0.05 ∧ nSn / (nCu + nSn) < 0.20 := by
  obtain rfl : nCu = 80 / 63.55 := by linarith
  obtain rfl : nSn = 20 / 118.71 := by linarith
  racun

example := bron_delez (80 / 63.55) (20 / 118.71) (by norm_num) (by norm_num)

/-- Zlitina z 20 % mase aluminija: 0,741 mol, okoli 37 % atomov; splošno je pri isti masi lažjih atomov več.
trditev: KEM-SS-4/kemijsko-racunanje#aluminij
besedilo: »Aluminijev atom je lažji od bakrovega, zato je v $20\,\mathrm{g}$ aluminija $0{,}741\,\mathrm{mol}$ atomov, kar je približno $37\,\%$ vseh atomov zlitine. Lažji ko je atom, več ga je v istih gramih.« -/
theorem aluminij (nCu nAl : ℝ) (h1 : 80 = nCu * 63.55) (h2 : 20 = nAl * 26.98) :
    (26.98 : ℝ) < 63.55 ∧ |nAl - 0.741| ≤ 0.0005 ∧ |nAl / (nCu + nAl) - 0.37| ≤ 0.005 ∧ 0.20 < nAl / (nCu + nAl) ∧
      ∀ m M₁ M₂ : ℝ, 0 < m → 0 < M₁ → M₁ < M₂ → m / M₂ < m / M₁ := by
  obtain rfl : nCu = 80 / 63.55 := by linarith
  obtain rfl : nAl = 20 / 26.98 := by linarith
  refine ⟨by norm_num, by racun, by racun, by norm_num, fun m M₁ M₂ hm h1 h2 => div_lt_div_of_pos_left hm h1 h2⟩

example := (aluminij (80 / 63.55) (20 / 26.98) (by norm_num) (by norm_num)).2.2.2.2 1 1 2 (by norm_num) (by norm_num) (by norm_num)

/-- Enota: 1 kPa · 1 L = 1000 Pa · 0,001 m³ = 1 J, zato je produkt tlaka in prostornine v kPa in L številsko isti kot v Pa in m³.
trditev: KEM-SS-4/kemijsko-racunanje#enota-kpa-l
besedilo: »Ker je $1\,\mathrm{J} = 1\,\mathrm{kPa \cdot L}$, lahko tlak pišeš v kPa in prostornino v litrih.« -/
theorem enota_kpa_l (p V : ℝ) : (1000 : ℝ) * (1 / 1000) = 1 ∧ (p * 1000) * (V * (1 / 1000)) = p * V := by
  constructor <;> ring

/-- Pri enakih `p`, `V`, `T` imata plina enako množino; masi sta v razmerju molskih mas (146,06 : 4,003, okoli 36-krat).
trditev: KEM-SS-4/kemijsko-racunanje#enaka-mnozina
besedilo: »Pri enakih $p$, $V$ in $T$ je $n$ enak za vsak plin. Zato imata balona iz uvoda enako molekul, masa pa se razlikuje toliko kot molski masi: $146{,}06$ proti $4{,}003\,\mathrm{g/mol}$.« -/
theorem enaka_mnozina (p V T n₁ n₂ M₁ M₂ : ℝ) (hT : 0 < T) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) :
    n₁ = n₂ ∧ (n₁ * M₁) * M₂ = (n₂ * M₂) * M₁ ∧ |146.06 / 4.003 - (36 : ℝ)| ≤ 0.5 := by
  have h : n₁ = n₂ := by
    have h3 : n₁ * (R * T) = n₂ * (R * T) := by unfold Plin at h1 h2; linarith
    exact mul_right_cancel₀ (mul_pos Rpoz hT).ne' h3
  refine ⟨h, by rw [h]; ring, by racun⟩

example := enaka_mnozina R 2 2 1 1 4 146 (by norm_num) (by unfold Plin; ring) (by unfold Plin; ring)

/-- Molekula SF₆ ima 1 + 6 = 7 atomov, helij enega; pri enakem številu molekul `N` je atomov sedemkrat več.
trditev: KEM-SS-4/kemijsko-racunanje#sedemkrat-vec-atomov
besedilo: »V balonu z $\mathrm{SF_6}$, sedemkrat več. Helij je enoatomen, vsaka molekula $\mathrm{SF_6}$ pa ima en atom žvepla in šest atomov fluora.« -/
theorem sedemkrat (N : ℕ) : vseh He = 1 ∧ SF6 .S = 1 ∧ SF6 .F = 6 ∧ N * vseh SF6 = 7 * (N * vseh He) := by
  refine ⟨rfl, rfl, rfl, ?_⟩
  rw [show vseh SF6 = 7 from rfl, show vseh He = 1 from rfl]; ring

/-- Vrstica preglednice: množina iz mase.
trditev: KEM-SS-4/kemijsko-racunanje#tabela-masa
besedilo: »maso snovi | $n = \dfrac{m}{M}$« -/
theorem tabela_masa (n m M : ℝ) (hM : 0 < M) (h : m = n * M) : n = m / M := (mnozina n m M hM).1 h

example := tabela_masa 2 4 2 (by norm_num) (by norm_num)

/-- Množina plina iz plinske enačbe.
trditev: KEM-SS-4/kemijsko-racunanje#tabela-plin
besedilo: »plin | $n = \dfrac{pV}{RT}$« -/
theorem tabela_plin (p V n T : ℝ) (hT : 0 < T) : Plin p V n T ↔ n = p * V / (R * T) := by
  rw [eq_div_iff (mul_pos Rpoz hT).ne', Plin, eq_comm, mul_assoc]

example := tabela_plin 100 2 0.08 298 (by norm_num)

/-- Množina topljenca iz koncentracije `c = n / V`.
trditev: KEM-SS-4/kemijsko-racunanje#tabela-raztopina
besedilo: »raztopino | $n = c \cdot V$« -/
theorem tabela_raztopina (n c V : ℝ) (hV : 0 < V) : c = n / V ↔ n = c * V := by rw [eq_div_iff hV.ne', eq_comm]

example := tabela_raztopina 1 0.5 2 (by norm_num)

/-- Množina iz števila delcev (`N = n · N_A`, N_A = 6,022 · 10²³).
trditev: KEM-SS-4/kemijsko-racunanje#tabela-delci
besedilo: »število delcev | $n = \dfrac{N}{N_\mathrm{A}}$ | $N_\mathrm{A} = 6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}}$« -/
theorem tabela_delci (n N : ℝ) : N = n * (6.022 * 10 ^ 23) ↔ n = N / (6.022 * 10 ^ 23) := by
  rw [eq_div_iff (by norm_num), eq_comm]

/-- 3,27 g cinka (0,0500 mol) porabi 0,100 mol HCl, to je 3,65 g in ne 6,54 g.
trditev: KEM-SS-4/kemijsko-racunanje#koeficienti-niso-grami
besedilo: »Pri reakciji $\mathrm{Zn} + 2\,\mathrm{HCl} \rightarrow \mathrm{ZnCl_2} + \mathrm{H_2}$ za $3{,}27\,\mathrm{g}$ cinka **ne** potrebuješ dvakrat več gramov kisline, $6{,}54\,\mathrm{g}$. Koeficienti povedo razmerje množin. Cinka je $\dfrac{3{,}27}{65{,}38} \approx 0{,}0500\,\mathrm{mol}$, ta porabi $0{,}100\,\mathrm{mol}$ $\mathrm{HCl}$ ($M = 36{,}46\,\mathrm{g/mol}$), kar je $3{,}65\,\mathrm{g}$« -/
theorem koeficienti_niso_grami (a b c d : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (hm : 3.27 = a * 65.38) :
    a = 3.27 / 65.38 ∧ |a - 0.0500| ≤ 0.00005 ∧ |b - 0.100| ≤ 0.0005 ∧ |b * 36.46 - 3.65| ≤ 0.005 ∧
      (6.54 : ℝ) = 2 * 3.27 ∧ b * 36.46 ≠ 6.54 := by
  obtain ⟨h1, h2, h3⟩ := (oh_zn a b c d).1 h
  racun

example := koeficienti_niso_grami (3.27 / 65.38) (2 * (3.27 / 65.38)) (3.27 / 65.38) (3.27 / 65.38)
  ((oh_zn _ _ _ _).2 (by norm_num)) (by norm_num)

/-- Omejitveni je reaktant z manjšim količnikom množine in koeficienta. Manjša množina ne odloča (0,080 mol HCl in 0,050 mol Zn:
omejitvena je kislina), manjša masa tudi ne (4 g H₂ in 16 g O₂ pri 2 : 1: omejitven je kisik z 0,5 mol).
trditev: KEM-SS-4/kemijsko-racunanje#kateri-je-omejitveni
besedilo: »Produkt računaš samo iz omejitvenega. Kateri je to, ne pove manjša masa in ne manjše število molov, ampak primerjava z razmerjem koeficientov.« -/
theorem kateri_je_omejitveni (a b nA nB ξ : ℝ) (ha : 0 < a) (hb : 0 < b) (hξ : IsGreatest (mozni a b nA nB) ξ)
    (h : nB / b < nA / a) : (ξ = nB / b ∧ nB - b * ξ = 0 ∧ 0 < nA - a * ξ) ∧
      ((0.050 : ℝ) < 0.080 ∧ (0.080 : ℝ) / 2 < 0.050 / 1) ∧ ((4 : ℝ) < 16 ∧ (16 : ℝ) / 32.00 / 1 < 4 / 2.016 / 2) :=
  ⟨omejB a b nA nB ξ ha hb hξ h, by norm_num, by norm_num⟩

example := kateri_je_omejitveni 1 2 0.05 0.08 0.04 (by norm_num) (by norm_num)
  (by have := najvecji 1 2 0.05 0.08 (by norm_num) (by norm_num); norm_num at this ⊢; exact this) (by norm_num)

/-! ## Primer 1 -/

/-- Masa topljenca iz koncentracije in prostornine.
trditev: KEM-SS-4/kemijsko-racunanje#p1-obrazec
besedilo: »$n = c \cdot V$, nato $m = n \cdot M$« -/
theorem p1_obrazec (n m c V M : ℝ) (hV : 0 < V) (hM : 0 < M) (hc : c = n / V) (hn : n = m / M) :
    n = c * V ∧ m = n * M ∧ m = c * V * M := by
  have h1 := (tabela_raztopina n c V hV).1 hc
  have h2 := (mnozina n m M hM).2 hn
  exact ⟨h1, h2, by rw [← h1, h2]⟩

example := p1_obrazec 1 2 0.5 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p1-litri
besedilo: »$500\,\mathrm{mL} = 0{,}500\,\mathrm{L}$« -/
theorem p1_litri : mL 500 = 0.500 := by norm_num [mL]

/-- Množina kisline v 500 mL raztopine s koncentracijo 0,200 mol/L.
trditev: KEM-SS-4/kemijsko-racunanje#p1-mnozina
besedilo: »Množina kisline: $n = 0{,}200 \cdot 0{,}500 = 0{,}100\,\mathrm{mol}$.« -/
theorem p1_mnozina (n : ℝ) (h : 0.200 = n / mL 500) : n = 0.200 * 0.500 ∧ n = 0.100 := by
  have := (tabela_raztopina n 0.200 (mL 500) (by norm_num [mL])).1 h
  rw [p1_litri] at this; racun

example := p1_mnozina 0.1 (by norm_num [mL])

/-- Masa citronske kisline (natančno 19,212 g).
trditev: KEM-SS-4/kemijsko-racunanje#p1-masa
besedilo: »Masa: $m = 0{,}100 \cdot 192{,}12 \approx 19{,}2\,\mathrm{g}$.« -/
theorem p1_masa (n m : ℝ) (h : 0.200 = n / mL 500) (hm : m = n * 192.12) : m = 0.100 * 192.12 ∧ |m - 19.2| ≤ 0.05 := by
  have := (p1_mnozina n h).2
  rw [this] at hm; racun

example := p1_masa 0.1 19.212 (by norm_num [mL]) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p1-odgovor
besedilo: »natehtati mora $19{,}2\,\mathrm{g}$ citronske kisline in jo raztopiti v vodi do $500\,\mathrm{mL}$« -/
theorem p1_odgovor (n m : ℝ) (h : 0.200 = n / mL 500) (hm : m = n * 192.12) : |m - 19.2| ≤ 0.05 := (p1_masa n m h hm).2

example := p1_odgovor 0.1 19.212 (by norm_num [mL]) (by norm_num)

/-! ## Primer 2 -/

/-- Masa plina iz plinske enačbe.
trditev: KEM-SS-4/kemijsko-racunanje#p2-obrazec
besedilo: »$n = \dfrac{p \cdot V}{R \cdot T}$, nato $m = n \cdot M$« -/
theorem p2_obrazec (p V n T m M : ℝ) (hT : 0 < T) (hM : 0 < M) (h : Plin p V n T) (hn : n = m / M) :
    n = p * V / (R * T) ∧ m = n * M := ⟨(tabela_plin p V n T hT).1 h, (mnozina n m M hM).2 hn⟩

example := p2_obrazec R 2 1 2 4 4 (by norm_num) (by norm_num) (by unfold Plin; ring) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p2-kelvini
besedilo: »$T = 20 + 273 = 293\,\mathrm{K}$« -/
theorem p2_kelvini : kelvin 20 = 20 + 273 ∧ kelvin 20 = 293 := by norm_num [kelvin]

/-- trditev: KEM-SS-4/kemijsko-racunanje#p2-ista-mnozina
besedilo: »Množina je za oba plina ista, saj so $p$, $V$ in $T$ enaki« -/
theorem p2_ista_mnozina (p V T n₁ n₂ : ℝ) (hT : 0 < T) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) : n₁ = n₂ :=
  (enaka_mnozina p V T n₁ n₂ 1 1 hT h1 h2).1

example := p2_ista_mnozina R 2 2 1 1 (by norm_num) (by unfold Plin; ring) (by unfold Plin; ring)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p2-mnozina
besedilo: »$$n = \frac{101{,}3 \cdot 5{,}00}{8{,}314 \cdot 293} \approx 0{,}208\,\mathrm{mol}$$« -/
theorem p2_mnozina (n : ℝ) (h : Plin 101.3 5.00 n (kelvin 20)) : n = 101.3 * 5.00 / (8.314 * 293) ∧ |n - 0.208| ≤ 0.0005 := by
  norm_num [Plin, R, kelvin] at h
  racun

example := p2_mnozina (101.3 * 5.00 / (8.314 * 293)) (by norm_num [Plin, R, kelvin])

/-- Račun z zaokroženo množino 0,208 mol.
trditev: KEM-SS-4/kemijsko-racunanje#p2-helij
besedilo: »Masa helija: $m = 0{,}208 \cdot 4{,}003 \approx 0{,}833\,\mathrm{g}$.« -/
theorem p2_helij (n m : ℝ) (hn : n = 0.208) (h : m = n * 4.003) : m = 0.208 * 4.003 ∧ |m - 0.833| ≤ 0.0005 := by
  subst hn; racun

example := p2_helij 0.208 (0.208 * 4.003) rfl rfl

/-- Masa SF₆; 30,4 g da zaokrožena in nezaokrožena množina.
trditev: KEM-SS-4/kemijsko-racunanje#p2-sf6
besedilo: »Masa $\mathrm{SF_6}$: $m = 0{,}208 \cdot 146{,}1 \approx 30{,}4\,\mathrm{g}$.« -/
theorem p2_sf6 (n : ℝ) (h : Plin 101.3 5.00 n (kelvin 20)) : |0.208 * 146.1 - (30.4 : ℝ)| ≤ 0.05 ∧ |n * 146.1 - 30.4| ≤ 0.05 := by
  have := (p2_mnozina n h).1
  subst this; racun

example := p2_sf6 (101.3 * 5.00 / (8.314 * 293)) (by norm_num [Plin, R, kelvin])

/-- Enaka množina, masi v razmerju molskih mas, okoli 36 : 1.
trditev: KEM-SS-4/kemijsko-racunanje#p2-odgovor
besedilo: »Molekul je v obeh enako, mase pa sta v razmerju molskih mas, približno $36 : 1$« -/
theorem p2_odgovor (p V T n₁ n₂ : ℝ) (hT : 0 < T) (hn : 0 < n₁) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) :
    n₁ = n₂ ∧ (n₂ * 146.1) / (n₁ * 4.003) = 146.1 / 4.003 ∧ |146.1 / 4.003 - (36 : ℝ)| ≤ 0.5 := by
  have h := p2_ista_mnozina p V T n₁ n₂ hT h1 h2
  exact ⟨h, by rw [← h, mul_div_mul_left _ _ hn.ne'], by racun⟩

example := p2_odgovor R 2 2 1 1 (by norm_num) (by norm_num) (by unfold Plin; ring) (by unfold Plin; ring)

/-! ## Primer 3 -/

/-- Obrazci Primera 3: razmerje porabljenih množin 1 : 2 sledi iz ohranitve atomov.
trditev: KEM-SS-4/kemijsko-racunanje#p3-obrazec
besedilo: »$n(\mathrm{Zn}) = \dfrac{m}{M}$, $n(\mathrm{HCl}) = c \cdot V$; razmerje $n(\mathrm{Zn}) : n(\mathrm{HCl}) = 1 : 2$; $V(\mathrm{H_2}) = \dfrac{n \cdot R \cdot T}{p}$« -/
theorem p3_obrazec (a b c d m M cHCl V VH T p : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (ha : 0 < a)
    (hM : 0 < M) (hm : m = a * M) (hV : 0 < V) (hc : cHCl = b / V) (hp : 0 < p) (hg : Plin p VH d T) :
    a = m / M ∧ b = cHCl * V ∧ a / b = 1 / 2 ∧ VH = d * R * T / p := by
  obtain ⟨h1, h2, h3⟩ := (oh_zn a b c d).1 h
  refine ⟨(mnozina a m M hM).1 hm, (tabela_raztopina b cHCl V hV).1 hc, ?_, ?_⟩
  · rw [show b = 2 * a by linarith]; field_simp
  · rw [eq_div_iff hp.ne']; unfold Plin at hg; linarith

example := p3_obrazec 1 2 1 1 65 65 2 1 (R * 2) 2 1 ((oh_zn _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by unfold Plin; ring)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p3-cink
besedilo: »Množina cinka: $n(\mathrm{Zn}) = \dfrac{3{,}27}{65{,}38} \approx 0{,}0500\,\mathrm{mol}$.« -/
theorem p3_cink (n : ℝ) (h : 3.27 = n * 65.38) : n = 3.27 / 65.38 ∧ |n - 0.0500| ≤ 0.00005 := by racun

example := p3_cink (3.27 / 65.38) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p3-kislina
besedilo: »Množina kisline: $n(\mathrm{HCl}) = 2{,}0 \cdot 0{,}040 = 0{,}080\,\mathrm{mol}$.« -/
theorem p3_kislina (n : ℝ) (h : 2.0 = n / mL 40) : n = 2.0 * 0.040 ∧ n = 0.080 := by
  have := (tabela_raztopina n 2.0 (mL 40) (by norm_num [mL])).1 h
  norm_num [mL] at this; racun

example := p3_kislina 0.08 (by norm_num [mL])

/-- Potrebna in dejanska množina kisline; kislina je omejitvena, čeprav je njena množina večja.
trditev: KEM-SS-4/kemijsko-racunanje#p3-omejitveni
besedilo: »Za ves cink bi potrebovali dvakrat več kisline: $2 \cdot 0{,}0500 = 0{,}100\,\mathrm{mol}$. Imamo le $0{,}080\,\mathrm{mol}$, zato se kislina porabi prva in je omejitveni reaktant, čeprav je molov kisline več kot molov cinka.« -/
theorem p3_omejitveni (nZn ξ : ℝ) (h : 3.27 = nZn * 65.38) (hξ : IsGreatest (mozni 1 2 nZn 0.080) ξ) :
    |2 * nZn - 0.100| ≤ 0.0005 ∧ 0.080 < 2 * nZn ∧ 0.080 - 2 * ξ = 0 ∧ 0 < nZn - 1 * ξ ∧ nZn < 0.080 := by
  obtain rfl : nZn = 3.27 / 65.38 := by linarith
  have k := omejB 1 2 _ _ ξ (by norm_num) (by norm_num) hξ (by norm_num)
  refine ⟨by racun, by norm_num, k.2.1, k.2.2, by norm_num⟩

/-- pomozno -/
theorem obseg3 : IsGreatest (mozni 1 2 (3.27 / 65.38) 0.080) 0.040 := by
  have := najvecji 1 2 (3.27 / 65.38) 0.080 (by norm_num) (by norm_num)
  rw [min_eq_right (by norm_num)] at this; norm_num at this ⊢; exact this

example := p3_omejitveni (3.27 / 65.38) 0.040 (by norm_num) obseg3

/-- Množina vodika iz porabljene kisline.
trditev: KEM-SS-4/kemijsko-racunanje#p3-vodik
besedilo: »Iz omejitvenega reaktanta: na $2$ mola $\mathrm{HCl}$ nastane $1$ mol vodika, torej $n(\mathrm{H_2}) = \dfrac{0{,}080}{2} = 0{,}040\,\mathrm{mol}$.« -/
theorem p3_vodik (a b c d : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (hb : b = 0.080) :
    b = 2 * d ∧ d = 0.080 / 2 ∧ d = 0.040 := by
  obtain ⟨h1, h2, h3⟩ := (oh_zn a b c d).1 h
  subst hb; racun

example := p3_vodik 0.04 0.08 0.04 0.04 ((oh_zn _ _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p3-prostornina
besedilo: »$$V = \frac{0{,}040 \cdot 8{,}314 \cdot 298}{101{,}3} \approx 0{,}978\,\mathrm{L}$$« -/
theorem p3_prostornina (V : ℝ) (h : Plin 101.3 V 0.040 (kelvin 25)) :
    V = 0.040 * 8.314 * 298 / 101.3 ∧ |V - 0.978| ≤ 0.0005 := by
  norm_num [Plin, R, kelvin] at h
  racun

example := p3_prostornina (0.040 * 8.314 * 298 / 101.3) (by norm_num [Plin, R, kelvin])

/-- trditev: KEM-SS-4/kemijsko-racunanje#p3-odgovor
besedilo: »nastane približno $0{,}98\,\mathrm{L}$ vodika; del cinka ostane neraztopljen.« -/
theorem p3_odgovor (V nZn ξ : ℝ) (h : Plin 101.3 V ξ (kelvin 25)) (hz : 3.27 = nZn * 65.38)
    (hξ : IsGreatest (mozni 1 2 nZn 0.080) ξ) : |V - 0.98| ≤ 0.005 ∧ 0 < nZn - ξ := by
  have k := p3_omejitveni nZn ξ hz hξ
  obtain rfl : ξ = 0.040 := by linarith [k.2.2.1]
  have := (p3_prostornina V h).1
  exact ⟨by subst this; racun, by linarith [k.2.2.2.1]⟩

example := p3_odgovor (0.040 * 8.314 * 298 / 101.3) (3.27 / 65.38) 0.040 (by norm_num [Plin, R, kelvin]) (by norm_num) obseg3

/-! ## Primer 4 -/

/-- Vsak atom C da eno molekulo CO₂ (popolno gorenje, ohranitev atomov).
trditev: KEM-SS-4/kemijsko-racunanje#p4-obrazec
besedilo: »$n = \dfrac{m}{M}$; vsak atom C da eno molekulo $\mathrm{CO_2}$; $m = n \cdot M$« -/
theorem p4_obrazec (a b c d m M mC MC : ℝ) (h : Ohranitev [(a, Abiet), (b, O2)] [(c, CO2), (d, H2O)]) (hM : 0 < M) (hMC : 0 < MC)
    (hm : m = a * M) (hc : c = mC / MC) : a = m / M ∧ c = Abiet .C * a ∧ mC = c * MC := by
  obtain ⟨h1, h2, h3⟩ := (oh_abiet a b c d).1 h
  exact ⟨(mnozina a m M hM).1 hm, by simp [Abiet]; linarith, (mnozina c mC MC hMC).2 hc⟩

example := p4_obrazec 1 26.5 20 15 302 302 880 44 ((oh_abiet _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p4-mnozina
besedilo: »Množina kisline: $n = \dfrac{0{,}605}{302{,}4} \approx 0{,}00200\,\mathrm{mol}$.« -/
theorem p4_mnozina (n : ℝ) (h : 0.605 = n * 302.4) : n = 0.605 / 302.4 ∧ |n - 0.00200| ≤ 0.000005 := by racun

example := p4_mnozina (0.605 / 302.4) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#p4-dvajset
besedilo: »Molekula ima $20$ atomov ogljika, zato je $n(\mathrm{CO_2}) = 20 \cdot n$.« -/
theorem p4_dvajset (a b c d : ℝ) (h : Ohranitev [(a, Abiet), (b, O2)] [(c, CO2), (d, H2O)]) : Abiet .C = 20 ∧ c = 20 * a :=
  ⟨rfl, ((oh_abiet a b c d).1 h).1.symm⟩

example := p4_dvajset 1 26.5 20 15 ((oh_abiet _ _ _ _).2 (by norm_num))

/-- Masa CO₂ iz 0,605 g kisline, skoraj trikrat večja od mase kisline.
trditev: KEM-SS-4/kemijsko-racunanje#p4-odgovor
besedilo: »$n(\mathrm{CO_2}) = 20 \cdot 0{,}00200\,\mathrm{mol} = 0{,}0400\,\mathrm{mol}$, $m = 0{,}0400\,\mathrm{mol} \cdot 44{,}01\,\mathrm{g/mol} \approx 1{,}76\,\mathrm{g}$. Nastane skoraj trikrat več mase, kot je zgorelo kisline« -/
theorem p4_odgovor (a b c d : ℝ) (h : Ohranitev [(a, Abiet), (b, O2)] [(c, CO2), (d, H2O)]) (hm : 0.605 = a * 302.4) :
    (20 : ℝ) * 0.00200 = 0.0400 ∧ |c - 0.0400| ≤ 0.00005 ∧ |0.0400 * 44.01 - (1.76 : ℝ)| ≤ 0.005 ∧ |c * 44.01 - 1.76| ≤ 0.005 ∧
      2.9 * 0.605 < c * 44.01 ∧ c * 44.01 < 3 * 0.605 := by
  obtain ⟨h1, h2, h3⟩ := (oh_abiet a b c d).1 h
  have hc : c = 20 * (0.605 / 302.4) := by linarith
  subst hc; racun

example := p4_odgovor (0.605 / 302.4) (26.5 * (0.605 / 302.4)) (20 * (0.605 / 302.4)) (15 * (0.605 / 302.4))
  ((oh_abiet _ _ _ _).2 (by norm_num)) (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pri isti masi je težjih atomov manj; delež delcev se izračuna iz množin.
trditev: KEM-SS-4/kemijsko-racunanje#tezji-so-redkejsi
besedilo: »Težji atomi so pri isti masi redkejši. Za delež delcev najprej izračunaj množine.« -/
theorem tezji_so_redkejsi (m m' M₁ M₂ : ℝ) (hm : 0 < m) (hm' : 0 < m') (h1 : 0 < M₁) (h : M₁ < M₂) :
    m / M₂ < m / M₁ ∧ m / M₂ / (m / M₂ + m' / M₁) < m / (m + m') := by
  have h2 := h1.trans h
  refine ⟨div_lt_div_of_pos_left hm h1 h, ?_⟩
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  have : m / M₂ * m' < m * (m' / M₁) := by
    have := div_lt_div_of_pos_left (mul_pos hm hm') h1 h
    calc m / M₂ * m' = m * m' / M₂ := by ring
      _ < m * m' / M₁ := this
      _ = m * (m' / M₁) := by ring
  nlinarith

example := tezji_so_redkejsi 20 80 63.55 118.71 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Napačna množina `n'` s temperaturo 20 namesto 293 je 293/20-krat (skoraj 15-krat) prevelika.
trditev: KEM-SS-4/kemijsko-racunanje#celzije
besedilo: »Kdor vstavi $20$ namesto $293\,\mathrm{K}$, dobi skoraj $15$-krat preveliko množino. Temperatura je v enačbi absolutna: $T = t + 273$« -/
theorem celzije (p V n n' : ℝ) (hn : 0 < n) (h : Plin p V n (kelvin 20)) (h' : Plin p V n' 20) :
    kelvin 20 = 293 ∧ n' / n = 293 / 20 ∧ (293 : ℝ) / 20 < 15 ∧ |293 / 20 - (15 : ℝ)| ≤ 0.5 := by
  have hk := p2_kelvini.2
  refine ⟨hk, ?_, by norm_num, by racun⟩
  rw [hk] at h
  rw [div_eq_div_iff hn.ne' (by norm_num)]
  have : (n' * 20) * R = (293 * n) * R := by unfold Plin at h h'; linarith
  exact mul_right_cancel₀ Rpoz.ne' this

example := celzije (20 * R) 293 20 293 (by norm_num) (by norm_num [Plin, kelvin, R]) (by norm_num [Plin, R])

/-- V Primeru 3 je množina kisline večja od množine cinka, količnik s koeficientom pa manjši, zato se kislina porabi prva.
trditev: KEM-SS-4/kemijsko-racunanje#manj-molov
besedilo: »V Primeru 3 je molov kisline več kot molov cinka, pa se vseeno porabi prva. Primerjaj množine, deljene s koeficienti, ne golih množin ali mas.« -/
theorem manj_molov (nZn ξ : ℝ) (h : 3.27 = nZn * 65.38) (hξ : IsGreatest (mozni 1 2 nZn 0.080) ξ) :
    nZn < 0.080 ∧ (0.080 : ℝ) / 2 < nZn / 1 ∧ 0.080 - 2 * ξ = 0 ∧ 0 < nZn - 1 * ξ := by
  have k := p3_omejitveni nZn ξ h hξ
  exact ⟨k.2.2.2.2, by linarith [k.2.1], k.2.2.1, k.2.2.2.1⟩

example := manj_molov (3.27 / 65.38) 0.040 (by norm_num) obseg3

/-- Prostornina v mL namesto v L da 1000-krat premajhno koncentracijo.
trditev: KEM-SS-4/kemijsko-racunanje#mililitri
besedilo: »Prostornina mora biti v litrih, sicer je koncentracija $1000$-krat premajhna.« -/
theorem mililitri (n x : ℝ) (hx : 0 < x) : n / mL x = 1000 * (n / x) := by unfold mL; field_simp

example := mililitri 0.1 250 (by norm_num)

/-- Vse štiri pretvorbe v množino.
trditev: KEM-SS-4/kemijsko-racunanje#povzetek-pretvorbe
besedilo: »$n = \dfrac{m}{M}$, $n = c \cdot V$, $n = \dfrac{pV}{RT}$, $n = \dfrac{N}{N_\mathrm{A}}$« -/
theorem povzetek_pretvorbe (n m M c Vr p V T N NA : ℝ) (hM : 0 < M) (hr : 0 < Vr) (hT : 0 < T) (hA : 0 < NA) :
    (m = n * M ↔ n = m / M) ∧ (c = n / Vr ↔ n = c * Vr) ∧ (Plin p V n T ↔ n = p * V / (R * T)) ∧ (N = n * NA ↔ n = N / NA) :=
  ⟨mnozina n m M hM, tabela_raztopina n c Vr hr, tabela_plin p V n T hT, mnozina n N NA hA⟩

example := povzetek_pretvorbe 1 2 2 1 1 1 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#povzetek-plini
besedilo: »Pri enakih $p$, $V$ in $T$ vsebujejo vsi plini enako molekul, ne glede na maso.« -/
theorem povzetek_plini (p V T n₁ n₂ NA : ℝ) (hT : 0 < T) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) : n₁ * NA = n₂ * NA := by
  rw [p2_ista_mnozina p V T n₁ n₂ hT h1 h2]

example := povzetek_plini R 2 2 1 1 6 (by norm_num) (by unfold Plin; ring) (by unfold Plin; ring)

/-- Delež delcev je enak masnemu deležu samo pri enakih molskih masah.
trditev: KEM-SS-4/kemijsko-racunanje#povzetek-delez
besedilo: »Masni delež ni delež delcev« -/
theorem povzetek_delez (n₁ n₂ M₁ M₂ : ℝ) (h1 : 0 < n₁) (h2 : 0 < n₂) (hM₁ : 0 < M₁) (hM₂ : 0 < M₂) :
    n₁ * M₁ / (n₁ * M₁ + n₂ * M₂) = n₁ / (n₁ + n₂) ↔ M₁ = M₂ := by
  rw [div_eq_div_iff (by positivity) (by positivity)]
  constructor
  · intro h
    have h3 : (n₁ * n₂) * M₁ = (n₁ * n₂) * M₂ := by linarith
    exact mul_left_cancel₀ (by positivity) h3
  · rintro rfl; ring

example := povzetek_delez 1 1 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#bobnar
besedilo: »Bobnar ima v žepu $3{,}27\,\mathrm{g}$ cinka. V banki dobi $0{,}0500\,\mathrm{mol}$. Recept reakcije je kot menjalni tečaj med izvajalci: en cink zahteva dve kislini in vrne en vodik.« -/
theorem bobnar (a b c d : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (hm : 3.27 = a * 65.38) :
    |a - 0.0500| ≤ 0.00005 ∧ b = 2 * a ∧ d = 1 * a := by
  obtain ⟨h1, h2, h3⟩ := (oh_zn a b c d).1 h
  racun

example := bobnar (3.27 / 65.38) (2 * (3.27 / 65.38)) (3.27 / 65.38) (3.27 / 65.38)
  ((oh_zn _ _ _ _).2 (by norm_num)) (by norm_num)

/-! ## Magnezij v kislini -/

/-- trditev: KEM-SS-4/kemijsko-racunanje#mg-mnozini
besedilo: »$n(\mathrm{Mg}) = \dfrac{1{,}2}{24{,}31} \approx 0{,}0494\,\mathrm{mol}$; $n(\mathrm{HCl}) = 1{,}0 \cdot 0{,}050 = 0{,}050\,\mathrm{mol}$.« -/
theorem mg_mnozini (nMg nHCl : ℝ) (h1 : 1.2 = nMg * 24.31) (h2 : 1.0 = nHCl / mL 50) :
    nMg = 1.2 / 24.31 ∧ |nMg - 0.0494| ≤ 0.00005 ∧ nHCl = 1.0 * 0.050 ∧ nHCl = 0.050 := by
  have := (tabela_raztopina nHCl 1.0 (mL 50) (by norm_num [mL])).1 h2
  norm_num [mL] at this; racun

example := mg_mnozini (1.2 / 24.31) 0.05 (by norm_num) (by norm_num [mL])

/-- pomozno -/
theorem obsegMg : IsGreatest (mozni 1 2 (1.2 / 24.31) 0.050) 0.025 := by
  have := najvecji 1 2 (1.2 / 24.31) 0.050 (by norm_num) (by norm_num)
  rw [min_eq_right (by norm_num)] at this; norm_num at this ⊢; exact this

/-- trditev: KEM-SS-4/kemijsko-racunanje#mg-omejitveni
besedilo: »Za magnezij $\dfrac{0{,}0494}{1} = 0{,}0494$, za kislino $\dfrac{0{,}050}{2} = 0{,}025$. Manjši količnik ima kislina, zato je omejitveni reaktant.« -/
theorem mg_omejitveni (nMg ξ : ℝ) (h : 1.2 = nMg * 24.31) (hξ : IsGreatest (mozni 1 2 nMg 0.050) ξ) :
    |nMg / 1 - 0.0494| ≤ 0.00005 ∧ (0.050 : ℝ) / 2 = 0.025 ∧ (0.050 : ℝ) / 2 < nMg / 1 ∧ 0.050 - 2 * ξ = 0 ∧ 0 < nMg - 1 * ξ := by
  obtain rfl : nMg = 1.2 / 24.31 := by linarith
  have k := omejB 1 2 _ _ ξ (by norm_num) (by norm_num) hξ (by norm_num)
  refine ⟨by racun, by norm_num, by norm_num, k.2.1, k.2.2⟩

example := mg_omejitveni (1.2 / 24.31) 0.025 (by norm_num) obsegMg

/-- trditev: KEM-SS-4/kemijsko-racunanje#mg-vodik
besedilo: »$n(\mathrm{H_2}) = 0{,}025\,\mathrm{mol}$.« -/
theorem mg_vodik (a b c d : ℝ) (h : Ohranitev [(a, Mg), (b, HCl)] [(c, MgCl2), (d, H2)]) (hb : b = 0.050) : d = 0.025 := by
  obtain ⟨h1, h2, h3⟩ := (oh_mg a b c d).1 h
  subst hb; racun

example := mg_vodik 0.025 0.05 0.025 0.025 ((oh_mg _ _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#mg-prostornina
besedilo: »$V = \dfrac{0{,}025 \cdot 8{,}314 \cdot 298}{101{,}3} \approx 0{,}61\,\mathrm{L}$.« -/
theorem mg_prostornina (V : ℝ) (h : Plin 101.3 V 0.025 (kelvin 25)) : V = 0.025 * 8.314 * 298 / 101.3 ∧ |V - 0.61| ≤ 0.005 := by
  norm_num [Plin, R, kelvin] at h
  racun

example := mg_prostornina (0.025 * 8.314 * 298 / 101.3) (by norm_num [Plin, R, kelvin])

/-- Molska prostornina pri 25 °C in 101,3 kPa je okoli 24 L; 0,025 mol je četrtina desetinke, to je dobrih 0,6 L.
trditev: KEM-SS-4/kemijsko-racunanje#mg-smisel
besedilo: »En mol plina pri sobnih pogojih zavzame približno $24\,\mathrm{L}$ (to da $pV = nRT$ za $n = 1\,\mathrm{mol}$); četrtina desetinke mola je dobrih $0{,}6\,\mathrm{L}$.« -/
theorem mg_smisel (Vm V : ℝ) (h : Plin 101.3 Vm 1 (kelvin 25)) (h' : Plin 101.3 V 0.025 (kelvin 25)) :
    |Vm - 24| ≤ 0.5 ∧ (0.025 : ℝ) = 1 / 4 * (1 / 10) ∧ V = 0.025 * Vm ∧ 0.6 < V ∧ V < 0.62 := by
  norm_num [Plin, R, kelvin] at h h'
  racun

example := mg_smisel (8.314 * 298 / 101.3) (0.025 * 8.314 * 298 / 101.3) (by norm_num [Plin, R, kelvin])
  (by norm_num [Plin, R, kelvin])

/-! ## Preveri se -/

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz1-moli
besedilo: »V Primeru 3 je molov kisline več kot molov cinka, a jo zmanjka prej, ker je na en cink potrebna dvakratna množina kisline.« -/
theorem kviz1_moli (nZn ξ : ℝ) (h : 3.27 = nZn * 65.38) (hξ : IsGreatest (mozni 1 2 nZn 0.080) ξ) :
    nZn < 0.080 ∧ 0.080 - 2 * ξ = 0 ∧ 0 < nZn - 1 * ξ ∧
      ∀ a b c d, Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)] → b = 2 * a := by
  have k := manj_molov nZn ξ h hξ
  refine ⟨k.1, k.2.2.1, k.2.2.2, fun a b c d hh => ?_⟩
  obtain ⟨h1, h2, h3⟩ := (oh_zn a b c d).1 hh
  linarith

example := (kviz1_moli (3.27 / 65.38) 0.040 (by norm_num) obseg3).2.2.2 1 2 1 1 ((oh_zn _ _ _ _).2 (by norm_num))

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz2-tezke
besedilo: »Pri isti masi je težkih molekul manj.« -/
theorem kviz2_tezke (m M₁ M₂ : ℝ) (hm : 0 < m) (h1 : 0 < M₁) (h : M₁ < M₂) : m / M₂ < m / M₁ := div_lt_div_of_pos_left hm h1 h

example := kviz2_tezke 10 4 146 (by norm_num) (by norm_num) (by norm_num)

/-- Pri isti masi se množini ujemata le, če sta molski masi enaki; pri enakih `p`, `V`, `T` se vedno.
trditev: KEM-SS-4/kemijsko-racunanje#kviz2-enako
besedilo: »Enako molekul imajo plini pri enaki prostornini, tlaku in temperaturi, ne pri enaki masi.« -/
theorem kviz2_enako (p V T n₁ n₂ m M₁ M₂ : ℝ) (hT : 0 < T) (h1 : Plin p V n₁ T) (h2 : Plin p V n₂ T) (hm : 0 < m)
    (hM₁ : 0 < M₁) (hM₂ : 0 < M₂) (h : M₁ ≠ M₂) : n₁ = n₂ ∧ m / M₁ ≠ m / M₂ := by
  refine ⟨p2_ista_mnozina p V T n₁ n₂ hT h1 h2, fun hh => h ?_⟩
  rw [div_eq_div_iff hM₁.ne' hM₂.ne'] at hh
  exact (mul_left_cancel₀ hm.ne' hh).symm

example := kviz2_enako R 2 2 1 1 10 4 32 (by norm_num) (by unfold Plin; ring) (by unfold Plin; ring) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Po 10 g helija, kisika in SF₆ (M = 4,003; 32,00; 146,06).
trditev: KEM-SS-4/kemijsko-racunanje#kviz2
besedilo: »$n = \dfrac{m}{M}$: pri isti masi ima največ molov snov z najmanjšo molsko maso: $2{,}50\,\mathrm{mol}$ helija, $0{,}313\,\mathrm{mol}$ kisika, $0{,}0685\,\mathrm{mol}$ $\mathrm{SF_6}$.« -/
theorem kviz2 : |10 / 4.003 - (2.50 : ℝ)| ≤ 0.005 ∧ |10 / 32.00 - (0.313 : ℝ)| ≤ 0.0005 ∧ |10 / 146.06 - (0.0685 : ℝ)| ≤ 0.00005 ∧
    ∀ m M₁ M₂ : ℝ, 0 < m → 0 < M₁ → M₁ < M₂ → m / M₂ < m / M₁ :=
  ⟨by racun, by racun, by racun, fun m M₁ M₂ hm h1 h2 => div_lt_div_of_pos_left hm h1 h2⟩

example := kviz2.2.2.2 10 4 146 (by norm_num) (by norm_num) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz3-desetina
besedilo: »V kelvinih pade temperatura le z $293$ na $263\,\mathrm{K}$, za približno desetino.« -/
theorem kviz3_desetina : kelvin 20 = 293 ∧ kelvin (-10) = 263 ∧ |(293 - 263) / 293 - (0.10 : ℝ)| ≤ 0.005 := by
  refine ⟨by norm_num [kelvin], by norm_num [kelvin], by racun⟩

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz3-sorazmerje
besedilo: »Po plinski enačbi je pri stalnem $n$ in $p$ prostornina sorazmerna s temperaturo v kelvinih.« -/
theorem kviz3_sorazmerje (n p : ℝ) (hp : 0 < p) : ∃ k, ∀ V T, Plin p V n T ↔ V = k * T := by
  refine ⟨n * R / p, fun V T => ?_⟩
  rw [div_mul_eq_mul_div, eq_div_iff hp.ne', Plin, mul_comm V p]

example := kviz3_sorazmerje 1 1 (by norm_num)

/-- Balon s 5,0 L se pri ohlajanju z 20 na −10 °C skrči na približno 4,5 L.
trditev: KEM-SS-4/kemijsko-racunanje#kviz3
besedilo: »Pri stalnih $n$ in $p$ velja $V \propto T$: $\dfrac{263}{293} \approx 0{,}898$, torej se balon s $5{,}0\,\mathrm{L}$ skrči na približno $4{,}5\,\mathrm{L}$.« -/
theorem kviz3 (n p V₁ V₂ : ℝ) (hp : 0 < p) (h1 : Plin p V₁ n (kelvin 20)) (h2 : Plin p V₂ n (kelvin (-10))) (hV : V₁ = 5.0) :
    (∃ k, ∀ V T, Plin p V n T ↔ V = k * T) ∧ V₂ = 263 / 293 * V₁ ∧ |263 / 293 - (0.898 : ℝ)| ≤ 0.0005 ∧ |V₂ - 4.5| ≤ 0.05 := by
  obtain ⟨k, hk⟩ := kviz3_sorazmerje n p hp
  have h3 := (hk _ _).1 h1
  have h4 := (hk _ _).1 h2
  norm_num [kelvin] at h3 h4
  have h5 : V₂ = 263 / 293 * V₁ := by linarith
  exact ⟨⟨k, hk⟩, h5, by racun, by rw [h5, hV]; racun⟩

example := kviz3 1 (R * 293 / 5) 5 (263 / 293 * 5) (by norm_num [R]) (by norm_num [Plin, kelvin, R])
  (by norm_num [Plin, kelvin, R]) (by norm_num)

/-- pomozno -/
theorem naoh (n : ℝ) (h : 4.0 = n * 40.00) : n = 4.0 / 40.00 ∧ n = 0.10 := by racun

/-- Napačni račun z maso namesto množine da 16, prava koncentracija je druga.
trditev: KEM-SS-4/kemijsko-racunanje#kviz4-masa
besedilo: »To je $\dfrac{4{,}0\,\mathrm{g}}{0{,}25\,\mathrm{L}}$, masa namesto množine. Najprej izračunaj $n = \dfrac{m}{M}$.« -/
theorem kviz4_masa (n : ℝ) (h : 4.0 = n * 40.00) : (4.0 : ℝ) / 0.25 = 16 ∧ n / mL 250 ≠ 16 := by
  rw [(naoh n h).2]; norm_num [mL]

example := kviz4_masa 0.1 (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz4-mililitri
besedilo: »Prostornina je ostala v mililitrih. Vstavi $0{,}250\,\mathrm{L}$.« -/
theorem kviz4_mililitri (n : ℝ) (h : 4.0 = n * 40.00) : n / 250 = 0.0004 ∧ mL 250 = 0.250 ∧ n / mL 250 ≠ 0.0004 := by
  rw [(naoh n h).2]; norm_num [mL]

example := kviz4_mililitri 0.1 (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz4-mnozina
besedilo: »To je množina $n$ v molih, ne koncentracija. Deliti jo moraš še s prostornino.« -/
theorem kviz4_mnozina (n : ℝ) (h : 4.0 = n * 40.00) : n = 0.10 ∧ n / mL 250 ≠ 0.10 := by
  rw [(naoh n h).2]; norm_num [mL]

example := kviz4_mnozina 0.1 (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz4
besedilo: »$n = \dfrac{4{,}0}{40{,}00} = 0{,}10\,\mathrm{mol}$, $c = \dfrac{0{,}10\,\mathrm{mol}}{0{,}250\,\mathrm{L}} = 0{,}40\,\mathrm{mol/L}$.« -/
theorem kviz4 (n : ℝ) (h : 4.0 = n * 40.00) :
    n = 4.0 / 40.00 ∧ n = 0.10 ∧ n / mL 250 = 0.10 / 0.250 ∧ n / mL 250 = 0.40 := by
  refine ⟨(naoh n h).1, (naoh n h).2, ?_, ?_⟩ <;> rw [(naoh n h).2] <;> norm_num [mL]

example := kviz4 0.1 (by norm_num)

/-- pomozno -/
theorem obsegVoda : IsGreatest (mozni 2 1 (4.0 / 2.016) 0.5) 0.5 := by
  have := najvecji 2 1 (4.0 / 2.016) 0.5 (by norm_num) (by norm_num)
  rw [min_eq_right (by norm_num)] at this; norm_num at this ⊢; exact this

/-- 4,0 g vodika in 16 g kisika (M(H₂) = 2,016): vodik je v prebitku.
trditev: KEM-SS-4/kemijsko-racunanje#kviz5-prebitek
besedilo: »Vodik je v prebitku in del ga ostane.« -/
theorem kviz5_prebitek (nH nO ξ : ℝ) (h1 : 4.0 = nH * 2.016) (h2 : 16 = nO * 32.00) (hξ : IsGreatest (mozni 2 1 nH nO) ξ) :
    nO - 1 * ξ = 0 ∧ 0 < nH - 2 * ξ := by
  obtain rfl : nH = 4.0 / 2.016 := by linarith
  obtain rfl : nO = 0.5 := by linarith
  exact (omejB 2 1 _ _ ξ (by norm_num) (by norm_num) hξ (by norm_num)).2

example := kviz5_prebitek (4.0 / 2.016) 0.5 0.5 (by norm_num) (by norm_num) obsegVoda

/-- Račun iz vodika bi dal okoli 36 g vode, a zanj bi potrebovali 0,99 mol kisika.
trditev: KEM-SS-4/kemijsko-racunanje#kviz5-iz-vodika
besedilo: »To dobiš, če računaš iz vodika. Za $1{,}98\,\mathrm{mol}$ vodika bi potrebovali $0{,}99\,\mathrm{mol}$ kisika, imamo ga le $0{,}50\,\mathrm{mol}$.« -/
theorem kviz5_iz_vodika (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (h1 : 4.0 = a * 2.016) :
    |c * 18.02 - 36| ≤ 0.5 ∧ |a - 1.98| ≤ 0.005 ∧ |b - 0.99| ≤ 0.005 ∧ (16 : ℝ) / 32.00 = 0.50 ∧ 0.50 < b := by
  obtain ⟨h2, h3⟩ := (oh_voda a b c).1 h
  racun

example := kviz5_iz_vodika (4.0 / 2.016) (2.0 / 2.016) (4.0 / 2.016) ((oh_voda _ _ _).2 (by norm_num)) (by norm_num)

/-- Napačna predpostavka `n(H₂O) = n(O₂)` da 9,0 g; en mol kisika da dva mola vode.
trditev: KEM-SS-4/kemijsko-racunanje#kviz5-ena-na-ena
besedilo: »To dobiš, če vzameš $n(\mathrm{H_2O}) = n(\mathrm{O_2})$. Po enačbi da en mol kisika dva mola vode.« -/
theorem kviz5_ena_na_ena (a b c : ℝ) (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) (hb : 16 = b * 32.00) :
    |b * 18.02 - 9.0| ≤ 0.05 ∧ c = 2 * b ∧ c ≠ b := by
  obtain ⟨h2, h3⟩ := (oh_voda a b c).1 h
  racun

example := kviz5_ena_na_ena 1 0.5 1 ((oh_voda _ _ _).2 (by norm_num)) (by norm_num)

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz5
besedilo: »$n(\mathrm{O_2}) = \dfrac{16}{32{,}00} = 0{,}50\,\mathrm{mol}$ je omejitveni reaktant; $n(\mathrm{H_2O}) = 2 \cdot 0{,}50 = 1{,}0\,\mathrm{mol}$, $m = 1{,}0 \cdot 18{,}02 \approx 18\,\mathrm{g}$.« -/
theorem kviz5 (a b c nH ξ : ℝ) (h1 : 4.0 = nH * 2.016) (h2 : 16 = b * 32.00) (hξ : IsGreatest (mozni 2 1 nH b) ξ)
    (h : Ohranitev [(a, H2), (b, O2)] [(c, H2O)]) :
    b = 16 / 32.00 ∧ b = 0.50 ∧ b - 1 * ξ = 0 ∧ c = 2 * 0.50 ∧ c = 1.0 ∧ |c * 18.02 - 18| ≤ 0.5 := by
  obtain ⟨h3, h4⟩ := (oh_voda a b c).1 h
  have k := (kviz5_prebitek nH b ξ h1 h2 hξ).1
  racun

example := kviz5 1 0.5 1 (4.0 / 2.016) 0.5 (by norm_num) (by norm_num) obsegVoda ((oh_voda _ _ _).2 (by norm_num))

/-- Račun s 25 namesto 298 da 42,9 g.
trditev: KEM-SS-4/kemijsko-racunanje#kviz6-celzije
besedilo: »Temperatura mora biti v kelvinih: $T = 25 + 273 = 298\,\mathrm{K}$.« -/
theorem kviz6_celzije (n : ℝ) (h : Plin 101.3 2.00 n 25) : kelvin 25 = 25 + 273 ∧ kelvin 25 = 298 ∧ |n * 44.01 - 42.9| ≤ 0.05 := by
  norm_num [Plin, R] at h
  refine ⟨rfl, by norm_num [kelvin], ?_⟩
  racun

example := kviz6_celzije (101.3 * 2 / (8.314 * 25)) (by norm_num [Plin, R])

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz6-mnozina
besedilo: »To je množina v molih. Pomnoži jo še z molsko maso.« -/
theorem kviz6_mnozina (n : ℝ) (h : Plin 101.3 2.00 n (kelvin 25)) : |n - 0.082| ≤ 0.0005 ∧ |n * 44.01 - 3.60| ≤ 0.005 := by
  norm_num [Plin, R, kelvin] at h
  racun

example := kviz6_mnozina (101.3 * 2 / (8.314 * 298)) (by norm_num [Plin, R, kelvin])

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz6
besedilo: »$n = \dfrac{pV}{RT} = \dfrac{101{,}3 \cdot 2{,}00}{8{,}314 \cdot 298}\,\mathrm{mol} \approx 0{,}0818\,\mathrm{mol}$, $m = 0{,}0818\,\mathrm{mol} \cdot 44{,}01\,\mathrm{g/mol} \approx 3{,}60\,\mathrm{g}$.« -/
theorem kviz6 (n : ℝ) (h : Plin 101.3 2.00 n (kelvin 25)) :
    n = 101.3 * 2.00 / (R * kelvin 25) ∧ n = 101.3 * 2.00 / (8.314 * 298) ∧ |n - 0.0818| ≤ 0.00005 ∧
      |0.0818 * 44.01 - (3.60 : ℝ)| ≤ 0.005 ∧ |n * 44.01 - 3.60| ≤ 0.005 := by
  have k := (tabela_plin _ _ _ _ (by norm_num [kelvin])).1 h
  refine ⟨k, by rw [k]; norm_num [R, kelvin], ?_, ?_, (kviz6_mnozina n h).2⟩
  all_goals (norm_num [Plin, R, kelvin] at h; racun)

example := kviz6 (101.3 * 2 / (8.314 * 298)) (by norm_num [Plin, R, kelvin])

/-- pomozno -/
theorem cink_mnozini (a b c d : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (hm : 1.31 = a * 65.38) :
    a = 1.31 / 65.38 ∧ b = 2 * (1.31 / 65.38) := by
  obtain ⟨h1, h2, h3⟩ := (oh_zn a b c d).1 h
  constructor <;> linarith

/-- Brez koeficienta 2 dobiš okoli 40 mL namesto 80 mL.
trditev: KEM-SS-4/kemijsko-racunanje#kviz7-koeficient
besedilo: »Pozabil si na koeficient $2$: en mol cinka porabi dva mola $\mathrm{HCl}$.« -/
theorem kviz7_koeficient (a b c d V : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (hm : 1.31 = a * 65.38)
    (hV : b = 0.50 * mL V) : b = 2 * a ∧ |a / 0.50 * 1000 - 40| ≤ 0.5 ∧ |V - 40| > 1 := by
  obtain ⟨h1, h2⟩ := cink_mnozini a b c d h hm
  unfold mL at hV
  refine ⟨by linarith, by rw [h1]; racun, ?_⟩
  rw [gt_iff_lt, lt_abs]; left; linarith

example := kviz7_koeficient (1.31 / 65.38) (2 * (1.31 / 65.38)) (1.31 / 65.38) (1.31 / 65.38) (4000 * (1.31 / 65.38))
  ((oh_zn _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num [mL])

/-- trditev: KEM-SS-4/kemijsko-racunanje#kviz7-litri
besedilo: »To je prostornina v litrih. Pretvori jo v mililitre.« -/
theorem kviz7_litri : mL 80 = 0.08 := by norm_num [mL]

/-- 1,31 g cinka raztopi 80 mL kisline s koncentracijo 0,50 mol/L.
trditev: KEM-SS-4/kemijsko-racunanje#kviz7
besedilo: »$n(\mathrm{Zn}) = \dfrac{1{,}31}{65{,}38}\,\mathrm{mol} \approx 0{,}0200\,\mathrm{mol}$, $n(\mathrm{HCl}) \approx 0{,}0400\,\mathrm{mol}$, $V = \dfrac{0{,}0400\,\mathrm{mol}}{0{,}50\,\mathrm{mol/L}} = 0{,}080\,\mathrm{L} = 80\,\mathrm{mL}$.« -/
theorem kviz7 (a b c d V : ℝ) (h : Ohranitev [(a, Zn), (b, HCl)] [(c, ZnCl2), (d, H2)]) (hm : 1.31 = a * 65.38)
    (hV : b = 0.50 * mL V) :
    a = 1.31 / 65.38 ∧ |a - 0.0200| ≤ 0.00005 ∧ (2 : ℝ) * 0.0200 = 0.0400 ∧ |b - 0.0400| ≤ 0.0001 ∧ (0.0400 : ℝ) / 0.50 = 0.080 ∧ 0.080 = mL 80 ∧ |V - 80| ≤ 0.5 := by
  obtain ⟨h1, h2⟩ := cink_mnozini a b c d h hm
  unfold mL at *
  subst h1; racun

example := kviz7 (1.31 / 65.38) (2 * (1.31 / 65.38)) (1.31 / 65.38) (1.31 / 65.38) (4000 * (1.31 / 65.38))
  ((oh_zn _ _ _ _).2 (by norm_num)) (by norm_num) (by norm_num [mL])

end Evklid.Lekcije.KEM_SS_4.KemijskoRacunanje
