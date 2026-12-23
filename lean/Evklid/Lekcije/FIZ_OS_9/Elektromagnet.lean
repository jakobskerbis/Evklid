/-
vir: content/lessons/FIZ-OS-9/elektromagnet.md
sha256: cc6fcb62c7ac7e150bca2dfa8c85eeed47a7047fec6c9a5577b9d151a0f07bb2
Model: število ovojev N je naravno število, tok I in upor R sta realni števili v A in Ω, enote so izpuščene. Pravilo lekcije »pri isti velikosti in istem jedru je polje
sorazmerno z N·I« je predpostavka modela: `polje k N I` = k·N·I s konstanto k > 0, ki pripada tuljavi in jedru; predznak I pove smer toka,
predznak polja pa smer polja. Število sponk je sorazmerno z zmnožkom N·I (konstanta q). Ohmov zakon je U = R·I z R > 0.
Ni v Leanu: poskusi (kompas, opilki, sponke) in samo pravilo o sorazmernosti polja kot izkustveno dejstvo, oblika silnic, pravilo desne roke, vloga železnega jedra in jekla,
indukcijska plošča, dvigalo, zgodovina, simulacija, navodila, izbira posode. »Približno« pri sponkah je v modelu natančna vrednost.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_9.Elektromagnet

/-- Polje tuljave z N ovoji in tokom I; k je odvisen od velikosti in jedra. -/
def polje (k : ℝ) (N : ℕ) (I : ℝ) : ℝ := k * (N * I)

/-- Močnejše polje pri istem k > 0 je isto kot večji zmnožek N·I.
pomozno -/
theorem primerjava {k : ℝ} (hk : 0 < k) (N M : ℕ) (I J : ℝ) : (polje k N I < polje k M J ↔ N * I < M * J) ∧
    (polje k N I = polje k M J ↔ N * I = M * J) := by
  unfold polje
  exact ⟨mul_lt_mul_iff_right₀ hk, mul_right_inj' hk.ne'⟩

/-! ## Razlaga -/

/-- Premisli: nasproten tok da nasprotno polje, zato se pola zamenjata.
trditev: FIZ-OS-9/elektromagnet#zamenjana-pola
besedilo: »Tok teče po ovojih v nasprotni smeri, zato tudi polje kaže v nasprotno smer« -/
theorem zamenjana_pola (k I : ℝ) (N : ℕ) : polje k N (-I) = -polje k N I := by unfold polje; ring

/-- 3. Tabela: sponke S = q·N·I. Iz prve vrstice (50 ovojev, 0,5 A, 4 sponke) sledijo druga, tretja in četrta; dvakratni tok ali dvakratno
število ovojev podvoji S, v drugi in tretji vrstici je N·I = 50.
trditev: FIZ-OS-9/elektromagnet#tabela-sponk
besedilo: »Ko se tok podvoji, se podvoji število sponk.« -/
theorem tabela_sponk (q : ℝ) (h : polje q 50 0.5 = 4) : polje q 50 1.0 = 8 ∧ polje q 100 0.5 = 8 ∧ polje q 100 1.0 = 16 ∧
    (∀ (N : ℕ) (I : ℝ), polje q N (2 * I) = 2 * polje q N I ∧ polje q (2 * N) I = 2 * polje q N I) ∧
    ((50 : ℕ) : ℝ) * 1.0 = 50 ∧ ((100 : ℕ) : ℝ) * 0.5 = 50 := by
  unfold polje at *
  push_cast at *
  refine ⟨by linarith, by linarith, by linarith, fun N I => ⟨by ring, by ring⟩, by norm_num, by norm_num⟩

example := tabela_sponk 0.16 (by norm_num [polje])

/-- Premisli: 200 ovojev in 0,5 A; konstanta q iz četrte vrstice tabele (100 ovojev, 1 A, 16 sponk).
trditev: FIZ-OS-9/elektromagnet#sestnajst
besedilo: »Približno $16$ sponk. Velja $200 \cdot 0{,}5 = 100$, kar je enako kot v četrti vrstici ($100 \cdot 1{,}0 = 100$).« -/
theorem sestnajst (q : ℝ) (h : polje q 100 1.0 = 16) : polje q 200 0.5 = 16 ∧ ((200 : ℕ) : ℝ) * 0.5 = 100 ∧ ((100 : ℕ) : ℝ) * 1.0 = 100 := by
  unfold polje at *
  push_cast at *
  refine ⟨by linarith, by norm_num, by norm_num⟩

