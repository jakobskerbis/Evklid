/-
vir: content/lessons/FIZ-SS-4/jedrske-reakcije-in-reaktor.md
sha256: 332e8c2346f7d628d027c89e3b79bc3235789d6ccabd0777be0f80f60c787d69
Model: delec je par (A, Z) celih števil (masno, vrstno število; elektron je (0, −1), nevtron (1, 0), antinevtrino (0, 0)); reakcija je `Ohrani levo desno`: enaki vsoti A in enaki
vsoti Z (ohranitvena zakona sta privzeta). Mase so realna števila v u, energije v MeV (`Wr` = Δm · 931,5) ali v J, kjer piše. Atomska masa je masa jedra + Z mas elektrona
(vezava elektronov je zanemarjena). Za »1 u = 931,5 MeV« je c = 299792458 m/s in 1 MeV = 1,602177·10⁻¹³ J (točnejši vrednosti kot v podatkih primerov). Verižna reakcija:
N (n + 1) = k · N n. Pri zaokroženih vrednostih so dokazane meje, ki ustrezajo zapisanim mestom; vrednosti, izračunane natanko, so z »=«.
Ni v Leanu: da reakcije res potečejo in da ohranitveni zakoni veljajo (izkušnja), energija, ki jo odnese foton gama (izreki štejejo le kinetično energijo), 2 ali 3 nevtroni pri cepitvi, moderator, kontrolne palice in bor kot vpijalci, obogatitev, tlak in
temperatura vode, zgradba elektrarne, zveza velikosti kosa s k (dokazano je le razmerje površina/prostornina krogle), antinevtrino in spekter elektronov, izmerjenih 5,49 MeV,
atomski masi polonija in svinca (v lekciji nista dani), trajanje generacije, zgodbe, risba elektrarne, simulacija.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace Evklid.Lekcije.FIZ_SS_4.JedrskeReakcijeInReaktor

open Filter Topology

/-! ## Osnove -/

/-- Ohranitev števila nukleonov (A) in naboja (Z): vsoti na obeh straneh sta enaki. -/
def Ohrani (levo desno : List (ℤ × ℤ)) : Prop :=
  (levo.map Prod.fst).sum = (desno.map Prod.fst).sum ∧ (levo.map Prod.snd).sum = (desno.map Prod.snd).sum
/-- Reakcijska energija v MeV iz razlike mas v u. -/
noncomputable def Wr (dm : ℝ) : ℝ := dm * 931.5
/-- Atomska enota mase v kg. -/
noncomputable def u : ℝ := 1.66054 * 10 ^ (-27 : ℤ)
/-- Hitrost svetlobe, natančna (m/s). -/
noncomputable def c0 : ℝ := 299792458
/-- MeV v J na sedem mest. -/
noncomputable def MeV0 : ℝ := 1.602177 * 10 ^ (-13 : ℤ)
/-- MeV v J, kot v podatkih lekcije. -/
noncomputable def MeV : ℝ := 1.602 * 10 ^ (-13 : ℤ)
/-- Nevtron, masa v u. -/
noncomputable def mn : ℝ := 1.008665
/-- Helij-4, atomska masa v u. -/
noncomputable def mHe : ℝ := 4.002603
/-- Bor-10, atomska masa v u. -/
noncomputable def mB : ℝ := 10.012937
/-- Litij-7, atomska masa v u. -/
noncomputable def mLi : ℝ := 7.016003
/-- Americij-241, atomska masa v u. -/
noncomputable def mAm : ℝ := 241.056829
/-- Neptunij-237, atomska masa v u. -/
noncomputable def mNp : ℝ := 237.048173
/-- Uran-235, atomska masa v u. -/
noncomputable def mU : ℝ := 235.043930
/-- Barij-141, atomska masa v u. -/
noncomputable def mBa : ℝ := 140.914403
/-- Kripton-92, atomska masa v u. -/
noncomputable def mKr : ℝ := 91.926173
/-- Dušik-14, atomska masa v u. -/
noncomputable def mN : ℝ := 14.003074
/-- Kisik-17, atomska masa v u. -/
noncomputable def mO : ℝ := 16.999132
/-- Vodik-1, atomska masa v u. -/
noncomputable def mH : ℝ := 1.007825

/-- Predznak reakcijske energije je predznak razlike mas.
pomozno -/
theorem predznak (dm : ℝ) : (0 < dm ↔ 0 < Wr dm) ∧ (dm < 0 ↔ Wr dm < 0) := by
  unfold Wr
  constructor <;> constructor <;> intro h <;> linarith

/-- Energijska in gibalna bilanca razpada mirujočega jedra na dva dela.
pomozno -/
theorem delitev (p m M W1 W2 W : ℝ) (hm : 0 < m) (hM : 0 < M) (h1 : W1 = p ^ 2 / (2 * m)) (h2 : W2 = (-p) ^ 2 / (2 * M)) (hW : W = W1 + W2) :
    W1 = W * (M / (M + m)) ∧ W2 = W * (m / (M + m)) := by
  have : M + m ≠ 0 := by positivity
  subst h1 h2 hW
  constructor <;> field_simp

/-- Število cepitev v n-ti generaciji.
pomozno -/
theorem generacije (N : ℕ → ℝ) (k : ℝ) (h : ∀ n, N (n + 1) = k * N n) (n : ℕ) : N n = N 0 * k ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [h, ih]; ring

/-! ## Uvod in razlaga -/

/-- Uvod: s podatki primera 3 (173,3 MeV na atom 235,04 u; plin 50 MJ/kg) da kilogram urana več kot milijonkrat toliko energije kot kilogram plina.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kilogram-urana
besedilo: »kilogram urana-235 milijonkrat več energije kot kilogram plina.« -/
theorem kilogram_urana : 10 ^ 6 * (50 * 10 ^ 6 : ℝ) < 173.3 * MeV / (235.04 * u) := by
  unfold MeV u; norm_num

/-- Razlaga: Rutherfordova reakcija ohrani A in Z.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#rutherford
besedilo: »$${}^{14}_{7}\mathrm{N} + {}^{4}_{2}\mathrm{He} \rightarrow {}^{17}_{8}\mathrm{O} + {}^{1}_{1}\mathrm{H}$$« -/
theorem rutherford : Ohrani [(14, 7), (4, 2)] [(17, 8), (1, 1)] := by simp [Ohrani]

/-- Razlaga: neznani delec Rutherfordove reakcije je natanko (1, 1), proton.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#neznani-delec
besedilo: »Pri Rutherfordovi reakciji je desno $Z = 8$ (kisik) in $A = 17$, poleg tega pa še ${}^{1}_{1}\mathrm{H}$, proton.« -/
theorem neznani_delec (A Z : ℤ) : Ohrani [(14, 7), (4, 2)] [(17, 8), (A, Z)] ↔ A = 1 ∧ Z = 1 := by
  simp [Ohrani]; omega

/-- Razlaga: pri n → p + e⁻ + antinevtrino se A in Z ohranita, število protonov pa se poveča za 1 (z 0 na 1).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#naboj-ne-protoni
besedilo: »Ohrani se naboj, ne število protonov: pri razpadu $\beta^-$ se nevtron spremeni v proton in elektron z nabojem $-1$.« -/
theorem naboj_ne_protoni : Ohrani [(1, 0)] [(1, 1), (0, -1), (0, 0)] ∧ (0 : ℤ) = 1 + (-1) ∧ (0 : ℤ) ≠ 1 := by
  simp [Ohrani]

/-- Razlaga: iz ohranitve energije (mirovna + kinetična, spodaj Wk) sledi, da je prirast kinetične energije ravno Δm c².
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#reakcijska-energija
besedilo: »$$W_\mathrm{r} = \Delta m \, c^2$$« -/
theorem reakcijska_energija (mpred mpo c Wk1 Wk2 : ℝ) (h : mpred * c ^ 2 + Wk1 = mpo * c ^ 2 + Wk2) : Wk2 - Wk1 = (mpred - mpo) * c ^ 2 := by
  linarith

example := reakcijska_energija 2 1 1 0 1 (by norm_num)

