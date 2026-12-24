/-
vir: content/lessons/KEM-TEK-SS/plini-in-plinska-enacba.md
sha256: 2933ff4571d3a36fbae86f2032eb8a0fa4f92c9990830e43b5da01f6f6facd68
Model: količine so realna števila v enotah lekcije (p v kPa, V v L, n v mol, T v K, m v g, M v g/mol); enote so izpuščene, pri pretvorbi
enot so faktorji zapisani v izreku. `Plin p V n T` je splošna plinska enačba pV = nRT z R = 8,314 (naravni zakon v predpostavkah),
`kelvin t` = t + 273,15. Zmes: vsak plin ima delni tlak, ki ustreza plinski enačbi, kot da bi bil v posodi sam. Reakcija dušika z vodikom:
porabljene in nastale množine ohranijo atome. `Zao d x a` pove, da je a vrednost x, zaokrožena na d decimalk (|x − a| ≤ pol enote zadnjega
mesta): zaokrožene vrednosti (»≈«) so dokazane kot `Zao`, natančne pa kot enakost.
Ni v Leanu: da plini sledijo plinski enačbi, izmerjene molske prostornine v tabeli, delčna slika in simulacija, meja strupenosti kisika
in tlak v morju (podatka naloge), prostornina žog, primernost tlaka za cestno kolo, račun z enotami (Primer 2, 3. korak), nadtlak kot
definicija, analogija s telovadnico (dokazane so le navedene odvisnosti), besedila nalog, vprašanja in ponujeni odgovori.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_TEK_SS.PliniInPlinskaEnacba

/-- Kemijski elementi, ki nastopajo v lekciji. -/
inductive El
  | H | N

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

/-- Vodik H₂. -/
def H2 : Snov | .H => 2 | _ => 0
/-- Dušik N₂. -/
def N2 : Snov | .N => 2 | _ => 0
/-- Amonijak NH₃. -/
def NH3 : Snov | .N => 1 | .H => 3

/-- Splošna plinska konstanta v kPa·L/(mol·K). -/
noncomputable def R : ℝ := 8.314

/-- Splošna plinska enačba pV = nRT. -/
def Plin (p V n T : ℝ) : Prop := p * V = n * R * T

/-- Termodinamična temperatura iz stopinj Celzija. -/
noncomputable def kelvin (t : ℝ) : ℝ := t + 273.15

/-- `a` je vrednost `x`, zaokrožena na `d` decimalk. -/
def Zao (d : ℕ) (x a : ℝ) : Prop := |x - a| ≤ 1 / 2 / 10 ^ d

