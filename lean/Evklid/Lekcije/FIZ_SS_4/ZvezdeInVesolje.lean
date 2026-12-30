/-
vir: content/lessons/FIZ-SS-4/zvezde-in-vesolje.md
sha256: 2d125283b4a576e0285da6ac0040d8060efba3837863913f621dfb5d4e379b54
Model: `j T` = σT⁴ (Stefanov zakon, σ = 5,67·10⁻⁸), `izsev R T` = 4πR²·j(T), `gostota L d` = L/(4πd²), Wienova konstanta
`kW` = 2,90·10⁻³. Oblika Wienovega in Stefanovega zakona je izpeljana iz splošnega spektra λ⁻⁵·f(λT). Paralaksa: pri majhnem kotu je
d·p = 1 a.e. (p v radianih), ločna sekunda je π/648000; parsek je razdalja pri p = 1″. Za enote razdalj so vzete natančne vrednosti
a.e. = 149 597 870 700 m, c = 299 792 458 m/s, leto 365,25 dneva, u = 1,66053907·10⁻²⁷ kg, 1 MeV = 1,602176634·10⁻¹³ J; v nalogah
c = 3,00·10⁸ m/s kot v lekciji. Količine so realna števila v enotah SI. Zaokrožene vrednosti so
dokazane z mejami na zapisana mesta.
Ni v Leanu: izmerjeni podatki (temperature, polmeri, razdalje, paralakse, starost), barve, HR-diagram, potek fuzije in razvoj zvezd,
kopice in galaksije, da so zvezde črna telesa, vrednosti konstant iz Planckovega zakona, zgodba, simulacija, navodila.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_4.ZvezdeInVesolje

open Real

/-- Wienova konstanta v m·K. -/
noncomputable def kW : ℝ := 2.90e-3
/-- Stefanova konstanta. -/
noncomputable def sig : ℝ := 5.67e-8
/-- Nanometri v metrih. -/
noncomputable def nm (x : ℝ) : ℝ := x * 1e-9
/-- Gostota energijskega toka s površja (Stefanov zakon). -/
noncomputable def j (T : ℝ) : ℝ := sig * T ^ 4
/-- Izsev krogle s polmerom R in temperaturo T. -/
noncomputable def izsev (R T : ℝ) : ℝ := 4 * π * R ^ 2 * j T
/-- Gostota toka na razdalji d od zvezde z izsevom L. -/
noncomputable def gostota (L d : ℝ) : ℝ := L / (4 * π * d ^ 2)
/-- Astronomska enota v m. -/
def ae : ℝ := 149597870700
/-- Svetlobno leto v m. -/
noncomputable def svl : ℝ := 299792458 * (365.25 * 86400)
/-- Ločna sekunda v radianih. -/
noncomputable def sekunda : ℝ := π / 648000
/-- Parsek v m: razdalja, pri kateri je kot paralakse ena ločna sekunda. -/
noncomputable def pc : ℝ := ae / sekunda

/-- pomozno -/
theorem krog {x c b d : ℝ} (hx : x ≠ 0) (hc : 0 < c) (h1 : b - d < 4 * 3.1415 * x ^ 2 * c) (h2 : 4 * 3.1416 * x ^ 2 * c < b + d) :
    |4 * π * x ^ 2 * c - b| < d := by
  have hy : 0 < x ^ 2 * c := by positivity
  have p1 := mul_lt_mul_of_pos_right pi_gt_d4 hy
  have p2 := mul_lt_mul_of_pos_right pi_lt_d4 hy
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem krog1 {x b d : ℝ} (hx : x ≠ 0) (h1 : b - d < 4 * 3.1415 * x ^ 2) (h2 : 4 * 3.1416 * x ^ 2 < b + d) :
    |4 * π * x ^ 2 - b| < d := by
  have := krog (c := 1) hx one_pos (by rw [mul_one]; exact h1) (by rw [mul_one]; exact h2)
  rwa [mul_one] at this

/-- pomozno -/
theorem krogdiv {x L b d : ℝ} (hx : x ≠ 0) (hb : 0 < b - d) (hd : 0 < b + d) (h1 : (b - d) * (4 * 3.1416 * x ^ 2) < L)
    (h2 : L < (b + d) * (4 * 3.1415 * x ^ 2)) : |L / (4 * π * x ^ 2) - b| < d := by
  have hy : 0 < x ^ 2 := by positivity
  have p1 := mul_lt_mul_of_pos_right pi_gt_d4 (mul_pos hd hy)
  have p2 := mul_lt_mul_of_pos_right pi_lt_d4 (mul_pos hb hy)
  have hA : 0 < 4 * π * x ^ 2 := by positivity
  have q1 : b - d < L / (4 * π * x ^ 2) := by rw [lt_div_iff₀ hA]; linarith
  have q2 : L / (4 * π * x ^ 2) < b + d := by rw [div_lt_iff₀ hA]; linarith
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem cetrti {T x b d : ℝ} (hT : 0 ≤ T) (h : T ^ 4 = x) (hb : 0 ≤ b + d) (h1 : (b - d) ^ 4 < x)
    (h2 : x < (b + d) ^ 4) : |T - b| < d := by
  have h3 := lt_of_pow_lt_pow_left₀ 4 hT (by rw [h]; exact h1 : (b - d) ^ 4 < T ^ 4)
  have h4 := lt_of_pow_lt_pow_left₀ 4 hb (by rw [h]; exact h2 : T ^ 4 < (b + d) ^ 4)
  rw [abs_lt]; constructor <;> linarith

/-- pomozno -/
theorem sig_pos : 0 < sig := by unfold sig; norm_num

/-- pomozno -/
theorem kW_pos : 0 < kW := by unfold kW; norm_num

/-- pomozno -/
theorem pc_meji : 30856e12 < pc ∧ pc < 30858e12 := by
  have hp := pi_pos
  have h1 := pi_gt_d6
  have h2 := pi_lt_d6
  have e : pc = 149597870700 * 648000 / π := by unfold pc sekunda ae; field_simp
  rw [e, lt_div_iff₀ hp, div_lt_iff₀ hp]
  constructor
  · nlinarith
  · nlinarith

/-! ## Wienov in Stefanov zakon -/

/-- Tabela: produkt λ_max·T je v vsaki vrstici približno 2,9·10⁶ nm·K.
trditev: FIZ-SS-4/zvezde-in-vesolje#tabela-wien
besedilo: »Vsakič dobiš približno isto število, okoli $2{,}9\cdot10^{6}\,\mathrm{nm\,K}$« -/
theorem tabela_wien : ∀ p ∈ ([(288, 10100), (1000, 2900), (5800, 500), (9900, 293)] : List (ℝ × ℝ)), |p.2 * p.1 - 2.9e6| < 0.05e6 := by
  intro p hp
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl | rfl <;> rw [abs_lt] <;> norm_num

example := tabela_wien (5800, 500) (by simp)

