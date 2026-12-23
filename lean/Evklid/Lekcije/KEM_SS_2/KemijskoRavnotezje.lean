/-
vir: content/lessons/KEM-SS-2/kemijsko-ravnotezje.md
sha256: 5ca30c16c52401554f7de3b0e1a3719801d99cda2811b883596f6f95c09393bb
Model: koncentracije, tlaki, množine so realna števila v enotah lekcije (mol/L, kPa, L, K, g/mol); enote so izpuščene.
Snov v reakciji je trojica (koeficient, faza, koncentracija); `kvoc` je zmnožek potenc produktov, deljen z zmnožkom potenc
reaktantov, samo za pline in raztopljene snovi (zapis konstante ravnotežja oziroma kvocienta Q). Hitrosti sta po zakonu o
učinku mas k₁·(zmnožek reaktantov) in k₂·(zmnožek produktov); »reakcija teče v desno« pomeni, da je hitrost v desno večja.
Enačbe reakcij: snov je seznam (element, število atomov), urejenost je enakost števila atomov vsakega elementa (in naboja).
Zaokrožene vrednosti (≈ in »približno«) so dokazane z mejami, ki ustrezajo zapisanim mestom.
Lean: x/0 = 0, zato imajo izreki s količniki pogoje > 0.
Ni v Leanu: da je K pri dani temperaturi stalna in da reakcije v resnici potečejo (izkustvo; v dokazih je predpostavka);
dinamičnost ravnotežja na ravni molekul; Le Chatelierjevo načelo kot splošni zakon (dokazani so primeri: dodan reaktant,
stiskanje plinov), vpliv temperature na K in katalizator; ravnotežni tlaki CO₂ pri 800 in 900 °C (merjeni podatki), odprta
apnenica; morje, kapniki, hemoglobin; časovni potek na grafih; naloge (vprašanja) in razdelek s simboli; »brez enote«.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.KEM_SS_2.KemijskoRavnotezje

/-! ## Model -/

/-- Faza snovi: trdna, tekoča, plin, raztopljena. -/
inductive Faza | s | l | g | aq
  deriving DecidableEq

/-- V izrazu za K nastopajo le plini in raztopljene snovi. -/
def Faza.vK : Faza → Bool
  | .s => false
  | .l => false
  | .g => true
  | .aq => true

/-- Zmnožek potenc koncentracij (koeficient je eksponent), samo plini in raztopljene snovi. -/
noncomputable def zmn (l : List (ℕ × Faza × ℝ)) : ℝ :=
  ((l.filter fun p => p.2.1.vK).map fun p => p.2.2 ^ p.1).prod

/-- Izraz za K (pri ravnotežnih koncentracijah) oziroma Q (pri trenutnih): produkti / reaktanti. -/
noncomputable def kvoc (reaktanti produkti : List (ℕ × Faza × ℝ)) : ℝ := zmn produkti / zmn reaktanti

/-- Snovi so v isti fazi (homogeno ravnotežje). -/
def Homogeno (l : List (ℕ × Faza × ℝ)) : Prop := ∀ p ∈ l, ∀ q ∈ l, p.2.1 = q.2.1

/-- Elementi iz lekcije. -/
inductive El | H | C | N | O | I | Ca
  deriving DecidableEq

/-- Število atomov elementa e na eni strani enačbe: seznam (koeficient, formula). -/
def atomi (stran : List (ℕ × List (El × ℕ))) (e : El) : ℕ :=
  (stran.map fun p => p.1 * ((p.2.filter fun q => q.1 = e).map Prod.snd).sum).sum

/-! ## Enačbe reakcij: ohranitev atomov -/

/-- H₂ + I₂ ⇌ 2 HI: na obeh straneh je enako atomov vsakega elementa.
trditev: KEM-SS-2/kemijsko-ravnotezje#enacba-hi
besedilo: »$$\mathrm{H_2} + \mathrm{I_2} \rightleftharpoons 2\,\mathrm{HI}$$« -/
theorem enacba_hi : ∀ e, atomi [(1, [(.H, 2)]), (1, [(.I, 2)])] e = atomi [(2, [(.H, 1), (.I, 1)])] e := by
  intro e; cases e <;> decide

/-- CaCO₃ ⇌ CaO + CO₂: na obeh straneh je enako atomov vsakega elementa.
trditev: KEM-SS-2/kemijsko-ravnotezje#enacba-apno
besedilo: »$$\mathrm{CaCO_3} \rightleftharpoons \mathrm{CaO} + \mathrm{CO_2}$$« -/
theorem enacba_apno : ∀ e, atomi [(1, [(.Ca, 1), (.C, 1), (.O, 3)])] e =
    atomi [(1, [(.Ca, 1), (.O, 1)]), (1, [(.C, 1), (.O, 2)])] e := by
  intro e; cases e <;> decide

/-- CaCO₃ + CO₂ + H₂O ⇌ Ca²⁺ + 2 HCO₃⁻: ohranijo se atomi in naboj (levo 0, desno 2 − 2·1).
trditev: KEM-SS-2/kemijsko-ravnotezje#enacba-kras
besedilo: »$$\rightleftharpoons \mathrm{Ca^{2+}} + 2\,\mathrm{HCO_3^-}$$« -/
theorem enacba_kras : (∀ e, atomi [(1, [(.Ca, 1), (.C, 1), (.O, 3)]), (1, [(.C, 1), (.O, 2)]), (1, [(.H, 2), (.O, 1)])] e =
    atomi [(1, [(.Ca, 1)]), (2, [(.H, 1), (.C, 1), (.O, 3)])] e) ∧ (0 : ℤ) = 1 * 2 + 2 * (-1) := by
  refine ⟨?_, by norm_num⟩
  intro e; cases e <;> decide

/-- Porabljeni H₂ (x), I₂ (y) in nastali HI (z) z ohranitvijo atomov H in I: pri x = 0,40 nastane 0,80 HI.
trditev: KEM-SS-2/kemijsko-ravnotezje#preizkus-hi
besedilo: »0{,}80\,\mathrm{mol/L}$, ker iz ene molekule $\mathrm{H_2}$ nastaneta dve molekuli HI.« -/
theorem preizkus_hi (x y z : ℝ) (hH : 2 * x = z) (hI : 2 * y = z) (hx : x = 0.40) : z = 0.80 ∧ z = 2 * x ∧ y = x := by
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := preizkus_hi 0.4 0.4 0.8 (by norm_num) (by norm_num) (by norm_num)

/-! ## Prvi poskus: tabela -/

/-- Tabela, 10 min: razmerje HI²/(H₂·I₂) = 0,64/0,36 ≈ 1,8; 0,40 porabljenega H₂ da 0,80 HI.
trditev: KEM-SS-2/kemijsko-ravnotezje#tabela-10
besedilo: »$10$ | $0{,}60$ | $0{,}80$ | $1{,}8$« -/
theorem tabela_10 : |kvoc [(1, .g, 0.60), (1, .g, 0.60)] [(2, .g, 0.80)] - 1.8| < 0.05 ∧ (0.80 : ℝ) = 2 * (1.00 - 0.60) := by
  constructor
  · norm_num [kvoc, zmn, Faza.vK, abs_lt]
  · norm_num

/-- Tabela, 20 min: 1,20²/(0,40·0,40) = 9.
trditev: KEM-SS-2/kemijsko-ravnotezje#tabela-20
besedilo: »$20$ | $0{,}40$ | $1{,}20$ | $9$« -/
theorem tabela_20 : kvoc [(1, .g, 0.40), (1, .g, 0.40)] [(2, .g, 1.20)] = 9 ∧ (1.20 : ℝ) = 2 * (1.00 - 0.40) := by
  norm_num [kvoc, zmn, Faza.vK]

/-- Tabela, 40 min: 1,50²/(0,25·0,25) = 36.
trditev: KEM-SS-2/kemijsko-ravnotezje#tabela-40
besedilo: »$40$ | $0{,}25$ | $1{,}50$ | $36$« -/
theorem tabela_40 : kvoc [(1, .g, 0.25), (1, .g, 0.25)] [(2, .g, 1.50)] = 36 ∧ (1.50 : ℝ) = 2 * (1.00 - 0.25) := by
  norm_num [kvoc, zmn, Faza.vK]