/-- Razlaga: pri Δm > 0 kinetična energija naraste (sprosti se), pri Δm < 0 mora biti začetna kinetična energija vsaj |Δm| c²; Rutherfordova reakcija ima Δm < 0.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#predznak-razlike
besedilo: »Če je $\Delta m > 0$, se energija sprosti kot kinetična energija produktov ali foton gama. Če je $\Delta m < 0$, mora vpadni delec prinesti dovolj kinetične energije. Rutherfordova reakcija ima $\Delta m < 0$ (izračunal ga boš v primeru 4), zato potrebuje hitre delce alfa.« -/
theorem predznak_razlike (dm c Wk1 Wk2 : ℝ) (hc : 0 < c) (h2 : 0 ≤ Wk2) (h : Wk2 - Wk1 = dm * c ^ 2) :
    (0 < dm → Wk1 < Wk2) ∧ (dm < 0 → 0 < |dm| * c ^ 2 ∧ |dm| * c ^ 2 ≤ Wk1) ∧ mN + mHe - (mO + mH) < 0 := by
  have c2 : 0 < c ^ 2 := by positivity
  refine ⟨fun hd => ?_, fun hd => ?_, by unfold mN mHe mO mH; norm_num⟩
  · have := mul_pos hd c2; linarith
  · rw [abs_of_neg hd]; exact ⟨mul_pos (by linarith) c2, by linarith⟩

example := (predznak_razlike 1 1 0 1 one_pos (by norm_num) (by norm_num)).1 (by norm_num)
example := (predznak_razlike (-1) 1 1 0 one_pos (by norm_num) (by norm_num)).2.1 (by norm_num)

/-- Razlaga: 1 u c² je 1,4924·10⁻¹⁰ J in 931,5 MeV (na zapisana mesta, s točnejšima c in MeV); zato za vsako razliko mas x (v u) račun x · 931,5 odstopa od x u c² za
manj kot 0,05 MeV na u.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#enota-u
besedilo: »Mirovna energija ene enote je $1\,\mathrm{u}\cdot c^2 \approx 1{,}4924\cdot10^{-10}\,\mathrm{J}$ (z natančnejšim $c$), kar je približno $931{,}5\,\mathrm{MeV}$. Zato ni treba pretvarjati v kilograme: $\Delta m$ v u pomnožiš s $931{,}5\,\mathrm{MeV/u}$.« -/
theorem enota_u : |u * c0 ^ 2 - 1.4924 * 10 ^ (-10 : ℤ)| < 0.00005 * 10 ^ (-10 : ℤ) ∧ |u * c0 ^ 2 / MeV0 - 931.5| < 0.05 ∧
    ∀ x : ℝ, |x * u * c0 ^ 2 / MeV0 - Wr x| ≤ 0.05 * |x| := by
  have b : |u * c0 ^ 2 / MeV0 - 931.5| < 0.05 := by rw [abs_lt]; unfold u c0 MeV0; norm_num
  refine ⟨by rw [abs_lt]; unfold u c0; norm_num, b, fun x => ?_⟩
  have : x * u * c0 ^ 2 / MeV0 - Wr x = (u * c0 ^ 2 / MeV0 - 931.5) * x := by unfold Wr; ring
  rw [this, abs_mul]
  exact mul_le_mul_of_nonneg_right b.le (abs_nonneg x)

/-- Razlaga: razpad β⁻ ogljika-14 ohrani A in Z.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#razpad-ogljika
besedilo: »$${}^{14}_{6}\mathrm{C} \rightarrow {}^{14}_{7}\mathrm{N} + {}^{0}_{-1}\mathrm{e} + \bar{\nu}$$« -/
theorem razpad_ogljika : Ohrani [(14, 6)] [(14, 7), (0, -1), (0, 0)] := by simp [Ohrani]

/-- Razlaga: jedro dušika, šest elektronov in izsevani elektron imajo skupaj maso atoma dušika (7 elektronov), zato je razlika mas kar razlika atomskih mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#atomske-mase-beta
besedilo: »Desno so jedro dušika, šest elektronov, ki jih je imel ogljik, in izsevani elektron: skupaj ravno atom dušika. Zato vzameš kar razliko atomskih mas, elektrona ne odšteješ še enkrat:« -/
theorem atomske_mase_beta (jC jN me MC MN : ℝ) (hC : MC = jC + 6 * me) (hN : MN = jN + 7 * me) :
    jN + 6 * me + me = MN ∧ jC - (jN + me) = MC - MN ∧ MC - (jN + 6 * me + me) = MC - MN := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [hN] <;> (try rw [hC]) <;> ring

example := atomske_mase_beta 8 7 1 14 14 (by norm_num) (by norm_num)

/-- Razlaga: razlika mas (jedro ogljika proti jedru dušika in izsevanemu elektronu) je razlika tabeliranih atomskih mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#razlika-ogljik-vstavi
besedilo: »$$\Delta m = 14{,}003242\,\mathrm{u} - 14{,}003074\,\mathrm{u}$$« -/
theorem razlika_ogljik_vstavi (jC jN me : ℝ) (hC : 14.003242 = jC + 6 * me) (hN : 14.003074 = jN + 7 * me) :
    jC - (jN + me) = 14.003242 - 14.003074 := by rw [hC, hN]; ring

example := razlika_ogljik_vstavi (14.003242 - 6) (14.003074 - 7) 1 (by norm_num) (by norm_num)

/-- Razlaga: razlika atomskih mas ogljika-14 in dušika-14.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#razlika-ogljik
besedilo: »$$\Delta m = 0{,}000168\,\mathrm{u}$$« -/
theorem razlika_ogljik : (14.003242 : ℝ) - mN = 0.000168 := by unfold mN; norm_num

/-- Razlaga: 0,000168 · 931,5 je 0,156 MeV (na tisočinko).
besedilo-kratko: ena vrednost
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#energija-ogljik
besedilo: »To da $0{,}156\,\mathrm{MeV}$« -/
theorem energija_ogljik : |Wr (14.003242 - mN) - 0.156| < 0.0005 := by rw [abs_lt]; unfold Wr mN; norm_num

/-- Razlaga: pri nasprotno enakih gibalnih količinah dobi lažji delec več energije (W = p²/(2m)); razmerje je obratno razmerje mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#odboj
besedilo: »Kinetična energija je $W = p^2/(2m)$, zato pri enakem $p$ dobi lažji delec več energije.« -/
theorem odboj (p m M : ℝ) (hp : p ≠ 0) (hm : 0 < m) (hM : m < M) :
    (-p) ^ 2 / (2 * M) < p ^ 2 / (2 * m) ∧ (p ^ 2 / (2 * m)) / ((-p) ^ 2 / (2 * M)) = M / m := by
  have hM0 : 0 < M := hm.trans hM
  have : 0 < p ^ 2 := by positivity
  constructor
  · rw [neg_sq]; gcongr
  · rw [neg_sq]; field_simp

example := odboj 1 1 2 one_ne_zero one_pos (by norm_num)

/-- Razlaga (premisli): 55-krat lažji delec ima pri enakem p 55-krat večjo energijo; jedro dobi 1/56 energije, na celo 2 %.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#odboj-radij
besedilo: »Gibalni količini sta enako veliki, kinetična energija pa je $p^2/(2m)$. Pri enakem $p$ ima delec s 55-krat manjšo maso 55-krat večjo kinetično energijo. Jedro dobi le okoli $2\,\%$ energije.« -/
theorem odboj_radij (p m : ℝ) (hp : p ≠ 0) (hm : 0 < m) : p ^ 2 / (2 * m) = 55 * (p ^ 2 / (2 * (55 * m))) ∧
    p ^ 2 / (2 * (55 * m)) / (p ^ 2 / (2 * m) + p ^ 2 / (2 * (55 * m))) = 1 / 56 ∧ |(1 / 56 : ℝ) * 100 - 2| < 0.5 := by
  refine ⟨by field_simp, ?_, by rw [abs_lt]; norm_num⟩
  field_simp; norm_num

example := odboj_radij 1 1 one_ne_zero one_pos