/-- Wienov zakon iz oblike spektra λ⁻⁵·f(λT): če ima krivulja x⁻⁵·f(x) en sam vrh, pri x = k, ima spekter pri vsaki temperaturi T > 0
največjo vrednost natanko pri λ z λ·T = k.
trditev: FIZ-SS-4/zvezde-in-vesolje#wien
besedilo: »$$\lambda_{\max} T = k_\mathrm{W}$$« -/
theorem wien (f : ℝ → ℝ) (k : ℝ) (hk : 0 < k) (h : ∀ x, 0 < x → x ≠ k → f x / x ^ 5 < f k / k ^ 5) (T l : ℝ) (hT : 0 < T) (hl : 0 < l) :
    (∀ m, 0 < m → f (m * T) / m ^ 5 ≤ f (l * T) / l ^ 5) ↔ l * T = k := by
  have e : ∀ m, 0 < m → f (m * T) / m ^ 5 = T ^ 5 * (f (m * T) / (m * T) ^ 5) := fun m hm => by field_simp
  constructor
  · intro hm
    by_contra hne
    have h1 := h (l * T) (mul_pos hl hT) hne
    have h2 := hm (k / T) (div_pos hk hT)
    rw [e _ (div_pos hk hT), e l hl, div_mul_cancel₀ _ hT.ne'] at h2
    exact absurd (le_of_mul_le_mul_left h2 (by positivity)) (not_le.2 h1)
  · intro hlk m hm
    rw [e m hm, e l hl, hlk]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    by_cases hc : m * T = k
    · rw [hc]
    · exact (h _ (mul_pos hm hT) hc).le

example := wien (fun x => x ^ 5 * (-(x - 1) ^ 2)) 1 (by norm_num) (fun x hx hne => by
    have h1 : x ^ 5 * (-(x - 1) ^ 2) / x ^ 5 = -(x - 1) ^ 2 := by field_simp
    have h2 := pow_pos (abs_pos.2 (sub_ne_zero.2 hne)) 2
    rw [sq_abs] at h2
    simp only [h1]
    norm_num
    linarith) 2 (1 / 2) (by norm_num) (by norm_num)

/-- Konstanta 2,90·10⁶ nm·K v metrih; toplejše telo ima vrh pri krajši valovni dolžini.
trditev: FIZ-SS-4/zvezde-in-vesolje#krajsa-valovna
besedilo: »Ker je $1\,\mathrm{nm} = 10^{-9}\,\mathrm{m}$, je konstanta v metrih $k_\mathrm{W} = 2{,}90\cdot10^{-3}\,\mathrm{m\,K}$. Toplejše telo seva najmočneje pri krajši valovni dolžini.« -/
theorem krajsa_valovna : nm 2.90e6 = kW ∧ nm 1 = 1e-9 ∧ ∀ T T' l l' : ℝ, 0 < T → T < T' → l * T = kW → l' * T' = kW → l' < l := by
  refine ⟨by unfold nm kW; norm_num, by unfold nm; norm_num, fun T T' l l' hT h h1 h2 => ?_⟩
  have e1 : l = kW / T := by rw [eq_div_iff hT.ne']; exact h1
  have e2 : l' = kW / T' := by rw [eq_div_iff (hT.trans h).ne']; exact h2
  rw [e1, e2]; exact div_lt_div_of_pos_left kW_pos hT h

example := krajsa_valovna.2.2 kW (2 * kW) 1 (1 / 2) kW_pos (by linarith [kW_pos]) (by ring) (by ring)

/-- Premisli: med ohlajanjem se λ_max = k_W/T veča.
trditev: FIZ-SS-4/zvezde-in-vesolje#ohlajanje
besedilo: »Ko se ohlaja, se $\lambda_{\max}$ veča« -/
theorem ohlajanje (T T' : ℝ) (hT : 0 < T') (h : T' < T) : kW / T < kW / T' := div_lt_div_of_pos_left kW_pos hT h

example := ohlajanje 1000 500 (by norm_num) (by norm_num)

/-- Tabela: σT⁴ pri 300, 600 in 1200 K, zaokroženo na tri mesta.
trditev: FIZ-SS-4/zvezde-in-vesolje#tabela-stefan
besedilo: »| 300 | 459 | | 600 | 7350 | | 1200 | 118 000 |« -/
theorem tabela_stefan : |j 300 - 459| < 0.5 ∧ |j 600 - 7350| < 5 ∧ |j 1200 - 118000| < 500 := by
  unfold j sig; refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-- Pri podvojeni temperaturi j zraste 16-krat (16 = 2⁴), kar se ujema z razmerjema v tabeli.
trditev: FIZ-SS-4/zvezde-in-vesolje#sestnajstkrat
besedilo: »Ko temperaturo podvojimo, $j$ ne zraste dvakrat, ampak $\dfrac{7350}{459} \approx 16$-krat. Pri naslednji podvojitvi spet $16$-krat. Ker je $16 = 2^4$, je $j$ sorazmeren s četrto potenco temperature. To je **Stefanov zakon**:« -/
theorem sestnajstkrat (T : ℝ) : |(7350 / 459 : ℝ) - 16| < 0.5 ∧ |(118000 / 7350 : ℝ) - 16| < 0.5 ∧ (16 : ℝ) = 2 ^ 4 ∧ j (2 * T) = 16 * j T ∧
    ∀ k, j (k * T) = k ^ 4 * j T := by
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num, by norm_num, by unfold j; ring, fun k => by unfold j; ring⟩

/-- Stefanov zakon iz oblike spektra λ⁻⁵·f(λT): celotna gostota toka je konstanta σ (vrednost pri T = 1) krat T⁴ (T > 0).
trditev: FIZ-SS-4/zvezde-in-vesolje#stefan
besedilo: »$$j = \sigma T^4$$« -/
theorem stefan (f : ℝ → ℝ) (s T : ℝ) (hT : 0 < T) (hs : s = ∫ x in Set.Ioi (0 : ℝ), f x / x ^ 5) :
    ∫ l in Set.Ioi (0 : ℝ), f (l * T) / l ^ 5 = s * T ^ 4 := by
  have e : ∫ l in Set.Ioi (0 : ℝ), f (l * T) / l ^ 5 = ∫ l in Set.Ioi (0 : ℝ), T ^ 5 * (f (l * T) / (l * T) ^ 5) := by
    refine MeasureTheory.setIntegral_congr_fun measurableSet_Ioi fun l hl => ?_
    have hl' : 0 < l := hl
    change f (l * T) / l ^ 5 = T ^ 5 * (f (l * T) / (l * T) ^ 5)
    field_simp
  rw [e, MeasureTheory.integral_const_mul, MeasureTheory.integral_comp_mul_right_Ioi (fun x => f x / x ^ 5) 0 hT, zero_mul, ← hs,
    smul_eq_mul]
  field_simp

example := stefan (fun x => x ^ 5 * exp (-x)) 1 5800 (by norm_num) (by
  rw [← integral_exp_neg_Ioi_zero]
  refine MeasureTheory.setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
  have : x ≠ 0 := ne_of_gt hx
  field_simp)

/-! ## Izsev in gostota toka -/

/-- Izsev: površina krogle P je odvod njene prostornine 4πr³/3 po polmeru, vsak kvadratni meter seva σT⁴.
trditev: FIZ-SS-4/zvezde-in-vesolje#izsev
besedilo: »$$L = 4\pi R^2 \sigma T^4$$« -/
theorem izsev_zvezde (R T P : ℝ) (h : HasDerivAt (fun r : ℝ => 4 / 3 * π * r ^ 3) P R) : P * (sig * T ^ 4) = 4 * π * R ^ 2 * sig * T ^ 4 := by
  have h2 := (hasDerivAt_pow 3 R).const_mul (4 / 3 * π)
  rw [h.unique h2]; push_cast; ring

example := izsev_zvezde 1 5800 _ ((hasDerivAt_pow 3 (1 : ℝ)).const_mul (4 / 3 * π))

/-- Premisli: desetkratni polmer da stokratni izsev; stokratni polmer in polovična temperatura 100²/2⁴ = 625-kratnega (okoli 600).
trditev: FIZ-SS-4/zvezde-in-vesolje#orjakinja
besedilo: »Pri desetkrat večjem polmeru $100$-krat, ker je izsev sorazmeren z $R^2$. Orjakinji polmer prinese $100^2 = 10\,000$-krat več, nižja temperatura pa $2^4 = 16$-krat manj. Skupaj seva okoli $600$-krat več od Sonca: velikost premaga hladnost.« -/
theorem orjakinja (R T : ℝ) : izsev (10 * R) T = 100 * izsev R T ∧ (∀ k, izsev (k * R) T = k ^ 2 * izsev R T) ∧
    (100 ^ 2 : ℝ) = 10000 ∧ (2 ^ 4 : ℝ) = 16 ∧ izsev (100 * R) (T / 2) = 100 ^ 2 / 2 ^ 4 * izsev R T ∧
    |(100 ^ 2 / 2 ^ 4 : ℝ) - 600| < 50 := by
  unfold izsev j
  refine ⟨by ring, fun k => by ring, by norm_num, by norm_num, by ring, by rw [abs_lt]; norm_num⟩

/-- Gostota toka: če gre ves izsev L enakomerno skozi kroglo s polmerom d ≠ 0, je j = L/(4πd²).
trditev: FIZ-SS-4/zvezde-in-vesolje#gostota
besedilo: »$$j = \frac{L}{4\pi d^2}$$« -/
theorem gostota_toka (L d g : ℝ) (hd : d ≠ 0) (h : g * (4 * π * d ^ 2) = L) : g = L / (4 * π * d ^ 2) := by
  rw [eq_div_iff (by positivity)]; exact h

example := gostota_toka (4 * π * 2 ^ 2) 2 1 (by norm_num) (by ring)

/-- Dvakrat dlje je gostota toka štirikrat manjša; k-krat dlje k²-krat manjša.
trditev: FIZ-SS-4/zvezde-in-vesolje#stirikrat-manjsa
besedilo: »Dvakrat dlje je gostota toka štirikrat manjša.« -/
theorem stirikrat_manjsa (L d : ℝ) : gostota L (2 * d) = gostota L d / 4 ∧ ∀ k, gostota L (k * d) = gostota L d / k ^ 2 := by
  have : ∀ k, gostota L (k * d) = gostota L d / k ^ 2 := fun k => by
    unfold gostota; rw [div_div]; congr 1; ring
  exact ⟨by rw [this]; norm_num, this⟩

/-! ## Fuzija -/

/-- Delec ali jedro: število nukleonov, naboj, leptonsko število. -/
structure Delec where
  /-- število nukleonov -/
  nukleoni : ℤ
  /-- naboj v osnovnih nabojih -/
  naboj : ℤ
  /-- leptonsko število -/
  leptoni : ℤ
deriving DecidableEq

/-- Vsota delcev. -/
def vsota (l : List Delec) : Delec := ⟨(l.map Delec.nukleoni).sum, (l.map Delec.naboj).sum, (l.map Delec.leptoni).sum⟩

/-- Proton, helijevo jedro, pozitron, nevtrino. -/
def proton : Delec := ⟨1, 1, 0⟩
/-- helijevo jedro -/
def helij : Delec := ⟨4, 2, 0⟩
/-- pozitron -/
def pozitron : Delec := ⟨0, 1, -1⟩
/-- nevtrino -/
def nevtrino : Delec := ⟨0, 0, 1⟩

/-- Fuzija je urejena: na obeh straneh so enaki število nukleonov, naboj in leptonsko število; pri štirih protonih in enem helijevem
jedru sta natanko dva pozitrona in dva nevtrina.
trditev: FIZ-SS-4/zvezde-in-vesolje#fuzija
besedilo: »$$4\,{}^{1}\mathrm{H} \rightarrow {}^{4}\mathrm{He} + 2\,\mathrm{e^+} + 2\,\nu$$« -/
theorem fuzija : vsota (List.replicate 4 proton) = vsota (helij :: (List.replicate 2 pozitron ++ List.replicate 2 nevtrino)) ∧
    ∀ a b : ℕ, vsota (List.replicate 4 proton) = vsota (helij :: (List.replicate a pozitron ++ List.replicate b nevtrino)) ↔ a = 2 ∧ b = 2 := by
  have key : ∀ a b : ℕ, vsota (List.replicate 4 proton) = vsota (helij :: (List.replicate a pozitron ++ List.replicate b nevtrino)) ↔
      a = 2 ∧ b = 2 := by
    intro a b
    simp [vsota, proton, helij, pozitron, nevtrino]
    omega
  exact ⟨(key 2 2).2 ⟨rfl, rfl⟩, key⟩

/-- Masna razlika 0,02870 u je 0,71 % mase štirih vodikovih atomov; po E = mc² je to 26,7 MeV.
trditev: FIZ-SS-4/zvezde-in-vesolje#masna-razlika
besedilo: »Masa štirih vodikovih atomov je $4{,}031\,30\,\mathrm{u}$, helijevega atoma pa $4{,}002\,60\,\mathrm{u}$. Razlika $0{,}028\,70\,\mathrm{u}$, to je $0{,}71\,\%$ mase, se po $E = m c^2$ sprosti kot $26{,}7\,\mathrm{MeV}$ energije.« -/
theorem masna_razlika : (4.03130 - 4.00260 : ℝ) = 0.02870 ∧ |(0.02870 / 4.03130 : ℝ) - 0.71 / 100| < 0.005 / 100 ∧
    |(0.02870 * 1.66053907e-27 * 299792458 ^ 2 / 1.602176634e-13 : ℝ) - 26.7| < 0.05 := by
  refine ⟨by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-! ## Razdalje -/

/-- Tabela: svetlobno leto je pot svetlobe v enem letu, na tri mesta 9,46·10¹⁵ m.
trditev: FIZ-SS-4/zvezde-in-vesolje#svetlobno-leto
besedilo: »| svetlobno leto | $9{,}46\cdot10^{15}$ | pot svetlobe v enem letu |« -/
theorem svetlobno_leto : svl = 299792458 * (365.25 * 86400) ∧ |svl - 9.46e15| < 0.005e15 := by
  unfold svl; exact ⟨rfl, by rw [abs_lt]; norm_num⟩

/-- Tabela: parsek je na tri mesta 3,09·10¹⁶ m oziroma 3,26 svetlobnega leta.
trditev: FIZ-SS-4/zvezde-in-vesolje#parsek
besedilo: »| parsek (pc) | $3{,}09\cdot10^{16}$ | približno $3{,}26$ svetlobnega leta |« -/
theorem parsek : |pc - 3.09e16| < 0.005e16 ∧ |pc / svl - 3.26| < 0.005 := by
  obtain ⟨h1, h2⟩ := pc_meji
  have hs : 0 < svl := by unfold svl; norm_num
  have a : 3.255 < pc / svl := by rw [lt_div_iff₀ hs]; refine lt_trans ?_ h1; unfold svl; norm_num
  have b : pc / svl < 3.265 := by rw [div_lt_iff₀ hs]; refine lt_trans h2 ?_; unfold svl; norm_num
  norm_num at h1 h2
  constructor <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith

/-- Paralaksa: iz d·(p ločnih sekund) = 1 a.e. (majhen kot, p > 0) je razdalja v parsekih 1/p; pri p = 1″ je 1 pc; manjši kot pomeni
večjo razdaljo.
trditev: FIZ-SS-4/zvezde-in-vesolje#paralaksa
besedilo: »Pri $p = 1''$ (ločna sekunda) je zvezda $1\,\mathrm{pc}$ daleč; manjši kot je kot, dlje je zvezda: $d = 1/p$ ($d$ v pc, $p$ v ločnih sekundah).« -/
theorem paralaksa (d p : ℝ) (hp : 0 < p) (h : d * (p * sekunda) = ae) :
    d / pc = 1 / p ∧ (p = 1 → d = pc) ∧ ∀ d' p', 0 < p' → p' < p → d' * (p' * sekunda) = ae → d < d' := by
  have hs : 0 < sekunda := by unfold sekunda; positivity
  have ha : 0 < ae := by unfold ae; norm_num
  have e : ∀ d p : ℝ, 0 < p → d * (p * sekunda) = ae → d = ae / (p * sekunda) := fun d p hp h => by
    rw [eq_div_iff (by positivity)]; exact h
  refine ⟨?_, fun h1 => ?_, fun d' p' hp' hlt h' => ?_⟩
  · rw [e d p hp h, pc]; field_simp
  · rw [e d p hp h, h1, one_mul, pc]
  · rw [e d p hp h, e d' p' hp' h']
    exact div_lt_div_of_pos_left ha (by positivity) (mul_lt_mul_of_pos_right hlt hs)

example := paralaksa pc 1 (by norm_num) (by
  have hs : sekunda ≠ 0 := by unfold sekunda; positivity
  unfold pc; field_simp)

/-- Proksima: 1/0,768 ≈ 1,30 pc, to je 4,24 svetlobnega leta.
trditev: FIZ-SS-4/zvezde-in-vesolje#proksima
besedilo: »paralakso $0{,}768''$ in je $1{,}30\,\mathrm{pc}$ oziroma $4{,}24$ svetlobnega leta daleč.« -/
theorem proksima : |(1 / 0.768 : ℝ) - 1.30| < 0.005 ∧ |(1.30 * 3.26 : ℝ) - 4.24| < 0.005 ∧ |(1 / 0.768 * 3.26 : ℝ) - 4.24| < 0.005 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-! ## Primer 1 -/

/-- Obrazec: iz Wienovega zakona temperatura (λ ≠ 0).
trditev: FIZ-SS-4/zvezde-in-vesolje#p1-obrazec
besedilo: »Wienov zakon: $\lambda_{\max} T = k_\mathrm{W}$, zato $T = \dfrac{k_\mathrm{W}}{\lambda_{\max}}$« -/
theorem p1_obrazec (l T : ℝ) (hl : l ≠ 0) : l * T = kW ↔ T = kW / l := by rw [eq_div_iff hl, mul_comm]

example := p1_obrazec 1 kW (by norm_num)

/-- Primer 1, korak 1.
trditev: FIZ-SS-4/zvezde-in-vesolje#p1-pretvorba
besedilo: »$830\,\mathrm{nm} = 8{,}30\cdot10^{-7}\,\mathrm{m}$.« -/
theorem p1_pretvorba : nm 830 = 8.30e-7 := by unfold nm; norm_num

/-- Primer 1, korak 2: temperatura Betelgeze na tri mesta.
trditev: FIZ-SS-4/zvezde-in-vesolje#p1-temperatura
besedilo: »$T = \dfrac{2{,}90\cdot10^{-3}}{8{,}30\cdot10^{-7}} \approx 3490\,\mathrm{K}$.« -/
theorem p1_temperatura (T : ℝ) (h : nm 830 * T = kW) : T = 2.90e-3 / 8.30e-7 ∧ |T - 3490| < 5 := by
  rw [p1_obrazec _ _ (by unfold nm; norm_num), p1_pretvorba, kW] at h
  exact ⟨h, by rw [h, abs_lt]; norm_num⟩

example := p1_temperatura (kW / nm 830) (by unfold nm; field_simp)

/-- Primer 1, odgovor: okoli 3500 K, manj od Sončevih 5800 K.
trditev: FIZ-SS-4/zvezde-in-vesolje#p1-odgovor
besedilo: »površje Betelgeze ima okoli $3500\,\mathrm{K}$, precej manj od Sončevih $5800\,\mathrm{K}$« -/
theorem p1_odgovor (T : ℝ) (h : nm 830 * T = kW) : |T - 3500| < 50 ∧ T < 5800 := by
  have := abs_lt.1 (p1_temperatura T h).2
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by linarith⟩

example := p1_odgovor (kW / nm 830) (by unfold nm; field_simp)

/-! ## Primer 2 -/

/-- Obrazec: gostota toka na razdalji d ≠ 0 in obrnjeno izsev.
trditev: FIZ-SS-4/zvezde-in-vesolje#p2-obrazec
besedilo: »$j_0 = \dfrac{L}{4\pi d^2}$, zato $L = 4\pi d^2 j_0$« -/
theorem p2_obrazec (L d g : ℝ) (hd : d ≠ 0) : g = L / (4 * π * d ^ 2) ↔ L = 4 * π * d ^ 2 * g := by
  rw [eq_div_iff (by positivity)]
  constructor <;> intro h <;> linarith

example := p2_obrazec (4 * π * 2 ^ 2) 2 1 (by norm_num)

/-- Primer 2, korak 1: površina krogle s polmerom 1,50·10¹¹ m na štiri mesta.
trditev: FIZ-SS-4/zvezde-in-vesolje#p2-povrsina
besedilo: »Njena površina je $4\pi d^2 = 4\pi \cdot (1{,}50\cdot10^{11})^2 \approx 2{,}827\cdot10^{23}\,\mathrm{m^2}$.« -/
theorem p2_povrsina : |4 * π * (1.50e11) ^ 2 - 2.827e23| < 0.0005e23 := krog1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 2: izsev na štiri mesta (iz zaokrožene in iz nezaokrožene površine).
trditev: FIZ-SS-4/zvezde-in-vesolje#p2-izsev
besedilo: »Vsak kvadratni meter te krogle prejme $j_0$: $L = 2{,}827\cdot10^{23} \cdot 1360 \approx 3{,}845\cdot10^{26}\,\mathrm{W}$.« -/
theorem p2_izsev (L : ℝ) (h : 1360 = gostota L 1.50e11) : L = 4 * π * (1.50e11) ^ 2 * 1360 ∧
    |(2.827e23 * 1360 : ℝ) - 3.845e26| < 0.0005e26 ∧ |L - 3.845e26| < 0.0005e26 := by
  have e := (p2_obrazec L 1.50e11 1360 (by norm_num)).1 h
  refine ⟨e, by rw [abs_lt]; norm_num, ?_⟩
  rw [e]; exact krog (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := p2_izsev (4 * π * (1.50e11) ^ 2 * 1360) (by unfold gostota; field_simp)

/-- Primer 2, odgovor.
trditev: FIZ-SS-4/zvezde-in-vesolje#p2-odgovor
besedilo: »izsev Sonca je približno $3{,}85\cdot10^{26}\,\mathrm{W}$.« -/
theorem p2_odgovor (L : ℝ) (h : 1360 = gostota L 1.50e11) : |L - 3.85e26| < 0.005e26 := by
  rw [(p2_izsev L h).1]; exact krog (by norm_num) (by norm_num) (by norm_num) (by norm_num)

example := p2_odgovor (4 * π * (1.50e11) ^ 2 * 1360) (by unfold gostota; field_simp)

/-! ## Primer 3 -/

/-- Obrazec: iz izseva gostota na površju, iz nje temperatura (T ≥ 0, R ≠ 0); valovna dolžina vrha je k_W/T (T ≠ 0).
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-obrazec
besedilo: »$j = \dfrac{L}{4\pi R^2}$, nato iz $j = \sigma T^4$ sledi $T = \sqrt[4]{\dfrac{j}{\sigma}}$; za preizkus $\lambda_{\max} = \dfrac{k_\mathrm{W}}{T}$« -/
theorem p3_obrazec (L R T g l : ℝ) (hR : R ≠ 0) (hT : 0 < T) (h : L = izsev R T) (hg : g = j T) (hl : l * T = kW) :
    g = L / (4 * π * R ^ 2) ∧ T = (g / sig) ^ (1 / 4 : ℝ) ∧ l = kW / T := by
  refine ⟨?_, ?_, by rw [eq_div_iff hT.ne']; exact hl⟩
  · rw [hg, h, izsev, mul_div_cancel_left₀ _ (by positivity)]
  · have e : g / sig = T ^ 4 := by rw [hg, j, mul_div_cancel_left₀ _ sig_pos.ne']
    rw [e, ← Real.rpow_natCast, ← Real.rpow_mul hT.le]; norm_num

example := p3_obrazec (izsev 1 1) 1 1 (j 1) kW (by norm_num) (by norm_num) rfl rfl (by ring)

/-- Primer 3, korak 1: površina Sonca na štiri mesta.
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-povrsina
besedilo: »Površina Sonca: $4\pi R^2 = 4\pi \cdot (6{,}96\cdot10^{8})^2 \approx 6{,}087\cdot10^{18}\,\mathrm{m^2}$.« -/
theorem p3_povrsina : |4 * π * (6.96e8) ^ 2 - 6.087e18| < 0.0005e18 := krog1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, korak 2: gostota toka na površju na štiri mesta (iz zaokrožene in nezaokrožene površine).
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-gostota
besedilo: »Moč na kvadratni meter površja: $j = \dfrac{3{,}85\cdot10^{26}}{6{,}087\cdot10^{18}} \approx 6{,}325\cdot10^{7}\,\mathrm{W/m^2}$.« -/
theorem p3_gostota : |gostota 3.85e26 6.96e8 - 6.325e7| < 0.0005e7 ∧ |(3.85e26 / 6.087e18 : ℝ) - 6.325e7| < 0.0005e7 :=
  ⟨krogdiv (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num), by rw [abs_lt]; norm_num⟩

/-- Primer 3, korak 3: T⁴ = j/σ, na štiri mesta 1,116·10¹⁵ (iz zaokroženega j).
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-deljenje
besedilo: »Delimo s $\sigma$: $\dfrac{j}{\sigma} = \dfrac{6{,}325\cdot10^{7}}{5{,}67\cdot10^{-8}} \approx 1{,}116\cdot10^{15}\,\mathrm{K^4}$.« -/
theorem p3_deljenje : (∀ g T : ℝ, g = j T ↔ T ^ 4 = g / sig) ∧ |6.325e7 / sig - 1.116e15| < 0.0005e15 := by
  refine ⟨fun g T => ?_, by unfold sig; rw [abs_lt]; norm_num⟩
  rw [eq_div_iff sig_pos.ne', j]
  constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: četrti koren je koren korena, na tri mesta 5780.
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-koren
besedilo: »Četrti koren (dvakrat zapored kvadratni koren): $T = \sqrt[4]{1{,}116\cdot10^{15}} \approx 5780\,\mathrm{K}$.« -/
theorem p3_koren (T : ℝ) (hT : 0 ≤ T) (h : T ^ 4 = 1.116e15) : T = √(√1.116e15) ∧ |T - 5780| < 5 := by
  refine ⟨?_, cetrti hT h (by norm_num) (by norm_num) (by norm_num)⟩
  rw [← h, show T ^ 4 = (T ^ 2) ^ 2 by ring, Real.sqrt_sq (by positivity), Real.sqrt_sq hT]

example := p3_koren (√(√1.116e15)) (Real.sqrt_nonneg _) (by
  rw [show (√(√1.116e15)) ^ 4 = ((√(√1.116e15)) ^ 2) ^ 2 by ring, Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt (by norm_num)])

/-- Primer 3, korak 5: vrh sevanja pri 5780 K je na tri mesta 502 nm.
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-preizkus
besedilo: »\lambda_{\max} = \dfrac{2{,}90\cdot10^{-3}}{5780} \approx 5{,}02\cdot10^{-7}\,\mathrm{m}$, to je $502\,\mathrm{nm}$« -/
theorem p3_preizkus (l : ℝ) (h : l * 5780 = kW) : l = 2.90e-3 / 5780 ∧ |l - 5.02e-7| < 0.005e-7 ∧ nm 502 = 5.02e-7 := by
  have e : l = 2.90e-3 / 5780 := by rw [eq_div_iff (by norm_num), h, kW]
  refine ⟨e, by rw [e, abs_lt]; norm_num, by unfold nm; norm_num⟩

example := p3_preizkus (kW / 5780) (by field_simp)

/-- Primer 3, odgovor: iz izseva in polmera sledi temperatura okoli 5780 K (na tri mesta), vrh pri 502 nm.
trditev: FIZ-SS-4/zvezde-in-vesolje#p3-odgovor
besedilo: »površje Sonca ima okoli $5780\,\mathrm{K}$; sevanje je najmočnejše pri $502\,\mathrm{nm}$« -/
theorem p3_odgovor (T l : ℝ) (hT : 0 < T) (h : 3.85e26 = izsev 6.96e8 T) (hl : l * T = kW) : |T - 5780| < 5 ∧ |l - nm 502| < nm 0.5 := by
  have g1 := abs_lt.1 p3_gostota.1
  have hj : gostota 3.85e26 6.96e8 = j T := by rw [gostota, h, izsev, mul_div_cancel_left₀ _ (by positivity)]
  rw [hj, j, sig] at g1
  norm_num at g1
  have hT' : |T - 5779| < 1 := by
    refine cetrti hT.le rfl (by norm_num) ?_ ?_ <;> norm_num <;> linarith
  have h2 := abs_lt.1 hT'
  have hlo : 5778 < T := by linarith
  have hhi : T < 5780 := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  have e : l = kW / T := by rw [eq_div_iff hT.ne']; exact hl
  have a : 501.5e-9 < l := by rw [e, lt_div_iff₀ hT, kW]; norm_num; linarith
  have b : l < 502.5e-9 := by rw [e, div_lt_iff₀ hT, kW]; norm_num; linarith
  norm_num at a b
  unfold nm
  rw [abs_lt]; constructor <;> norm_num <;> linarith

/-- pomozno -/
theorem p3_odgovor_izpolnljivo : ∃ T : ℝ, 0 < T ∧ (3.85e26 : ℝ) = izsev 6.96e8 T ∧ (kW / T) * T = kW ∧ |T - 5780| < 5 := by
  have hx : 0 < 3.85e26 / (4 * π * (6.96e8) ^ 2 * sig) := by have := sig_pos; positivity
  have hT : 0 < √(√(3.85e26 / (4 * π * (6.96e8) ^ 2 * sig))) := Real.sqrt_pos.2 (Real.sqrt_pos.2 hx)
  have h4 : (√(√(3.85e26 / (4 * π * (6.96e8) ^ 2 * sig)))) ^ 4 = 3.85e26 / (4 * π * (6.96e8) ^ 2 * sig) := by
    rw [show ∀ y : ℝ, y ^ 4 = (y ^ 2) ^ 2 from fun y => by ring, Real.sq_sqrt (Real.sqrt_nonneg _), Real.sq_sqrt hx.le]
  have h : (3.85e26 : ℝ) = izsev 6.96e8 (√(√(3.85e26 / (4 * π * (6.96e8) ^ 2 * sig)))) := by
    have := sig_pos
    rw [izsev, j, h4]; field_simp
  exact ⟨_, hT, h, div_mul_cancel₀ _ hT.ne', (p3_odgovor _ _ hT h (div_mul_cancel₀ _ hT.ne')).1⟩

/-! ## Primer 4 -/

/-- Obrazec: iz L·t = Δm·c² (c ≠ 0) sledi Δm; vodika je Δm/0,0071, ker se spremeni 0,71 % mase.
trditev: FIZ-SS-4/zvezde-in-vesolje#p4-obrazec
besedilo: »$E = L t = \Delta m\, c^2$, zato $\Delta m = \dfrac{L t}{c^2}$; nato $m_\mathrm{H} = \dfrac{\Delta m}{0{,}0071}$« -/
theorem p4_obrazec (L t dm c mH : ℝ) (hc : c ≠ 0) (h : L * t = dm * c ^ 2) (hm : dm = 0.71 / 100 * mH) :
    dm = L * t / c ^ 2 ∧ mH = dm / 0.0071 := by
  refine ⟨by rw [eq_div_iff (by positivity)]; exact h.symm, by rw [eq_div_iff (by norm_num), hm]; ring⟩

example := p4_obrazec 0.0071 1 0.0071 1 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, korak 1: energija v eni sekundi pri stalni moči.
trditev: FIZ-SS-4/zvezde-in-vesolje#p4-energija
besedilo: »V eni sekundi Sonce izseva $E = L t = 3{,}85\cdot10^{26}\,\mathrm{J}$.« -/
theorem p4_energija (E L t : ℝ) (h : E = L * t) (hL : L = 3.85e26) (ht : t = 1) : E = 3.85e26 := by rw [h, hL, ht, mul_one]

example := p4_energija 3.85e26 3.85e26 1 (by norm_num) rfl rfl

/-- Primer 4, korak 2.
trditev: FIZ-SS-4/zvezde-in-vesolje#p4-kvadrat
besedilo: »Kvadrat svetlobne hitrosti: $c^2 = (3{,}00\cdot10^{8})^2 = 9{,}00\cdot10^{16}\,\mathrm{m^2/s^2}$.« -/
theorem p4_kvadrat : ((3.00e8) ^ 2 : ℝ) = 9.00e16 := by norm_num

/-- Primer 4: izguba mase 4,28·10⁹ kg (več kot 4 milijone ton) in zliti vodik 6,0·10¹¹ kg (okoli 600 milijonov ton).
trditev: FIZ-SS-4/zvezde-in-vesolje#p4
besedilo: »$\Delta m \approx 4{,}28\cdot10^{9}\,\mathrm{kg}$, več kot štiri milijone ton na sekundo. Zliti vodik: $m_\mathrm{H} \approx 6{,}0\cdot10^{11}\,\mathrm{kg}$, okoli $600$ milijonov ton na sekundo. Sonce« -/
theorem p4 (dm mH : ℝ) (h : 3.85e26 * 1 = dm * (3.00e8) ^ 2) (hm : dm = 0.71 / 100 * mH) :
    |dm - 4.28e9| < 0.005e9 ∧ 4e6 * 1000 < dm ∧ |mH - 6.0e11| < 0.05e11 ∧ |mH / 1000 - 600e6| < 5e6 := by
  obtain ⟨h1, h2⟩ := p4_obrazec 3.85e26 1 dm 3.00e8 mH (by norm_num) h hm
  rw [h2, h1]
  refine ⟨by rw [abs_lt]; norm_num, by norm_num, by rw [abs_lt]; norm_num, by rw [abs_lt]; norm_num⟩

example := p4 (3.85e26 / (3.00e8) ^ 2) (3.85e26 / (3.00e8) ^ 2 / 0.0071) (by norm_num) (by norm_num)

/-! ## Pogoste napake -/

/-- Napaka »rdeča je vroča«: med telesoma z vrhom pri krajši in daljši valovni dolžini (l < l') je toplejše tisto s krajšo.
trditev: FIZ-SS-4/zvezde-in-vesolje#n-rdeca
besedilo: »po Wienovem zakonu toplejše telo seva pri krajši valovni dolžini« -/
theorem n_rdeca (T T' l l' : ℝ) (hl : 0 < l) (h : l < l') (h1 : l * T = kW) (h2 : l' * T' = kW) : T' < T := by
  rw [p1_obrazec l T hl.ne'] at h1
  rw [p1_obrazec l' T' (hl.trans h).ne'] at h2
  rw [h1, h2]; exact div_lt_div_of_pos_left kW_pos hl h

example := n_rdeca kW (kW / 2) 1 2 (by norm_num) (by norm_num) (by ring) (by ring)

/-- Napaka »dvakrat toplejša seva dvakrat več«: pri T > 0 je gostota toka 16-krat večja, ne dvakrat.
trditev: FIZ-SS-4/zvezde-in-vesolje#n-dvakrat
besedilo: »Po Stefanovem zakonu je sorazmerno s $T^4$: dvakrat višja temperatura pomeni $16$-krat večjo gostoto toka.« -/
theorem n_dvakrat (T : ℝ) (hT : 0 < T) : (∀ k, j (k * T) = k ^ 4 * j T) ∧ j (2 * T) = 16 * j T ∧ j (2 * T) ≠ 2 * j T := by
  have hj : 0 < j T := mul_pos sig_pos (by positivity)
  refine ⟨(sestnajstkrat T).2.2.2.2, (sestnajstkrat T).2.2.2.1, ?_⟩
  rw [(sestnajstkrat T).2.2.2.1]; intro h; linarith

example := n_dvakrat 5800 (by norm_num)

/-- Napaka s stopinjami Celzija: 5500 °C je 5773 K; s 5500 je izsev za 18 % premajhen; pri nižji temperaturi t > 0 °C je delež
t⁴/(t + 273)⁴ še manjši, napaka torej večja.
trditev: FIZ-SS-4/zvezde-in-vesolje#n-celzij
besedilo: »Če za površje s $5500\,^\circ\mathrm{C}$ vstaviš $5500$ namesto $5773\,\mathrm{K}$, dobiš pri $T^4$ okoli $18\,\%$ premajhen izsev; pri hladnih telesih je napaka še večja.« -/
theorem n_celzij (R : ℝ) (hR : 0 < R) : (5500 + 273 : ℝ) = 5773 ∧ |(1 - izsev R 5500 / izsev R 5773) - 18 / 100| < 0.5 / 100 ∧
    ∀ t t' : ℝ, 0 < t → t < t' → t ^ 4 / (t + 273) ^ 4 < t' ^ 4 / (t' + 273) ^ 4 := by
  refine ⟨by norm_num, ?_, fun t t' h0 h => ?_⟩
  · have hs := sig_pos
    have e : izsev R 5500 / izsev R 5773 = 5500 ^ 4 / 5773 ^ 4 := by
      unfold izsev j; rw [← mul_assoc, ← mul_assoc]; exact mul_div_mul_left _ _ (by positivity)
    rw [e, abs_lt]; norm_num
  · rw [← div_pow, ← div_pow]
    refine pow_lt_pow_left₀ ?_ (by positivity) (by norm_num)
    rw [div_lt_div_iff₀ (by linarith) (by linarith)]; linarith

example := (n_celzij 1 (by norm_num)).2.2 20 5500 (by norm_num) (by norm_num)

/-- Svetlost na nebu je odvisna od izseva in razdalje: zvezda z izsevom L₁ na razdalji d₁ je svetlejša natanko, če je L₂·d₁² < L₁·d₂²;
šibkejša bližnja je lahko svetlejša od močnejše daljne.
trditev: FIZ-SS-4/zvezde-in-vesolje#n-svetlejsa
besedilo: »Svetlost na nebu je gostota toka $j = \dfrac{L}{4\pi d^2}$, odvisna tudi od razdalje. Bližnja šibka zvezda je lahko na nebu svetlejša od daljne močne.« -/
theorem n_svetlejsa (L₁ L₂ d₁ d₂ : ℝ) (h₁ : 0 < d₁) (h₂ : 0 < d₂) :
    (gostota L₂ d₂ < gostota L₁ d₁ ↔ L₂ * d₁ ^ 2 < L₁ * d₂ ^ 2) ∧
    ∃ A B a b : ℝ, 0 < A ∧ A < B ∧ 0 < a ∧ a < b ∧ gostota B b < gostota A a := by
  have key : ∀ L₁ L₂ d₁ d₂ : ℝ, 0 < d₁ → 0 < d₂ → (gostota L₂ d₂ < gostota L₁ d₁ ↔ L₂ * d₁ ^ 2 < L₁ * d₂ ^ 2) := by
    intro L₁ L₂ d₁ d₂ h₁ h₂
    unfold gostota
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    have hp : 0 < 4 * π := by positivity
    rw [show L₂ * (4 * π * d₁ ^ 2) = 4 * π * (L₂ * d₁ ^ 2) by ring, show L₁ * (4 * π * d₂ ^ 2) = 4 * π * (L₁ * d₂ ^ 2) by ring,
      mul_lt_mul_iff_right₀ hp]
  exact ⟨key _ _ _ _ h₁ h₂, 1, 2, 1, 10, by norm_num, by norm_num, by norm_num, by norm_num,
    (key 1 2 1 10 (by norm_num) (by norm_num)).2 (by norm_num)⟩

example := n_svetlejsa 1 2 1 10 (by norm_num) (by norm_num)

/-- Svetlobno leto je razdalja: svetloba s hitrostjo c jo prepotuje v 365,25 dneva, 9,46·10¹⁵ m.
trditev: FIZ-SS-4/zvezde-in-vesolje#n-svetlobno-leto
besedilo: »Svetlobno leto je razdalja, ki jo svetloba prepotuje v enem letu, $9{,}46\cdot10^{15}\,\mathrm{m}$.« -/
theorem n_svetlobno_leto (t : ℝ) : (299792458 * t = svl ↔ t = 365.25 * 86400) ∧ |svl - 9.46e15| < 0.005e15 := by
  refine ⟨?_, svetlobno_leto.2⟩
  unfold svl
  exact mul_right_inj' (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: Wienov zakon da pri 500 nm (rumeno bela) 5800 K; daljša (rdeča) valovna dolžina pomeni nižjo temperaturo.
trditev: FIZ-SS-4/zvezde-in-vesolje#povzetek-wien
besedilo: »Wienov zakon: $\lambda_{\max} T = k_\mathrm{W}$, $k_\mathrm{W} = 2{,}90\cdot10^{-3}\,\mathrm{m\,K}$; rdeče zvezde so hladne, modre vroče, Sonce ima okoli $5800\,\mathrm{K}$.« -/
theorem povzetek_wien : nm 500 * 5800 = kW ∧ ∀ T T' l l' : ℝ, 0 < l → l < l' → l * T = kW → l' * T' = kW → T' < T := by
  refine ⟨by unfold nm kW; norm_num, fun T T' l l' hl h h1 h2 => n_rdeca T T' l l' hl h h1 h2⟩

example := povzetek_wien.2 kW (kW / 2) 1 2 (by norm_num) (by norm_num) (by ring) (by ring)

/-- Povzetek: Stefanov zakon z zapisano σ; temperatura mora biti v kelvinih: s t v °C (t > 0) bi dobil manj kot s t + 273.
trditev: FIZ-SS-4/zvezde-in-vesolje#povzetek-stefan
besedilo: »Stefanov zakon: $j = \sigma T^4$, $\sigma = 5{,}67\cdot10^{-8}\,\mathrm{W/(m^2\,K^4)}$; $T$ vedno v kelvinih.« -/
theorem povzetek_stefan (T t : ℝ) (ht : 0 < t) : j T = sig * T ^ 4 ∧ sig = 5.67e-8 ∧ j t < j (t + 273) := by
  refine ⟨rfl, rfl, mul_lt_mul_of_pos_left ?_ sig_pos⟩
  exact pow_lt_pow_left₀ (by linarith) ht.le (by norm_num)

example := povzetek_stefan 5773 5500 (by norm_num)

/-- Povzetek: izsev krogle s površino 4πR², Sonce (R = 6,96·10⁸ m, T = 5780 K) na tri mesta 3,85·10²⁶ W; na razdalji d je L/(4πd²).
trditev: FIZ-SS-4/zvezde-in-vesolje#povzetek-izsev
besedilo: »Izsev je vsa izsevana moč: $L = 4\pi R^2 \sigma T^4$; Sonce $3{,}85\cdot10^{26}\,\mathrm{W}$. Na razdalji $d$: $j = \dfrac{L}{4\pi d^2}$.« -/
theorem povzetek_izsev (R T d g : ℝ) (hd : d ≠ 0) (h : g * (4 * π * d ^ 2) = izsev R T) :
    izsev R T = 4 * π * R ^ 2 * sig * T ^ 4 ∧ |izsev 6.96e8 5780 - 3.85e26| < 0.005e26 ∧ g = izsev R T / (4 * π * d ^ 2) := by
  refine ⟨by unfold izsev j; ring, ?_, gostota_toka _ d g hd h⟩
  unfold izsev
  exact krog (by norm_num) (mul_pos sig_pos (by norm_num)) (by unfold j sig; norm_num) (by unfold j sig; norm_num)

example := povzetek_izsev 1 1 1 (izsev 1 1 / (4 * π * 1 ^ 2)) (by norm_num) (by field_simp)

/-- Povzetek razdalj na tri mesta in d = 1/p v parsekih (majhen kot p > 0).
trditev: FIZ-SS-4/zvezde-in-vesolje#povzetek-razdalje
besedilo: »Razdalje: $1\,\mathrm{a.e.} \approx 1{,}50\cdot10^{11}\,\mathrm{m}$, $1$ svetlobno leto $\approx 9{,}46\cdot10^{15}\,\mathrm{m}$, $1\,\mathrm{pc} \approx 3{,}26$ svetlobnega leta; paralaksa $d = 1/p$.« -/
theorem povzetek_razdalje (d p : ℝ) (hp : 0 < p) (h : d * (p * sekunda) = ae) : |ae - 1.50e11| < 0.005e11 ∧ |svl - 9.46e15| < 0.005e15 ∧
    |pc / svl - 3.26| < 0.005 ∧ d / pc = 1 / p :=
  ⟨by unfold ae; rw [abs_lt]; norm_num, svetlobno_leto.2, parsek.2, (paralaksa d p hp h).1⟩

example := povzetek_razdalje pc 1 (by norm_num) (by
  have hs : sekunda ≠ 0 := by unfold sekunda; positivity
  unfold pc; field_simp)

/-! ## Korak za korakom: Sirij -/

/-- Sirij 1: razdalja 2,64 pc = 8,16·10¹⁶ m = 8,6 svetlobnega leta (zaokroženo).
trditev: FIZ-SS-4/zvezde-in-vesolje#sirij-razdalja
besedilo: »Izmerjena paralaksa je $p = 0{,}379''$. Torej $d = 1/0{,}379 \approx 2{,}64\,\mathrm{pc}$, to je $2{,}64 \cdot 3{,}09\cdot10^{16} \approx 8{,}16\cdot10^{16}\,\mathrm{m}$ ali približno $8{,}6$ svetlobnega leta.« -/
theorem sirij_razdalja : |(1 / 0.379 : ℝ) - 2.64| < 0.005 ∧ |(2.64 * 3.09e16 : ℝ) - 8.16e16| < 0.005e16 ∧ |(2.64 * 3.26 : ℝ) - 8.6| < 0.05 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> norm_num

/-- Sirij 2: izsev iz gostote toka in razdalje; okoli 25-krat Sončev.
trditev: FIZ-SS-4/zvezde-in-vesolje#sirij-izsev
besedilo: »Na Zemlji izmerimo od Sirija $j = 1{,}15\cdot10^{-7}\,\mathrm{W/m^2}$. Izsev je $L = 4\pi d^2 j \approx 8{,}37\cdot10^{34}\,\mathrm{m^2} \cdot 1{,}15\cdot10^{-7}\,\mathrm{W/m^2} \approx 9{,}6\cdot10^{27}\,\mathrm{W}$, okoli $25$-krat več kot Sonce.« -/
theorem sirij_izsev (L : ℝ) (h : 1.15e-7 = gostota L 8.16e16) : L = 4 * π * (8.16e16) ^ 2 * 1.15e-7 ∧
    |4 * π * (8.16e16) ^ 2 - 8.37e34| < 0.005e34 ∧ |(8.37e34 * 1.15e-7 : ℝ) - 9.6e27| < 0.05e27 ∧ |L - 9.6e27| < 0.05e27 ∧
    |L / 3.85e26 - 25| < 0.5 := by
  have e := (p2_obrazec L 8.16e16 1.15e-7 (by norm_num)).1 h
  have hL : |L - 9.625e27| < 0.025e27 := by
    rw [e]; exact krog (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  have h2 := abs_lt.1 hL
  norm_num at h2
  refine ⟨e, krog1 (by norm_num) (by norm_num) (by norm_num), by rw [abs_lt]; norm_num, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · rw [abs_lt]; constructor <;> norm_num <;> linarith

example := sirij_izsev (4 * π * (8.16e16) ^ 2 * 1.15e-7) (by unfold gostota; field_simp)

/-- Sirij 3: temperatura iz vrha pri 293 nm, na dve mesti 9900 K.
trditev: FIZ-SS-4/zvezde-in-vesolje#sirij-temperatura
besedilo: »Sirij seva najmočneje pri $293\,\mathrm{nm}$, zato $T = \dfrac{2{,}90\cdot10^{-3}}{2{,}93\cdot10^{-7}} \approx 9900\,\mathrm{K}$.« -/
theorem sirij_temperatura (T : ℝ) (h : nm 293 * T = kW) : T = 2.90e-3 / 2.93e-7 ∧ |T - 9900| < 50 := by
  rw [p1_obrazec _ _ (by unfold nm; norm_num)] at h
  have e : T = 2.90e-3 / 2.93e-7 := by rw [h, kW, nm]; norm_num
  exact ⟨e, by rw [e, abs_lt]; norm_num⟩

example := sirij_temperatura (kW / nm 293) (by unfold nm; field_simp)

/-- Sirij 4: gostota toka na površju pri 9900 K na tri mesta.
trditev: FIZ-SS-4/zvezde-in-vesolje#sirij-gostota
besedilo: »$\sigma T^4 = 5{,}67\cdot10^{-8} \cdot 9900^4 \approx 5{,}45\cdot10^{8}\,\mathrm{W/m^2}$.« -/
theorem sirij_gostota : j 9900 = 5.67e-8 * 9900 ^ 4 ∧ |j 9900 - 5.45e8| < 0.005e8 := by
  unfold j sig; exact ⟨rfl, by rw [abs_lt]; norm_num⟩

/-- Sirij 5: površina je izsev, deljen s σT⁴; iz 4πR² = 1,76·10¹⁹ (R ≥ 0) je R ≈ 1,18·10⁹ m, 1,7 polmera Sonca.
trditev: FIZ-SS-4/zvezde-in-vesolje#sirij-polmer
besedilo: »Površina je $\dfrac{L}{\sigma T^4} = \dfrac{9{,}6\cdot10^{27}}{5{,}45\cdot10^{8}} \approx 1{,}76\cdot10^{19}\,\mathrm{m^2}$. Iz $4\pi R^2$ sledi $R \approx 1{,}18\cdot10^{9}\,\mathrm{m}$, kar je $1{,}7$ polmera Sonca.« -/
theorem sirij_polmer (R r T : ℝ) (hT : 0 < T) (hR : 0 ≤ R) (h : 4 * π * R ^ 2 = 1.76e19) :
    4 * π * r ^ 2 = izsev r T / (sig * T ^ 4) ∧ |(9.6e27 / 5.45e8 : ℝ) - 1.76e19| < 0.005e19 ∧ |R - 1.18e9| < 0.005e9 ∧
    |R / 6.96e8 - 1.7| < 0.05 := by
  have hs := sig_pos
  have hp := pi_pos
  have p1 := pi_gt_d4
  have p2 := pi_lt_d4
  have a : 1.175e9 < R := by
    refine lt_of_pow_lt_pow_left₀ 2 hR ?_
    by_contra hc
    have := mul_le_mul_of_nonneg_left (not_lt.1 hc) (by positivity : 0 ≤ 4 * π)
    rw [h] at this; norm_num at this; linarith
  have b : R < 1.185e9 := by
    refine lt_of_pow_lt_pow_left₀ 2 (by norm_num) ?_
    by_contra hc
    have := mul_le_mul_of_nonneg_left (not_lt.1 hc) (by positivity : 0 ≤ 4 * π)
    rw [h] at this; norm_num at this; linarith
  norm_num at a b
  refine ⟨by unfold izsev j; field_simp, by rw [abs_lt]; norm_num, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> norm_num <;> linarith
  · rw [abs_lt]; constructor <;> norm_num <;> linarith

example := sirij_polmer (√(1.76e19 / (4 * π))) 1 9900 (by norm_num) (Real.sqrt_nonneg _) (by
  rw [Real.sq_sqrt (by positivity)]; field_simp)

/-! ## Preveri se -/

/-- Kviz 1: toplejše telo ima krajšo valovno dolžino vrha.
trditev: FIZ-SS-4/zvezde-in-vesolje#k1-pipa
besedilo: »Po Wienovem zakonu ima toplejše telo krajšo $\lambda_{\max}$« -/
theorem k1_pipa (T T' : ℝ) (hT : 0 < T) (h : T < T') : kW / T' < kW / T := div_lt_div_of_pos_left kW_pos hT h

example := k1_pipa 3500 12000 (by norm_num) (by norm_num)

/-- Kviz 1: λ_max·T = k_W; višja temperatura natanko tedaj, ko je valovna dolžina krajša (vse pozitivno).
trditev: FIZ-SS-4/zvezde-in-vesolje#k1
besedilo: »Wienov zakon: $\lambda_{\max} T = k_\mathrm{W}$. Višja temperatura pomeni krajšo valovno dolžino, od rdeče proti modri.« -/
theorem k1 (T T' l l' : ℝ) (hT : 0 < T) (hT' : 0 < T') (h1 : l * T = kW) (h2 : l' * T' = kW) : T < T' ↔ l' < l := by
  have e1 : l = kW / T := by rw [eq_div_iff hT.ne']; exact h1
  have e2 : l' = kW / T' := by rw [eq_div_iff hT'.ne']; exact h2
  rw [e1, e2, div_lt_div_iff_of_pos_left kW_pos hT' hT]

example := k1 1 2 kW (kW / 2) (by norm_num) (by norm_num) (by ring) (by ring)

/-- Kviz 2: stokrat dlje je gostota toka 10 000-krat manjša; zvezda s k-krat večjim izsevom (k < 10 000) in stokrat dlje je na nebu
šibkejša (L, d > 0).
trditev: FIZ-SS-4/zvezde-in-vesolje#k2
besedilo: »$j = \dfrac{L}{4\pi d^2}$: stokrat dlje pomeni $10\,000$-krat manjšo gostoto toka, kar premaga nekaj tisočkrat večji izsev Rigela.« -/
theorem k2 (L d k : ℝ) (hL : 0 < L) (hd : 0 < d) (hk : k < 10000) :
    gostota L (100 * d) = gostota L d / 10000 ∧ gostota (k * L) (100 * d) < gostota L d := by
  refine ⟨by rw [(stirikrat_manjsa L d).2]; norm_num, ?_⟩
  rw [(n_svetlejsa L (k * L) d (100 * d) hd (by positivity)).1]
  have := mul_pos hL (pow_pos hd 2)
  nlinarith

example := k2 1 1 5000 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz 3: za x svetlobnih let potrebuje svetloba x let (leto je 365,25 dneva), za 4,2 svetlobnega leta 4,2 leta.
trditev: FIZ-SS-4/zvezde-in-vesolje#k3
besedilo: »Svetlobno leto je razdalja, ki jo svetloba prepotuje v letu. Za $4{,}2$ svetlobnega leta potrebuje $4{,}2$ leta, zato vidimo, kar se je zgodilo takrat.« -/
theorem k3 (x t : ℝ) : (299792458 * (t * (365.25 * 86400)) = x * svl ↔ t = x) ∧
    (299792458 * (t * (365.25 * 86400)) = 4.2 * svl ↔ t = 4.2) := by
  have key : ∀ x : ℝ, 299792458 * (t * (365.25 * 86400)) = x * svl ↔ t = x := fun x => by
    have hs : svl ≠ 0 := by unfold svl; norm_num
    rw [show 299792458 * (t * (365.25 * 86400)) = t * svl by unfold svl; ring]
    exact mul_left_inj' hs
  exact ⟨key x, key 4.2⟩

/-- Kviz 4: dvakrat večji izsev bi bil pri sorazmernosti s T; po Stefanovem zakonu je sorazmeren s T⁴.
trditev: FIZ-SS-4/zvezde-in-vesolje#k4-dvakrat
besedilo: »To bi veljalo, če bi bil izsev sorazmeren s $T$. Po Stefanovem zakonu je sorazmeren s $T^4$.« -/
theorem k4_dvakrat (R T : ℝ) (hR : 0 < R) (hT : 0 < T) : (∀ c : ℝ, c * (2 * T) = 2 * (c * T)) ∧ (∀ k, izsev R (k * T) = k ^ 4 * izsev R T) ∧
    izsev R (2 * T) ≠ 2 * izsev R T := by
  have h : ∀ k, izsev R (k * T) = k ^ 4 * izsev R T := fun k => by unfold izsev j; ring
  have hp : 0 < izsev R T := mul_pos (by positivity) (mul_pos sig_pos (by positivity))
  refine ⟨fun c => by ring, h, ?_⟩
  rw [h]; intro e; linarith

example := k4_dvakrat 1 5800 (by norm_num) (by norm_num)

/-- Kviz 4: pri enakem polmeru in dvakratni temperaturi je izsev 16-krat večji.
trditev: FIZ-SS-4/zvezde-in-vesolje#k4
besedilo: »$L = 4\pi R^2 \sigma T^4$; pri enakem $R$ je razmerje $2^4 = 16$.« -/
theorem k4 (R T : ℝ) : izsev R T = 4 * π * R ^ 2 * sig * T ^ 4 ∧ izsev R (2 * T) = 2 ^ 4 * izsev R T ∧ (2 ^ 4 : ℝ) = 16 := by
  unfold izsev j; exact ⟨by ring, by ring, by norm_num⟩

/-- Kviz 5: s 2,9·10⁻⁶ m bi dobil 1000 K; 290 nm je 2,9·10⁻⁷ m.
trditev: FIZ-SS-4/zvezde-in-vesolje#k5-potenca
besedilo: »Tako dobiš, če $290\,\mathrm{nm}$ zapišeš kot $2{,}9\cdot10^{-6}\,\mathrm{m}$. Pravilno je $2{,}9\cdot10^{-7}\,\mathrm{m}$.« -/
theorem k5_potenca : kW / 2.9e-6 = 1000 ∧ nm 290 = 2.9e-7 ∧ nm 290 * 1000 ≠ kW := by unfold kW nm; norm_num

/-- Kviz 5: 8,4·10⁻¹⁰ je produkt k_W·λ; temperatura je količnik.
trditev: FIZ-SS-4/zvezde-in-vesolje#k5-produkt
besedilo: »To je produkt $k_\mathrm{W} \cdot \lambda_{\max}$. Temperaturo dobiš z deljenjem, $T = k_\mathrm{W}/\lambda_{\max}$.« -/
theorem k5_produkt (T : ℝ) (h : nm 290 * T = kW) : |kW * nm 290 - 8.4e-10| < 0.05e-10 ∧ T = kW / nm 290 ∧ T ≠ kW * nm 290 := by
  rw [p1_obrazec _ _ (by unfold nm; norm_num)] at h
  refine ⟨by unfold kW nm; rw [abs_lt]; norm_num, h, by rw [h]; unfold kW nm; norm_num⟩

example := k5_produkt (kW / nm 290) (by unfold nm; field_simp)

/-- Kviz 5: temperatura zvezde z vrhom pri 290 nm.
trditev: FIZ-SS-4/zvezde-in-vesolje#k5
besedilo: »$T = \dfrac{2{,}90\cdot10^{-3}\,\mathrm{m\,K}}{2{,}90\cdot10^{-7}\,\mathrm{m}} = 10\,000\,\mathrm{K}$« -/
theorem k5 (T : ℝ) (h : nm 290 * T = kW) : T = 2.90e-3 / 2.90e-7 ∧ (2.90e-3 / 2.90e-7 : ℝ) = 10000 := by
  rw [p1_obrazec _ _ (by unfold nm; norm_num)] at h
  exact ⟨by rw [h]; unfold kW nm; norm_num, by norm_num⟩

example := k5 (kW / nm 290) (by unfold nm; field_simp)

/-- Kviz 6: 1,48·10⁶ je obrnjeni količnik T/k_W.
trditev: FIZ-SS-4/zvezde-in-vesolje#k6-obrnjeno
besedilo: »Formulo si obrnil: $\lambda_{\max} = \dfrac{k_\mathrm{W}}{T}$.« -/
theorem k6_obrnjeno (l : ℝ) (h : l * 4300 = kW) : |4300 / kW - 1.48e6| < 0.005e6 ∧ l = kW / 4300 ∧ l ≠ 4300 / kW := by
  have e : l = kW / 4300 := by rw [eq_div_iff (by norm_num)]; exact h
  refine ⟨by unfold kW; rw [abs_lt]; norm_num, e, by rw [e]; unfold kW; norm_num⟩

example := k6_obrnjeno (kW / 4300) (by field_simp)

/-- Kviz 6: 6,74·10⁻⁷ m je 674 nm.
trditev: FIZ-SS-4/zvezde-in-vesolje#k6-metri
besedilo: »To je valovna dolžina v metrih. Pretvori jo v nanometre: $1\,\mathrm{m} = 10^{9}\,\mathrm{nm}$.« -/
theorem k6_metri : (1 : ℝ) = nm 1e9 ∧ (6.74e-7 : ℝ) = nm 674 := by unfold nm; norm_num

/-- Kviz 6: vrh sevanja Arkturja na tri mesta; pri nižji temperaturi od Sončeve je valovna dolžina daljša.
trditev: FIZ-SS-4/zvezde-in-vesolje#k6
besedilo: »$\lambda_{\max} = \dfrac{k_\mathrm{W}}{T} = \dfrac{2{,}90\cdot10^{-3}\,\mathrm{m\,K}}{4300\,\mathrm{K}} \approx 6{,}74\cdot10^{-7}\,\mathrm{m} = 674\,\mathrm{nm}$. Arktur je hladnejši od Sonca, zato je njegov vrh pri daljši valovni dolžini.« -/
theorem k6 (l : ℝ) (h : l * 4300 = kW) : l = 2.90e-3 / 4300 ∧ |l - 6.74e-7| < 0.005e-7 ∧ (6.74e-7 : ℝ) = nm 674 ∧ kW / 5800 < l := by
  have e : l = 2.90e-3 / 4300 := by rw [eq_div_iff (by norm_num), h, kW]
  refine ⟨e, by rw [e, abs_lt]; norm_num, by unfold nm; norm_num, by rw [e]; unfold kW; norm_num⟩

example := k6 (kW / 4300) (by field_simp)

/-- Kviz 7: 4 je razdalja v parsekih (1/0,25), svetlobnih let pa je 4 · 3,26.
trditev: FIZ-SS-4/zvezde-in-vesolje#k7-parseki
besedilo: »To je razdalja v parsekih. Pretvori jo: $1\,\mathrm{pc} = 3{,}26$ svetlobnega leta.« -/
theorem k7_parseki : (1 / 0.25 : ℝ) = 4 ∧ |pc / svl - 3.26| < 0.005 ∧ |4 * (pc / svl) - 4| > 9 := by
  have h := abs_lt.1 parsek.2
  refine ⟨by norm_num, parsek.2, ?_⟩
  rw [gt_iff_lt, lt_abs]; left; linarith

/-- Kviz 7: 0,25 · 3,26 = 0,815 je napačen račun; razdalja je 1/p.
trditev: FIZ-SS-4/zvezde-in-vesolje#k7-mnozenje
besedilo: »Paralakso si pomnožil s $3{,}26$. Najprej izračunaj razdaljo $d = 1/p$ v parsekih.« -/
theorem k7_mnozenje (d : ℝ) (h : d * (0.25 * sekunda) = ae) : (0.25 * 3.26 : ℝ) = 0.815 ∧ d / pc = 1 / 0.25 ∧ (1 / 0.25 * 3.26 : ℝ) ≠ 0.815 :=
  ⟨by norm_num, (paralaksa d 0.25 (by norm_num) h).1, by norm_num⟩

example := k7_mnozenje (4 * pc) (by
  have hs : sekunda ≠ 0 := by unfold sekunda; positivity
  unfold pc; field_simp; norm_num; ring)

/-- Kviz 7: 4 : 3,26 ≈ 1,23 je napačen račun; parsek je več kot svetlobno leto, zato je število svetlobnih let večje.
trditev: FIZ-SS-4/zvezde-in-vesolje#k7-deljenje
besedilo: »Parseke si delil s $3{,}26$. En parsek je več kot eno svetlobno leto, zato množiš.« -/
theorem k7_deljenje : |(4 / 3.26 : ℝ) - 1.23| < 0.005 ∧ svl < pc ∧ (4 / 3.26 : ℝ) < 4 ∧ (4 : ℝ) < 4 * 3.26 := by
  refine ⟨by rw [abs_lt]; norm_num, lt_trans ?_ pc_meji.1, by norm_num, by norm_num⟩
  unfold svl; norm_num

/-- Kviz 7: 4 pc je na desetinko 13,0 svetlobnega leta.
trditev: FIZ-SS-4/zvezde-in-vesolje#k7
besedilo: »$d = \dfrac{1}{0{,}25} = 4\,\mathrm{pc}$, to je $4 \cdot 3{,}26 \approx 13{,}0$ svetlobnega leta.« -/
theorem k7 (d : ℝ) (h : d * (0.25 * sekunda) = ae) : d / pc = 1 / 0.25 ∧ (1 / 0.25 : ℝ) = 4 ∧ |(4 * 3.26 : ℝ) - 13.0| < 0.05 :=
  ⟨(paralaksa d 0.25 (by norm_num) h).1, by norm_num, by rw [abs_lt]; norm_num⟩

example := k7 (4 * pc) (by
  have hs : sekunda ≠ 0 := by unfold sekunda; positivity
  unfold pc; field_simp; norm_num; ring)

end Evklid.Lekcije.FIZ_SS_4.ZvezdeInVesolje