/-- Tabela, 120 min: 1,60²/(0,20·0,20) = 64.
trditev: KEM-SS-2/kemijsko-ravnotezje#tabela-120
besedilo: »$120$ | $0{,}20$ | $1{,}60$ | $64$« -/
theorem tabela_120 : kvoc [(1, .g, 0.20), (1, .g, 0.20)] [(2, .g, 1.60)] = 64 ∧ (1.60 : ℝ) = 2 * (1.00 - 0.20) := by
  norm_num [kvoc, zmn, Faza.vK]

/-- Drugi poskus: 1,89²/(0,053·1,053) ≈ 64 (na celo število).
trditev: KEM-SS-2/kemijsko-ravnotezje#drugi-poskus
besedilo: »Spet približno $64$: $\dfrac{1{,}89^2}{0{,}053 \cdot 1{,}053} \approx 64$.« -/
theorem drugi_poskus : |kvoc [(1, .g, 0.053), (1, .g, 1.053)] [(2, .g, 1.89)] - 64| < 0.5 := by
  norm_num [kvoc, zmn, Faza.vK, abs_lt]

/-! ## Konstanta ravnotežja -/

/-- Enakost hitrosti k₁·H₂·I₂ = k₂·HI² je enakovredna temu, da je razmerje enako k₁/k₂.
trditev: KEM-SS-2/kemijsko-ravnotezje#k-iz-hitrosti
besedilo: »$$\frac{c(\mathrm{HI})^2}{c(\mathrm{H_2}) \cdot c(\mathrm{I_2})} = \frac{k_1}{k_2}$$« -/
theorem k_iz_hitrosti (k₁ k₂ H I HI : ℝ) (hk : 0 < k₂) (hH : 0 < H) (hI : 0 < I) :
    k₁ * H * I = k₂ * HI ^ 2 ↔ HI ^ 2 / (H * I) = k₁ / k₂ := by
  rw [div_eq_div_iff (by positivity) (by positivity)]
  constructor <;> intro h <;> linarith

example := k_iz_hitrosti 64 1 0.2 0.2 1.6 (by norm_num) (by norm_num) (by norm_num)

/-- Splošna oblika: v enem koraku je hitrost v desno k₁·Aᵃ·Bᵇ, obratna k₂·Cˣ·Dʸ; ko sta enaki, je
k₁/k₂ = Cˣ·Dʸ/(Aᵃ·Bᵇ).
trditev: KEM-SS-2/kemijsko-ravnotezje#k-splosno
besedilo: »$$K = \frac{[\mathrm{C}]^x \cdot [\mathrm{D}]^y}{[\mathrm{A}]^a \cdot [\mathrm{B}]^b}$$« -/
theorem k_splosno (a b x y : ℕ) (A B C D k₁ k₂ K : ℝ) (hA : 0 < A) (hB : 0 < B) (hk : 0 < k₂) (hK : K = k₁ / k₂)
    (h : k₁ * (A ^ a * B ^ b) = k₂ * (C ^ x * D ^ y)) :
    K = C ^ x * D ^ y / (A ^ a * B ^ b) ∧ K = kvoc [(a, .g, A), (b, .g, B)] [(x, .g, C), (y, .g, D)] := by
  have h1 : K = C ^ x * D ^ y / (A ^ a * B ^ b) := by
    rw [hK, div_eq_div_iff (by positivity) (by positivity)]; linarith
  exact ⟨h1, by rw [h1]; simp [kvoc, zmn, Faza.vK]⟩

example := k_splosno 1 1 2 0 0.2 0.2 1.6 1 64 1 64 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Obrnjena enačba ima obratno vrednost konstante; pri HI s K = 64 je 1/64.
trditev: KEM-SS-2/kemijsko-ravnotezje#obrnjena
besedilo: »se obrne tudi ulomek: konstanta je $\dfrac{1}{64}$.« -/
theorem obrnjena : (∀ r p : List (ℕ × Faza × ℝ), kvoc p r = 1 / kvoc r p) ∧
    kvoc [(2, .g, 1.60)] [(1, .g, 0.20), (1, .g, 0.20)] = 1 / 64 := by
  constructor
  · intro r p; simp [kvoc]
  · norm_num [kvoc, zmn, Faza.vK]

/-- Izraz za K sinteze amoniaka po splošnem pravilu.
trditev: KEM-SS-2/kemijsko-ravnotezje#k-amoniak
besedilo: »$K = \dfrac{[\mathrm{NH_3}]^2}{[\mathrm{N_2}] \cdot [\mathrm{H_2}]^3}$.)« -/
theorem k_amoniak (N H A : ℝ) : kvoc [(1, .g, N), (3, .g, H)] [(2, .g, A)] = A ^ 2 / (N * H ^ 3) := by
  simp [kvoc, zmn, Faza.vK]

/-! ## Velikost K -/

/-- A ⇌ B s K = B/A: delež A je 1/(1+K), delež B je K/(1+K). -/
noncomputable def delez (x y : ℝ) : ℝ := x / (x + y)

/-- Splošna deleža pri K = B/A.
pomozno -/
theorem deleza (A B K : ℝ) (hA : 0 < A) (hB : 0 < B) (hK : K = B / A) :
    delez A B = 1 / (1 + K) ∧ delez B A = K / (1 + K) := by
  subst hK
  constructor <;> (unfold delez; field_simp)
  ring

