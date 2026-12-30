/-
vir: content/lessons/FIZ-SS-4/atom.md
sha256: 8713f7a56070087c7f389f60f8e5d8f26c16ec1fd6dcfd050b9663f5ebf47d95
Model: energije so realna števila v eV, valovne dolžine v nm, `hc` = 1240 eV nm (kot v lekciji), J je 1 eV / (1,60·10⁻¹⁹). Nivo vodika je `E n` = −13,6/n²
(Bohrov model, privzet za n ≥ 1), ničla je prost elektron. Foton pri skoku odnese razliko nivojev (ohranitev energije), njegova valovna dolžina
je `lam W` = hc/W. `skoki` je množica energij fotonov vseh skokov med nivoji vodika. Vidna svetloba je med 380 in 750 nm. Pri zaokroženih vrednostih
so dokazane meje, ki ustrezajo zapisanim mestom (z natančnimi nivoji −13,6/n²).
Ni v Leanu: da atomi res imajo samo te energije, frekvenca cezija in definicija sekunde, izmerjene valovne dolžine in barve črt (meritve; dokazano, da se
model z njimi ujema), kje nastanejo absorpcijske in zvezni spektri, zasedenost nivoja n = 2, spektroskop, kinetična energija po ionizaciji, zakaj so
spektri elementov različni, natrijevi hlapi, zgodba o Balmerju in Bohru, simulacija.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_SS_4.Atom

open Filter Topology

/-! ## Osnove -/

/-- Energija n-tega nivoja vodika v eV. -/
noncomputable def E (n : ℕ) : ℝ := -(13.6 / (n : ℝ) ^ 2)
/-- Produkt Planckove konstante in hitrosti svetlobe v eV nm. -/
noncomputable def hc : ℝ := 1240
/-- Valovna dolžina fotona z energijo W (nm). -/
noncomputable def lam (W : ℝ) : ℝ := hc / W
/-- Elektronvolt v joulih. -/
noncomputable def eV : ℝ := 1.60 * 10 ^ (-19 : ℤ)
/-- Energije fotonov pri vseh skokih med nivojema k < n vodika. -/
def skoki : Set ℝ := {W | ∃ k n : ℕ, 1 ≤ k ∧ k < n ∧ W = E n - E k}
/-- Valovna dolžina je v vidnem delu spektra. -/
def vidna (l : ℝ) : Prop := 380 ≤ l ∧ l ≤ 750

/-- Natančne vrednosti prvih šestih nivojev.
pomozno -/
theorem nivoji : E 1 = -13.6 ∧ E 2 = -3.4 ∧ E 3 = -(68 / 45) ∧ E 4 = -0.85 ∧ E 5 = -0.544 ∧ E 6 = -(17 / 45) := by
  unfold E; norm_num

/-- Višji n pomeni višji nivo.
pomozno -/
theorem nivo_raste (k n : ℕ) (hk : 1 ≤ k) (h : k < n) : E k < E n := by
  have a : (0 : ℝ) < k := by exact_mod_cast hk
  have b : (k : ℝ) < n := by exact_mod_cast h
  unfold E
  have : 13.6 / (n : ℝ) ^ 2 < 13.6 / (k : ℝ) ^ 2 := by gcongr
  linarith

/-- pomozno -/
theorem nivo_neg (n : ℕ) (hn : 1 ≤ n) : E n < 0 := by
  have a : (0 : ℝ) < n := by exact_mod_cast hn
  unfold E; rw [neg_lt_zero]; positivity

