/-
vir: content/lessons/MAT-OS-8/obseg-in-ploscina-kroga.md
sha256: 97328f89cb98e0868f25f9dbecc5fc93fd0fc05952f97a36cbe7fdef8fafa5be
Model: π je Mathlibov `Real.pi`. Krog s središčem S in polmerom r je `Metric.closedBall S r` v ravnini
`EuclideanSpace ℝ (Fin 2)`; njegova ploščina je dokazana z Mathlibovo Lebesgueovo mero
(`EuclideanSpace.volume_closedBall_fin_two`). Obseg je dokazan kot dolžina poti ∫₀^{2π} ‖γ'(θ)‖ dθ za pot
γ(θ) = c + r·e^{iθ} v kompleksni ravnini (`circleMap`), katere slika je krožnica s polmerom r. Iz tega sledi,
da je o : d = π za vsak krog (r > 0); premer je razdalja nasprotnih točk krožnice (`premer`). Računi s π ≈ 3,14 so točni
računi z racionalnim številom 3,14 (`obsegS q r` = 2qr in `ploscinaS q r` = qr² s q = 3,14, kot zahteva lekcija; pri
q = π sta to točna obseg in ploščina); zaokroženi rezultati so dokazani kot |točna − približek| < pol enote zadnjega mesta.
Meritve (Razlaga, tabela) so dokazane kot količniki, zaokroženi na tri decimalke. Lean: √ negativnega
števila je 0, zato ima r = √(p/π) pogoja r ≥ 0 in p ≥ 0. Približek 7,7 m iz uvoda je dokazan s pravim π
(3,141592 < π < 3,141593, `Real.pi_gt_d6`, `Real.pi_lt_d6`).
Ni v Leanu: risbe in simulacija; zlaganje izsekov kot premik likov (dokazano je, da gredo osnovnica, višina in ploščina
pravokotnika iz trikotnikov 2n izsekov proti πr, r in πr · r, `meja_izsekov`; ploščina πr² je dokazana z mero, analogija
s trakovi pa kot integral ∫₀ʳ 2πs ds = πr² in kot ploščina trikotnika 2πr · r/2); da je vsak krog povečava drugega (podobnost) kot
geometrijska trditev (dokazano je, da obseg s polmerom kr znaša k-kratnik in da se količnik pri povečavi ne
spremeni); »decimalke se ne ponavljajo« kot trditev o decimalnem zapisu (dokazano je, da π ni ulomek,
`irrational_pi`, kar je isto, a ta enakovrednost ni dokazana); Arhimedov postopek z včrtanim in očrtanim
96-kotnikom (zahtevno, še ni dokazano; dokazane so njegove meje 3 10/71 < π < 3 1/7); zgodovinski podatki
(Arhimed, Lambert 1761); enote (m, cm, m², 1 m² = 10 000 cm² je dokazano kot 100² = 10 000) in »kateri
obrazec« kot nasvet; zgodbe (stadion, tarča, kolo, trener) kot opisi; menjalnica kot analogija; besedilo
napačnih odgovorov v Preveri se (dokazane so napačne vrednosti, ki jih razlaga navaja). Opomba: lekcija
računa s 3,14; s pravim π bi bila zaokrožena rezultata Primera 1 11,31 m in 10,18 m² (ni napaka lekcije,
ker naloga predpiše π ≈ 3,14; dokazano v `primer1_pravi_pi`).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.ObsegInPloscinaKroga

open Real

/-! ## Razlaga: meritev in število π -/

/-- Razlaga, tabela meritev: 23,9 : 7,6 ≈ 3,145; 84,8 : 27 ≈ 3,141; 141,4 : 45 ≈ 3,142 (zaokroženo na tri
decimalke: napaka manj kot 0,0005).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#meritve
besedilo: »| hokejski plošček | $7{,}6\,\text{cm}$ | $23{,}9\,\text{cm}$ | $3{,}145$ |« -/
theorem meritve :
    |(23.9:ℝ) / 7.6 - 3.145| < 0.0005 ∧ |(84.8:ℝ) / 27 - 3.141| < 0.0005 ∧
    |(141.4:ℝ) / 45 - 3.142| < 0.0005 := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num

/-- Model obsega: pot γ(θ) = c + r·e^{iθ}, θ ∈ (0, 2π], preteče krožnico s središčem c in polmerom |r|.
pomozno – model krožnice kot poti za dokaz obsega; lekcija ga ne izreče -/
theorem pot_je_kroznica (c : ℂ) (r : ℝ) :
    circleMap c r '' Set.Ioc 0 (2 * π) = Metric.sphere c |r| := image_circleMap_Ioc c r

