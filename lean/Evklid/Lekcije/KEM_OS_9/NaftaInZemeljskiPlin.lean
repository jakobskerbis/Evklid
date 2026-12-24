/-
vir: content/lessons/KEM-OS-9/nafta-in-zemeljski-plin.md
sha256: 27d4528204811bde106e1666a6c785c06210ee84319c3344f13dc9bb7d5b7ec0
Model: formula snovi je preslikava elementov v število atomov, molska masa `M` (g/mol) je vsota relativnih atomskih mas C 12, H 1, O 16. Enačba je
urejena, ko ima vsak element na obeh straneh enako atomov; porabljene in nastale množine (mol) ohranijo atome vsakega elementa (`Ohranitev`), masa (g) je
vsota n · M. Popolno gorenje: iz ogljikovodika CₓHᵧ in O₂ nastaneta samo CO₂ in H₂O. »Približno« ima meje pol zadnjega zapisanega mesta
(pri 2160 g so to desetice, ± 5 g); »skoraj 1 kg« pomeni med 950 in 1000 g, »približno trikrat« med 2,95- in 3,15-krat.
Ni v Leanu: nastanek nafte in plina, sestava frakcij, vrelišča in stolp (podatki), destilacija, da ob pomanjkanju kisika nastanejo CO in saje, strupenost in
vonj, utekočinjanje pare, barva plamena, toplogredni učinek, poimenovanja, simulacija, zgodbe in besedila nalog.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_9.NaftaInZemeljskiPlin

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | C | H | O

/-- Formula snovi: koliko atomov vsakega elementa je v enem delcu (molekuli ali formulski enoti). -/
abbrev Snov := El → ℕ

/-- Vsi elementi lekcije. -/
def vsi : List El := [.C, .H, .O]

/-- Relativne atomske mase, zaokrožene kot v lekciji. -/
def Ar : El → ℕ
  | .C => 12
  | .H => 1
  | .O => 16

/-- Molska masa (g/mol): vsota relativnih atomskih mas vseh atomov v formuli. -/
def M (f : Snov) : ℕ := (vsi.map fun e => Ar e * f e).sum

/-- Število atomov elementa `e` na eni strani enačbe s koeficienti. -/
def atomi (s : List (ℕ × Snov)) (e : El) : ℕ := (s.map fun p => p.1 * p.2 e).sum

/-- Enačba je urejena: vsak element ima na obeh straneh enako število atomov. -/
def Urejena (L D : List (ℕ × Snov)) : Prop := ∀ e, atomi L e = atomi D e

/-- Množina (mol) atomov elementa `e` v danih množinah snovi. -/
def molAtomov (s : List (ℝ × Snov)) (e : El) : ℝ := (s.map fun p => p.1 * (p.2 e : ℝ)).sum

/-- Porabljene množine `L` in nastale množine `D` ohranijo atome vsakega elementa. -/
def Ohranitev (L D : List (ℝ × Snov)) : Prop := ∀ e, molAtomov L e = molAtomov D e

/-- Skupna masa (g) danih množin snovi: vsota `n · M`. -/
def masa (s : List (ℝ × Snov)) : ℝ := (s.map fun p => p.1 * (M p.2 : ℝ)).sum

/-- Ogljikovodik CₓHᵧ. -/
def CH (x y : ℕ) : Snov | .C => x | .H => y | .O => 0
/-- Metan CH₄. -/
def metan : Snov := CH 1 4
/-- Propan C₃H₈. -/
def propan : Snov := CH 3 8
/-- Butan C₄H₁₀. -/
def butan : Snov := CH 4 10
/-- Oktan C₈H₁₈. -/
def oktan : Snov := CH 8 18
/-- Kisik O₂. -/
def O2 : Snov | .C => 0 | .H => 0 | .O => 2
/-- Ogljikov dioksid CO₂. -/
def CO2 : Snov | .C => 1 | .H => 0 | .O => 2
/-- Ogljikov monoksid CO. -/
def CO : Snov | .C => 1 | .H => 0 | .O => 1
/-- Voda H₂O. -/
def H2O : Snov | .C => 0 | .H => 2 | .O => 1

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mpropan : M propan = 44 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem moktan : M oktan = 114 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mCO2 : M CO2 = 44 := rfl

