/-
vir: content/lessons/KEM-OS-8/nekovine.md
sha256: 0038014ee33d2c6b4ed9ef2f6ec833d06862008b00d52184e1ed0799fa14b97d
Model: razporeditev elektronov po lupinah (2, 8, 8, …) za prvih 20 elementov; do 3 zunanje elektrone atom odda, od 5 naprej sprejme
manjkajoče do osem (pravilo osmih je privzeto). Ionska spojina je `Enota`: vsota nabojev 0 v najmanjšem celem razmerju. Zrak: prostornina
sobe je a · b · c, argona je 0,93 odstotka prostornine, 1 m³ = 1000 L. Mase 1 L plinov so podatki tabele; lažji plin ima manjšo maso litra.
Ni v Leanu: agregatna stanja, barve, dvoatomne molekule elementov, reaktivnost in njeno spreminjanje po skupini, uporaba, gorljivost,
strupenost, imena, zgodbe, simulacija.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.Nekovine

/-- Razporeditev `e` elektronov po lupinah K, L, M, N: v prvo gresta največ 2, v drugo in tretjo največ 8, ostali v četrto
(velja za prvih 20 elementov). -/
def lupine (e : ℕ) : List ℕ := [min e 2, min (e - 2) 8, min (e - 10) 8, e - 18].filter (0 < ·)

/-- Število zunanjih elektronov: elektroni v zadnji zasedeni lupini. -/
def zunanji (e : ℕ) : ℕ := (lupine e).getLastD 0

/-- Skupina prvih 20 elementov (podatek: lega v periodnem sistemu). -/
def skupina (z : ℕ) : ℕ :=
  [0, 1, 18, 1, 2, 13, 14, 15, 16, 17, 18, 1, 2, 13, 14, 15, 16, 17, 18, 1, 2].getD z 0

/-- Perioda prvih 20 elementov (podatek: vrstica v periodnem sistemu). -/
def perioda (z : ℕ) : ℕ := if z ≤ 2 then 1 else if z ≤ 10 then 2 else if z ≤ 18 then 3 else 4


/-- Število elektronov v ionu elementa z vrstnim številom `z` (pravilo lekcije). -/
def ionE (z : ℕ) : ℕ := if zunanji z ≤ 3 then z - zunanji z else z + (8 - zunanji z)

/-- Naboj iona elementa z vrstnim številom `z`. -/
def nabojIona (z : ℕ) : ℤ := z - ionE z

/-- Formulska enota iz `x` kationov z nabojem `k` in `y` anionov z nabojem `a`: vsota nabojev je 0, razmerje je okrajšano. -/
def Enota (k a : ℤ) (x y : ℕ) : Prop := 0 < x ∧ 0 < y ∧ x * k + y * a = 0 ∧ x.Coprime y