example := sestnajst 0.16 (by norm_num [polje])

/-- 4. Večji tok (N > 0) ali več ovojev (I > 0) da pri istem k > 0 močnejše polje.
trditev: FIZ-OS-9/elektromagnet#vec-toka
besedilo: »če povečamo tok $I$,« -/
theorem vec_toka (k I J : ℝ) (N : ℕ) (hk : 0 < k) (hN : 0 < N) (h : I < J) : polje k N I < polje k N J :=
  (primerjava hk _ _ _ _).1.2 (mul_lt_mul_of_pos_left h (by exact_mod_cast hN))

example := vec_toka 1 0.5 1 50 (by norm_num) (by norm_num) (by norm_num)

/-- 4. Več ovojev.
trditev: FIZ-OS-9/elektromagnet#vec-ovojev
besedilo: »če povečamo število ovojev $N$,« -/
theorem vec_ovojev (k I : ℝ) (N M : ℕ) (hk : 0 < k) (hI : 0 < I) (h : N < M) : polje k N I < polje k M I :=
  (primerjava hk _ _ _ _).1.2 (mul_lt_mul_of_pos_right (by exact_mod_cast h) hI)

example := vec_ovojev 1 0.5 50 100 (by norm_num) (by norm_num) (by norm_num)

/-- 4. Enako močno polje pri istem k > 0 natanko tedaj, ko sta zmnožka enaka.
trditev: FIZ-OS-9/elektromagnet#enako-polje
besedilo: »$$N_1 \cdot I_1 = N_2 \cdot I_2$$« -/
theorem enako_polje (k I₁ I₂ : ℝ) (N₁ N₂ : ℕ) (hk : 0 < k) : polje k N₁ I₁ = polje k N₂ I₂ ↔ N₁ * I₁ = N₂ * I₂ :=
  (primerjava hk _ _ _ _).2