/-- Dokaz konjunkcije številskih enakosti, neenakosti in zaokrožitev. -/
local macro "racun" : tactic => `(tactic| (
  repeat' apply And.intro
  all_goals first
    | (norm_num [Zao, kelvin, R, abs_le]; done)
    | (norm_num [kelvin, R] <;> linarith)
    | linarith))

/-- Plinska konstanta je pozitivna.
pomozno -/
theorem R_poz : 0 < R := by norm_num [R]

/-- Prostornina iz plinske enačbe.
pomozno -/
theorem V_iz {p V n T : ℝ} (hp : p ≠ 0) (h : Plin p V n T) : V = n * R * T / p := by
  rw [Plin] at h
  rw [eq_div_iff hp, ← h, mul_comm]

/-- Množina iz plinske enačbe.
pomozno -/
theorem n_iz {p V n T : ℝ} (hT : T ≠ 0) (h : Plin p V n T) : n = p * V / (R * T) := by
  rw [Plin] at h
  rw [eq_div_iff (mul_ne_zero R_poz.ne' hT), h, mul_assoc]

/-- Tlak iz plinske enačbe.
pomozno -/
theorem p_iz {p V n T : ℝ} (hV : V ≠ 0) (h : Plin p V n T) : p = n * R * T / V := by
  rw [Plin] at h
  rw [eq_div_iff hV, h]

/-- Ohranitev atomov (N, H) kot sistem linearnih enačb za množine.
pomozno -/
theorem oh_amonijak (a b c : ℝ) :
    Ohranitev [(a, N2), (b, H2)] [(c, NH3)] ↔ 2 * a = c ∧ 2 * b = 3 * c := by
  constructor
  · intro h
    have hN := h .N
    have hH := h .H
    simp [molAtomov, N2, H2, NH3] at hN hH
    refine ⟨?_, ?_⟩ <;> linarith
  · rintro ⟨h1, h2⟩ e
    cases e <;> simp [molAtomov, N2, H2, NH3] <;> linarith

/-! ## Razlaga -/

/-- Mol CO₂ (44,0 g) je 22-krat težji od mola H₂ (2,0 g); pri istih p in T je pri enaki prostornini enaka množina in obratno.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#avogadro
besedilo: »Mase se razlikujejo več kot dvajsetkrat, prostornine so enake. To je **Avogadrov zakon**: enake prostornine plinov pri enaki temperaturi in tlaku vsebujejo enako število delcev.« -/
theorem avogadro (p T V₁ V₂ n₁ n₂ : ℝ) (hp : 0 < p) (hT : 0 < T) (h₁ : Plin p V₁ n₁ T) (h₂ : Plin p V₂ n₂ T) :
    (20 * 2.0 : ℝ) < 44.0 ∧ (V₁ = V₂ ↔ n₁ = n₂) := by
  refine ⟨by norm_num, fun h => ?_, fun h => ?_⟩
  · rw [n_iz hT.ne' h₁, n_iz hT.ne' h₂, h]
  · rw [V_iz hp.ne' h₁, V_iz hp.ne' h₂, h]

example := avogadro R 2 2 2 1 1 R_poz (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Mol plina pri 25 °C in 101,3 kPa zavzame 24,5 L.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#vm-sobna
besedilo: »Pri $25\,\mathrm{°C}$ in enakem tlaku je $24{,}5\,\mathrm{L/mol}$.« -/
theorem vm_sobna (V : ℝ) (h : Plin 101.3 V 1 (kelvin 25)) : Zao 1 V 24.5 := by
  rw [V_iz (by norm_num) h]; racun

example := vm_sobna (1 * R * kelvin 25 / 101.3) (by rw [Plin]; ring)

/-- Količnik V/n je pri danih p in T za vsako množino enak prostornini enega mola (RT/p).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#molski-volumen
besedilo: »$$V_m = \frac{V}{n}$$« -/
theorem molski_volumen (p V n T Vm : ℝ) (hp : 0 < p) (hn : 0 < n) (h : Plin p V n T) (h₁ : Plin p Vm 1 T) :
    Vm = V / n ∧ V / n = R * T / p := by
  rw [V_iz hp.ne' h, V_iz hp.ne' h₁]
  constructor <;> field_simp

example := molski_volumen R 6 3 2 2 R_poz (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Prostornina je premica v t (enake spremembe t, enake spremembe V) in je 0 natanko pri t = −273,15; v kelvinih je premo sorazmerna s T;
točke z grafa: 22,4 L pri 0 °C in 30,6 L pri 100 °C.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#kelvini
besedilo: »Točke ležijo na premici. Če jo podaljšamo (črtkani del), doseže prostornina nič pri $-273{,}15\,\mathrm{°C}$. Nižje temperature ni. Zato temperaturo v plinskih zakonih merimo od te točke, v **kelvinih**: $T = t + 273{,}15$. Tako merjeni temperaturi pravimo **termodinamična temperatura**. V kelvinih je prostornina premo sorazmerna s temperaturo.« -/
theorem kelvini (p n : ℝ) (hp : 0 < p) (hn : 0 < n) (V : ℝ → ℝ) (h : ∀ t, Plin p (V t) n (kelvin t)) :
    (∃ k, 0 < k ∧ ∀ t, V t = k * t + V 0 ∧ V t = k * kelvin t) ∧ (∀ t, V t = 0 ↔ t = -273.15) ∧ kelvin (-273.15) = 0 ∧
      (∀ t, 0 ≤ V t ↔ -273.15 ≤ t) ∧ (p = 101.3 → n = 1 → Zao 1 (V 0) 22.4 ∧ Zao 1 (V 100) 30.6) := by
  have e : ∀ t, V t = n * R / p * kelvin t := fun t => by rw [V_iz hp.ne' (h t)]; ring
  have hk : 0 < n * R / p := div_pos (mul_pos hn R_poz) hp
  refine ⟨⟨_, hk, fun t => ⟨?_, e t⟩⟩, fun t => ?_, by norm_num [kelvin], fun t => ?_, ?_⟩
  · rw [e t, e 0, kelvin, kelvin]; ring
  · rw [e t, mul_eq_zero, or_iff_right hk.ne', kelvin]
    constructor <;> intro h <;> linarith
  · rw [e t, mul_nonneg_iff_of_pos_left hk, kelvin]
    constructor <;> intro h <;> linarith
  · rintro rfl rfl
    rw [e, e]; racun

example := (kelvini 101.3 1 (by norm_num) (by norm_num) (fun t => 1 * R * kelvin t / 101.3)
  (fun t => by rw [Plin]; ring)).2.2.2.2 rfl rfl

/-- Balon z 20 °C na 0 °C: v stopinjah Celzija bi bila prostornina (sorazmerna s t) 0, v kelvinih se zmanjša za približno 7 %.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#balon
besedilo: »Temperatura bi padla na nič, torej bi morala pasti na nič tudi prostornina: balon bi izginil. V resnici se prostornina zmanjša le za približno $7\,\%$, ker se termodinamična temperatura spremeni z $293{,}15\,\mathrm{K}$ na $273{,}15\,\mathrm{K}$.« -/
theorem balon (p n V₁ V₂ : ℝ) (hp : 0 < p) (hn : 0 < n) (h₁ : Plin p V₁ n (kelvin 20)) (h₂ : Plin p V₂ n (kelvin 0)) :
    (∀ k : ℝ, k * 0 = 0) ∧ 0 < V₂ ∧ Zao 0 ((V₁ - V₂) / V₁ * 100) 7 ∧ kelvin 20 = 293.15 ∧ kelvin 0 = 273.15 := by
  have hk : 0 < n * R / p := div_pos (mul_pos hn R_poz) hp
  have e1 : V₁ = n * R / p * 293.15 := by rw [V_iz hp.ne' h₁, kelvin]; ring
  have e2 : V₂ = n * R / p * 273.15 := by rw [V_iz hp.ne' h₂, kelvin]; ring
  have e : (V₁ - V₂) / V₁ = 20 / 293.15 := by
    rw [e1, e2, ← mul_sub, mul_div_mul_left _ _ hk.ne']; norm_num
  refine ⟨mul_zero, by rw [e2]; positivity, by rw [e]; racun, by racun, by racun⟩

example := balon 101.3 1 (1 * R * kelvin 20 / 101.3) (1 * R * kelvin 0 / 101.3) (by norm_num) (by norm_num)
  (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Pri dveh stalnih količinah: več plina ali višja temperatura da večjo prostornino, višji tlak manjšo.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#odvisnosti
besedilo: »več plina pomeni večjo prostornino, višja temperatura večjo prostornino, višji tlak manjšo.« -/
theorem odvisnosti (p₁ p₂ n₁ n₂ T₁ T₂ : ℝ) (hp : 0 < p₁) (hn : 0 < n₁) (hT : 0 < T₁) (hp' : p₁ < p₂) (hn' : n₁ < n₂) (hT' : T₁ < T₂) :
    (∀ V V', Plin p₁ V n₁ T₁ → Plin p₁ V' n₂ T₁ → V < V') ∧ (∀ V V', Plin p₁ V n₁ T₁ → Plin p₁ V' n₁ T₂ → V < V') ∧
      ∀ V V', Plin p₁ V n₁ T₁ → Plin p₂ V' n₁ T₁ → V' < V := by
  have hR := R_poz
  refine ⟨fun V V' h h' => ?_, fun V V' h h' => ?_, fun V V' h h' => ?_⟩
  · rw [V_iz hp.ne' h, V_iz hp.ne' h']; gcongr
  · rw [V_iz hp.ne' h, V_iz hp.ne' h']; gcongr
  · rw [V_iz hp.ne' h, V_iz (hp.trans hp').ne' h']; gcongr

example := (odvisnosti R (2 * R) 1 2 1 2 R_poz (by norm_num) (by norm_num) (by linarith [R_poz]) (by norm_num) (by norm_num)).1 1 2
  (by rw [Plin]; ring) (by rw [Plin]; ring)
example := (odvisnosti R (2 * R) 1 2 1 2 R_poz (by norm_num) (by norm_num) (by linarith [R_poz]) (by norm_num) (by norm_num)).2.1 1 2
  (by rw [Plin]; ring) (by rw [Plin]; ring)
example := (odvisnosti R (2 * R) 1 2 1 2 R_poz (by norm_num) (by norm_num) (by linarith [R_poz]) (by norm_num) (by norm_num)).2.2 1 (1 / 2)
  (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Če je prostornina sorazmerna z množino in s temperaturo ter obratno sorazmerna s tlakom, obstaja ena konstanta k z pV = nkT za vsa stanja.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#plinska-enacba
besedilo: »Vse skupaj združuje **splošna plinska enačba**« -/
theorem plinska_enacba (V : ℝ → ℝ → ℝ → ℝ) (hn : ∀ c n T p, 0 < c → V (c * n) T p = c * V n T p)
    (hT : ∀ c n T p, 0 < c → V n (c * T) p = c * V n T p) (hp : ∀ c n T p, 0 < c → V n T (c * p) = V n T p / c) :
    ∃ k, ∀ n T p, 0 < n → 0 < T → 0 < p → p * V n T p = n * k * T := by
  refine ⟨V 1 1 1, fun n T p h1 h2 h3 => ?_⟩
  have a := hn n 1 T p h1
  have b := hT T 1 1 p h2
  have c := hp p 1 1 1 h3
  rw [mul_one] at a b c
  rw [a, b, c]
  field_simp

example := plinska_enacba (fun n T p => n * T / p) (fun c n T p _ => by ring) (fun c n T p _ => by ring)
  (fun c n T p _ => by rw [div_div, mul_comm p c])

/-- Pri 273,15 K in 101,3 kPa je prostornina enega mola RT/p = 22,4 L.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#vm-normalni
besedilo: »Iz nje sledi tudi molski volumen: pri $273{,}15\,\mathrm{K}$ in $101{,}3\,\mathrm{kPa}$ je $\frac{RT}{p} \approx 22{,}4\,\mathrm{L/mol}$.« -/
theorem vm_normalni (Vm : ℝ) (h : Plin 101.3 Vm 1 273.15) : Vm = R * 273.15 / 101.3 ∧ Zao 1 (R * 273.15 / 101.3) 22.4 :=
  ⟨by rw [V_iz (by norm_num) h, one_mul], by racun⟩

example := vm_normalni (1 * R * 273.15 / 101.3) (by rw [Plin]; ring)

/-- Pri stalni množini je pV/T v vsakem stanju enak nR.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#stalna-mnozina
besedilo: »Kadar se množina plina ne spremeni (zaprta žoga, pnevmatika), je $\frac{pV}{T}$ stalen, saj je enak $nR$.« -/
theorem stalna_mnozina (n p V T : ℝ) (hT : 0 < T) (h : Plin p V n T) : p * V / T = n * R := by
  rw [Plin] at h
  rw [h]; field_simp

example := stalna_mnozina 1 R 1 1 (by norm_num) (by rw [Plin]; ring)

/-- Začetno in končno stanje iste množine plina.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#dve-stanji
besedilo: »$$\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$$« -/
theorem dve_stanji (n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (h : Plin p₁ V₁ n T₁) (h' : Plin p₂ V₂ n T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ := by rw [stalna_mnozina n _ _ _ h₁ h, stalna_mnozina n _ _ _ h₂ h']

example := dve_stanji 1 R 1 1 R 2 2 (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Pri stalni prostornini podvojena temperatura v kelvinih podvoji tlak.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#dvojni-tlak
besedilo: »drži prostornino stalno in temperaturo v kelvinih podvoji (prostornina je tam v $\mathrm{dm^3}$, kar je isto kot liter). Opazuj število udarcev delcev ob steno in tlak: oboje se poveča, tlak natanko na dvojno.« -/
theorem dvojni_tlak (n V T p₁ p₂ : ℝ) (hV : 0 < V) (h₁ : Plin p₁ V n T) (h₂ : Plin p₂ V n (2 * T)) : p₂ = 2 * p₁ := by
  rw [p_iz hV.ne' h₁, p_iz hV.ne' h₂]; ring

example := dvojni_tlak 1 1 1 R (2 * R) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Gostota iz plinske enačbe in n = m/M.
pomozno -/
theorem gostota_iz (p V n T m M ρ : ℝ) (hV : 0 < V) (hT : 0 < T) (hM : 0 < M) (h : Plin p V n T) (hn : n = m / M) (hρ : ρ = m / V) :
    ρ = p * M / (R * T) := by
  have hR := R_poz
  rw [Plin, hn] at h
  rw [hρ, div_eq_div_iff hV.ne' (by positivity)]
  field_simp at h
  linarith

/-- Izpeljava: če v pV = nRT vstavimo n = m/M, je m/V = pM/(RT).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#gostota-izpeljava
besedilo: »Če v $pV = nRT$ vstaviš $n = \frac{m}{M}$ in izraziš $\frac{m}{V}$, dobiš gostoto:« -/
theorem gostota_izpeljava (p V T m M : ℝ) (hV : 0 < V) (hT : 0 < T) (hM : 0 < M) (h : Plin p V (m / M) T) :
    m / V = p * M / (R * T) := gostota_iz p V _ T m M _ hV hT hM h rfl rfl

example := gostota_izpeljava R 1 1 2 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Plin])

/-- Gostota plina.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#gostota
besedilo: »$$\rho = \frac{pM}{RT}$$« -/
theorem gostota (p V n T m M ρ : ℝ) (hV : 0 < V) (hT : 0 < T) (hM : 0 < M) (h : Plin p V n T) (hn : n = m / M) (hρ : ρ = m / V) :
    ρ = p * M / (R * T) := gostota_iz p V n T m M ρ hV hT hM h hn hρ

example := gostota R 1 1 1 2 2 2 (by norm_num) (by norm_num) (by norm_num) (by rw [Plin]; ring) (by norm_num) (by norm_num)

/-- Masa enega litra pri istih p in T je tem večja, čim večja je molska masa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#liter-tezji
besedilo: »Pri isti temperaturi in tlaku je liter plina tem težji, čim večja je molska masa njegovih molekul.« -/
theorem liter_tezji (p T n₁ n₂ M₁ M₂ : ℝ) (hp : 0 < p) (hT : 0 < T) (h₁ : Plin p 1 n₁ T) (h₂ : Plin p 1 n₂ T) :
    n₁ * M₁ < n₂ * M₂ ↔ M₁ < M₂ := by
  have hR := R_poz
  have e : n₁ = n₂ := by rw [n_iz hT.ne' h₁, n_iz hT.ne' h₂]
  have k : 0 < n₂ := by rw [n_iz hT.ne' h₂]; positivity
  rw [e, mul_lt_mul_iff_right₀ k]

example := liter_tezji R 1 1 1 4 29 R_poz (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Zmes, v kateri se vsak plin obnaša, kot da bi bil sam: delni tlaki se seštejejo v skupnega.
pomozno -/
theorem dalton_vsota {k : ℕ} (p V T : ℝ) (n pd : Fin k → ℝ) (hV : 0 < V) (h : Plin p V (∑ i, n i) T) (hd : ∀ i, Plin (pd i) V (n i) T) :
    ∑ i, pd i = p := by
  rw [p_iz hV.ne' h, Finset.sum_congr rfl fun i _ => p_iz hV.ne' (hd i), Finset.sum_mul, Finset.sum_mul, Finset.sum_div]

/-- Delni tlak in delež množine.
pomozno -/
theorem delni_x {k : ℕ} (p V T : ℝ) (n pd : Fin k → ℝ) (hV : 0 < V) (hn : 0 < ∑ i, n i) (h : Plin p V (∑ i, n i) T)
    (hd : ∀ i, Plin (pd i) V (n i) T) (i : Fin k) : pd i = n i / (∑ i, n i) * p := by
  rw [p_iz hV.ne' h, p_iz hV.ne' (hd i)]
  field_simp

/-- Delni tlaki se seštejejo v skupnega; v zraku 78 + 21 + 1 = 100 kPa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#dalton
besedilo: »Vsak plin v zmesi se obnaša, kot da bi bil v posodi sam: trka ob stene in prispeva svoj **delni tlak** $p_i$. Delni tlaki se seštejejo v skupni tlak (Daltonov zakon). Pri zraku s tlakom $100\,\mathrm{kPa}$:« -/
theorem dalton {k : ℕ} (p V T : ℝ) (n pd : Fin k → ℝ) (hV : 0 < V) (h : Plin p V (∑ i, n i) T) (hd : ∀ i, Plin (pd i) V (n i) T) :
    ∑ i, pd i = p ∧ (78 + 21 + 1 : ℝ) = 100 := ⟨dalton_vsota p V T n pd hV h hd, by norm_num⟩

example := dalton (2 * R) 1 1 (![1, 1]) (![R, R]) (by norm_num) (by norm_num [Plin, Fin.sum_univ_succ])
  (fun i => by fin_cases i <;> simp [Plin])

/-- Delni tlaki so v razmerju množin; faktor pri skupnem tlaku je molski delež n_i/n.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#molski-delez
besedilo: »Delni tlak je sorazmeren s številom molekul, torej z **molskim deležem** (v učbenikih tudi množinski delež) $x_i = \frac{n_i}{n}$:« -/
theorem molski_delez {k : ℕ} (p V T : ℝ) (n pd : Fin k → ℝ) (hV : 0 < V) (hn : 0 < ∑ i, n i) (h : Plin p V (∑ i, n i) T)
    (hd : ∀ i, Plin (pd i) V (n i) T) : (∃ c, ∀ i, pd i = c * n i) ∧ ∀ i, pd i = n i / (∑ i, n i) * p :=
  ⟨⟨R * T / V, fun i => by rw [p_iz hV.ne' (hd i)]; ring⟩, delni_x p V T n pd hV hn h hd⟩

example := molski_delez (2 * R) 1 1 (![1, 1]) (![R, R]) (by norm_num) (by norm_num [Fin.sum_univ_succ]) (by norm_num [Plin, Fin.sum_univ_succ])
  (fun i => by fin_cases i <;> simp [Plin])

/-- p_i = x_i · p, če je x_i = n_i/n.
pomozno -/
theorem delni_tlak {k : ℕ} (p V T : ℝ) (n pd x : Fin k → ℝ) (hV : 0 < V) (hn : 0 < ∑ i, n i) (h : Plin p V (∑ i, n i) T)
    (hd : ∀ i, Plin (pd i) V (n i) T) (hx : ∀ i, x i = n i / ∑ i, n i) (i : Fin k) : pd i = x i * p := by
  rw [hx]; exact delni_x p V T n pd hV hn h hd i

/-- Masa zmesi na mol je tehtana vsota molskih mas; za zrak z deleži 0,78, 0,21, 0,01 (N₂ 28, O₂ 32, Ar 40 g/mol; masa argona ni v
lekciji) je zaokroženo 29.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#povprecna-masa
besedilo: »Zmes ima **povprečno molsko maso** $\bar{M} = x_1 M_1 + x_2 M_2 + \ldots$. Za zrak je približno $29\,\mathrm{g/mol}$.« -/
theorem povprecna_masa {k : ℕ} (n M x : Fin k → ℝ) (hx : ∀ i, x i = n i / ∑ i, n i) :
    (∑ i, n i * M i) / (∑ i, n i) = ∑ i, x i * M i ∧ Zao 0 (0.78 * 28 + 0.21 * 32 + 0.01 * 40) 29 := by
  refine ⟨?_, by racun⟩
  rw [Finset.sum_div]
  exact Finset.sum_congr rfl fun i _ => by rw [hx i]; ring

example := povprecna_masa (![1, 1]) (![28, 32]) (![1 / 2, 1 / 2]) (fun i => by fin_cases i <;> norm_num [Fin.sum_univ_succ])

/-- Če pri istih p, V in T del `d > 0` množine zraka (molska masa vsaj 28) zamenja voda (18), je skupna množina ista, masa pa manjša.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#lazji-zrak
besedilo: »Število molekul ostane enako (Avogadrov zakon). Voda ima molsko maso $18\,\mathrm{g/mol}$, dušik $28\,\mathrm{g/mol}$ in kisik $32\,\mathrm{g/mol}$. Lažje molekule zamenjajo težje, zato povprečna molska masa in masa litra padeta. To je rešitev uganke z začetka.« -/
theorem lazji_zrak (p V T a b n' a' b' d : ℝ) (hT : 0 < T) (h : Plin p V (a + b) T) (h' : Plin p V n' T) (hd : 0 < d)
    (_ : a' ≤ a) (hb : b' ≤ b) (hz : a' + b' + d = n') :
    n' = a + b ∧ d * 18 + a' * 28 + b' * 32 < a * 28 + b * 32 := by
  have e : n' = a + b := by rw [n_iz hT.ne' h, n_iz hT.ne' h']
  exact ⟨e, by linarith⟩

example := lazji_zrak R 1 1 0.8 0.2 1 0.7 0.2 0.1 (by norm_num) (by norm_num [Plin]) (by norm_num [Plin]) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num)

/-- Pri istih p in T je razmerje prostornin enako razmerju množin, zato 1 L dušika in 3 L vodika dasta 2 L amonijaka; prostornine so
vedno v razmerju 1 : 3 : 2.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#razmerje-prostornin
besedilo: »Ker je pri istih pogojih prostornina plina sorazmerna z njegovo množino (Avogadrov zakon), je pri reakcijah med plini razmerje prostornin enako razmerju koeficientov: $1\,\mathrm{L}$ dušika in $3\,\mathrm{L}$ vodika dasta $2\,\mathrm{L}$ amonijaka« -/
theorem razmerje_prostornin (p T a b c Va Vb Vc : ℝ) (hp : 0 < p) (h : Ohranitev [(a, N2), (b, H2)] [(c, NH3)])
    (ha : Plin p Va a T) (hb : Plin p Vb b T) (hc : Plin p Vc c T) :
    Vb = 3 * Va ∧ Vc = 2 * Va ∧ (Va = 1 → Vb = 3 ∧ Vc = 2) := by
  obtain ⟨h1, h2⟩ := (oh_amonijak a b c).1 h
  have e1 : b = 3 * a := by linarith
  have k1 : Vb = 3 * Va := by rw [V_iz hp.ne' ha, V_iz hp.ne' hb, e1]; ring
  have k2 : Vc = 2 * Va := by rw [V_iz hp.ne' ha, V_iz hp.ne' hc, ← h1]; ring
  exact ⟨k1, k2, fun e => ⟨by rw [k1, e]; norm_num, by rw [k2, e]; norm_num⟩⟩

example := (razmerje_prostornin R 1 1 3 2 1 3 2 R_poz ((oh_amonijak _ _ _).2 (by norm_num)) (by rw [Plin]; ring) (by rw [Plin]; ring)
  (by rw [Plin]; ring)).2.2 rfl

/-! ## Primer 1 -/

/-- Iz m = n · M in V_m = V/n sledita obrazca primera.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#obrazec1
besedilo: »$n = \dfrac{m}{M}$, nato $V = n \cdot V_m$« -/
theorem obrazec1 (m M n V Vm : ℝ) (hM : 0 < M) (hn : 0 < n) (h : m = n * M) (hV : Vm = V / n) : n = m / M ∧ V = n * Vm := by
  subst h hV
  constructor <;> field_simp

example := obrazec1 4 2 2 6 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 16,0 g CO₂ je 0,3636 mol (nezaokroženo 0,36355).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p1-mnozina
besedilo: »Množina: $\dfrac{16{,}0}{44{,}01} \approx 0{,}3636$, torej $n \approx 0{,}3636\,\mathrm{mol}$.« -/
theorem p1_mnozina (n : ℝ) (h : 16.0 = n * 44.01) : n = 16.0 / 44.01 ∧ Zao 4 n 0.3636 := by
  have e : n = 16.0 / 44.01 := by rw [eq_div_iff (by norm_num), h]
  exact ⟨e, by rw [e]; racun⟩

example := p1_mnozina (16.0 / 44.01) (by norm_num)

/-- Pri 25 °C in 101,3 kPa je V_m = 24,5 (ne 22,4), prostornina pa 8,91 L.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p1-prostornina
besedilo: »Pri $25\,\mathrm{°C}$ velja $V_m = 24{,}5\,\mathrm{L/mol}$, ne $22{,}4\,\mathrm{L/mol}$: $0{,}3636 \cdot 24{,}5 \approx 8{,}91$.« -/
theorem p1_prostornina (Vm : ℝ) (h : Plin 101.3 Vm 1 (kelvin 25)) : Zao 1 Vm 24.5 ∧ ¬ Zao 1 Vm 22.4 ∧ Zao 2 (0.3636 * 24.5) 8.91 := by
  refine ⟨vm_sobna Vm h, ?_, by racun⟩
  rw [V_iz (by norm_num) h, Zao, abs_le]
  norm_num [R, kelvin]

example := p1_prostornina (1 * R * kelvin 25 / 101.3) (by rw [Plin]; ring)

/-- Odgovor iz podatkov naloge z nezaokroženo množino: 8,91 L.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p1-odgovor
besedilo: »plin bi zavzel $8{,}91\,\mathrm{L}$« -/
theorem p1_odgovor (n V : ℝ) (h : 16.0 = n * 44.01) (hV : 24.5 = V / n) : Zao 2 V 8.91 := by
  have e := (p1_mnozina n h).1
  have h0 : n ≠ 0 := by rw [e]; norm_num
  rw [eq_div_iff h0] at hV
  rw [← hV, e]; racun

example := p1_odgovor (16.0 / 44.01) (24.5 * (16.0 / 44.01)) (by norm_num) (by norm_num)

/-! ## Primer 2 -/

/-- Tlak iz plinske enačbe (V > 0).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#obrazec2
besedilo: »$p = \dfrac{nRT}{V}$« -/
theorem obrazec2 (p V n T : ℝ) (hV : 0 < V) : Plin p V n T ↔ p = n * R * T / V := by rw [Plin, eq_div_iff hV.ne']

example := obrazec2 R 1 1 1 (by norm_num)

/-- 15 °C je 288,15 K.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p2-temperatura
besedilo: »Temperatura v kelvinih: $15 + 273{,}15 = 288{,}15$, torej $T = 288{,}15\,\mathrm{K}$.« -/
theorem p2_temperatura : kelvin 15 = 15 + 273.15 ∧ kelvin 15 = 288.15 := by racun

/-- Tlak 0,3636 mol v 1,10 L pri 15 °C je zaokroženo 792 kPa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p2-tlak
besedilo: »Vstavimo: $\dfrac{0{,}3636 \cdot 8{,}314 \cdot 288{,}15}{1{,}10} \approx 792$.« -/
theorem p2_tlak (p : ℝ) (h : Plin p 1.10 0.3636 (kelvin 15)) : p = 0.3636 * 8.314 * 288.15 / 1.10 ∧ Zao 0 p 792 := by
  have e : p = 0.3636 * 8.314 * 288.15 / 1.10 := by rw [p_iz (by norm_num) h, p2_temperatura.2, R]
  exact ⟨e, by rw [e]; racun⟩

example := p2_tlak (0.3636 * 8.314 * 288.15 / 1.10) (by norm_num [Plin, R, kelvin])

/-- 792 kPa je približno osemkrat 101,3 kPa (zunanji tlak, vzet iz Primera 1).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p2-odgovor
besedilo: »tlak v zračnici je $792\,\mathrm{kPa}$, to je okoli osemkrat več od zunanjega zračnega tlaka« -/
theorem p2_odgovor (p : ℝ) (h : Plin p 1.10 0.3636 (kelvin 15)) : Zao 0 p 792 ∧ Zao 0 (p / 101.3) 8 := by
  have e := (p2_tlak p h).1
  exact ⟨(p2_tlak p h).2, by rw [e]; racun⟩

example := p2_odgovor (0.3636 * 8.314 * 288.15 / 1.10) (by norm_num [Plin, R, kelvin])

/-! ## Primer 3 -/

/-- Tlak v morju na globini h (podatek naloge). -/
def morje (h : ℝ) : ℝ := 100 + h * 10

/-- Delni tlak plina v zmesi dveh plinov.
pomozno -/
theorem obrazec3 (p V T n₁ n₂ p₁ x₁ : ℝ) (hV : 0 < V) (hn : 0 < n₁ + n₂) (h : Plin p V (n₁ + n₂) T) (h1 : Plin p₁ V n₁ T)
    (hx : x₁ = n₁ / (n₁ + n₂)) : p₁ = x₁ * p := by
  rw [p_iz hV.ne' h, p_iz hV.ne' h1, hx]; field_simp

/-- Na 30 m je tlak 400 kPa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p3-skupni
besedilo: »Na $30\,\mathrm{m}$ je skupni tlak $100 + 30 \cdot 10 = 400$, torej $400\,\mathrm{kPa}$.« -/
theorem p3_skupni : morje 30 = 100 + 30 * 10 ∧ morje 30 = 400 := by norm_num [morje]

/-- Delni tlak kisika 128 kPa je pod mejo 140 kPa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p3-delni
besedilo: »Delni tlak kisika: $0{,}32 \cdot 400 = 128$, torej $128\,\mathrm{kPa}$. To je še pod mejo.« -/
theorem p3_delni : 0.32 * morje 30 = 0.32 * 400 ∧ (0.32 * 400 : ℝ) = 128 ∧ (128 : ℝ) < 140 := by norm_num [morje]

/-- Kisik doseže 140 kPa natanko pri skupnem tlaku 437,5 kPa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p3-meja
besedilo: »Obrnemo: skupni tlak, pri katerem kisik doseže mejo, je $\dfrac{140}{0{,}32} = 437{,}5$, torej $437{,}5\,\mathrm{kPa}$.« -/
theorem p3_meja (p : ℝ) : 0.32 * p = 140 ↔ p = 140 / 0.32 ∧ p = 437.5 := by
  constructor
  · intro h; constructor <;> norm_num at * <;> linarith
  · rintro ⟨-, rfl⟩; norm_num

/-- Skupni tlak 437,5 kPa je natanko na globini 33,75 m.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p3-globina
besedilo: »Globina: $\dfrac{437{,}5 - 100}{10} = 33{,}75$, torej $33{,}75\,\mathrm{m}$.« -/
theorem p3_globina (h : ℝ) : morje h = 437.5 ↔ h = (437.5 - 100) / 10 ∧ h = 33.75 := by
  rw [morje]
  constructor
  · intro e; constructor <;> linarith
  · rintro ⟨-, rfl⟩; norm_num

/-- Meja 140 kPa ni presežena natanko do 33,75 m; največje celo število metrov je 33.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p3-odgovor
besedilo: »Odgovor: na $30\,\mathrm{m}$ je delni tlak kisika $128\,\mathrm{kPa}$; potapljač se ne sme spustiti globlje od približno $33\,\mathrm{m}$ (zaokrožimo navzdol, ker gre za varnostno mejo).« -/
theorem p3_odgovor : 0.32 * morje 30 = 128 ∧ (∀ h, 0.32 * morje h ≤ 140 ↔ h ≤ 33.75) ∧
    IsGreatest {k : ℕ | 0.32 * morje k ≤ 140} 33 := by
  have e : ∀ h, 0.32 * morje h ≤ 140 ↔ h ≤ 33.75 := by
    intro h; rw [morje]; constructor <;> intro k <;> norm_num at * <;> linarith
  refine ⟨by norm_num [morje], e, ?_, fun k hk => ?_⟩
  · rw [Set.mem_ofPred_eq, e]; norm_num
  · rw [Set.mem_ofPred_eq, e] at hk
    have : (k : ℝ) < 34 := lt_of_le_of_lt hk (by norm_num)
    exact Nat.lt_succ_iff.1 (by exact_mod_cast this)

/-! ## Primer 4 -/

/-- Zmes dveh plinov: povprečna molska masa in iz nje gostota.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#obrazec4
besedilo: »$\bar{M} = x_1 M_1 + x_2 M_2$, nato $\rho = \dfrac{pM}{RT}$« -/
theorem obrazec4 (p V T n₁ n₂ M₁ M₂ x₁ x₂ Mp ρ : ℝ) (hV : 0 < V) (hT : 0 < T) (hn : 0 < n₁ + n₂) (h : Plin p V (n₁ + n₂) T)
    (h1 : x₁ = n₁ / (n₁ + n₂)) (h2 : x₂ = n₂ / (n₁ + n₂)) (hM : Mp = (n₁ * M₁ + n₂ * M₂) / (n₁ + n₂))
    (hρ : ρ = (n₁ * M₁ + n₂ * M₂) / V) : Mp = x₁ * M₁ + x₂ * M₂ ∧ ρ = p * Mp / (R * T) := by
  have hR := R_poz
  refine ⟨by rw [hM, h1, h2]; ring, ?_⟩
  rw [p_iz hV.ne' h, hM, hρ]
  field_simp

example := obrazec4 (2 * R) 1 1 1 1 18 28 (1 / 2) (1 / 2) 23 46 (by norm_num) (by norm_num) (by norm_num) (by rw [Plin]; ring)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- 30 °C je 303,15 K.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p4-temperatura
besedilo: »$T = 30 + 273{,}15 = 303{,}15$, torej $T = 303{,}15\,\mathrm{K}$.« -/
theorem p4_temperatura : kelvin 30 = 30 + 273.15 ∧ kelvin 30 = 303.15 := by racun

/-- Delež suhega zraka 0,970, povprečna molska masa 28,63 g/mol.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p4-masa
besedilo: »Molski delež suhega zraka je $1 - 0{,}030 = 0{,}970$. Povprečna molska masa vlažnega zraka: $0{,}970 \cdot 28{,}96 + 0{,}030 \cdot 18{,}02 \approx 28{,}63$, torej $\bar{M} \approx 28{,}63\,\mathrm{g/mol}$.« -/
theorem p4_masa (x : ℝ) (h : x + 0.030 = 1) : x = 1 - 0.030 ∧ x = 0.970 ∧ Zao 2 (x * 28.96 + 0.030 * 18.02) 28.63 := by
  have e : x = 0.970 := by linarith
  subst e; racun

example := p4_masa 0.970 (by norm_num)

/-- Gostoti 1,164 g/L in 1,151 g/L; vlažni zrak je za približno 1 % lažji (tudi z nezaokroženo molsko maso).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#p4-gostoti
besedilo: »Suhi zrak: $\rho = \dfrac{101{,}3 \cdot 28{,}96}{8{,}314 \cdot 303{,}15} \approx 1{,}164$, torej $1{,}164\,\mathrm{g/L}$. Vlažni zrak: $\rho = \dfrac{101{,}3 \cdot 28{,}63}{8{,}314 \cdot 303{,}15} \approx 1{,}151$, torej $1{,}151\,\mathrm{g/L}$. Vlažni zrak je za približno $1\,\%$ lažji, ker lažje molekule vode zamenjajo težje molekule dušika in kisika.« -/
theorem p4_gostoti (V n m₁ m₂ ρ₁ ρ₂ : ℝ) (hV : 0 < V) (h : Plin 101.3 V n (kelvin 30)) (h1 : m₁ = n * 28.96)
    (h2 : m₂ = 0.970 * n * 28.96 + 0.030 * n * 18.02) (hρ₁ : ρ₁ = m₁ / V) (hρ₂ : ρ₂ = m₂ / V) :
    ρ₁ = 101.3 * 28.96 / (8.314 * 303.15) ∧ Zao 3 ρ₁ 1.164 ∧ Zao 3 (101.3 * 28.63 / (8.314 * 303.15)) 1.151 ∧ Zao 3 ρ₂ 1.151 ∧
      ρ₂ < ρ₁ ∧ Zao 0 ((ρ₁ - ρ₂) / ρ₁ * 100) 1 := by
  have hn : n / V = 101.3 / (8.314 * 303.15) := by
    rw [Plin, kelvin, R] at h
    rw [div_eq_div_iff hV.ne' (by norm_num)]; norm_num at h ⊢; linarith
  have e1 : ρ₁ = 101.3 / (8.314 * 303.15) * 28.96 := by rw [hρ₁, h1, ← hn]; ring
  have e2 : ρ₂ = 101.3 / (8.314 * 303.15) * (0.970 * 28.96 + 0.030 * 18.02) := by rw [hρ₂, h2, ← hn]; ring
  rw [e1, e2]
  racun

example := p4_gostoti (1 * R * kelvin 30 / 101.3) 1 _ _ _ _ (by norm_num [R, kelvin]) (by rw [Plin]; ring) rfl rfl rfl rfl

/-! ## Pogoste napake -/

/-- Kdor pri 20 °C v n = pV/(RT) vstavi 20 namesto 293,15, dobi množino, ki je 14,66-krat prevelika (skoraj petnajstkrat).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#napaka-celzij
besedilo: »Kdor vstavi $20$ namesto $293{,}15$, dobi množino, ki je skoraj petnajstkrat prevelika.« -/
theorem napaka_celzij (p V : ℝ) (hp : 0 < p) (hV : 0 < V) :
    p * V / (R * 20) = 293.15 / 20 * (p * V / (R * 293.15)) ∧ (14.6 : ℝ) < 293.15 / 20 ∧ (293.15 / 20 : ℝ) < 15 ∧
      p * V / (R * 20) ≠ p * V / (R * 293.15) := by
  have hR := R_poz
  have k : 0 < p * V / (R * 293.15) := by positivity
  have e : p * V / (R * 20) = 293.15 / 20 * (p * V / (R * 293.15)) := by field_simp
  refine ⟨e, by norm_num, by norm_num, ?_⟩
  rw [e]
  intro h
  norm_num at h k
  linarith

example := napaka_celzij 180 5.6 (by norm_num) (by norm_num)

/-- Prostornina enega mola je pri vsakih pogojih RT/p; pri istem tlaku 101,3 kPa je pri T ≥ 275 K že večja od 22,4 + 0,05.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#napaka-vm
besedilo: »Pri drugih pogojih uporabi $pV = nRT$ ali $V_m = \frac{RT}{p}$.« -/
theorem napaka_vm (p V n T Vm : ℝ) (hp : 0 < p) (hn : 0 < n) (h : Plin p V n T) (hV : Vm = V / n) :
    Vm = R * T / p ∧ (p = 101.3 → 275 ≤ T → 22.45 < Vm) := by
  have e : Vm = R * T / p := by rw [hV, V_iz hp.ne' h]; field_simp
  refine ⟨e, ?_⟩
  rintro rfl hT
  rw [e, R, lt_div_iff₀ (by norm_num)]
  norm_num; linarith

example := (napaka_vm 101.3 (1 * R * 300 / 101.3) 1 300 _ (by norm_num) (by norm_num) (by rw [Plin]; ring) rfl).2 rfl (by norm_num)

/-- Tlak p kPa = 1000 p Pa, prostornina V L = V/1000 m³: produkt je v obeh parih enot isti, zato velja ista vrednost R; Pa in L skupaj
dasta tisočkrat prevelik produkt in množino.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#napaka-enote
besedilo: »**Pomešane enote.** Z $R = 8{,}314$ in kPa mora biti prostornina v litrih, s pascali pa v kubičnih metrih. Pa in L skupaj dajo rezultat, ki je tisočkrat napačen.« -/
theorem napaka_enote (p V n T pPa Vm3 : ℝ) (hT : 0 < T) (h : Plin p V n T) (h1 : pPa = 1000 * p) (h2 : Vm3 = V / 1000) :
    Plin pPa Vm3 n T ∧ pPa * V / (R * T) = 1000 * n := by
  have hR := R_poz
  refine ⟨?_, ?_⟩
  · rw [Plin] at *; rw [← h, h1, h2]; ring
  · rw [n_iz hT.ne' h, h1]; ring

example := napaka_enote R 1 1 1 (1000 * R) (1 / 1000) (by norm_num) (by rw [Plin]; ring) rfl rfl

/-- Enaki masi vodika (M = 2) in kisika (M = 32): delni tlak vodika je 16-krat večji, razmerje mas pa je 1.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#napaka-masni
besedilo: »**Masni delež namesto molskega.** Delni tlak je sorazmeren s številom molekul, ne z maso. V zmesi z enako maso vodika in kisika ima vodik šestnajstkrat večji delni tlak.« -/
theorem napaka_masni (m V T n₁ n₂ p₁ p₂ : ℝ) (hV : 0 < V) (h1 : m = n₁ * 2) (h2 : m = n₂ * 32) (k1 : Plin p₁ V n₁ T)
    (k2 : Plin p₂ V n₂ T) : (p₁ * n₂ = p₂ * n₁) ∧ p₁ = 16 * p₂ := by
  have e : n₁ = 16 * n₂ := by linarith
  rw [p_iz hV.ne' k1, p_iz hV.ne' k2, e]
  constructor <;> ring

example := napaka_masni 32 1 1 16 1 (16 * R) R (by norm_num) (by norm_num) (by norm_num) (by rw [Plin]) (by rw [Plin]; ring)

/-! ## Povzetek -/

/-- Enaka prostornina pomeni enako množino; prostornina mola pri 101,3 kPa je 22,4 L (0 °C) in 24,5 L (25 °C).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#povzetek-vm
besedilo: »Pri enakih $T$ in $p$ imajo enake prostornine plinov enako število delcev. Molski volumen je $22{,}4\,\mathrm{L/mol}$ pri $0\,\mathrm{°C}$ in $101{,}3\,\mathrm{kPa}$ ter $24{,}5\,\mathrm{L/mol}$ pri $25\,\mathrm{°C}$.« -/
theorem povzetek_vm : (∀ p T V n₁ n₂ : ℝ, 0 < T → Plin p V n₁ T → Plin p V n₂ T → n₁ = n₂) ∧
    ∀ V₁ V₂ : ℝ, Plin 101.3 V₁ 1 (kelvin 0) → Plin 101.3 V₂ 1 (kelvin 25) → Zao 1 V₁ 22.4 ∧ Zao 1 V₂ 24.5 := by
  refine ⟨fun p T V n₁ n₂ hT h1 h2 => by rw [n_iz hT.ne' h1, n_iz hT.ne' h2], fun V₁ V₂ h1 h2 => ⟨?_, vm_sobna V₂ h2⟩⟩
  rw [V_iz (by norm_num) h1]; racun

example := povzetek_vm.1 R 1 1 1 1 (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)
example := povzetek_vm.2 (1 * R * kelvin 0 / 101.3) (1 * R * kelvin 25 / 101.3) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Enačba je enakovredna temu, da je pV/(nT) v vsakem stanju 8,314.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#povzetek-enacba
besedilo: »Splošna plinska enačba $pV = nRT$, $R = 8{,}314\,\mathrm{kPa \cdot L/(mol \cdot K)}$« -/
theorem povzetek_enacba (p V n T : ℝ) (hn : 0 < n) (hT : 0 < T) : Plin p V n T ↔ p * V / (n * T) = 8.314 := by
  rw [Plin, div_eq_iff (by positivity), R]
  constructor <;> intro h <;> linarith

example := povzetek_enacba R 1 1 1 (by norm_num) (by norm_num)

/-- Stalna množina: dve stanji povezuje enačba, iz katere je npr. končni tlak p₂ = p₁V₁T₂/(T₁V₂).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#povzetek-stanji
besedilo: »Za stalno množino plina velja $\frac{p_1 V_1}{T_1} = \frac{p_2 V_2}{T_2}$.« -/
theorem povzetek_stanji (n p₁ V₁ T₁ p₂ V₂ T₂ : ℝ) (h₁ : 0 < T₁) (h₂ : 0 < T₂) (hV : 0 < V₂) (h : Plin p₁ V₁ n T₁) (h' : Plin p₂ V₂ n T₂) :
    p₁ * V₁ / T₁ = p₂ * V₂ / T₂ ∧ p₂ = p₁ * V₁ * T₂ / (T₁ * V₂) := by
  have e := dve_stanji n _ _ _ _ _ _ h₁ h₂ h h'
  refine ⟨e, ?_⟩
  field_simp at e ⊢
  linarith

example := povzetek_stanji 1 R 1 1 R 2 2 (by norm_num) (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)

/-- Gostota pM/(RT) pri stalnih p > 0 in T > 0 strogo raste z M.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#povzetek-gostota
besedilo: »Gostota plina $\rho = \frac{pM}{RT}$ raste z molsko maso.« -/
theorem povzetek_gostota (p T : ℝ) (hp : 0 < p) (hT : 0 < T) :
    (∀ V n m M : ℝ, 0 < V → 0 < M → Plin p V n T → n = m / M → m / V = p * M / (R * T)) ∧ StrictMono fun M => p * M / (R * T) := by
  have hR := R_poz
  refine ⟨fun V n m M hV hM h hn => gostota_iz p V n T m M _ hV hT hM h hn rfl, fun a b hab => ?_⟩
  exact div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hab hp) (by positivity)

example := (povzetek_gostota R 1 R_poz (by norm_num)).1 1 1 2 2 (by norm_num) (by norm_num) (by rw [Plin]; ring) (by norm_num)

/-- Zmes: p_i = x_i p, Σ p_i = p, povprečna molska masa je Σ x_i M_i.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#povzetek-zmes
besedilo: »V zmesi je delni tlak $p_i = x_i\,p$, delni tlaki se seštejejo v skupnega; povprečna molska masa je $\bar{M} = \sum x_i M_i$.« -/
theorem povzetek_zmes {k : ℕ} (p V T : ℝ) (n pd x M : Fin k → ℝ) (hV : 0 < V) (hn : 0 < ∑ i, n i) (h : Plin p V (∑ i, n i) T)
    (hd : ∀ i, Plin (pd i) V (n i) T) (hx : ∀ i, x i = n i / ∑ i, n i) :
    (∀ i, pd i = x i * p) ∧ ∑ i, pd i = p ∧ (∑ i, n i * M i) / (∑ i, n i) = ∑ i, x i * M i :=
  ⟨delni_tlak p V T n pd x hV hn h hd hx, dalton_vsota p V T n pd hV h hd, (povprecna_masa n M x hx).1⟩

example := povzetek_zmes (2 * R) 1 1 (![1, 1]) (![R, R]) (![1 / 2, 1 / 2]) (![28, 32]) (by norm_num) (by norm_num [Fin.sum_univ_succ])
  (by norm_num [Plin, Fin.sum_univ_succ]) (fun i => by fin_cases i <;> simp [Plin])
  (fun i => by fin_cases i <;> norm_num [Fin.sum_univ_succ])

/-! ## Druge razlage -/

/-- Pri istih V in T večja množina pomeni večji tlak.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#vec-n
besedilo: »večji $n$, večji $p$.« -/
theorem vec_n (V T n₁ n₂ p₁ p₂ : ℝ) (hV : 0 < V) (hT : 0 < T) (h₁ : Plin p₁ V n₁ T) (h₂ : Plin p₂ V n₂ T) : n₁ < n₂ ↔ p₁ < p₂ := by
  have hR := R_poz
  rw [n_iz hT.ne' h₁, n_iz hT.ne' h₂, div_lt_div_iff_of_pos_right (by positivity), mul_lt_mul_iff_left₀ hV]

example := vec_n 1 1 1 2 R (2 * R) (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin])

/-- Pri istih n in V višja temperatura pomeni večji tlak.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#visji-t
besedilo: »višji $T$, večji $p$.« -/
theorem visji_t (V n T₁ T₂ p₁ p₂ : ℝ) (hV : 0 < V) (hn : 0 < n) (h₁ : Plin p₁ V n T₁) (h₂ : Plin p₂ V n T₂) (hT : T₁ < T₂) : p₁ < p₂ := by
  have hR := R_poz
  rw [p_iz hV.ne' h₁, p_iz hV.ne' h₂]; gcongr

example := visji_t 1 1 1 2 R (2 * R) (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring) (by norm_num)

/-- Pri istih n in T manjša prostornina pomeni večji tlak.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#manjsi-v
besedilo: »manjši $V$, večji $p$.« -/
theorem manjsi_v (n T V₁ V₂ p₁ p₂ : ℝ) (hn : 0 < n) (hT : 0 < T) (hV : 0 < V₂) (h₁ : Plin p₁ V₁ n T) (h₂ : Plin p₂ V₂ n T)
    (h : V₂ < V₁) : p₁ < p₂ := by
  have hR := R_poz
  rw [p_iz (hV.trans h).ne' h₁, p_iz hV.ne' h₂]; gcongr

example := manjsi_v 1 1 2 1 (R / 2) R (by norm_num) (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring) (by norm_num)

/-- Žoga: pri isti prostornini in množini ima ohlajen plin manjši tlak.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#zoga
besedilo: »Ko se ohladi, je mehkejša, čeprav iz nje ni ušel noben delec: pri manjšem $T$ je manjši $p$.« -/
theorem zoga (V n T₁ T₂ p₁ p₂ : ℝ) (hV : 0 < V) (hn : 0 < n) (h₁ : Plin p₁ V n T₁) (h₂ : Plin p₂ V n T₂) (hT : T₂ < T₁) : p₂ < p₁ :=
  visji_t V n T₂ T₁ p₂ p₁ hV hn h₂ h₁ hT

example := zoga 1 1 2 1 (2 * R) R (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring) (by norm_num)

/-- Na globini h > 0 je delni tlak kisika večji kot na površju; vsaka zmes z deležem x > 0 ima natanko eno največjo globino za mejo 140 kPa.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#jeklenka
besedilo: »Na globini je delni tlak kisika večji kot na površju, zato ima vsaka zmes svojo največjo globino.« -/
theorem jeklenka (x : ℝ) (hx : 0 < x) : (∀ h, 0 < h → x * morje 0 < x * morje h) ∧ ∃! g, IsGreatest {h | x * morje h ≤ 140} g := by
  have m : ∀ g : ℝ, x * morje g ≤ 140 ↔ g ≤ 14 / x - 10 := by
    intro g
    have e : g ≤ 14 / x - 10 ↔ (g + 10) * x ≤ 14 := by rw [le_sub_iff_add_le, le_div_iff₀ hx]
    rw [e, morje]
    constructor <;> intro h <;> linarith
  refine ⟨fun h hh => mul_lt_mul_of_pos_left (by unfold morje; linarith) hx, 14 / x - 10, ⟨(m _).2 le_rfl, fun g hg => (m g).1 hg⟩,
    fun g hg => ?_⟩
  exact le_antisymm ((m g).1 hg.1) (hg.2 ((m _).2 le_rfl))

example := (jeklenka 0.32 (by norm_num)).1 30 (by norm_num)

/-! ## Preveri se -/

/-- Delni tlaki v zmesi so v razmerju množin, ne mas: 1 g vodika (M = 2) in 1 g kisika (M = 32) imata različna delna tlaka.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-delez
besedilo: »Delni tlak je sorazmeren z molskim, ne z masnim deležem.« -/
theorem k_delez (V T n₁ n₂ p₁ p₂ : ℝ) (hV : 0 < V) (hT : 0 < T) (k1 : Plin p₁ V n₁ T) (k2 : Plin p₂ V n₂ T) :
    p₁ * n₂ = p₂ * n₁ ∧ (1 = n₁ * 2 → 1 = n₂ * 32 → p₁ ≠ p₂) := by
  have hR := R_poz
  refine ⟨by rw [p_iz hV.ne' k1, p_iz hV.ne' k2]; ring, fun h1 h2 h => ?_⟩
  have e : n₁ = n₂ := by rw [n_iz hT.ne' k1, n_iz hT.ne' k2, h]
  linarith

example := (k_delez 1 1 (1 / 2) (1 / 32) (R / 2) (R / 32) (by norm_num) (by norm_num) (by rw [Plin]; ring) (by rw [Plin]; ring)).2
  (by norm_num) (by norm_num)

/-- Delni tlak kisika v nitroksu: x · p = 0,32 · 400 = 128.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-prispevek
besedilo: »Vsak plin v zmesi prispeva svoj delež k skupnemu tlaku: $p(\mathrm{O_2}) = x(\mathrm{O_2}) \cdot p$, tu $0{,}32 \cdot 400\,\mathrm{kPa}$.« -/
theorem k_prispevek (p V T n₁ n₂ p₁ : ℝ) (hV : 0 < V) (hn : 0 < n₁ + n₂) (h : Plin p V (n₁ + n₂) T) (h1 : Plin p₁ V n₁ T) :
    p₁ = n₁ / (n₁ + n₂) * p ∧ (n₁ / (n₁ + n₂) = 0.32 → p = 400 → p₁ = 0.32 * 400 ∧ p₁ = 128) := by
  have e := obrazec3 p V T n₁ n₂ p₁ _ hV hn h h1 rfl
  exact ⟨e, fun hx hp => ⟨by rw [e, hx, hp], by rw [e, hx, hp]; norm_num⟩⟩

example := (k_prispevek 400 (R / 400) 1 0.32 0.68 128 (by norm_num [R]) (by norm_num) (by norm_num [Plin, R]) (by norm_num [Plin, R])).2
  (by norm_num) rfl

/-- Pri istih p in T je prostornina sorazmerna z množino; pri enaki masi ima manjša molska masa več molov in večjo prostornino, zato
velja vrstni red H₂, He, CH₄, N₂, CO₂.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-baloni
besedilo: »Prostornina je sorazmerna z množino $n = \frac{m}{M}$. Pri enaki masi ima največ molov plin z najmanjšo molsko maso« -/
theorem k_baloni (p T : ℝ) (hp : 0 < p) (hT : 0 < T) : (∃ c, 0 < c ∧ ∀ V n, Plin p V n T → V = c * n) ∧
    (∀ m M₁ M₂ : ℝ, 0 < m → 0 < M₁ → M₁ < M₂ → m / M₂ < m / M₁) ∧
    (10 / 44 : ℝ) < 10 / 28 ∧ (10 / 28 : ℝ) < 10 / 16 ∧ (10 / 16 : ℝ) < 10 / 4 ∧ (10 / 4 : ℝ) < 10 / 2 := by
  have hR := R_poz
  refine ⟨⟨R * T / p, by positivity, fun V n h => by rw [V_iz hp.ne' h]; ring⟩, fun m M₁ M₂ hm h1 h => ?_, ?_⟩
  · exact div_lt_div_of_pos_left hm h1 h
  · norm_num

example := (k_baloni 1 1 (by norm_num) (by norm_num)).2.1 10 2 4 (by norm_num) (by norm_num) (by norm_num)

/-- Številka v °C se podvoji (10 → 20), temperatura v kelvinih pa zraste z 283,15 na 293,15.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-podvojitev
besedilo: »Podvojila se je le številka v stopinjah Celzija. Termodinamična temperatura se je povečala z $283{,}15\,\mathrm{K}$ na $293{,}15\,\mathrm{K}$.« -/
theorem k_podvojitev : (20 : ℝ) = 2 * 10 ∧ kelvin 10 = 283.15 ∧ kelvin 20 = 293.15 ∧ kelvin 20 ≠ 2 * kelvin 10 := by
  norm_num [kelvin]

/-- Pri stalnih V in n je tlak sorazmeren s T in z njo strogo raste.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-sorazmeren
besedilo: »Pri stalni prostornini je tlak sorazmeren s temperaturo v kelvinih, zato se z njo poveča.« -/
theorem k_sorazmeren (V n : ℝ) (hV : 0 < V) (hn : 0 < n) : ∃ c, 0 < c ∧ (∀ p T, Plin p V n T → p = c * T) ∧
    ∀ p₁ p₂ T₁ T₂, Plin p₁ V n T₁ → Plin p₂ V n T₂ → T₁ < T₂ → p₁ < p₂ := by
  have hR := R_poz
  exact ⟨n * R / V, by positivity, fun p T h => by rw [p_iz hV.ne' h]; ring,
    fun p₁ p₂ T₁ T₂ h1 h2 h => visji_t V n T₁ T₂ p₁ p₂ hV hn h1 h2 h⟩

example := k_sorazmeren 1 1 (by norm_num) (by norm_num)

/-- Jeklenka z 10 °C na 20 °C: razmerje tlakov je razmerje temperatur, 1,035 (tlak zraste za približno 3,5 %).
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-razmerje
besedilo: »Pri stalnih $n$ in $V$ velja $\frac{p_2}{p_1} = \frac{T_2}{T_1} = \frac{293{,}15}{283{,}15} \approx 1{,}035$.« -/
theorem k_razmerje (V n p₁ p₂ : ℝ) (hV : 0 < V) (hn : 0 < n) (h₁ : Plin p₁ V n (kelvin 10)) (h₂ : Plin p₂ V n (kelvin 20)) :
    p₂ / p₁ = kelvin 20 / kelvin 10 ∧ p₂ / p₁ = 293.15 / 283.15 ∧ Zao 3 (p₂ / p₁) 1.035 ∧ Zao 1 ((p₂ / p₁ - 1) * 100) 3.5 := by
  have hR := R_poz
  have k : 0 < kelvin 10 := by norm_num [kelvin]
  have e : p₂ / p₁ = kelvin 20 / kelvin 10 := by
    rw [p_iz hV.ne' h₁, p_iz hV.ne' h₂]; field_simp
  have e' : p₂ / p₁ = 293.15 / 283.15 := by rw [e]; norm_num [kelvin]
  exact ⟨e, e', by rw [e']; racun, by rw [e']; racun⟩

example := k_razmerje 1 1 (1 * R * kelvin 10 / 1) (1 * R * kelvin 20 / 1) (by norm_num) (by norm_num) (by rw [Plin]; ring)
  (by rw [Plin]; ring)

/-- Napačni račun 60/150 = 0,40 deli le z dušikom; pravi imenovalec je vsota vseh treh.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-le-dusik
besedilo: »Delni tlak kisika si delil le z dušikovim. Deliti moraš s skupnim tlakom vseh treh plinov.« -/
theorem k_le_dusik : (60 / 150 : ℝ) = 0.40 ∧ (60 / (60 + 150 + 90) : ℝ) = 0.20 ∧ (0.40 : ℝ) ≠ 0.20 := by norm_num

/-- Napačni račun 60/(150 + 90) = 0,25 izpusti kisik.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-brez-kisika
besedilo: »Kisik si delil z vsoto drugih dveh plinov. V skupni tlak spada tudi kisik sam.« -/
theorem k_brez_kisika : (60 / (150 + 90) : ℝ) = 0.25 ∧ (60 / (60 + (150 + 90)) : ℝ) = 0.20 ∧ (0.25 : ℝ) ≠ 0.20 := by norm_num

/-- Delni tlaki 60, 150 in 90 kPa: skupni tlak 300 kPa, molski delež kisika n₀/n = 60/300 = 0,20.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-delez-kisika
besedilo: »Skupni tlak je $60 + 150 + 90 = 300\,\mathrm{kPa}$, zato $x(\mathrm{O_2}) = \frac{60}{300} = 0{,}20$.« -/
theorem k_delez_kisika (p V T : ℝ) (n : Fin 3 → ℝ) (hV : 0 < V) (hn : 0 < ∑ i, n i) (h : Plin p V (∑ i, n i) T)
    (hd : ∀ i, Plin (![60, 150, 90] i) V (n i) T) : p = 60 + 150 + 90 ∧ p = 300 ∧ n 0 / ∑ i, n i = 60 / 300 ∧ n 0 / ∑ i, n i = 0.20 := by
  have e : p = 60 + 150 + 90 := by
    rw [← dalton_vsota p V T n _ hV h hd]; simp [Fin.sum_univ_succ]; norm_num
  have e' : p = 300 := by rw [e]; norm_num
  have q := delni_x p V T n _ hV hn h hd 0
  rw [e'] at q
  have q' : n 0 / ∑ i, n i = 60 / 300 := by
    rw [eq_div_iff (by norm_num), ← q]; rfl
  exact ⟨e, e', q', by rw [q']; norm_num⟩

example := k_delez_kisika 300 1 1 (![60 / R, 150 / R, 90 / R]) (by norm_num) (by norm_num [Fin.sum_univ_succ, R])
  (by norm_num [Plin, Fin.sum_univ_succ, R]) (fun i => by fin_cases i <;> norm_num [Plin, R])

/-- S t = 20 v enačbi pride 6,06 (napačno); pravilna temperatura je 293,15 K.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-celzij
besedilo: »Temperaturo si vstavil v stopinjah Celzija. V plinski enačbi je $T = 293{,}15\,\mathrm{K}$.« -/
theorem k_celzij : Zao 2 (180 * 5.6 / (R * 20)) 6.06 ∧ kelvin 20 = 293.15 ∧ 180 * 5.6 / (R * 20) ≠ 180 * 5.6 / (R * kelvin 20) := by
  refine ⟨by racun, by racun, by norm_num [R, kelvin]⟩

/-- Z nadtlakom 180 − 101,3 pride 0,181 (napačno), manj od prave množine.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-nadtlak
besedilo: »Uporabil si nadtlak ($180 - 101{,}3$). Podatek je že absolutni tlak.« -/
theorem k_nadtlak : Zao 3 ((180 - 101.3) * 5.6 / (R * kelvin 20)) 0.181 ∧
    (180 - 101.3) * 5.6 / (R * kelvin 20) < 180 * 5.6 / (R * kelvin 20) := by
  refine ⟨by racun, by norm_num [R, kelvin]⟩

/-- 5,6/22,4 = 0,25 (napačno); 22,4 L/mol velja pri 0 °C in 101,3 kPa, v žogi (180 kPa, 20 °C) pa ne.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-normalni
besedilo: »Prostornino si delil z $22{,}4\,\mathrm{L/mol}$, ki velja le pri $0\,\mathrm{°C}$ in $101{,}3\,\mathrm{kPa}$.« -/
theorem k_normalni : (5.6 / 22.4 : ℝ) = 0.25 ∧ Zao 1 (R * kelvin 0 / 101.3) 22.4 ∧ ¬ Zao 1 (R * kelvin 20 / 180) 22.4 := by
  refine ⟨by norm_num, by racun, ?_⟩
  rw [Zao, abs_le]
  norm_num [R, kelvin]

/-- V žogi je 0,414 mol zraka.
trditev: KEM-TEK-SS/plini-in-plinska-enacba#k-zoga
besedilo: »$n = \frac{pV}{RT} = \frac{180 \cdot 5{,}6}{8{,}314 \cdot 293{,}15} \approx 0{,}414\,\mathrm{mol}$.« -/
theorem k_zoga (n : ℝ) (h : Plin 180 5.6 n (kelvin 20)) :
    n = 180 * 5.6 / (R * kelvin 20) ∧ n = 180 * 5.6 / (8.314 * 293.15) ∧ Zao 3 n 0.414 := by
  have e := n_iz (by norm_num [kelvin]) h
  have e' : n = 180 * 5.6 / (8.314 * 293.15) := by rw [e]; norm_num [kelvin, R]
  exact ⟨e, e', by rw [e']; racun⟩

example := k_zoga (180 * 5.6 / (8.314 * 293.15)) (by norm_num [Plin, R, kelvin])

end Evklid.Lekcije.KEM_TEK_SS.PliniInPlinskaEnacba
