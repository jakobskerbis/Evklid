/-
Obrazci generatorjev KEM: zgradba snovi, elektrokemija, ravnotežje, kisline in baze, hitrost, termokemija, plini in
koligativne lastnosti (polje `formula` v server/practice/generators/*.js).

Kako brati izreke: predpostavke so definicije količin in naravni zakoni (Q = I·t, Faradayev, Hessov, Raoultov, van 't
Hoffov in Arrheniusov zakon, zakon o delovanju mas, plinska enačba, zakon o hitrosti), ohranitev atomov, naboja in mase
ter valence (C 4, N 3, H in halogeni 1); obrazec iz njih sledi. Količine so realna števila brez enot, log je desetiški.
`konstanta P R` je zakon o delovanju mas: produkt koncentracij produktov P na koeficient, deljen s produktom za
reaktante R. Vsaka K_c v generatorju je primerek te definicije za svojo enačbo.
Približek šibke kisline (c − x ≈ c) ni enakost: obrazci z njim imajo vrstico `pogoj:`, izrek `napaka_priblizka` pa pove
točno zvezo med približkom in pravo vrednostjo.
Ni v Leanu: da zakoni in valence za resnične snovi veljajo (izkustvo), vrednosti konstant.
-/
module

public import Mathlib

public section

namespace Evklid.Generatorji.KemZakoni

/-- Zakon o delovanju mas: produkti `P` in reaktanti `R` kot seznama (koncentracija, koeficient). -/
noncomputable def konstanta (P R : List (ℝ × ℕ)) : ℝ :=
  (P.map fun p => p.1 ^ p.2).prod / (R.map fun p => p.1 ^ p.2).prod

/-! ## Zgradba atoma, vezi, molekule -/

/-- Masno število A = Z + N (protoni in nevtroni).
obrazec: »N = A - Z«
obrazec: »N(n^0) = A - Z« -/
theorem nevtroni (A Z N : ℝ) (h : A = Z + N) : N = A - Z := by
  linarith

example := nevtroni 37 17 20 (by norm_num)

/-- Naboj delca je q = Z − N(e⁻), Z = N(p⁺).
obrazec: »Z = e^- + q«
obrazec: »e^- = Z - q«
obrazec: »n(e^-) = Z - q«
obrazec: »N(e^-) = Z - \text{naboj}«
obrazec: »N(e^-) = N(p^+) - \text{naboj iona}« -/
theorem elektroni_iona (Z e q : ℝ) (h : q = Z - e) : Z = e + q ∧ e = Z - q := by
  constructor <;> linarith

example := elektroni_iona 11 10 1 (by norm_num)

/-- Nevtralen atom: naboj Z − N(e⁻) je 0.
obrazec: »N(e^-) = N(p^+)«
obrazec: »N(e^-) = Z« -/
theorem nevtralen_atom (Z e : ℝ) (h : Z - e = 0) : e = Z := by
  linarith

example := nevtralen_atom 8 8 (by norm_num)

/-- Lupin je k, v i-ti je a i elektronov; vsak elektron je v natanko eni lupini (disjunktna unija), atom je nevtralen.
obrazec: »Z = N(e^-) = \text{vsota elektronov v lupinah}«
obrazec: »Z = \text{vsota elektronov v lupinah}« -/
theorem elektroni_po_lupinah (k : ℕ) (a : Fin k → ℕ) (Z e : ℕ) (he : e = Fintype.card (Σ i, Fin (a i))) (hZ : Z = e) :
    Z = e ∧ e = ∑ i, a i ∧ Z = ∑ i, a i := by
  have h : e = ∑ i, a i := by simpa using he
  exact ⟨hZ, h, hZ.trans h⟩

example := elektroni_po_lupinah 3 (fun i => 2 + 6 * (i % 2 : ℕ)) 12 12 (by simp [Fin.sum_univ_succ]) rfl

/-- Elektroni v lupinah po vrsti: prva 2, druga 8, vmesne, zadnja z; atom je nevtralen.
Element je v 3. ali višji periodi (generator za 2. periodo pokaže obrazec iz `druga_perioda`).
obrazec: »Z = 2 + 8 + \dots + N(\text{zunanjih } e^-)« -/
theorem zadnja_lupina (vmesne : List ℕ) (z Z e : ℕ) (hZ : Z = e) (he : e = (2 :: 8 :: vmesne ++ [z]).sum) :
    Z = 2 + 8 + vmesne.sum + z := by
  rw [hZ, he]
  simp
  ring

example := zadnja_lupina [8] 2 20 20 rfl rfl

/-- V 2. periodi sta lupini dve: notranja ima 2 elektrona, zunanja z; atom je nevtralen.
obrazec: »Z = 2 + N(\text{zunanjih } e^-)« -/
theorem druga_perioda (z Z e : ℕ) (hZ : Z = e) (he : e = [2, z].sum) : Z = 2 + z := by
  rw [hZ, he]
  simp

example := druga_perioda 5 7 7 rfl rfl

/-- Helij ima eno samo lupino, zato so vsi elektroni zunanji; atom je nevtralen.
obrazec: »N(\text{zunanjih } e^-) = N(e^-) = Z« -/
theorem helij (Z e : ℕ) (lupine : List ℕ) (hn : lupine ≠ []) (h1 : lupine.length = 1) (he : e = lupine.sum)
    (hZ : Z = e) : lupine.getLast hn = e ∧ e = Z := by
  obtain ⟨a, rfl⟩ := List.length_eq_one_iff.1 h1
  exact ⟨by simp [he], hZ.symm⟩

example := helij 2 2 [2] (by simp) rfl rfl rfl

/-- Podlupina l (l = 0, …, n − 1) ima 2l + 1 orbital, vsaka orbitala največ 2 elektrona.
obrazec: »N_{orb} = n^2«
obrazec: »N_e = 2n^2« -/
theorem orbitale_v_lupini (n : ℕ) :
    ∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2 ∧ ∑ l ∈ Finset.range n, 2 * (2 * l + 1) = 2 * n ^ 2 := by
  have h : ∑ l ∈ Finset.range n, (2 * l + 1) = n ^ 2 := by
    induction n with
    | zero => rfl
    | succ k ih => rw [Finset.sum_range_succ, ih]; ring
  exact ⟨h, by rw [← Finset.mul_sum, h]⟩

/-- Atom Z odda d elektronov (kation).
obrazec: »\text{naboj} = +N(\text{oddanih } e^-)« -/
theorem naboj_kationa (Z d e : ℤ) (h : e = Z - d) : Z - e = d := by
  linarith

example := naboj_kationa 12 2 10 (by norm_num)

/-- Atom z z zunanjimi elektroni jih sprejme 8 − z.
obrazec: »\text{naboj} = -(8 - N(\text{zunanjih } e^-))«
pogoj: »nekovina doseže oktet (vodik doseže 2)« -/
theorem naboj_aniona (Z z e : ℤ) (h : e = Z + (8 - z)) : Z - e = -(8 - z) := by
  linarith

example := naboj_aniona 17 7 18 (by norm_num)

/-- Formulska enota ima x kationov z nabojem a in y anionov.
obrazec: »N(\text{ionov}) = x + y«
obrazec: »N(e^-) = x \cdot \text{naboj kationa}« -/
theorem formulska_enota (x y a : ℕ) : Fintype.card (Fin x ⊕ Fin y) = x + y ∧ ∑ _i : Fin x, a = x * a := by
  simp

/-- Vsaka skupna vez prinese atomu en elektron; oktet pomeni z + b = 8.
obrazec: »N(\text{vezi}) = 8 - N(\text{zunanjih } e^-)«
pogoj: »atom doseže oktet (ne velja za H in B)« -/
theorem oktet (z b : ℝ) (h : z + b = 8) : b = 8 - z := by
  linarith

example := oktet 7 1 (by norm_num)

/-- Zunanji elektroni so vsi v parih (veznih ali neveznih), v vsakem paru dva.
obrazec: »N(\text{zunanjih } e^-) = 2 \cdot (N_{vezni} + N_{nevezni})«
obrazec: »N_\text{nevezni} = \dfrac{N_{e^-} - 2N_\text{vezni}}{2}« -/
theorem elektronski_pari (e v n : ℝ) (h : e = 2 * v + 2 * n) : e = 2 * (v + n) ∧ n = (e - 2 * v) / 2 := by
  constructor <;> linarith

example := elektronski_pari 8 2 2 (by norm_num)

/-- Osrednji atom ima v valenčnih elektronov in formalni naboj f; preostalih v − f je v vezeh (b, po en na vez) ali v p
neveznih parih. V NH₄⁺ je f = 1, v I₃⁻ je f = −1; obrazec brez f velja za f = 0 in ga generator pokaže samo pri nenabitih
molekulah.
obrazec: »\text{št. nevezanih parov} = \dfrac{\text{valenčni } e^- - \text{formalni naboj} - \text{elektroni v vezeh}}{2}«
obrazec: »\text{št. nevezanih parov} = \dfrac{\text{valenčni } e^- - \text{elektroni v vezeh}}{2}« -/
theorem nevezni_pari_osrednjega_atoma (v f b p : ℝ) (h : v - f = b + 2 * p) :
    p = (v - f - b) / 2 ∧ (f = 0 → p = (v - b) / 2) := by
  refine ⟨by linarith, fun hf => by linarith⟩

example := nevezni_pari_osrednjega_atoma 5 1 4 0 (by norm_num)
-- SO₂ z dvojnima vezema: 6 valenčnih, 4 v vezeh, f = 0, en nevezani par
example : (1 : ℝ) = (6 - 4) / 2 := (nevezni_pari_osrednjega_atoma 6 0 4 1 (by norm_num)).2 rfl

/-- Atomi 1, …, k imajo z i zunanjih elektronov; vseh skupaj je toliko, kot jih je v uniji.
obrazec: »N = \sum N(\text{zunanjih } e^-)\ \text{vseh atomov}« -/
theorem zunanji_elektroni_molekule (k : ℕ) (z : Fin k → ℕ) : Fintype.card (Σ i, Fin (z i)) = ∑ i, z i := by
  simp

/-- Ogljik ima štiri vezi: s do sosednjih C, h do H.
obrazec: »N(\mathrm{H}\ \text{na C}) = 4 - N(\text{vezi do sosedov})« -/
theorem vodiki_na_ogljiku (s h : ℝ) (hv : s + h = 4) : h = 4 - s := by
  linarith

example := vodiki_na_ogljiku 2 2 (by norm_num)

/-- Povezana molekula brez obročev ima a − 1 enojnih vezi; dvojna in trojna vez dodata d parov.
obrazec: »N = (N_{atomov} - 1) + N_{dodatnih\ parov}«
pogoj: »molekula nima obročev« -/
theorem vezni_pari_v_molekuli (a s d N : ℝ) (hs : s + 1 = a) (hN : N = s + d) : N = (a - 1) + d := by
  linarith

example := vezni_pari_v_molekuli 9 8 0 8 (by norm_num) (by norm_num)

/-- Alkan z n ogljiki in h vodiki: vsota valenc 4n + h je dvakrat število vezi, vezi je n + h − 1 (brez obročev).
obrazec: »M = n A_r(\mathrm{C}) + (2n + 2) A_r(\mathrm{H})«
obrazec: »n = \dfrac{M - 2 A_r(\mathrm{H})}{A_r(\mathrm{C}) + 2 A_r(\mathrm{H})}« -/
theorem vodiki_v_alkanu (n h C H M : ℝ) (hC : 0 < C) (hH : 0 < H) (hv : 4 * n + h = 2 * (n + h - 1))
    (hM : M = n * C + h * H) : M = n * C + (2 * n + 2) * H ∧ n = (M - 2 * H) / (C + 2 * H) := by
  have hh : h = 2 * n + 2 := by linarith
  subst hh hM
  refine ⟨rfl, ?_⟩
  rw [eq_div_iff (by positivity)]
  ring

example := vodiki_v_alkanu 5 12 12 1 72 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Veriga R = CₙH_h pri COOH: vsota valenc ogljikov 4n je 2(n − 1 + k) za vezi med ogljiki, h za vezi
do vodikov in 1 za vez do skupine COOH.
obrazec: »k = \dfrac{(2n + 1) - N(\mathrm{H})}{2}« -/
theorem dvojne_vezi_v_verigi (n h k : ℝ) (hv : 4 * n = 2 * (n - 1 + k) + h + 1) :
    k = ((2 * n + 1) - h) / 2 := by
  linarith

example := dvojne_vezi_v_verigi 17 29 3 (by norm_num)

/-- Molekula CₙH_hO₂ brez obročev: atomov je n + h + 2, enojnih vezi en manj, dvojne so C=O in d vezi C=C.
obrazec: »N(\mathrm{H}) = 2n - 2 \cdot N(\text{dvojnih vezi})« -/
theorem vodiki_mascobne_kisline (n h d : ℝ) (hv : 4 * n + h + 2 * 2 = 2 * ((n + h + 2 - 1) + 1 + d)) :
    h = 2 * n - 2 * d := by
  linarith

example := vodiki_mascobne_kisline 18 32 2 (by norm_num)

/-- Valence: C 4, O 2, H in X 1, N 3. Vseh vezi (večkratne štete večkrat) je V; DoU = V − (število atomov − 1). Kisik
stopnje nenasičenosti ne spremeni.
obrazec: »\text{DoU} = C - \dfrac{H + X}{2} + \dfrac{N}{2} + 1« -/
theorem stopnja_nenasicenosti (C H X N O V D : ℝ) (hv : 4 * C + H + X + 3 * N + 2 * O = 2 * V)
    (hD : D = V - (C + H + X + N + O - 1)) : D = C - (H + X) / 2 + N / 2 + 1 := by
  linarith

example := stopnja_nenasicenosti 3 6 0 0 1 10 1 (by norm_num) (by norm_num)

/-- μ = 2·√(S(S + 1)) v enotah BM; n neparnih elektronov s spinom 1/2 da S = n/2.
obrazec: »\mu = \sqrt{n(n+2)}\ \mathrm{BM}« -/
theorem magnetni_moment (n S μ : ℝ) (hS : S = n / 2) (hμ : μ = 2 * √(S * (S + 1))) : μ = √(n * (n + 2)) := by
  rw [hμ, hS, show n * (n + 2) = 2 ^ 2 * (n / 2 * (n / 2 + 1)) by ring,
    Real.sqrt_mul (show (0 : ℝ) ≤ 2 ^ 2 by norm_num), Real.sqrt_sq (by norm_num)]

example := magnetni_moment 3 1.5 (2 * √(1.5 * (1.5 + 1))) (by norm_num) rfl

/-- Vsaka od n stereogenih enot (kiralni ogljik, dvojna vez s cis-trans izomerijo) ima dve razporeditvi; vsak izomer ustreza vsaj eni izbiri (mezo oblike več izbiram).
obrazec: »N \le 2^n« -/
theorem stereoizomeri (n : ℕ) (Izomer : Type) [Fintype Izomer] (f : (Fin n → Bool) → Izomer)
    (hf : Function.Surjective f) : Fintype.card Izomer ≤ 2 ^ n := by
  simpa using Fintype.card_le_of_surjective f hf

example := stereoizomeri 2 (Fin 2 → Bool) id Function.surjective_id

/-- Vsak od k atomov spremeni oksidacijsko število za Δ (odda ali sprejme |Δ| elektronov).
obrazec: »N_{e^-} = |\Delta\,\text{OŠ}| \cdot \text{število atomov}«
obrazec: »\text{število } e^- = |\Delta\,\text{OŠ}| \cdot \text{število atomov}« -/
theorem preneseni_elektroni (k : ℕ) (Δ : ℤ) : ∑ _i : Fin k, |Δ| = |Δ| * k := by
  simp [mul_comm]

/-- Naboj kompleksa je vsota oksidacijskega števila x centralnega iona in nabojev ligandov; spojina je nevtralna.
obrazec: »z_\mathrm{k} = x + \sum z_\mathrm{L}«
obrazec: »z_\mathrm{k} = -\sum z(\text{protiioni})« -/
theorem naboj_kompleksa (x zk : ℤ) (ligandi protiioni : List ℤ) (hk : zk = (x :: ligandi).sum)
    (h0 : zk + protiioni.sum = 0) : zk = x + ligandi.sum ∧ zk = -protiioni.sum := by
  exact ⟨by rw [hk, List.sum_cons], by linarith⟩

example := naboj_kompleksa 4 (-2) [-1, -1, -1, -1, -1, -1] [1, 1] (by simp) (by simp)

/-! ## Beljakovine in polimeri -/

/-- Vsaka vez združi dve verigi v eno in odcepi eno molekulo vode: iz n enot po b vezeh ostane v verig.
obrazec: »N(\text{vezi}) = N(\text{AK}) - N(\text{verig})« -/
theorem peptidne_vezi (n b v : ℝ) (h : n - b = v) : b = n - v := by
  linarith

example := peptidne_vezi 10 8 2 (by norm_num)

/-- n enot v eni verigi (n − b = 1), z vsako vezjo se odcepi ena voda.
obrazec: »N(\text{vez}) = n - 1«
obrazec: »N(\mathrm{H_2O}) = N(\text{vez}) = n - 1«
obrazec: »N(\text{vezi}) = N(\mathrm{H_2O}) = n - 1«
obrazec: »N(\text{vezi}) = n - 1« -/
theorem vezi_v_eni_verigi (n b w : ℝ) (hb : n - b = 1) (hw : w = b) : b = n - 1 ∧ w = b := by
  exact ⟨by linarith, hw⟩

example := vezi_v_eni_verigi 10 9 9 (by norm_num) (by norm_num)

/-- Masa se ohrani: vsota mas aminokislin je masa peptida in n − 1 odcepljenih molekul vode.
obrazec: »M(\text{peptid}) = \sum M(\text{aminokislin}) - (n - 1) \cdot M(\mathrm{H_2O})« -/
theorem molska_masa_peptida (n : ℕ) (Mi : Fin n → ℝ) (M V : ℝ) (h : ∑ i, Mi i = M + (n - 1) * V) :
    M = ∑ i, Mi i - (n - 1) * V := by
  linarith

example := molska_masa_peptida 2 (fun _ => 75) 132 18 (by norm_num [Fin.sum_univ_succ])

/-- Dipeptid: ena odcepljena voda (V); velja za mase in za število atomov.
obrazec: »M = M_1 + M_2 - M(\mathrm{H_2O})«
obrazec: »M = \sum M(\text{aminokislin}) - 1 \cdot M(\mathrm{H_2O})«
obrazec: »\text{dipeptid} = \text{AK}_1 + \text{AK}_2 - \mathrm{H_2O}« -/
theorem molska_masa_dipeptida (M₁ M₂ M V : ℝ) (h : M₁ + M₂ = M + V) :
    M = M₁ + M₂ - V ∧ M = M₁ + M₂ - 1 * V := by
  constructor <;> linarith

example := molska_masa_dipeptida 75 89 146 18 (by norm_num)

/-- Tripeptid nastane v dveh korakih, v vsakem se odcepi ena voda (V).
obrazec: »M = M_1 + M_2 + M_3 - 2 \cdot M(\mathrm{H_2O})«
obrazec: »M = \sum M(\text{aminokislin}) - 2 \cdot M(\mathrm{H_2O})« -/
theorem molska_masa_tripeptida (M₁ M₂ M₃ D M V : ℝ) (h₁ : M₁ + M₂ = D + V) (h₂ : D + M₃ = M + V) :
    M = M₁ + M₂ + M₃ - 2 * V := by
  linarith

example := molska_masa_tripeptida 75 89 75 146 203 18 (by norm_num) (by norm_num)

/-- N molekul diamina in N molekul dikisline: 2N enot v eni verigi, 2N − 1 vezi in toliko odcepljenih vod w.
obrazec: »N(\mathrm{H_2O}) = 2N - 1«
obrazec: »M = N \cdot (M_1 + M_2) - (2N - 1) \cdot M(\mathrm{H_2O})« -/
theorem najlon (N w M₁ M₂ M V : ℝ) (hv : 2 * N - w = 1) (hM : N * M₁ + N * M₂ = M + w * V) :
    w = 2 * N - 1 ∧ M = N * (M₁ + M₂) - (2 * N - 1) * V := by
  have hw : w = 2 * N - 1 := by linarith
  subst hw
  exact ⟨rfl, by linarith⟩

example := najlon 2 3 116 146 470 18 (by norm_num) (by norm_num)

/-- Zaporedja n aminokislin iz k vrst (ponavljanje dovoljeno) in razporeditve k različnih aminokislin.
obrazec: »N = k^n«
obrazec: »N = k! = k \cdot (k - 1) \cdots 1« -/
theorem stevilo_peptidov (k n : ℕ) :
    Fintype.card (Fin n → Fin k) = k ^ n ∧ Fintype.card (Equiv.Perm (Fin k)) = k.factorial ∧
    k.factorial = ∏ i ∈ Finset.range k, (k - i) := by
  refine ⟨by simp, by simp [Fintype.card_perm], ?_⟩
  rw [← Nat.descFactorial_eq_prod_range, Nat.descFactorial_self]

/-- Pri pH = pI je kationa toliko kot aniona: [H⁺]² = K₁·K₂ (iz K₁ = [H⁺][±]/[+], K₂ = [H⁺][−]/[±], [+] = [−]).
obrazec: »\mathrm{pI} = \dfrac{\mathrm{p}K_\mathrm{a1} + \mathrm{p}K_\mathrm{a2}}{2}«
obrazec: »\mathrm{p}K_\mathrm{a2} = 2\,\mathrm{pI} - \mathrm{p}K_\mathrm{a1}«
pogoj: »stranska skupina aminokisline ne ionizira« -/
theorem izoelektricna_tocka (h k d a K₁ K₂ : ℝ) (hh : 0 < h) (hk : 0 < k) (hd : 0 < d) (h₁ : K₁ = h * d / k)
    (h₂ : K₂ = h * a / d) (he : k = a) :
    -Real.logb 10 h = (-Real.logb 10 K₁ + -Real.logb 10 K₂) / 2 ∧
    -Real.logb 10 K₂ = 2 * -Real.logb 10 h - -Real.logb 10 K₁ := by
  have hp : K₁ * K₂ = h * h := by subst h₁ h₂ he; field_simp
  have h1 : 0 < K₁ := by subst h₁; positivity
  have h2 : 0 < K₂ := by subst h₂ he; positivity
  have hl := congrArg (Real.logb 10) hp
  rw [Real.logb_mul h1.ne' h2.ne', Real.logb_mul hh.ne' hh.ne'] at hl
  constructor <;> linarith

example := izoelektricna_tocka 0.1 2 4 2 0.2 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- R_f = pot lise / pot topila je za isto snov v enakih pogojih enak.
obrazec: »l_\mathrm{a}' = R_\mathrm{f} \cdot l_\mathrm{t}'« -/
theorem kromatografija (R l l' : ℝ) (hl' : 0 < l') (h : R = l / l') : l = R * l' := by
  rw [h]
  field_simp

example := kromatografija 0.72 3.6 5 (by norm_num) (by norm_num)

/-! ## Radikalsko halogeniranje -/

/-- Hitrost nastajanja produkta je sorazmerna s številom vodikov in njihovo reaktivnostjo (N·r); a je »t« ali »s«.
obrazec: »x_\mathrm{t} = \dfrac{N_\mathrm{t} \cdot r_\mathrm{t}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{t} r_\mathrm{t}}«
obrazec: »x_\mathrm{t} = \dfrac{N_\mathrm{t} r_\mathrm{t}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{t} r_\mathrm{t}}«
obrazec: »x_\mathrm{s} = \dfrac{N_\mathrm{s} \cdot r_\mathrm{s}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{s} r_\mathrm{s}}«
obrazec: »x_\mathrm{s} = \dfrac{N_\mathrm{s} r_\mathrm{s}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{s} r_\mathrm{s}}«
obrazec: »x_\mathrm{p} = \dfrac{N_\mathrm{p} \cdot r_\mathrm{p}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{t} r_\mathrm{t}}«
obrazec: »x_\mathrm{p} = \dfrac{N_\mathrm{p} \cdot r_\mathrm{p}}{N_\mathrm{p} r_\mathrm{p} + N_\mathrm{s} r_\mathrm{s}}« -/
theorem delez_produktov (k Np rp Na ra vp va xp xa : ℝ) (hk : 0 < k) (h₁ : vp = k * (Np * rp))
    (h₂ : va = k * (Na * ra)) (h₃ : xp = vp / (vp + va)) (h₄ : xa = va / (vp + va)) :
    xa = Na * ra / (Np * rp + Na * ra) ∧ xp = Np * rp / (Np * rp + Na * ra) := by
  subst h₃ h₄ h₁ h₂
  rw [← mul_add, mul_div_mul_left _ _ hk.ne', mul_div_mul_left _ _ hk.ne']
  exact ⟨rfl, rfl⟩

example := delez_produktov 2 6 1 4 3.8 12 30.4 (12 / 42.4) (30.4 / 42.4) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Vsi vodiki enako reaktivni.
obrazec: »x_\mathrm{t} = \dfrac{N_\mathrm{t}}{N_\mathrm{p} + N_\mathrm{t}}« -/
theorem delez_pri_enaki_reaktivnosti (k Np Nt vp vt x : ℝ) (hk : 0 < k) (h₁ : vp = k * Np)
    (h₂ : vt = k * Nt) (h₃ : x = vt / (vp + vt)) : x = Nt / (Np + Nt) := by
  rw [h₃, h₁, h₂, ← mul_add, mul_div_mul_left _ _ hk.ne']

example := delez_pri_enaki_reaktivnosti 2 9 1 18 2 0.1 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Reaktivnost primarnega vodika je enota (r_p = 1); a je »t« ali »s«.
obrazec: »r_\mathrm{s} = \dfrac{x_\mathrm{s} / N_\mathrm{s}}{x_\mathrm{p} / N_\mathrm{p}}«
obrazec: »r_\mathrm{t} = \dfrac{x_\mathrm{t} / N_\mathrm{t}}{x_\mathrm{p} / N_\mathrm{p}}« -/
theorem relativna_reaktivnost (Np Na ra xp xa : ℝ) (hNp : 0 < Np) (hNa : 0 < Na) (hra : 0 < ra)
    (h₁ : xp = Np * 1 / (Np * 1 + Na * ra)) (h₂ : xa = Na * ra / (Np * 1 + Na * ra)) :
    ra = xa / Na / (xp / Np) := by
  subst h₁ h₂
  field_simp

example := relativna_reaktivnost 6 4 3 (6 / 18) (12 / 18) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-! ## Elektrokemija -/

/-- I = Q/t.
obrazec: »Q = I \cdot t«
obrazec: »Q = I t« -/
theorem naboj_iz_toka (Q I t : ℝ) (ht : 0 < t) (h : I = Q / t) : Q = I * t := by
  subst h
  field_simp

example := naboj_iz_toka 100 2 50 (by norm_num) (by norm_num)

/-- obrazec: »t = \dfrac{Q}{I}« -/
theorem cas_iz_toka (Q I t : ℝ) (hI : 0 < I) (h : Q = I * t) : t = Q / I := by
  subst h
  field_simp

example := cas_iz_toka 100 2 50 (by norm_num) (by norm_num)

/-- Mol elektronov ima naboj F, na delec se porabi z elektronov: Q = n(e⁻)·F, n(e⁻) = z·n, n = m/M.
obrazec: »n(e^-) = \dfrac{Q}{F}«
obrazec: »n = \dfrac{Q}{F}«
obrazec: »Q = z \cdot n \cdot F«
obrazec: »n = \dfrac{Q}{z F}«
obrazec: »n(e^-) = z \cdot \dfrac{m}{M}« -/
theorem faraday_mnozina (Q F z ne n m M : ℝ) (hF : 0 < F) (hz : 0 < z) (hQ : Q = ne * F) (he : ne = z * n)
    (hn : n = m / M) : ne = Q / F ∧ Q = z * n * F ∧ n = Q / (z * F) ∧ ne = z * (m / M) := by
  subst hQ he hn
  exact ⟨by field_simp, rfl, by field_simp, rfl⟩

example := faraday_mnozina 400 100 2 4 2 128 64 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Al³⁺ + 3 e⁻ → Al: ohranitev Al in naboja.
obrazec: »n(\mathrm{Al}) = \dfrac{n(e^-)}{3}« -/
theorem izlocen_aluminij (Al3 e Al : ℝ) (h : Al3 = Al ∧ 3 * Al3 - e = 0) : Al = e / 3 := by
  linarith [h.1, h.2]

example := izlocen_aluminij 2 6 2 (by norm_num)

/-- Q = I·t = z·n·F, m = n·M.
obrazec: »m = \dfrac{Q \cdot M}{z \cdot F}«
obrazec: »m = \dfrac{Q M}{z F}«
obrazec: »m = \dfrac{I t M}{z F}«
obrazec: »t = \dfrac{m z F}{M I}« -/
theorem faraday_masa (Q I t F z n m M : ℝ) (hI₀ : 0 < I) (hF : 0 < F) (hz : 0 < z) (hM : 0 < M)
    (hI : Q = I * t) (hQ : Q = z * n * F) (hm : m = n * M) :
    m = Q * M / (z * F) ∧ m = I * t * M / (z * F) ∧ t = m * z * F / (M * I) := by
  rw [← hI, hm, hQ]
  refine ⟨by field_simp, by field_simp, ?_⟩
  rw [eq_div_iff (by positivity)]
  linear_combination M * hQ - M * hI

example := faraday_masa 400 4 100 100 2 2 128 64 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num)

/-- Cu²⁺ + 2 e⁻ → Cu.
obrazec: »m = \dfrac{I t}{2F} \cdot M« -/
theorem faraday_baker (I t F n m M : ℝ) (hF : 0 < F) (hQ : I * t = 2 * n * F) (hm : m = n * M) :
    m = I * t / (2 * F) * M := by
  rw [hm, hQ]
  field_simp

example := faraday_baker 4 100 100 2 128 64 (by norm_num) (by norm_num) (by norm_num)

/-- E°(člen) = E°(katoda) − E°(anoda).
obrazec: »E^\circ(\text{anoda}) = E^\circ(\text{katoda}) - E^\circ_\text{člen}« -/
theorem napetost_clena (Ek Ea Ec : ℝ) (h : Ec = Ek - Ea) : Ea = Ek - Ec := by
  linarith

example := napetost_clena 0.8 0.34 0.46 (by norm_num)

/-- Največje električno delo je W = Q·E, Q = n·F, prosta entalpija se za toliko zmanjša (ΔG = −W).
obrazec: »\Delta G^\circ = -n F E^\circ_{cell}« -/
theorem prosta_entalpija_clena (n F E Q W ΔG : ℝ) (hQ : Q = n * F) (hW : W = Q * E) (hG : ΔG = -W) :
    ΔG = -(n * F * E) := by
  rw [hG, hW, hQ]

example := prosta_entalpija_clena 2 96500 0.19 193000 36670 (-36670) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Kemijsko ravnotežje -/

/-- obrazec: »K_c = \dfrac{[\mathrm{C}]}{[\mathrm{A}][\mathrm{B}]}« -/
theorem K_AB_C (A B C : ℝ) : konstanta [(C, 1)] [(A, 1), (B, 1)] = C / (A * B) := by
  simp [konstanta]

/-- CO + H₂O ⇌ CO₂ + H₂.
obrazec: »K_c = \dfrac{[\mathrm{CO_{2}}][\mathrm{H_{2}}]}{[\mathrm{CO}][\mathrm{H_{2}O}]}«
obrazec: »K_c = \dfrac{[\mathrm{CO_2}][\mathrm{H_2}]}{[\mathrm{CO}][\mathrm{H_2O}]}« -/
theorem K_vodni_plin (CO H2O CO2 H2 : ℝ) :
    konstanta [(CO2, 1), (H2, 1)] [(CO, 1), (H2O, 1)] = CO2 * H2 / (CO * H2O) := by
  simp [konstanta]

/-- N₂O₄ ⇌ 2 NO₂.
obrazec: »K_c = \dfrac{[\mathrm{NO_{2}}]^2}{[\mathrm{N_{2}O_{4}}]}«
obrazec: »K_c = \dfrac{[\mathrm{NO_2}]^2}{[\mathrm{N_2O_4}]}«
obrazec: »K_c = \dfrac{[\mathrm{NO_{2}}]^{2}}{[\mathrm{N_{2}O_{4}}]}« -/
theorem K_N2O4 (N2O4 NO2 : ℝ) : konstanta [(NO2, 2)] [(N2O4, 1)] = NO2 ^ 2 / N2O4 := by
  simp [konstanta]

/-- PCl₅ ⇌ PCl₃ + Cl₂.
obrazec: »K_c = \dfrac{[\mathrm{PCl_{3}}][\mathrm{Cl_{2}}]}{[\mathrm{PCl_{5}}]}«
obrazec: »K_c = \dfrac{[\mathrm{PCl_3}][\mathrm{Cl_2}]}{[\mathrm{PCl_5}]}« -/
theorem K_PCl5 (PCl5 PCl3 Cl2 : ℝ) : konstanta [(PCl3, 1), (Cl2, 1)] [(PCl5, 1)] = PCl3 * Cl2 / PCl5 := by
  simp [konstanta]

/-- N₂ + O₂ ⇌ 2 NO.
obrazec: »K_c = \dfrac{[\mathrm{NO}]^2}{[\mathrm{N_{2}}][\mathrm{O_{2}}]}« -/
theorem K_NO (N2 O2 NO : ℝ) : konstanta [(NO, 2)] [(N2, 1), (O2, 1)] = NO ^ 2 / (N2 * O2) := by
  simp [konstanta]

/-- H₂ + I₂ ⇌ 2 HI.
obrazec: »K_c = \dfrac{[\mathrm{HI}]^2}{[\mathrm{H_{2}}][\mathrm{I_{2}}]}«
obrazec: »K_c = \dfrac{[\mathrm{HI}]^2}{[\mathrm{H_2}][\mathrm{I_2}]}«
obrazec: »K_c = \dfrac{[\mathrm{HI}]^{2}}{[\mathrm{H_{2}}] [\mathrm{I_{2}}]}« -/
theorem K_HI (H2 I2 HI : ℝ) : konstanta [(HI, 2)] [(H2, 1), (I2, 1)] = HI ^ 2 / (H2 * I2) := by
  simp [konstanta]

/-- N₂ + 3 H₂ ⇌ 2 NH₃.
obrazec: »K_c = \dfrac{[\mathrm{NH_{3}}]^{2}}{[\mathrm{N_{2}}] [\mathrm{H_{2}}]^{3}}« -/
theorem K_NH3 (N2 H2 NH3 : ℝ) : konstanta [(NH3, 2)] [(N2, 1), (H2, 3)] = NH3 ^ 2 / (N2 * H2 ^ 3) := by
  simp [konstanta]

/-- 2 SO₂ + O₂ ⇌ 2 SO₃.
obrazec: »K_c = \dfrac{[\mathrm{SO_3}]^2}{[\mathrm{SO_2}]^2[\mathrm{O_2}]}«
obrazec: »K_c = \dfrac{[\mathrm{SO_{3}}]^{2}}{[\mathrm{SO_{2}}]^{2} [\mathrm{O_{2}}]}« -/
theorem K_SO3 (SO2 O2 SO3 : ℝ) : konstanta [(SO3, 2)] [(SO2, 2), (O2, 1)] = SO3 ^ 2 / (SO2 ^ 2 * O2) := by
  simp [konstanta]

/-- Iz K_c = [CO₂][H₂]/([CO][H₂O]) in K_c' = [PCl₃][Cl₂]/[PCl₅].
obrazec: »[\mathrm{CO_2}] = \dfrac{K_c [\mathrm{CO}][\mathrm{H_2O}]}{[\mathrm{H_2}]}«
obrazec: »[\mathrm{PCl_5}] = \dfrac{[\mathrm{PCl_3}][\mathrm{Cl_2}]}{K_c}« -/
theorem ravnotezne_koncentracije (CO H2O CO2 H2 PCl5 PCl3 Cl2 K K' : ℝ) (hCO : 0 < CO) (hH2O : 0 < H2O)
    (hH2 : 0 < H2) (hPCl5 : 0 < PCl5) (hK' : 0 < K')
    (h₁ : K = konstanta [(CO2, 1), (H2, 1)] [(CO, 1), (H2O, 1)])
    (h₂ : K' = konstanta [(PCl3, 1), (Cl2, 1)] [(PCl5, 1)]) :
    CO2 = K * CO * H2O / H2 ∧ PCl5 = PCl3 * Cl2 / K' := by
  have h₃ : K' = PCl3 * Cl2 / PCl5 := by rw [h₂]; simp [konstanta]
  have h₄ : K = CO2 * H2 / (CO * H2O) := by rw [h₁]; simp [konstanta]
  refine ⟨by rw [h₄]; field_simp, ?_⟩
  rw [eq_div_iff hK'.ne', h₃]
  field_simp

example := ravnotezne_koncentracije 1 2 4 3 2 4 3 6 6 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num [konstanta]) (by norm_num [konstanta])

/-- Koncentracije so nenegativne.
obrazec: »[\mathrm{HI}] = \sqrt{K_c [\mathrm{H_2}][\mathrm{I_2}]}«
obrazec: »[\mathrm{NO_2}] = \sqrt{K_c [\mathrm{N_2O_4}]}« -/
theorem ravnotezne_koncentracije_koren (H2 I2 HI N2O4 NO2 K K' : ℝ) (hH2 : 0 < H2) (hI2 : 0 < I2)
    (hHI : 0 < HI) (hN2O4 : 0 < N2O4) (hNO2 : 0 < NO2) (h₁ : K = konstanta [(HI, 2)] [(H2, 1), (I2, 1)])
    (h₂ : K' = konstanta [(NO2, 2)] [(N2O4, 1)]) : HI = √(K * H2 * I2) ∧ NO2 = √(K' * N2O4) := by
  constructor
  · rw [h₁, show konstanta [(HI, 2)] [(H2, 1), (I2, 1)] * H2 * I2 = HI ^ 2 by simp [konstanta]; field_simp,
      Real.sqrt_sq hHI.le]
  · rw [h₂, show konstanta [(NO2, 2)] [(N2O4, 1)] * N2O4 = NO2 ^ 2 by simp [konstanta]; field_simp,
      Real.sqrt_sq hNO2.le]

example := ravnotezne_koncentracije_koren 1 2 2 1 3 2 9 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num [konstanta]) (by norm_num [konstanta])

/-- H₂ + I₂ ⇌ 2 HI: začetni koncentraciji sta a in b, ravnotežne h, i, y (ohranitev H in I); x = a − h je zreagirani H₂.
obrazec: »K_c = \dfrac{(2x)^2}{(a - x)(b - x)}« -/
theorem K_iz_zacetnih_HI (a b h i y x K : ℝ) (hH : 2 * a = 2 * h + y) (hI : 2 * b = 2 * i + y) (hx : x = a - h)
    (hK : K = konstanta [(y, 2)] [(h, 1), (i, 1)]) : K = (2 * x) ^ 2 / ((a - x) * (b - x)) := by
  rw [hK, show y = 2 * x by linarith, show h = a - x by linarith, show i = b - x by linarith]
  simp [konstanta]

example := K_iz_zacetnih_HI 2 3 1 2 2 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [konstanta])

/-- H₂ + I₂ ⇌ 2 HI z enakima začetnima koncentracijama c₀; ravnotežne so h, i, y (ohranitev H in I), x = c₀ − h.
obrazec: »K_c = \dfrac{(2x)^2}{(c_0 - x)^2}«
obrazec: »\sqrt{K_c} = \dfrac{2x}{c_0 - x}« -/
theorem K_iz_enakih_zacetnih_HI (c₀ h i y x K : ℝ) (hh : 0 < h) (hy : 0 < y) (hH : 2 * c₀ = 2 * h + y)
    (hI : 2 * c₀ = 2 * i + y) (hx : x = c₀ - h) (hK : K = konstanta [(y, 2)] [(h, 1), (i, 1)]) :
    K = (2 * x) ^ 2 / (c₀ - x) ^ 2 ∧ √K = 2 * x / (c₀ - x) := by
  have h₁ : K = (2 * x) ^ 2 / (c₀ - x) ^ 2 := by
    rw [K_iz_zacetnih_HI c₀ c₀ h i y x K hH hI hx hK, sq (c₀ - x)]
  refine ⟨h₁, ?_⟩
  rw [h₁, ← div_pow, Real.sqrt_sq]
  exact div_nonneg (by linarith) (by linarith)

example := K_iz_enakih_zacetnih_HI 2 1 1 2 1 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num [konstanta])

/-- PCl₅ ⇌ PCl₃ + Cl₂: začetna koncentracija je c₀, ravnotežne p₅, p₃, q (ohranitev P in Cl); x je nastali PCl₃.
obrazec: »K_c = \dfrac{x^2}{c_0 - x}« -/
theorem K_iz_zacetne_PCl5 (c₀ p₅ p₃ q x K : ℝ) (hP : c₀ = p₅ + p₃) (hCl : 5 * c₀ = 5 * p₅ + 3 * p₃ + 2 * q)
    (hx : x = p₃) (hK : K = konstanta [(p₃, 1), (q, 1)] [(p₅, 1)]) : K = x ^ 2 / (c₀ - x) := by
  rw [hK, show q = x by linarith, show p₅ = c₀ - x by linarith, ← hx, sq]
  simp [konstanta]

example := K_iz_zacetne_PCl5 2 1 1 1 1 1 (by norm_num) (by norm_num) rfl (by norm_num [konstanta])

/-- Obratna enačba zamenja produkte in reaktante.
obrazec: »K_{rev} = \dfrac{1}{K}« -/
theorem K_obratne (P R : List (ℝ × ℕ)) : konstanta R P = 1 / konstanta P R := by
  simp [konstanta]

/-- Enačba, pomnožena z n (tudi z ulomkom, npr. n = 1/2), pomnoži vse koeficiente ν z n. Koncentracije c so pozitivne.
obrazec: »K_{n\times} = K^n« -/
theorem K_veckratne {ι : Type} (P R : Finset ι) (c ν : ι → ℝ) (n : ℝ) (hc : ∀ i, 0 < c i) :
    (∏ i ∈ P, c i ^ (n * ν i)) / ∏ i ∈ R, c i ^ (n * ν i) =
    ((∏ i ∈ P, c i ^ ν i) / ∏ i ∈ R, c i ^ ν i) ^ n := by
  have h (s : Finset ι) : ∏ i ∈ s, c i ^ (n * ν i) = (∏ i ∈ s, c i ^ ν i) ^ n := by
    rw [← Real.finsetProd_rpow _ _ fun i _ => (Real.rpow_pos_of_pos (hc i) _).le]
    exact Finset.prod_congr rfl fun i _ => by rw [mul_comm, Real.rpow_mul (hc i).le]
  rw [h, h, Real.div_rpow] <;> exact Finset.prod_nonneg fun i _ => (Real.rpow_pos_of_pos (hc i) _).le

example := K_veckratne (Finset.Ico 2 3) (Finset.range 2) (fun i => (i : ℝ) + 1) (fun i => (i : ℝ) + 1) (1 / 2) (fun _ => by positivity)

/-- Idealni plini: delni tlak p = c·R·T. Koeficienti ν so pozitivni za produkte in negativni za reaktante, Δn = Σν.
obrazec: »K_p = K_c (RT)^{\Delta n}« -/
theorem Kp_in_Kc {ι : Type} (s : Finset ι) (c p : ι → ℝ) (ν : ι → ℤ) (R T : ℝ) (hRT : R * T ≠ 0)
    (hp : ∀ i, p i = c i * (R * T)) : ∏ i ∈ s, p i ^ ν i = (∏ i ∈ s, c i ^ ν i) * (R * T) ^ ∑ i ∈ s, ν i := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => rw [Finset.prod_insert ha, Finset.prod_insert ha, Finset.sum_insert ha, ih, hp a, mul_zpow, zpow_add₀ hRT]; ring

example := Kp_in_Kc (Finset.range 3) (fun _ => 2) (fun _ => 12) (fun i => i - 1) 2 3 (by norm_num)
  (fun _ => by norm_num)

/-! ## Kisline in baze -/

/-- pH = −log₁₀[H₃O⁺], [H₃O⁺] = x.
obrazec: »\mathrm{pH} = -\log x« -/
theorem pH_iz_koncentracije (H x pH : ℝ) (hd : pH = -Real.logb 10 H) (hx : H = x) : pH = -Real.logb 10 x := by
  rw [hd, hx]

example := pH_iz_koncentracije 0.1 0.1 1
  (by rw [show (0.1 : ℝ) = 10 ^ (-1 : ℝ) by norm_num [Real.rpow_neg_one], Real.logb_rpow (by norm_num) (by norm_num)]; norm_num)
  rfl

/-- HA + H₂O ⇌ H₃O⁺ + A⁻: od c razpade x, torej [H₃O⁺] = [A⁻] = x, [HA] = c − x.
obrazec: »K_a = \dfrac{x^2}{c - x}«
obrazec: »K_a = \dfrac{[\mathrm{H^+}]^2}{c - [\mathrm{H^+}]}«
pogoj: »avtoprotoliza vode je zanemarjena« -/
theorem kislinska_konstanta (H A HA c x K : ℝ) (hK : K = H * A / HA) (hH : H = x) (hA : A = x)
    (hHA : HA = c - x) : K = x ^ 2 / (c - x) ∧ K = H ^ 2 / (c - H) := by
  subst hK hH hA hHA
  exact ⟨by rw [sq], by rw [sq]⟩

example := kislinska_konstanta 1 1 2 3 1 0.5 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Šibka kislina (ali baza, K_b in [OH⁻]): [H₃O⁺] = [A⁻] = x, približek [HA] = c.
obrazec: »K_a = \dfrac{c(\mathrm{H_3O^+})^2}{c}«
obrazec: »c(\mathrm{H_3O^+}) = \sqrt{K_a \cdot c}«
obrazec: »c(\mathrm{OH^-}) = \sqrt{K_b \cdot c}«
obrazec: »[\mathrm{OH^-}] = \sqrt{K_b\,c}«
obrazec: »\alpha = \sqrt{\dfrac{K_a}{c}}«
pogoj: »približek c − x ≈ c (razpade majhen del kisline)« -/
theorem sibka_kislina_priblizek (x HA c K α : ℝ) (hx : 0 < x) (hc : 0 < c) (hK : K = x * x / HA)
    (hHA : HA = c) (hα : α = x / c) : K = x ^ 2 / c ∧ x = √(K * c) ∧ α = √(K / c) := by
  subst hHA hK hα
  refine ⟨by rw [sq], ?_, ?_⟩
  · rw [div_mul_cancel₀ _ hc.ne', Real.sqrt_mul_self hx.le]
  · rw [show x * x / HA / HA = (x / HA) ^ 2 by field_simp, Real.sqrt_sq (by positivity)]

example := sibka_kislina_priblizek 0.1 10 10 0.001 0.01 (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Točno x = [H₃O⁺] iz K = x²/(c − x) je vedno manjše od približka y = √(K·c); velja (c − x)·y² = c·x², torej je
(y/x)² = c/(c − x). -/
theorem napaka_priblizka (x c K : ℝ) (hx : 0 < x) (hc : x < c) (hK : K = x ^ 2 / (c - x)) :
    x < √(K * c) ∧ (c - x) * √(K * c) ^ 2 = c * x ^ 2 := by
  have h1 : 0 < c - x := by linarith
  have h2 : K * c = x ^ 2 * c / (c - x) := by rw [hK]; ring
  have h3 : 0 < K * c := by rw [h2]; have : 0 < c := by linarith
                            positivity
  constructor
  · apply Real.lt_sqrt_of_sq_lt
    rw [h2, lt_div_iff₀ h1]
    nlinarith [mul_pos (pow_pos hx 2) hx]
  · rw [Real.sq_sqrt h3.le, h2]
    field_simp

example := napaka_priblizka 1 2 1 (by norm_num) (by norm_num) (by norm_num)

/-- Henderson–Hasselbalch iz K_a = [H⁺][A⁻]/[HA].
obrazec: »\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{[\mathrm{A^-}]}{[\mathrm{HA}]}« -/
theorem puferska_enacba (H A HA K : ℝ) (hH : 0 < H) (hA : 0 < A) (hHA : 0 < HA) (hK : K = H * A / HA) :
    -Real.logb 10 H = -Real.logb 10 K + Real.logb 10 (A / HA) := by
  rw [hK, mul_div_assoc, Real.logb_mul hH.ne' (by positivity)]
  ring

example := puferska_enacba 0.1 1 2 0.05 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- V isti prostornini V je razmerje koncentracij razmerje množin; ravnotežni množini nA, nHA sta tisti po mešanju
oziroma po delni nevtralizaciji (n₁, n₂).
obrazec: »\mathrm{pH} = \mathrm{p}K_a + \log \dfrac{n(\mathrm{A^-})}{n(\mathrm{HA})}«
obrazec: »\mathrm{pH} = \mathrm{p}K_a + \log\dfrac{n(\text{baza})}{n(\text{kislina})}«
pogoj: »ravnotežni množini sta enaki tistima po mešanju oziroma nevtralizaciji (nadaljnja protoliza je zanemarjena)« -/
theorem puferska_enacba_mnozini (H A HA K nA nHA n₁ n₂ V : ℝ) (hH : 0 < H) (hnA : 0 < nA) (hnHA : 0 < nHA)
    (hV : 0 < V) (hA : A = nA / V) (hHA : HA = nHA / V) (h₁ : nA = n₁) (h₂ : nHA = n₂) (hK : K = H * A / HA) :
    -Real.logb 10 H = -Real.logb 10 K + Real.logb 10 (n₁ / n₂) := by
  rw [puferska_enacba H A HA K hH (by rw [hA]; positivity) (by rw [hHA]; positivity) hK, hA, hHA, ← h₁, ← h₂]
  congr 2
  field_simp

example := puferska_enacba_mnozini 0.1 0.5 1 0.05 1 2 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) rfl rfl (by norm_num)

/-! ## Hitrost reakcij -/

/-- Zakon o hitrosti v = k[A]ⁿ.
obrazec: »\dfrac{r_2}{r_1} = \left(\dfrac{[\mathrm{A}]_2}{[\mathrm{A}]_1}\right)^n«
obrazec: »\dfrac{v_2}{v_1} = \left(\dfrac{c_2}{c_1}\right)^n« -/
theorem red_reakcije (k c₁ c₂ v₁ v₂ : ℝ) (n : ℕ) (hk : 0 < k) (h₁ : v₁ = k * c₁ ^ n) (h₂ : v₂ = k * c₂ ^ n) :
    v₂ / v₁ = (c₂ / c₁) ^ n := by
  rw [h₁, h₂, mul_div_mul_left _ _ hk.ne', div_pow]

example := red_reakcije 2 1 3 2 18 2 (by norm_num) (by norm_num) (by norm_num)

/-- v = k[A]ᵐ[B]ⁿ, koncentraciji se spremenita za faktorja f_A in f_B.
obrazec: »\dfrac{v_2}{v_1} = f_A^{\,m} f_B^{\,n}« -/
theorem sprememba_hitrosti (k A B fA fB v₁ v₂ : ℝ) (m n : ℕ) (hk : 0 < k) (hA : 0 < A) (hB : 0 < B)
    (h₁ : v₁ = k * A ^ m * B ^ n) (h₂ : v₂ = k * (fA * A) ^ m * (fB * B) ^ n) : v₂ / v₁ = fA ^ m * fB ^ n := by
  rw [h₁, h₂, mul_pow, mul_pow]
  field_simp

example := sprememba_hitrosti 1 2 3 2 2 18 144 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Ista količina a zreagira s hitrostjo v v času τ = a/v.
obrazec: »\tau_2 = \dfrac{\tau_1}{v_2 / v_1}« -/
theorem reakcijski_cas (a v₁ v₂ τ₁ τ₂ : ℝ) (hv₁ : 0 < v₁) (h₁ : τ₁ = a / v₁) (h₂ : τ₂ = a / v₂) :
    τ₂ = τ₁ / (v₂ / v₁) := by
  rw [h₁, h₂]
  field_simp

example := reakcijski_cas 12 2 6 6 2 (by norm_num) (by norm_num) (by norm_num)

/-- Reakcija prvega reda: hitrost c' = −k·c (zakon o hitrosti), c(0) = c₀.
obrazec: »c = c_0 e^{-kt}« -/
theorem prvi_red (c : ℝ → ℝ) (k c₀ : ℝ) (h0 : c 0 = c₀) (h : ∀ t, HasDerivAt c (-(k * c t)) t) :
    ∀ t, c t = c₀ * Real.exp (-(k * t)) := by
  have hd (t : ℝ) : HasDerivAt (fun s => c s * Real.exp (k * s)) 0 t := by
    have he : HasDerivAt (fun s => Real.exp (k * s)) (Real.exp (k * t) * k) t := by
      simpa using ((hasDerivAt_id t).const_mul k).exp
    have := (h t).mul he
    convert this using 1
    ring
  intro t
  have hc := is_const_of_deriv_eq_zero (fun s => (hd s).differentiableAt) (fun s => (hd s).deriv) t 0
  simp only [mul_zero, Real.exp_zero, mul_one, h0] at hc
  rw [← hc, mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]

example := prvi_red (fun t => 2 * Real.exp (-(3 * t))) 3 2 (by simp)
  (fun t => by convert (((hasDerivAt_id t).const_mul (3 : ℝ)).neg.exp.const_mul 2) using 1 <;> simp; ring)

/-- c(t) = c₀e^(−kt); razpolovni čas T je čas, ko je c = c₀/2.
obrazec: »k = \dfrac{\ln 2}{t_{1/2}}«
obrazec: »t = \dfrac{1}{k}\ln\dfrac{c_0}{c}« -/
theorem razpolovni_cas (k T c₀ t c : ℝ) (hk : 0 < k) (hc₀ : 0 < c₀) (hT : c₀ * Real.exp (-(k * T)) = c₀ / 2)
    (hc : c = c₀ * Real.exp (-(k * t))) : k = Real.log 2 / T ∧ t = 1 / k * Real.log (c₀ / c) := by
  have h1 : Real.exp (k * T) = 2 := by
    rw [Real.exp_neg] at hT
    have := Real.exp_pos (k * T)
    field_simp at hT
    linarith
  have h2 : k * T = Real.log 2 := by rw [← h1, Real.log_exp]
  have hT0 : T ≠ 0 := by
    rintro rfl
    rw [mul_zero] at h2
    exact (Real.log_pos one_lt_two).ne h2
  refine ⟨by rw [← h2]; field_simp, ?_⟩
  rw [hc, show c₀ / (c₀ * Real.exp (-(k * t))) = Real.exp (k * t) by rw [Real.exp_neg]; field_simp, Real.log_exp]
  field_simp

example := razpolovni_cas (Real.log 2) 1 2 3 (2 * Real.exp (-(Real.log 2 * 3))) (Real.log_pos one_lt_two)
  (by norm_num) (by rw [mul_one, Real.exp_neg, Real.exp_log two_pos]; norm_num) rfl

/-- Arrheniusova enačba k = A·e^(−E/(RT)).
obrazec: »\ln\dfrac{k_2}{k_1} = \dfrac{E_a}{R}\left(\dfrac{1}{T_1} - \dfrac{1}{T_2}\right)«
obrazec: »E_a = \dfrac{R \ln(k_2/k_1)}{1/T_1 - 1/T_2}« -/
theorem arrhenius (A E R T₁ T₂ k₁ k₂ : ℝ) (hA : 0 < A) (hR : 0 < R) (hT₁ : 0 < T₁) (hT : T₁ < T₂)
    (h₁ : k₁ = A * Real.exp (-(E / (R * T₁)))) (h₂ : k₂ = A * Real.exp (-(E / (R * T₂)))) :
    Real.log (k₂ / k₁) = E / R * (1 / T₁ - 1 / T₂) ∧ E = R * Real.log (k₂ / k₁) / (1 / T₁ - 1 / T₂) := by
  have hT₂ : 0 < T₂ := hT₁.trans hT
  have h : Real.log (k₂ / k₁) = E / R * (1 / T₁ - 1 / T₂) := by
    rw [h₁, h₂, mul_div_mul_left _ _ hA.ne', ← Real.exp_sub, Real.log_exp]
    field_simp
    ring
  refine ⟨h, ?_⟩
  have hd : 0 < 1 / T₁ - 1 / T₂ := sub_pos.2 (one_div_lt_one_div_of_lt hT₁ hT)
  rw [h, eq_div_iff hd.ne']
  field_simp

example := arrhenius 1 2 1 1 2 (1 * Real.exp (-(2 / (1 * 1)))) (1 * Real.exp (-(2 / (1 * 2)))) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) rfl rfl

/-! ## Termokemija in energija -/

/-- Enačba velja za ξ molov ponovitev; snov ima koeficient 1 ali 2 (n₁ = ξ, n₂ = 2ξ), sprosti ali porabi se Q = ξ·|ΔH|.
obrazec: »Q = n \cdot |\Delta H|«
obrazec: »Q = \dfrac{n}{1} \cdot |\Delta H|«
obrazec: »Q = \dfrac{n}{2} \cdot |\Delta H|«
obrazec: »n = \dfrac{Q}{|\Delta H|}«
obrazec: »n = 2 \cdot \dfrac{Q}{|\Delta H|}« -/
theorem reakcijska_toplota (ξ n₁ n₂ ΔH Q : ℝ) (hH : ΔH ≠ 0) (h₁ : n₁ = ξ) (h₂ : n₂ = 2 * ξ)
    (hQ : Q = ξ * |ΔH|) :
    Q = n₁ * |ΔH| ∧ Q = n₁ / 1 * |ΔH| ∧ Q = n₂ / 2 * |ΔH| ∧ n₁ = Q / |ΔH| ∧ n₂ = 2 * (Q / |ΔH|) := by
  have h0 : |ΔH| ≠ 0 := abs_ne_zero.2 hH
  subst h₁ h₂ hQ
  refine ⟨rfl, by ring, by ring, ?_, ?_⟩ <;> field_simp

example := reakcijska_toplota 3 3 6 (-10) 30 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Sproščena toplota je Q = −n·ΔH.
obrazec: »\Delta H = -\dfrac{Q}{n}« -/
theorem entalpija_iz_toplote (Q n ΔH : ℝ) (hn : 0 < n) (h : Q = -(n * ΔH)) : ΔH = -(Q / n) := by
  rw [h]
  field_simp

example := entalpija_iz_toplote 30 3 (-10) (by norm_num) (by norm_num)

/-- Koristna toplota Q je delež η sproščene toplote n·|ΔH|.
obrazec: »n = \dfrac{Q}{\eta\, |\Delta H_c|}« -/
theorem segrevanje_z_izkoristkom (Q n ΔH η : ℝ) (hη : 0 < η) (hH : ΔH ≠ 0) (h : Q = η * (n * |ΔH|)) :
    n = Q / (η * |ΔH|) := by
  have h0 : |ΔH| ≠ 0 := abs_ne_zero.2 hH
  rw [h]
  field_simp

example := segrevanje_z_izkoristkom 15 3 (-10) 0.5 (by norm_num) (by norm_num) (by norm_num)

/-- Hessov zakon: H je entalpija snovi, H₀ entalpija elementov, iz katerih nastane, ΔH_f = H − H₀. Elementi (atomi) so
na obeh straneh enačbe isti, zato je vsota ν·H₀ enaka.
obrazec: »\Delta H_r = \sum n\,\Delta H_f(\text{produkti}) - \sum n\,\Delta H_f(\text{reaktanti})«
obrazec: »\Delta H_r = \sum \nu\, \Delta H_f(\text{produkti}) - \sum \nu\, \Delta H_f(\text{reaktanti})« -/
theorem reakcijska_entalpija {ι : Type} (P R : Finset ι) (ν H H₀ Hf : ι → ℝ) (ΔH : ℝ)
    (hf : ∀ i, Hf i = H i - H₀ i) (he : ∑ i ∈ P, ν i * H₀ i = ∑ i ∈ R, ν i * H₀ i)
    (hr : ΔH = ∑ i ∈ P, ν i * H i - ∑ i ∈ R, ν i * H i) : ΔH = ∑ i ∈ P, ν i * Hf i - ∑ i ∈ R, ν i * Hf i := by
  simp only [hf, mul_sub, Finset.sum_sub_distrib]
  linarith

example := reakcijska_entalpija (Finset.range 1) (Finset.range 2) (fun _ => 1) (fun i => 3 + i) (fun i => 1 - i) (fun i => 3 + i - (1 - i)) (-4)
  (fun _ => rfl) (by norm_num [Finset.sum_range_succ]) (by norm_num [Finset.sum_range_succ])

/-- E₁ je energija na enoto mase goriva, E₁ = E/m.
obrazec: »E = m \cdot E_1«
obrazec: »E = m_m \cdot E_1«
obrazec: »m = \dfrac{E}{E_1}« -/
theorem energija_goriva (E m E₁ : ℝ) (hm : 0 < m) (hE₁ : 0 < E₁) (h : E₁ = E / m) :
    E = m * E₁ ∧ m = E / E₁ := by
  have h' : E = m * E₁ := by rw [h]; field_simp
  exact ⟨h', by rw [h']; field_simp⟩

example := energija_goriva 60 2 30 (by norm_num) (by norm_num) (by norm_num)

/-- Isto gorivo ima enako energijo na enoto mase e = E/m.
obrazec: »\dfrac{E_2}{m_2} = \dfrac{E_1}{m_1}«
obrazec: »E_2 = E_1 \cdot \dfrac{m_2}{m_1}« -/
theorem energija_dveh_goriv (e m₁ m₂ E₁ E₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h₁ : E₁ = e * m₁)
    (h₂ : E₂ = e * m₂) : E₂ / m₂ = E₁ / m₁ ∧ E₂ = E₁ * (m₂ / m₁) := by
  subst h₁ h₂
  constructor <;> field_simp

example := energija_dveh_goriv 30 9 55 270 1650 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Različni gorivi z energijama na gram E₁ = E/m₁ in E₂ = E/m₂ dasta enako energijo E.
obrazec: »E = m_1 \cdot E_1 = m_2 \cdot E_2« -/
theorem enaka_energija (E m₁ m₂ E₁ E₂ : ℝ) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (h₁ : E₁ = E / m₁)
    (h₂ : E₂ = E / m₂) : E = m₁ * E₁ ∧ m₁ * E₁ = m₂ * E₂ := by
  subst h₁ h₂
  constructor <;> field_simp

example := enaka_energija 60 2 3 30 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- m₁ je masa na enoto prostornine (CO₂ na liter goriva, porabljeni kisik BOD na liter vode).
obrazec: »m = V \cdot m_1«
obrazec: »m = BOD \cdot V« -/
theorem masa_na_prostornino (m V m₁ : ℝ) (hV : 0 < V) (h : m₁ = m / V) : m = V * m₁ ∧ m = m₁ * V := by
  subst h
  constructor <;> field_simp

example := masa_na_prostornino 6 2 3 (by norm_num) (by norm_num)

/-! ## Plini in koligativne lastnosti -/

/-- pV = nRT, n = m/M.
obrazec: »V = \dfrac{nRT}{p}«
obrazec: »\rho = \dfrac{m}{V} = \dfrac{pM}{RT}«
obrazec: »M = \dfrac{mRT}{pV}« -/
theorem plinska_enacba (p V n R T m M : ℝ) (hp : 0 < p) (hV : 0 < V) (hR : 0 < R) (hT : 0 < T) (hM : 0 < M)
    (hm : 0 < m) (h : p * V = n * R * T) (hn : n = m / M) :
    V = n * R * T / p ∧ m / V = p * M / (R * T) ∧ M = m * R * T / (p * V) := by
  have hm : m * (R * T) = p * V * M := by rw [h, hn]; field_simp
  refine ⟨by rw [← h]; field_simp, ?_, ?_⟩
  · rw [div_eq_div_iff hV.ne' (by positivity)]
    linarith
  · rw [eq_div_iff (by positivity)]
    linarith

example := plinska_enacba 2 3 1 2 3 4 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Vsak plin zmesi zase izpolni p_i V = n_i RT, zmes pa pV = (n₁ + n₂)RT; x₁ je množinski delež.
obrazec: »p_i = \dfrac{n_i R T}{V}«
obrazec: »p_1 = x_1 p« -/
theorem delni_tlaki (p₁ p V n₁ n₂ R T x₁ : ℝ) (hV : 0 < V) (hn₁ : 0 < n₁) (hn₂ : 0 < n₂)
    (h₁ : p₁ * V = n₁ * R * T) (h : p * V = (n₁ + n₂) * R * T) (hx : x₁ = n₁ / (n₁ + n₂)) :
    p₁ = n₁ * R * T / V ∧ p₁ = x₁ * p := by
  refine ⟨by rw [← h₁]; field_simp, ?_⟩
  rw [hx, show p₁ = n₁ * R * T / V by rw [← h₁]; field_simp, show p = (n₁ + n₂) * R * T / V by rw [← h]; field_simp]
  field_simp

example := delni_tlaki 1 3 6 1 2 2 3 (1 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- van 't Hoffov zakon πV = nRT, n = w/M (w je masa topljenca).
obrazec: »\pi = C R T = \dfrac{w}{M V} R T«
obrazec: »M = \dfrac{w R T}{\pi V}« -/
theorem osmozni_tlak (P V n R T w M C : ℝ) (hP : 0 < P) (hV : 0 < V) (hM : 0 < M) (h : P * V = n * R * T)
    (hn : n = w / M) (hC : C = n / V) :
    P = C * R * T ∧ C * R * T = w / (M * V) * R * T ∧ M = w * R * T / (P * V) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [hC, show n / V * R * T = n * R * T / V by ring, ← h]
    field_simp
  · rw [hC, hn, div_div]
  · rw [h, hn, eq_div_iff (by rw [← hn, ← h]; positivity)]
    field_simp

example := osmozni_tlak 2 3 1 2 3 4 4 (1 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Raoultov zakon p = x₁·p° (topilo 1, nehlapen topljenec 2).
obrazec: »p = x_1 p^\circ = \dfrac{n_1}{n_1 + n_2} p^\circ«
obrazec: »\dfrac{p^\circ - p}{p^\circ} = x_2 = \dfrac{n_2}{n_1 + n_2}« -/
theorem parni_tlak (p p₀ x₁ x₂ n₁ n₂ : ℝ) (hp₀ : 0 < p₀) (hn₁ : 0 < n₁) (hn₂ : 0 < n₂) (h : p = x₁ * p₀)
    (h₁ : x₁ = n₁ / (n₁ + n₂)) (h₂ : x₂ = n₂ / (n₁ + n₂)) :
    p = x₁ * p₀ ∧ x₁ * p₀ = n₁ / (n₁ + n₂) * p₀ ∧ (p₀ - p) / p₀ = x₂ ∧ x₂ = n₂ / (n₁ + n₂) := by
  refine ⟨h, by rw [h₁], ?_, h₂⟩
  rw [h, h₁, h₂]
  field_simp
  ring

example := parni_tlak 9 10 0.9 0.1 9 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Sprememba je sorazmerna z molalnostjo vseh delcev (b); vsaka enota topljenca da i delcev, b = i·m.
obrazec: »\Delta T_f = i\, K_f\, m«
obrazec: »\Delta T_b = i\, K_b\, m«
obrazec: »\Delta T = i\, K\, m« -/
theorem znizanje_tocke_zmrzisca (ΔT K b i m : ℝ) (h : ΔT = K * b) (hb : b = i * m) : ΔT = i * K * m := by
  rw [h, hb]
  ring

example := znizanje_tocke_zmrzisca 3 2 1.5 3 0.5 (by norm_num) (by norm_num)

/-- Od n enot jih razpade delež α, vsaka na ν delcev; i je število delcev na enoto. ΔT = K·i·m.
obrazec: »i = \dfrac{\Delta T_f}{K_f m},\quad \alpha = \dfrac{i - 1}{\nu - 1}« -/
theorem stopnja_disociacije (n ν α i ΔT K m : ℝ) (hn : 0 < n) (hK : 0 < K) (hm : 0 < m) (hν : 1 < ν)
    (hi : i = (n * (1 - α) + n * α * ν) / n) (hT : ΔT = K * (i * m)) :
    i = ΔT / (K * m) ∧ α = (i - 1) / (ν - 1) := by
  refine ⟨by rw [hT]; field_simp, ?_⟩
  rw [eq_div_iff (by linarith), hi]
  field_simp
  ring

example := stopnja_disociacije 2 3 0.5 2 4 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

end Evklid.Generatorji.KemZakoni