/-- Molska masa iz relativnih atomskih mas.
pomozno -/
theorem mH2O : M H2O = 18 := rfl

/-- Popolno gorenje množine `n` ogljikovodika CₓHᵧ z množino `k` kisika v `c` CO₂ in `v` vode. -/
def Gorenje (x y : ℕ) (n k c v : ℝ) : Prop := Ohranitev [(n, CH x y), (k, O2)] [(c, CO2), (v, H2O)]

/-- Ohranitev atomov pri popolnem gorenju: CO₂ po atomih C, voda po polovici atomov H.
pomozno -/
theorem gorenje_iff (x y : ℕ) (n k c v : ℝ) :
    Gorenje x y n k c v ↔ c = x * n ∧ 2 * v = y * n ∧ 2 * k = 2 * c + v := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [molAtomov, CH, O2, CO2, H2O] at hC hH hO
    refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h₁, h₂, h₃⟩ e
    cases e <;> simp [molAtomov, CH, O2, CO2, H2O] <;> linarith

/-! ## Razlaga -/

/-- Razlaga 4: pri popolnem gorenju je CO₂ toliko kot atomov C, ves vodik pa je v vodi (vsaka ima dva H).
trditev: KEM-OS-9/nafta-in-zemeljski-plin#popolno
besedilo: »Če je kisika dovolj, iz vsakega atoma C nastane $\mathrm{CO_2}$, iz atomov H pa voda. Temu rečemo **popolno gorenje**« -/
theorem popolno (x y : ℕ) (n k c v : ℝ) (h : Gorenje x y n k c v) : c = x * n ∧ 2 * v = y * n :=
  ⟨((gorenje_iff ..).1 h).1, ((gorenje_iff ..).1 h).2.1⟩

example := popolno 1 4 1 2 1 2 ((gorenje_iff ..).2 (by norm_num))

/-- Razlaga 4: enačba popolnega gorenja metana je urejena.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#metan
besedilo: »$$\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$$« -/
theorem metan_urejena : Urejena [(1, metan), (2, O2)] [(1, CO2), (2, H2O)] := by intro e; cases e <;> rfl

/-- Razlaga 5: enačba nepopolnega gorenja metana je urejena.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#nepopolno
besedilo: »$$\mathrm{2\,CH_4 + 3\,O_2 \rightarrow 2\,CO + 4\,H_2O}$$« -/
theorem nepopolno : Urejena [(2, metan), (3, O2)] [(2, CO), (4, H2O)] := by intro e; cases e <;> rfl

/-! ## Rešeni primeri -/

/-- Primer 1, pravilo: enačba je urejena natanko tedaj, ko se ujemajo atomi vsakega elementa; po vrsti dobimo C, H in nazadnje O.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p1-pravilo
besedilo: »Število atomov vsakega elementa je na levi in desni enako. Najprej uredi C, nato H, kisik zadnji.« -/
theorem p1_pravilo (a b c d : ℕ) : Urejena [(a, metan), (b, O2)] [(c, CO2), (d, H2O)] ↔ a = c ∧ 4 * a = 2 * d ∧ 2 * b = 2 * c + d := by
  constructor
  · intro h
    have hC := h .C
    have hH := h .H
    have hO := h .O
    simp [atomi, metan, CH, O2, CO2, H2O] at hC hH hO
    omega
  · rintro ⟨h₁, h₂, h₃⟩ e
    cases e <;> simp [atomi, metan, CH, O2, CO2, H2O] <;> omega

/-- Primer 1, korak 1.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p1-ogljik
besedilo: »Ogljik: levo $1$, desno $1$. Pred $\mathrm{CO_2}$ ostane $1$.« -/
theorem p1_ogljik (c : ℕ) : metan .C = 1 ∧ CO2 .C = 1 ∧ (1 * metan .C = c * CO2 .C ↔ c = 1) := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [metan, CH, CO2]; omega

/-- Primer 1, korak 2.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p1-vodik
besedilo: »Vodik: levo $4$ atomi. Molekula vode ima $2$, zato potrebujemo $2$ molekuli: $2\,\mathrm{H_2O}$.« -/
theorem p1_vodik (d : ℕ) : metan .H = 4 ∧ H2O .H = 2 ∧ (1 * metan .H = d * H2O .H ↔ d = 2) := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [metan, CH, H2O]; omega