/-- Razlaga: cepitev urana-235 ohrani A in Z.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#cepitev
besedilo: »$${}^{235}_{92}\mathrm{U} + {}^{1}_{0}\mathrm{n} \rightarrow {}^{141}_{56}\mathrm{Ba} + {}^{92}_{36}\mathrm{Kr} + 3\,{}^{1}_{0}\mathrm{n}$$« -/
theorem cepitev : Ohrani [(235, 92), (1, 0)] [(141, 56), (92, 36), (1, 0), (1, 0), (1, 0)] := by simp [Ohrani]

/-- Razlaga: pri k < 1 gre število cepitev proti 0, pri k = 1 je stalno, pri k > 1 raste čez vsako mejo.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#faktor-mnozenja
besedilo: »Pri $k < 1$ reakcija ugasne, pri $k = 1$ teče enakomerno (reaktor), pri $k > 1$ število cepitev hitro narašča (bomba).« -/
theorem faktor_mnozenja (N : ℕ → ℝ) (k : ℝ) (h0 : 0 < N 0) (hk : 0 < k) (h : ∀ n, N (n + 1) = k * N n) :
    (k < 1 → StrictAnti N ∧ Tendsto N atTop (𝓝 0)) ∧ (k = 1 → ∀ n, N n = N 0) ∧ (1 < k → StrictMono N ∧ Tendsto N atTop atTop) := by
  have e : N = fun n => N 0 * k ^ n := funext (generacije N k h)
  have pos : ∀ n, 0 < N n := fun n => by rw [e]; positivity
  refine ⟨fun h1 => ⟨strictAnti_nat_of_succ_lt fun n => ?_, ?_⟩, fun h1 n => ?_, fun h1 => ⟨strictMono_nat_of_lt_succ fun n => ?_, ?_⟩⟩
  · rw [h]; nlinarith [pos n]
  · have := (tendsto_pow_atTop_nhds_zero_of_lt_one hk.le h1).const_mul (N 0)
    rw [mul_zero] at this; rw [e]; exact this
  · rw [generacije N k h n, h1]; simp
  · rw [h]; nlinarith [pos n]
  · rw [e]; exact (tendsto_pow_atTop_atTop_of_one_lt h1).const_mul_atTop h0

example := (faktor_mnozenja (fun n => (1 / 2 : ℝ) ^ n) (1 / 2) (by norm_num) (by norm_num) (fun n => by ring)).1 (by norm_num)
example := (faktor_mnozenja (fun _ => (1 : ℝ)) 1 (by norm_num) (by norm_num) (fun n => by ring)).2.1 rfl
example := (faktor_mnozenja (fun n => (2 : ℝ) ^ n) 2 (by norm_num) (by norm_num) (fun n => by ring)).2.2 (by norm_num)

/-- Razlaga: 700 MW od 2000 MW je 35 %, približno tretjina.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#tretjina
besedilo: »Le okoli tretjina toplote postane električna energija« -/
theorem tretjina : |(700 / 2000 : ℝ) - 1 / 3| < 0.02 := by rw [abs_lt]; norm_num

/-- Razlaga (premisli): pri k < 1 je v vsaki generaciji manj cepitev kot v prejšnji.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#palice-globlje
besedilo: »$k$ pade pod $1$ in število cepitev z vsako generacijo upada.« -/
theorem palice_globlje (N : ℕ → ℝ) (k : ℝ) (h0 : 0 < N 0) (hk : 0 < k) (h : ∀ n, N (n + 1) = k * N n) (h1 : k < 1) (n : ℕ) : N (n + 1) < N n :=
  ((faktor_mnozenja N k h0 hk h).1 h1).1 (Nat.lt_succ_self n)

example := palice_globlje (fun n => (1 / 2 : ℝ) ^ n) (1 / 2) (by norm_num) (by norm_num) (fun n => by ring) (by norm_num) 3

/-! ## Primer 1: bor -/

/-- Primer 1: iz ohranitve energije je sproščena energija (v J) Δm c²; izražena v MeV je na 0,05 MeV/u enaka Δm (v u) · 931,5; mase so tu v u.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-obrazca
besedilo: »Ohranitev $A$ in $Z$; $\Delta m = m_\mathrm{pred} - m_\mathrm{po}$; $W_\mathrm{r} = \Delta m \cdot 931{,}5\,\mathrm{MeV/u}$ ali $W_\mathrm{r} = \Delta m \, c^2$« -/
theorem primer1_obrazca (levo desno : List (ℤ × ℤ)) (hr : Ohrani levo desno) (mpred mpo W : ℝ) (h : mpred * u * c0 ^ 2 = mpo * u * c0 ^ 2 + W) :
    (levo.map Prod.fst).sum = (desno.map Prod.fst).sum ∧ (levo.map Prod.snd).sum = (desno.map Prod.snd).sum ∧
    W = (mpred - mpo) * u * c0 ^ 2 ∧ |W / MeV0 - (mpred - mpo) * 931.5| ≤ 0.05 * |mpred - mpo| := by
  have e : W = (mpred - mpo) * u * c0 ^ 2 := by linarith
  refine ⟨hr.1, hr.2, e, ?_⟩
  rw [e]; exact enota_u.2.2 _

example := primer1_obrazca [(10, 5), (1, 0)] [(7, 3), (4, 2)] (by simp [Ohrani]) 2 1 (u * c0 ^ 2) (by ring)

/-- Primer 1, korak 1: masno število neznanega delca.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-nukleoni
besedilo: »Nukleoni: $10 + 1 = 7 + A$, torej $A = 4$.« -/
theorem primer1_nukleoni (A Z : ℤ) (h : Ohrani [(10, 5), (1, 0)] [(7, 3), (A, Z)]) : 10 + 1 = 7 + A ∧ A = 4 := by
  simp [Ohrani] at h; omega

example := primer1_nukleoni 4 2 (by simp [Ohrani])

/-- Primer 1, korak 2: vrstno število neznanega delca; delec je natanko (4, 2), kar je helijevo jedro.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-naboj
besedilo: »Naboj: $5 + 0 = 3 + Z$, torej $Z = 2$. Element z $Z = 2$ je helij, $\mathrm{X} = {}^{4}_{2}\mathrm{He}$, delec alfa.« -/
theorem primer1_naboj (A Z : ℤ) : (Ohrani [(10, 5), (1, 0)] [(7, 3), (A, Z)] → 5 + 0 = 3 + Z ∧ Z = 2) ∧
    (Ohrani [(10, 5), (1, 0)] [(7, 3), (A, Z)] ↔ (A, Z) = (4, 2)) := by
  simp [Ohrani]; omega

example := (primer1_naboj 4 2).1 (by simp [Ohrani])

/-- Primer 1, korak 3: masa pred reakcijo.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-pred
besedilo: »$$m_\mathrm{pred} = 11{,}021602\,\mathrm{u}$$« -/
theorem primer1_pred : mB + mn = 11.021602 := by unfold mB mn; norm_num

/-- Primer 1, korak 3: masa po reakciji.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-po
besedilo: »$$m_\mathrm{po} = 11{,}018606\,\mathrm{u}$$« -/
theorem primer1_po : mLi + mHe = 11.018606 := by unfold mLi mHe; norm_num

/-- Primer 1, korak 4: razlika mas je pozitivna.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-razlika
besedilo: »$$\Delta m = 0{,}002996\,\mathrm{u}$$« -/
theorem primer1_razlika : mB + mn - (mLi + mHe) = 0.002996 ∧ mLi + mHe < mB + mn := by rw [primer1_pred, primer1_po]; norm_num

/-- Primer 1, korak 5: vstavljena razlika mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-vstavi
besedilo: »$$W_\mathrm{r} = 0{,}002996 \cdot 931{,}5\,\mathrm{MeV}$$« -/
theorem primer1_vstavi : Wr (mB + mn - (mLi + mHe)) = 0.002996 * 931.5 := by rw [primer1_razlika.1, Wr]