/-- pomozno -/
theorem nivo_limita : Tendsto E atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => 13.6 / (n : ℝ) ^ 2) atTop (𝓝 0) := by
    apply Tendsto.const_div_atTop
    exact (tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop
  have h2 := h.neg
  rw [neg_zero] at h2
  exact h2

/-- Večja energija fotona pomeni krajšo valovno dolžino.
pomozno -/
theorem lam_pada (W W' : ℝ) (h : 0 < W) (h' : W < W') : lam W' < lam W := by
  unfold lam hc; gcongr

/-! ## Uvod in razlaga -/

/-- Uvod: napaka ure ene milijoninke sekunde pomeni 300 m.
trditev: FIZ-SS-4/atom#gps
besedilo: »je položaj napačen za $3{,}00\cdot10^{8}\,\mathrm{m/s} \cdot 10^{-6}\,\mathrm{s} = 300\,\mathrm{m}$« -/
theorem gps : (3.00 * 10 ^ 8 * 10 ^ (-6 : ℤ) : ℝ) = 300 := by norm_num

/-- Tabela: rdeča črta 656 nm.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-4/atom#rdeca-crta
besedilo: »| rdeča | $656$ | $1{,}89$ |« -/
theorem rdeca_crta : |hc / 656 - 1.89| < 0.005 := by rw [abs_lt, hc]; norm_num

/-- Tabela: modrozelena črta 486 nm.
trditev: FIZ-SS-4/atom#modrozelena-crta
besedilo: »| modrozelena | $486$ | $2{,}55$ |« -/
theorem modrozelena_crta : |hc / 486 - 2.55| < 0.005 := by rw [abs_lt, hc]; norm_num

/-- Tabela: modra črta 434 nm.
besedilo-kratko: vrstica tabele
trditev: FIZ-SS-4/atom#modra-crta
besedilo: »| modra | $434$ | $2{,}86$ |« -/
theorem modra_crta : |hc / 434 - 2.86| < 0.005 := by rw [abs_lt, hc]; norm_num

/-- Tabela: vijolična črta 410 nm.
trditev: FIZ-SS-4/atom#vijolicna-crta
besedilo: »| vijolična | $410$ | $3{,}02$ |« -/
theorem vijolicna_crta : |hc / 410 - 3.02| < 0.005 := by rw [abs_lt, hc]; norm_num

/-- Razlaga: vrednosti nivojev iz obrazca −13,6/n² (E₁, E₂, E₄ natanko, E₃, E₅, E₆ na stotinko).
trditev: FIZ-SS-4/atom#prvi-nivoji
besedilo: »$E_1 = -13{,}6\,\mathrm{eV}$, $E_2 = -3{,}40\,\mathrm{eV}$, $E_3 \approx -1{,}51\,\mathrm{eV}$, $E_4 = -0{,}85\,\mathrm{eV}$, $E_5 \approx -0{,}54\,\mathrm{eV}$ in $E_6 \approx -0{,}38\,\mathrm{eV}$« -/
theorem prvi_nivoji : E 1 = -13.6 ∧ E 2 = -3.40 ∧ |E 3 - -1.51| < 0.005 ∧ E 4 = -0.85 ∧ |E 5 - -0.54| < 0.005 ∧
    |E 6 - -0.38| < 0.005 := by
  obtain ⟨a, b, c, d, e, f⟩ := nivoji
  rw [a, b, c, d, e, f, abs_lt, abs_lt, abs_lt]; norm_num

/-- Razlaga: razlike do n = 2 so na stotinko 1,89; 2,55; 2,86; 3,02 in se ujemajo z energijami izmerjenih črt; vse štiri so skoki na n = 2.
trditev: FIZ-SS-4/atom#razlike-do-dva
besedilo: »Dobiš $1{,}89\,\mathrm{eV}$ in $2{,}55\,\mathrm{eV}$, točno energiji prvih dveh črt. Tudi $E_5 - E_2 \approx 2{,}86\,\mathrm{eV}$ in $E_6 - E_2 \approx 3{,}02\,\mathrm{eV}$ se ujemata. Vse štiri vidne črte so razlike med nekim višjim nivojem in nivojem $n = 2$.« -/
theorem razlike_do_dva : |E 3 - E 2 - 1.89| < 0.005 ∧ E 4 - E 2 = 2.55 ∧ |E 5 - E 2 - 2.86| < 0.005 ∧ |E 6 - E 2 - 3.02| < 0.005 ∧
    |lam (E 3 - E 2) - 656| < 0.5 ∧ |lam (E 4 - E 2) - 486| < 0.5 ∧ |lam (E 5 - E 2) - 434| < 0.5 ∧ |lam (E 6 - E 2) - 410| < 0.5 := by
  obtain ⟨-, b, c, d, e, f⟩ := nivoji
  rw [b, c, d, e, f]; simp only [abs_lt, lam, hc]; norm_num

/-- Razlaga: foton odnese vso razliko (E_z = E_k + W), njegova energija je hc/λ in c = λν: zato je hν = E_z − E_k.
trditev: FIZ-SS-4/atom#energija-fotona
besedilo: »$$h\nu = E_z - E_k$$« -/
theorem energija_fotona (h c nu l Ez Ek W : ℝ) (hl : 0 < l) (hval : c = l * nu) (hW : W = h * c / l) (hohr : Ez = Ek + W) :
    h * nu = Ez - Ek := by
  rw [hohr, hW, hval]; field_simp; ring

example := energija_fotona 1 1 1 1 1 0 1 one_pos (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga (premisli): razlika do n = 2 je pri vsakem nivoju manjša od 3,40 eV in se tej meji poljubno približa; mejna valovna dolžina je približno
365 nm.
trditev: FIZ-SS-4/atom#meja-serije
besedilo: »Ne. Najvišji nivo je blizu $0$, zato je največja možna razlika do $n = 2$ ravno $0 - (-3{,}40\,\mathrm{eV}) = 3{,}40\,\mathrm{eV}$. Črte se proti tej meji zgoščujejo, mejna valovna dolžina je približno $365\,\mathrm{nm}$.« -/
theorem meja_serije : (∀ n, 2 < n → E n - E 2 < 3.40) ∧ Tendsto (fun n => E n - E 2) atTop (𝓝 (0 - -3.40)) ∧ (0 - -3.40 : ℝ) = 3.40 ∧
    Tendsto (fun n => lam (E n - E 2)) atTop (𝓝 (lam 3.40)) ∧ |lam 3.40 - 365| < 0.5 := by
  have b := nivoji.2.1
  have t : Tendsto (fun n => E n - E 2) atTop (𝓝 (0 - -3.40)) := by
    have := nivo_limita.sub_const (E 2)
    rwa [show (0 - E 2 : ℝ) = 0 - -3.40 by rw [b]; norm_num] at this
  refine ⟨fun n hn => ?_, t, by norm_num, ?_, by rw [abs_lt, lam, hc]; norm_num⟩
  · have := nivo_neg n (by omega); rw [b]; linarith
  · have := (tendsto_const_nhds (x := hc)).div t (by norm_num)
    rwa [show (0 - -3.40 : ℝ) = 3.40 by norm_num] at this

example := meja_serije.1 3 (by norm_num)

/-- Razlaga: vsi nivoji so negativni; od osnovnega stanja (najnižji nivo n = 1) do prostega elektrona (energija 0) je 13,6 eV.
trditev: FIZ-SS-4/atom#ionizacijska-energija
besedilo: »Da elektron iz osnovnega stanja odtrgamo, potrebujemo $13{,}6\,\mathrm{eV}$; to je **ionizacijska energija** vodika.« -/
theorem ionizacijska_energija : 0 - E 1 = 13.6 ∧ ∀ n, 1 ≤ n → E 1 ≤ E n ∧ E n < 0 := by
  refine ⟨by rw [nivoji.1]; norm_num, fun n hn => ⟨?_, nivo_neg n hn⟩⟩
  rcases hn.eq_or_lt with rfl | h
  · exact le_rfl
  · exact (nivo_raste 1 n le_rfl h).le

example := ionizacijska_energija.2 2 (by norm_num)

/-- Razlaga: −0,85 > −3,40 in večji n pomeni višji nivo.
trditev: FIZ-SS-4/atom#visji-nivo
besedilo: »$-0{,}85\,\mathrm{eV}$ je *več* kot $-3{,}40\,\mathrm{eV}$. Večji $n$ pomeni višji nivo.« -/
theorem visji_nivo : (-0.85 : ℝ) > -3.40 ∧ ∀ k n : ℕ, 1 ≤ k → k < n → E k < E n := ⟨by norm_num, nivo_raste⟩

example := visji_nivo.2 1 2 le_rfl (by norm_num)

/-- Razlaga (premisli): foton, ki dvigne elektron z E_k na E_z (E_k + W = E_z), ima isto energijo in valovno dolžino kot foton, izsevan pri padcu z
E_z na E_k (E_z = E_k + W').
trditev: FIZ-SS-4/atom#iste-crte
besedilo: »Pri emisiji elektron pade z $E_z$ na $E_k$ in odda foton $E_z - E_k$, pri absorpciji isti foton dvigne elektron z $E_k$ na $E_z$. Razlika energij je ista, zato tudi valovna dolžina.« -/
theorem iste_crte (Ez Ek W W' : ℝ) (abs : Ek + W = Ez) (emis : Ez = Ek + W') : W' = Ez - Ek ∧ W = W' ∧ lam W = lam W' := by
  have : W = W' := by linarith
  exact ⟨by linarith, this, by rw [this]⟩

example := iste_crte 1 0 1 1 (by norm_num) (by norm_num)

/-! ## Rešeni primeri -/

/-- Primer 1: energija fotona in valovna dolžina: iz W = hc/λ sledi λ = hc/W.
trditev: FIZ-SS-4/atom#primer1-obrazca
besedilo: »$W_f = E_z - E_k$, $\quad \lambda = \dfrac{hc}{W_f}$« -/
theorem primer1_obrazca (Ez Ek W l : ℝ) (hl : 0 < l) (hW : 0 < W) (hohr : Ez = Ek + W) : W = Ez - Ek ∧ (W = hc / l ↔ l = hc / W) := by
  refine ⟨by linarith, ?_⟩
  rw [eq_div_iff hl.ne', eq_div_iff hW.ne', mul_comm]

example := primer1_obrazca 1 0 1 1 one_pos one_pos (by norm_num)

/-- Primer 1, korak 1: razlika nivojev 4 in 2.
trditev: FIZ-SS-4/atom#primer1-energija
besedilo: »Energija fotona je razlika nivojev, ker foton odnese vso energijo, ki jo elektron izgubi: $W_f = -0{,}85\,\mathrm{eV} - (-3{,}40\,\mathrm{eV}) = 2{,}55\,\mathrm{eV}$.« -/
theorem primer1_energija : E 4 - E 2 = -0.85 - -3.40 ∧ (-0.85 - -3.40 : ℝ) = 2.55 := by
  rw [nivoji.2.1, nivoji.2.2.2.1]; norm_num

/-- Primer 1, korak 2: 1240/2,55 = 486 (na celo).
trditev: FIZ-SS-4/atom#primer1-valovna-dolzina
besedilo: »Valovna dolžina: $\lambda = \dfrac{1240}{2{,}55} \approx 486$, torej $486\,\mathrm{nm}$.« -/
theorem primer1_valovna_dolzina : |lam 2.55 - 486| < 0.5 := by rw [abs_lt, lam, hc]; norm_num

/-- Primer 1, odgovor.
trditev: FIZ-SS-4/atom#primer1-odgovor
besedilo: »foton ima $2{,}55\,\mathrm{eV}$ in valovno dolžino $486\,\mathrm{nm}$« -/
theorem primer1_odgovor : E 4 - E 2 = 2.55 ∧ |lam (E 4 - E 2) - 486| < 0.5 := ⟨razlike_do_dva.2.1, razlike_do_dva.2.2.2.2.2.1⟩

/-- Primer 2: energija fotona z valovno dolžino λ in razlika nivojev sta enaki.
trditev: FIZ-SS-4/atom#primer2-obrazec
besedilo: »$\Delta E = W_f = \dfrac{hc}{\lambda}$« -/
theorem primer2_obrazec (Ez Ek W l : ℝ) (hW : W = hc / l) (hohr : Ez = Ek + W) : Ez - Ek = W ∧ W = hc / l := ⟨by linarith, hW⟩

example := primer2_obrazec (hc / 1) 0 (hc / 1) 1 rfl (by norm_num)

/-- Primer 2, korak 1: 1240/589 = 2,11 (na stotinko).
trditev: FIZ-SS-4/atom#primer2-energija
besedilo: »Razlika nivojev je enaka energiji izsevanega fotona: $\Delta E = \dfrac{1240}{589} \approx 2{,}11$, torej $2{,}11\,\mathrm{eV}$.« -/
theorem primer2_energija (Ez Ek W : ℝ) (hW : W = hc / 589) (hohr : Ez = Ek + W) : Ez - Ek = hc / 589 ∧ |Ez - Ek - 2.11| < 0.005 := by
  have : Ez - Ek = hc / 589 := by linarith
  refine ⟨this, ?_⟩; rw [this, abs_lt, hc]; norm_num

example := primer2_energija (hc / 589) 0 _ rfl (by norm_num)

/-- Primer 2, korak 2: pretvorba v joule (na tri mesta).
trditev: FIZ-SS-4/atom#primer2-jouli
besedilo: »V joulih: $2{,}11 \cdot 1{,}60\cdot10^{-19} \approx 3{,}38\cdot10^{-19}$, torej $3{,}38\cdot10^{-19}\,\mathrm{J}$.« -/
theorem primer2_jouli : |2.11 * eV - 3.38 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) := by rw [abs_lt, eV]; norm_num

/-- Primer 2, odgovor: razlika nivojev v eV (na stotinko) in v J, pretvorjena iz zaokrožene vrednosti 2,11 eV kot v koraku 2.
trditev: FIZ-SS-4/atom#primer2-odgovor
besedilo: »nivoja se razlikujeta za $2{,}11\,\mathrm{eV}$ ($3{,}38\cdot10^{-19}\,\mathrm{J}$)« -/
theorem primer2_odgovor : |hc / 589 - 2.11| < 0.005 ∧ |2.11 * eV - 3.38 * 10 ^ (-19 : ℤ)| < 0.005 * 10 ^ (-19 : ℤ) :=
  ⟨by rw [abs_lt, hc]; norm_num, primer2_jouli⟩

/-- Primer 3: skok 1 → 2 je najmanjši možni skok navzgor iz osnovnega stanja; energija fotona je hc/λ.
trditev: FIZ-SS-4/atom#primer3-najmanjsi-skok
besedilo: »$W_f = E_2 - E_1$ (najmanjši možni skok navzgor), $\quad W_f = \dfrac{hc}{\lambda}$« -/
theorem primer3_najmanjsi_skok : IsLeast {W | ∃ n : ℕ, 1 < n ∧ W = E n - E 1} (E 2 - E 1) ∧
    ∀ W l : ℝ, 0 < l → (W * l = hc ↔ W = hc / l) := by
  refine ⟨⟨⟨2, by norm_num, rfl⟩, ?_⟩, fun W l hl => by rw [eq_div_iff hl.ne']⟩
  rintro W ⟨n, hn, rfl⟩
  rcases (show 2 ≤ n from hn).eq_or_lt with rfl | h
  · exact le_rfl
  · linarith [nivo_raste 2 n (by norm_num) h]

example := primer3_najmanjsi_skok.2 1 1 one_pos

/-- Primer 3, korak 1: 10,2 eV.
trditev: FIZ-SS-4/atom#primer3-skok
besedilo: »Najmanjša energija, ki vzbudi atom, je skok na najbližji nivo: $E_2 - E_1 = -3{,}40\,\mathrm{eV} - (-13{,}6\,\mathrm{eV}) = 10{,}2\,\mathrm{eV}$.« -/
theorem primer3_skok : IsLeast {W | ∃ n : ℕ, 1 < n ∧ W = E n - E 1} (E 2 - E 1) ∧ E 2 - E 1 = -3.40 - -13.6 ∧ E 2 - E 1 = 10.2 := by
  refine ⟨primer3_najmanjsi_skok.1, ?_⟩; rw [nivoji.1, nivoji.2.1]; norm_num

/-- Primer 3, korak 2: med fotoni zaslona (400 do 700 nm) ima največjo energijo tisti s 400 nm, natanko 3,10 eV.
trditev: FIZ-SS-4/atom#primer3-zaslon
besedilo: »Največjo energijo ima foton z najkrajšo valovno dolžino: $W_f = \dfrac{1240}{400} = 3{,}10$, torej $3{,}10\,\mathrm{eV}$.« -/
theorem primer3_zaslon : (∀ l : ℝ, 400 ≤ l → l ≤ 700 → hc / l ≤ hc / 400) ∧ hc / 400 = 3.10 := by
  refine ⟨fun l h _ => ?_, by norm_num [hc]⟩
  unfold hc; gcongr

example := primer3_zaslon.1 500 (by norm_num) (by norm_num)

/-- Primer 3 (premisli): noben foton zaslona (tudi z daljšo valovno dolžino) nima energije nobenega skoka iz osnovnega stanja; potreben je foton s
122 nm (na celo), kar ni vidna svetloba.
trditev: FIZ-SS-4/atom#primer3-odgovor
besedilo: »$3{,}10\,\mathrm{eV} < 10{,}2\,\mathrm{eV}$, zato svetloba zaslona vodika v osnovnem stanju ne vzbudi; fotoni s še daljšo valovno dolžino imajo še manj energije. Potreben foton ima $\lambda = \dfrac{1240\,\mathrm{eV\,nm}}{10{,}2\,\mathrm{eV}} \approx 122\,\mathrm{nm}$, to je ultravijolična svetloba.« -/
theorem primer3_odgovor : (3.10 : ℝ) < 10.2 ∧ (∀ l : ℝ, 400 ≤ l → ∀ n : ℕ, 1 < n → hc / l < E n - E 1) ∧
    lam 10.2 = 1240 / 10.2 ∧ |lam 10.2 - 122| < 0.5 ∧ lam 10.2 < 380 := by
  refine ⟨by norm_num, fun l h n hn => ?_, rfl, by rw [abs_lt, lam, hc]; norm_num, by rw [lam, hc]; norm_num⟩
  have a := primer3_najmanjsi_skok.1.2 ⟨n, hn, rfl⟩
  rw [primer3_skok.2.2] at a
  have b : hc / l ≤ hc / 400 := by unfold hc; gcongr
  rw [primer3_zaslon.2] at b; linarith

example := primer3_odgovor.2.1 500 (by norm_num) 2 (by norm_num)

/-! ## Pogoste napake -/

/-- Pogosta napaka: 2,00 eV ni razlika nobenih dveh nivojev vodika, zato takega fotona vodik ne absorbira.
trditev: FIZ-SS-4/atom#foton-dva-ev
besedilo: »Pri prehodu med nivoji mora biti energija fotona *točno* enaka razliki nivojev; foton z $2{,}00\,\mathrm{eV}$ gre skozi vodik neovirano« -/
theorem foton_dva_ev : (2.00 : ℝ) ∉ skoki := by
  rintro ⟨k, n, hk, hn, h⟩
  have n0 := nivo_neg n (by omega)
  have b := nivoji
  rcases (show k = 1 ∨ k = 2 ∨ 3 ≤ k by omega) with rfl | rfl | h3
  · have := primer3_najmanjsi_skok.1.2 ⟨n, hn, rfl⟩
    rw [primer3_skok.2.2] at this; linarith
  · rcases (show n = 3 ∨ n = 4 ∨ 4 < n by omega) with rfl | rfl | h4
    · rw [b.2.1, b.2.2.1] at h; norm_num at h
    · rw [b.2.1, b.2.2.2.1] at h; norm_num at h
    · have := nivo_raste 4 n (by norm_num) h4
      rw [b.2.2.2.1] at this; rw [b.2.1] at h; linarith
  · have : E 3 ≤ E k := by
      rcases h3.eq_or_lt with rfl | h'
      · exact le_rfl
      · exact (nivo_raste 3 k (by norm_num) h').le
    rw [b.2.2.1] at this; linarith

/-- Pogosta napaka: iz enega nivoja (3,40 eV) dobiš 365 nm namesto pravih 656 nm iz razlike 1,89 eV (na celo).
trditev: FIZ-SS-4/atom#napaka-en-nivo
besedilo: »**Valovna dolžina iz energije enega nivoja.** Kdor računa $\lambda = \dfrac{1240}{3{,}40}$ za prehod $3 \to 2$, pozabi, da foton odnese *razliko*. Pravilno je $\dfrac{1240}{1{,}89} \approx 656\,\mathrm{nm}$.« -/
theorem napaka_en_nivo : |lam 3.40 - 365| < 0.5 ∧ |lam 1.89 - 656| < 0.5 ∧ |lam (E 3 - E 2) - 656| < 0.5 ∧ lam 3.40 ≠ lam (E 3 - E 2) := by
  have c := razlike_do_dva.2.2.2.2.1
  have a : |lam 3.40 - 365| < 0.5 := by rw [abs_lt, lam, hc]; norm_num
  refine ⟨a, by rw [abs_lt, lam, hc]; norm_num, c, fun h => ?_⟩
  rw [← h, abs_lt] at c; rw [abs_lt] at a; linarith [a.2, c.1]

/-- Pogosta napaka: −0,85 je večje od −3,40; višji n pomeni višji nivo in manjšo razdaljo do ničle.
trditev: FIZ-SS-4/atom#napaka-primerjava
besedilo: »je $-0{,}85\,\mathrm{eV}$ večja energija. Višji $n$ pomeni višji nivo, bližje ničli.« -/
theorem napaka_primerjava (k n : ℕ) (hk : 1 ≤ k) (h : k < n) : (-3.40 : ℝ) < -0.85 ∧ E k < E n ∧ |E n| < |E k| := by
  have a := nivo_raste k n hk h
  refine ⟨by norm_num, a, ?_⟩
  rw [abs_of_neg (nivo_neg k hk), abs_of_neg (nivo_neg n (by omega))]; linarith

example := napaka_primerjava 1 2 le_rfl (by norm_num)

/-- Pogosta napaka: večja energija pomeni krajšo λ; skok 2 → 1 (10,2 eV) ima λ pod 380 nm, 3 → 2 (1,89 eV na stotinko) pa 656 nm.
trditev: FIZ-SS-4/atom#vecji-skok
besedilo: »Večji skok da več energije in zato *krajšo* valovno dolžino. Skok $2 \to 1$ ($10{,}2\,\mathrm{eV}$) je ultravijoličen, $3 \to 2$ ($1{,}89\,\mathrm{eV}$) pa rdeč.« -/
theorem vecji_skok (W W' : ℝ) (h : 0 < W) (h' : W < W') : lam W' < lam W ∧ E 2 - E 1 = 10.2 ∧ lam (E 2 - E 1) < 380 ∧
    |E 3 - E 2 - 1.89| < 0.005 ∧ |lam (E 3 - E 2) - 656| < 0.5 := by
  refine ⟨lam_pada W W' h h', primer3_skok.2.2, ?_, razlike_do_dva.1, razlike_do_dva.2.2.2.2.1⟩
  rw [primer3_skok.2.2]; exact primer3_odgovor.2.2.2.2

example := vecji_skok 1 2 one_pos (by norm_num)

/-! ## Povzetek -/

/-- Povzetek: energija med zaporednima nivojema ni dovoljena.
trditev: FIZ-SS-4/atom#povzetek-nivoji
besedilo: »Elektron v atomu ima lahko le določene energije, energijske nivoje; za vodik $E_n = -\dfrac{13{,}6\,\mathrm{eV}}{n^2}$.« -/
theorem povzetek_nivoji (n : ℕ) (_hn : 1 ≤ n) : E n = -(13.6 / (n : ℝ) ^ 2) ∧ ∀ W, E n < W → W < E (n + 1) → ∀ m, 1 ≤ m → E m ≠ W := by
  refine ⟨rfl, fun W h1 h2 m hm e => ?_⟩
  rcases lt_trichotomy m n with h | rfl | h
  · linarith [nivo_raste m n hm h]
  · linarith
  · rcases (show n + 1 ≤ m from h).eq_or_lt with rfl | h'
    · linarith
    · linarith [nivo_raste (n + 1) m (by omega) h']

example := (povzetek_nivoji 1 le_rfl).2 (-10) (by rw [nivoji.1]; norm_num) (by rw [nivoji.2.1]; norm_num) 2 (by norm_num)

/-- Povzetek: pri skoku navzdol (E_z = E_k + W) in navzgor (E_k + W = E_z) velja ista enačba hν = E_z − E_k.
trditev: FIZ-SS-4/atom#povzetek-skok
besedilo: »Pri skoku navzdol atom izseva foton, pri skoku navzgor ga absorbira: $h\nu = E_z - E_k$.« -/
theorem povzetek_skok (h nu Ez Ek : ℝ) : (Ez = Ek + h * nu ↔ h * nu = Ez - Ek) ∧ (Ek + h * nu = Ez ↔ h * nu = Ez - Ek) := by
  constructor <;> constructor <;> intro <;> linarith

/-- Povzetek: ionizacijska energija iz osnovnega stanja.
trditev: FIZ-SS-4/atom#povzetek-ionizacija
besedilo: »ionizacijska energija vodika je $13{,}6\,\mathrm{eV}$.« -/
theorem povzetek_ionizacija : 0 - E 1 = 13.6 := ionizacijska_energija.1

/-- Povzetek: vidni skoki na n = 2 (n = 3, 4, 5, 6) dajo na celo 656, 486, 434 in 410 nm.
trditev: FIZ-SS-4/atom#povzetek-balmer
besedilo: »končajo na $n = 2$: $656$, $486$, $434$ in $410\,\mathrm{nm}$.« -/
theorem povzetek_balmer : |lam (E 3 - E 2) - 656| < 0.5 ∧ |lam (E 4 - E 2) - 486| < 0.5 ∧ |lam (E 5 - E 2) - 434| < 0.5 ∧
    |lam (E 6 - E 2) - 410| < 0.5 := razlike_do_dva.2.2.2.2

/-! ## Korak za korakom: skoki z nivoja 4 -/

/-- Korak 1: nivoji.
trditev: FIZ-SS-4/atom#korak-nivoji
besedilo: »$E_4 = -0{,}85\,\mathrm{eV}$, $E_3 = -1{,}51\,\mathrm{eV}$, $E_2 = -3{,}40\,\mathrm{eV}$, $E_1 = -13{,}6\,\mathrm{eV}$.« -/
theorem korak_nivoji : E 4 = -0.85 ∧ |E 3 - -1.51| < 0.005 ∧ E 2 = -3.40 ∧ E 1 = -13.6 :=
  ⟨prvi_nivoji.2.2.2.1, prvi_nivoji.2.2.1, prvi_nivoji.2.1, prvi_nivoji.1⟩

/-- Vsi skoki navzdol med nivoji 1 do 4. -/
def skokiOd4 : Finset (ℕ × ℕ) := (Finset.Icc 1 4 ×ˢ Finset.Icc 1 4).filter fun p => p.2 < p.1

/-- Korak 2: skoki navzdol z nivojev do 4 so natanko ti, šest jih je.
trditev: FIZ-SS-4/atom#sest-crt
besedilo: »$4 \to 3$, $4 \to 2$, $4 \to 1$, $3 \to 2$, $3 \to 1$, $2 \to 1$. To je šest črt.« -/
theorem sest_crt : skokiOd4 = {(4, 3), (4, 2), (4, 1), (3, 2), (3, 1), (2, 1)} ∧ skokiOd4.card = 6 := by
  have : skokiOd4 = {(4, 3), (4, 2), (4, 1), (3, 2), (3, 1), (2, 1)} := by unfold skokiOd4; decide
  exact ⟨this, by rw [this]; decide⟩

/-- Korak 3: razlike (na stotinko oziroma natanko).
trditev: FIZ-SS-4/atom#korak-razlike
besedilo: »$0{,}66$; $2{,}55$; $12{,}75$; $1{,}89$; $12{,}09$ in $10{,}2\,\mathrm{eV}$.« -/
theorem korak_razlike : |E 4 - E 3 - 0.66| < 0.005 ∧ E 4 - E 2 = 2.55 ∧ E 4 - E 1 = 12.75 ∧ |E 3 - E 2 - 1.89| < 0.005 ∧
    |E 3 - E 1 - 12.09| < 0.005 ∧ E 2 - E 1 = 10.2 := by
  obtain ⟨a, b, c, d, -, -⟩ := nivoji
  rw [a, b, c, d]; simp only [abs_lt]; norm_num

/-- Korak 4: valovne dolžine (1880 na desetice, ostale na celo).
trditev: FIZ-SS-4/atom#korak-valovne-dolzine
besedilo: »Z vsako deli $1240\,\mathrm{eV\,nm}$: približno $1880$, $486$, $97$, $656$, $103$ in $122\,\mathrm{nm}$.« -/
theorem korak_valovne_dolzine : |lam (E 4 - E 3) - 1880| < 5 ∧ |lam (E 4 - E 2) - 486| < 0.5 ∧ |lam (E 4 - E 1) - 97| < 0.5 ∧
    |lam (E 3 - E 2) - 656| < 0.5 ∧ |lam (E 3 - E 1) - 103| < 0.5 ∧ |lam (E 2 - E 1) - 122| < 0.5 := by
  obtain ⟨a, b, c, d, -, -⟩ := nivoji
  rw [a, b, c, d]; simp only [abs_lt, lam, hc]; norm_num

/-- Korak 5: med šestimi sta vidna natanko skoka 4 → 2 in 3 → 2; 4 → 3 je nad 750 nm (infrardeč), preostali trije so pod 380 nm (ultravijolični).
trditev: FIZ-SS-4/atom#korak-vidni
besedilo: »vidni sta le $486\,\mathrm{nm}$ in $656\,\mathrm{nm}$. Črta pri $1880\,\mathrm{nm}$ je infrardeča, preostale tri so ultravijolične.« -/
theorem korak_vidni : (∀ p ∈ skokiOd4, vidna (lam (E p.1 - E p.2)) ↔ p = (4, 2) ∨ p = (3, 2)) ∧ 750 < lam (E 4 - E 3) ∧
    lam (E 4 - E 1) < 380 ∧ lam (E 3 - E 1) < 380 ∧ lam (E 2 - E 1) < 380 := by
  obtain ⟨a, b, c, d, -, -⟩ := nivoji
  constructor
  · rw [sest_crt.1]
    intro p hp
    simp only [Finset.mem_insert, Finset.mem_singleton] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [a, b, c, d, vidna, lam, hc] <;> norm_num
  · rw [a, b, c, d]; simp only [lam, hc]; norm_num

example := korak_vidni.1 (4, 2) (by rw [sest_crt.1]; decide)

/-- Pravilo: med skoki z nivoja 4 ima največji (4 → 1) najkrajšo valovno dolžino; splošno večja energija da krajšo.
trditev: FIZ-SS-4/atom#najvecji-skok
besedilo: »največji skok da najkrajšo valovno dolžino.« -/
theorem najvecji_skok : (∀ p ∈ skokiOd4, lam (E 4 - E 1) ≤ lam (E p.1 - E p.2) ∧ E p.1 - E p.2 ≤ E 4 - E 1) ∧
    ∀ W W', 0 < W → W < W' → lam W' < lam W := by
  obtain ⟨a, b, c, d, -, -⟩ := nivoji
  refine ⟨?_, lam_pada⟩
  rw [sest_crt.1]
  intro p hp
  simp only [Finset.mem_insert, Finset.mem_singleton] at hp
  rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;> simp only [a, b, c, d, lam, hc] <;> norm_num

example := najvecji_skok.2 1 2 one_pos (by norm_num)

/-! ## Balmerjeva formula -/

/-- Iz Bohrovih nivojev sledi λ = (hc/3,40)·n²/(n² − 4) za skok z n > 2 na 2.
pomozno -/
theorem balmer_iz_bohra (n : ℕ) (hn : 2 < n) : lam (E n - E 2) = hc / 3.40 * ((n : ℝ) ^ 2 / ((n : ℝ) ^ 2 - 4)) := by
  have h : (2 : ℝ) < n := by exact_mod_cast hn
  have h1 : (0 : ℝ) < (n : ℝ) ^ 2 - 4 := by nlinarith
  have h2 : E n - E 2 = 3.40 * (((n : ℝ) ^ 2 - 4) / (n : ℝ) ^ 2) := by
    rw [nivoji.2.1, E]; field_simp; ring
  rw [lam, h2]; field_simp

/-- Zgodba: Balmerjeva formula s 364,6 nm se pri vsakem n > 2 ujema z Bohrovim modelom (hc = 1240) na manj kot 0,03 %.
trditev: FIZ-SS-4/atom#balmerjeva-formula
besedilo: »$$\lambda = 364{,}6\,\mathrm{nm} \cdot \frac{n^2}{n^2 - 4}$$« -/
theorem balmerjeva_formula (n : ℕ) (hn : 2 < n) :
    |lam (E n - E 2) - 364.6 * ((n : ℝ) ^ 2 / ((n : ℝ) ^ 2 - 4))| < 0.0003 * (364.6 * ((n : ℝ) ^ 2 / ((n : ℝ) ^ 2 - 4))) := by
  have h : (2 : ℝ) < n := by exact_mod_cast hn
  have h1 : (0 : ℝ) < (n : ℝ) ^ 2 - 4 := by nlinarith
  have h2 : 0 < (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 - 4) := by positivity
  rw [balmer_iz_bohra n hn, hc]
  generalize (n : ℝ) ^ 2 / ((n : ℝ) ^ 2 - 4) = q at *
  rw [abs_lt]; constructor <;> norm_num <;> linarith

example := balmerjeva_formula 3 (by norm_num)

/-- Zgodba: formula da 656 nm pri n = 3 in 486 nm pri n = 4 (na celo).
trditev: FIZ-SS-4/atom#balmer-vrednosti
besedilo: »Za $n = 3$ da $656\,\mathrm{nm}$, za $n = 4$ pa $486\,\mathrm{nm}$« -/
theorem balmer_vrednosti : |(364.6 * ((3 : ℝ) ^ 2 / (3 ^ 2 - 4))) - 656| < 0.5 ∧ |(364.6 * ((4 : ℝ) ^ 2 / (4 ^ 2 - 4))) - 486| < 0.5 := by
  rw [abs_lt, abs_lt]; norm_num

/-- Zgodba: Balmerjeva oblika K·n²/(n² − 4) sledi iz Eₙ = −13,6/n² za vsak n > 2, s K = hc/3,40.
trditev: FIZ-SS-4/atom#balmer-sledi
besedilo: »dobil $E_n = -\dfrac{13{,}6\,\mathrm{eV}}{n^2}$, in Balmerjeva formula je iz nje sledila sama« -/
theorem balmer_sledi (n : ℕ) (hn : 2 < n) : E n = -(13.6 / (n : ℝ) ^ 2) ∧
    lam (E n - E 2) = lam 3.40 * ((n : ℝ) ^ 2 / ((n : ℝ) ^ 2 - 4)) := ⟨rfl, balmer_iz_bohra n hn⟩

example := balmer_sledi 3 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 2: 1240/530 je malo več kot 2, desetkrat več od 0,2.
trditev: FIZ-SS-4/atom#zelena-premalo
besedilo: »Za desetkrat premalo: $\dfrac{1240}{530}$ je malo več kot $2$, ne $0{,}2$.« -/
theorem zelena_premalo : 2 < hc / 530 ∧ hc / 530 < 2.4 ∧ (2 : ℝ) = 10 * 0.2 := by rw [hc]; norm_num

/-- Kviz 2: energija fotona dolžine λ je hc/λ; število 530 ni energija.
trditev: FIZ-SS-4/atom#zelena-ni-energija
besedilo: »Valovna dolžina v nm ni energija v eV. Energijo dobiš z deljenjem $hc$ z $\lambda$.« -/
theorem zelena_ni_energija (W : ℝ) (h : W * 530 = hc) : W = hc / 530 ∧ W ≠ 530 := by
  refine ⟨by rw [← h]; ring, fun e => ?_⟩
  rw [e, hc] at h; norm_num at h

example := zelena_ni_energija (hc / 530) (by ring)

/-- Kviz 2: 2,3 eV (na desetinko), torej približno 2 eV (na celo); vidni fotoni (750 do 380 nm) imajo od 1,7 do 3,3 eV (na desetinko).
trditev: FIZ-SS-4/atom#zelena
besedilo: »$W_f \approx \dfrac{1240\,\mathrm{eV\,nm}}{530\,\mathrm{nm}} \approx 2{,}3\,\mathrm{eV}$, torej približno $2\,\mathrm{eV}$; vidni fotoni imajo od okoli $1{,}7$ do $3{,}3\,\mathrm{eV}$.« -/
theorem zelena : |hc / 530 - 2.3| < 0.05 ∧ |hc / 530 - 2| < 0.5 ∧ |hc / 750 - 1.7| < 0.05 ∧ |hc / 380 - 3.3| < 0.05 ∧
    ∀ l, vidna l → hc / 750 ≤ hc / l ∧ hc / l ≤ hc / 380 := by
  refine ⟨by rw [abs_lt, hc]; norm_num, by rw [abs_lt, hc]; norm_num, by rw [abs_lt, hc]; norm_num,
    by rw [abs_lt, hc]; norm_num, fun l h => ?_⟩
  have h0 : 0 < l := by linarith [h.1]
  have h1 : (0 : ℝ) < hc := by norm_num [hc]
  exact ⟨div_le_div_of_nonneg_left h1.le h0 h.2, div_le_div_of_nonneg_left h1.le (by norm_num) h.1⟩

example := zelena.2.2.2.2 500 (by unfold vidna; norm_num)

/-- Kviz 4: skok 2 → 1.
trditev: FIZ-SS-4/atom#kviz-dva-ena
besedilo: »Ta skok da $-3{,}40 - (-13{,}6) = 10{,}2\,\mathrm{eV}$.« -/
theorem kviz_dva_ena : E 2 - E 1 = -3.40 - -13.6 ∧ (-3.40 - -13.6 : ℝ) = 10.2 := by rw [nivoji.1, nivoji.2.1]; norm_num

/-- Kviz 4: skok 3 → 2 da 1,89 eV (na stotinko), to je 656 nm.
trditev: FIZ-SS-4/atom#kviz-tri-dva
besedilo: »Ta skok da le $1{,}89\,\mathrm{eV}$, rdečo črto.« -/
theorem kviz_tri_dva : |E 3 - E 2 - 1.89| < 0.005 ∧ |lam (E 3 - E 2) - 656| < 0.5 := ⟨razlike_do_dva.1, razlike_do_dva.2.2.2.2.1⟩

/-- Kviz 4: skok 3 → 1 da 12,09 eV (na stotinko; z zaokroženima nivojema natanko).
trditev: FIZ-SS-4/atom#kviz-tri-ena
besedilo: »$E_3 - E_1 \approx -1{,}51\,\mathrm{eV} - (-13{,}6\,\mathrm{eV}) = 12{,}09\,\mathrm{eV}$.« -/
theorem kviz_tri_ena : (-1.51 - -13.6 : ℝ) = 12.09 ∧ |E 3 - E 1 - 12.09| < 0.005 := ⟨by norm_num, korak_razlike.2.2.2.2.1⟩

/-- Kviz 5: energije fotonov so razlike parov nivojev −10, −4, −1; to so natanko 3, 6 in 9. -/
def namisljen : Set ℝ := {W | ∃ z k : ℝ, z ∈ ({-10, -4, -1} : Set ℝ) ∧ k ∈ ({-10, -4, -1} : Set ℝ) ∧ k < z ∧ W = z - k}

/-- pomozno – množica vseh razlik, ki jo uporabijo trditve o namišljenem atomu -/
theorem namisljen_enako : namisljen = {3, 6, 9} := by
  ext W
  change (∃ z k : ℝ, (z = -10 ∨ z = -4 ∨ z = -1) ∧ (k = -10 ∨ k = -4 ∨ k = -1) ∧ k < z ∧ W = z - k) ↔ W = 3 ∨ W = 6 ∨ W = 9
  constructor
  · rintro ⟨z, k, rfl | rfl | rfl, rfl | rfl | rfl, h, rfl⟩ <;> first | (exfalso; norm_num at h; done) | norm_num
  · rintro (rfl | rfl | rfl)
    · exact ⟨-1, -4, by norm_num⟩
    · exact ⟨-4, -10, by norm_num⟩
    · exact ⟨-1, -10, by norm_num⟩

/-- Kviz 5: velikosti nivojev 1, 4 in 10 niso med energijami fotonov.
trditev: FIZ-SS-4/atom#namisljen-velikosti
besedilo: »To so velikosti nivojev. Foton odnese razliko med nivojema, ne energije enega nivoja.« -/
theorem namisljen_velikosti : (1 : ℝ) ∉ namisljen ∧ (4 : ℝ) ∉ namisljen ∧ (10 : ℝ) ∉ namisljen := by
  rw [namisljen_enako]; norm_num

/-- Kviz 5: neposredni skok da 9 eV, kar je vsota obeh skokov po stopnicah.
trditev: FIZ-SS-4/atom#namisljen-neposredni
besedilo: »Pozabil si neposredni skok z $-1\,\mathrm{eV}$ na $-10\,\mathrm{eV}$, ki da $9\,\mathrm{eV}$.« -/
theorem namisljen_neposredni : (-1 - -10 : ℝ) = 9 ∧ (9 : ℝ) ∈ namisljen ∧ (9 : ℝ) = 3 + 6 := by
  rw [namisljen_enako]; norm_num

/-- Kviz 5: tri razlike, vsak par da svojo črto (tri različne energije).
trditev: FIZ-SS-4/atom#namisljen-razlike
besedilo: »Razlike: $-1 - (-4) = 3\,\mathrm{eV}$, $-4 - (-10) = 6\,\mathrm{eV}$, $-1 - (-10) = 9\,\mathrm{eV}$. Vsak par nivojev da svojo črto.« -/
theorem namisljen_razlike : (-1 - -4 : ℝ) = 3 ∧ (-4 - -10 : ℝ) = 6 ∧ (-1 - -10 : ℝ) = 9 ∧ namisljen = {3, 6, 9} ∧ namisljen.ncard = 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, namisljen_enako, ?_⟩
  rw [namisljen_enako, Set.ncard_eq_toFinset_card']; norm_num

/-- Kviz 6: 1,89 je energija; valovna dolžina je hc/W.
trditev: FIZ-SS-4/atom#balmer-energija
besedilo: »To je energija fotona v eV. Valovno dolžino dobiš iz $\lambda = \dfrac{hc}{W_f}$.« -/
theorem balmer_energija (l : ℝ) (hl : 0 < l) (h : E 3 - E 2 = hc / l) : |E 3 - E 2 - 1.89| < 0.005 ∧ l = hc / (E 3 - E 2) := by
  refine ⟨razlike_do_dva.1, ?_⟩
  rw [h]; have : hc ≠ 0 := by norm_num [hc]
  field_simp

example := balmer_energija (hc / (E 3 - E 2)) (by rw [nivoji.2.1, nivoji.2.2.1, hc]; norm_num)
  (by rw [nivoji.2.1, nivoji.2.2.1, hc]; norm_num)

/-- Kviz 6: 365 nm (na celo) dobiš iz samega nivoja n = 2; prava vrednost iz razlike je 656 nm.
trditev: FIZ-SS-4/atom#balmer-en-nivo
besedilo: »Uporabil si samo energijo nivoja $n = 2$. Foton nosi razliko $E_3 - E_2$.« -/
theorem balmer_en_nivo : |hc / |E 2| - 365| < 0.5 ∧ |lam (E 3 - E 2) - 656| < 0.5 := by
  refine ⟨?_, razlike_do_dva.2.2.2.2.1⟩
  rw [nivoji.2.1, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 3.4), abs_lt, hc]; norm_num

/-- Kviz 6: rdeča črta: nivoja, razlika in valovna dolžina na zapisana mesta.
trditev: FIZ-SS-4/atom#balmer-rdeca
besedilo: »$E_3 = -\dfrac{13{,}6}{9}\,\mathrm{eV} \approx -1{,}51\,\mathrm{eV}$, $E_2 = -3{,}40\,\mathrm{eV}$, $W_f \approx 1{,}89\,\mathrm{eV}$. $\lambda = \dfrac{1240\,\mathrm{eV\,nm}}{1{,}89\,\mathrm{eV}} \approx 656\,\mathrm{nm}$: rdeča Balmerjeva črta.« -/
theorem balmer_rdeca : E 3 = -(13.6 / 9) ∧ |E 3 - -1.51| < 0.005 ∧ E 2 = -3.40 ∧ |E 3 - E 2 - 1.89| < 0.005 ∧ |lam 1.89 - 656| < 0.5 ∧
    |lam (E 3 - E 2) - 656| < 0.5 :=
  ⟨by unfold E; norm_num, prvi_nivoji.2.2.1, prvi_nivoji.2.1, razlike_do_dva.1, napaka_en_nivo.2.1, razlike_do_dva.2.2.2.2.1⟩

/-- Kviz 7: 13,6 eV velja za n = 1; elektron na n = 2 je vezan šibkeje.
trditev: FIZ-SS-4/atom#odtrganje-osnovno
besedilo: »To je ionizacijska energija iz osnovnega stanja $n = 1$. Elektron na $n = 2$ je vezan šibkeje.« -/
theorem odtrganje_osnovno : 0 - E 1 = 13.6 ∧ 0 - E 2 < 0 - E 1 := by rw [nivoji.1, nivoji.2.1]; norm_num

/-- Kviz 7: 10,2 eV je prehod 1 → 2, odtrganje z n = 2 pa zahteva 3,40 eV.
trditev: FIZ-SS-4/atom#odtrganje-prehod
besedilo: »To je energija za prehod z $n = 1$ na $n = 2$, ne za odtrganje.« -/
theorem odtrganje_prehod : E 2 - E 1 = 10.2 ∧ 0 - E 2 ≠ 10.2 := by rw [nivoji.1, nivoji.2.1]; norm_num

/-- Kviz 7: odtrganje z nivoja n = 2.
trditev: FIZ-SS-4/atom#odtrganje
besedilo: »Odtrgan elektron ima energijo $0$. Potrebujemo $0 - E_2 = \dfrac{13{,}6\,\mathrm{eV}}{4} = 3{,}40\,\mathrm{eV}$.« -/
theorem odtrganje : 0 - E 2 = 13.6 / 4 ∧ (13.6 / 4 : ℝ) = 3.40 := by rw [nivoji.2.1]; norm_num

end Evklid.Lekcije.FIZ_SS_4.Atom
