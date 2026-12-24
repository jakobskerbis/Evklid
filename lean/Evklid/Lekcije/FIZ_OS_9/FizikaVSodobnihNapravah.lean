/-
vir: content/lessons/FIZ-OS-9/fizika-v-sodobnih-napravah.md
sha256: 7f0f54f690bb8a868cb4ee6c63e836509a8ba32bf351e81655a86137830cabeb
Model: količine so realna števila v osnovnih enotah SI (m, s, V, A, W, J; vse enote 1), pretvorbe so faktorji: `km` = 1000 m, `kW` = 1000 W,
`MW` = 10⁶ W, `h` = 3600 s, `kWh` = kW·h. Hitrost svetlobe je `c` = 300 000 km/s, hitrost zvoka 340 m/s (vrednosti lekcije). Signal je enakomerno
gibanje: odvod poti po času je stalna hitrost. Zaporedno vezane celice: napetosti se seštejejo. `Vir U I P`: v času t > 0 je elektrina e = I·t,
delo A = U·e, moč P = A/t; P = U·I je iz tega izpeljan. Prostor je evklidski ℝ³, sateliti so točke. Razpad: dN/dt = −λN. »Približno« je dokazano z mejami.
Ni v Leanu: podatki o napravah (višina in število satelitov, 0,5 V na celico, 700 MW), zgradba in delovanje laserja, CD, sončne celice in reaktorja,
fotoni in barva, sevanje, popravki ur in teorija relativnosti, da četrti satelit popravi uro v telefonu (dokazano je le, da razdalje do štirih
satelitov, ki niso v isti ravnini, določajo eno samo točko), da trem razdaljam ustrezata
dve točki in je ena daleč od tal, simulacije, prispodobe, zgodbe, tabela kot pregled pojmov.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.FizikaVSodobnihNapravah

/-- Kilometer v metrih. -/
def km : ℝ := 1000
/-- Hitrost svetlobe v m/s: 300 000 km/s. -/
def c : ℝ := 300000 * km
/-- Hitrost zvoka v m/s. -/
def zvok : ℝ := 340
/-- Kilovat v vatih. -/
def kW : ℝ := 1000
/-- Megavat v vatih. -/
def MW : ℝ := 1000 * kW
/-- Ura v sekundah. -/
def h : ℝ := 3600
/-- Kilovatna ura v joulih. -/
def kWh : ℝ := kW * h

