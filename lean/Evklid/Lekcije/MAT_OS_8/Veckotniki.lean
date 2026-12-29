/-
vir: content/lessons/MAT-OS-8/veckotniki.md
sha256: 52a4bc3fe578c6c67f3bd3b6f75fccb122c982b883b69d347687f63fdeb16e29
Model: oglišča n-kotnika so `Fin n`; stranice so povezave cikla `SimpleGraph.cycleGraph n` (sosednji
oglišči), diagonale so povezave njegovega komplementa (pari nesosednjih različnih oglišč); pri konveksnem
večkotniku je vsaka taka daljica diagonala. Število diagonal je dokazano kot število povezav tega grafa
(n ≥ 3). Trikotniki pahljače iz oglišča 0 so trojice {0, k, k + 1}, k = 1, …, n − 2 (`trikotnikiPahljace`).
Koti so v stopinjah kot realna števila: S n = (n − 2) · 180, α = S n / n, α' = 360 / n (n ≥ 3 iz
lekcije, zato n ≠ 0 in ℕ-odštevanje n − 3 ni odrezano). Vsota kotov trikotnika (180° = π) je dokazana z
Mathlibovim izrekom za evklidsko ravnino. Vsota notranjih kotov n-kotnika (`vsotaKotov`) je vsota kotov `∠` pri vseh
ogliščih, dokazana je pod pogojem `Razrez`: koti trikotnikov pahljače natanko zapolnijo notranje kote (Razlaga 3 to
navede kot dejstvo; za pravilni n-kotnik je pogoj dokazan, `pravilni_razrez`). Pravilni n-kotnik ima oglišča na
krožnici v ℂ pri kotih 2πk/n (`oglisce`); `stop` pretvori radiane v stopinje.
Ni v Leanu: risbe in simulacija (dokazana so števila 0, 2, 5, 9, 14, 20 in rast vsote za 180°); pojmi
večkotnik, konveksnost, oglišče, stranica, pravilnost kot definicije (pravilnost je v računih vzeta kot
»vsi koti enaki« oziroma kot oglišča, enakomerno razporejena na krožnici; da ima vsak pravilni večkotnik tako
krožnico, ni dokazano); da iz konveksnosti sledi pogoj `Razrez` (da pahljača lik res razreže na n − 2 trikotnikov,
katerih koti zapolnijo njegove kote; dokazano je za pravilni n-kotnik, sicer je predpostavka) in vsota kotov za
nekonveksne večkotnike; vsota zunanjih kotov 360° za splošen konveksni večkotnik in sprehod okoli igrišča (dokazano
za pravilni n-kotnik in kot n · 180 − S_n = 360 iz obrazca); »vse bolj podoben krogu« (dokazano je α → 180); da ima romb s
kotom 70° kote 70° in 110° (sosednja kota paralelograma: geometrija, ni dokazano; dokazano je 180 − 70 = 110
in 70 ≠ 110), da romb, ki ni kvadrat, ni pravilen, in da je kvadrat edini pravilni štirikotnik; »v vsakem petkotniku kot meri 108°« ne velja
(protiprimer je nepravilen petkotnik: geometrija, ni dokazano; dokazano je 540 : 5 = 108); tlakovanje kot
geometrijska trditev in čebele (dokazano je 4 · 90 = 6 · 60 = 3 · 120 = 360 in da 360 : 108 ni celo
število); enote (°, cm); besedilo napačnih odgovorov v Preveri se (dokazane so napačne vrednosti).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.Veckotniki

open SimpleGraph Finset Filter Topology

/-- Vsota notranjih kotov n-kotnika v stopinjah (obrazec iz lekcije): S n = (n − 2) · 180. -/
noncomputable def S (n : ℕ) : ℝ := ((n:ℝ) - 2) * 180

/-- Notranji kot pravilnega n-kotnika v stopinjah: α = (n − 2) · 180 / n. -/
noncomputable def alfa (n : ℕ) : ℝ := S n / n

/-- Zunanji (in središčni) kot pravilnega n-kotnika v stopinjah: α' = 360 / n. -/
noncomputable def alfa' (n : ℕ) : ℝ := 360 / n

/-! ## Uvod: trikotnik -/

/-- Zakaj se tega učimo: vsota notranjih kotov trikotnika je 180° (= π radianov), dokazano v evklidski
ravnini za poljubne točke A, B, C z B ≠ A. To zajame vsak pravi trikotnik (tri nekolinearne točke), velja
pa tudi za izrojene (npr. C = A, kjer Mathlib kotu z ničelnim vektorjem pripiše π/2).
trditev: MAT-OS-8/veckotniki#trikotnik
besedilo: »vsota notranjih kotov trikotnika je $180^\circ$« -/
theorem trikotnik (A B C : EuclideanSpace ℝ (Fin 2)) (h : B ≠ A) :
    EuclideanGeometry.angle A B C + EuclideanGeometry.angle B C A + EuclideanGeometry.angle C A B =
      Real.pi :=
  EuclideanGeometry.angle_add_angle_add_angle_eq_pi C h
/-- Predpostavka trditve `trikotnik` se da izpolniti (dve različni točki ravnine; vsak pravi trikotnik
ima B ≠ A). -/
example := trikotnik (!₂[0, 3]) (!₂[0, 0]) (!₂[4, 0]) (fun h => by have := congrArg (fun v : EuclideanSpace ℝ (Fin 2) => v 1) h; simp at this)

/-! ## Razlaga 2 in 4: diagonale -/

/-- Razlaga 1: n-kotnik (n ≥ 3) ima n oglišč in n stranic (cikel na n ogliščih ima n povezav).
trditev: MAT-OS-8/veckotniki#stranice
besedilo: »Večkotnik z $n$ oglišči ima $n$ stranic« -/
theorem stranice (m : ℕ) : #(cycleGraph (m + 3)).edgeFinset = m + 3 := by
  have h := sum_degrees_eq_twice_card_edges (cycleGraph (m + 3))
  simp only [cycleGraph_degree_three_le, sum_const, card_univ, Fintype.card_fin, smul_eq_mul] at h
  omega

/-- Razlaga 2, Povzetek: iz vsakega oglišča n-kotnika (n ≥ 3) izhaja n − 3 diagonal.
trditev: MAT-OS-8/veckotniki#diagonale-iz-oglisca
besedilo: »Zato iz vsakega oglišča $n$-kotnika izhaja $n - 3$ diagonal.« -/
theorem diagonale_iz_oglisca (m : ℕ) (v : Fin (m + 3)) : (cycleGraph (m + 3))ᶜ.degree v = m := by
  rw [degree_compl, cycleGraph_degree_three_le, Fintype.card_fin]
  omega

/-- Razlaga 4, Preveri se 3: vsako diagonalo štejemo iz obeh krajišč: n · (n − 3) = 2 · D_n (n ≥ 3).
trditev: MAT-OS-8/veckotniki#dvakrat-diagonale
besedilo: »Diagonalo $AC$ štejemo pri $A$ in pri $C$, zato je produkt $n(n - 3)$ dvakrat prevelik.« -/
theorem dvakrat_diagonale (m : ℕ) : 2 * #(cycleGraph (m + 3))ᶜ.edgeFinset = (m + 3) * m := by
  rw [← sum_degrees_eq_twice_card_edges]
  simp only [diagonale_iz_oglisca, sum_const, card_univ, Fintype.card_fin, smul_eq_mul]

/-- Razlaga 4, Povzetek: število vseh diagonal n-kotnika (n ≥ 3) je D_n = n(n − 3)/2.
trditev: MAT-OS-8/veckotniki#diagonale
besedilo: »Število vseh diagonal: $D_n = \dfrac{n(n - 3)}{2}$.« -/
theorem diagonale (n : ℕ) (hn : 3 ≤ n) : #(cycleGraph n)ᶜ.edgeFinset = n * (n - 3) / 2 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have := dvakrat_diagonale m
  rw [Nat.add_sub_cancel]
  omega

/-- Predpostavka `diagonale` se da izpolniti (n = 5). -/
example := diagonale 5 (by norm_num)

/-- Razlaga 2, Premisli: n − 3 diagonal iz enega oglišča razreže lik na (n − 3) + 1 = n − 2 trikotnikov;
šestkotnik 6 − 3 = 3 diagonale, 4 trikotniki; desetkotnik 10 − 3 = 7 diagonal, 8 trikotnikov.
pomozno – lekcija trdi razrez na trikotnike (trikotnikov za enega več kot diagonal); izrek dokaže le štetje (n − 3) + 1 = n − 2 in števila za 6- in 10-kotnik -/
theorem pahljaca (n : ℕ) (hn : 3 ≤ n) :
    (n - 3) + 1 = n - 2 ∧ 6 - 3 = 3 ∧ 6 - 2 = 4 ∧ 10 - 3 = 7 ∧ 10 - 2 = 8 := by omega

/-- Predpostavka `pahljaca` se da izpolniti (n = 6). -/
example : 3 ≤ 6 := by norm_num

/-- Pahljača diagonal iz oglišča 0 n-kotnika z oglišči 0, 1, …, n − 1: trikotniki {0, k, k + 1} za k = 1, …, n − 2. -/
def trikotnikiPahljace (n : ℕ) : Finset (Finset ℕ) := (Finset.Icc 1 (n - 2)).image fun k => {0, k, k + 1}