/-- Primer 1, korak 3.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p1-kisik-desno
besedilo: »Kisik desno: v $\mathrm{CO_2}$ sta $2$, v $2\,\mathrm{H_2O}$ sta $2$, skupaj $2 + 2 = 4$ atomi.« -/
theorem p1_kisik_desno : CO2 .O = 2 ∧ 2 * H2O .O = 2 ∧ atomi [(1, CO2), (2, H2O)] .O = 2 + 2 ∧ 2 + 2 = 4 := by decide

/-- Primer 1, korak 4.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p1-kisik
besedilo: »Molekula $\mathrm{O_2}$ ima $2$ atoma, zato potrebujemo $4 : 2 = 2$ molekuli kisika.« -/
theorem p1_kisik (b : ℕ) : O2 .O = 2 ∧ (b * O2 .O = 4 ↔ b = 4 / 2) ∧ 4 / 2 = 2 := by
  refine ⟨rfl, ?_, rfl⟩
  simp only [O2]; omega

/-- Primer 1, odgovor: to so edini koeficienti s koeficientom 1 pred metanom, vse rešitve so njihovi večkratniki.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p1-odgovor
besedilo: »Odgovor: $\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$.« -/
theorem p1_odgovor (a b c d : ℕ) : Urejena [(1, metan), (2, O2)] [(1, CO2), (2, H2O)] ∧
    (Urejena [(a, metan), (b, O2)] [(c, CO2), (d, H2O)] ↔ b = 2 * a ∧ c = a ∧ d = 2 * a) :=
  ⟨metan_urejena, by rw [p1_pravilo]; omega⟩

/-- Primer 2, obrazec: množina CO₂ je trikratnik množine propana, množina je m/M.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p2-obrazec
besedilo: »$n = \dfrac{m}{M}$, nato $n(\mathrm{CO_2}) = 3 \cdot n(\mathrm{C_3H_8})$ in $m = n \cdot M$« -/
theorem p2_obrazec (n k c v m : ℝ) (h : Gorenje 3 8 n k c v) (hm : masa [(n, propan)] = m) :
    n = m / M propan ∧ c = 3 * n ∧ masa [(c, CO2)] = c * M CO2 := by
  simp [masa, mpropan] at hm
  refine ⟨?_, by simpa using ((gorenje_iff ..).1 h).1, by simp [masa]⟩
  rw [mpropan, ← hm]; push_cast; ring

example := p2_obrazec 1 5 3 4 44 ((gorenje_iff ..).2 (by norm_num)) (by norm_num [masa, mpropan])

/-- Primer 2, korak 1.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p2-propan
besedilo: »Množina propana: $n = \dfrac{88\,\text{g}}{44\,\text{g/mol}} = 2\,\text{mol}$.« -/
theorem p2_propan (n : ℝ) (h : masa [(n, propan)] = 88) : n = 88 / 44 ∧ (88 / 44 : ℝ) = 2 := by
  simp [masa, mpropan] at h
  constructor <;> linarith

example := p2_propan 2 (by norm_num [masa, mpropan])

/-- Primer 2, korak 2.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p2-co2
besedilo: »Enačba pove, da iz $1$ mol propana nastanejo $3$ mol $\mathrm{CO_2}$, zato $n(\mathrm{CO_2}) = 3 \cdot 2\,\text{mol} = 6\,\text{mol}$.« -/
theorem p2_co2 : Urejena [(1, propan), (5, O2)] [(3, CO2), (4, H2O)] ∧
    ∀ n k c v : ℝ, Gorenje 3 8 n k c v → c = 3 * n ∧ (n = 2 → c = 3 * 2 ∧ (3 * 2 : ℝ) = 6) := by
  refine ⟨by intro e; cases e <;> rfl, fun n k c v h => ?_⟩
  have e : c = 3 * n := by simpa using ((gorenje_iff ..).1 h).1
  exact ⟨e, fun hn => ⟨by rw [e, hn], by norm_num⟩⟩

example := p2_co2.2 2 10 6 8 ((gorenje_iff ..).2 (by norm_num))

/-- Primer 2, korak 3.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p2-masa
besedilo: »Masa: $m = 6\,\text{mol} \cdot 44\,\text{g/mol} = 264\,\text{g}$.« -/
theorem p2_masa : masa [(6, CO2)] = 6 * 44 ∧ (6 * 44 : ℝ) = 264 := by norm_num [masa, mCO2]