/-- Naboja `p` in `-q` dasta natanko indeksa `q` in `p`, okrajšana z največjim skupnim deliteljem.
pomozno -/
theorem krizno (p q : ℕ) (hp : 0 < p) (hq : 0 < q) (x y : ℕ) :
    Enota p (-q) x y ↔ x = q / Nat.gcd p q ∧ y = p / Nat.gcd p q := by
  have hg : 0 < Nat.gcd p q := Nat.gcd_pos_of_pos_left _ hp
  obtain ⟨p', hp'⟩ := Nat.gcd_dvd_left p q
  obtain ⟨q', hq'⟩ := Nat.gcd_dvd_right p q
  have e1 : p / Nat.gcd p q = p' := Nat.div_eq_of_eq_mul_right hg hp'
  have e2 : q / Nat.gcd p q = q' := Nat.div_eq_of_eq_mul_right hg hq'
  have hc : Nat.Coprime p' q' := by
    have := Nat.coprime_div_gcd_div_gcd hg
    rwa [e1, e2] at this
  have h0 : ((x : ℤ) * p + y * (-q) = 0) ↔ x * p' = y * q' := by
    constructor
    · intro h
      have h1 : x * p = y * q := by zify; linarith
      apply Nat.eq_of_mul_eq_mul_left hg
      calc Nat.gcd p q * (x * p') = x * (Nat.gcd p q * p') := by ring
        _ = y * (Nat.gcd p q * q') := by rw [← hp', ← hq', h1]
        _ = Nat.gcd p q * (y * q') := by ring
    · intro h
      have h1 : x * p = y * q :=
        calc x * p = x * (Nat.gcd p q * p') := by rw [← hp']
          _ = Nat.gcd p q * (x * p') := by ring
          _ = Nat.gcd p q * (y * q') := by rw [h]
          _ = y * (Nat.gcd p q * q') := by ring
          _ = y * q := by rw [← hq']
      zify at h1; linarith
  rw [e1, e2, Enota, h0]
  constructor
  · rintro ⟨-, -, h, hxy⟩
    have a1 : x ∣ q' := hxy.dvd_of_dvd_mul_left (Dvd.intro p' h)
    have a2 : q' ∣ x := hc.symm.dvd_of_dvd_mul_right (Dvd.intro_left y h.symm)
    have b1 : y ∣ p' := hxy.symm.dvd_of_dvd_mul_left (Dvd.intro q' h.symm)
    have b2 : p' ∣ y := hc.dvd_of_dvd_mul_right (Dvd.intro_left x h)
    exact ⟨Nat.dvd_antisymm a1 a2, Nat.dvd_antisymm b1 b2⟩
  · rintro ⟨rfl, rfl⟩
    refine ⟨Nat.pos_of_ne_zero fun h => ?_, Nat.pos_of_ne_zero fun h => ?_, Nat.mul_comm _ _, hc.symm⟩
    · rw [h] at hq'; omega
    · rw [h] at hp'; omega

/-- Soba 5 m × 4 m × 2,5 m ima 50 m³ zraka.
trditev: KEM-OS-8/nekovine#soba
besedilo: »Tvoja soba je dolga $5\,\mathrm{m}$, široka $4\,\mathrm{m}$ in visoka $2{,}5\,\mathrm{m}$, torej je v njej $50\,\mathrm{m^3}$ zraka.« -/
theorem soba : (5 * 4 * 2.5 : ℝ) = 50 := by norm_num

/-- Argona je 0,465 m³ (pod pol kubičnega metra, manjka 0,035), to je 465 L.
trditev: KEM-OS-8/nekovine#argon-v-sobi
besedilo: »To je skoraj pol kubičnega metra, okoli $465$ litrov« -/
theorem argon_v_sobi : (50 * (0.93 / 100) : ℝ) = 0.465 ∧ (0.465 : ℝ) < 0.5 ∧ (0.5 - 0.465 : ℝ) = 0.035 ∧
    (0.465 * 1000 : ℝ) = 465 := by norm_num

/-- Vrstica tabele: Li, Na, K imajo 1 zunanji elektron, F in Cl 7.
trditev: KEM-OS-8/nekovine#tabela-zunanji
besedilo: »| zunanji elektroni | $1$ | $7$ |« -/
theorem tabela_zunanji : (zunanji 3 = 1 ∧ zunanji 11 = 1 ∧ zunanji 19 = 1) ∧ zunanji 9 = 7 ∧ zunanji 17 = 7 := by decide

/-- Vrstica tabele: atom Li, Na, K z enim elektronom manj ima polno lupino (pri Li dva), atom F, Cl z enim več osem.
trditev: KEM-OS-8/nekovine#tabela-oddaja
besedilo: »| kaj atom naredi | odda $1$ elektron | sprejme $1$ elektron |« -/
theorem tabela_oddaja : (ionE 3 + 1 = 3 ∧ ionE 11 + 1 = 11 ∧ ionE 19 + 1 = 19) ∧ (ionE 9 = 9 + 1 ∧ ionE 17 = 17 + 1) ∧
    zunanji (ionE 3) = 2 ∧ zunanji (ionE 11) = 8 ∧ zunanji (ionE 19) = 8 ∧ zunanji (ionE 9) = 8 ∧ zunanji (ionE 17) = 8 := by decide

/-- Vrstica tabele: naboj iona je 1+ v 1. skupini (Li, Na, K) in 1− v 17. skupini (F, Cl).
trditev: KEM-OS-8/nekovine#tabela-naboj
besedilo: »| naboj iona | $1+$ (npr. $\mathrm{Na^+}$) | $1-$ (npr. $\mathrm{Cl^-}$) |« -/
theorem tabela_naboj : (nabojIona 3 = 1 ∧ nabojIona 11 = 1 ∧ nabojIona 19 = 1) ∧ nabojIona 9 = -1 ∧ nabojIona 17 = -1 := by decide

/-- Fluor: 7 zunanjih elektronov, ion F⁻, z Na⁺ edina formula NaF.
trditev: KEM-OS-8/nekovine#fluor
besedilo: »Ima $7$ zunanjih elektronov, sprejme enega in postane ion $\mathrm{F^-}$, z ionom $\mathrm{Na^+}$ pa tvori natrijev fluorid $\mathrm{NaF}$« -/
theorem fluor (x y : ℕ) : zunanji 9 = 7 ∧ ionE 9 = 9 + 1 ∧ nabojIona 9 = -1 ∧
    (Enota (nabojIona 11) (nabojIona 9) x y ↔ x = 1 ∧ y = 1) := by
  have h1 : nabojIona 11 = 1 := by decide
  have h2 : nabojIona 9 = -1 := by decide
  rw [h1, h2]
  exact ⟨by decide, by decide, rfl, by simpa using krizno 1 1 (by norm_num) (by norm_num) x y⟩

/-- Neon ima zapolnjeno zunanjo lupino (8 elektronov).
trditev: KEM-OS-8/nekovine#neon
besedilo: »Neon ima zapolnjeno zunanjo lupino« -/
theorem neon : zunanji 10 = 8 ∧ lupine 10 = [2, 8] := by decide

/-- Pravilo za elemente od 3 do 20 v skupinah 13 do 18. Helij (skupina 18, 2 zunanja elektrona) je izjema.
trditev: KEM-OS-8/nekovine#skupina-pravilo
besedilo: »Pri skupinah 13 do 18 (razen pri heliju): število zunanjih elektronov = številka skupine $- 10$.« -/
theorem skupina_pravilo : (∀ z ∈ List.range' 3 18, 13 ≤ skupina z → (zunanji z : ℤ) = skupina z - 10) ∧
    skupina 2 = 18 ∧ zunanji 2 = 2 := by decide

example := skupina_pravilo.1 17 (by decide) (by decide)

/-- Klor: 17 - 10 = 7, do osmih manjka eden.
trditev: KEM-OS-8/nekovine#primer1-klor
besedilo: »Klor: $17 - 10 = 7$ zunanjih elektronov. Do osmih manjka eden« -/
theorem primer1_klor : 17 - 10 = 7 ∧ skupina 17 = 17 ∧ zunanji 17 = 7 ∧ 8 - zunanji 17 = 1 := by decide

/-- Argon: 18 - 10 = 8, lupina je zapolnjena.
trditev: KEM-OS-8/nekovine#primer1-argon
besedilo: »Argon: $18 - 10 = 8$ zunanjih elektronov. Lupina je zapolnjena« -/
theorem primer1_argon : 18 - 10 = 8 ∧ skupina 18 = 18 ∧ zunanji 18 = 8 ∧ lupine 18 = [2, 8, 8] := by decide

/-- V formulski enoti je vsota nabojev 0; halogen z nabojem 1− da ob kationu `k`+ natanko `k` anionov na en kation.
trditev: KEM-OS-8/nekovine#pravilo-naboj
besedilo: »V formuli ionske spojine je vsota nabojev $0$« -/
theorem pravilo_naboj (k : ℕ) (hk : 0 < k) (x y : ℕ) :
    (Enota k (-1) x y → (x : ℤ) * k + y * (-1) = 0) ∧ (Enota k (-1) x y ↔ x = 1 ∧ y = k) :=
  ⟨fun h => h.2.2.1, by simpa using krizno k 1 hk (by norm_num) x y⟩

example := pravilo_naboj 2 (by norm_num) 1 2
example := (pravilo_naboj 2 (by norm_num) 1 2).1 (by unfold Enota; decide)

/-- Natrij odda 1 elektron (1+), magnezij 2 (2+).
trditev: KEM-OS-8/nekovine#primer2-kationa
besedilo: »Natrij odda $1$ elektron: $\mathrm{Na^+}$. Magnezij odda $2$: $\mathrm{Mg^{2+}}$.« -/
theorem primer2_kationa : (ionE 11 + 1 = 11 ∧ nabojIona 11 = 1) ∧ ionE 12 + 2 = 12 ∧ nabojIona 12 = 2 := by decide

/-- Klor sprejme 1 elektron (1−).
trditev: KEM-OS-8/nekovine#primer2-klorid
besedilo: »Klor sprejme $1$ elektron: kloridni ion $\mathrm{Cl^-}$.« -/
theorem primer2_klorid : ionE 17 = 17 + 1 ∧ nabojIona 17 = -1 := by decide

/-- Natrijev klorid: vsota nabojev 0, edina formulska enota je NaCl.
trditev: KEM-OS-8/nekovine#primer2-nacl
besedilo: »Natrijev klorid: $(+1) + (-1) = 0$, zato je formula $\mathrm{NaCl}$.« -/
theorem primer2_nacl (x y : ℕ) : (1 + (-1) : ℤ) = 0 ∧ (Enota 1 (-1) x y ↔ x = 1 ∧ y = 1) :=
  ⟨by norm_num, by simpa using krizno 1 1 (by norm_num) (by norm_num) x y⟩

/-- Magnezijev klorid: 2 + 2 · (-1) = 0, edina formulska enota je MgCl₂.
trditev: KEM-OS-8/nekovine#primer2-mgcl2
besedilo: »Magnezijev klorid: en $\mathrm{Mg^{2+}}$ potrebuje dva $\mathrm{Cl^-}$, saj $(+2) + 2 \cdot (-1) = 0$. Formula je $\mathrm{MgCl_2}$.« -/
theorem primer2_mgcl2 (x y : ℕ) : (2 + 2 * (-1) : ℤ) = 0 ∧ (Enota 2 (-1) x y ↔ x = 1 ∧ y = 2) :=
  ⟨by norm_num, by simpa using krizno 2 1 (by norm_num) (by norm_num) x y⟩

/-- Primer 2, odgovor: naboji ionov in obe formuli iz atomskih števil 11, 12 in 17.
trditev: KEM-OS-8/nekovine#primer2-odgovor
besedilo: »ioni so $\mathrm{Na^+}$, $\mathrm{Mg^{2+}}$ in $\mathrm{Cl^-}$, formuli pa $\mathrm{NaCl}$ in $\mathrm{MgCl_2}$« -/
theorem primer2_odgovor (x y : ℕ) : nabojIona 11 = 1 ∧ nabojIona 12 = 2 ∧ nabojIona 17 = -1 ∧
    (Enota (nabojIona 11) (nabojIona 17) x y ↔ x = 1 ∧ y = 1) ∧ (Enota (nabojIona 12) (nabojIona 17) x y ↔ x = 1 ∧ y = 2) := by
  have h1 : nabojIona 11 = 1 := by decide
  have h2 : nabojIona 12 = 2 := by decide
  have h3 : nabojIona 17 = -1 := by decide
  rw [h1, h2, h3]
  exact ⟨rfl, rfl, rfl, (primer2_nacl x y).2, (primer2_mgcl2 x y).2⟩

/-- Plin je lažji od zraka natanko tedaj, ko je n = m_zrak / m_plin večji od 1; n · m_plin je masa zraka.
trditev: KEM-OS-8/nekovine#lazji
besedilo: »Plin je lažji od zraka, če ima $1\,\mathrm{L}$ plina manjšo maso kot $1\,\mathrm{L}$ zraka. Kolikokrat je lažji: $n = \dfrac{m_\mathrm{zrak}}{m_\mathrm{plin}}$.« -/
theorem lazji (z p : ℝ) (hp : 0 < p) : (p < z ↔ 1 < z / p) ∧ z / p * p = z :=
  ⟨by rw [lt_div_iff₀ hp, one_mul], by field_simp⟩

example := lazji 1.20 0.17 (by norm_num)

/-- Od plinov v tabeli sta lažja od zraka le vodik in helij, argon in klor sta težja.
trditev: KEM-OS-8/nekovine#primer3-lazja
besedilo: »Lažja od zraka sta le vodik ($0{,}08\,\mathrm{g}$) in helij ($0{,}17\,\mathrm{g}$). Argon in klor sta težja« -/
theorem primer3_lazja : (0.08 : ℝ) < 1.20 ∧ (0.17 : ℝ) < 1.20 ∧ (1.20 : ℝ) < 1.66 ∧ (1.20 : ℝ) < 2.95 := by norm_num

/-- Helij: 1,20 / 0,17 je na desetinko 7,1, na celo 7.
trditev: KEM-OS-8/nekovine#primer3-helij
besedilo: »$n = \dfrac{1{,}20}{0{,}17} \approx 7{,}1$: helij je približno $7$-krat lažji od zraka.« -/
theorem primer3_helij : |(1.20 / 0.17 : ℝ) - 7.1| < 0.05 ∧ |(1.20 / 0.17 : ℝ) - 7| < 0.5 := by
  constructor <;> norm_num [abs_lt]

/-- Argon je težji od zraka, zato trditev »vsi žlahtni plini so lažji« ne drži.
trditev: KEM-OS-8/nekovine#argon-tezji
besedilo: »Liter argona ima maso $1{,}66\,\mathrm{g}$, liter zraka $1{,}20\,\mathrm{g}$« -/
theorem argon_tezji : (1.20 : ℝ) < 1.66 ∧ ¬ ∀ m ∈ [(0.17 : ℝ), 1.66], m < 1.20 := by
  refine ⟨by norm_num, fun h => ?_⟩
  have := h 1.66 (by simp)
  norm_num at this

/-- 1,86 so kubični metri; 1 m³ je 1000 L, zato je to 1860 L in ne okoli 2 L.
trditev: KEM-OS-8/nekovine#kviz-kubicni
besedilo: »Dobil si $1{,}86$, a to so kubični metri. En kubični meter je $1000\,\mathrm{L}$.« -/
theorem kviz_kubicni (L m3 : ℝ) (h : m3 = 1000 * L) : 1.86 * m3 = 1860 * L ∧ (200 * 0.0093 : ℝ) = 1.86 := by
  refine ⟨by rw [h]; ring, by norm_num⟩

example := kviz_kubicni 1 1000 (by norm_num)

/-- Brez deljenja s 100 pride 186 000 L; 0,93 odstotka je 0,0093.
trditev: KEM-OS-8/nekovine#kviz-stotine
besedilo: »Pozabil si deliti s $100$: $0{,}93\,\%$ je $0{,}0093$, ne $0{,}93$.« -/
theorem kviz_stotine : (0.93 / 100 : ℝ) = 0.0093 ∧ (0.0093 : ℝ) ≠ 0.93 ∧ (200 * 0.93 * 1000 : ℝ) = 186000 := by norm_num

/-- 1,86 m³ = 1860 L, na stotice zaokroženo 1900 L.
trditev: KEM-OS-8/nekovine#kviz-argon
besedilo: »$200 \cdot 0{,}0093 = 1{,}86\,\mathrm{m^3}$, kar je $1860\,\mathrm{L}$, približno $1900\,\mathrm{L}$.« -/
theorem kviz_argon : (200 * 0.0093 : ℝ) = 1.86 ∧ (1.86 * 1000 : ℝ) = 1860 ∧ |(1860 : ℝ) - 1900| < 50 := by
  refine ⟨by norm_num, by norm_num, by norm_num [abs_lt]⟩

end Evklid.Lekcije.KEM_OS_8.Nekovine