/-- Pomožno: pahljača n-kotnika ima n − 2 različnih trikotnikov.
pomozno – štetje trikotnikov pahljače -/
theorem stevilo_trikotnikov (n : ℕ) : #(trikotnikiPahljace n) = n - 2 := by
  rw [trikotnikiPahljace, card_image_of_injOn, Nat.card_Icc]
  · omega
  · intro a ha b hb h
    simp only [coe_Icc, Set.mem_Icc] at ha hb
    have h' : ({0, a, a + 1} : Finset ℕ) = {0, b, b + 1} := h
    have h1 : a + 1 ∈ ({0, b, b + 1} : Finset ℕ) := by rw [← h']; simp
    have h2 : b + 1 ∈ ({0, a, a + 1} : Finset ℕ) := by rw [h']; simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
    omega

/-- Razlaga 2 (šestkotnik): iz oglišča A (= 0) gredo 6 − 3 = 3 diagonale in pahljača ima 4 trikotnike; vsaka od diagonal
0–2, 0–3, 0–4 je stranica natanko dveh trikotnikov pahljače, vsaka od šestih stranic šestkotnika pa natanko enega.
trditev: MAT-OS-8/veckotniki#pahljaca-6
besedilo: »Dobiš $6 - 3 = 3$ diagonale, ki šestkotnik razrežejo na $4$ trikotnike, kot pahljača.« -/
theorem pahljaca_6 :
    (∀ v, (cycleGraph 6)ᶜ.degree v = 6 - 3) ∧ 6 - 3 = 3 ∧ #(trikotnikiPahljace 6) = 4 ∧
      (∀ d ∈ ({2, 3, 4} : Finset ℕ), #{T ∈ trikotnikiPahljace 6 | {0, d} ⊆ T} = 2) ∧
      ∀ e ∈ ({{0, 1}, {1, 2}, {2, 3}, {3, 4}, {4, 5}, {5, 0}} : Finset (Finset ℕ)),
        #{T ∈ trikotnikiPahljace 6 | e ⊆ T} = 1 :=
  ⟨fun v => diagonale_iz_oglisca 3 v, by norm_num, stevilo_trikotnikov 6, by decide, by decide⟩

/-- Zgled za `pahljaca_6`: diagonala 0–3 je skupna stranica dveh trikotnikov. -/
example := pahljaca_6.2.2.2.1 3 (by decide)

/-- Razlaga 2, Premisli: iz oglišča desetkotnika gre 10 − 3 = 7 diagonal, trikotnikov pahljače je 8; za vsak n ≥ 3 je
trikotnikov za enega več kot diagonal iz oglišča, torej n − 2.
trditev: MAT-OS-8/veckotniki#pahljaca-10
besedilo: »$10 - 3 = 7$ diagonal, ki ga razdelijo na $8$ trikotnikov. Trikotnikov je vedno za enega več kot diagonal, torej $n - 2$.« -/
theorem pahljaca_10 :
    (∀ v, (cycleGraph 10)ᶜ.degree v = 10 - 3) ∧ 10 - 3 = 7 ∧ #(trikotnikiPahljace 10) = 8 ∧
      ∀ m, ∀ v, #(trikotnikiPahljace (m + 3)) = (cycleGraph (m + 3))ᶜ.degree v + 1 ∧
        #(trikotnikiPahljace (m + 3)) = (m + 3) - 2 := by
  refine ⟨fun v => diagonale_iz_oglisca 7 v, by norm_num, stevilo_trikotnikov 10, fun m v => ?_⟩
  rw [stevilo_trikotnikov, diagonale_iz_oglisca]; omega

/-- Razlaga 4 (obrazec): število diagonal n-kotnika (n ≥ 3) je D_n = n(n − 3)/2, tudi v realnih številih (deljenje se izide).
trditev: MAT-OS-8/veckotniki#obrazec-diagonale
besedilo: »$$D_n = \frac{n(n - 3)}{2}$$« -/
theorem obrazec_diagonale (n : ℕ) (hn : 3 ≤ n) :
    (#(cycleGraph n)ᶜ.edgeFinset : ℝ) = n * (n - 3) / 2 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have h : (2 * #(cycleGraph (m + 3))ᶜ.edgeFinset : ℝ) = (m + 3) * m := by exact_mod_cast dvakrat_diagonale m
  push_cast; linarith

/-- Predpostavka `obrazec_diagonale` se da izpolniti. -/
example := obrazec_diagonale 6 (by norm_num)

/-- Razlaga 4: D_5 = 5 · 2/2 = 5, D_6 = 6 · 3/2 = 9.
trditev: MAT-OS-8/veckotniki#d5-d6
besedilo: »Petkotnik: $D_5 = \dfrac{5 \cdot 2}{2} = 5$. Šestkotnik: $D_6 = \dfrac{6 \cdot 3}{2} = 9$.« -/
theorem d5_d6 :
    #(cycleGraph 5)ᶜ.edgeFinset = 5 ∧ #(cycleGraph 6)ᶜ.edgeFinset = 9 ∧ 5 * 2 / 2 = 5 ∧
    6 * 3 / 2 = 9 := by
  refine ⟨?_, ?_, by norm_num, by norm_num⟩
  · rw [diagonale 5 (by norm_num)]
  · rw [diagonale 6 (by norm_num)]

/-- Razlaga 5 (simulacija): število diagonal pri n = 3, …, 8 je 0, 2, 5, 9, 14, 20.
trditev: MAT-OS-8/veckotniki#simulacija-diagonale
besedilo: »število diagonal pa raste vse hitreje ($0$, $2$, $5$, $9$, $14$, $20$)« -/
theorem simulacija_diagonale :
    #(cycleGraph 3)ᶜ.edgeFinset = 0 ∧ #(cycleGraph 4)ᶜ.edgeFinset = 2 ∧
    #(cycleGraph 5)ᶜ.edgeFinset = 5 ∧ #(cycleGraph 6)ᶜ.edgeFinset = 9 ∧
    #(cycleGraph 7)ᶜ.edgeFinset = 14 ∧ #(cycleGraph 8)ᶜ.edgeFinset = 20 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rw [diagonale _ (by norm_num)]

/-! ## Koti kot geometrija: točke na krožnici, vsota kotov, pravilni večkotnik -/

open scoped Real EuclideanGeometry

/-- Pomožno: kot med poltrakoma s smerema x in y.
pomozno – orodje za kote na krožnici -/ 
theorem kot_exp {x y a b : ℝ} (ha : 0 < a) (hb : 0 < b) (h0 : x ≤ y) (h1 : y ≤ x + π) : InnerProductGeometry.angle ((a :
    ℂ) * Complex.exp (x * Complex.I)) (b * Complex.exp (y * Complex.I)) = y - x := by
  unfold InnerProductGeometry.angle
  rw [norm_mul, norm_mul, Complex.norm_exp_ofReal_mul_I, Complex.norm_exp_ofReal_mul_I, Complex.norm_real,
    Complex.norm_real, Real.norm_of_nonneg ha.le, Real.norm_of_nonneg hb.le, mul_one, mul_one]
  have hi : inner ℝ ((a : ℂ) * Complex.exp (x * Complex.I)) ((b : ℂ) * Complex.exp (y * Complex.I)) =
      a * b * Real.cos (y - x) := by
    rw [Complex.inner, Complex.exp_mul_I, Complex.exp_mul_I, Real.cos_sub]
    simp [← Complex.ofReal_cos, ← Complex.ofReal_sin]; ring
  rw [hi, mul_div_cancel_left₀ _ (by positivity), Real.arccos_cos (by linarith) (by linarith)]

/-- Pomožno: polarni zapis v koordinatah.
pomozno – orodje za kote na krožnici -/ 
theorem exp_koor (m θ : ℝ) : (m : ℂ) * Complex.exp (θ * Complex.I) = ⟨m * Real.cos θ, m * Real.sin θ⟩ := by
  apply Complex.ext <;> simp [Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]

/-- Pomožno: tetiva med točkama krožnice v polarnem zapisu.
pomozno – orodje za kote na krožnici -/ 
theorem tetiva_exp (S : ℂ) (r x z : ℝ) : circleMap S r x - circleMap S r z = ((2 * r * Real.sin ((z - x) / 2) : ℝ) : ℂ)
    * Complex.exp (((x + z - π) / 2 : ℝ) * Complex.I) := by
  simp only [circleMap]
  rw [exp_koor, exp_koor, exp_koor, add_sub_add_left_eq_sub, show (x + z - π) / 2 = (x + z) / 2 - π / 2 by ring,
    Real.cos_sub_pi_div_two, Real.sin_sub_pi_div_two]
  have c1 := Real.cos_sub_cos x z; have c2 := Real.sin_sub_sin x z
  have c3 : Real.sin ((x - z) / 2) = -Real.sin ((z - x) / 2) := by rw [← Real.sin_neg]; ring_nf
  rw [c3] at c1 c2; apply Complex.ext <;> simp only [Complex.sub_re, Complex.sub_im]
  · linear_combination r * c1
  · linear_combination r * c2

/-- Pomožno: obodni kot nad lokom od x do y iz točke z na preostalem loku.
pomozno – orodje za kote na krožnici -/ 
theorem obodni (S : ℂ) {r x y z : ℝ} (hr : 0 < r) (h1 : x < y) (h2 : y < z) (h3 : z < x + 2 * π) : ∠ (circleMap S r x)
    (circleMap S r z) (circleMap S r y) = (y - x) / 2 := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub]
  have s1 := Real.sin_pos_of_pos_of_lt_pi (x := (z - x) / 2) (by linarith) (by linarith)
  have s2 := Real.sin_pos_of_pos_of_lt_pi (x := (z - y) / 2) (by linarith) (by linarith)
  rw [tetiva_exp, tetiva_exp, kot_exp (by positivity) (by positivity) (by linarith) (by linarith)]; ring

/-- Pomožno: vsi trije koti trikotnika s točkami x < y < z < x + 2π na krožnici.
pomozno – orodje za kote na krožnici -/ 
theorem obodni_koti (S : ℂ) {r x y z : ℝ} (hr : 0 < r) (h1 : x < y) (h2 : y < z) (h3 : z < x + 2 * π) : ∠ (circleMap S r
    x) (circleMap S r z) (circleMap S r y) = (y - x) / 2 ∧ ∠ (circleMap S r y) (circleMap S r x) (circleMap S r z) = (z
    - y) / 2 ∧ ∠ (circleMap S r z) (circleMap S r y) (circleMap S r x) = (x + 2 * π - z) / 2 := by
  refine ⟨obodni S hr h1 h2 h3, ?_, ?_⟩
  · rw [← periodic_circleMap S r x]; exact obodni S hr h2 h3 (by linarith)
  · rw [← periodic_circleMap S r x, ← periodic_circleMap S r y]; exact obodni S hr h3 (by linarith) (by linarith)

/-- Pomožno: središčni kot nad lokom od x do y (y − x ≤ π).
pomozno – orodje za kote na krožnici -/ 
theorem sredisni (S : ℂ) {r x y : ℝ} (hr : 0 < r) (h1 : x ≤ y) (h2 : y ≤ x + π) : ∠ (circleMap S r x) S (circleMap S r
    y) = y - x := by
  simp only [EuclideanGeometry.angle, vsub_eq_sub, circleMap, add_sub_cancel_left]; exact kot_exp hr hr h1 h2

/-- Kot iz radianov v stopinje. -/
noncomputable def stop (x : ℝ) : ℝ := x * 180 / π

section Vsota
variable {V P : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace P] [NormedAddTorsor V P]

/-- Vsota notranjih kotov (v radianih) večkotnika z oglišči A 0, A 1, …, A (m + 2), torej n = m + 3 oglišč: kot pri A 0,
kot pri A 1, koti pri A 2, …, A (m + 1) in kot pri A (m + 2), vsak med sosednjima ogliščema. -/
noncomputable def vsotaKotov (A : ℕ → P) (m : ℕ) : ℝ :=
  ∠ (A (m + 2)) (A 0) (A 1) + ∠ (A 0) (A 1) (A 2) + ∑ j ∈ range m, ∠ (A (j + 1)) (A (j + 2)) (A (j + 3)) +
    ∠ (A (m + 1)) (A (m + 2)) (A 0)

/-- Pogoj »koti trikotnikov pahljače natanko zapolnijo notranje kote večkotnika« (velja za konveksni večkotnik): oglišča so
različna od A 0, diagonale iz A 0 razdelijo kot pri A 0 na kote trikotnikov, kot pri vsakem A (j + 2), od koder gre
diagonala, pa na dva dela. -/
def Razrez (A : ℕ → P) (m : ℕ) : Prop :=
  (∀ j ∈ range (m + 2), A (j + 1) ≠ A 0) ∧
    ∠ (A (m + 2)) (A 0) (A 1) = ∑ j ∈ range (m + 1), ∠ (A (j + 1)) (A 0) (A (j + 2)) ∧
    ∀ j ∈ range m, ∠ (A (j + 1)) (A (j + 2)) (A (j + 3)) = ∠ (A (j + 1)) (A (j + 2)) (A 0) + ∠ (A 0) (A (j + 2)) (A (j + 3))

/-- Pomožno: vsota kotov večkotnika, ki ga pahljača razreže na m + 1 trikotnikov, je (m + 1)·π.
pomozno – jedro izreka o vsoti kotov (v radianih) -/
theorem vsota_radiani (A : ℕ → P) (m : ℕ) (h : Razrez A m) : vsotaKotov A m = (m + 1) * π := by
  obtain ⟨h0, h1, h2⟩ := h
  have t : ∀ j ∈ range (m + 1), ∠ (A (j + 1)) (A 0) (A (j + 2)) + ∠ (A 0) (A (j + 1)) (A (j + 2)) +
      ∠ (A (j + 1)) (A (j + 2)) (A 0) = π := by
    intro j hj
    have := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (A (j + 2)) (h0 j (by simp at hj ⊢; omega))
    rw [EuclideanGeometry.angle_comm (A (j + 1)) (A 0), EuclideanGeometry.angle_comm (A 0) (A (j + 1)),
      EuclideanGeometry.angle_comm (A (j + 1)) (A (j + 2))]
    linarith [EuclideanGeometry.angle_comm (A 0) (A (j + 1)) (A (j + 2)),
      EuclideanGeometry.angle_comm (A (j + 1)) (A (j + 2)) (A 0), EuclideanGeometry.angle_comm (A (j + 1)) (A 0) (A (j + 2))]
  have e := sum_congr rfl t
  rw [sum_add_distrib, sum_add_distrib, sum_const, card_range, nsmul_eq_mul, ← h1,
    sum_range_succ' (fun j => ∠ (A 0) (A (j + 1)) (A (j + 2))), sum_range_succ (fun j => ∠ (A (j + 1)) (A (j + 2)) (A 0))] at e
  rw [vsotaKotov, sum_congr rfl h2, sum_add_distrib]
  push_cast at e
  linarith

/-- Razlaga 3 (obrazec): če diagonale iz enega oglišča razrežejo n-kotnik na trikotnike, katerih koti natanko zapolnijo
njegove kote (konveksni večkotnik), je vsota notranjih kotov v stopinjah S_n = (n − 2) · 180°.
trditev: MAT-OS-8/veckotniki#vsota-kotov
besedilo: »$$S_n = (n - 2) \cdot 180^\circ$$« -/
theorem vsota_kotov (A : ℕ → P) (n : ℕ) (hn : 3 ≤ n) (h : Razrez A (n - 3)) :
    stop (vsotaKotov A (n - 3)) = (n - 2) * 180 ∧ stop (vsotaKotov A (n - 3)) = S n := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [Nat.add_sub_cancel] at h ⊢
  have := Real.pi_ne_zero
  rw [vsota_radiani A m h, S, stop]
  constructor <;> · push_cast; field_simp; ring
end Vsota

/-- Oglišče k pravilnega n-kotnika, včrtanega krožnici s središčem s in polmerom r (kot med sosednjima je 2π/n). -/
noncomputable def oglisce (s : ℂ) (r : ℝ) (n k : ℕ) : ℂ := circleMap s r (k * (2 * π / n))

/-- Pomožno: za t = 2π/(m + 3) je t > 0 in (m + 3)·t = 2π.
pomozno – orodje za računanje s kotom med sosednjima ogliščema -/
theorem korak_kota (m : ℕ) : 0 < 2 * π / ((m + 3 : ℕ) : ℝ) ∧ (m + 3) * (2 * π / ((m + 3 : ℕ) : ℝ)) = 2 * π := by
  refine ⟨by positivity, ?_⟩
  push_cast; field_simp

/-- Pomožno: notranji kot pravilnega večkotnika z m + 3 oglišči je π − 2π/(m + 3) (obodni kot).
pomozno – notranji kot v radianih -/
theorem kot_radiani (s : ℂ) {r : ℝ} (hr : 0 < r) (m k : ℕ) :
    ∠ (oglisce s r (m + 3) k) (oglisce s r (m + 3) (k + 1)) (oglisce s r (m + 3) (k + 2)) =
      π - 2 * π / ((m + 3 : ℕ) : ℝ) := by
  obtain ⟨h0, h1⟩ := korak_kota m
  unfold oglisce
  set t := 2 * π / ((m + 3 : ℕ) : ℝ)
  have hm : 0 ≤ (m : ℝ) * t := by positivity
  rw [EuclideanGeometry.angle_comm, (obodni_koti s hr (x := k * t) (y := (k + 1 : ℕ) * t) (z := (k + 2 : ℕ) * t)
    (by push_cast; linarith) (by push_cast; linarith) (by push_cast; linarith)).2.2]
  push_cast; ring

/-- Pomožno: pravilni večkotnik izpolni pogoj `Razrez` (koti pahljače zapolnijo njegove kote).
pomozno – izpolnljivost pogoja Razrez in orodje za pravilni večkotnik -/
theorem pravilni_razrez (s : ℂ) {r : ℝ} (hr : 0 < r) (m : ℕ) : Razrez (oglisce s r (m + 3)) m := by
  obtain ⟨h0, h1⟩ := korak_kota m
  have k := kot_radiani s hr m
  unfold Razrez
  refine ⟨fun j hj => ?_, ?_, fun j hj => ?_⟩
  · rw [Finset.mem_range] at hj
    have hj' : (j : ℝ) + 1 ≤ m + 2 := by exact_mod_cast hj
    intro e
    unfold oglisce at e
    set t := 2 * π / ((m + 3 : ℕ) : ℝ)
    have e2 := tetiva_exp s r ((0 : ℕ) * t) ((j + 1 : ℕ) * t)
    rw [← e, sub_self, eq_comm, mul_eq_zero] at e2
    rcases e2 with e2 | e2
    · have p := Real.sin_pos_of_pos_of_lt_pi (x := ((j + 1 : ℕ) * t - (0 : ℕ) * t) / 2) (by push_cast; nlinarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)])
        (by push_cast; nlinarith)
      have : 2 * r * Real.sin (((j + 1 : ℕ) * t - (0 : ℕ) * t) / 2) ≠ 0 := by positivity
      exact this (by exact_mod_cast e2)
    · exact Complex.exp_ne_zero _ e2
  · clear k
    unfold oglisce
    set t := 2 * π / ((m + 3 : ℕ) : ℝ)
    have hm : 0 ≤ (m : ℝ) * t := by positivity
    have e : ∀ j ∈ range (m + 1), ∠ (circleMap s r ((j + 1 : ℕ) * t)) (circleMap s r ((0 : ℕ) * t))
        (circleMap s r ((j + 2 : ℕ) * t)) = t / 2 := by
      intro j hj
      rw [Finset.mem_range] at hj
      have hj' : (j : ℝ) + 1 ≤ m + 1 := by exact_mod_cast hj
      rw [(obodni_koti s hr (x := (0 : ℕ) * t) (y := (j + 1 : ℕ) * t) (z := (j + 2 : ℕ) * t)
        (by push_cast; nlinarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]) (by push_cast; linarith) (by push_cast; nlinarith)).2.1]
      push_cast; ring
    rw [sum_congr rfl e, sum_const, card_range, nsmul_eq_mul, EuclideanGeometry.angle_comm]
    have := (obodni_koti s hr (x := (0 : ℕ) * t) (y := (1 : ℕ) * t) (z := (m + 2 : ℕ) * t)
      (by push_cast; linarith) (by push_cast; nlinarith) (by push_cast; linarith)).2.1
    rw [this]
    push_cast; ring
  · rw [k (j + 1)]
    rw [Finset.mem_range] at hj
    have hj' : (j : ℝ) + 1 ≤ m := by exact_mod_cast hj
    unfold oglisce
    set t := 2 * π / ((m + 3 : ℕ) : ℝ)
    have hj0 : 0 ≤ (j : ℝ) * t := by positivity
    have hjm : ((j : ℝ) + 1) * t ≤ m * t := by nlinarith
    rw [EuclideanGeometry.angle_comm (circleMap s r ((j + 1 : ℕ) * t)),
      EuclideanGeometry.angle_comm (circleMap s r ((0 : ℕ) * t)) (circleMap s r ((j + 2 : ℕ) * t)) (circleMap s r ((j + 3 : ℕ) * t)),
      (obodni_koti s hr (x := (0 : ℕ) * t) (y := (j + 1 : ℕ) * t) (z := (j + 2 : ℕ) * t)
        (by push_cast; linarith) (by push_cast; linarith) (by push_cast; linarith)).1,
      (obodni_koti s hr (x := (0 : ℕ) * t) (y := (j + 2 : ℕ) * t) (z := (j + 3 : ℕ) * t)
        (by push_cast; linarith) (by push_cast; linarith) (by push_cast; linarith)).2.2]
    push_cast; linarith

/-- Predpostavke `vsota_kotov` se dajo izpolniti (pravilni petkotnik). -/
example := vsota_kotov (oglisce 0 1 5) 5 (by norm_num) (pravilni_razrez 0 one_pos 2)

/-! ## Razlaga 3: vsota notranjih kotov (obrazec) -/

/-- Razlaga 3, tabela: S_3 = 180, S_4 = 360, S_5 = 540, S_6 = 720, S_8 = 1080; število diagonal iz oglišča
n − 3 je 0, 1, 2, 3, 5, število trikotnikov n − 2 je 1, 2, 3, 4, 6, za ena več (v ℕ).
trditev: MAT-OS-8/veckotniki#tabela-vsot
besedilo: »| $5$ | $2$ | $3$ | $540^\circ$ |« -/
theorem tabela_vsot :
    S 3 = 1 * 180 ∧ S 4 = 2 * 180 ∧ S 5 = 3 * 180 ∧ S 6 = 4 * 180 ∧ S 8 = 6 * 180 ∧
    S 3 = 180 ∧ S 4 = 360 ∧ S 5 = 540 ∧ S 6 = 720 ∧ S 8 = 1080 ∧
    (3 - 3 = 0 ∧ 4 - 3 = 1 ∧ 5 - 3 = 2 ∧ 6 - 3 = 3 ∧ 8 - 3 = 5) ∧
    (3 - 2 = 1 ∧ 4 - 2 = 2 ∧ 5 - 2 = 3 ∧ 6 - 2 = 4 ∧ 8 - 2 = 6) ∧
    (0 + 1 = 1 ∧ 1 + 1 = 2 ∧ 2 + 1 = 3 ∧ 3 + 1 = 4 ∧ 5 + 1 = 6) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by decide, by decide, by decide⟩ <;>
    (simp only [S]; norm_num)

/-- Razlaga 3 in 5: ko dodamo eno oglišče, vsota kotov zraste za 180°.
trditev: MAT-OS-8/veckotniki#vsota-raste
besedilo: »vsota kotov vsakič zraste za enako ($180^\circ$)« -/
theorem vsota_raste (n : ℕ) : S (n + 1) - S n = 180 := by
  simp only [S]; push_cast; ring

/-! ## Razlaga 6–8: pravilni večkotnik, zunanji kot -/

/-- Pomožno: razdalja sosednjih oglišč pravilnega n-kotnika je 2r·|sin(π/n)|, neodvisna od k.
pomozno – dolžina stranice pravilnega večkotnika -/
theorem stranica (s : ℂ) {r : ℝ} (hr : 0 < r) (n k : ℕ) :
    dist (oglisce s r n k) (oglisce s r n (k + 1)) = 2 * r * |Real.sin (π / n)| := by
  rw [oglisce, oglisce, dist_eq_norm, tetiva_exp, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
    Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : 0 < 2 * r)]
  congr 3; push_cast; ring