/-- Primer 2, odgovor: iz 88 g propana nastane 264 g CO₂, trikrat več; razlika in masa vode prideta iz kisika.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p2-odgovor
besedilo: »Odgovor: nastane $264\,\text{g}$ $\mathrm{CO_2}$, trikrat več, kot je bilo propana. Dodatna masa pride iz kisika iz zraka.« -/
theorem p2_odgovor (n k c v : ℝ) (h : Gorenje 3 8 n k c v) (hm : masa [(n, propan)] = 88) :
    masa [(c, CO2)] = 264 ∧ (264 : ℝ) = 3 * 88 ∧ masa [(c, CO2)] + masa [(v, H2O)] = 88 + masa [(k, O2)] := by
  obtain ⟨h₁, h₂, h₃⟩ := (gorenje_iff ..).1 h
  obtain ⟨a, b⟩ := p2_propan n hm
  have hn : n = 2 := by rw [a, b]
  rw [hn] at h₁ h₂
  norm_num at h₁ h₂
  have hv : v = 8 := by linarith
  have hk : k = 10 := by linarith
  rw [h₁, hv, hk]
  norm_num [masa, mCO2, mH2O, show M O2 = 32 from rfl]

example := p2_odgovor 2 10 6 8 ((gorenje_iff ..).2 (by norm_num)) (by norm_num [masa, mpropan])

/-- Primer 3, obrazec: iz atomov H je vode devetkrat toliko molov kot oktana.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p3-obrazec
besedilo: »Iz atomov H: $n(\mathrm{H_2O}) = 9 \cdot n(\mathrm{C_8H_{18}})$; $n = \dfrac{m}{M}$, $m = n \cdot M$« -/
theorem p3_obrazec (n k c v m : ℝ) (h : Gorenje 8 18 n k c v) (hm : masa [(n, oktan)] = m) :
    v = 9 * n ∧ n = m / M oktan ∧ masa [(v, H2O)] = v * M H2O := by
  simp [masa, moktan] at hm
  have h₂ := ((gorenje_iff ..).1 h).2.1
  push_cast at h₂
  refine ⟨by linarith, ?_, by simp [masa]⟩
  rw [moktan, ← hm]; push_cast; ring

example := p3_obrazec 2 25 16 18 228 ((gorenje_iff ..).2 (by norm_num)) (by norm_num [masa, moktan])

/-- Primer 3, korak 1.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p3-razmerje
besedilo: »Razmerje brez cele enačbe: molekula oktana ima $18$ atomov H, molekula vode $2$. Iz ene molekule oktana nastane $18 : 2 = 9$ molekul vode.« -/
theorem p3_razmerje (d : ℕ) : oktan .H = 18 ∧ H2O .H = 2 ∧ (1 * oktan .H = d * H2O .H ↔ d = 18 / 2) ∧ 18 / 2 = 9 := by
  refine ⟨rfl, rfl, ?_, rfl⟩
  simp only [oktan, CH, H2O]; omega

/-- Primer 3, korak 2.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p3-oktan
besedilo: »Množina oktana: $n \approx 6{,}14\,\text{mol}$, ker je $\dfrac{700}{114} \approx 6{,}14$.« -/
theorem p3_oktan (n : ℝ) (h : masa [(n, oktan)] = 700) : n = 700 / 114 ∧ |(700 / 114 : ℝ) - 6.14| < 0.005 ∧ |n - 6.14| < 0.005 := by
  simp [masa, moktan] at h
  have e : n = 700 / 114 := by linarith
  have a : |(700 / 114 : ℝ) - 6.14| < 0.005 := by rw [abs_lt]; constructor <;> norm_num
  exact ⟨e, a, by rw [e]; exact a⟩

example := p3_oktan (700 / 114) (by norm_num [masa, moktan])