example := enako_polje 1 0.3 0.5 200 120 (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1: močnejši je tisti z večjim zmnožkom.
trditev: FIZ-OS-9/elektromagnet#vecji-zmnozek
besedilo: »Pri enakem jedru je močnejši elektromagnet z večjim $N \cdot I$.« -/
theorem vecji_zmnozek (k I J : ℝ) (N M : ℕ) (hk : 0 < k) : polje k N I < polje k M J ↔ N * I < M * J := (primerjava hk _ _ _ _).1

example := vecji_zmnozek 1 0.2 0.6 250 100 (by norm_num)

/-- Primer 1: Anin zmnožek.
trditev: FIZ-OS-9/elektromagnet#ana
besedilo: »Ana: $N_\mathrm{A} \cdot I_\mathrm{A} = 100 \cdot 0{,}6\,\mathrm{A} = 60\,\mathrm{A}$.« -/
theorem ana : ((100 : ℕ) : ℝ) * 0.6 = 60 := by norm_num

/-- Primer 1: Timov zmnožek.
trditev: FIZ-OS-9/elektromagnet#tim
besedilo: »Tim: $N_\mathrm{T} \cdot I_\mathrm{T} = 250 \cdot 0{,}2\,\mathrm{A} = 50\,\mathrm{A}$.« -/
theorem tim : ((250 : ℕ) : ℝ) * 0.2 = 50 := by norm_num

/-- Primer 1: več ovojev, a manjši zmnožek.
trditev: FIZ-OS-9/elektromagnet#tim-vec-ovojev
besedilo: »Tim ima več ovojev, a Ana ima toliko večji tok, da je njen zmnožek večji.« -/
theorem tim_vec_ovojev : 100 < 250 ∧ (0.2 : ℝ) < 0.6 ∧ ((250 : ℕ) : ℝ) * 0.2 < ((100 : ℕ) : ℝ) * 0.6 := by norm_num

/-- Primer 1, odgovor: isto jedro (isti k > 0).
trditev: FIZ-OS-9/elektromagnet#ana-odgovor
besedilo: »Odgovor: Anin elektromagnet je nekoliko močnejši.« -/
theorem ana_odgovor (k : ℝ) (hk : 0 < k) : polje k 250 0.2 < polje k 100 0.6 := (primerjava hk _ _ _ _).1.2 (by norm_num)

example := ana_odgovor 1 (by norm_num)

/-- Primer 2: obrnjena formula (N₂ ≠ 0).
trditev: FIZ-OS-9/elektromagnet#nova-tuljava-obrazec
besedilo: »$N_1 \cdot I_1 = N_2 \cdot I_2$, torej $I_2 = \dfrac{N_1 \cdot I_1}{N_2}$« -/
theorem nova_tuljava_obrazec (I₁ I₂ : ℝ) (N₁ N₂ : ℕ) (h : N₂ ≠ 0) : N₁ * I₁ = N₂ * I₂ ↔ I₂ = N₁ * I₁ / N₂ := by
  rw [eq_div_iff (Nat.cast_ne_zero.2 h), eq_comm, mul_comm (N₂ : ℝ)]

example := nova_tuljava_obrazec 0.3 0.5 200 120 (by norm_num)

/-- Primer 2: zmnožek prve tuljave.
trditev: FIZ-OS-9/elektromagnet#prva-tuljava
besedilo: »Prva tuljava: $N_1 \cdot I_1 = 200 \cdot 0{,}3\,\mathrm{A} = 60\,\mathrm{A}$.« -/
theorem prva_tuljava : ((200 : ℕ) : ℝ) * 0.3 = 60 := by norm_num

/-- Primer 2: tok nove tuljave z enakim poljem, natanko eden.
trditev: FIZ-OS-9/elektromagnet#nova-tuljava
besedilo: »$I_2 = \dfrac{60\,\mathrm{A}}{120} = 0{,}5\,\mathrm{A}$.« -/
theorem nova_tuljava (k I : ℝ) (hk : 0 < k) : (polje k 200 0.3 = polje k 120 I ↔ I = 60 / 120) ∧ (60 : ℝ) / 120 = 0.5 := by
  refine ⟨?_, by norm_num⟩
  rw [(primerjava hk _ _ _ _).2]; push_cast; constructor <;> intro h <;> linarith

example := nova_tuljava 1 0.5 (by norm_num)

/-- Primer 2: pri enakem zmnožku (I₁ > 0, 0 < N₂ < N₁) je tok manjše tuljave večji.
trditev: FIZ-OS-9/elektromagnet#manj-ovojev
besedilo: »Preverimo: ovojev je manj, zato mora biti tok večji, kar se ujema.« -/
theorem manj_ovojev (I₁ I₂ : ℝ) (N₁ N₂ : ℕ) (hI : 0 < I₁) (h0 : 0 < N₂) (h : N₂ < N₁) (e : N₁ * I₁ = N₂ * I₂) : I₁ < I₂ := by
  have a : (0 : ℝ) < N₂ := by exact_mod_cast h0
  have b : (N₂ : ℝ) < N₁ := by exact_mod_cast h
  have : (N₂ : ℝ) * I₁ < N₂ * I₂ := by rw [← e]; exact mul_lt_mul_of_pos_right b hI
  exact lt_of_mul_lt_mul_left this a.le

example := manj_ovojev 0.3 0.5 200 120 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/elektromagnet#nova-tuljava-odgovor
besedilo: »Odgovor: skozi novo tuljavo mora teči tok $0{,}5\,\mathrm{A}$.« -/
theorem nova_tuljava_odgovor (k I : ℝ) (hk : 0 < k) (h : polje k 200 0.3 = polje k 120 I) : I = 0.5 := by
  rw [(nova_tuljava k I hk).1.1 h]; norm_num

example := nova_tuljava_odgovor 1 0.5 (by norm_num) (by norm_num [polje])

/-- Primer 3: tok iz Ohmovega zakona U = R·I, 12 V in 40 Ω.
trditev: FIZ-OS-9/elektromagnet#ventil-tok
besedilo: »Toka ni v podatkih, zato ga najprej dobimo z Ohmovim zakonom: $I = \dfrac{12\,\mathrm{V}}{40\,\Omega} = 0{,}3\,\mathrm{A}$.« -/
theorem ventil_tok (I : ℝ) (ohm : 12 = 40 * I) : I = 12 / 40 ∧ (12 : ℝ) / 40 = 0.3 := ⟨by linarith, by norm_num⟩

example := ventil_tok 0.3 (by norm_num)

/-- Primer 3: zmnožek.
trditev: FIZ-OS-9/elektromagnet#ventil-zmnozek
besedilo: »Zmnožek: $N \cdot I = 600 \cdot 0{,}3\,\mathrm{A} = 180\,\mathrm{A}$.« -/
theorem ventil_zmnozek (I : ℝ) (ohm : 12 = 40 * I) : ((600 : ℕ) : ℝ) * I = 600 * 0.3 ∧ (600 : ℝ) * 0.3 = 180 := by
  refine ⟨?_, by norm_num⟩
  push_cast; linarith

example := ventil_zmnozek 0.3 (by norm_num)

/-- Primer 3, odgovor: pogoj N·I ≥ 150 je izpolnjen.
trditev: FIZ-OS-9/elektromagnet#ventil-odgovor
besedilo: »Odgovor: skozi tuljavo teče $0{,}3\,\mathrm{A}$, zmnožek je $180\,\mathrm{A}$, zato se ventil odpre.« -/
theorem ventil_odgovor (I : ℝ) (ohm : 12 = 40 * I) : I = 0.3 ∧ ((600 : ℕ) : ℝ) * I = 180 ∧ ((600 : ℕ) : ℝ) * I ≥ 150 := by
  push_cast; refine ⟨by linarith, by linarith, by linarith⟩

example := ventil_odgovor 0.3 (by norm_num)

/-- Primer 4: tok pri 9 V.
trditev: FIZ-OS-9/elektromagnet#ventil9-tok
besedilo: »Tok: $I = \dfrac{9\,\mathrm{V}}{40\,\Omega} = 0{,}225\,\mathrm{A}$.« -/
theorem ventil9_tok (I : ℝ) (ohm : 9 = 40 * I) : I = 9 / 40 ∧ (9 : ℝ) / 40 = 0.225 := ⟨by linarith, by norm_num⟩

example := ventil9_tok 0.225 (by norm_num)

/-- Primer 4: pogoj N·I ≥ 150 ni izpolnjen.
trditev: FIZ-OS-9/elektromagnet#ventil9
besedilo: »$N \cdot I = 600 \cdot 0{,}225\,\mathrm{A} = 135\,\mathrm{A}$. To je manj kot $150\,\mathrm{A}$, zato se ventil ne odpre.« -/
theorem ventil9 (I : ℝ) (ohm : 9 = 40 * I) : ((600 : ℕ) : ℝ) * I = 600 * 0.225 ∧ (600 : ℝ) * 0.225 = 135 ∧ ((600 : ℕ) : ℝ) * I < 150 ∧
    ¬ ((600 : ℕ) : ℝ) * I ≥ 150 := by
  push_cast
  refine ⟨by linarith, by norm_num, by linarith, by push Not; linarith⟩

example := ventil9 0.225 (by norm_num)

/-! ## Pogoste napake in povzetek -/

/-- Pogosta napaka: brez toka (I = 0) ni polja.
trditev: FIZ-OS-9/elektromagnet#brez-toka
besedilo: »Polje pa ustvarja tok: ko ga izklopiš, jedro iz mehkega železa izgubi magnetnost. Prav zato elektromagnet lahko vklapljamo in izklapljamo.« -/
theorem brez_toka (k I : ℝ) (N : ℕ) (hk : 0 < k) (hN : 0 < N) : polje k N I = 0 ↔ I = 0 := by
  unfold polje
  simp [hk.ne', hN.ne']

example := brez_toka 1 0 100 (by norm_num) (by norm_num)

/-- Pogosta napaka: upor žice je sorazmeren s številom ovojev (r > 0 na ovoj); pri isti napetosti U > 0 je tok večje tuljave manjši,
zmnožek N·I pa ostane enak, torej polje ni močnejše.
trditev: FIZ-OS-9/elektromagnet#vec-ovojev-ista-baterija
besedilo: »Več ovojev pomeni daljšo žico, ta pa ima večji upor, zato je pri isti napetosti tok manjši.« -/
theorem vec_ovojev_ista_baterija (r U I₁ I₂ : ℝ) (N₁ N₂ : ℕ) (hr : 0 < r) (hU : 0 < U) (h0 : 0 < N₁) (h : N₁ < N₂)
    (o₁ : U = r * N₁ * I₁) (o₂ : U = r * N₂ * I₂) : r * N₁ < r * N₂ ∧ I₂ < I₁ ∧ N₁ * I₁ = N₂ * I₂ := by
  have a : (0 : ℝ) < N₁ := by exact_mod_cast h0
  have b : (N₁ : ℝ) < N₂ := by exact_mod_cast h
  have c : r * N₁ < r * N₂ := mul_lt_mul_of_pos_left b hr
  have p : 0 < r * N₁ := by positivity
  have e₁ : I₁ = U / (r * N₁) := by rw [eq_div_iff p.ne']; linarith
  have e₂ : I₂ = U / (r * N₂) := by rw [eq_div_iff (p.trans c).ne']; linarith
  refine ⟨c, by rw [e₁, e₂]; exact div_lt_div_of_pos_left hU p c, mul_left_cancel₀ hr.ne' (by linarith)⟩

example := vec_ovojev_ista_baterija 0.1 6 0.6 0.3 100 200 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek: v modelu sorazmernosti je k-kratni zmnožek k-kratno polje; enako polje pri enakem zmnožku.
trditev: FIZ-OS-9/elektromagnet#povzetek-polje
besedilo: »Pri istem jedru in velikosti je polje približno sorazmerno z $N \cdot I$ (enota $\mathrm{A}$); enako polje: $N_1 \cdot I_1 = N_2 \cdot I_2$.« -/
theorem povzetek_polje (k I₁ I₂ q : ℝ) (N₁ N₂ : ℕ) (hk : 0 < k) : (N₂ * I₂ = q * (N₁ * I₁) → polje k N₂ I₂ = q * polje k N₁ I₁) ∧
    (polje k N₁ I₁ = polje k N₂ I₂ ↔ N₁ * I₁ = N₂ * I₂) := by
  refine ⟨fun h => ?_, (primerjava hk _ _ _ _).2⟩
  unfold polje; rw [h]; ring

example := (povzetek_polje 1 0.5 1 2 50 50 (by norm_num)).1 (by norm_num)

/-- Povzetek: tok iz Ohmovega zakona U = R·I (R > 0).
trditev: FIZ-OS-9/elektromagnet#povzetek-ohm
besedilo: »Če je dana napetost, tok najprej izračunaj z Ohmovim zakonom $I = \dfrac{U}{R}$.« -/
theorem povzetek_ohm (U R I : ℝ) (hR : 0 < R) : U = R * I ↔ I = U / R := by rw [eq_div_iff hR.ne', eq_comm, mul_comm]

example := povzetek_ohm 12 40 0.3 (by norm_num)

/-- Korak za korakom: večji zmnožek, enak zmnožek (isti k > 0).
trditev: FIZ-OS-9/elektromagnet#primerjaj
besedilo: »Primerjaj: večji zmnožek pomeni močnejše polje; enak zmnožek pomeni enako polje.« -/
theorem primerjaj (k I J : ℝ) (N M : ℕ) (hk : 0 < k) : (N * I < M * J → polje k N I < polje k M J) ∧ (N * I = M * J → polje k N I = polje k M J) :=
  ⟨(primerjava hk _ _ _ _).1.2, (primerjava hk _ _ _ _).2.2⟩

example := (primerjaj 1 0.2 0.6 250 100 (by norm_num)).1 (by norm_num)

/-- Korak za korakom: 80 ovojev in 40 ovojev, isto jedro (ista konstanta q).
trditev: FIZ-OS-9/elektromagnet#primer-80
besedilo: »Primer: $80$ ovojev in $0{,}5\,\mathrm{A}$ dasta $40\,\mathrm{A}$, prav toliko kot $40$ ovojev in $1\,\mathrm{A}$. Obe tuljavi na enakem jedru dvigneta približno enako število sponk.« -/
theorem primer_80 (q : ℝ) : ((80 : ℕ) : ℝ) * 0.5 = 40 ∧ ((40 : ℕ) : ℝ) * 1 = 40 ∧ polje q 80 0.5 = polje q 40 1 := by
  unfold polje; push_cast; refine ⟨by norm_num, by norm_num, by ring⟩

/-! ## Preveri se -/

/-- Kviz 2: dvakratni tok; 5 sponk pri 0,2 A pomeni 10 pri 0,4 A.
trditev: FIZ-OS-9/elektromagnet#kviz-podvojen-tok
besedilo: »Ko se tok podvoji, se podvoji $N \cdot I$, zato tuljava dvigne približno dvakrat več sponk.« -/
theorem kviz_podvojen_tok (q : ℝ) (N : ℕ) : (∀ I : ℝ, N * (2 * I) = 2 * (N * I) ∧ polje q N (2 * I) = 2 * polje q N I) ∧
    (polje q 100 0.2 = 5 → polje q 100 0.4 = 10) := by
  unfold polje; push_cast
  exact ⟨fun I => ⟨by ring, by ring⟩, fun h => by linarith⟩

example := (kviz_podvojen_tok 0.25 100).2 (by norm_num [polje])

/-- Kviz 4: samo podvojeni ovoji bi dali 18, tok pa se prepolovi.
trditev: FIZ-OS-9/elektromagnet#kviz-18
besedilo: »Upošteval si le, da se ovoji podvojijo. Tok pa se je prepolovil.« -/
theorem kviz_18 (q : ℝ) (h : polje q 150 0.4 = 9) : polje q 300 0.4 = 18 ∧ (0.2 : ℝ) = 0.4 / 2 ∧ polje q 300 0.2 ≠ 18 := by
  unfold polje at *; push_cast at *
  refine ⟨by linarith, by norm_num, fun k => by linarith⟩

example := kviz_18 0.15 (by norm_num [polje])

/-- Kviz 4: samo prepolovljeni tok bi dal 4,5 (celih sponk 4), ovojev pa je dvakrat več.
trditev: FIZ-OS-9/elektromagnet#kviz-4
besedilo: »Upošteval si le, da se tok prepolovi. Ovojev pa je dvakrat več.« -/
theorem kviz_4 (q : ℝ) (h : polje q 150 0.4 = 9) : ⌊polje q 150 0.2⌋ = 4 ∧ 300 = 2 * 150 ∧ polje q 300 0.2 = 9 := by
  unfold polje at *; push_cast at *
  refine ⟨?_, by norm_num, by linarith⟩
  rw [Int.floor_eq_iff]; push_cast; constructor <;> linarith

example := kviz_4 0.15 (by norm_num [polje])

/-- Kviz 4: enaka zmnožka, enako polje in 9 sponk.
trditev: FIZ-OS-9/elektromagnet#kviz-9
besedilo: »$150 \cdot 0{,}4 = 60$ in $300 \cdot 0{,}2 = 60$. Zmnožek $N \cdot I$ je enak, zato je polje približno enako.« -/
theorem kviz_9 (q : ℝ) (h : polje q 150 0.4 = 9) : ((150 : ℕ) : ℝ) * 0.4 = 60 ∧ ((300 : ℕ) : ℝ) * 0.2 = 60 ∧
    polje q 300 0.2 = polje q 150 0.4 ∧ polje q 300 0.2 = 9 := by
  unfold polje at *; push_cast at *
  refine ⟨by norm_num, by norm_num, by linarith, by linarith⟩

example := kviz_9 0.15 (by norm_num [polje])

/-- Kviz 5: 90 · 0,3 = 27 ne da pravega zmnožka.
trditev: FIZ-OS-9/elektromagnet#kviz-27
besedilo: »To je $90 \cdot 0{,}3$. Število ovojev dobiš z deljenjem: $N = \dfrac{90\,\mathrm{A}}{0{,}3\,\mathrm{A}}$.« -/
theorem kviz_27 (N : ℕ) : (90 : ℝ) * 0.3 = 27 ∧ ((27 : ℕ) : ℝ) * 0.3 ≠ 90 ∧ ((N : ℝ) * 0.3 = 90 ↔ (N : ℝ) = 90 / 0.3) := by
  refine ⟨by norm_num, by norm_num, by rw [eq_div_iff (by norm_num)]⟩

/-- Kviz 5: z 3 namesto 0,3 dobimo 30.
trditev: FIZ-OS-9/elektromagnet#kviz-30
besedilo: »Tako dobiš, če $0{,}3$ obravnavaš kot $3$. Pazi na decimalno vejico.« -/
theorem kviz_30 : (90 : ℝ) / 3 = 30 ∧ ((30 : ℕ) : ℝ) * 0.3 ≠ 90 := by norm_num

/-- Kviz 5: N·0,3 = 90 natanko pri N = 300.
trditev: FIZ-OS-9/elektromagnet#kviz-300
besedilo: »$N = \dfrac{90\,\mathrm{A}}{0{,}3\,\mathrm{A}} = 300$ ovojev.« -/
theorem kviz_300 (N : ℕ) : ((N : ℝ) * 0.3 = 90 ↔ N = 300) ∧ (90 : ℝ) / 0.3 = 300 := by
  refine ⟨?_, by norm_num⟩
  constructor
  · intro h
    have : (N : ℝ) = 300 := by linarith
    exact_mod_cast this
  · rintro rfl; norm_num

end Evklid.Lekcije.FIZ_OS_9.Elektromagnet