/-- Primer 1, korak 5: 2,79 MeV (na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-prvi-nacin
besedilo: »$$W_\mathrm{r} \approx 2{,}79\,\mathrm{MeV}$$« -/
theorem primer1_prvi_nacin : |Wr (mB + mn - (mLi + mHe)) - 2.79| < 0.005 := by rw [primer1_vstavi, abs_lt]; norm_num

/-- Primer 1, korak 6: razlika mas v kilogramih (na štiri mesta).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-kilogrami
besedilo: »$$\Delta m \approx 4{,}975\cdot10^{-30}\,\mathrm{kg}$$« -/
theorem primer1_kilogrami : |(mB + mn - (mLi + mHe)) * u - 4.975 * 10 ^ (-30 : ℤ)| < 0.0005 * 10 ^ (-30 : ℤ) := by
  rw [primer1_razlika.1, abs_lt]; unfold u; norm_num

/-- Primer 1, korak 6: s c = 3,00·10⁸ m/s dobimo 4,48·10⁻¹³ J (na tri mesta), iz zaokrožene in iz nezaokrožene razlike mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-drugi-nacin
besedilo: »$$W_\mathrm{r} = \Delta m \, c^2 \approx 4{,}48\cdot10^{-13}\,\mathrm{J}$$« -/
theorem primer1_drugi_nacin : |4.975 * 10 ^ (-30 : ℤ) * (3.00 * 10 ^ 8) ^ 2 - 4.48 * 10 ^ (-13 : ℤ)| < (0.005 * 10 ^ (-13 : ℤ) : ℝ) ∧
    |(mB + mn - (mLi + mHe)) * u * (3.00 * 10 ^ 8) ^ 2 - 4.48 * 10 ^ (-13 : ℤ)| < 0.005 * 10 ^ (-13 : ℤ) := by
  rw [primer1_razlika.1]; simp only [abs_lt]; unfold u; norm_num

/-- Primer 1: 4,48·10⁻¹³ J je 2,80 MeV (na stotinko; brez vmesnega zaokroževanja 2,795 MeV na tisočinko). Z natančnim c se načina ujemata na 0,001 MeV.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-primerjava
besedilo: »To je $2{,}80\,\mathrm{MeV}$; majhna razlika je le zaradi zaokroženega $c$ in zaokroženih vmesnih izidov.« -/
theorem primer1_primerjava : |4.48 * 10 ^ (-13 : ℤ) / MeV - 2.80| < 0.005 ∧ |0.002996 * u * (3.00 * 10 ^ 8) ^ 2 / MeV - 2.795| < 0.0005 ∧
    |0.002996 * u * c0 ^ 2 / MeV0 - Wr 0.002996| < 0.001 := by
  simp only [abs_lt]; unfold u c0 MeV0 MeV Wr; norm_num

/-- Primer 1, odgovor: delec (4, 2) in 2,8 MeV (na desetinko) po obeh načinih.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer1-odgovor
besedilo: »delec $\mathrm{X}$ je delec alfa; sprosti se okoli $2{,}8\,\mathrm{MeV}$« -/
theorem primer1_odgovor (A Z : ℤ) (h : Ohrani [(10, 5), (1, 0)] [(7, 3), (A, Z)]) : (A, Z) = (4, 2) ∧ |Wr (mB + mn - (mLi + mHe)) - 2.8| < 0.05 ∧
    |(mB + mn - (mLi + mHe)) * u * (3.00 * 10 ^ 8) ^ 2 / MeV - 2.8| < 0.05 := by
  refine ⟨(primer1_naboj A Z).2.1 h, ?_⟩
  rw [primer1_razlika.1]; simp only [abs_lt]; unfold u MeV Wr; norm_num

example := primer1_odgovor 4 2 (by simp [Ohrani])

/-! ## Primer 2: detektor dima -/

/-- Primer 2: jedro pred razpadom miruje, zato p_α = p_Np (nasprotni smeri); iz W = p²/(2m) in W_r = W_α + W_Np sledi delež delca alfa.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-obrazec
besedilo: »ohranitev gibalne količine: $p_\alpha = p_\mathrm{Np}$, zato $W_\alpha = W_\mathrm{r} \cdot \dfrac{m_\mathrm{Np}}{m_\mathrm{Np} + m_\alpha}$« -/
theorem primer2_obrazec (pa pN ma mNp' Wa WN W : ℝ) (hma : 0 < ma) (hmN : 0 < mNp') (hp : 0 = pa + pN) (h1 : Wa = pa ^ 2 / (2 * ma))
    (h2 : WN = pN ^ 2 / (2 * mNp')) (hW : W = Wa + WN) : |pa| = |pN| ∧ Wa = W * (mNp' / (mNp' + ma)) := by
  have e : pN = -pa := by linarith
  rw [e] at h2
  exact ⟨by rw [e, abs_neg], (delitev pa ma mNp' Wa WN W hma hmN h1 h2 hW).1⟩

example := primer2_obrazec 1 (-1) 1 1 (1 / 2) (1 / 2) 1 one_pos one_pos (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 1: razpad ohrani A in Z.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-zapis
besedilo: »Zapis: ${}^{241}_{95}\mathrm{Am} \rightarrow {}^{237}_{93}\mathrm{Np} + {}^{4}_{2}\mathrm{He}$; $241 = 237 + 4$ in $95 = 93 + 2$.« -/
theorem primer2_zapis : Ohrani [(241, 95)] [(237, 93), (4, 2)] ∧ (241 : ℤ) = 237 + 4 ∧ (95 : ℤ) = 93 + 2 := by simp [Ohrani]

/-- Primer 2, korak 2: ker je 95 = 93 + 2, je razlika mas jeder enaka razliki atomskih mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-elektroni
besedilo: »Elektronov je levo 95, desno $93 + 2$, zato smemo odšteti atomske mase.« -/
theorem primer2_elektroni (jAm jNp jHe me : ℝ) : (95 : ℕ) = 93 + 2 ∧
    jAm + 95 * me - ((jNp + 93 * me) + (jHe + 2 * me)) = jAm - (jNp + jHe) := ⟨by norm_num, by ring⟩

/-- Primer 2, korak 2: masa po razpadu.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-po
besedilo: »$$m_\mathrm{po} = 241{,}050776\,\mathrm{u}$$« -/
theorem primer2_po : mNp + mHe = 241.050776 := by unfold mNp mHe; norm_num

/-- Primer 2, korak 2: razlika mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-razlika
besedilo: »$$\Delta m = 0{,}006053\,\mathrm{u}$$« -/
theorem primer2_razlika : mAm - (mNp + mHe) = 0.006053 := by rw [primer2_po]; unfold mAm; norm_num

/-- Primer 2, korak 3: vstavljena razlika mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-vstavi
besedilo: »$$W_\mathrm{r} = 0{,}006053 \cdot 931{,}5\,\mathrm{MeV}$$« -/
theorem primer2_vstavi : Wr (mAm - (mNp + mHe)) = 0.006053 * 931.5 := by rw [primer2_razlika, Wr]

/-- Primer 2, korak 3: 5,64 MeV (na stotinko; na tisočinko 5,638 MeV, s čimer lekcija računa naprej).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-energija
besedilo: »$$W_\mathrm{r} \approx 5{,}64\,\mathrm{MeV}$$« -/
theorem primer2_energija : |Wr (mAm - (mNp + mHe)) - 5.64| < 0.005 ∧ |Wr (mAm - (mNp + mHe)) - 5.638| < 0.0005 := by
  rw [primer2_vstavi]; simp only [abs_lt]; norm_num

/-- Primer 2, korak 4: energiji sta v obratnem razmerju mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-obratno
besedilo: »Gibalni količini sta enako veliki, zato se energija razdeli obratno sorazmerno z masama.« -/
theorem primer2_obratno (p ma mN' : ℝ) (hp : p ≠ 0) (hma : 0 < ma) (hmN : 0 < mN') :
    p ^ 2 / (2 * ma) / ((-p) ^ 2 / (2 * mN')) = mN' / ma := by rw [neg_sq]; field_simp

example := primer2_obratno 1 4 237 one_ne_zero (by norm_num) (by norm_num)

/-- Primer 2, korak 5: pri masah v razmerju 237 : 4 je delež delca alfa 237/241, delež jedra 4/241.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-delez
besedilo: »Delež delca alfa je $237/241$, delež jedra $4/241$:« -/
theorem primer2_delez (p m W1 W2 W : ℝ) (hm : 0 < m) (h1 : W1 = p ^ 2 / (2 * (4 * m))) (h2 : W2 = (-p) ^ 2 / (2 * (237 * m))) (hW : W = W1 + W2) :
    W1 = W * (237 / 241) ∧ W2 = W * (4 / 241) := by
  obtain ⟨a, b⟩ := delitev p (4 * m) (237 * m) W1 W2 W (by positivity) (by positivity) h1 h2 hW
  rw [a, b]; constructor <;> (field_simp; norm_num)

example := primer2_delez 1 1 (1 / 8) (1 / 474) (1 / 8 + 1 / 474) one_pos (by norm_num) (by norm_num) rfl

/-- Primer 2, korak 5: energija delca alfa pri sproščeni energiji 5,638 MeV.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-alfa-vstavi
besedilo: »$$W_\alpha = 5{,}638\,\mathrm{MeV} \cdot \frac{237}{241}$$« -/
theorem primer2_alfa_vstavi (p m W1 W2 : ℝ) (hm : 0 < m) (h1 : W1 = p ^ 2 / (2 * (4 * m))) (h2 : W2 = (-p) ^ 2 / (2 * (237 * m)))
    (hW : 5.638 = W1 + W2) : W1 = 5.638 * (237 / 241) := (primer2_delez p m W1 W2 _ hm h1 h2 hW).1

example := primer2_alfa_vstavi 1 (241 / (5.638 * 1896)) (5.638 * (237 / 241)) (5.638 * (4 / 241)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 5: 5,54 MeV (na stotinko), z zaokroženo in z nezaokroženo reakcijsko energijo.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-alfa
besedilo: »$$W_\alpha \approx 5{,}54\,\mathrm{MeV}$$« -/
theorem primer2_alfa : |(5.638 : ℝ) * (237 / 241) - 5.54| < 0.005 ∧ |Wr (mAm - (mNp + mHe)) * (237 / 241) - 5.54| < 0.005 := by
  rw [primer2_vstavi]; simp only [abs_lt]; norm_num

/-- Primer 2, korak 5: energija jedra pri sproščeni energiji 5,638 MeV.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-jedro-vstavi
besedilo: »$$W_\mathrm{Np} = 5{,}638\,\mathrm{MeV} \cdot \frac{4}{241}$$« -/
theorem primer2_jedro_vstavi (p m W1 W2 : ℝ) (hm : 0 < m) (h1 : W1 = p ^ 2 / (2 * (4 * m))) (h2 : W2 = (-p) ^ 2 / (2 * (237 * m)))
    (hW : 5.638 = W1 + W2) : W2 = 5.638 * (4 / 241) := (primer2_delez p m W1 W2 _ hm h1 h2 hW).2

example := primer2_jedro_vstavi 1 (241 / (5.638 * 1896)) (5.638 * (237 / 241)) (5.638 * (4 / 241)) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 5: 0,094 MeV (na tisočinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-jedro
besedilo: »$$W_\mathrm{Np} \approx 0{,}094\,\mathrm{MeV}$$« -/
theorem primer2_jedro : |(5.638 : ℝ) * (4 / 241) - 0.094| < 0.0005 ∧ |Wr (mAm - (mNp + mHe)) * (4 / 241) - 0.094| < 0.0005 := by
  rw [primer2_vstavi]; simp only [abs_lt]; norm_num

/-- Primer 2, odgovor (vse na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer2-odgovor
besedilo: »sprosti se $5{,}64\,\mathrm{MeV}$; delec alfa odnese $5{,}54\,\mathrm{MeV}$, jedro neptunija le $0{,}09\,\mathrm{MeV}$« -/
theorem primer2_odgovor : |Wr (mAm - (mNp + mHe)) - 5.64| < 0.005 ∧ |Wr (mAm - (mNp + mHe)) * (237 / 241) - 5.54| < 0.005 ∧
    |Wr (mAm - (mNp + mHe)) * (4 / 241) - 0.09| < 0.005 := by
  rw [primer2_vstavi]; simp only [abs_lt]; norm_num

/-! ## Primer 3: lonec testenin -/

/-- Primer 3: če N cepitev, vsaka z energijo W_r, da toploto Q = m c ΔT, je N = Q/W_r, porabljeni uran pa ima maso N m₁.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-obrazca
besedilo: »$Q = m_\mathrm{v} c_\mathrm{v} \Delta T$; $N = \dfrac{Q}{W_\mathrm{r}}$; $m_\mathrm{U} = N \cdot m_1$« -/
theorem primer3_obrazca (Q W N mv cv dT m1 mU' : ℝ) (hW : 0 < W) (hQ : Q = mv * cv * dT) (hN : N * W = Q) (hm : mU' / m1 = N) (h1 : 0 < m1) :
    N = Q / W ∧ mU' = N * m1 ∧ mU' = mv * cv * dT / W * m1 := by
  have e : N = Q / W := by rw [← hN]; field_simp
  have e2 : mU' = N * m1 := by rw [← hm]; field_simp
  exact ⟨e, e2, by rw [e2, e, hQ]⟩

example := primer3_obrazca 1 1 1 1 1 1 1 1 one_pos (by norm_num) (by norm_num) (by norm_num) one_pos

/-- Primer 3, korak 1: masa treh nevtronov.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-nevtroni
besedilo: »trije** nevtroni, ti imajo $3 \cdot 1{,}008665 = 3{,}025995$ (v u).« -/
theorem primer3_nevtroni : 3 * mn = 3.025995 := by unfold mn; norm_num

/-- Primer 3, korak 2: masa pred cepitvijo.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-pred
besedilo: »$$m_\mathrm{pred} = 236{,}052595\,\mathrm{u}$$« -/
theorem primer3_pred : mU + mn = 236.052595 := by unfold mU mn; norm_num

/-- Primer 3, korak 2: masa po cepitvi.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-po
besedilo: »$$m_\mathrm{po} = 235{,}866571\,\mathrm{u}$$« -/
theorem primer3_po : mBa + mKr + 3 * mn = 235.866571 := by unfold mBa mKr mn; norm_num

/-- Primer 3, korak 2: razlika mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-razlika
besedilo: »$$\Delta m = 0{,}186024\,\mathrm{u}$$« -/
theorem primer3_razlika : mU + mn - (mBa + mKr + 3 * mn) = 0.186024 := by rw [primer3_pred, primer3_po]; norm_num

/-- Primer 3, korak 3: vstavljena razlika mas.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-vstavi
besedilo: »$$W_\mathrm{r} = 0{,}186024 \cdot 931{,}5\,\mathrm{MeV}$$« -/
theorem primer3_vstavi : Wr (mU + mn - (mBa + mKr + 3 * mn)) = 0.186024 * 931.5 := by rw [primer3_razlika, Wr]

/-- Primer 3, korak 3: 173,3 MeV (na desetinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-energija
besedilo: »$$W_\mathrm{r} \approx 173{,}3\,\mathrm{MeV}$$« -/
theorem primer3_energija : |Wr (mU + mn - (mBa + mKr + 3 * mn)) - 173.3| < 0.05 := by rw [primer3_vstavi, abs_lt]; norm_num

/-- Primer 3, korak 3: energija ene cepitve v J (na štiri mesta).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-jouli
besedilo: »$$W_\mathrm{r} \approx 2{,}776\cdot10^{-11}\,\mathrm{J}$$« -/
theorem primer3_jouli : |173.3 * MeV - 2.776 * 10 ^ (-11 : ℤ)| < 0.0005 * 10 ^ (-11 : ℤ) ∧
    |Wr (mU + mn - (mBa + mKr + 3 * mn)) * MeV - 2.776 * 10 ^ (-11 : ℤ)| < 0.0005 * 10 ^ (-11 : ℤ) := by
  rw [primer3_vstavi]; simp only [abs_lt]; unfold MeV; norm_num

/-- Primer 3, korak 4: toplota za 2 kg vode (2 L), segrete z 20 °C na 100 °C.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-toplota-vstavi
besedilo: »$$Q = 2 \cdot 4200 \cdot 80\,\mathrm{J}$$« -/
theorem primer3_toplota_vstavi (Q mv cv dT : ℝ) (h : Q = mv * cv * dT) (hm : mv = 2) (hc : cv = 4200) (hT : dT = 100 - 20) : Q = 2 * 4200 * 80 := by
  rw [h, hm, hc, hT]; norm_num

example := primer3_toplota_vstavi _ 2 4200 80 rfl rfl rfl (by norm_num)

/-- Primer 3, korak 4: toplota v J.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-toplota
besedilo: »$$Q = 672\,000\,\mathrm{J}$$« -/
theorem primer3_toplota (Q mv cv dT : ℝ) (h : Q = mv * cv * dT) (hm : mv = 2) (hc : cv = 4200) (hT : dT = 100 - 20) : Q = 672000 := by
  rw [h, hm, hc, hT]; norm_num

example := primer3_toplota _ 2 4200 80 rfl rfl rfl (by norm_num)

/-- Primer 3, korak 5: N cepitev da 672 000 J natanko pri N = Q/W_r.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-stevilo-vstavi
besedilo: »$$N = \frac{672\,000\,\mathrm{J}}{2{,}776\cdot10^{-11}\,\mathrm{J}}$$« -/
theorem primer3_stevilo_vstavi (N : ℝ) : N * (2.776 * 10 ^ (-11 : ℤ)) = 672000 ↔ N = 672000 / (2.776 * 10 ^ (-11 : ℤ)) := by
  rw [eq_div_iff (by norm_num)]

/-- Primer 3, korak 5: 2,42·10¹⁶ (na tri mesta).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-stevilo
besedilo: »$$N \approx 2{,}42\cdot10^{16}$$« -/
theorem primer3_stevilo : |(672000 : ℝ) / (2.776 * 10 ^ (-11 : ℤ)) - 2.42 * 10 ^ 16| < 0.005 * 10 ^ 16 := by rw [abs_lt]; norm_num

/-- Primer 3, korak 6: masa enega atoma (na štiri mesta).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-atom
besedilo: »$$m_1 \approx 3{,}903\cdot10^{-25}\,\mathrm{kg}$$« -/
theorem primer3_atom : |235.04 * u - 3.903 * 10 ^ (-25 : ℤ)| < 0.0005 * 10 ^ (-25 : ℤ) := by rw [abs_lt]; unfold u; norm_num

/-- Primer 3, korak 6: masa urana (na dve mesti), iz zaokroženih vrednosti in iz vseh podatkov brez vmesnega zaokroževanja.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-uran
besedilo: »$$m_\mathrm{U} \approx 9{,}4\cdot10^{-9}\,\mathrm{kg}$$« -/
theorem primer3_uran : |(2.42 * 10 ^ 16 * (3.903 * 10 ^ (-25 : ℤ)) : ℝ) - 9.4 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) ∧
    |2 * 4200 * 80 / (Wr (mU + mn - (mBa + mKr + 3 * mn)) * MeV) * (mU * u) - 9.4 * 10 ^ (-9 : ℤ)| < 0.05 * 10 ^ (-9 : ℤ) := by
  rw [primer3_vstavi]; simp only [abs_lt]; unfold MeV u mU; norm_num

/-- Primer 3, odgovor: 9 µg (na celo) urana; plina s 50 MJ/kg je 13 g (na celo), kar je več kot milijonkrat več.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer3-odgovor
besedilo: »dovolj je okoli $9\,\mu\mathrm{g}$ urana-235. Zemeljskega plina (okoli $50\,\mathrm{MJ/kg}$) bi pokurili okoli $13\,\mathrm{g}$, več kot milijonkrat več.« -/
theorem primer3_odgovor : |9.4 * 10 ^ (-9 : ℤ) - 9 * 10 ^ (-9 : ℤ)| < (0.5 * 10 ^ (-9 : ℤ) : ℝ) ∧ |(672000 : ℝ) / (50 * 10 ^ 6) - 0.013| < 0.0005 ∧
    10 ^ 6 * (9.4 * 10 ^ (-9 : ℤ)) < (672000 : ℝ) / (50 * 10 ^ 6) := by
  simp only [abs_lt]; norm_num

/-! ## Primer 4: Rutherfordova reakcija -/

/-- Primer 4: iz ohranitve energije v MeV (mase v u) je sproščena energija Δm · 931,5.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-obrazca
besedilo: »$\Delta m = m_\mathrm{pred} - m_\mathrm{po}$; $W_\mathrm{r} = \Delta m \cdot 931{,}5\,\mathrm{MeV/u}$« -/
theorem primer4_obrazca (mpred mpo W : ℝ) (h : mpred * 931.5 = mpo * 931.5 + W) : W = Wr (mpred - mpo) := by unfold Wr; linarith

example := primer4_obrazca 2 1 931.5 (by norm_num)

/-- Primer 4, korak 1: neznani delec je proton.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-delec
besedilo: »$A$: $14 + 4 = 17 + 1$; $Z$: $7 + 2 = 8 + 1$. $\mathrm{X} = {}^{1}_{1}\mathrm{H}$, proton.« -/
theorem primer4_delec (A Z : ℤ) : (14 + 4 : ℤ) = 17 + 1 ∧ (7 + 2 : ℤ) = 8 + 1 ∧ (Ohrani [(14, 7), (4, 2)] [(17, 8), (A, Z)] ↔ (A, Z) = (1, 1)) := by
  simp [Ohrani]; omega

/-- Primer 4, korak 2: masa pred reakcijo.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-pred
besedilo: »$$m_\mathrm{pred} = 18{,}005677\,\mathrm{u}$$« -/
theorem primer4_pred : mN + mHe = 18.005677 := by unfold mN mHe; norm_num

/-- Primer 4, korak 2: masa po reakciji.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-po
besedilo: »$$m_\mathrm{po} = 18{,}006957\,\mathrm{u}$$« -/
theorem primer4_po : mO + mH = 18.006957 := by unfold mO mH; norm_num

/-- Primer 4 (premisli): razlika mas je negativna.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-razlika
besedilo: »$$\Delta m = -0{,}001280\,\mathrm{u}$$« -/
theorem primer4_razlika : mN + mHe - (mO + mH) = -0.001280 := by rw [primer4_pred, primer4_po]; norm_num

/-- Primer 4 (premisli): −1,19 MeV (na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-energija
besedilo: »$$W_\mathrm{r} \approx -1{,}19\,\mathrm{MeV}$$« -/
theorem primer4_energija : |Wr (mN + mHe - (mO + mH)) - -1.19| < 0.005 := by rw [primer4_razlika, abs_lt]; unfold Wr; norm_num

/-- Primer 4 (premisli): produkti so težji. Pri mirujoči tarči iz ohranitve energije in gibalne količine (vektorji v poljubnem normiranem prostoru) sledi, da mora imeti
delec alfa več kot 1,19 MeV: del energije vedno ostane produktom kot gibanje.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#primer4-prag
besedilo: »Produkti so težji od začetnih delcev, zato se energija ne sprosti, ampak porabi. Delec alfa mora prinesti vsaj $1{,}19\,\mathrm{MeV}$ kinetične energije (zaradi odboja v resnici še nekaj več).« -/
theorem primer4_prag {E : Type*} [NormedAddCommGroup E] (p p1 p2 : E) (m m1 m2 W : ℝ) (hm : 0 < m) (h1 : 0 < m1) (h2 : 0 < m2) (hp : p ≠ 0)
    (hgib : p = p1 + p2) (hW : W = ‖p‖ ^ 2 / (2 * m)) (hen : W + Wr (mN + mHe - (mO + mH)) = ‖p1‖ ^ 2 / (2 * m1) + ‖p2‖ ^ 2 / (2 * m2)) :
    mN + mHe < mO + mH ∧ 0 < W ∧ 1.19 < -Wr (mN + mHe - (mO + mH)) ∧ -Wr (mN + mHe - (mO + mH)) < W := by
  have a : 1.19 < -Wr (mN + mHe - (mO + mH)) := by rw [primer4_razlika]; unfold Wr; norm_num
  have b : 0 < ‖p1‖ ^ 2 / (2 * m1) + ‖p2‖ ^ 2 / (2 * m2) := by
    by_cases h : p1 = 0
    · have : p2 ≠ 0 := by rintro rfl; exact hp (by rw [hgib, h, add_zero])
      have : 0 < ‖p2‖ := norm_pos_iff.2 this
      positivity
    · have : 0 < ‖p1‖ := norm_pos_iff.2 h
      positivity
  refine ⟨by rw [primer4_pred, primer4_po]; norm_num, ?_, a, by linarith⟩
  have : 0 < ‖p‖ := norm_pos_iff.2 hp
  rw [hW]; positivity

example := primer4_prag (E := ℝ) 1 1 0 (1 / 4) (1 / (2 * (2 + -0.001280 * 931.5))) 1 2 (by norm_num) (by norm_num) (by norm_num) one_ne_zero (by norm_num)
  (by norm_num) (by rw [primer4_razlika]; unfold Wr; norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: razlika masnih števil je pri vsaki dovoljeni reakciji 0, razlika mas pa pri americiju ni 0.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#napaka-masna-stevila
besedilo: »»$\Delta m = 241 - 237 - 4 = 0$, torej se nič ne sprosti.« Masna števila se vedno ujemajo. Energija je skrita v majhnih razlikah natančnih mas, zato računaj z masami v u na šest decimalk.« -/
theorem napaka_masna_stevila : (241 - 237 - 4 : ℤ) = 0 ∧ (∀ levo desno, Ohrani levo desno → (levo.map Prod.fst).sum - (desno.map Prod.fst).sum = 0) ∧
    mAm - mNp - mHe = 0.006053 := by
  refine ⟨by norm_num, fun l d h => by rw [h.1, sub_self], ?_⟩
  rw [← primer2_razlika]; ring

example := napaka_masna_stevila.2.1 [(1, 0)] [(1, 0)] (by simp [Ohrani])

/-- Pogosta napaka: z enim samim nevtronom na desni ali brez vpadnega nevtrona se A pri cepitvi ne ujema.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#napaka-pozabljen-delec
besedilo: »Pri cepitvi kdo odšteje le en nevtron ali pozabi vpadnega. Pred računom zapiši vse delce in preveri $A$ in $Z$.« -/
theorem napaka_pozabljen_delec : ¬ Ohrani [(235, 92), (1, 0)] [(141, 56), (92, 36), (1, 0)] ∧
    ¬ Ohrani [(235, 92)] [(141, 56), (92, 36), (1, 0), (1, 0), (1, 0)] ∧
    Ohrani [(235, 92), (1, 0)] [(141, 56), (92, 36), (1, 0), (1, 0), (1, 0)] := by simp [Ohrani]

/-- Pogosta napaka: pri vsakem razpadu β⁻ (Z → Z + 1) je razlika mas z atomskimi masami M = m_jedro + Z mₑ kar M(starš) − M(hči); če elektron odšteješ še enkrat, je
rezultat za mₑ premajhen.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#napaka-elektron-dvakrat
besedilo: »Z atomskimi masami je $\Delta m = M(\text{starš}) - M(\text{hči})$; atomska masa hčerinskega atoma izsevani elektron že vsebuje, zato ga ne odštevaj še enkrat.« -/
theorem napaka_elektron_dvakrat (Z js jh me Ms Mh : ℝ) (hme : 0 < me) (hs : Ms = js + Z * me) (hh : Mh = jh + (Z + 1) * me) :
    js - (jh + me) = Ms - Mh ∧ Ms - Mh - me < js - (jh + me) := by
  have : js - (jh + me) = Ms - Mh := by rw [hs, hh]; ring
  exact ⟨this, by rw [this]; linarith⟩

example := napaka_elektron_dvakrat 6 1 1 1 7 8 one_pos (by norm_num) (by norm_num)

/-- Povzetek: predznak Δm je predznak reakcijske energije, 1 u da 931,5 MeV.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#povzetek-predznak
besedilo: »$1\,\mathrm{u}$ ustreza $931{,}5\,\mathrm{MeV}$; $\Delta m > 0$ energijo sprosti, $\Delta m < 0$ jo porabi.« -/
theorem povzetek_predznak (dm : ℝ) : |u * c0 ^ 2 / MeV0 - 931.5| < 0.05 ∧ (0 < dm ↔ 0 < Wr dm) ∧ (dm < 0 ↔ Wr dm < 0) := ⟨enota_u.2.1, predznak dm⟩

/-- Povzetek: pri jedru, ki je vsaj 50-krat težje od delca alfa, dobi delec alfa več kot 98 % energije.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#povzetek-odboj
besedilo: »gibalni količini sta enaki, lažji delec alfa dobi skoraj vso energijo.« -/
theorem povzetek_odboj (p m M W1 W2 : ℝ) (hp : p ≠ 0) (hm : 0 < m) (hM : 50 * m ≤ M) (h1 : W1 = p ^ 2 / (2 * m)) (h2 : W2 = (-p) ^ 2 / (2 * M)) :
    |p| = |-p| ∧ 0.98 * (W1 + W2) < W1 := by
  have hM0 : 0 < M := by linarith
  refine ⟨(abs_neg p).symm, ?_⟩
  have e := (delitev p m M W1 W2 _ hm hM0 h1 h2 rfl).1
  have pos : 0 < W1 + W2 := by rw [h1, h2, neg_sq]; positivity
  have : 0.98 < M / (M + m) := by rw [lt_div_iff₀ (by linarith)]; norm_num; linarith
  calc 0.98 * (W1 + W2) < M / (M + m) * (W1 + W2) := by gcongr
    _ = W1 := by rw [mul_comm]; exact e.symm

example := povzetek_odboj 1 1 50 _ _ one_ne_zero one_pos (by norm_num) rfl rfl

/-- Povzetek: vedenje števila cepitev glede na k.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#povzetek-faktor
besedilo: »$k < 1$ ugaša, $k = 1$ reaktor, $k > 1$ plaz« -/
theorem povzetek_faktor (N : ℕ → ℝ) (k : ℝ) (h0 : 0 < N 0) (hk : 0 < k) (h : ∀ n, N (n + 1) = k * N n) :
    (k < 1 → Tendsto N atTop (𝓝 0)) ∧ (k = 1 → ∀ n, N n = N 0) ∧ (1 < k → Tendsto N atTop atTop) := by
  obtain ⟨a, b, c⟩ := faktor_mnozenja N k h0 hk h
  exact ⟨fun h => (a h).2, b, fun h => (c h).2⟩

example := (povzetek_faktor (fun n => (1 / 2 : ℝ) ^ n) (1 / 2) (by norm_num) (by norm_num) (fun n => by ring)).1 (by norm_num)
example := (povzetek_faktor (fun _ => (1 : ℝ)) 1 (by norm_num) (by norm_num) (fun n => by ring)).2.1 rfl
example := (povzetek_faktor (fun n => (2 : ℝ) ^ n) 2 (by norm_num) (by norm_num) (fun n => by ring)).2.2 (by norm_num)

/-- Na sliki: pri k = 1 je število cepitev stalno, pri k = 2 se v vsaki generaciji podvoji (iz ene cepitve 1, 2, 4, 8, 16).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#slika-dve-verigi
besedilo: »Zgoraj vsaka cepitev sproži natanko eno novo: moč je stalna. Spodaj se število cepitev v vsaki generaciji podvoji« -/
theorem slika_dve_verigi (N M : ℕ → ℝ) (h : ∀ n, N (n + 1) = 1 * N n) (h' : ∀ n, M (n + 1) = 2 * M n) (h0 : M 0 = 1) :
    (∀ n, N n = N 0) ∧ (∀ n, M (n + 1) = 2 * M n) ∧ (M 1 = 2 ∧ M 2 = 4 ∧ M 3 = 8 ∧ M 4 = 16) := by
  refine ⟨fun n => by rw [generacije N 1 h n]; simp, h', ?_⟩
  have := generacije M 2 h'
  rw [this 1, this 2, this 3, this 4, h0]; norm_num

example := slika_dve_verigi (fun _ => 1) (fun n => 2 ^ n) (fun n => by norm_num) (fun n => by ring) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1: razlika mas je reakcijska energija, deljena s c².
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-razlika-mas
besedilo: »Razlika mas je ravno reakcijska energija, deljena s $c^2$.« -/
theorem kviz_razlika_mas (W dm c : ℝ) (hc : 0 < c) : W = dm * c ^ 2 ↔ dm = W / c ^ 2 := by
  rw [eq_div_iff (by positivity)]; exact eq_comm

example := kviz_razlika_mas 1 1 1 one_pos

/-- Kviz 1: razpad β⁻ na zgledu n → p + e⁻ + antinevtrino in pri ogljiku-14 (6 → 7 protonov, naboj ostane 6).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-naboj
besedilo: »Ohrani se naboj, ne število protonov: pri razpadu $\beta^-$ nastane nov proton, a tudi elektron z nabojem $-1$.« -/
theorem kviz_naboj : Ohrani [(1, 0)] [(1, 1), (0, -1), (0, 0)] ∧ Ohrani [(14, 6)] [(14, 7), (0, -1), (0, 0)] ∧ (7 : ℤ) = 6 + 1 ∧ (7 + -1 : ℤ) = 6 := by
  simp [Ohrani]

/-- Kviz 1: če so produkti težji, je Δm < 0 in energija negativna; pri Rutherfordovi −1,19 MeV (na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-tezji-produkti
besedilo: »Če so produkti težji, je $\Delta m < 0$ in reakcija energijo porabi, kot Rutherfordova ($-1{,}19\,\mathrm{MeV}$).« -/
theorem kviz_tezji_produkti (mpred mpo : ℝ) (h : mpred < mpo) : mpred - mpo < 0 ∧ Wr (mpred - mpo) < 0 ∧ |Wr (mN + mHe - (mO + mH)) - -1.19| < 0.005 := by
  have : mpred - mpo < 0 := by linarith
  exact ⟨this, (predznak _).2.1 this, primer4_energija⟩

example := kviz_tezji_produkti 1 2 (by norm_num)

/-- Kviz 2: korak 1 je pravilen.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-polonij-korak1
besedilo: »Korak 1 je pravilen: tako preveriš ohranitev nukleonov in naboja.« -/
theorem kviz_polonij_korak1 : Ohrani [(210, 84)] [(206, 82), (4, 2)] ∧ (210 : ℤ) = 206 + 4 ∧ (84 : ℤ) = 82 + 2 := by simp [Ohrani]

/-- Kviz 2: masna števila se pri vsaki dovoljeni reakciji ujemajo; Δm = 0,005806 u da 5,41 MeV (na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-polonij
besedilo: »Masna števila se zaradi ohranitve nukleonov vedno ujemajo. Vzeti je treba atomske mase v u: $\Delta m = 0{,}005806\,\mathrm{u}$, kar da $5{,}41\,\mathrm{MeV}$.« -/
theorem kviz_polonij : (∀ levo desno, Ohrani levo desno → (levo.map Prod.fst).sum = (desno.map Prod.fst).sum) ∧ |Wr 0.005806 - 5.41| < 0.005 :=
  ⟨fun _ _ h => h.1, by rw [abs_lt]; unfold Wr; norm_num⟩

example := kviz_polonij.1 [(1, 0)] [(1, 0)] (by simp [Ohrani])

/-- Kviz 3: z maso elektrona 0,000549 u (v lekciji ni navedena) da dvojno odštevanje 2,31 MeV namesto 2,82 MeV (na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-kobalt-elektron
besedilo: »Elektron si odštel dvakrat: atomska masa niklja že vsebuje elektron, ki nastane pri razpadu.« -/
theorem kviz_kobalt_elektron : |Wr (59.933817 - 59.930786 - 0.000549) - 2.31| < 0.005 ∧ |Wr (59.933817 - 59.930786) - 2.82| < 0.005 ∧
    Wr (59.933817 - 59.930786 - 0.000549) ≠ Wr (59.933817 - 59.930786) := by
  simp only [abs_lt]; unfold Wr; norm_num

/-- Kviz 3: 0,00303 je Δm v u (na pet decimalk); množenje z 931,5 da 2,82 MeV.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-kobalt-enote
besedilo: »To je $\Delta m$ v u. Pomnoži ga s $931{,}5\,\mathrm{MeV/u}$.« -/
theorem kviz_kobalt_enote : |(59.933817 - 59.930786 : ℝ) - 0.00303| < 0.000005 ∧ |(59.933817 - 59.930786 : ℝ) * 931.5 - 2.82| < 0.005 := by
  simp only [abs_lt]; norm_num

/-- Kviz 3: obrnjeni vrstni red da nasprotno vrednost −2,82 (na stotinko).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-kobalt-vrstni-red
besedilo: »Odštel si v napačnem vrstnem redu: masa pred minus masa po.« -/
theorem kviz_kobalt_vrstni_red : (∀ a b : ℝ, Wr (b - a) = -Wr (a - b)) ∧ |Wr (59.930786 - 59.933817) - -2.82| < 0.005 := by
  refine ⟨fun a b => by unfold Wr; ring, ?_⟩
  rw [abs_lt]; unfold Wr; norm_num

/-- Kviz 3: razlika mas natanko, energija na stotinko.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-kobalt
besedilo: »$\Delta m = 59{,}933817 - 59{,}930786 = 0{,}003031\,\mathrm{u}$, $W_\mathrm{r} = 0{,}003031 \cdot 931{,}5\,\mathrm{MeV} \approx 2{,}82\,\mathrm{MeV}$.« -/
theorem kviz_kobalt : (59.933817 - 59.930786 : ℝ) = 0.003031 ∧ Wr (59.933817 - 59.930786) = 0.003031 * 931.5 ∧ |(0.003031 * 931.5 : ℝ) - 2.82| < 0.005 := by
  simp only [abs_lt]; unfold Wr; norm_num

/-- Kviz 4: razmerje površina/prostornina krogle je 3/r, zato je pri manjši krogli večje.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-krogla
besedilo: »Pri manjši krogli je razmerje površina/prostornina večje« -/
theorem kviz_krogla (r R : ℝ) (hr : 0 < r) (h : r < R) : (4 * Real.pi * r ^ 2) / (4 / 3 * Real.pi * r ^ 3) = 3 / r ∧
    (4 * Real.pi * R ^ 2) / (4 / 3 * Real.pi * R ^ 3) < (4 * Real.pi * r ^ 2) / (4 / 3 * Real.pi * r ^ 3) := by
  have e : ∀ x : ℝ, 0 < x → (4 * Real.pi * x ^ 2) / (4 / 3 * Real.pi * x ^ 3) = 3 / x := fun x hx => by
    have := Real.pi_pos; field_simp
  rw [e r hr, e R (hr.trans h)]
  exact ⟨rfl, by gcongr⟩

example := kviz_krogla 1 2 one_pos (by norm_num)

/-- Kviz 5: med zaporednimi generacijami grafa (1000, 1050, 1103, 1158) je prirast 5 % (na desetinko odstotka).
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-pet-odstotkov
besedilo: »Število narašča za $5\,\%$ na generacijo« -/
theorem kviz_pet_odstotkov : (1050 / 1000 : ℝ) = 1.05 ∧ |(1103 / 1050 : ℝ) - 1.05| < 0.0005 ∧ |(1158 / 1103 : ℝ) - 1.05| < 0.0005 := by
  simp only [abs_lt]; norm_num

/-- Kviz 5: k = 1,05 > 1, zato število cepitev raste.
trditev: FIZ-SS-4/jedrske-reakcije-in-reaktor#kviz-faktor
besedilo: »$k = \dfrac{1050}{1000} = 1{,}05 > 1$, moč raste« -/
theorem kviz_faktor (N : ℕ → ℝ) (k : ℝ) (h0 : N 0 = 1000) (h1 : N 1 = 1050) (h : ∀ n, N (n + 1) = k * N n) :
    k = 1050 / 1000 ∧ k = 1.05 ∧ 1 < k ∧ StrictMono N := by
  have e : k = 1050 / 1000 := by have := h 0; rw [h0, zero_add, h1] at this; linarith
  have hk : 1 < k := by rw [e]; norm_num
  exact ⟨e, by rw [e]; norm_num, hk, ((faktor_mnozenja N k (by rw [h0]; norm_num) (by linarith) h).2.2 hk).1⟩

example := kviz_faktor (fun n => 1000 * 1.05 ^ n) 1.05 (by norm_num) (by norm_num) (fun n => by ring)

end Evklid.Lekcije.FIZ_SS_4.JedrskeReakcijeInReaktor