/-- Primer 3, korak 3: tako natančna množina kot račun z zaokroženo se zaokrožita na 55,3.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p3-voda
besedilo: »Množina vode: $n(\mathrm{H_2O}) \approx 9 \cdot 6{,}14\,\text{mol} \approx 55{,}3\,\text{mol}$.« -/
theorem p3_voda (n k c v : ℝ) (h : Gorenje 8 18 n k c v) (hm : masa [(n, oktan)] = 700) :
    v = 9 * n ∧ |(9 * 6.14 : ℝ) - 55.3| < 0.05 ∧ |v - 55.3| < 0.05 := by
  obtain ⟨a, _, _⟩ := p3_obrazec n k c v 700 h hm
  refine ⟨a, by rw [abs_lt]; constructor <;> norm_num, ?_⟩
  rw [a, (p3_oktan n hm).1, abs_lt]; constructor <;> norm_num

/-- Popolno gorenje množine n oktana.
pomozno -/
theorem oktan_ok (n : ℝ) : Gorenje 8 18 n (25 / 2 * n) (8 * n) (9 * n) := (gorenje_iff ..).2 ⟨by norm_num, by push_cast; ring, by ring⟩

/-- Množina n oktana za maso 700 g.
pomozno -/
theorem oktan_masa : masa [(700 / 114, oktan)] = 700 := by norm_num [masa, moktan]

example := p3_voda _ _ _ _ (oktan_ok (700 / 114)) oktan_masa

/-- Primer 3, korak 4.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p3-masa
besedilo: »Masa vode: $m \approx 55{,}3\,\text{mol} \cdot 18\,\text{g/mol} \approx 995\,\text{g}$.« -/
theorem p3_masa (n k c v : ℝ) (h : Gorenje 8 18 n k c v) (hm : masa [(n, oktan)] = 700) :
    |(55.3 * 18 : ℝ) - 995| < 0.5 ∧ |masa [(v, H2O)] - 995| < 0.5 := by
  obtain ⟨a, _, _⟩ := p3_obrazec n k c v 700 h hm
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, ?_⟩
  rw [a, (p3_oktan n hm).1, abs_lt]; norm_num [masa, mH2O]

example := p3_masa _ _ _ _ (oktan_ok (700 / 114)) oktan_masa

/-- Primer 3, odgovor: skoraj 1000 g vode, več kot 700 g bencina; v vodi je poleg vodika iz goriva kisik.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p3-odgovor
besedilo: »nastane skoraj $1\,\text{kg}$ vode, celo več, kot je bilo bencina, ker se vodiku pridruži kisik iz zraka.« -/
theorem p3_odgovor (n k c v : ℝ) (h : Gorenje 8 18 n k c v) (hm : masa [(n, oktan)] = 700) :
    950 < masa [(v, H2O)] ∧ masa [(v, H2O)] < 1000 ∧ 700 < masa [(v, H2O)] ∧ masa [(v, H2O)] = n * 18 * Ar .H + v * Ar .O := by
  obtain ⟨a, _, _⟩ := p3_obrazec n k c v 700 h hm
  have b := (p3_oktan n hm).1
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [a, b]; norm_num [masa, mH2O]
  · rw [a, b]; norm_num [masa, mH2O]
  · rw [a, b]; norm_num [masa, mH2O]
  · rw [a]; simp [masa, mH2O, Ar]; ring

example := p3_odgovor _ _ _ _ (oktan_ok (700 / 114)) oktan_masa

/-- Primer 4, obrazec.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p4-obrazec
besedilo: »$n(\mathrm{CO_2}) = 8 \cdot n(\mathrm{C_8H_{18}})$, $m = n \cdot M$« -/
theorem p4_obrazec (n k c v : ℝ) (h : Gorenje 8 18 n k c v) : c = 8 * n ∧ masa [(c, CO2)] = c * M CO2 :=
  ⟨by simpa using ((gorenje_iff ..).1 h).1, by simp [masa]⟩

example := p4_obrazec _ _ _ _ (oktan_ok 2)

/-- Primer 4, korak 1.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p4-ogljik
besedilo: »Oktan ima $8$ atomov C, iz vsakega nastane ena molekula $\mathrm{CO_2}$.« -/
theorem p4_ogljik (c : ℕ) : oktan .C = 8 ∧ CO2 .C = 1 ∧ (1 * oktan .C = c * CO2 .C ↔ c = 8) := by
  refine ⟨rfl, rfl, ?_⟩
  simp only [oktan, CH, CO2]; omega