/-- Razlaga, obseg: dolžina krožnice s polmerom r ≥ 0 (dolžina poti ∫₀^{2π} ‖γ'(θ)‖ dθ) je o = 2πr.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obseg
besedilo: »Obseg kroga: $o = \pi d = 2\pi r$« -/
theorem obseg (c : ℂ) (r : ℝ) (hr : 0 ≤ r) :
    ∫ θ in (0:ℝ)..2 * π, ‖deriv (circleMap c r) θ‖ = 2 * π * r := by
  simp only [deriv_circleMap, norm_mul, norm_circleMap_zero, Complex.norm_I, mul_one, abs_of_nonneg hr,
    intervalIntegral.integral_const, smul_eq_mul, sub_zero]

/-- Predpostavka trditev `obseg` in `ploscina` se da izpolniti (r = 1,8). -/
example := obseg 0 1.8 (by norm_num)

/-- Obseg kroga: dolžina krožnice s središčem S in polmerom r (dolžina poti ∫₀^{2π} ‖γ′(θ)‖ dθ). -/
noncomputable def dolzinaKroznice (S : ℂ) (r : ℝ) : ℝ := ∫ θ in (0:ℝ)..2 * π, ‖deriv (circleMap S r) θ‖

/-- Ploščina kroga: Lebesgueova mera kroga s središčem S in polmerom r v ravnini. -/
noncomputable def ploscinaKroga (S : EuclideanSpace ℝ (Fin 2)) (r : ℝ) : ℝ :=
  (MeasureTheory.volume (Metric.closedBall S r)).toReal

/-- Račun obsega, ko za π vzamemo približek q (v lekciji q = 3,14): 2qr. -/
noncomputable def obsegS (q r : ℝ) : ℝ := 2 * q * r

/-- Račun ploščine, ko za π vzamemo približek q (v lekciji q = 3,14): qr². -/
noncomputable def ploscinaS (q r : ℝ) : ℝ := q * r ^ 2

/-- Pomožno: nasprotni točki krožnice sta oddaljeni za 2r, nobeni točki kroga pa več; premer je torej 2r.
pomozno – premer kroga kot razdalja točk -/
theorem premer (S : ℂ) {r : ℝ} (hr : 0 ≤ r) (x : ℝ) :
    dist (circleMap S r x) (circleMap S r (x + π)) = 2 * r ∧
      ∀ T ∈ Metric.closedBall S r, ∀ U ∈ Metric.closedBall S r, dist T U ≤ 2 * r := by
  constructor
  · have : circleMap S r x - circleMap S r (x + π) = ((2 * r : ℝ) : ℂ) * Complex.exp (x * Complex.I) := by
      simp only [circleMap]; push_cast; rw [add_mul, Complex.exp_add, Complex.exp_pi_mul_I]; ring
    rw [dist_eq_norm, this, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
      Real.norm_of_nonneg (by positivity)]
  · intro T hT U hU
    rw [Metric.mem_closedBall] at hT hU
    linarith [dist_triangle_right T U S]

/-- Razlaga (obrazec): količnik obsega (dolžine krožnice) in premera (razdalje nasprotnih točk) je pri vsakem krogu z
r > 0 enak π, π pa je 3,14159…: 3,14159 < π < 3,14160.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obrazec-pi
besedilo: »$$\pi = \frac{o}{d} = 3{,}14159\ldots$$« -/
theorem obrazec_pi (S : ℂ) (r x : ℝ) (hr : 0 < r) :
    π = dolzinaKroznice S r / dist (circleMap S r x) (circleMap S r (x + π)) ∧ (3.14159 : ℝ) < π ∧ π < 3.14160 := by
  refine ⟨?_, by linarith [pi_gt_d6], by linarith [pi_lt_d6]⟩
  rw [(premer S hr.le x).1, dolzinaKroznice, obseg S r hr.le]; field_simp

/-- Predpostavka `obrazec_pi` se da izpolniti. -/
example := obrazec_pi 0 9.15 0 (by norm_num)

/-- Razlaga (obseg): polmer je razdalja od središča do krožnice, premer d (razdalja nasprotnih točk) je dvakratni polmer, iz
o/d = π pa sledi o = πd.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obseg-iz-kolicnika
besedilo: »**Obseg.** Iz $\dfrac{o}{d} = \pi$ sledi $o = \pi d$. **Polmer** $r$ je razdalja od središča do krožnice, premer je dvakratni polmer: $d = 2r$. Zato je« -/
theorem obseg_iz_kolicnika (S : ℂ) (r x d o : ℝ) (hr : 0 < r) (hd : d = dist (circleMap S r x) (circleMap S r (x + π)))
    (h : o / d = π) : o = π * d ∧ dist (circleMap S r x) S = r ∧ d = 2 * r := by
  have e : d = 2 * r := hd.trans (premer S hr.le x).1
  have d0 : d ≠ 0 := by rw [e]; positivity
  refine ⟨by rw [← h]; field_simp, ?_, e⟩
  exact Metric.mem_sphere.1 (circleMap_mem_sphere S hr.le x)

/-- Predpostavke `obseg_iz_kolicnika` se dajo izpolniti (r = 1, d = 2, o = 2π). -/
example := obseg_iz_kolicnika 0 1 0 2 (2 * π) (by norm_num) (by rw [(premer 0 zero_le_one 0).1]; norm_num) (by field_simp)

/-- Razlaga (obrazec): dolžina krožnice s polmerom r in premerom d = 2r je o = πd = 2πr.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obrazec-obseg
besedilo: »$$o = \pi d = 2\pi r$$« -/
theorem obrazec_obseg (S : ℂ) (r d : ℝ) (hr : 0 ≤ r) (hd : d = 2 * r) :
    dolzinaKroznice S r = π * d ∧ π * d = 2 * π * r := by
  rw [dolzinaKroznice, obseg S r hr, hd]; exact ⟨by ring, by ring⟩

/-- Predpostavki `obrazec_obseg` se dasta izpolniti. -/
example := obrazec_obseg 0 1.8 3.6 (by norm_num) (by norm_num)

/-- Razlaga, Povzetek: premer je dvakratni polmer, d = 2r, in o = πd = 2πr.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obseg-s-premerom
besedilo: »premer je dvakratni polmer: $d = 2r$. Zato je $$o = \pi d = 2\pi r$$« -/
theorem obseg_s_premerom (r : ℝ) : π * (2 * r) = 2 * π * r := by ring

/-- Razlaga, Povzetek, Preveri se 1, Premisli (sredinski krog): količnik obsega in premera je pri vsakem
krogu (r > 0) enak π.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#pi-je-kolicnik
besedilo: »Število $\pi$ je količnik obsega in premera, enak za vse kroge« -/
theorem pi_je_kolicnik (r : ℝ) (hr : 0 < r) : (2 * π * r) / (2 * r) = π := by
  field_simp

/-- Predpostavka `pi_je_kolicnik` se da izpolniti (r = 9,15, polovica premera 18,3). -/
example := pi_je_kolicnik 9.15 (by norm_num)

/-- Razlaga: π = 3,14159…: 3,141592 < π < 3,141593, zato π ≈ 3,14 (napaka manj kot 0,005), a π ni 3,14.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#pi-priblizno
besedilo: »Pri računanju vzamemo približek $\pi \approx 3{,}14$« -/
theorem pi_priblizno :
    (3.141592:ℝ) < π ∧ π < 3.141593 ∧ |π - 3.14| < 0.005 ∧ π ≠ 3.14 := by
  have h1 := pi_gt_d6
  have h2 := pi_lt_d6
  refine ⟨h1, h2, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> linarith
  · intro h; rw [h] at h1; norm_num at h1

/-- Razlaga, Pogoste napake: π ni ulomek (je iracionalno število); zato ni točno 3,14 ne 22/7.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#pi-ni-ulomek
besedilo: »Zato $\pi$ ni ulomek in ga z decimalnim številom ne moremo zapisati natančno.« -/
theorem pi_ni_ulomek : (¬ ∃ q : ℚ, (q:ℝ) = π) ∧ π ≠ 3.14 ∧ π ≠ 22 / 7 := by
  refine ⟨fun ⟨q, hq⟩ => irrational_pi ⟨q, hq⟩, pi_priblizno.2.2.2, ?_⟩
  intro h
  have := pi_lt_d6
  rw [h] at this
  norm_num at this

/-! ## Razlaga: ploščina in obratni obrazci -/

/-- Razlaga, Povzetek: ploščina kroga s polmerom r ≥ 0 (Lebesgueova mera kroga v ravnini) je p = πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#ploscina
besedilo: »Ploščina kroga: $p = \pi r^2$« -/
theorem ploscina (S : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 ≤ r) :
    MeasureTheory.volume (Metric.closedBall S r) = ENNReal.ofReal (π * r ^ 2) := by
  rw [EuclideanSpace.volume_closedBall_fin_two, ← ENNReal.ofReal_pow hr,
    ← ENNReal.ofReal_mul (by positivity), mul_comm]
/-- Predpostavke trditve `ploscina` se dajo izpolniti. -/
example := ploscina 0 1.8 (by norm_num)

/-- Razlaga (obrazec): ploščina kroga (mera) s polmerom r ≥ 0 je p = πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obrazec-ploscina
besedilo: »$$p = \pi r^2$$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem obrazec_ploscina (S : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 ≤ r) : ploscinaKroga S r = π * r ^ 2 := by
  rw [ploscinaKroga, ploscina S r hr, ENNReal.toReal_ofReal (by positivity)]

/-- Predpostavka `obrazec_ploscina` se da izpolniti. -/
example := obrazec_ploscina 0 1.8 (by norm_num)

/-- Razlaga: »pravokotnik« iz izsekov z osnovnico πr (polovica obsega, 2πr/2) in višino r ima ploščino
πr · r = πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#pravokotnik-iz-izsekov
besedilo: »Ploščina pravokotnika je osnovnica krat višina, torej $\pi r \cdot r$.« -/
theorem pravokotnik_iz_izsekov (r : ℝ) : (2 * π * r) / 2 = π * r ∧ π * r * r = π * r ^ 2 :=
  ⟨by ring, by ring⟩

/-- Razlaga, Povzetek, Primer 4: polmer iz obsega: o = 2πr natanko tedaj, ko je r = o/(2π).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#polmer-iz-obsega
besedilo: »Polmer iz obsega: $r = \dfrac{o}{2\pi}$« -/
theorem polmer_iz_obsega (o r : ℝ) : o = 2 * π * r ↔ r = o / (2 * π) := by
  have : (2 * π) ≠ 0 := by positivity
  constructor
  · rintro rfl; field_simp
  · rintro rfl; field_simp

/-- Razlaga, Povzetek: polmer iz ploščine: za r ≥ 0 in p ≥ 0 je p = πr² natanko tedaj, ko je
r = √(p/π).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#polmer-iz-ploscine
besedilo: »iz ploščine: $r = \sqrt{\dfrac{p}{\pi}}$« -/
theorem polmer_iz_ploscine (p r : ℝ) (hr : 0 ≤ r) (hp : 0 ≤ p) : p = π * r ^ 2 ↔ r = √(p / π) := by
  have hpi : 0 < π := pi_pos
  constructor
  · rintro rfl
    rw [mul_div_cancel_left₀ _ hpi.ne', Real.sqrt_sq hr]
  · rintro rfl
    rw [Real.sq_sqrt (div_nonneg hp hpi.le)]
    field_simp

/-- Predpostavke `polmer_iz_ploscine` se dajo izpolniti (r = 4, p = 16π). -/
example := polmer_iz_ploscine (16 * π) 4 (by norm_num) (by positivity)

/-! ## Rešeni primeri -/

/-- Razlaga (obrazca): krog s polmerom r ≥ 0, obsegom o in ploščino p ima r = o/(2π) in r = √(p/π).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#obratna-obrazca
besedilo: »$$r = \frac{o}{2\pi} \qquad r = \sqrt{\frac{p}{\pi}}$$« -/
theorem obratna_obrazca (S : ℂ) (T : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 ≤ r) :
    r = dolzinaKroznice S r / (2 * π) ∧ r = √(ploscinaKroga T r / π) := by
  rw [obrazec_ploscina T r hr, dolzinaKroznice, obseg S r hr]
  exact ⟨(polmer_iz_obsega _ r).1 rfl, (polmer_iz_ploscine _ r hr (by positivity)).1 rfl⟩

/-- Predpostavka `obratna_obrazca` se da izpolniti. -/
example := obratna_obrazca 0 0 4 (by norm_num)

/-! ## Rešeni primeri po korakih -/

/-- Primer 1 (obrazca): obseg in ploščina kroga s polmerom r sta 2πr in πr²; računa `obsegS`, `ploscinaS` s q = π sta točna.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer1-obrazca
besedilo: »$o = 2\pi r$, $\quad p = \pi r^2$« -/
theorem primer1_obrazca (S : ℂ) (T : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 ≤ r) :
    dolzinaKroznice S r = 2 * π * r ∧ ploscinaKroga T r = π * r ^ 2 ∧ obsegS π r = dolzinaKroznice S r ∧
      ploscinaS π r = ploscinaKroga T r := by
  rw [obrazec_ploscina T r hr, dolzinaKroznice, obseg S r hr]; exact ⟨rfl, rfl, rfl, rfl⟩

/-- Predpostavka `primer1_obrazca` se da izpolniti. -/
example := primer1_obrazca 0 0 1.8 (by norm_num)

/-- Primer 1, korak 1 (π ≈ 3,14): obseg 2 · 3,14 · 1,8 = 11,304 ≈ 11,30; od točne dolžine krožnice se razlikuje za manj
kot 0,006.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer1-obseg
besedilo: »Obseg: $o = 2 \cdot 3{,}14 \cdot 1{,}8 = 11{,}304\,\text{m}$, kar je zaokroženo $11{,}30\,\text{m}$.« -/
theorem primer1_obseg (S : ℂ) :
    obsegS 3.14 1.8 = 2 * 3.14 * 1.8 ∧ (2 : ℝ) * 3.14 * 1.8 = 11.304 ∧ |(11.304 : ℝ) - 11.30| < 0.005 ∧
      |dolzinaKroznice S 1.8 - 11.304| < 0.006 := by
  refine ⟨rfl, by norm_num, by norm_num [abs_lt], ?_⟩
  rw [dolzinaKroznice, obseg S 1.8 (by norm_num), abs_lt]
  constructor <;> linarith [pi_gt_d6, pi_lt_d6]

/-- Primer 1, korak 2: najprej kvadriramo polmer: r = 1,8 da r² = 3,24, šele nato množimo s 3,14.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer1-kvadrat
besedilo: »Za ploščino najprej kvadriramo polmer: $1{,}8^2 = 3{,}24$.« -/
theorem primer1_kvadrat (r : ℝ) (hr : r = 1.8) : r ^ 2 = 1.8 ^ 2 ∧ (1.8 : ℝ) ^ 2 = 3.24 ∧ ploscinaS 3.14 r = 3.14 * 3.24 := by
  rw [ploscinaS, hr]; norm_num

/-- Predpostavka `primer1_kvadrat` se da izpolniti. -/
example := primer1_kvadrat 1.8 rfl

/-- Primer 1, korak 3 (π ≈ 3,14): p = 3,14 · 3,24 = 10,1736 ≈ 10,17; od točne ploščine se razlikuje za manj kot 0,006.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer1-ploscina
besedilo: »$p = 3{,}14 \cdot 3{,}24 = 10{,}1736\,\text{m}^2$, zaokroženo $10{,}17\,\text{m}^2$.« -/
theorem primer1_ploscina (T : EuclideanSpace ℝ (Fin 2)) :
    ploscinaS 3.14 1.8 = 3.14 * 3.24 ∧ (3.14 : ℝ) * 3.24 = 10.1736 ∧ |(10.1736 : ℝ) - 10.17| < 0.005 ∧
      |ploscinaKroga T 1.8 - 10.1736| < 0.006 := by
  refine ⟨by rw [ploscinaS]; norm_num, by norm_num, by norm_num [abs_lt], ?_⟩
  rw [obrazec_ploscina T 1.8 (by norm_num), abs_lt]
  constructor <;> linarith [pi_gt_d6, pi_lt_d6]

/-- Primer 1: o = 2 · 3,14 · 1,8 = 11,304 ≈ 11,30; 1,8² = 3,24; p = 3,14 · 3,24 = 10,1736 ≈ 10,17;
objeti kvadrat ima stranico 3,6 in ploščino 3,6² = 12,96, ki je večja od ploščine kroga.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer1
besedilo: »Odgovor: obseg kroga je približno $11{,}30\,\text{m}$, ploščina približno $10{,}17\,\text{m}^2$.« -/
theorem primer1 :
    (2:ℝ) * 3.14 * 1.8 = 11.304 ∧ |(11.304:ℝ) - 11.30| < 0.005 ∧ (1.8:ℝ) ^ 2 = 3.24 ∧
    (3.14:ℝ) * 3.24 = 10.1736 ∧ |(10.1736:ℝ) - 10.17| < 0.005 ∧ (2:ℝ) * 1.8 = 3.6 ∧
    (3.6:ℝ) ^ 2 = 12.96 ∧ (10.1736:ℝ) < 12.96 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, ?_, by norm_num, by norm_num, by norm_num⟩ <;>
    rw [abs_lt] <;> constructor <;> norm_num

/-- Primer 1, smiselnost v splošnem: krog s polmerom r > 0 ima manjšo ploščino kot objeti kvadrat s
stranico 2r (πr² < (2r)², ker je π < 4).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#krog-manjsi-od-kvadrata
besedilo: »Krog je nekoliko manjši, kot mora biti.« -/
theorem krog_manjsi_od_kvadrata (r : ℝ) (hr : 0 < r) : π * r ^ 2 < (2 * r) ^ 2 := by
  have := pi_lt_four
  have h2 : 0 < r ^ 2 := by positivity
  nlinarith

/-- Predpostavka `krog_manjsi_od_kvadrata` se da izpolniti (r = 1,8). -/
example := krog_manjsi_od_kvadrata 1.8 (by norm_num)

/-- Primer 1 s pravim π (opomba v glavi): 2π · 1,8 ≈ 11,31 in π · 1,8² ≈ 10,18.
pomozno – vrednosti Primera 1 s pravim π (11,31 in 10,18) v vidnem besedilu niso zapisane; izrek preverja zaokrožitev -/
theorem primer1_pravi_pi : |2 * π * 1.8 - 11.31| < 0.005 ∧ |π * 1.8 ^ 2 - 10.18| < 0.005 := by
  have h1 := pi_gt_d6
  have h2 := pi_lt_d6
  constructor <;> rw [abs_lt] <;> constructor <;> nlinarith

/-- Primer 2 (obrazca): krog s premerom d ima polmer r = d/2 in ploščino p = πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer2-obrazca
besedilo: »$r = \dfrac{d}{2}$, $\quad p = \pi r^2$« -/
theorem primer2_obrazca (S : ℂ) (T : EuclideanSpace ℝ (Fin 2)) (r x d : ℝ) (hr : 0 ≤ r)
    (hd : dist (circleMap S r x) (circleMap S r (x + π)) = d) : r = d / 2 ∧ ploscinaKroga T r = π * r ^ 2 :=
  ⟨by rw [← hd, (premer S hr x).1]; ring, obrazec_ploscina T r hr⟩

/-- Predpostavke `primer2_obrazca` se dajo izpolniti (tarča: r = 61, d = 122). -/
example := primer2_obrazca 0 0 61 0 122 (by norm_num) (by rw [(premer 0 (by norm_num) 0).1]; norm_num)

/-- Primer 2, korak 1: krog s premerom 122 ima polmer 122 : 2 = 61.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer2-polmer
besedilo: »Obrazec potrebuje polmer, zato premer razpolovimo: $r = 122 : 2 = 61\,\text{cm}$.« -/
theorem primer2_polmer (S : ℂ) (r x : ℝ) (hr : 0 ≤ r) (hd : dist (circleMap S r x) (circleMap S r (x + π)) = 122) :
    r = 122 / 2 ∧ (122 : ℝ) / 2 = 61 := ⟨(primer2_obrazca S 0 r x 122 hr hd).1, by norm_num⟩

/-- Predpostavki `primer2_polmer` se dasta izpolniti. -/
example := primer2_polmer 0 61 0 (by norm_num) (by rw [(premer 0 (by norm_num) 0).1]; norm_num)

/-- Primer 2, korak 2: kvadrat polmera r = 61 je 61² = 3721.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer2-kvadrat
besedilo: »Kvadriramo: $61^2 = 3721$.« -/
theorem primer2_kvadrat (r : ℝ) (hr : r = 122 / 2) : r ^ 2 = 61 ^ 2 ∧ (61 : ℝ) ^ 2 = 3721 := by rw [hr]; norm_num

/-- Predpostavka `primer2_kvadrat` se da izpolniti. -/
example := primer2_kvadrat 61 (by norm_num)

/-- Primer 2, korak 3 (π ≈ 3,14): p = 3,14 · 61² = 3,14 · 3721 = 11 683,94.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer2-ploscina
besedilo: »$p = 3{,}14 \cdot 3721 = 11\,683{,}94\,\text{cm}^2$.« -/
theorem primer2_ploscina : ploscinaS 3.14 (122 / 2) = 3.14 * 3721 ∧ (3.14 : ℝ) * 3721 = 11683.94 := by
  rw [ploscinaS]; norm_num

/-- Primer 2: r = 122 : 2 = 61; 61² = 3721; 3,14 · 3721 = 11 683,94 (cm²); 11 683,94 : 10 000 ≈ 1,17 (m²),
in 1 m² = 100² cm² = 10 000 cm².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer2
besedilo: »Odgovor: za eno tarčo potrebujejo približno $1{,}17\,\text{m}^2$ papirja.« -/
theorem primer2 :
    (122:ℝ) / 2 = 61 ∧ (61:ℝ) ^ 2 = 3721 ∧ (3.14:ℝ) * 3721 = 11683.94 ∧ (100:ℝ) ^ 2 = 10000 ∧
    |(11683.94:ℝ) / 10000 - 1.17| < 0.005 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Primer 2, korak 5, Pogoste napake: kdor vstavi premer d = 2r namesto polmera, dobi štirikrat preveč:
π(2r)² = 4 · πr²; pri tarči 3,14 · 122² = 4 · (3,14 · 61²).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#premer-namesto-polmera
besedilo: »Kdor bi namesto polmera vstavil premer, bi dobil štirikrat preveč.« -/
theorem premer_namesto_polmera (r : ℝ) :
    π * (2 * r) ^ 2 = 4 * (π * r ^ 2) ∧ (3.14:ℝ) * 122 ^ 2 = 4 * (3.14 * 61 ^ 2) :=
  ⟨by ring, by norm_num⟩

/-- Primer 3 (obrazec): pot po krožnici s polmerom r je njena dolžina o = 2πr.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer3-obrazec
besedilo: »$o = 2\pi r$«
besedilo-kratko: samostojen obrazec v lekciji -/
theorem primer3_obrazec (S : ℂ) (r : ℝ) (hr : 0 ≤ r) : dolzinaKroznice S r = 2 * π * r := obseg S r hr

/-- Predpostavka `primer3_obrazec` se da izpolniti. -/
example := primer3_obrazec 0 36.5 (by norm_num)

/-- Primer 3, korak 1: krožnica druge proge je od središča 1,22 dlje kot prva (r₁ = 36,5): točka T, ki je na isti polpremici
za 1,22 za točko U prve proge, je od središča oddaljena r₂ = 36,5 + 1,22 = 37,72.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer3-polmer
besedilo: »Polmer druge proge: $r_2 = 36{,}5 + 1{,}22 = 37{,}72\,\text{m}$.« -/
theorem primer3_polmer (S U T : ℂ) (h : Wbtw ℝ S U T) (h1 : dist S U = 36.5) (h2 : dist U T = 1.22) :
    dist S T = 36.5 + 1.22 ∧ (36.5 : ℝ) + 1.22 = 37.72 := ⟨by rw [← h.dist_add_dist, h1, h2], by norm_num⟩

/-- Predpostavke `primer3_polmer` se dajo izpolniti. -/
example := primer3_polmer 0 (36.5 : ℝ) (37.72 : ℝ)
  ⟨36.5 / 37.72, by norm_num, by simp [AffineMap.lineMap_apply]; norm_num⟩
  (by rw [dist_eq_norm, zero_sub, norm_neg, Complex.norm_real]; norm_num)
  (by rw [dist_eq_norm, ← Complex.ofReal_sub, Complex.norm_real]; norm_num [abs_of_neg])

/-- Primer 3, korak 2 (π ≈ 3,14): pot v prvi progi o₁ = 2 · 3,14 · 36,5 = 229,22.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer3-prva
besedilo: »Pot v prvi progi: $o_1 = 2 \cdot 3{,}14 \cdot 36{,}5 = 229{,}22\,\text{m}$.« -/
theorem primer3_prva : obsegS 3.14 36.5 = 2 * 3.14 * 36.5 ∧ (2 : ℝ) * 3.14 * 36.5 = 229.22 := ⟨rfl, by norm_num⟩

/-- Primer 3, korak 3 (π ≈ 3,14): pot v drugi progi o₂ = 2 · 3,14 · 37,72 = 236,8816.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer3-druga
besedilo: »Pot v drugi progi: $o_2 = 2 \cdot 3{,}14 \cdot 37{,}72 = 236{,}8816\,\text{m}$.« -/
theorem primer3_druga :
    obsegS 3.14 (36.5 + 1.22) = 2 * 3.14 * 37.72 ∧ (2 : ℝ) * 3.14 * 37.72 = 236.8816 := by rw [obsegS]; norm_num

/-- Primer 3, korak 5: za poljubni krožnici s polmeroma r₁, r₂ je o₂ − o₁ = 2πr₂ − 2πr₁ = 2π(r₂ − r₁); pri r₂ = r₁ + 1,22
ostane le širina proge, s π ≈ 3,14 je to 2 · 3,14 · 1,22 = 7,6616 za vsak r₁.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer3-izpostavimo
besedilo: »Zakaj velikost zavoja ni pomembna: izpostavimo $2\pi$, $o_2 - o_1 = 2\pi r_2 - 2\pi r_1 = 2\pi(r_2 - r_1)$. Ostane le širina proge: $2 \cdot 3{,}14 \cdot 1{,}22 = 7{,}6616$.« -/
theorem primer3_izpostavimo (S : ℂ) (r₁ r₂ : ℝ) (h1 : 0 ≤ r₁) (h2 : 0 ≤ r₂) :
    dolzinaKroznice S r₂ - dolzinaKroznice S r₁ = 2 * π * r₂ - 2 * π * r₁ ∧
      2 * π * r₂ - 2 * π * r₁ = 2 * π * (r₂ - r₁) ∧
      obsegS 3.14 (r₁ + 1.22) - obsegS 3.14 r₁ = 2 * 3.14 * 1.22 ∧ (2 : ℝ) * 3.14 * 1.22 = 7.6616 := by
  refine ⟨by rw [primer3_obrazec S r₁ h1, primer3_obrazec S r₂ h2], by ring, by rw [obsegS, obsegS]; ring, by norm_num⟩

/-- Predpostavki `primer3_izpostavimo` se dasta izpolniti. -/
example := primer3_izpostavimo 0 36.5 37.72 (by norm_num) (by norm_num)

/-- Primer 3, koraki 1–4: r₂ = 36,5 + 1,22 = 37,72; o₁ = 2 · 3,14 · 36,5 = 229,22;
o₂ = 2 · 3,14 · 37,72 = 236,8816; o₂ − o₁ = 7,6616 ≈ 7,66.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer3
besedilo: »Razlika: $236{,}8816 - 229{,}22 = 7{,}6616$, torej približno $7{,}66\,\text{m}$.« -/
theorem primer3 :
    (36.5:ℝ) + 1.22 = 37.72 ∧ (2:ℝ) * 3.14 * 36.5 = 229.22 ∧ (2:ℝ) * 3.14 * 37.72 = 236.8816 ∧
    (236.8816:ℝ) - 229.22 = 7.6616 ∧ |(7.6616:ℝ) - 7.66| < 0.005 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num

/-- Primer 3, korak 5, Povzetek: o₂ − o₁ = 2πr₂ − 2πr₁ = 2π(r₂ − r₁); če polmer povečamo za a, se obseg
poveča za 2πa ne glede na velikost kroga; 2 · 3,14 · 1,22 = 7,6616.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#razlika-obsegov
besedilo: »Če polmer povečamo za $a$, se obseg poveča za $2\pi a$, ne glede na velikost kroga.« -/
theorem razlika_obsegov (r₁ r₂ r a : ℝ) :
    2 * π * r₂ - 2 * π * r₁ = 2 * π * (r₂ - r₁) ∧ 2 * π * (r + a) - 2 * π * r = 2 * π * a ∧
    (2:ℝ) * 3.14 * 1.22 = 7.6616 := ⟨by ring, by ring, by norm_num⟩

/-- Zakaj se tega učimo: dodatna pot sosednje proge (1,22 m dlje od središča) je pri vsakem polmeru r
enaka 2π · 1,22 ≈ 7,7 m (s pravim π, napaka manj kot 0,05).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#dodatna-pot
besedilo: »V resnici je dodatna pot vedno približno $7{,}7\,\text{m}$, ne glede na velikost zavoja.« -/
theorem dodatna_pot (r : ℝ) :
    2 * π * (r + 1.22) - 2 * π * r = 2 * π * 1.22 ∧ |2 * π * 1.22 - 7.7| < 0.05 := by
  have h1 := pi_gt_d6
  have h2 := pi_lt_d6
  refine ⟨by ring, ?_⟩
  rw [abs_lt]; constructor <;> nlinarith

/-- Primer 4 (obrazca): iz obsega o dobimo polmer r = o/(2π) in ploščino p = πr² = π · (o/(2π))².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer4-obrazca
besedilo: »$r = \dfrac{o}{2\pi}$, $\quad p = \pi r^2$« -/
theorem primer4_obrazca (S : ℂ) (T : EuclideanSpace ℝ (Fin 2)) (r o : ℝ) (hr : 0 ≤ r) (ho : dolzinaKroznice S r = o) :
    r = o / (2 * π) ∧ ploscinaKroga T r = π * r ^ 2 ∧ ploscinaKroga T r = π * (o / (2 * π)) ^ 2 := by
  have e : r = o / (2 * π) := by rw [← ho]; exact (obratna_obrazca S T r hr).1
  exact ⟨e, obrazec_ploscina T r hr, by rw [obrazec_ploscina T r hr, ← e]⟩

/-- Predpostavki `primer4_obrazca` se dasta izpolniti. -/
example := primer4_obrazca 0 0 4 _ (by norm_num) rfl

/-- Primer 4, korak 2 (π ≈ 3,14): edini polmer z obsegom 25,12 je r = 25,12/(2 · 3,14) = 25,12/6,28.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer4-polmer
besedilo: »Za ploščino potrebujemo polmer, zato ga izrazimo iz obsega: $r = \dfrac{25{,}12}{2 \cdot 3{,}14} = \dfrac{25{,}12}{6{,}28}$.« -/
theorem primer4_polmer (r : ℝ) :
    (obsegS 3.14 r = 25.12 ↔ r = 25.12 / (2 * 3.14)) ∧ (25.12 : ℝ) / (2 * 3.14) = 25.12 / 6.28 := by
  refine ⟨?_, by norm_num⟩
  rw [obsegS, eq_div_iff (by norm_num), mul_comm r]

/-- Primer 4 s Premisli: r = 25,12/(2 · 3,14) = 25,12/6,28 = 4 (6,28 · 4 = 25,12);
p = 3,14 · 4² = 3,14 · 16 = 50,24.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer4
besedilo: »Ploščina: $p = 3{,}14 \cdot 4^2 = 3{,}14 \cdot 16 = 50{,}24\,\text{m}^2$.« -/
theorem primer4 :
    (25.12:ℝ) / (2 * 3.14) = 25.12 / 6.28 ∧ (25.12:ℝ) / 6.28 = 4 ∧ (6.28:ℝ) * 4 = 25.12 ∧
    (3.14:ℝ) * 4 ^ 2 = 3.14 * 16 ∧ (3.14:ℝ) * 16 = 50.24 := by norm_num

/-- Primer 4, enoličnost: s π ≈ 3,14 je 4 edini polmer z obsegom 25,12 (2 · 3,14 · r = 25,12 ↔ r = 4).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#primer4-enolicno
besedilo: »$r = 4\,\text{m}$, ker je $6{,}28 \cdot 4 = 25{,}12$.« -/
theorem primer4_enolicno (r : ℝ) : 2 * 3.14 * r = 25.12 ↔ r = 4 := by
  constructor
  · intro h; linarith
  · rintro rfl; norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (premer namesto polmera): premer d = 2r je dvakrat daljši, njegov kvadrat štirikrat večji, zato πd² štirikrat
preseže ploščino kroga; pri tarči je 3,14 · 122² = 4 · (3,14 · 61²).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#napaka-premer
besedilo: »Premer je dvakrat daljši, njegov kvadrat pa štirikrat večji, zato je ploščina štirikrat prevelika« -/
theorem napaka_premer (T : EuclideanSpace ℝ (Fin 2)) (r d : ℝ) (hr : 0 ≤ r) (hd : d = 2 * r) :
    d ^ 2 = 4 * r ^ 2 ∧ π * d ^ 2 = 4 * ploscinaKroga T r ∧ (3.14 : ℝ) * 122 ^ 2 = 4 * ploscinaS 3.14 (122 / 2) := by
  rw [obrazec_ploscina T r hr, hd, ploscinaS]; exact ⟨by ring, by ring, by norm_num⟩

/-- Predpostavki `napaka_premer` se dasta izpolniti. -/
example := napaka_premer 0 61 122 (by norm_num) (by norm_num)

/-- Pogoste napake: πr² ni (πr)² (za r = 1 bi bilo π = π², ker π ≠ 1); r² = 2r velja le za r = 0 ali
r = 2; pri r = 3 je r² = 9, ne 6.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#napaka-kvadriranje
besedilo: »Kvadrira se samo polmer, $r^2 = r \cdot r$: pri $r = 3$ je $r^2 = 9$, ne $6$.« -/
theorem napaka_kvadriranje :
    π * 1 ^ 2 ≠ (π * 1) ^ 2 ∧ (∀ r : ℝ, r ^ 2 = 2 * r ↔ r = 0 ∨ r = 2) ∧ (3:ℝ) ^ 2 = 9 ∧
    (2:ℝ) * 3 = 6 := by
  refine ⟨?_, fun r => ?_, by norm_num, by norm_num⟩
  · have := pi_gt_three
    intro h
    have h' : π * (π - 1) = 0 := by nlinarith
    rcases mul_eq_zero.mp h' with h0 | h0 <;> linarith
  · constructor
    · intro h
      have h' : r * (r - 2) = 0 := by linarith [h]
      rcases mul_eq_zero.mp h' with h0 | h0
      · exact Or.inl h0
      · exact Or.inr (by linarith)
    · rintro (rfl | rfl) <;> norm_num

/-- Pogoste napake: pri polmeru 2r je obseg dvakrat večji, ploščina pa π(2r)² = 4πr², torej štirikrat (in ne dvakrat) večja.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#napaka-dvakrat
besedilo: »To velja za obseg, ne za ploščino: pri polmeru $2r$ je ploščina $\pi (2r)^2 = 4\pi r^2$.« -/
theorem napaka_dvakrat (S : ℂ) (T : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 < r) :
    dolzinaKroznice S (2 * r) = 2 * dolzinaKroznice S r ∧ ploscinaKroga T (2 * r) = π * (2 * r) ^ 2 ∧
      π * (2 * r) ^ 2 = 4 * π * r ^ 2 ∧ ploscinaKroga T (2 * r) ≠ 2 * ploscinaKroga T r := by
  have h2 : 0 ≤ 2 * r := by positivity
  rw [obrazec_ploscina T r hr.le, obrazec_ploscina T _ h2, primer3_obrazec S r hr.le, primer3_obrazec S _ h2]
  refine ⟨by ring, rfl, by ring, fun h => ?_⟩
  have : 0 < π * r ^ 2 := by positivity
  nlinarith

/-- Predpostavka `napaka_dvakrat` se da izpolniti. -/
example := napaka_dvakrat 0 0 3 (by norm_num)

/-- Pogoste napake, Povzetek, Preveri se 3: pri dvakrat večjem polmeru je obseg dvakrat, ploščina pa
štirikrat večja: 2π(2r) = 2 · (2πr), π(2r)² = 4 · πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#dvakrat-polmer
besedilo: »Nov obseg je $2\pi \cdot 2r = 2 \cdot (2\pi r)$, nova ploščina pa $\pi (2r)^2 = 4 \cdot \pi r^2$.« -/
theorem dvakrat_polmer (r : ℝ) : 2 * π * (2 * r) = 2 * (2 * π * r) ∧ π * (2 * r) ^ 2 = 4 * (π * r ^ 2) :=
  ⟨by ring, by ring⟩

/-- Pogoste napake: rezultat lahko pustimo s π, npr. krog s polmerom 4 (m) ima ploščino 16π (m²).
trditev: MAT-OS-8/obseg-in-ploscina-kroga#ploscina-16pi
besedilo: »pusti $\pi$ v rezultatu, na primer $p = 16\pi\,\text{m}^2$« -/
theorem ploscina_16pi : π * 4 ^ 2 = 16 * π := by ring

/-! ## Povzetek -/

/-- Povzetek: premer kroga (razdalja nasprotnih točk krožnice, največja razdalja dveh točk kroga) je d = 2r.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#povzetek-premer
besedilo: »Premer je dvakratni polmer: $d = 2r$.« -/
theorem povzetek_premer (S : ℂ) (r x d : ℝ) (hr : 0 ≤ r) (hd : d = dist (circleMap S r x) (circleMap S r (x + π))) :
    d = 2 * r ∧ ∀ T ∈ Metric.closedBall S r, ∀ U ∈ Metric.closedBall S r, dist T U ≤ d := by
  rw [hd, (premer S hr x).1]; exact ⟨rfl, (premer S hr x).2⟩

/-- Predpostavki `povzetek_premer` se dasta izpolniti. -/
example := (povzetek_premer 0 1 0 _ (by norm_num) rfl).1

/-! ## Drugače -/

/-- Drugače: z analogijo: trikotnik z osnovnico 2πr in višino r ima ploščino 2πr · r / 2 = πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#trikotnik-trakov
besedilo: »p = \frac{2\pi r \cdot r}{2} = \pi r^2« -/
theorem trikotnik_trakov (r : ℝ) : (2 * π * r * r) / 2 = π * r ^ 2 := by ring

/-- Drugače: z analogijo, natančneje: trakovi (obroči s polmerom s in dolžino 2πs) od središča do roba
dajo skupaj ∫₀ʳ 2πs ds = πr².
pomozno – natančna (integralska) oblika analogije s trakovi; lekcija analogijo pove s trikotnikom, ki ga dokaže trikotnik_trakov -/
theorem trakovi (r : ℝ) : ∫ s in (0:ℝ)..r, 2 * π * s = π * r ^ 2 := by
  rw [intervalIntegral.integral_const_mul, integral_id]
  ring

/-- Drugače: bolj natančno: pri k-kratni povečavi (k ≠ 0) se količnik ne spremeni, (k·o)/(k·d) = o/d, in
krog s polmerom kr ima k-krat večji obseg.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#povecava
besedilo: »Količnik $\dfrac{k \cdot o}{k \cdot d}$ je zato enak $\dfrac{o}{d}$.« -/
theorem povecava (k o d r : ℝ) (hk : k ≠ 0) :
    (k * o) / (k * d) = o / d ∧ 2 * π * (k * r) = k * (2 * π * r) :=
  ⟨mul_div_mul_left o d hk, by ring⟩

/-- Predpostavka `povecava` se da izpolniti (k = 2). -/
example := povecava 2 10 3 5 (by norm_num)

/-- Drugače: bolj natančno: Arhimedove meje 3 10/71 < π < 3 1/7, zato je 22/7 nekoliko prevelik
približek.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#arhimed
besedilo: »Tako je dokazal, da je $\pi$ med $3\frac{10}{71}$ in $3\frac{1}{7}$. Ulomek $\frac{22}{7}$ je torej nekoliko prevelik približek.« -/
theorem arhimed : (3 + 10 / 71 : ℝ) < π ∧ π < 3 + 1 / 7 ∧ π < 22 / 7 := by
  have h1 := pi_gt_d6
  have h2 := pi_lt_d6
  refine ⟨by linarith [show (3 + 10 / 71 : ℝ) < 3.141592 by norm_num],
    by linarith [show (3.141593 : ℝ) < 3 + 1 / 7 by norm_num],
    by linarith [show (3.141593 : ℝ) < 22 / 7 by norm_num]⟩

/-- Bolj natančno (izseki): krog razdelimo na 2n enakih izsekov. Tetiva izseka meri 2r·sin(π/(2n)), lok 2πr/(2n); njun količnik gre
proti 1 (loki se zravnajo). Pravokotnik, ki ga sestavijo trikotniki izsekov, ima osnovnico n · 2r·sin(π/(2n)) → πr in višino
r·cos(π/(2n)) → r, njegova ploščina gre proti πr · r, kar je natanko ploščina kroga πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#meja-izsekov
besedilo: »Bolj ko so izseki ozki, bolj se loki zravnajo, in ploščina se vse bolj približuje $\pi r \cdot r$. Natančna ploščina kroga je meja tega približevanja, $p = \pi r^2$.« -/
theorem meja_izsekov (T : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 < r) :
    Filter.Tendsto (fun n : ℕ => 2 * r * Real.sin (π / (2 * n)) / (2 * π * r / (2 * n))) Filter.atTop (nhds 1) ∧
      Filter.Tendsto (fun n : ℕ => n * (2 * r * Real.sin (π / (2 * n)))) Filter.atTop (nhds (π * r)) ∧
      Filter.Tendsto (fun n : ℕ => r * Real.cos (π / (2 * n))) Filter.atTop (nhds r) ∧
      Filter.Tendsto (fun n : ℕ => n * (2 * r * Real.sin (π / (2 * n))) * (r * Real.cos (π / (2 * n)))) Filter.atTop
        (nhds (π * r * r)) ∧
      ploscinaKroga T r = π * r * r ∧ ploscinaKroga T r = π * r ^ 2 := by
  have h0 : Filter.Tendsto (fun n : ℕ => π / (2 * n)) Filter.atTop (nhds 0) := by
    have := tendsto_const_div_atTop_nhds_zero_nat (π / 2)
    refine this.congr fun n => ?_
    rw [div_div]
  have hs : Filter.Tendsto (fun n : ℕ => Real.sinc (π / (2 * n))) Filter.atTop (nhds 1) := by
    have := (Real.continuous_sinc.tendsto 0).comp h0
    rwa [Real.sinc_zero] at this
  have e : ∀ n : ℕ, 0 < n → Real.sin (π / (2 * n)) = Real.sinc (π / (2 * n)) * (π / (2 * n)) := fun n hn => by
    have : (0 : ℝ) < n := by exact_mod_cast hn
    rw [Real.sinc_of_ne_zero (by positivity)]; field_simp
  have h1 : Filter.Tendsto (fun n : ℕ => n * (2 * r * Real.sin (π / (2 * n)))) Filter.atTop (nhds (π * r)) := by
    have := hs.const_mul (π * r)
    rw [mul_one] at this
    refine this.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop 0] with n hn
    have : (0 : ℝ) < n := by exact_mod_cast hn
    rw [e n hn]; field_simp
  have h2 : Filter.Tendsto (fun n : ℕ => r * Real.cos (π / (2 * n))) Filter.atTop (nhds r) := by
    have := ((Real.continuous_cos.tendsto 0).comp h0).const_mul r
    rwa [Real.cos_zero, mul_one] at this
  refine ⟨hs.congr' ?_, h1, h2, h1.mul h2, by rw [obrazec_ploscina T r hr.le]; ring, obrazec_ploscina T r hr.le⟩
  filter_upwards [Filter.eventually_gt_atTop 0] with n hn
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [e n hn]; field_simp

/-- Predpostavka `meja_izsekov` se da izpolniti. -/
example := meja_izsekov 0 1 (by norm_num)

/-! ## Preveri se -/

/-- Preveri se 2 (krog C z obsegom 12,56, π ≈ 3,14): deljenje le s π da 12,56/3,14 = 4, kar ni polmer; edini polmer je
r = o/(2π) = 12,56/(2 · 3,14) = 2.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#preveri2-polmer-c
besedilo: »Pri C si obseg delil le s $\pi$ in dobil $r = 4\,\text{cm}$. Pravilno je $r = \dfrac{o}{2\pi} = 2\,\text{cm}$.« -/
theorem preveri2_polmer_c (r : ℝ) :
    (12.56 : ℝ) / 3.14 = 4 ∧ obsegS 3.14 4 ≠ 12.56 ∧ (obsegS 3.14 r = 12.56 ↔ r = 12.56 / (2 * 3.14)) ∧
      (12.56 : ℝ) / (2 * 3.14) = 2 := by
  refine ⟨by norm_num, by rw [obsegS]; norm_num, ?_, by norm_num⟩
  rw [obsegS, eq_div_iff (by norm_num), mul_comm r]

/-- Preveri se 2: polmeri A 3, B 5/2 = 2,5, C 12,56/(2 · 3,14) = 2; ploščine C 12,56, B 19,625, A 28,26,
zato vrstni red C, B, A. Napačna polmera: 12,56/3,14 = 4 in premer 5.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#preveri2
besedilo: »Polmeri so A $3\,\text{cm}$, B $2{,}5\,\text{cm}$, C $2\,\text{cm}$. Ploščine: C $12{,}56\,\text{cm}^2$, B $19{,}625\,\text{cm}^2$, A $28{,}26\,\text{cm}^2$.« -/
theorem preveri2 :
    (5:ℝ) / 2 = 2.5 ∧ (12.56:ℝ) / (2 * 3.14) = 2 ∧ (3.14:ℝ) * 2 ^ 2 = 12.56 ∧
    (3.14:ℝ) * 2.5 ^ 2 = 19.625 ∧ (3.14:ℝ) * 3 ^ 2 = 28.26 ∧ (12.56:ℝ) < 19.625 ∧
    (19.625:ℝ) < 28.26 ∧ (12.56:ℝ) / 3.14 = 4 := by norm_num

/-- Preveri se 3: pri podvojenem polmeru se obseg res podvoji, ploščina pa ne: π(2r)² = 4πr².
trditev: MAT-OS-8/obseg-in-ploscina-kroga#preveri3-oba
besedilo: »Obseg res, ploščina pa ne: v $\pi r^2$ je polmer na kvadrat, zato je $\pi(2r)^2 = 4\pi r^2$.« -/
theorem preveri3_oba (S : ℂ) (T : EuclideanSpace ℝ (Fin 2)) (r : ℝ) (hr : 0 < r) :
    dolzinaKroznice S (2 * r) = 2 * dolzinaKroznice S r ∧ ploscinaKroga T (2 * r) ≠ 2 * ploscinaKroga T r ∧
      ploscinaKroga T r = π * r ^ 2 ∧ ploscinaKroga T (2 * r) = π * (2 * r) ^ 2 ∧ π * (2 * r) ^ 2 = 4 * π * r ^ 2 :=
  have h := napaka_dvakrat S T r hr
  ⟨h.1, h.2.2.2, obrazec_ploscina T r hr.le, h.2.1, h.2.2.1⟩

/-- Predpostavka `preveri3_oba` se da izpolniti. -/
example := preveri3_oba 0 0 3 (by norm_num)

/-- Preveri se 4: en obrat 3,14 · 60 = 188,4 (cm), deset obratov 1884 cm = 18,84 m. Napačni odgovori:
2 · 3,14 · 60 · 10 = 3768 cm = 37,68 m; 188,4 cm = 1,884 m; 3,14 · 30² · 10 = 28 260, deljeno s 100 je
282,6.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#preveri4
besedilo: »En obrat: $o = 3{,}14 \cdot 60 = 188{,}4\,\text{cm}$. Deset obratov: $1884\,\text{cm}$, kar je $18{,}84\,\text{m}$.« -/
theorem preveri4 :
    (3.14:ℝ) * 60 = 188.4 ∧ (188.4:ℝ) * 10 = 1884 ∧ (1884:ℝ) / 100 = 18.84 ∧
    (2:ℝ) * 3.14 * 60 * 10 / 100 = 37.68 ∧ (188.4:ℝ) / 100 = 1.884 ∧
    (3.14:ℝ) * 30 ^ 2 * 10 / 100 = 282.6 := by norm_num

/-- Preveri se 4 (kolo s premerom d = 60): kdor v 2πr namesto polmera vstavi premer, dobi dvakrat preveč; prav je o = πd. Z
3,14 in 10 obrati je napačni rezultat 3768 cm = 37,68 m, pravi 18,84 m.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#preveri4-premer
besedilo: »V $2\pi r$ si vstavil premer namesto polmera. Pri premeru velja $o = \pi d$.« -/
theorem preveri4_premer (S : ℂ) (r d : ℝ) (hr : 0 < r) (hd : d = 2 * r) :
    dolzinaKroznice S r = π * d ∧ 2 * π * d = 2 * dolzinaKroznice S r ∧ 2 * π * d ≠ dolzinaKroznice S r ∧
      obsegS 3.14 60 * 10 / 100 = 37.68 ∧ obsegS 3.14 (60 / 2) * 10 / 100 = 18.84 := by
  have e := obrazec_obseg S r d hr.le hd
  have p : 0 < π * d := by rw [hd]; positivity
  rw [e.1, obsegS, obsegS]
  exact ⟨rfl, by ring, by intro h; linarith, by norm_num, by norm_num⟩

/-- Predpostavki `preveri4_premer` se dasta izpolniti. -/
example := preveri4_premer 0 30 60 (by norm_num) (by norm_num)

/-- Preveri se 5: r = 10/2 = 5, p = 3,14 · 5² = 3,14 · 25 = 78,5. Napačni odgovori: 3,14 · 10² = 314
(štirikrat preveč), 3,14 · 10 = 31,4 (obseg), 2 · 3,14 · 10 = 62,8.
trditev: MAT-OS-8/obseg-in-ploscina-kroga#preveri5
besedilo: »Polmer je $5\,\text{cm}$, zato je $p = 3{,}14 \cdot 5^2 = 3{,}14 \cdot 25 = 78{,}5\,\text{cm}^2$.« -/
theorem preveri5 :
    (10:ℝ) / 2 = 5 ∧ (3.14:ℝ) * 5 ^ 2 = 3.14 * 25 ∧ (3.14:ℝ) * 25 = 78.5 ∧ (3.14:ℝ) * 10 ^ 2 = 314 ∧
    (314:ℝ) = 4 * 78.5 ∧ (3.14:ℝ) * 10 = 31.4 ∧ (2:ℝ) * 3.14 * 10 = 62.8 := by norm_num

end Evklid.Lekcije.MAT_OS_8.ObsegInPloscinaKroga