/-- Pri K = 10 je produkta desetkrat več, deleža sta na dve mesti 0,09 in 0,91.
trditev: KEM-SS-2/kemijsko-ravnotezje#k-deset
besedilo: »Pri $K = 10$ je produkta desetkrat več kot reaktanta: deleža sta $0{,}09$ in $0{,}91$.« -/
theorem k_deset (A B : ℝ) (hA : 0 < A) (hB : 0 < B) (hK : B / A = 10) :
    B = 10 * A ∧ |delez A B - 0.09| < 0.005 ∧ |delez B A - 0.91| < 0.005 := by
  obtain ⟨h1, h2⟩ := deleza A B 10 hA hB hK.symm
  refine ⟨by rwa [div_eq_iff hA.ne'] at hK, ?_, ?_⟩
  · rw [h1]; norm_num [abs_lt]
  · rw [h2]; norm_num [abs_lt]

example := k_deset 1 10 (by norm_num) (by norm_num) (by norm_num)

/-- Delež HI v prvem poskusu: 1,60 od skupno 2,00 je 0,80 (pri K = 64).
trditev: KEM-SS-2/kemijsko-ravnotezje#delez-hi
besedilo: »pri HI s $K = 64$ je v prvem poskusu delež HI $0{,}80$ ($1{,}60$ od skupno $2{,}00\,\mathrm{mol/L}$)« -/
theorem delez_hi : kvoc [(1, .g, 0.20), (1, .g, 0.20)] [(2, .g, 1.60)] = 64 ∧
    (0.20 + 0.20 + 1.60 : ℝ) = 2.00 ∧ (1.60 / (0.20 + 0.20 + 1.60) : ℝ) = 0.80 := by
  norm_num [kvoc, zmn, Faza.vK]

/-- A ⇌ B: pri K ≥ 10⁵ je produktov več kot 99,99 %, pri K ≤ 10⁻⁵ je reaktantov več kot 99,99 %.
trditev: KEM-SS-2/kemijsko-ravnotezje#velik-majhen
besedilo: »Velik $K$ (na primer $10^5$) torej pomeni, da so v ravnotežju skoraj sami produkti; majhen $K$ (na primer $10^{-5}$), da so skoraj sami reaktanti.« -/
theorem velik_majhen (A B K : ℝ) (hA : 0 < A) (hB : 0 < B) (hK : K = B / A) :
    ((10 : ℝ) ^ 5 ≤ K → 0.9999 < delez B A) ∧ (K ≤ 1 / (10 : ℝ) ^ 5 → 0.9999 < delez A B) := by
  obtain ⟨h1, h2⟩ := deleza A B K hA hB hK
  have hp : 0 < K := by rw [hK]; positivity
  constructor <;> intro h
  · rw [h2, lt_div_iff₀ (by positivity)]; norm_num at h; linarith
  · rw [h1, lt_div_iff₀ (by positivity)]; norm_num at h; linarith

example := (velik_majhen 1 100000 100000 (by norm_num) (by norm_num) (by norm_num)).1 (by norm_num)
example := (velik_majhen 100000 1 (1 / 100000) (by norm_num) (by norm_num) (by norm_num)).2 (by norm_num)

/-- A ⇌ B: K = 1 natanko tedaj, ko je obojega enako.
trditev: KEM-SS-2/kemijsko-ravnotezje#k-ena
besedilo: »Pri reakciji $\mathrm{A} \rightleftharpoons \mathrm{B}$ je pri $K = 1$ obojega enako.« -/
theorem k_ena (A B : ℝ) (hA : 0 < A) : kvoc [(1, .g, A)] [(1, .g, B)] = 1 ↔ A = B := by
  simp only [kvoc, zmn, Faza.vK, List.filter, List.map, List.prod_cons, List.prod_nil, pow_one, mul_one]
  rw [div_eq_one_iff_eq hA.ne', eq_comm]

example := k_ena 0.5 0.5 (by norm_num)

/-! ## Motnja ravnotežja -/

/-- Q in K = k₁/k₂ določata smer: R in P sta zmnožka (potenc) koncentracij reaktantov in produktov, Q = P/R.
trditev: KEM-SS-2/kemijsko-ravnotezje#smer
besedilo: »Primerjava $Q$ s $K$ pove smer: pri $Q < K$ reakcija teče v desno, pri $Q > K$ v levo, pri $Q = K$ je sistem v ravnotežju.« -/
theorem smer (k₁ k₂ R P : ℝ) (hk : 0 < k₂) (hR : 0 < R) :
    (P / R < k₁ / k₂ ↔ k₂ * P < k₁ * R) ∧ (k₁ / k₂ < P / R ↔ k₁ * R < k₂ * P) ∧ (P / R = k₁ / k₂ ↔ k₁ * R = k₂ * P) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [div_lt_div_iff₀ hR hk, mul_comm P]
  · rw [div_lt_div_iff₀ hk hR, mul_comm P]
  · rw [div_eq_div_iff hR.ne' hk.ne', mul_comm P, eq_comm]

example := smer 64 1 0.08 2.56 (by norm_num) (by norm_num)

/-- Po dodatku vodika na 0,40 je razmerje 32.
trditev: KEM-SS-2/kemijsko-ravnotezje#motnja-q
besedilo: »$$\frac{1{,}60^2}{0{,}40 \cdot 0{,}20} = 32$$« -/
theorem motnja_q : (1.60 : ℝ) ^ 2 / (0.40 * 0.20) = 32 := by norm_num

/-- Q = 32 < 64 = k₁/k₂, zato je hitrost v desno večja od obratne.
trditev: KEM-SS-2/kemijsko-ravnotezje#motnja-smer
besedilo: »Reakcija v desno je zdaj hitrejša od obratne« -/
theorem motnja_smer (k₁ k₂ : ℝ) (hk : 0 < k₂) (hK : k₁ / k₂ = 64) :
    k₂ * 1.60 ^ 2 < k₁ * (0.40 * 0.20) := by
  rw [div_eq_iff hk.ne'] at hK
  rw [hK]; nlinarith

example := motnja_smer 64 1 (by norm_num) (by norm_num)

/-- Novo ravnotežje po dodatku 0,2 mol/L vodika: porabi se y vodika in joda, nastane 2y HI, razmerje je spet 64.
Edina rešitev da na tri mesta 0,338, 0,138 in 1,725; od dodanega 0,20 se porabi manj kot 0,07.
trditev: KEM-SS-2/kemijsko-ravnotezje#novo-ravnotezje
besedilo: »Koncentracija vodika (polna črta) skoči na $0{,}40$, nato pade na $0{,}338\,\mathrm{mol/L}$; jod (črtkana črta) pade na $0{,}138$, HI naraste na $1{,}725\,\mathrm{mol/L}$. Dodanega vodika se torej porabi le del.« -/
theorem novo_ravnotezje (y : ℝ) (h0 : 0 < y) (h1 : y < 0.20)
    (h : (1.60 + 2 * y) ^ 2 / ((0.40 - y) * (0.20 - y)) = 64) :
    |(0.40 - y) - 0.338| < 0.0005 ∧ |(0.20 - y) - 0.138| < 0.0005 ∧ |(1.60 + 2 * y) - 1.725| < 0.0005 ∧ y < 0.07 := by
  rw [div_eq_iff (by nlinarith)] at h
  have a : 0.0623 < y := by nlinarith
  have b : y < 0.0624 := by nlinarith
  refine ⟨?_, ?_, ?_, by linarith⟩ <;> rw [abs_lt] <;> constructor <;> linarith

/-- Ravnotežni pogoj iz `novo_ravnotezje` je izpolnjen za y = (44,8 − √1392,64)/120 (≈ 0,0624).
pomozno -/
theorem ravn_obstaja : ∃ y : ℝ, 0 < y ∧ y < 0.20 ∧ (1.60 + 2 * y) ^ 2 / ((0.40 - y) * (0.20 - y)) = 64 := by
  have hs := Real.sq_sqrt (show (0 : ℝ) ≤ 1392.64 by norm_num)
  have hl : 37 < Real.sqrt 1392.64 := by rw [Real.lt_sqrt] <;> norm_num
  have hu : Real.sqrt 1392.64 < 38 := by rw [Real.sqrt_lt'] <;> norm_num
  refine ⟨(44.8 - Real.sqrt 1392.64) / 120, by linarith, by linarith, ?_⟩
  rw [div_eq_iff (by apply ne_of_gt; apply mul_pos <;> linarith)]
  nlinarith

/-- Priča za `novo_ravnotezje`.
pomozno -/
theorem novo_ravnotezje_izpolnljivo : ∃ y : ℝ, |(0.40 - y) - 0.338| < 0.0005 := by
  obtain ⟨y, h0, h1, h⟩ := ravn_obstaja
  exact ⟨y, (novo_ravnotezje y h0 h1 h).1⟩

/-- Za vsako dodano količino d > 0: v novem ravnotežju (razmerje 64) je vodika več kot 0,20, jod pa manj kot 0,20.
trditev: KEM-SS-2/kemijsko-ravnotezje#vodik-se-ne-vrne
besedilo: »da se vodik nikoli ne vrne na $0{,}20$« -/
theorem vodik_se_ne_vrne (d y : ℝ) (hd : 0 < d) (h0 : 0 < y) (h1 : y < 0.20)
    (h : (1.60 + 2 * y) ^ 2 = 64 * ((0.20 + d - y) * (0.20 - y))) : 0.20 < 0.20 + d - y := by
  by_contra hc
  have hc' : d ≤ y := by linarith
  nlinarith

/-- Priča za `vodik_se_ne_vrne` pri d = 0,2.
pomozno -/
theorem vodik_se_ne_vrne_izpolnljivo : ∃ y : ℝ, (0.20 : ℝ) < 0.20 + 0.20 - y := by
  obtain ⟨y, h0, h1, h⟩ := ravn_obstaja
  rw [div_eq_iff (by nlinarith)] at h
  exact ⟨y, vodik_se_ne_vrne 0.20 y (by norm_num) h0 h1 (by rw [h]; ring)⟩

/-- Pogoste napake: vodik se ni vrnil na 0,20, ampak na (na dve mesti) 0,34.
trditev: KEM-SS-2/kemijsko-ravnotezje#napaka-iznici
besedilo: »po dodatku vodika se njegova koncentracija ni vrnila na $0{,}20$, ampak le na $0{,}34\,\mathrm{mol/L}$.« -/
theorem napaka_iznici (y : ℝ) (h0 : 0 < y) (h1 : y < 0.20)
    (h : (1.60 + 2 * y) ^ 2 / ((0.40 - y) * (0.20 - y)) = 64) :
    0.40 - y ≠ 0.20 ∧ |(0.40 - y) - 0.34| < 0.005 := by
  have := abs_lt.1 (novo_ravnotezje y h0 h1 h).1
  refine ⟨by intro h2; linarith, ?_⟩
  rw [abs_lt]; constructor <;> linarith

/-- Priča za `napaka_iznici`.
pomozno -/
theorem napaka_iznici_izpolnljivo : ∃ y : ℝ, 0.40 - y ≠ 0.20 := by
  obtain ⟨y, h0, h1, h⟩ := ravn_obstaja
  exact ⟨y, (napaka_iznici y h0 h1 h).1⟩

/-- Odvzemanje HI: razmerje pade pod K.
trditev: KEM-SS-2/kemijsko-ravnotezje#odvzem-hi
besedilo: »Reakcija bi tekla v smer nastajanja HI, ker bi razmerje padlo pod $64$.« -/
theorem odvzem_hi (k₁ k₂ H I HI HI' : ℝ) (hk : 0 < k₂) (hH : 0 < H) (hI : 0 < I) (hK : k₁ / k₂ = 64)
    (hr : HI ^ 2 / (H * I) = 64) (h0 : 0 ≤ HI') (h : HI' < HI) :
    HI' ^ 2 / (H * I) < 64 ∧ k₂ * HI' ^ 2 < k₁ * (H * I) := by
  have h1 : HI' ^ 2 / (H * I) < 64 := by
    rw [← hr]; exact div_lt_div_of_pos_right (pow_lt_pow_left₀ h h0 (by norm_num)) (by positivity)
  refine ⟨h1, ?_⟩
  rw [← hK] at h1
  exact (smer k₁ k₂ (H * I) (HI' ^ 2) hk (by positivity)).1.1 h1

example := odvzem_hi 64 1 0.2 0.2 1.6 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Tlak -/

/-- Stiskanje na 1/s prostornine pomnoži vse koncentracije s s: Q reakcije a A + b B ⇌ x C + y D se pomnoži s s^(x+y)/s^(a+b).
pomozno -/
theorem stiskanje (a b x y : ℕ) (A B C D s : ℝ) :
    kvoc [(a, .g, s * A), (b, .g, s * B)] [(x, .g, s * C), (y, .g, s * D)] =
      s ^ (x + y) / s ^ (a + b) * kvoc [(a, .g, A), (b, .g, B)] [(x, .g, C), (y, .g, D)] := by
  simp only [kvoc, zmn, Faza.vK, List.filter, List.map, List.prod_cons, List.prod_nil, mul_one, mul_pow, pow_add]
  rw [div_mul_div_comm]; congr 1 <;> ring

/-- NO₂/N₂O₄: K = 8; po stiskanju na polovico sta koncentraciji 0,10 in 0,040, razmerje je 4 < 8, reakcija teče v desno.
trditev: KEM-SS-2/kemijsko-ravnotezje#stisk-no2
besedilo: »Koncentraciji se podvojita na $0{,}10$ in $0{,}040\,\mathrm{mol/L}$, razmerje pa je le $\dfrac{0{,}040}{0{,}10^2} = 4$, manj od $8$: reakcija teče v desno, k eni molekuli namesto dveh.« -/
theorem stisk_no2 (n₁ n₂ V k₁ k₂ : ℝ) (hV : 0 < V) (hk : 0 < k₂) (hK : k₁ / k₂ = 8)
    (h1 : n₁ / V = 0.050) (h2 : n₂ / V = 0.020) :
    kvoc [(2, .g, n₁ / V)] [(1, .g, n₂ / V)] = 8 ∧ n₁ / (V / 2) = 0.10 ∧ n₂ / (V / 2) = 0.040 ∧
    kvoc [(2, .g, n₁ / (V / 2))] [(1, .g, n₂ / (V / 2))] = 4 ∧ (4 : ℝ) < 8 ∧
    k₂ * (n₂ / (V / 2)) < k₁ * (n₁ / (V / 2)) ^ 2 := by
  have e1 : n₁ / (V / 2) = 0.10 := by
    have : n₁ / (V / 2) = 2 * (n₁ / V) := by field_simp
    rw [this, h1]; norm_num
  have e2 : n₂ / (V / 2) = 0.040 := by
    have : n₂ / (V / 2) = 2 * (n₂ / V) := by field_simp
    rw [this, h2]; norm_num
  rw [div_eq_iff hk.ne'] at hK
  rw [h1, h2, e1, e2, hK]
  refine ⟨by norm_num [kvoc, zmn, Faza.vK], rfl, rfl, by norm_num [kvoc, zmn, Faza.vK], by norm_num, by nlinarith⟩

example := stisk_no2 0.05 0.02 1 8 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- H₂ + I₂ ⇌ 2 HI: pri vsakem stiskanju ali raztezanju (vse koncentracije krat s) je razmerje enako.
trditev: KEM-SS-2/kemijsko-ravnotezje#stisk-hi
besedilo: »Pri $\mathrm{H_2} + \mathrm{I_2} \rightleftharpoons 2\,\mathrm{HI}$ sta na obeh straneh dve molekuli; razmerje se ob stiskanju ne spremeni« -/
theorem stisk_hi (H I HI s : ℝ) (hs : 0 < s) : 1 + 1 = 2 ∧
    kvoc [(1, .g, s * H), (1, .g, s * I)] [(2, .g, s * HI)] = kvoc [(1, .g, H), (1, .g, I)] [(2, .g, HI)] := by
  have := stiskanje 1 1 2 0 H I HI 1 s
  refine ⟨by norm_num, ?_⟩
  simp only [kvoc, zmn, Faza.vK, List.filter, List.map, List.prod_cons, List.prod_nil, mul_one, pow_zero, pow_one,
    Nat.add_zero, Nat.reduceAdd] at this ⊢
  rw [this, div_self (by positivity), one_mul]

example := stisk_hi 0.2 0.2 1.6 2 (by norm_num)

/-- Amoniak: na levi 1 + 3 = 4 molekule plina, na desni 2; ob stiskanju (s > 1) iz ravnotežja pade Q pod K (v desno).
trditev: KEM-SS-2/kemijsko-ravnotezje#stisk-amoniak
besedilo: »V desno: tam sta dve molekuli plina, na levi štiri.« -/
theorem stisk_amoniak (N H A s : ℝ) (hN : 0 < N) (hH : 0 < H) (hA : 0 < A) (hs : 1 < s) :
    1 + 3 = 4 ∧ 2 < 4 ∧
    kvoc [(1, .g, s * N), (3, .g, s * H)] [(2, .g, s * A)] < kvoc [(1, .g, N), (3, .g, H)] [(2, .g, A)] := by
  refine ⟨by norm_num, by norm_num, ?_⟩
  rw [k_amoniak, k_amoniak]
  have hs0 : 0 < s := by linarith
  have e : (s * A) ^ 2 / (s * N * (s * H) ^ 3) = A ^ 2 / (N * H ^ 3) / s ^ 2 := by field_simp
  rw [e]
  exact div_lt_self (by positivity) (one_lt_pow₀ hs (by norm_num))

example := stisk_amoniak 1 1 1 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz o amoniaku: stiskanje iz ravnotežja z vsemi koncentracijami krat s > 1 da Q < K = k₁/k₂, zato v desno, k amoniaku.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-stisk
besedilo: »Na levi so štiri molekule plina, na desni dve. Stiskanje premakne ravnotežje na stran z manj molekulami, k amoniaku.« -/
theorem kviz_stisk (N H A s k₁ k₂ : ℝ) (hN : 0 < N) (hH : 0 < H) (hA : 0 < A) (hs : 1 < s) (hk : 0 < k₂)
    (hr : k₁ * (N * H ^ 3) = k₂ * A ^ 2) :
    1 + 3 = 4 ∧ k₂ * (s * A) ^ 2 < k₁ * (s * N * (s * H) ^ 3) := by
  refine ⟨by norm_num, ?_⟩
  have h := (stisk_amoniak N H A s hN hH hA hs).2.2
  have hs0 : 0 < s := by linarith
  rw [k_amoniak, k_amoniak, (smer k₁ k₂ (N * H ^ 3) (A ^ 2) hk (by positivity)).2.2.2 hr] at h
  exact (smer k₁ k₂ _ _ hk (by positivity)).1.1 h

example := kviz_stisk 1 1 1 2 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz: v večji posodi (koncentracije krat s, 0 < s < 1) je razmerje večje od K, reakcija teče v levo.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-vecja-posoda
besedilo: »ravnotežje se premakne na stran z več molekulami plina, torej v levo.« -/
theorem kviz_vecja_posoda (N H A s k₁ k₂ : ℝ) (hA : 0 < A) (h0 : 0 < s) (hs : s < 1) (hk : 0 < k₂)
    (hr : k₁ * (N * H ^ 3) = k₂ * A ^ 2) :
    2 < 1 + 3 ∧ k₁ * (s * N * (s * H) ^ 3) < k₂ * (s * A) ^ 2 := by
  refine ⟨by norm_num, ?_⟩
  have e : k₁ * (s * N * (s * H) ^ 3) = s ^ 2 * (s ^ 2 * (k₂ * A ^ 2)) := by rw [← hr]; ring
  have e2 : k₂ * (s * A) ^ 2 = s ^ 2 * (k₂ * A ^ 2) := by ring
  have hs2 : s ^ 2 < 1 := pow_lt_one₀ h0.le hs (by norm_num)
  rw [e, e2]
  exact mul_lt_mul_of_pos_left (mul_lt_of_lt_one_left (by positivity) hs2) (by positivity)

example := kviz_vecja_posoda 1 1 1 (1 / 2) 1 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-! ## Delci in heterogeno ravnotežje -/

/-- 0,20 : 0,20 : 1,60 = 1 : 1 : 8.
trditev: KEM-SS-2/kemijsko-ravnotezje#razmerje-delcev
besedilo: »Koncentracije $0{,}20$; $0{,}20$ in $1{,}60\,\mathrm{mol/L}$ so v razmerju $1 : 1 : 8$« -/
theorem razmerje_delcev : (0.20 / 0.20 : ℝ) = 1 / 1 ∧ (1.60 / 0.20 : ℝ) = 8 / 1 := by norm_num

/-- Koncentracija je N/V (do skupnega faktorja c): prostornina se pokrajša, za 1, 1 in 8 delcev je razmerje 64.
trditev: KEM-SS-2/kemijsko-ravnotezje#delci-k
besedilo: »Ker sta na obeh straneh enačbe po dve molekuli, se prostornina posode v $K$ pokrajša in iz števila delcev dobiš kar $K$: $\dfrac{8^2}{1 \cdot 1} = 64$.« -/
theorem delci_k (N₁ N₂ N₃ c V : ℝ) (hc : 0 < c) (hV : 0 < V) :
    kvoc [(1, .g, c * N₁ / V), (1, .g, c * N₂ / V)] [(2, .g, c * N₃ / V)] = N₃ ^ 2 / (N₁ * N₂) ∧
    (8 : ℝ) ^ 2 / (1 * 1) = 64 := by
  refine ⟨?_, by norm_num⟩
  have h : c ^ 2 / V ^ 2 ≠ 0 := by positivity
  simp only [kvoc, zmn, Faza.vK, List.filter, List.map, List.prod_cons, List.prod_nil, mul_one, pow_one]
  rw [show (c * N₃ / V) ^ 2 = c ^ 2 / V ^ 2 * N₃ ^ 2 by ring, show c * N₁ / V * (c * N₂ / V) = c ^ 2 / V ^ 2 * (N₁ * N₂) by ring,
    mul_div_mul_left _ _ h]

example := delci_k 1 1 8 1 1 (by norm_num) (by norm_num)

/-- Apnenica: iz k₁·[CaCO₃] = k₂·[CaO]·[CO₂] sledi, da je [CO₂] enaka stalnici, ki vključuje stalni koncentraciji trdnih
snovi; izraz po pravilu (brez trdnih snovi) je [CO₂].
trditev: KEM-SS-2/kemijsko-ravnotezje#k-apnenica
besedilo: »Koncentracija trdne snovi (in čiste tekočine) je stalna, ne glede na to, koliko je je, zato je že vključena v $K$. Za apnenico je zato $K = [\mathrm{CO_2}]$.« -/
theorem k_apnenica (k₁ k₂ s₁ s₂ c : ℝ) (hk : 0 < k₂) (h2 : 0 < s₂) (h : k₁ * s₁ = k₂ * (s₂ * c)) :
    c = k₁ / k₂ * (s₁ / s₂) ∧ kvoc [(1, .s, s₁)] [(1, .s, s₂), (1, .g, c)] = c := by
  constructor
  · field_simp; linarith
  · simp [kvoc, zmn, Faza.vK]

example := k_apnenica 2 1 3 4 1.5 (by norm_num) (by norm_num) (by norm_num)

/-- C(s) + CO₂(g) ⇌ 2 CO(g): trdnega ogljika ni v izrazu.
trditev: KEM-SS-2/kemijsko-ravnotezje#k-ogljik
besedilo: »$K = \dfrac{[\mathrm{CO}]^2}{[\mathrm{CO_2}]}$; ogljik je trden, zato ga ni v izrazu.)« -/
theorem k_ogljik (C CO₂ CO : ℝ) : kvoc [(1, .s, C), (1, .g, CO₂)] [(2, .g, CO)] = CO ^ 2 / CO₂ := by
  simp [kvoc, zmn, Faza.vK]

/-- C(s) + H₂O(g) ⇌ CO(g) + H₂(g): heterogeno, K = [CO][H₂]/[H₂O].
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-heterogeno
besedilo: »Trdni ogljik in plini so v različnih fazah, zato je ravnotežje heterogeno. V $K$ pišemo samo pline: $\mathrm{CO}$ in $\mathrm{H_2}$ v števcu, vodno paro v imenovalcu.« -/
theorem kviz_heterogeno (C W CO H : ℝ) : ¬ Homogeno [(1, .s, C), (1, .g, W), (1, .g, CO), (1, .g, H)] ∧
    kvoc [(1, .s, C), (1, .g, W)] [(1, .g, CO), (1, .g, H)] = CO * H / W := by
  constructor
  · intro h
    have := h (1, .s, C) (by simp) (1, .g, W) (by simp)
    simp at this
  · simp [kvoc, zmn, Faza.vK]

/-! ## Primer 1 in 2 -/

/-- Izraz za K reakcije 2 NO₂ ⇌ N₂O₄.
trditev: KEM-SS-2/kemijsko-ravnotezje#p1-formula
besedilo: »$K = \dfrac{[\mathrm{N_2O_4}]}{[\mathrm{NO_2}]^2}$« -/
theorem p1_formula (NO₂ N₂O₄ : ℝ) : kvoc [(2, .g, NO₂)] [(1, .g, N₂O₄)] = N₂O₄ / NO₂ ^ 2 := by
  simp [kvoc, zmn, Faza.vK]

/-- Primer 1, 2. korak.
trditev: KEM-SS-2/kemijsko-ravnotezje#p1-kvadrat
besedilo: »$[\mathrm{NO_2}]^2 = 0{,}050^2 = 0{,}0025$.« -/
theorem p1_kvadrat (NO₂ : ℝ) (h : NO₂ = 0.050) : NO₂ ^ 2 = 0.050 ^ 2 ∧ (0.050 : ℝ) ^ 2 = 0.0025 := by
  subst h; norm_num

example := p1_kvadrat 0.050 rfl

/-- Primer 1, 3. korak: K = 0,020/0,0025 = 8.
trditev: KEM-SS-2/kemijsko-ravnotezje#p1-k
besedilo: »$K = \dfrac{0{,}020}{0{,}0025} = 8$.« -/
theorem p1_k : kvoc [(2, .g, 0.050)] [(1, .g, 0.020)] = 0.020 / 0.0025 ∧ (0.020 / 0.0025 : ℝ) = 8 := by
  norm_num [kvoc, zmn, Faza.vK]

/-- Izraz za K in preoblikovanje na [HI]².
trditev: KEM-SS-2/kemijsko-ravnotezje#p2-formula
besedilo: »$K = \dfrac{[\mathrm{HI}]^2}{[\mathrm{H_2}] \cdot [\mathrm{I_2}]}$, torej $[\mathrm{HI}]^2 = K \cdot [\mathrm{H_2}] \cdot [\mathrm{I_2}]$« -/
theorem p2_formula (H I HI K : ℝ) (hH : 0 < H) (hI : 0 < I) :
    kvoc [(1, .g, H), (1, .g, I)] [(2, .g, HI)] = HI ^ 2 / (H * I) ∧ (K = HI ^ 2 / (H * I) ↔ HI ^ 2 = K * H * I) := by
  constructor
  · simp [kvoc, zmn, Faza.vK]
  · rw [eq_div_iff (by positivity), ← mul_assoc, eq_comm]

example := p2_formula 0.1 0.4 1.6 64 (by norm_num) (by norm_num)

/-- Primer 2, 1. korak.
trditev: KEM-SS-2/kemijsko-ravnotezje#p2-kvadrat
besedilo: »Izrazimo kvadrat neznanke: $[\mathrm{HI}]^2 = 64 \cdot 0{,}10 \cdot 0{,}40 = 2{,}56$.« -/
theorem p2_kvadrat (HI : ℝ) (h : kvoc [(1, .g, 0.10), (1, .g, 0.40)] [(2, .g, HI)] = 64) :
    HI ^ 2 = 64 * 0.10 * 0.40 ∧ (64 * 0.10 * 0.40 : ℝ) = 2.56 := by
  have := p2_formula 0.10 0.40 HI 64 (by norm_num) (by norm_num)
  exact ⟨this.2.1 (by rw [← this.1, h]), by norm_num⟩

example := p2_kvadrat 1.6 (by norm_num [kvoc, zmn, Faza.vK])

/-- Primer 2, 2. korak: √2,56 = 1,6.
trditev: KEM-SS-2/kemijsko-ravnotezje#p2-koren
besedilo: »Korenimo, ker je v izrazu kvadrat: $[\mathrm{HI}] = \sqrt{2{,}56} = 1{,}6$.« -/
theorem p2_koren (HI : ℝ) (h0 : 0 ≤ HI) (h : HI ^ 2 = 2.56) : HI = √2.56 ∧ √(2.56 : ℝ) = 1.6 := by
  have h2 : √(2.56 : ℝ) = 1.6 := by rw [show (2.56 : ℝ) = 1.6 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  exact ⟨by rw [← h, Real.sqrt_sq h0], h2⟩

example := p2_koren 1.6 (by norm_num) (by norm_num)

/-- Primer 2, odgovor: edina nenegativna koncentracija HI pri K = 64, H₂ 0,10 in I₂ 0,40 je 1,6.
trditev: KEM-SS-2/kemijsko-ravnotezje#p2-odgovor
besedilo: »Odgovor: v ravnotežju je $[\mathrm{HI}] = 1{,}6\,\mathrm{mol/L}$.« -/
theorem p2_odgovor (HI : ℝ) (h0 : 0 ≤ HI) : kvoc [(1, .g, 0.10), (1, .g, 0.40)] [(2, .g, HI)] = 64 ↔ HI = 1.6 := by
  constructor
  · intro h
    have := p2_kvadrat HI h
    have h2 := p2_koren HI h0 (this.1.trans this.2)
    exact h2.1.trans h2.2
  · rintro rfl; norm_num [kvoc, zmn, Faza.vK]

example := p2_odgovor 1.6 (by norm_num)

/-! ## Primer 3: apnenica -/

/-- Plinska enačba, rešena na n.
trditev: KEM-SS-2/kemijsko-ravnotezje#plinska
besedilo: »plinska enačba $pV = nRT$ (kot pri plinih v 1. letniku), torej $n = \dfrac{pV}{RT}$.« -/
theorem plinska (p V n R T : ℝ) (hR : 0 < R) (hT : 0 < T) : p * V = n * R * T ↔ n = p * V / (R * T) := by
  rw [eq_div_iff (by positivity), ← mul_assoc, eq_comm]

example := plinska 22 1000 1 8.31 1073 (by norm_num) (by norm_num)

/-- Iz pV = nRT in c = n/V: p = cRT, zato je pri isti T tlak sorazmeren koncentraciji.
trditev: KEM-SS-2/kemijsko-ravnotezje#tlak-koncentracija
besedilo: »Pri stalni temperaturi je tlak plina sorazmeren njegovi koncentraciji ($p = cRT$)« -/
theorem tlak_koncentracija (p V n c R T : ℝ) (hV : 0 < V) (hc : c = n / V) (h : p * V = n * R * T) : p = c * R * T := by
  subst hc; field_simp; linarith

example := tlak_koncentracija 6 1 3 3 2 1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3, 3. korak, 800 °C: n ≈ 2,5 mol; 2,5·100 = 250 g.
trditev: KEM-SS-2/kemijsko-ravnotezje#p3-800
besedilo: »$n = \dfrac{22 \cdot 1000}{8{,}31 \cdot 1073} \approx 2{,}5\,\mathrm{mol}$. Iz enega mola apnenca nastane en mol $\mathrm{CO_2}$, zato razpade $2{,}5 \cdot 100 = 250\,\mathrm{g}$ apnenca.« -/
theorem p3_800 (n nKamen : ℝ) (h : (22 : ℝ) * 1000 = n * 8.31 * 1073) (hC : nKamen = n) :
    n = 22 * 1000 / (8.31 * 1073) ∧ |n - 2.5| < 0.05 ∧ nKamen = n ∧ (2.5 * 100 : ℝ) = 250 := by
  have := (plinska 22 1000 n 8.31 1073 (by norm_num) (by norm_num)).1 h
  refine ⟨this, ?_, hC, by norm_num⟩
  rw [this]; norm_num [abs_lt]

example := p3_800 (22 * 1000 / (8.31 * 1073)) (22 * 1000 / (8.31 * 1073)) (by norm_num) rfl

/-- Primer 3, 3. korak, 900 °C: n ≈ 10,8 mol, masa ≈ 1,1 kg.
trditev: KEM-SS-2/kemijsko-ravnotezje#p3-900
besedilo: »Tudi pri $900\,^\circ\mathrm{C}$ bi enak račun s $105\,\mathrm{kPa}$ in $1173\,\mathrm{K}$ dal le $10{,}8\,\mathrm{mol}$, približno $1{,}1\,\mathrm{kg}$ apnenca.« -/
theorem p3_900 (n : ℝ) (h : (105 : ℝ) * 1000 = n * 8.31 * 1173) :
    |n - 10.8| < 0.05 ∧ |n * 100 / 1000 - 1.1| < 0.05 := by
  have := (plinska 105 1000 n 8.31 1173 (by norm_num) (by norm_num)).1 h
  rw [this]; constructor <;> norm_num [abs_lt]

example := p3_900 (105 * 1000 / (8.31 * 1173)) (by norm_num)

/-! ## Primer 4 -/

/-- Za vsako molekulo N₂O₄ se porabita dve NO₂ (ohranitev dušika: 1·x = 2·y).
trditev: KEM-SS-2/kemijsko-ravnotezje#p4-poraba
besedilo: »Za vsako molekulo $\mathrm{N_2O_4}$ se porabita dve molekuli $\mathrm{NO_2}$, zato se je porabilo $2 \cdot 0{,}050 = 0{,}10\,\mathrm{mol/L}$ $\mathrm{NO_2}$.« -/
theorem p4_poraba (x y : ℝ) (hN : 1 * x = 2 * y) (hy : y = 0.050) :
    x = 2 * 0.050 ∧ (2 * 0.050 : ℝ) = 0.10 := by
  subst hy; constructor <;> linarith

example := p4_poraba 0.1 0.05 (by norm_num) (by norm_num)

/-- Primer 4: ostane 0,20 − 0,10 = 0,10.
trditev: KEM-SS-2/kemijsko-ravnotezje#p4-ostanek
besedilo: »Ostalo ga je $[\mathrm{NO_2}] = 0{,}20 - 0{,}10 = 0{,}10\,\mathrm{mol/L}$.« -/
theorem p4_ostanek (x y c : ℝ) (hN : 1 * x = 2 * y) (hy : y = 0.050) (hc : c = 0.20 - x) :
    c = 0.20 - 0.10 ∧ (0.20 - 0.10 : ℝ) = 0.10 := by
  subst hy hc; constructor <;> linarith

example := p4_ostanek 0.1 0.05 0.1 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: K = 0,050/0,10² = 5 < 8.
trditev: KEM-SS-2/kemijsko-ravnotezje#p4-k
besedilo: »$0{,}10^2 = 0{,}01$ in $K = \dfrac{0{,}050}{0{,}01} = 5$. To je manj kot $8$, torej je produkta manj.« -/
theorem p4_k : (0.10 : ℝ) ^ 2 = 0.01 ∧ kvoc [(2, .g, 0.10)] [(1, .g, 0.050)] = 0.050 / 0.01 ∧ (0.050 / 0.01 : ℝ) = 5 ∧ (5 : ℝ) < 8 ∧
    ∀ c K₁ K₂ : ℝ, 0 < c → K₁ < K₂ → K₁ * c ^ 2 < K₂ * c ^ 2 := by
  refine ⟨by norm_num, by norm_num [kvoc, zmn, Faza.vK], by norm_num, by norm_num, ?_⟩
  intro c K₁ K₂ hc h
  exact mul_lt_mul_of_pos_right h (by positivity)

example := p4_k.2.2.2.2 0.1 5 8 (by norm_num) (by norm_num)

/-! ## Pogoste napake, povzetek, risba hitrosti -/

/-- Koeficient je eksponent: faktor 2·[HI] da drugo vrednost, razen pri [HI] = 0 ali 2.
trditev: KEM-SS-2/kemijsko-ravnotezje#napaka-faktor
besedilo: »Pri $2\,\mathrm{HI}$ ne pišemo $2 \cdot [\mathrm{HI}]$, ampak $[\mathrm{HI}]^2$: koeficient postane eksponent« -/
theorem napaka_faktor (HI : ℝ) : zmn [(2, .g, HI)] = HI ^ 2 ∧ (2 * HI = HI ^ 2 ↔ HI = 0 ∨ HI = 2) := by
  constructor
  · simp [zmn, Faza.vK]
  · constructor
    · intro h
      have : HI * (HI - 2) = 0 := by linarith
      rcases mul_eq_zero.1 this with h | h
      · exact .inl h
      · exact .inr (by linarith)
    · rintro (rfl | rfl) <;> norm_num

/-- V tabeli je na koncu HI osemkrat toliko kot H₂.
trditev: KEM-SS-2/kemijsko-ravnotezje#osemkrat
besedilo: »v tabeli je bilo na koncu osemkrat več HI kot $\mathrm{H_2}$.« -/
theorem osemkrat : (1.60 : ℝ) = 8 * 0.20 := by norm_num

/-- Povzetek: ravnotežje (enaki hitrosti) da K = k₁/k₂ kot izraz s produkti zgoraj, koeficienti v eksponentu; trdna snov E ne nastopa.
trditev: KEM-SS-2/kemijsko-ravnotezje#povzetek-k
besedilo: »Konstanta ravnotežja za $a\mathrm{A} + b\mathrm{B} \rightleftharpoons x\mathrm{C} + y\mathrm{D}$: $K = \dfrac{[\mathrm{C}]^x[\mathrm{D}]^y}{[\mathrm{A}]^a[\mathrm{B}]^b}$; produkti zgoraj, koeficienti so eksponenti, trdnih snovi ne pišemo.« -/
theorem povzetek_k (a b x y e : ℕ) (A B C D E k₁ k₂ : ℝ) (hA : 0 < A) (hB : 0 < B) (hk : 0 < k₂)
    (h : k₁ * (A ^ a * B ^ b) = k₂ * (C ^ x * D ^ y)) :
    k₁ / k₂ = C ^ x * D ^ y / (A ^ a * B ^ b) ∧
    kvoc [(a, .g, A), (b, .g, B), (e, .s, E)] [(x, .g, C), (y, .g, D)] = C ^ x * D ^ y / (A ^ a * B ^ b) := by
  exact ⟨(k_splosno a b x y A B C D k₁ k₂ _ hA hB hk rfl h).1, by simp [kvoc, zmn, Faza.vK]⟩

example := povzetek_k 1 1 2 0 1 0.2 0.2 1.6 1 3 64 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Hitrost v desno k·H₂·I₂ pade na 4 % začetne, ko obe koncentraciji padeta na petino (1,00 → 0,20).
trditev: KEM-SS-2/kemijsko-ravnotezje#hitrost-stiri
besedilo: »v prvem poskusu hitrost v desno pade celo na $4\,\%$ začetne, ker koncentraciji obeh reaktantov padeta na petino.« -/
theorem hitrost_stiri (k : ℝ) : (0.20 : ℝ) = 1.00 / 5 ∧ k * 0.20 * 0.20 = 4 / 100 * (k * 1.00 * 1.00) := by
  exact ⟨by norm_num, by norm_num; ring⟩

/-! ## Preveri se -/

/-- Kviz Q: napaka s faktorjem 2 da 50, ne 25.
trditev: KEM-SS-2/kemijsko-ravnotezje#kq-50
besedilo: »Koeficient $2$ si uporabil kot faktor: $2 \cdot 1{,}0$. Koeficient postane eksponent: $1{,}0^2$.« -/
theorem kq_50 : (2 * 1.0 / (0.10 * 0.40) : ℝ) = 50 ∧ (50 : ℝ) ≠ 1.0 ^ 2 / (0.10 * 0.40) := by norm_num

/-- Kviz Q: seštevanje v imenovalcu da 2, ne 25.
trditev: KEM-SS-2/kemijsko-ravnotezje#kq-2
besedilo: »Koncentraciji v imenovalcu si seštel. Zmnoži ju: $0{,}10 \cdot 0{,}40$.« -/
theorem kq_2 : (1.0 ^ 2 / (0.10 + 0.40) : ℝ) = 2 ∧ (2 : ℝ) ≠ 1.0 ^ 2 / (0.10 * 0.40) := by norm_num

/-- Kviz Q: Q = 25 < 64 = K, zato je hitrost v desno večja.
trditev: KEM-SS-2/kemijsko-ravnotezje#kq
besedilo: »$Q = \dfrac{1{,}0^2}{0{,}10 \cdot 0{,}40} = 25$. To je manj od $K = 64$, zato reakcija teče v desno« -/
theorem kq (k₁ k₂ : ℝ) (hk : 0 < k₂) (hK : k₁ / k₂ = 64) :
    kvoc [(1, .g, 0.10), (1, .g, 0.40)] [(2, .g, 1.0)] = 25 ∧ (25 : ℝ) < 64 ∧ k₂ * 1.0 ^ 2 < k₁ * (0.10 * 0.40) := by
  refine ⟨by norm_num [kvoc, zmn, Faza.vK], by norm_num, ?_⟩
  rw [div_eq_iff hk.ne'] at hK
  rw [hK]; nlinarith

example := kq 64 1 (by norm_num) (by norm_num)

/-- Kviz A ⇌ 2 B: brez kvadrata dobiš 6, ne 9.
trditev: KEM-SS-2/kemijsko-ravnotezje#kab-6
besedilo: »Pozabil si kvadrat: $1{,}5 / 0{,}25$. Koeficient $2$ postane eksponent.« -/
theorem kab_6 : (1.5 / 0.25 : ℝ) = 6 ∧ (6 : ℝ) ≠ 1.5 ^ 2 / 0.25 := by norm_num

/-- Kviz A ⇌ 2 B: s faktorjem 2 dobiš 12, ne 9.
trditev: KEM-SS-2/kemijsko-ravnotezje#kab-12
besedilo: »Koeficient $2$ si uporabil kot faktor: $2 \cdot 1{,}5 / 0{,}25$. Koeficient postane eksponent.« -/
theorem kab_12 : (2 * 1.5 / 0.25 : ℝ) = 12 ∧ (12 : ℝ) ≠ 1.5 ^ 2 / 0.25 := by norm_num

/-- Kviz A ⇌ 2 B: K = 9.
trditev: KEM-SS-2/kemijsko-ravnotezje#kab
besedilo: »V ravnotežju je $[\mathrm{A}] = 0{,}25$ in $[\mathrm{B}] = 1{,}5\,\mathrm{mol/L}$, zato $K = \dfrac{1{,}5^2}{0{,}25} = 9$.« -/
theorem kab : kvoc [(1, .g, 0.25)] [(2, .g, 1.5)] = 1.5 ^ 2 / 0.25 ∧ (1.5 ^ 2 / 0.25 : ℝ) = 9 := by
  norm_num [kvoc, zmn, Faza.vK]

/-- Dodan vodik poveča imenovalec: Q < K in reakcija teče v desno, dokler ni razmerje spet K; porabi se manj, kot smo dodali.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-vrstni
besedilo: »Dodani vodik poveča imenovalec, zato je $Q < K$. Sistem se odzove z reakcijo v desno, dokler razmerje spet ne doseže $K$; dodani vodik se pri tem porabi le delno.« -/
theorem kviz_vrstni (H I HI d y k₁ k₂ : ℝ) (hH : 0 < H) (hI : 0 < I) (hHI : 0 < HI) (hd : 0 < d) (hk : 0 < k₂)
    (hr : HI ^ 2 / (H * I) = k₁ / k₂) (hy : 0 < y) (hyI : y < I)
    (hn : (HI + 2 * y) ^ 2 / ((H + d - y) * (I - y)) = k₁ / k₂) :
    H * I < (H + d) * I ∧ HI ^ 2 / ((H + d) * I) < k₁ / k₂ ∧ k₂ * HI ^ 2 < k₁ * ((H + d) * I) ∧ y < d := by
  have h1 : HI ^ 2 / ((H + d) * I) < k₁ / k₂ := by
    rw [← hr]; exact div_lt_div_of_pos_left (by positivity) (by positivity) (by nlinarith)
  refine ⟨by nlinarith, h1, (smer k₁ k₂ _ _ hk (by positivity)).1.1 h1, ?_⟩
  by_contra hc
  push Not at hc
  have hK : 0 < k₁ / k₂ := by rw [← hr]; positivity
  have hden : 0 < (H + d - y) * (I - y) := by
    rcases lt_trichotomy ((H + d - y) * (I - y)) 0 with h | h | h
    · have : (HI + 2 * y) ^ 2 / ((H + d - y) * (I - y)) < 0 := div_neg_of_pos_of_neg (by positivity) h
      linarith
    · rw [h, div_zero] at hn; linarith
    · exact h
  have hx : 0 < H + d - y := pos_of_mul_pos_left hden (by linarith)
  have : HI ^ 2 / (H * I) < (HI + 2 * y) ^ 2 / ((H + d - y) * (I - y)) := by
    apply div_lt_div₀ (by nlinarith) _ (by positivity) hden
    apply mul_le_mul <;> linarith
  linarith

example := kviz_vrstni 1 2 2 8 1 2 1 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz NO₂: korak 1 je pravilno preoblikovanje.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-korak1
besedilo: »$K = \dfrac{[\mathrm{N_2O_4}]}{[\mathrm{NO_2}]^2}$ pomnožimo z $[\mathrm{NO_2}]^2$.« -/
theorem kviz_korak1 (K N M : ℝ) (hN : 0 < N) : K = M / N ^ 2 ↔ M = K * N ^ 2 := by
  rw [eq_div_iff (by positivity), eq_comm]

example := kviz_korak1 8 0.2 0.32 (by norm_num)

/-- Kviz NO₂: 8·0,40 = 3,2, a prava vrednost (0,20² = 0,04) je drugačna.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-korak3
besedilo: »Množenje $8 \cdot 0{,}40$ je pravilno, a uporablja napačen vmesni rezultat iz koraka 2.« -/
theorem kviz_korak3 : (8 * 0.40 : ℝ) = 3.2 ∧ (0.40 : ℝ) ≠ 0.20 ^ 2 := by norm_num

/-- Kviz NO₂: kvadrat števila med 0 in 1 je manjši od števila; 3,2 je napačno.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-kvadrat
besedilo: »kvadrat števila, manjšega od $1$, je manjši od tega števila.« -/
theorem kviz_kvadrat (x : ℝ) (h0 : 0 < x) (h1 : x < 1) : x ^ 2 < x := by nlinarith

example := kviz_kvadrat 0.2 (by norm_num) (by norm_num)

/-- Kviz NO₂: podvojitev da 0,40, kvadrat 0,04; [N₂O₄] = 0,32 je edina vrednost s K = 8.
trditev: KEM-SS-2/kemijsko-ravnotezje#kviz-no2
besedilo: »Učenec je število podvojil namesto kvadriral. Pravilno je $0{,}20 \cdot 0{,}20 = 0{,}04$ in $[\mathrm{N_2O_4}] = 8 \cdot 0{,}04 = 0{,}32\,\mathrm{mol/L}$.« -/
theorem kviz_no2 (M : ℝ) : (2 * 0.20 : ℝ) = 0.40 ∧ (0.20 * 0.20 : ℝ) = 0.04 ∧ (8 * 0.04 : ℝ) = 0.32 ∧
    (kvoc [(2, .g, 0.20)] [(1, .g, M)] = 8 ↔ M = 0.32) := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_⟩
  rw [p1_formula, div_eq_iff (by norm_num)]; norm_num

/-- Kviz z delci: brez kvadrata dobiš 10, ne 4.
trditev: KEM-SS-2/kemijsko-ravnotezje#kd-10
besedilo: »Pozabil si kvadrat: $0{,}40 / (0{,}20 \cdot 0{,}20)$.« -/
theorem kd_10 : (0.40 / (0.20 * 0.20) : ℝ) = 10 ∧ (10 : ℝ) ≠ 0.40 ^ 2 / (0.20 * 0.20) := by norm_num

/-- Kviz z delci: s faktorjem 2 dobiš 20, ne 4.
trditev: KEM-SS-2/kemijsko-ravnotezje#kd-20
besedilo: »Koeficient $2$ si uporabil kot faktor: $2 \cdot 0{,}40$. Koeficient postane eksponent: $0{,}40^2$.« -/
theorem kd_20 : (2 * 0.40 / (0.20 * 0.20) : ℝ) = 20 ∧ (20 : ℝ) ≠ 0.40 ^ 2 / (0.20 * 0.20) := by norm_num

/-- Kviz z delci: 2, 2 in 4 molekule po 0,10 mol/L; K = 4 > 1.
trditev: KEM-SS-2/kemijsko-ravnotezje#kd
besedilo: »Na sliki sta $2$ molekuli $\mathrm{X_2}$, $2$ molekuli $\mathrm{Y_2}$ in $4$ molekule XY, torej $[\mathrm{X_2}] = [\mathrm{Y_2}] = 0{,}20\,\mathrm{mol/L}$ in $[\mathrm{XY}] = 0{,}40\,\mathrm{mol/L}$. $K = \dfrac{0{,}40^2}{0{,}20 \cdot 0{,}20} = 4$. Produkta je več kot reaktantov, zato je $K > 1$.« -/
theorem kd : (2 * 0.10 : ℝ) = 0.20 ∧ (4 * 0.10 : ℝ) = 0.40 ∧
    kvoc [(1, .g, 2 * 0.10), (1, .g, 2 * 0.10)] [(2, .g, 4 * 0.10)] = 0.40 ^ 2 / (0.20 * 0.20) ∧
    (0.40 ^ 2 / (0.20 * 0.20) : ℝ) = 4 ∧ (0.20 : ℝ) < 0.40 ∧ (1 : ℝ) < 4 := by
  norm_num [kvoc, zmn, Faza.vK]

end Evklid.Lekcije.KEM_SS_2.KemijskoRavnotezje