/-- Primer 4, korak 2.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p4-mnozina
besedilo: »$n(\mathrm{CO_2}) \approx 8 \cdot 6{,}14\,\text{mol} \approx 49{,}1\,\text{mol}$.« -/
theorem p4_mnozina (n k c v : ℝ) (h : Gorenje 8 18 n k c v) (hm : masa [(n, oktan)] = 700) :
    |(8 * 6.14 : ℝ) - 49.1| < 0.05 ∧ |c - 49.1| < 0.05 := by
  refine ⟨by rw [abs_lt]; constructor <;> norm_num, ?_⟩
  rw [(p4_obrazec n k c v h).1, (p3_oktan n hm).1, abs_lt]; constructor <;> norm_num

example := p4_mnozina _ _ _ _ (oktan_ok (700 / 114)) oktan_masa

/-- Primer 4, rešitev: 2160 g (na desetice) oziroma 2,2 kg; približno trikrat toliko kot bencina; vsak C dobi dva O.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#p4-resitev
besedilo: »$m \approx 2160\,\text{g} \approx 2{,}2\,\text{kg}$. Iz enega litra bencina ($700\,\text{g}$) nastane približno trikrat večja masa $\mathrm{CO_2}$, ker se vsakemu atomu C pridružita dva atoma O iz zraka.« -/
theorem p4_resitev (n k c v : ℝ) (h : Gorenje 8 18 n k c v) (hm : masa [(n, oktan)] = 700) :
    |(49.1 * 44 : ℝ) - 2160| < 5 ∧ |masa [(c, CO2)] - 2160| < 5 ∧ |masa [(c, CO2)] / 1000 - 2.2| < 0.05 ∧
      2.95 * 700 < masa [(c, CO2)] ∧ masa [(c, CO2)] < 3.15 * 700 ∧ CO2 .O = 2 * CO2 .C := by
  have e : masa [(c, CO2)] = 8 * (700 / 114) * 44 := by
    rw [(p4_obrazec n k c v h).2, (p4_obrazec n k c v h).1, (p3_oktan n hm).1, mCO2]; norm_num
  rw [e]
  refine ⟨?_, ?_, ?_, ?_, ?_, rfl⟩ <;> norm_num [abs_lt]

example := p4_resitev _ _ _ _ (oktan_ok (700 / 114)) oktan_masa

/-! ## Pogoste napake in povzetek -/

/-- Napaka 1: masa produktov je masa goriva in porabljenega kisika, zato je večja od mase goriva; zgled s propanom.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#n-masa
besedilo: »Masa produktov je celo večja od mase goriva, ker se mu pridruži kisik iz zraka (Primer 2: iz $88\,\text{g}$ propana $264\,\text{g}$ $\mathrm{CO_2}$).« -/
theorem n_masa : (∀ (x y : ℕ) (n k c v : ℝ), Gorenje x y n k c v →
      masa [(c, CO2), (v, H2O)] = masa [(n, CH x y)] + masa [(k, O2)] ∧ (0 < k → masa [(n, CH x y)] < masa [(c, CO2), (v, H2O)])) ∧
    ∀ n k c v : ℝ, Gorenje 3 8 n k c v → masa [(n, propan)] = 88 → masa [(c, CO2)] = 264 := by
  refine ⟨fun x y n k c v h => ?_, fun n k c v h hm => (p2_odgovor n k c v h hm).1⟩
  obtain ⟨h₁, h₂, h₃⟩ := (gorenje_iff ..).1 h
  have hM : M (CH x y) = 12 * x + y := by simp [M, vsi, Ar, CH]
  have e : masa [(c, CO2), (v, H2O)] = masa [(n, CH x y)] + masa [(k, O2)] := by
    simp only [masa, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, mCO2, mH2O, hM, show M O2 = 32 from rfl]
    push_cast; linarith
  refine ⟨e, fun hk => ?_⟩
  have : masa [(k, O2)] = k * 32 := by simp [masa, show M O2 = 32 from rfl]
  rw [e, this]; linarith

example := (n_masa.1 1 4 1 2 1 2 ((gorenje_iff ..).2 (by norm_num))).2 (by norm_num)
example := n_masa.2 2 10 6 8 ((gorenje_iff ..).2 (by norm_num)) (by norm_num [masa, mpropan])