local macro "enote" : tactic => `(tactic| norm_num [km, c, zvok, kW, MW, h, kWh])

/-- Napetost U, tok I in moč P: v nekem času t > 0 steče elektrina e = I·t, opravi se delo A = U·e, P = A/t. -/
def Vir (U I P : ℝ) : Prop := ∃ t e A : ℝ, 0 < t ∧ e = I * t ∧ A = U * e ∧ P = A / t

/-- pomozno -/
theorem vir_iff (U I P : ℝ) : Vir U I P ↔ P = U * I := by
  constructor
  · rintro ⟨t, e, A, ht, rfl, rfl, rfl⟩; field_simp
  · rintro rfl; exact ⟨1, I, U * I, by norm_num, by ring, by ring, by ring⟩

/-- Enakomerno gibanje s hitrostjo v (odvod poti je stalen).
pomozno -/
theorem enakomerno (s : ℝ → ℝ) (v : ℝ) (hs : ∀ t, HasDerivAt s v t) (t : ℝ) : s t - s 0 = v * t := by
  have hd : ∀ t, HasDerivAt (fun t => s t - v * t) 0 t := fun t => by
    have := (hs t).sub ((hasDerivAt_id t).const_mul v)
    simp only [id, mul_one, sub_self] at this; exact this
  have := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv) t 0
  simp only [mul_zero] at this; linarith

/-- pomozno -/
theorem zgled (v t : ℝ) : HasDerivAt (fun t => v * t) v t := by simpa using (hasDerivAt_id t).const_mul v

/-! ## Razdalja iz zamude -/

/-- 1. Obrazec: pot od časa 0 do t pri stalni hitrosti v (v je odvod lege x).
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#pot
besedilo: »$$s = v \cdot t$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem pot (x : ℝ → ℝ) (v t s : ℝ) (hx : ∀ t, HasDerivAt x v t) (hs : s = x t - x 0) : s = v * t := by rw [hs, enakomerno x v hx t]

example := pot (fun t => 340 * t) 340 0.5 170 (zgled _) (by norm_num)

/-- 1. Zvok (340 m/s) potuje 0,5 s; pot s je izpeljana iz stalne hitrosti.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#boben
besedilo: »$$s = 340 \cdot 0{,}5 = 170\,\mathrm{m}$$« -/
theorem boben (s : ℝ → ℝ) (hs : ∀ t, HasDerivAt s zvok t) : s 0.5 - s 0 = 340 * 0.5 ∧ (340 : ℝ) * 0.5 = 170 :=
  ⟨enakomerno s _ hs _, by norm_num⟩

example := boben (fun t => zvok * t) (zgled _)

/-- 1. Za vsako hitrost in zamudo t.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#iz-zamude
besedilo: »iz zamude signala in njegove hitrosti izračunaš razdaljo« -/
theorem iz_zamude (s : ℝ → ℝ) (v t : ℝ) (hs : ∀ t, HasDerivAt s v t) : s t - s 0 = v * t := enakomerno s v hs t

example := iz_zamude (fun t => 340 * t) 340 0.5 (zgled _)

/-- 2. Radijski signal: ista zveza s hitrostjo c.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#pot-signala
besedilo: »$$s = c \cdot t$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem pot_signala (x : ℝ → ℝ) (t s : ℝ) (hx : ∀ t, HasDerivAt x c t) (hs : s = x t - x 0) : s = c * t := pot x c t s hx hs

example := pot_signala (fun t => c * t) 0.07 (c * 0.07) (zgled _) (by ring)

/-- 2. Štirje sateliti S, ki niso v isti ravnini (afina baza prostora): največ ena točka ima do vseh dane razdalje.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#stirje-sateliti
besedilo: »Če pozna razdalje do vsaj štirih satelitov hkrati (ti ne smejo vsi ležati v isti ravnini), telefon najde edino točko, ki ustreza vsem« -/
theorem stirje_sateliti (S : AffineBasis (Fin 4) ℝ (EuclideanSpace ℝ (Fin 3))) (r : Fin 4 → ℝ) (p q : EuclideanSpace ℝ (Fin 3))
    (hp : ∀ i, dist (S i) p = r i) (hq : ∀ i, dist (S i) q = r i) : p = q := by
  have a : affineSpan ℝ (Set.range S) ≤ AffineSubspace.perpBisector p q := by
    rw [affineSpan_le]
    rintro _ ⟨i, rfl⟩
    exact AffineSubspace.mem_perpBisector_iff_dist_eq.2 (by rw [hp, hq])
  rw [S.tot] at a
  exact AffineSubspace.left_mem_perpBisector.1 (a (AffineSubspace.mem_top ℝ _ p))

example := stirje_sateliti (Classical.choice (AffineBasis.exists_affineBasis_of_finiteDimensional (by simp))) _ 0 0 (fun _ => rfl) (fun _ => rfl)

/-- Premisli: milijoninka sekunde pri svetlobi in pri zvoku (v milimetrih, 1/3 na desetinko); napaka v razdalji je c-krat napaka časa.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#napaka-ure
besedilo: »Pri hitrosti svetlobe, $300\,000\,000\,\mathrm{m/s}$, za $300\,\mathrm{m}$, kar je dolžina celega festivalskega prostora. Pri zvoku bi bila napaka le približno tretjina milimetra. Ker je signal tako hiter, že drobna napaka v času pomeni veliko napako v razdalji.« -/
theorem napaka_ure : c = 300000000 ∧ c * 0.000001 = 300 ∧ zvok * 0.000001 = 0.34 / 1000 ∧ |(0.34 : ℝ) - 1 / 3| < 0.05 ∧
    ∀ t d : ℝ, c * (t + d) - c * t = c * d := by
  refine ⟨by enote, by enote, by enote, by rw [abs_lt]; norm_num, fun t d => by ring⟩

/-! ## Sončne celice -/

/-- 4. N celic z napetostjo U₁ zaporedno: vsota napetosti.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#celice
besedilo: »celice vežemo **zaporedno**, kot baterije, in napetosti se seštejejo« -/
theorem celice (N : ℕ) (U₁ : ℝ) : ∑ _i : Fin N, U₁ = N * U₁ := by simp

/-- 4. Obrazec: napetost zaporedno vezanih celic; celica i je med točkama i in i + 1, vsaka ima razliko potencialov U₁.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#napetost-panela
besedilo: »$$U = N \cdot U_1$$« -/
theorem napetost_panela (N : ℕ) (V : ℕ → ℝ) (U U₁ : ℝ) (hV : ∀ i < N, V (i + 1) - V i = U₁) (hU : U = V N - V 0) : U = N * U₁ := by
  rw [hU, ← Finset.sum_range_sub, Finset.sum_congr rfl (fun i hi => hV i (Finset.mem_range.1 hi))]
  simp

example := napetost_panela 12 (fun i => 0.5 * i) 6 0.5 (fun i _ => by push_cast; ring) (by norm_num)

/-- 4. Dvanajst celic po 0,5 V.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#dvanajst-celic
besedilo: »$$U = 12 \cdot 0{,}5 = 6\,\mathrm{V}$$« -/
theorem dvanajst_celic : ∑ _i : Fin 12, (0.5 : ℝ) = 12 * 0.5 ∧ (12 : ℝ) * 0.5 = 6 := by norm_num

/-- 4. Moč panela, izpeljana iz dela na enoto elektrine.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#moc-panela
besedilo: »Moč panela izračunaš kot pri vsakem viru: $P = U \cdot I$.« -/
theorem moc_panela (U I P : ℝ) (p : Vir U I P) : P = U * I := (vir_iff _ _ _).1 p

example := moc_panela 6 0.5 3 ((vir_iff _ _ _).2 (by norm_num))

/-! ## Rešeni primeri -/

/-- Primer 1: panel, 6 V in 0,5 A.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#zvocnik-moc
besedilo: »Enoti sta brez predpon (V in A), zato kar vstavimo: $P = 6\,\mathrm{V} \cdot 0{,}5\,\mathrm{A} = 3\,\mathrm{W}$.« -/
theorem zvocnik_moc (P : ℝ) (p : Vir 6 0.5 P) : P = 6 * 0.5 ∧ (6 : ℝ) * 0.5 = 3 := ⟨(vir_iff _ _ _).1 p, by norm_num⟩

example := zvocnik_moc 3 ((vir_iff _ _ _).2 (by norm_num))

/-- Primer 1, odgovor.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#zvocnik-odgovor
besedilo: »Odgovor: panel ima moč $3\,\mathrm{W}$, kar je več kot $2{,}5\,\mathrm{W}$, zato na soncu zadošča za zvočnik.« -/
theorem zvocnik_odgovor (P : ℝ) (p : Vir 6 0.5 P) : P = 3 ∧ 2.5 < P := by
  have := zvocnik_moc P p
  constructor <;> linarith [this.1, this.2]

example := zvocnik_odgovor 3 ((vir_iff _ _ _).2 (by norm_num))

/-- Primer 2: signal potuje 0,07 s s hitrostjo svetlobe.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#satelit
besedilo: »Hitrost je v $\mathrm{km/s}$, čas v $\mathrm{s}$, zato bo razdalja v $\mathrm{km}$: $s = 300\,000\,\mathrm{km/s} \cdot 0{,}07\,\mathrm{s} = 21\,000\,\mathrm{km}$.« -/
theorem satelit (s : ℝ → ℝ) (hs : ∀ t, HasDerivAt s c t) : s 0.07 - s 0 = 300000 * km * 0.07 ∧ 300000 * km * 0.07 = 21000 * km :=
  ⟨enakomerno s _ hs _, by enote⟩

example := satelit (fun t => c * t) (zgled _)

/-- Primer 2: Zemlja s središčem O in polmerom R, telefon T na površju, satelit S na višini H: razdalja je vsaj H, enaka H pa le, če je
telefon na zveznici OS, torej satelit naravnost nad njim.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#satelit-smiselno
besedilo: »sateliti so približno $20\,000\,\mathrm{km}$ visoko, ta ni naravnost nad telefonom, ampak malo postrani, zato je nekoliko dlje.« -/
theorem satelit_smiselno (O T S : EuclideanSpace ℝ (Fin 3)) (R : ℝ) (hT : dist O T = R) (hS : dist O S = R + 20000 * km) :
    20000 * km ≤ dist T S ∧ (dist T S = 20000 * km ↔ Wbtw ℝ O T S) ∧ 20000 * km < 21000 * km := by
  have := dist_triangle O T S
  refine ⟨by linarith, ?_, by enote⟩
  rw [← dist_add_dist_eq_iff, hT, hS]
  constructor <;> intro h <;> linarith

example := satelit_smiselno 0 (EuclideanSpace.single 0 (6400 * km)) (EuclideanSpace.single 0 (26400 * km)) (6400 * km)
  (by simp [km]) (by simp [km]; norm_num)

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#satelit-odgovor
besedilo: »Odgovor: satelit je približno $21\,000\,\mathrm{km}$ daleč.« -/
theorem satelit_odgovor (s : ℝ → ℝ) (hs : ∀ t, HasDerivAt s c t) : s 0.07 - s 0 = 21000 * km :=
  (satelit s hs).1.trans (satelit s hs).2

example := satelit_odgovor (fun t => c * t) (zgled _)

/-- Primer 3: n panelov po P₁ > 0 da skupaj moč P natanko tedaj, ko je n = P/P₁; delo stalne moči P v času t (P = A/t, t > 0) je P·t.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#koncert-obrazca
besedilo: »$n = \dfrac{P}{P_1}$, nato $A = P \cdot t$« -/
theorem koncert_obrazca (P P₁ A t : ℝ) (n : ℕ) (h₁ : 0 < P₁) (ht : 0 < t) (hA : P = A / t) :
    (∑ _i : Fin n, P₁ = P ↔ (n : ℝ) = P / P₁) ∧ A = P * t := by
  refine ⟨?_, by rw [hA]; field_simp⟩
  rw [celice, eq_div_iff h₁.ne']

example := koncert_obrazca 2400 300 9600 4 8 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: ista enota.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#koncert-enota
besedilo: »Moči morata biti v isti enoti: $2{,}4\,\mathrm{kW} = 2400\,\mathrm{W}$.« -/
theorem koncert_enota : 2.4 * kW = 2400 := by enote

/-- Primer 3: število panelov, natanko eno.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#koncert-paneli
besedilo: »Vsak panel prispeva $300\,\mathrm{W}$, zato delimo: $n = \dfrac{2400\,\mathrm{W}}{300\,\mathrm{W}} = 8$.« -/
theorem koncert_paneli (n : ℕ) : (∑ _i : Fin n, (300 : ℝ) = 2.4 * kW ↔ (n : ℝ) = 2400 / 300) ∧ (2400 : ℝ) / 300 = 8 := by
  refine ⟨?_, by norm_num⟩
  rw [celice, koncert_enota, eq_div_iff (by norm_num)]

/-- Primer 3: delo v 4 urah.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#koncert-delo
besedilo: »Delo računamo v $\mathrm{kWh}$, ker sta dana $\mathrm{kW}$ in ure: $A = 2{,}4\,\mathrm{kW} \cdot 4\,\mathrm{h} = 9{,}6\,\mathrm{kWh}$.« -/
theorem koncert_delo : 2.4 * kW * (4 * h) = 9.6 * kWh := by enote

/-- Primer 3, odgovor: 8 je natanko tisto število panelov, ki da 2,4 kW; delo je 9,6 kWh.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#koncert-odgovor
besedilo: »Odgovor: potrebujejo $8$ panelov, ozvočenje pa porabi $9{,}6\,\mathrm{kWh}$ električnega dela.« -/
theorem koncert_odgovor (n : ℕ) (A : ℝ) (hA : 2.4 * kW = A / (4 * h)) : (∑ _i : Fin n, (300 : ℝ) = 2.4 * kW ↔ n = 8) ∧ A = 9.6 * kWh := by
  constructor
  · rw [(koncert_paneli n).1, (koncert_paneli n).2]; norm_cast
  · rw [eq_div_iff (by enote)] at hA; rw [← hA, koncert_delo]

example := koncert_odgovor 8 (9.6 * kWh) (by enote)

/-- Primer 4: elektrarna v kilovatih.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#elektrarna-kw
besedilo: »Obe moči zapišemo v $\mathrm{kW}$: $700\,\mathrm{MW} = 700\,000\,\mathrm{kW}$.« -/
theorem elektrarna_kw : 700 * MW = 700000 * kW := by enote

/-- Primer 4: delo elektrarne v eni uri.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#elektrarna-delo
besedilo: »Delo elektrarne v eni uri: $A_\mathrm{e} = 700\,000\,\mathrm{kW} \cdot 1\,\mathrm{h} = 700\,000\,\mathrm{kWh}$.« -/
theorem elektrarna_delo : 700 * MW * (1 * h) = 700000 * kW * (1 * h) ∧ 700000 * kW * (1 * h) = 700000 * kWh := by enote

/-- Primer 4: delo koncerta in število koncertov k, za katere je k·A_k = A_e.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#elektrarna-koncerti
besedilo: »$A_\mathrm{k} = 2\,\mathrm{kW} \cdot 5\,\mathrm{h} = 10\,\mathrm{kWh}$. Število koncertov: $k = \dfrac{700\,000\,\mathrm{kWh}}{10\,\mathrm{kWh}} = 70\,000$. Ena ura elektrarne zadošča za $70\,000$ koncertov.« -/
theorem elektrarna_koncerti (k : ℕ) : 2 * kW * (5 * h) = 10 * kWh ∧ 700000 * kWh / (10 * kWh) = 70000 ∧
    (∑ _i : Fin k, 2 * kW * (5 * h) = 700 * MW * (1 * h) ↔ k = 70000) := by
  refine ⟨by enote, by enote, ?_⟩
  rw [celice, show 2 * kW * (5 * h) = 36000000 by enote, show 700 * MW * (1 * h) = 70000 * 36000000 by enote,
    mul_left_inj' (by norm_num)]
  norm_cast

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: za t > 0 in t ≠ 1 je c/t različno od c·t; pravilna razdalja je zmnožek.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#hitrost-zvoka
besedilo: »pri GPS vedno $c = 300\,000\,\mathrm{km/s}$ in pazi, da hitrost pomnožiš s časom, ne deliš.« -/
theorem hitrost_zvoka (s : ℝ → ℝ) (t : ℝ) (hs : ∀ t, HasDerivAt s c t) (ht : 0 < t) (h1 : t ≠ 1) : c = 300000 * km ∧ s t - s 0 = c * t ∧
    s t - s 0 ≠ c / t := by
  have e := enakomerno s c hs t
  refine ⟨rfl, e, fun k => h1 ?_⟩
  rw [e, eq_div_iff ht.ne'] at k
  have hc : c ≠ 0 := by enote
  have : c * (t * t - 1) = 0 := by linarith
  have := (mul_eq_zero.1 this).resolve_left hc
  nlinarith

example := hitrost_zvoka (fun t => c * t) 0.07 (zgled _) (by norm_num) (by norm_num)

/-- Pogosta napaka: N zaporednih celic; več celic (N < M, U₁ > 0) da večjo napetost.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#vec-celic
besedilo: »za večjo napetost celice veži zaporedno, $U = N \cdot U_1$.« -/
theorem vec_celic (N M : ℕ) (U₁ : ℝ) (hU : 0 < U₁) (hN : N < M) : ∑ _i : Fin N, U₁ = N * U₁ ∧ ∑ _i : Fin N, U₁ < ∑ _i : Fin M, U₁ := by
  rw [celice, celice]
  exact ⟨rfl, mul_lt_mul_of_pos_right (by exact_mod_cast hN) hU⟩

example := vec_celic 1 12 0.5 (by norm_num) (by norm_num)

/-- Povzetek: razdalja iz zamude t.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#povzetek-gps
besedilo: »izračuna razdalje $s = c \cdot t$, $c = 300\,000\,\mathrm{km/s}$« -/
theorem povzetek_gps (s : ℝ → ℝ) (t : ℝ) (hs : ∀ t, HasDerivAt s c t) : s t - s 0 = c * t ∧ c = 300000 * km := ⟨enakomerno s c hs t, rfl⟩

example := povzetek_gps (fun t => c * t) 0.07 (zgled _)

/-- Povzetek: napetost in moč N zaporednih celic z napetostjo U₁ pri toku I.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#povzetek-celice
besedilo: »zaporedno vezane: $U = N \cdot U_1$; moč $P = U \cdot I$.« -/
theorem povzetek_celice (N : ℕ) (U₁ U I P : ℝ) (hU : U = ∑ _i : Fin N, U₁) (p : Vir U I P) : U = N * U₁ ∧ P = U * I :=
  ⟨by rw [hU, celice], (vir_iff _ _ _).1 p⟩

example := povzetek_celice 12 0.5 6 0.5 3 (by norm_num) ((vir_iff _ _ _).2 (by norm_num))

/-- Povzetek: enote; P = A/t pri t > 0.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#povzetek-enote
besedilo: »$A = P \cdot t$, pazi na enote ($\mathrm{MW} \to \mathrm{kW}$, $\mathrm{kW}$ in $\mathrm{h}$ dasta $\mathrm{kWh}$).« -/
theorem povzetek_enote (P A t : ℝ) (ht : 0 < t) (hA : P = A / t) : A = P * t ∧ 1 * MW = 1000 * kW ∧ ∀ x y : ℝ, x * kW * (y * h) = x * y * kWh := by
  refine ⟨by rw [hA]; field_simp, by enote, fun x y => by unfold kWh; ring⟩

example := povzetek_enote 2400 9600 4 (by norm_num) (by norm_num)

/-- Bolj natančno: zakon radioaktivnega razpada N′ = −λN (λ > 0); po vsakem času T = ln 2/λ ostane polovica, po k časih N/2ᵏ.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#razpolovni-cas
besedilo: »Število nerazpadlih jeder se v vsakem **razpolovnem času** zmanjša na polovico.« -/
theorem razpolovni_cas (N : ℝ → ℝ) (l : ℝ) (hl : 0 < l) (hN : ∀ t, HasDerivAt N (-l * N t) t) :
    ∀ t, N (t + Real.log 2 / l) = N t / 2 ∧ ∀ k : ℕ, N (t + k * (Real.log 2 / l)) = N t / 2 ^ k := by
  have hd : ∀ t, HasDerivAt (fun t => N t * Real.exp (l * t)) 0 t := fun t => by
    have a := (zgled l t).exp
    refine ((hN t).mul a).congr_deriv ?_
    ring
  have hc := is_const_of_deriv_eq_zero (fun t => (hd t).differentiableAt) (fun t => (hd t).deriv)
  have h1 : ∀ t, N (t + Real.log 2 / l) = N t / 2 := fun t => by
    have e := hc (t + Real.log 2 / l) t
    rw [mul_add, mul_div_cancel₀ _ hl.ne', Real.exp_add, Real.exp_log (by norm_num)] at e
    have p := Real.exp_pos (l * t)
    have : Real.exp (l * t) * (N (t + Real.log 2 / l) * 2 - N t) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left p.ne']
  refine fun t => ⟨h1 t, fun k => ?_⟩
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show t + ((k + 1 : ℕ) : ℝ) * (Real.log 2 / l) = t + k * (Real.log 2 / l) + Real.log 2 / l by push_cast; ring, h1, ih, pow_succ]
    ring

example := razpolovni_cas (fun t => Real.exp (-1 * t)) 1 (by norm_num) (fun t => by
  have := (zgled (-1) t).exp; rwa [mul_comm] at this)

/-! ## Preveri se -/

/-- Kviz: s hitrostjo zvoka dobimo 27,2 m, kar ni prava razdalja.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#kviz-zvok
besedilo: »To je razdalja pri hitrosti zvoka ($340\,\mathrm{m/s}$). Radijski signal potuje s hitrostjo svetlobe.« -/
theorem kviz_zvok : zvok * 0.08 = 27.2 ∧ c * 0.08 ≠ 27.2 := by enote

/-- Kviz: hitrost, deljena s časom, da v km številko 3 750 000, pravilni zmnožek pa ne.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#kviz-deljenje
besedilo: »Tako dobiš, če hitrost deliš s časom. Razdalja je produkt: $s = c \cdot t$.« -/
theorem kviz_deljenje (s : ℝ → ℝ) (hs : ∀ t, HasDerivAt s c t) : (300000 : ℝ) / 0.08 = 3750000 ∧ (∀ t, s t - s 0 = c * t) ∧
    s 0.08 - s 0 ≠ 3750000 * km := by
  refine ⟨by norm_num, enakomerno s c hs, ?_⟩
  rw [enakomerno s c hs]; enote

example := kviz_deljenje (fun t => c * t) (zgled _)

/-- Kviz: signal potuje 0,08 s.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#kviz-satelit
besedilo: »$s = c \cdot t = 300\,000\,\mathrm{km/s} \cdot 0{,}08\,\mathrm{s} = 24\,000\,\mathrm{km}$.« -/
theorem kviz_satelit (s : ℝ → ℝ) (hs : ∀ t, HasDerivAt s c t) : s 0.08 - s 0 = c * 0.08 ∧ c * 0.08 = 300000 * km * 0.08 ∧
    300000 * km * 0.08 = 24000 * km := ⟨enakomerno s c hs _, rfl, by enote⟩

example := kviz_satelit (fun t => c * t) (zgled _)

/-- Kviz: 9 · 0,5 = 4,5 ni število celic; število dobimo z deljenjem.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#kviz-mnozenje
besedilo: »To je $9 \cdot 0{,}5$. Število celic dobiš z deljenjem: koliko polovic volta gre v $9\,\mathrm{V}$.« -/
theorem kviz_mnozenje : (9 : ℝ) * 0.5 = 4.5 ∧ (4.5 : ℝ) * 0.5 ≠ 9 ∧ ∀ N : ℝ, N * 0.5 = 9 ↔ N = 9 / 0.5 := by
  refine ⟨by norm_num, by norm_num, fun N => ?_⟩
  rw [eq_div_iff (by norm_num)]

/-- Kviz: N zaporednih celic po 0,5 V da 9 V natanko pri N = 18.
trditev: FIZ-OS-9/fizika-v-sodobnih-napravah#kviz-celice
besedilo: »Napetosti zaporedno vezanih celic se seštejejo: $N = \dfrac{9\,\mathrm{V}}{0{,}5\,\mathrm{V}} = 18$.« -/
theorem kviz_celice (N : ℕ) : (∑ _i : Fin N, (0.5 : ℝ) = 9 ↔ N = 18) ∧ (∑ _i : Fin N, (0.5 : ℝ) = 9 ↔ (N : ℝ) = 9 / 0.5) ∧ (9 : ℝ) / 0.5 = 18 := by
  have a : (N : ℝ) * 0.5 = 9 ↔ (N : ℝ) = 9 / 0.5 := by rw [eq_div_iff (by norm_num)]
  have b : (9 : ℝ) / 0.5 = 18 := by norm_num
  rw [celice, a]
  refine ⟨?_, Iff.rfl, b⟩
  rw [b]; norm_cast

end Evklid.Lekcije.FIZ_OS_9.FizikaVSodobnihNapravah