/-- Razlaga 6 (obrazec): v pravilnem n-kotniku (n ≥ 3, oglišča enakomerno na krožnici s polmerom r > 0) so vse stranice
enake, vsak notranji kot pa meri α = (n − 2) · 180°/n.
trditev: MAT-OS-8/veckotniki#kot-pravilnega
besedilo: »$$\alpha = \frac{(n - 2) \cdot 180^\circ}{n}$$« -/
theorem kot_pravilnega (s : ℂ) (r : ℝ) (hr : 0 < r) (n k : ℕ) (hn : 3 ≤ n) :
    stop (∠ (oglisce s r n k) (oglisce s r n (k + 1)) (oglisce s r n (k + 2))) = (n - 2) * 180 / n ∧
      alfa n = (n - 2) * 180 / n ∧
      dist (oglisce s r n k) (oglisce s r n (k + 1)) = dist (oglisce s r n 0) (oglisce s r n 1) := by
  refine ⟨?_, rfl, by rw [stranica s hr, stranica s hr n 0]⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  rw [kot_radiani s hr, stop]
  have := Real.pi_ne_zero
  push_cast; field_simp

/-- Predpostavke `kot_pravilnega` se dajo izpolniti (petkotnik). -/
example := kot_pravilnega 0 1 (by norm_num) 5 0 (by norm_num)