/-- Povzetek: pri popolnem gorenju nastaneta CO₂ in H₂O; zgled z metanom je urejen.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#povzetek-popolno
besedilo: »(npr. $\mathrm{CH_4 + 2\,O_2 \rightarrow CO_2 + 2\,H_2O}$).« -/
theorem povzetek_popolno : Urejena [(1, metan), (2, O2)] [(1, CO2), (2, H2O)] := metan_urejena

/-- Povzetek: molekul CO₂ je toliko kot atomov C, molekul vode pol toliko kot atomov H (v gorivu).
trditev: KEM-OS-9/nafta-in-zemeljski-plin#povzetek-stevilo
besedilo: »Število molekul $\mathrm{CO_2}$ je enako številu atomov C, molekul vode pa je pol toliko kot atomov H.« -/
theorem povzetek_stevilo (x y : ℕ) (n k c v : ℝ) (h : Gorenje x y n k c v) : c = x * n ∧ v = y * n / 2 := by
  obtain ⟨h₁, h₂⟩ := popolno x y n k c v h
  exact ⟨h₁, by linarith⟩

example := povzetek_stevilo 8 18 _ _ _ _ (oktan_ok 2)

/-- Kocke: metan je en C in štirje H, CO₂ en C in dva O, voda dva H in en O.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#kocke
besedilo: »Molekula $\mathrm{CH_4}$ je ena črna kocka (C) s štirimi belimi (H). Rdeče kocke so atomi O. Iz črne in dveh rdečih sestaviš $\mathrm{CO_2}$, iz vsakih dveh belih in ene rdeče pa vodo.« -/
theorem kocke : (∀ e, metan e = (match e with | .C => 1 | .H => 4 | .O => 0)) ∧
    (∀ e, CO2 e = (match e with | .C => 1 | .H => 0 | .O => 2)) ∧ ∀ e, H2O e = (match e with | .C => 0 | .H => 2 | .O => 1) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro e <;> cases e <;> rfl

/-! ## Preveri se -/

/-- Preveri se 3: vsi atomi C iz propana so v CO₂.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k3-ogljik
besedilo: »Atomi C iz propana so v $\mathrm{CO_2}$.« -/
theorem k3_ogljik (n k c v : ℝ) (h : Gorenje 3 8 n k c v) : molAtomov [(c, CO2)] .C = molAtomov [(n, propan)] .C := by
  have := ((gorenje_iff ..).1 h).1
  simp [molAtomov, CO2, propan, CH, this, mul_comm]

example := k3_ogljik 1 5 3 4 ((gorenje_iff ..).2 (by norm_num))

/-- Preveri se 3: ena molekula CO₂ na propan bi dala enako maso; nastanejo pa tri, ker ima propan tri C.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k3-ena
besedilo: »Tako bi bilo, če bi iz molekule propana nastala ena molekula $\mathrm{CO_2}$. Nastanejo tri, ker ima propan tri atome C.« -/
theorem k3_ena (n k c v : ℝ) (hn : 0 < n) (h : Gorenje 3 8 n k c v) :
    masa [(n, CO2)] = masa [(n, propan)] ∧ c = 3 * n ∧ c ≠ n ∧ propan .C = 3 := by
  have e : c = 3 * n := by simpa using ((gorenje_iff ..).1 h).1
  exact ⟨by simp [masa, mCO2, mpropan], e, by rw [e]; linarith, rfl⟩

example := k3_ena 1 5 3 4 one_pos ((gorenje_iff ..).2 (by norm_num))

/-- Preveri se 3: razmerje je 3 in ne 1/3; obrnjeno razmerje bi iz 1 kg dalo približno 0,3 kg.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k3-obrnjeno
besedilo: »Razmerje si obrnil. Molekul $\mathrm{CO_2}$ je trikrat več kot molekul propana, ne trikrat manj.« -/
theorem k3_obrnjeno (n k c v : ℝ) (hn : 0 < n) (h : Gorenje 3 8 n k c v) : c = 3 * n ∧ c ≠ n / 3 ∧ |(1 / 3 : ℝ) - 0.3| < 0.05 := by
  have e : c = 3 * n := by simpa using ((gorenje_iff ..).1 h).1
  refine ⟨e, by rw [e]; intro; linarith, by rw [abs_lt]; constructor <;> norm_num⟩

example := k3_obrnjeno 1 5 3 4 one_pos ((gorenje_iff ..).2 (by norm_num))

/-- Preveri se 3: masa CO₂ je trikratnik mase propana, iz 1 kg (1000 g) nastanejo 3 kg.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k3-prav
besedilo: »Obe snovi imata enako molsko maso, molekul $\mathrm{CO_2}$ pa je trikrat več. Zato je tudi masa trikrat večja: približno $3\,\text{kg}$.« -/
theorem k3_prav (n k c v : ℝ) (h : Gorenje 3 8 n k c v) : M propan = M CO2 ∧ c = 3 * n ∧ masa [(c, CO2)] = 3 * masa [(n, propan)] ∧
    (masa [(n, propan)] = 1000 → masa [(c, CO2)] = 3000) := by
  have e : c = 3 * n := by simpa using ((gorenje_iff ..).1 h).1
  have f : masa [(c, CO2)] = 3 * masa [(n, propan)] := by simp [masa, mCO2, mpropan, e]; ring
  exact ⟨rfl, e, f, fun g => by rw [f, g]; norm_num⟩

example := (k3_prav (1000 / 44) (5000 / 44) (3000 / 44) (4000 / 44) ((gorenje_iff ..).2 (by norm_num))).2.2.2 (by norm_num [masa, mpropan])

/-- Preveri se 4: štiri molekule vode imajo osem atomov H, C₃H₄ pa le štiri.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k4-voda
besedilo: »Vsaka molekula vode ima $2$ atoma H, zato $4$ molekule vode pomenijo $8$ atomov H.« -/
theorem k4_voda : H2O .H = 2 ∧ 4 * H2O .H = 8 ∧ CH 3 4 .H ≠ 8 := by decide

/-- Preveri se 4: butan da 4 mol CO₂ na mol.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k4-butan
besedilo: »Butan ima $4$ atome C in bi dal $4\,\text{mol}$ $\mathrm{CO_2}$.« -/
theorem k4_butan (k c v : ℝ) (h : Gorenje 4 10 1 k c v) : butan .C = 4 ∧ c = 4 := ⟨rfl, by simpa using ((gorenje_iff ..).1 h).1⟩

example := k4_butan 6.5 4 5 ((gorenje_iff ..).2 (by norm_num))

/-- Preveri se 4: metan da 1 mol CO₂ na mol.
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k4-metan
besedilo: »Metan ima $1$ atom C in da le $1\,\text{mol}$ $\mathrm{CO_2}$.« -/
theorem k4_metan (k c v : ℝ) (h : Gorenje 1 4 1 k c v) : metan .C = 1 ∧ c = 1 := ⟨rfl, by simpa using ((gorenje_iff ..).1 h).1⟩

example := k4_metan 2 1 2 ((gorenje_iff ..).2 (by norm_num))

/-- Preveri se 4: 3 mol CO₂ in 4 mol vode iz 1 mol ogljikovodika da natanko C₃H₈, ki je alkan (2 · 3 + 2 = 8).
trditev: KEM-OS-9/nafta-in-zemeljski-plin#k4-prav
besedilo: »$3\,\text{mol}$ $\mathrm{CO_2}$ pomeni $3$ atome C, $4\,\text{mol}$ vode pomeni $4 \cdot 2 = 8$ atomov H. To je $\mathrm{C_3H_8}$, kar se ujema s $\mathrm{C}_n\mathrm{H}_{2n+2}$.« -/
theorem k4_prav (x y : ℕ) : ((∃ k : ℝ, Gorenje x y 1 k 3 4) ↔ x = 3 ∧ y = 8) ∧ 4 * 2 = 8 ∧ 2 * 3 + 2 = 8 := by
  refine ⟨?_, rfl, rfl⟩
  constructor
  · rintro ⟨k, h⟩
    obtain ⟨h₁, h₂, _⟩ := (gorenje_iff ..).1 h
    have a : ((3 : ℕ) : ℝ) = x := by push_cast; linarith
    have b : ((8 : ℕ) : ℝ) = y := by push_cast; linarith
    exact ⟨(Nat.cast_injective a).symm, (Nat.cast_injective b).symm⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨5, (gorenje_iff ..).2 (by norm_num)⟩

end Evklid.Lekcije.KEM_OS_9.NaftaInZemeljskiPlin