/-- Razlaga 6: notranji kot pravilnega šestkotnika meri 720°/6 = 120° (720° je vsota kotov šestkotnika).
trditev: MAT-OS-8/veckotniki#kot-sestkotnika
besedilo: »Pravilni šestkotnik: $\alpha = \dfrac{720^\circ}{6} = 120^\circ$.« -/
theorem kot_sestkotnika (s : ℂ) (r : ℝ) (hr : 0 < r) (k : ℕ) :
    stop (vsotaKotov (oglisce s r 6) 3) = 720 ∧
      stop (∠ (oglisce s r 6 k) (oglisce s r 6 (k + 1)) (oglisce s r 6 (k + 2))) = 720 / 6 ∧ (720 : ℝ) / 6 = 120 := by
  refine ⟨?_, ?_, by norm_num⟩
  · rw [(vsota_kotov (oglisce s r 6) 6 (by norm_num) (pravilni_razrez s hr 3)).1]; norm_num
  · rw [(kot_pravilnega s r hr 6 k (by norm_num)).1]; norm_num

/-- Predpostavka `kot_sestkotnika` se da izpolniti. -/
example := kot_sestkotnika 0 1 (by norm_num) 0

/-- Razlaga 7 (obrazec): zunanji kot pravilnega n-kotnika (n ≥ 3), to je kot med podaljškom stranice čez oglišče in
sosednjo stranico, meri α' = 360°/n; vseh n skupaj da 360°.
trditev: MAT-OS-8/veckotniki#zunanji-kot
besedilo: »$$\alpha' = \frac{360^\circ}{n}$$« -/
theorem zunanji_kot (s : ℂ) (r : ℝ) (hr : 0 < r) (n k : ℕ) (hn : 3 ≤ n) :
    stop (∠ (oglisce s r n (k + 1) + (oglisce s r n (k + 1) - oglisce s r n k)) (oglisce s r n (k + 1))
      (oglisce s r n (k + 2))) = 360 / n ∧ alfa' n = 360 / n ∧ n * alfa' n = 360 := by
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  refine ⟨?_, rfl, by rw [alfa']; field_simp⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have e := kot_radiani s hr m k
  rw [EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub] at e ⊢
  rw [add_sub_cancel_left, ← neg_sub, InnerProductGeometry.angle_neg_left, e, stop]
  have := Real.pi_ne_zero
  push_cast; field_simp; ring

/-- Predpostavke `zunanji_kot` se dajo izpolniti (šestkotnik). -/
example := zunanji_kot 0 1 (by norm_num) 6 0 (by norm_num)

/-- Razlaga 8: oglišča pravilnega n-kotnika so od središča S oddaljena r, zato so trikotniki S, k, k + 1 enakokraki s
kraki r; vsi imajo enako osnovnico (skladni po SSS), kot ob S je 360°/n in enak zunanjemu kotu, kota ob osnovnici pa sta
polovici notranjega kota.
trditev: MAT-OS-8/veckotniki#karakteristicni-trikotnik
besedilo: »Oglišča pravilnega večkotnika ležijo na krožnici s središčem $S$. Če $S$ povežemo z vsemi oglišči, dobimo $n$ skladnih enakokrakih trikotnikov. Imenujemo jih **karakteristični trikotniki**. Kot ob $S$ je **središčni kot** $\varphi = \dfrac{360^\circ}{n}$, enako velik kot zunanji kot. Kota ob osnovnici sta polovici notranjega kota.« -/
theorem karakteristicni_trikotnik (s : ℂ) (r : ℝ) (hr : 0 < r) (n k : ℕ) (hn : 3 ≤ n) :
    dist s (oglisce s r n k) = r ∧ dist s (oglisce s r n (k + 1)) = r ∧
      dist (oglisce s r n k) (oglisce s r n (k + 1)) = dist (oglisce s r n 0) (oglisce s r n 1) ∧
      stop (∠ (oglisce s r n k) s (oglisce s r n (k + 1))) = 360 / n ∧
      stop (∠ (oglisce s r n k) s (oglisce s r n (k + 1))) = alfa' n ∧
      stop (∠ s (oglisce s r n k) (oglisce s r n (k + 1))) =
        stop (∠ (oglisce s r n k) (oglisce s r n (k + 1)) (oglisce s r n (k + 2))) / 2 ∧
      stop (∠ s (oglisce s r n (k + 1)) (oglisce s r n k)) =
        stop (∠ (oglisce s r n k) (oglisce s r n (k + 1)) (oglisce s r n (k + 2))) / 2 := by
  have d : ∀ j, dist s (oglisce s r n j) = r := fun j => by
    rw [oglisce, _root_.dist_comm, dist_eq_norm, circleMap, add_sub_cancel_left, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one,
      Complex.norm_real, Real.norm_of_nonneg hr.le]
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have c : ∠ (oglisce s r (m + 3) k) s (oglisce s r (m + 3) (k + 1)) = 2 * π / ((m + 3 : ℕ) : ℝ) := by
    obtain ⟨h0, h1⟩ := korak_kota m
    unfold oglisce
    set t := 2 * π / ((m + 3 : ℕ) : ℝ)
    have hm : 0 ≤ (m : ℝ) * t := by positivity
    rw [sredisni s hr (by push_cast; linarith) (by push_cast; linarith)]
    push_cast; ring
  have b := EuclideanGeometry.angle_eq_angle_of_dist_eq ((d k).trans (d (k + 1)).symm)
  have q : oglisce s r (m + 3) k ≠ s := fun h => by have := d k; rw [h, _root_.dist_self] at this; linarith
  have t := EuclideanGeometry.angle_add_angle_add_angle_eq_pi (oglisce s r (m + 3) (k + 1)) q
  rw [EuclideanGeometry.angle_comm _ _ s, EuclideanGeometry.angle_comm (oglisce s r (m + 3) (k + 1)) s, c] at t
  have p := Real.pi_ne_zero
  have e : stop (2 * π / ((m + 3 : ℕ) : ℝ)) = 360 / ((m + 3 : ℕ) : ℝ) := by rw [stop]; field_simp; ring
  have f : ∠ s (oglisce s r (m + 3) k) (oglisce s r (m + 3) (k + 1)) = (π - 2 * π / ((m + 3 : ℕ) : ℝ)) / 2 := by
    linarith [EuclideanGeometry.angle_comm s (oglisce s r (m + 3) (k + 1)) (oglisce s r (m + 3) k)]
  refine ⟨d k, d (k + 1), (kot_pravilnega s r hr _ k hn).2.2, by rw [c, e], by rw [c, e, alfa'], ?_, ?_⟩
  · rw [kot_radiani s hr, f, stop, stop]; ring
  · rw [kot_radiani s hr, ← b, f, stop, stop]; ring

/-- Predpostavke `karakteristicni_trikotnik` se dajo izpolniti (šestkotnik). -/
example := karakteristicni_trikotnik 0 1 (by norm_num) 6 0 (by norm_num)

/-- Razlaga 6, Pogoste napake: notranji kot pravilnega n-kotnika (n ≥ 3) je α = 180° − 360°/n.
trditev: MAT-OS-8/veckotniki#alfa-eq
besedilo: »Popravek: $\alpha = 180^\circ - \dfrac{360^\circ}{n}$, za šestkotnik $120^\circ$.« -/
theorem alfa_eq (n : ℕ) (hn : 3 ≤ n) : alfa n = 180 - 360 / n := by
  have : (n:ℝ) ≠ 0 := by positivity
  simp only [alfa, S]
  field_simp
  ring

/-- Predpostavka `alfa_eq` (in drugih trditev z n ≥ 3) se da izpolniti (n = 6). -/
example := alfa_eq 6 (by norm_num)

/-- Razlaga 7, Povzetek: notranji in zunanji kot skupaj tvorita iztegnjeni kot, α + α' = 180°.
trditev: MAT-OS-8/veckotniki#alfa-plus-alfa-crtica
besedilo: »$\alpha + \alpha' = 180^\circ$« -/
theorem alfa_plus_alfa' (n : ℕ) (hn : 3 ≤ n) : alfa n + alfa' n = 180 := by
  rw [alfa_eq n hn, alfa']; ring
/-- Predpostavke trditve `alfa_plus_alfa'` se dajo izpolniti. -/
example := alfa_plus_alfa' 6 (by norm_num)

/-- Razlaga 7: v pravilnem n-kotniku je vsota n enakih zunanjih kotov n · 360/n = 360°.
pomozno – lekcija trdi 360° za vsak konveksni večkotnik, izrek le za pravilnega (n · 360/n = 360); stavka samo o pravilnem ni -/
theorem vsota_zunanjih_pravilni (n : ℕ) (hn : 3 ≤ n) : n * alfa' n = 360 := by
  have : (n:ℝ) ≠ 0 := by positivity
  simp only [alfa']
  field_simp

/-- Bolj natančno: vsota notranjih in zunanjih kotov je n · 180, zato je vsota zunanjih kotov
n · 180 − (n − 2) · 180 = 2 · 180 = 360 (neodvisno od n).
trditev: MAT-OS-8/veckotniki#vsota-zunanjih
besedilo: »n \cdot 180^\circ - (n - 2) \cdot 180^\circ = 2 \cdot 180^\circ = 360^\circ« -/
theorem vsota_zunanjih (n : ℕ) : (n:ℝ) * 180 - S n = 2 * 180 ∧ (2:ℝ) * 180 = 360 := by
  simp only [S]; constructor <;> ring

/-- Razlaga 6 in 7: pravilni šestkotnik α = 720/6 = 120, α' = 60, 120 + 60 = 180.
trditev: MAT-OS-8/veckotniki#sestkotnik
besedilo: »Šestkotnik: $\alpha' = 60^\circ$, in res $120^\circ + 60^\circ = 180^\circ$.« -/
theorem sestkotnik : alfa 6 = 720 / 6 ∧ (720:ℝ) / 6 = 120 ∧ alfa' 6 = 60 ∧ (120:ℝ) + 60 = 180 := by
  simp only [alfa, alfa', S]; norm_num

/-- Razlaga 7, Premisli: notranji kot raste z n (3 ≤ n < m ⇒ α_n < α_m) …
trditev: MAT-OS-8/veckotniki#alfa-raste
besedilo: »Notranji kot raste ($60^\circ$, $90^\circ$, $108^\circ$, $120^\circ$ …), ker se zunanji kot $\dfrac{360^\circ}{n}$ manjša.« -/
theorem alfa_raste (n m : ℕ) (hn : 3 ≤ n) (hnm : n < m) : alfa n < alfa m := by
  rw [alfa_eq n hn, alfa_eq m (by omega)]
  have h1 : (0:ℝ) < n := by positivity
  have h2 : (n:ℝ) < m := by exact_mod_cast hnm
  have h3 : (360:ℝ) / m < 360 / n := by
    rw [div_lt_div_iff₀ (by linarith) h1]; nlinarith
  linarith

/-- Predpostavke `alfa_raste` se dajo izpolniti (n = 3, m = 4). -/
example := alfa_raste 3 4 (by norm_num) (by norm_num)

/-- Razlaga 7, Premisli: … a 180° nikoli ne doseže (zunanji kot je vedno večji od 0°), se mu pa
poljubno približa. Vrednosti 60, 90, 108, 120.
trditev: MAT-OS-8/veckotniki#alfa-pod-180
besedilo: »Kota $180^\circ$ nikoli ne doseže, saj je zunanji kot vedno večji od $0^\circ$.« -/
theorem alfa_pod_180 (n : ℕ) (hn : 3 ≤ n) :
    alfa n < 180 ∧ 0 < alfa' n ∧ Tendsto alfa atTop (𝓝 180) ∧
    alfa 3 = 60 ∧ alfa 4 = 90 ∧ alfa 5 = 108 ∧ alfa 6 = 120 := by
  have hpos : (0:ℝ) < 360 / n := by positivity
  refine ⟨by rw [alfa_eq n hn]; linarith, hpos, ?_, ?_, ?_, ?_, ?_⟩
  · have h : Tendsto (fun k : ℕ => 180 - 360 / (k:ℝ)) atTop (𝓝 (180 - 0)) :=
      (tendsto_const_div_atTop_nhds_zero_nat 360).const_sub 180
    rw [sub_zero] at h
    refine h.congr' ?_
    filter_upwards [eventually_ge_atTop 3] with k hk
    exact (alfa_eq k hk).symm
  all_goals simp only [alfa, S]; norm_num
/-- Predpostavke trditve `alfa_pod_180` se dajo izpolniti. -/
example := alfa_pod_180 6 (by norm_num)

/-- Razlaga 8: kota ob osnovnici karakterističnega trikotnika (vsak α/2) in središčni kot 360°/n dajo
skupaj 180°, in središčni kot je enak zunanjemu (oba sta 360/n).
pomozno – le aritmetična skladnost α/2 + α/2 + 360/n = 180; geometrijske trditve o karakterističnem trikotniku (središčni kot, kota ob osnovnici) niso dokazane -/
theorem karakteristicni (n : ℕ) (hn : 3 ≤ n) :
    alfa n / 2 + alfa n / 2 + 360 / n = 180 ∧ alfa' n = 360 / n :=
  ⟨by rw [alfa_eq n hn]; ring, rfl⟩

/-! ## Rešeni primeri -/

/-- Primer 1, korak 1: pahljača sedemkotnika ima 7 − 2 = 5 trikotnikov; trikotnikov je pri vsakem n ≥ 3 za 2 manj kot oglišč.
trditev: MAT-OS-8/veckotniki#primer1-trikotniki
besedilo: »Diagonale iz enega oglišča razdelijo sedemkotnik na $7 - 2 = 5$ trikotnikov. Zakaj: trikotnikov je vedno za $2$ manj kot oglišč.« -/
theorem primer1_trikotniki :
    #(trikotnikiPahljace 7) = 7 - 2 ∧ 7 - 2 = 5 ∧ ∀ n ≥ 3, #(trikotnikiPahljace n) + 2 = n := by
  refine ⟨stevilo_trikotnikov 7, by norm_num, fun n hn => ?_⟩
  rw [stevilo_trikotnikov]; omega

/-- Zgled za `primer1_trikotniki` (n = 7). -/
example := primer1_trikotniki.2.2 7 (by norm_num)

/-- Primer 1, korak 2: vsak od 5 trikotnikov prispeva 180°, zato je vsota kotov sedemkotnika S_7 = 5 · 180° = 900°.
trditev: MAT-OS-8/veckotniki#primer1-vsota
besedilo: »Vsak trikotnik prispeva $180^\circ$: $S_7 = 5 \cdot 180^\circ = 900^\circ$.« -/
theorem primer1_vsota (A : ℕ → ℂ) (h : Razrez A (7 - 3)) :
    stop (vsotaKotov A (7 - 3)) = 5 * 180 ∧ (5 : ℝ) * 180 = 900 := by
  rw [(vsota_kotov A 7 (by norm_num) h).1]; norm_num

/-- Predpostavka `primer1_vsota` se da izpolniti (pravilni sedemkotnik). -/
example := primer1_vsota (oglisce 0 1 7) (pravilni_razrez 0 one_pos 4)

/-- Primer 1: S_7 = (7 − 2) · 180 = 5 · 180 = 900.
trditev: MAT-OS-8/veckotniki#primer1
besedilo: »Odgovor: vsota notranjih kotov sedemkotnika je $900^\circ$.« -/
theorem primer1 : S 7 = 900 := by
  calc S 7 = ((7:ℝ) - 2) * 180 := by simp [S]
    _ = 5 * 180 := by norm_num
    _ = 900 := by norm_num

/-- Primer 2 (obrazca): notranji kot pravilnega n-kotnika (n ≥ 3) je (n − 2) · 180°/n, vseh diagonal je n(n − 3)/2.
trditev: MAT-OS-8/veckotniki#primer2-obrazca
besedilo: »$\alpha = \dfrac{(n - 2) \cdot 180^\circ}{n}$ in $D_n = \dfrac{n(n - 3)}{2}$« -/
theorem primer2_obrazca (n : ℕ) (hn : 3 ≤ n) (s : ℂ) (r : ℝ) (hr : 0 < r) (k : ℕ) :
    stop (∠ (oglisce s r n k) (oglisce s r n (k + 1)) (oglisce s r n (k + 2))) = (n - 2) * 180 / n ∧
      (#(cycleGraph n)ᶜ.edgeFinset : ℝ) = n * (n - 3) / 2 :=
  ⟨(kot_pravilnega s r hr n k hn).1, obrazec_diagonale n hn⟩

/-- Predpostavke `primer2_obrazca` se dajo izpolniti. -/
example := primer2_obrazca 12 (by norm_num) 0 1 (by norm_num) 0

/-- Primer 2, korak 1: pahljača dvanajstkotnika ima 10 trikotnikov, vsota kotov je S_12 = 10 · 180° = 1800°.
trditev: MAT-OS-8/veckotniki#primer2-vsota
besedilo: »Vsota kotov: $S_{12} = 10 \cdot 180^\circ = 1800^\circ$. Zakaj: dvanajstkotnik razpade na $10$ trikotnikov.« -/
theorem primer2_vsota (A : ℕ → ℂ) (h : Razrez A (12 - 3)) :
    #(trikotnikiPahljace 12) = 10 ∧ stop (vsotaKotov A (12 - 3)) = 10 * 180 ∧ (10 : ℝ) * 180 = 1800 := by
  rw [(vsota_kotov A 12 (by norm_num) h).1]; exact ⟨stevilo_trikotnikov 12, by norm_num, by norm_num⟩

/-- Predpostavka `primer2_vsota` se da izpolniti (pravilni dvanajstkotnik). -/
example := primer2_vsota (oglisce 0 1 12) (pravilni_razrez 0 one_pos 9)

/-- Primer 2, korak 2: vsi koti pravilnega dvanajstkotnika so enaki 1800°/12 = 150°.
trditev: MAT-OS-8/veckotniki#primer2-kot
besedilo: »Koti so enaki, zato $\alpha = \dfrac{1800^\circ}{12} = 150^\circ$.« -/
theorem primer2_kot (s : ℂ) (r : ℝ) (hr : 0 < r) (k : ℕ) :
    stop (∠ (oglisce s r 12 k) (oglisce s r 12 (k + 1)) (oglisce s r 12 (k + 2))) = 1800 / 12 ∧
      (1800 : ℝ) / 12 = 150 := by
  rw [(kot_pravilnega s r hr 12 k (by norm_num)).1]; norm_num

/-- Predpostavka `primer2_kot` se da izpolniti. -/
example := primer2_kot 0 1 (by norm_num) 0

/-- Primer 2, korak 3: zunanji kot pravilnega dvanajstkotnika je 360°/12 = 30°, 180° − 30° = 150° je res notranji kot.
trditev: MAT-OS-8/veckotniki#primer2-kontrola
besedilo: »Kontrola z zunanjim kotom: $\alpha' = \dfrac{360^\circ}{12} = 30^\circ$ in $180^\circ - 30^\circ = 150^\circ$. Drži.« -/
theorem primer2_kontrola (s : ℂ) (r : ℝ) (hr : 0 < r) (k : ℕ) :
    stop (∠ (oglisce s r 12 (k + 1) + (oglisce s r 12 (k + 1) - oglisce s r 12 k)) (oglisce s r 12 (k + 1))
        (oglisce s r 12 (k + 2))) = 360 / 12 ∧ (360 : ℝ) / 12 = 30 ∧ (180 : ℝ) - 30 = 150 ∧
      stop (∠ (oglisce s r 12 k) (oglisce s r 12 (k + 1)) (oglisce s r 12 (k + 2))) = 180 - 30 := by
  rw [(kot_pravilnega s r hr 12 k (by norm_num)).1, (zunanji_kot s r hr 12 k (by norm_num)).1]; norm_num

/-- Predpostavka `primer2_kontrola` se da izpolniti. -/
example := primer2_kontrola 0 1 (by norm_num) 0

/-- Primer 2, korak 4: iz vsakega oglišča dvanajstkotnika gre 12 − 3 = 9 diagonal; štejemo vsako dvakrat (12 · 9 = 2 · D),
zato je D_12 = 12 · 9/2 = 54.
trditev: MAT-OS-8/veckotniki#primer2-diagonale
besedilo: »Iz vsakega oglišča izhaja $12 - 3 = 9$ diagonal. Ker vsako štejemo dvakrat: $D_{12} = \dfrac{12 \cdot 9}{2} = 54$.« -/
theorem primer2_diagonale :
    (∀ v, (cycleGraph 12)ᶜ.degree v = 12 - 3) ∧ 12 - 3 = 9 ∧ 2 * #(cycleGraph 12)ᶜ.edgeFinset = 12 * 9 ∧
      #(cycleGraph 12)ᶜ.edgeFinset = 12 * 9 / 2 ∧ 12 * 9 / 2 = 54 :=
  ⟨fun v => diagonale_iz_oglisca 9 v, by norm_num, dvakrat_diagonale 9, diagonale 12 (by norm_num), by norm_num⟩

/-- Primer 2: S_12 = 10 · 180 = 1800, α = 1800/12 = 150; kontrola α' = 360/12 = 30, 180 − 30 = 150;
12 − 3 = 9 diagonal iz oglišča, D_12 = 12 · 9/2 = 54.
trditev: MAT-OS-8/veckotniki#primer2
besedilo: »Odgovor: notranji kot meri $150^\circ$, dvanajstkotnik ima $54$ diagonal.« -/
theorem primer2 :
    S 12 = 10 * 180 ∧ (10:ℝ) * 180 = 1800 ∧ alfa 12 = 1800 / 12 ∧ (1800:ℝ) / 12 = 150 ∧
    alfa' 12 = 30 ∧ (180:ℝ) - 30 = 150 ∧ 12 - 3 = 9 ∧ #(cycleGraph 12)ᶜ.edgeFinset = 12 * 9 / 2 ∧
    12 * 9 / 2 = 54 := by
  refine ⟨?_, by norm_num, ?_, by norm_num, ?_, by norm_num, by norm_num, ?_, by norm_num⟩
  · simp only [S]; norm_num
  · simp only [alfa, S]; norm_num
  · simp only [alfa']; norm_num
  · rw [diagonale 12 (by norm_num)]

/-- Primer 3, korak 1: notranji kot ABC in zunanji kot (med podaljškom stranice AB čez B in stranico BC) skupaj merita 180°,
zato pri pravilnem n-kotniku z notranjim kotom 140° zunanji kot meri 180° − 140° = 40°.
trditev: MAT-OS-8/veckotniki#primer3-zunanji
besedilo: »Zunanji kot: $\alpha' = 180^\circ - 140^\circ = 40^\circ$. Zakaj: notranji in zunanji kot tvorita iztegnjeni kot.« -/
theorem primer3_zunanji (s : ℂ) (r : ℝ) (hr : 0 < r) (n k : ℕ) (hn : 3 ≤ n)
    (h : stop (∠ (oglisce s r n k) (oglisce s r n (k + 1)) (oglisce s r n (k + 2))) = 140) :
    (∀ A B C : ℂ, stop (∠ A B C) + stop (∠ (B + (B - A)) B C) = 180) ∧
      stop (∠ (oglisce s r n (k + 1) + (oglisce s r n (k + 1) - oglisce s r n k)) (oglisce s r n (k + 1))
        (oglisce s r n (k + 2))) = 180 - 140 ∧ alfa' n = 180 - 140 ∧ (180 : ℝ) - 140 = 40 := by
  have g : ∀ A B C : ℂ, stop (∠ A B C) + stop (∠ (B + (B - A)) B C) = 180 := fun A B C => by
    have := Real.pi_ne_zero
    rw [EuclideanGeometry.angle, EuclideanGeometry.angle, vsub_eq_sub, vsub_eq_sub, vsub_eq_sub, add_sub_cancel_left,
      ← neg_sub A B, InnerProductGeometry.angle_neg_left, stop, stop]
    field_simp; ring
  have e := g (oglisce s r n k) (oglisce s r n (k + 1)) (oglisce s r n (k + 2))
  have z := zunanji_kot s r hr n k hn
  exact ⟨g, by linarith, by linarith [z.1, z.2.1], by norm_num⟩

/-- Predpostavke `primer3_zunanji` se dajo izpolniti (pravilni devetkotnik). -/
example := primer3_zunanji 0 1 one_pos 9 0 (by norm_num)
  ((kot_pravilnega 0 1 one_pos 9 0 (by norm_num)).1.trans (by norm_num))

/-- Primer 3, korak 2: vsi zunanji koti pravilnega n-kotnika skupaj merijo 360°; če zunanji kot (pri enem oglišču) meri 40°, je
n = 360/40 = 9.
trditev: MAT-OS-8/veckotniki#primer3-n
besedilo: »Vsi zunanji koti skupaj merijo $360^\circ$, zato $n = \dfrac{360^\circ}{40^\circ} = 9$.« -/
theorem primer3_n (s : ℂ) (r : ℝ) (hr : 0 < r) (n : ℕ) (hn : 3 ≤ n)
    (h : stop (∠ (oglisce s r n (0 + 1) + (oglisce s r n (0 + 1) - oglisce s r n 0)) (oglisce s r n (0 + 1))
      (oglisce s r n (0 + 2))) = 40) :
    ∑ k ∈ range n, stop (∠ (oglisce s r n (k + 1) + (oglisce s r n (k + 1) - oglisce s r n k)) (oglisce s r n (k + 1))
      (oglisce s r n (k + 2))) = 360 ∧
      (n : ℝ) = 360 / 40 ∧ (360 : ℝ) / 40 = 9 := by
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  have e := (zunanji_kot s r hr n 0 hn).1
  rw [h, eq_div_iff hn0] at e
  refine ⟨?_, by linarith, by norm_num⟩
  rw [Finset.sum_congr rfl fun k _ => (zunanji_kot s r hr n k hn).1, Finset.sum_const, card_range, nsmul_eq_mul]
  field_simp

/-- Predpostavke `primer3_n` se dajo izpolniti (pravilni devetkotnik). -/
example := primer3_n 0 1 one_pos 9 (by norm_num) ((zunanji_kot 0 1 one_pos 9 0 (by norm_num)).1.trans (by norm_num))

/-- Primer 3: α' = 180 − 140 = 40, n = 360/40 = 9; D_9 = 9 · 6/2 = 27.
trditev: MAT-OS-8/veckotniki#primer3-racuni
besedilo: »Diagonale: $D_9 = \dfrac{9 \cdot 6}{2} = 27$.« -/
theorem primer3_racuni :
    (180:ℝ) - 140 = 40 ∧ (360:ℝ) / 40 = 9 ∧ #(cycleGraph 9)ᶜ.edgeFinset = 9 * 6 / 2 ∧
    9 * 6 / 2 = 27 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num⟩
  rw [diagonale 9 (by norm_num)]

/-- Primer 3, korak 3: enačba (n − 2) · 180 = 140n ima edino rešitev n = 9
(180n − 360 = 140n, 40n = 360).
trditev: MAT-OS-8/veckotniki#primer3-enacba
besedilo: »$(n - 2) \cdot 180 = 140n$, torej $180n - 360 = 140n$, $40n = 360$, $n = 9$« -/
theorem primer3_enacba (n : ℝ) : (n - 2) * 180 = 140 * n ↔ n = 9 := by
  constructor
  · intro h
    have h1 : 180 * n - 360 = 140 * n := by linarith
    have h2 : 40 * n = 360 := by linarith
    linarith
  · rintro rfl; norm_num

/-- Primer 3: pravilni n-kotnik (n ≥ 3) ima notranji kot 140° natanko tedaj, ko je n = 9; enako
zunanji kot 40° natanko pri n = 9.
trditev: MAT-OS-8/veckotniki#primer3
besedilo: »Odgovor: to je pravilni devetkotnik« -/
theorem primer3 (n : ℕ) (hn : 3 ≤ n) : (alfa n = 140 ↔ n = 9) ∧ (alfa' n = 40 ↔ n = 9) := by
  have h0 : (n:ℝ) ≠ 0 := by positivity
  have key : (360:ℝ) / n = 40 ↔ n = 9 := by
    rw [div_eq_iff h0]
    constructor
    · intro h; exact_mod_cast (show (n:ℝ) = 9 by linarith)
    · rintro rfl; norm_num
  refine ⟨?_, key⟩
  rw [alfa_eq n hn, ← key]
  constructor <;> intro h <;> linarith
/-- Predpostavke trditve `primer3` se dajo izpolniti. -/
example := primer3 9 (by norm_num)

/-- Primer 4 (obrazec): (n − 2) · 180° je vsota notranjih kotov n-kotnika; iz znane vsote v dobimo n − 2 = v/180.
trditev: MAT-OS-8/veckotniki#primer4-obrazec
besedilo: »$(n - 2) \cdot 180^\circ = S_n$« -/
theorem primer4_obrazec (A : ℕ → ℂ) (n : ℕ) (hn : 3 ≤ n) (h : Razrez A (n - 3)) :
    ((n : ℝ) - 2) * 180 = stop (vsotaKotov A (n - 3)) ∧ (n : ℝ) - 2 = stop (vsotaKotov A (n - 3)) / 180 := by
  rw [(vsota_kotov A n hn h).1]; exact ⟨rfl, by ring⟩

/-- Predpostavke `primer4_obrazec` se dajo izpolniti (pravilni desetkotnik). -/
example := primer4_obrazec (oglisce 0 1 10) 10 (by norm_num) (pravilni_razrez 0 one_pos 7)

/-- Primer 4, korak 1: vsota kotov n-kotnika je 1440° natanko tedaj, ko velja enačba (n − 2) · 180 = 1440.
trditev: MAT-OS-8/veckotniki#primer4-enacba
besedilo: »Zapišemo enačbo: $(n - 2) \cdot 180^\circ = 1440^\circ$. Zakaj: vsoto poznamo, neznano je število oglišč.« -/
theorem primer4_enacba (A : ℕ → ℂ) (n : ℕ) (hn : 3 ≤ n) (h : Razrez A (n - 3)) :
    stop (vsotaKotov A (n - 3)) = 1440 ↔ ((n : ℝ) - 2) * 180 = 1440 := by
  rw [(vsota_kotov A n hn h).1]

/-- Predpostavke `primer4_enacba` se dajo izpolniti (pravilni desetkotnik). -/
example := primer4_enacba (oglisce 0 1 10) 10 (by norm_num) (pravilni_razrez 0 one_pos 7)

/-- Primer 4, korak 2: enačbo delimo s 180: (n − 2) · 180 = 1440 ↔ n − 2 = 8.
trditev: MAT-OS-8/veckotniki#primer4-deljenje
besedilo: »Delimo s $180^\circ$: $n - 2 = 8$.« -/
theorem primer4_deljenje (n : ℝ) : (n - 2) * 180 = 1440 ↔ n - 2 = 8 := by
  constructor <;> intro h <;> linarith

/-- Primer 4 s Premisli: (n − 2) · 180 = 1440 natanko tedaj, ko je n − 2 = 8, torej n = 10 (desetkotnik);
preizkus 8 · 180 = 1440.
trditev: MAT-OS-8/veckotniki#primer4
besedilo: »$n = 10$, to je desetkotnik.« -/
theorem primer4 (n : ℕ) : S n = 1440 ↔ n = 10 := by
  simp only [S]
  constructor
  · intro h
    have h8 : (n:ℝ) - 2 = 8 := by linarith
    exact_mod_cast (show (n:ℝ) = 10 by linarith)
  · rintro rfl; norm_num

/-- Primer 4, preizkus: 1440 : 180 = 8 in 8 · 180 = 1440.
trditev: MAT-OS-8/veckotniki#primer4-preizkus
besedilo: »Preizkus: $8 \cdot 180^\circ = 1440^\circ$.« -/
theorem primer4_preizkus : (1440:ℝ) / 180 = 8 ∧ (8:ℝ) * 180 = 1440 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake: n · 180° bi za petkotnik dalo 900° in za trikotnik 540°, kar ni res (vsoti sta 540° in 180°), ker je
trikotnikov pahljače le n − 2; prav je S_n = (n − 2) · 180°, za petkotnik 540°.
trditev: MAT-OS-8/veckotniki#napaka-vsota
besedilo: »Za petkotnik bi tako dobil $900^\circ$. Napačno je, ker diagonale iz enega oglišča dajo le $n - 2$ trikotnikov; za trikotnik bi formula dala $540^\circ$, kar očitno ni res. Popravek: $S_n = (n - 2) \cdot 180^\circ$, za petkotnik $540^\circ$.« -/
theorem napaka_vsota (A : ℕ → ℂ) (n : ℕ) (hn : 3 ≤ n) (h : Razrez A (n - 3)) :
    stop (vsotaKotov A (n - 3)) = (n - 2) * 180 ∧ stop (vsotaKotov A (n - 3)) ≠ n * 180 ∧
      #(trikotnikiPahljace n) = n - 2 ∧ (5 : ℝ) * 180 = 900 ∧ (3 : ℝ) * 180 = 540 ∧
      (n = 5 → stop (vsotaKotov A (n - 3)) = 540) ∧ (n = 3 → stop (vsotaKotov A (n - 3)) = 180) := by
  have e := (vsota_kotov A n hn h).1
  refine ⟨e, fun f => ?_, stevilo_trikotnikov n, by norm_num, by norm_num, fun k => ?_, fun k => ?_⟩
  · rw [e] at f; linarith
  · rw [e, k]; norm_num
  · rw [e, k]; norm_num

/-- Predpostavke `napaka_vsota` se dajo izpolniti (pravilni petkotnik). -/
example := (napaka_vsota (oglisce 0 1 5) 5 (by norm_num) (pravilni_razrez 0 one_pos 2)).2.2.2.2.2.1 rfl

/-- Pogoste napake: n · 180 da za petkotnik 900 in za trikotnik 540, pravilno S_5 = 540, S_3 = 180;
diagonale osemkotnika 8 · 5 = 40 je dvojno štetje, D_8 = 8 · 5/2 = 20, D_8 ≠ 8 − 3; 360/6 = 60 je zunanji
kot, notranji je 180 − 60 = 120; 540 : 5 = 108 velja le za pravilni petkotnik.
trditev: MAT-OS-8/veckotniki#pogoste-napake
besedilo: »Popravek: $D_8 = \dfrac{8 \cdot 5}{2} = 20$.« -/
theorem pogoste_napake :
    (5:ℝ) * 180 = 900 ∧ (3:ℝ) * 180 = 540 ∧ S 5 = 540 ∧ S 3 = 180 ∧ 8 * 5 = 40 ∧
    #(cycleGraph 8)ᶜ.edgeFinset = 8 * 5 / 2 ∧ 8 * 5 / 2 = 20 ∧ #(cycleGraph 8)ᶜ.edgeFinset ≠ 8 - 3 ∧
    (360:ℝ) / 6 = 60 ∧ alfa 6 = 180 - 360 / 6 ∧ (180:ℝ) - 60 = 120 ∧ S 5 / 5 = 108 := by
  have h8 : #(cycleGraph 8)ᶜ.edgeFinset = 20 := by rw [diagonale 8 (by norm_num)]
  refine ⟨by norm_num, by norm_num, ?_, ?_, by norm_num, by rw [h8], by norm_num, by rw [h8]; norm_num,
    by norm_num, alfa_eq 6 (by norm_num), by norm_num, ?_⟩ <;> simp only [S] <;> norm_num

/-- Pogoste napake, Preveri se 2: romb s kotom 70° ima sosednji kot 180 − 70 = 110, ki ni enak 70, zato
koti niso vsi enaki.
pomozno – lekcija trdi, da ima romb kote 70° in 110° (geometrija paralelograma), izrek dokaže le 180 − 70 = 110 in 70 ≠ 110 -/
theorem romb : (180:ℝ) - 70 = 110 ∧ (70:ℝ) ≠ 110 := by norm_num

/-! ## Povzetek -/

/-- Pomožno: kota enakostraničnega trikotnika pri ogliščih 0 in 2 sta π − 2π/3.
pomozno – orodje za izpolnljivost predpostavk -/
theorem kot_trikotnika :
    ∠ (oglisce 0 1 3 2) (oglisce 0 1 3 0) (oglisce 0 1 3 1) = π - 2 * π / ((0 + 3 : ℕ) : ℝ) ∧
      ∠ (oglisce 0 1 3 1) (oglisce 0 1 3 2) (oglisce 0 1 3 0) = π - 2 * π / ((0 + 3 : ℕ) : ℝ) := by
  have h := obodni_koti 0 one_pos (x := (0 : ℕ) * (2 * π / (3 : ℕ))) (y := (1 : ℕ) * (2 * π / (3 : ℕ)))
    (z := (2 : ℕ) * (2 * π / (3 : ℕ))) (by push_cast; linarith [Real.pi_pos]) (by push_cast; linarith [Real.pi_pos])
    (by push_cast; linarith [Real.pi_pos])
  unfold oglisce
  constructor
  · rw [EuclideanGeometry.angle_comm, h.2.1]; push_cast; ring
  · rw [EuclideanGeometry.angle_comm, h.1]; push_cast; ring

/-- Povzetek: vsota notranjih kotov n-kotnika (n ≥ 3), ki ga diagonale iz oglišča razrežejo na trikotnike.
trditev: MAT-OS-8/veckotniki#povzetek-vsota
besedilo: »$S_n = (n - 2) \cdot 180^\circ$« -/
theorem povzetek_vsota (A : ℕ → ℂ) (n : ℕ) (hn : 3 ≤ n) (h : Razrez A (n - 3)) :
    stop (vsotaKotov A (n - 3)) = (n - 2) * 180 := (vsota_kotov A n hn h).1

/-- Predpostavke `povzetek_vsota` se dajo izpolniti (pravilni osemkotnik). -/
example := povzetek_vsota (oglisce 0 1 8) 8 (by norm_num) (pravilni_razrez 0 one_pos 5)

/-- Povzetek: če so vsi notranji koti n-kotnika enaki x, vsak meri (n − 2) · 180°/n (vsoto razdelimo na n enakih delov).
trditev: MAT-OS-8/veckotniki#povzetek-kot
besedilo: »Notranji kot pravilnega $n$-kotnika: $\alpha = \dfrac{(n - 2) \cdot 180^\circ}{n}$.« -/
theorem povzetek_kot (A : ℕ → ℂ) (n : ℕ) (hn : 3 ≤ n) (h : Razrez A (n - 3)) (x : ℝ)
    (h0 : ∠ (A (n - 3 + 2)) (A 0) (A 1) = x) (h1 : ∠ (A 0) (A 1) (A 2) = x)
    (h2 : ∀ j ∈ range (n - 3), ∠ (A (j + 1)) (A (j + 2)) (A (j + 3)) = x)
    (h3 : ∠ (A (n - 3 + 1)) (A (n - 3 + 2)) (A 0) = x) : stop x = (n - 2) * 180 / n := by
  have e := (vsota_kotov A n hn h).1
  have hn0 : (n : ℝ) ≠ 0 := by positivity
  have c : ((n - 3 : ℕ) : ℝ) = n - 3 := by rw [Nat.cast_sub hn]; norm_num
  rw [vsotaKotov, h0, h1, h3, sum_congr rfl h2, sum_const, card_range, nsmul_eq_mul, c, stop] at e
  rw [eq_div_iff hn0, ← e, stop]; ring

/-- Predpostavke `povzetek_kot` se dajo izpolniti: v pravilnem trikotniku so vsi koti π/3. -/
example := povzetek_kot (oglisce 0 1 3) 3 (by norm_num) (pravilni_razrez 0 one_pos 0) (π - 2 * π / ((0 + 3 : ℕ) : ℝ))
  kot_trikotnika.1 (kot_radiani 0 one_pos 0 0) (by simp) kot_trikotnika.2

/-! ## Drugače -/

/-- Na sliki: petkotnik razpade na 3 trikotnike, 3 · 180 = 540; pri šestkotniku 4, pri sedemkotniku 5
trikotnikov.
trditev: MAT-OS-8/veckotniki#na-sliki
besedilo: »$3 \cdot 180^\circ = 540^\circ$« -/
theorem na_sliki : (5 - 2 = 3 ∧ (3:ℝ) * 180 = 540) ∧ 6 - 2 = 4 ∧ 7 - 2 = 5 := by norm_num

/-- Iz vsakdanjega življenja, tlakovanje: 4 · 90 = 360, 6 · 60 = 360, 3 · 120 = 360; pravilni petkotnik ima
kot 108°, in 360 : 108 ni celo število.
trditev: MAT-OS-8/veckotniki#tlakovanje
besedilo: »Pravilni petkotnik ima kot $108^\circ$, in $360 : 108$ ni celo število« -/
theorem tlakovanje :
    (4:ℝ) * 90 = 360 ∧ (6:ℝ) * 60 = 360 ∧ (3:ℝ) * 120 = 360 ∧ alfa 5 = 108 ∧
    ¬ ∃ k : ℕ, (k:ℝ) * 108 = 360 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by simp only [alfa, S]; norm_num, ?_⟩
  rintro ⟨k, hk⟩
  have hk' : k * 108 = 360 := by exact_mod_cast hk
  omega

/-- Korak za korakom, korak 2: pahljača petkotnika ima 5 − 2 = 3 trikotnike.
trditev: MAT-OS-8/veckotniki#petkotnik-trikotniki
besedilo: »Trikotniki iz enega oglišča: $5 - 2 = 3$.« -/
theorem petkotnik_trikotniki : #(trikotnikiPahljace 5) = 5 - 2 ∧ 5 - 2 = 3 :=
  ⟨stevilo_trikotnikov 5, by norm_num⟩

/-- Korak za korakom, korak 5: zunanji kot pravilnega petkotnika je 360° : 5 = 72°, notranji 108°, skupaj 180°.
trditev: MAT-OS-8/veckotniki#petkotnik-zunanji
besedilo: »Zunanji kot: $360^\circ : 5 = 72^\circ$; preveri $108^\circ + 72^\circ = 180^\circ$.« -/
theorem petkotnik_zunanji (s : ℂ) (r : ℝ) (hr : 0 < r) (k : ℕ) :
    stop (∠ (oglisce s r 5 (k + 1) + (oglisce s r 5 (k + 1) - oglisce s r 5 k)) (oglisce s r 5 (k + 1))
        (oglisce s r 5 (k + 2))) = 360 / 5 ∧ (360 : ℝ) / 5 = 72 ∧ (108 : ℝ) + 72 = 180 ∧
      stop (∠ (oglisce s r 5 k) (oglisce s r 5 (k + 1)) (oglisce s r 5 (k + 2))) = 108 := by
  rw [(kot_pravilnega s r hr 5 k (by norm_num)).1, (zunanji_kot s r hr 5 k (by norm_num)).1]; norm_num

/-- Predpostavka `petkotnik_zunanji` se da izpolniti. -/
example := petkotnik_zunanji 0 1 (by norm_num) 0

/-- Korak za korakom, korak 6: iz oglišča petkotnika gresta 5 − 3 = 2 diagonali, vseh je 5 · 2/2 = 5.
trditev: MAT-OS-8/veckotniki#petkotnik-diagonale
besedilo: »Diagonale iz oglišča: $5 - 3 = 2$; vseh diagonal $\dfrac{5 \cdot 2}{2} = 5$.« -/
theorem petkotnik_diagonale :
    (∀ v, (cycleGraph 5)ᶜ.degree v = 5 - 3) ∧ 5 - 3 = 2 ∧ #(cycleGraph 5)ᶜ.edgeFinset = 5 * 2 / 2 ∧ 5 * 2 / 2 = 5 :=
  ⟨fun v => diagonale_iz_oglisca 2 v, by norm_num, diagonale 5 (by norm_num), by norm_num⟩

/-- Korak za korakom (pravilni petkotnik): 5 − 2 = 3, 3 · 180 = 540, 540 : 5 = 108, 360 : 5 = 72,
108 + 72 = 180, 5 − 3 = 2, D_5 = 5 · 2/2 = 5.
trditev: MAT-OS-8/veckotniki#petkotnik
besedilo: »En notranji kot: $540^\circ : 5 = 108^\circ$.« -/
theorem petkotnik :
    5 - 2 = 3 ∧ (3:ℝ) * 180 = 540 ∧ (540:ℝ) / 5 = 108 ∧ alfa 5 = 108 ∧ alfa' 5 = 72 ∧
    (108:ℝ) + 72 = 180 ∧ 5 - 3 = 2 ∧ #(cycleGraph 5)ᶜ.edgeFinset = 5 * 2 / 2 := by
  refine ⟨by norm_num, by norm_num, by norm_num, ?_, ?_, by norm_num, by norm_num, ?_⟩
  · simp only [alfa, S]; norm_num
  · simp only [alfa']; norm_num
  · rw [diagonale 5 (by norm_num)]

/-- Korak za korakom, tabela pravilnih večkotnikov: (α, α') = (60, 120), (90, 90), (120, 60), (135, 45),
(144, 36) za n = 3, 4, 6, 8, 10; v vsaki vrstici je vsota 180.
trditev: MAT-OS-8/veckotniki#tabela-pravilnih
besedilo: »Opazi, da sta v vsaki vrstici kota skupaj $180^\circ$.« -/
theorem tabela_pravilnih :
    (alfa 3 = 60 ∧ alfa' 3 = 120) ∧ (alfa 4 = 90 ∧ alfa' 4 = 90) ∧ (alfa 6 = 120 ∧ alfa' 6 = 60) ∧
    (alfa 8 = 135 ∧ alfa' 8 = 45) ∧ (alfa 10 = 144 ∧ alfa' 10 = 36) := by
  simp only [alfa, alfa', S]; norm_num

/-- Bolj natančno: parov oglišč (povezav polnega grafa) je n(n − 1)/2, med njimi je n stranic, ostale so
diagonale: D_n = n(n − 1)/2 − n (n ≥ 3).
trditev: MAT-OS-8/veckotniki#diagonale-drugace
besedilo: »Med temi daljicami je $n$ stranic, ostale so diagonale« -/
theorem diagonale_drugace (m : ℕ) :
    #(⊤ : SimpleGraph (Fin (m + 3))).edgeFinset = (m + 3) * (m + 3 - 1) / 2 ∧
    #(cycleGraph (m + 3)).edgeFinset = m + 3 ∧
    #(cycleGraph (m + 3))ᶜ.edgeFinset = (m + 3) * (m + 3 - 1) / 2 - (m + 3) := by
  have h1 : #(⊤ : SimpleGraph (Fin (m + 3))).edgeFinset = (m + 3) * (m + 3 - 1) / 2 := by
    rw [card_edgeFinset_top_eq_card_choose_two, Fintype.card_fin, Nat.choose_two_right]
  refine ⟨h1, stranice m, ?_⟩
  have h2 := dvakrat_diagonale m
  have h3 : (m + 3) * (m + 3 - 1) = (m + 3) * m + 2 * (m + 3) := by
    rw [show m + 3 - 1 = m + 2 by omega]; ring
  rw [h3]
  omega

/-- Bolj natančno: n(n − 1)/2 − n = (n² − 3n)/2 = n(n − 3)/2 (računano v ℝ).
trditev: MAT-OS-8/veckotniki#diagonale-racun
besedilo: »\frac{n(n - 1)}{2} - n = \frac{n^2 - 3n}{2} = \frac{n(n - 3)}{2}« -/
theorem diagonale_racun (n : ℝ) : n * (n - 1) / 2 - n = (n ^ 2 - 3 * n) / 2 ∧
    (n ^ 2 - 3 * n) / 2 = n * (n - 3) / 2 := ⟨by ring, by ring⟩

/-! ## Preveri se -/

/-- Preveri se 1: vsota je (n − 2) · 180, ne n · 180 (razlika 360) in ne 360 (velja le za n = 4).
trditev: MAT-OS-8/veckotniki#preveri1
besedilo: »To je vsota notranjih kotov le pri štirikotniku« -/
theorem preveri1 (n : ℕ) : (n:ℝ) * 180 - S n = 360 ∧ (S n = 360 ↔ n = 4) := by
  refine ⟨by simp only [S]; ring, ?_⟩
  simp only [S]
  constructor
  · intro h; exact_mod_cast (show (n:ℝ) = 4 by linarith)
  · rintro rfl; norm_num

/-- Preveri se 4: α = 6 · 180/8 = 1080/8 = 135; napačni odgovori: 360/8 = 45 (zunanji kot), 1080 (vsota),
8 · 180/8 = 180.
trditev: MAT-OS-8/veckotniki#preveri4
besedilo: »$\alpha = \dfrac{6 \cdot 180^\circ}{8} = \dfrac{1080^\circ}{8} = 135^\circ$.« -/
theorem preveri4 :
    alfa 8 = 6 * 180 / 8 ∧ (6:ℝ) * 180 / 8 = 1080 / 8 ∧ (1080:ℝ) / 8 = 135 ∧ alfa' 8 = 45 ∧
    (180:ℝ) - 45 = 135 ∧ S 8 = 1080 ∧ (8:ℝ) * 180 / 8 = 180 := by
  refine ⟨?_, by norm_num, by norm_num, ?_, by norm_num, ?_, by norm_num⟩
  · simp only [alfa, S]; norm_num
  · simp only [alfa']; norm_num
  · simp only [S]; norm_num

/-- Preveri se 5: D_7 = 7 · 4/2 = 14; napačna odgovora 7 · 4 = 28 in 7 − 3 = 4.
trditev: MAT-OS-8/veckotniki#preveri5
besedilo: »$D_7 = \dfrac{7 \cdot 4}{2} = 14$.« -/
theorem preveri5 :
    #(cycleGraph 7)ᶜ.edgeFinset = 7 * 4 / 2 ∧ 7 * 4 / 2 = 14 ∧ 7 * 4 = 28 ∧ 7 - 3 = 4 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  rw [diagonale 7 (by norm_num)]

end Evklid.Lekcije.MAT_OS_8.Veckotniki
