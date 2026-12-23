/-
vir: content/lessons/FIZ-TEK-OS/vezja-z-vec-porabniki.md
sha256: 45512da34d2745b2fccc7d36c8321c24f4194c5d36b66ee23bcd3903896fc780
Model: napetosti, upori in tokovi so realna števila v V, Ω, A (enote so izpuščene). Naravni zakoni so predpostavke: Ohmov zakon U = R·I za
vsak upornik, ohranitev naboja v stiku (v vozlišču se vtekajoči tok razdeli) in potencial v točkah vezja. Vezave so `Zap` (dva zaporedna,
isti tok), `Vzp` (dve veji med vozliščema) in `Mes` (R₁ zaporedno z vzporednima R₂, R₃); obrazci in rešitve primerov iz teh zakonov sledijo. Nadomestni
upor R je določen z U = R·I (I skupni tok). `vzp a b` je a·b/(a + b). »Zelo majhen/velik upor« je limita (r → 0, r → ∞), »≈« meja napake pol zadnjega
zapisanega mesta. Reka v analogiji ima isti model: višina = napetost, vodni tok = tok, ožji rokav = večji upor. Vir ima stalno napetost.
Ni v Leanu: da zakoni veljajo za resnična vezja, svetlost žarnic (dokazani so tok, napetost in moč), pregorela varovalka in ugasnjena žarnica ob kratkem
stiku (vir s stalno napetostjo tega ne opiše), simulacija, risbe, ptica na žici (podatek nekaj milivoltov nima števil), navodila za vezanje merilnikov, zgodbe.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.VezjaZVecPorabniki

open Filter Topology

/-- Zaporedna vezava dveh upornikov na vir U: isti tok I skozi oba, napetosti po Ohmovem zakonu, vsota je napetost vira. -/
def Zap (U I U₁ U₂ R₁ R₂ : ℝ) : Prop := U = U₁ + U₂ ∧ U₁ = R₁ * I ∧ U₂ = R₂ * I

/-- Vzporedna vezava dveh upornikov: tok se v vozlišču razdeli, vsaka veja ima napetost vira. -/
def Vzp (U I I₁ I₂ R₁ R₂ : ℝ) : Prop := I = I₁ + I₂ ∧ U = R₁ * I₁ ∧ U = R₂ * I₂

/-- Mešana vezava: R₁ (napetost U₁, tok I) zaporedno z vzporednim parom R₂, R₃ (napetost U₂, tokova I₂, I₃). -/
def Mes (U I U₁ U₂ I₂ I₃ R₁ R₂ R₃ : ℝ) : Prop :=
  U = U₁ + U₂ ∧ I = I₂ + I₃ ∧ U₁ = R₁ * I ∧ U₂ = R₂ * I₂ ∧ U₂ = R₃ * I₃

/-- Upor dveh vzporednih upornikov (da je to res nadomestni upor, pove izrek `obratne_vrednosti`). -/
noncomputable def vzp (a b : ℝ) : ℝ := a * b / (a + b)

/-! ## Razlaga 1: zaporedna vezava -/

/-- Če se naboj na odseku ne kopiči, je tok, ki priteče, enak toku, ki odteče.
pomozno -/
theorem stik (q : ℝ → ℝ) (a b t : ℝ) (hq : ∀ s, q s = q 0) (h : HasDerivAt q (a - b) t) : a = b := by
  have h0 : HasDerivAt q 0 t := by
    have : q = fun _ => q 0 := funext hq
    rw [this]; exact hasDerivAt_const t (q 0)
  exact sub_eq_zero.mp (h.unique h0)

/-- Razlaga 1: elektroni se med porabnikoma ne kopičijo (naboj q na odseku je stalen, spreminja ga razlika tokov), zato je tok enak.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tok-enak
besedilo: »Vsak elektron, ki gre skozi prvi porabnik, gre tudi skozi drugega. Zato je **tok povsod enak**« -/
theorem tok_enak (q : ℝ → ℝ) (I₁ I₂ t : ℝ) (hq : ∀ s, q s = q 0) (h : HasDerivAt q (I₁ - I₂) t) : I₁ = I₂ :=
  stik q I₁ I₂ t hq h

example := tok_enak (fun _ => 3) 0.4 0.4 0 (fun _ => rfl) (by simpa using hasDerivAt_const (0 : ℝ) (3 : ℝ))

/-- Razlaga 1: napetost je razlika potencialov; če je C točka med porabnikoma, je napetost vira vsota napetosti na porabnikih.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#napetost-se-razdeli
besedilo: »Napetost vira pa se razdeli: del je na prvem, del na drugem porabniku.« -/
theorem napetost_se_razdeli (φA φB φC U U₁ U₂ : ℝ) (h : U = φA - φB) (h₁ : U₁ = φA - φC) (h₂ : U₂ = φC - φB) :
    U = U₁ + U₂ := by linarith

example := napetost_se_razdeli 12 0 8 12 4 8 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 1: iz U₁ = R₁I, U₂ = R₂I in vsote napetosti je skupni upor (U = R·I, I ≠ 0) vsota uporov.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#zaporedni-upor
besedilo: »Ker je $U_1 = R_1 I$ in $U_2 = R_2 I$, se upora seštejeta:« -/
theorem zaporedni_upor (U I U₁ U₂ R₁ R₂ R : ℝ) (hI : I ≠ 0) (h : Zap U I U₁ U₂ R₁ R₂) : U = R * I ↔ R = R₁ + R₂ := by
  obtain ⟨a, b, c⟩ := h
  constructor
  · intro hR; apply mul_right_cancel₀ hI; linarith
  · rintro rfl; linarith

example := zaporedni_upor 12 0.4 4 8 10 20 30 (by norm_num) (by norm_num [Zap])

/-- Razlaga 1: 10 Ω in 20 Ω na 12 V: vezje je natanko določeno (0,4 A; 4 V; 8 V), upor je 30 Ω, in splošno dobi večji upor večji del napetosti.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#zgled-zaporedno
besedilo: »$10\,\Omega$ in $20\,\Omega$ na $12\,\mathrm{V}$ dasta $R = 30\,\Omega$ in tok $I = \dfrac{12}{30} = 0{,}4\,\mathrm{A}$. Na prvem je $4\,\mathrm{V}$, na drugem $8\,\mathrm{V}$. Večji upor dobi večji del napetosti.« -/
theorem zgled_zaporedno (I U₁ U₂ : ℝ) : (Zap 12 I U₁ U₂ 10 20 ↔ I = 0.4 ∧ U₁ = 4 ∧ U₂ = 8) ∧ (10 : ℝ) + 20 = 30 ∧
    (12 : ℝ) / 30 = 0.4 ∧ ∀ U J V₁ V₂ R₁ R₂ : ℝ, 0 < J → Zap U J V₁ V₂ R₁ R₂ → (R₁ < R₂ ↔ V₁ < V₂) := by
  refine ⟨?_, by norm_num, by norm_num, ?_⟩
  · unfold Zap; constructor <;> rintro ⟨a, b, c⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro U J V₁ V₂ R₁ R₂ hJ ⟨_, b, c⟩
    rw [b, c, mul_lt_mul_iff_left₀ hJ]

example := (zgled_zaporedno 0.4 4 8).2.2.2 12 0.4 4 8 10 20 (by norm_num) (by norm_num [Zap])

/-- Razlaga 1, preizkus: 5 Ω in 15 Ω zaporedno dasta 20 Ω pri vsaki napetosti.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#preizkus-zaporedno
besedilo: »*Preizkus:* $5\,\Omega$ in $15\,\Omega$ zaporedno, kolikšen je skupni upor? *(Odgovor: $20\,\Omega$« -/
theorem preizkus_zaporedno (U I U₁ U₂ R : ℝ) (hI : I ≠ 0) (h : Zap U I U₁ U₂ 5 15) : U = R * I ↔ R = 20 := by
  rw [zaporedni_upor U I U₁ U₂ 5 15 R hI h]; norm_num

example := preizkus_zaporedno 20 1 5 15 20 (by norm_num) (by norm_num [Zap])

/-! ## Razlaga 2: vzporedna vezava -/

/-- Razlaga 2: veja z n porabniki poteka po točkah s potenciali f 0, …, f n od vozlišča A do B; vsota napetosti na njej je φA − φB, torej
enaka za vse veje med istima vozliščema.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#napetost-na-vejah
besedilo: »Oba konca vsake veje sta priključena na isti vozlišči, zato je **napetost na vseh vejah enaka**« -/
theorem napetost_na_vejah (φA φB : ℝ) (n m : ℕ) (f g : ℕ → ℝ) (hf : f 0 = φA) (hf' : f n = φB) (hg : g 0 = φA) (hg' : g m = φB) :
    ∑ k ∈ Finset.range n, (f k - f (k + 1)) = φA - φB ∧
      ∑ k ∈ Finset.range n, (f k - f (k + 1)) = ∑ k ∈ Finset.range m, (g k - g (k + 1)) := by
  rw [Finset.sum_range_sub', Finset.sum_range_sub', hf, hf', hg, hg']
  exact ⟨rfl, rfl⟩

example := napetost_na_vejah 12 0 1 1 (fun k => 12 - 12 * k) (fun k => 12 - 12 * k) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Razlaga 2: naboj v vozlišču je stalen, spreminja ga vtekajoči tok I minus tokova vej, zato se tok razdeli na vsoto.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tok-se-razdeli
besedilo: »Tok se v vozlišču razdeli in v drugem spet združi:« -/
theorem tok_se_razdeli (q : ℝ → ℝ) (I I₁ I₂ t : ℝ) (hq : ∀ s, q s = q 0) (h : HasDerivAt q (I - (I₁ + I₂)) t) :
    I = I₁ + I₂ := stik q I (I₁ + I₂) t hq h

example := tok_se_razdeli (fun _ => 3) 1.8 1.2 0.6 0 (fun _ => rfl) (by
  have h := hasDerivAt_const (0 : ℝ) (3 : ℝ)
  norm_num at h ⊢; exact h)

/-- Vzporedna vezava pri pozitivnih uporih: tokova in skupni tok.
pomozno -/
theorem vzp_tok {U I I₁ I₂ R₁ R₂ : ℝ} (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂) :
    I₁ = U / R₁ ∧ I₂ = U / R₂ ∧ I = U * (1 / R₁ + 1 / R₂) := by
  obtain ⟨a, b, c⟩ := h
  have e₁ : I₁ = U / R₁ := by rw [eq_div_iff h₁.ne']; linarith
  have e₂ : I₂ = U / R₂ := by rw [eq_div_iff h₂.ne']; linarith
  exact ⟨e₁, e₂, by rw [a, e₁, e₂]; ring⟩

/-- Razlaga 2: 10 Ω in 20 Ω vzporedno na 12 V: tokovi 1,2 A; 0,6 A; 1,8 A; upor 12/1,8 ≈ 6,67 Ω je manjši od obeh.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#zgled-vzporedno
besedilo: »Na $12\,\mathrm{V}$ teče skozi $10\,\Omega$ tok $1{,}2\,\mathrm{A}$, skozi $20\,\Omega$ pa $0{,}6\,\mathrm{A}$. Iz baterije priteče $1{,}8\,\mathrm{A}$. Skupni upor je torej $R = \dfrac{12}{1{,}8} \approx 6{,}67\,\Omega$, manj kot vsak posamezni upor« -/
theorem zgled_vzporedno (I I₁ I₂ R : ℝ) : (Vzp 12 I I₁ I₂ 10 20 ↔ I₁ = 1.2 ∧ I₂ = 0.6 ∧ I = 1.8) ∧
    (12 = R * 1.8 ↔ R = 12 / 1.8) ∧ |(12 / 1.8 : ℝ) - 6.67| < 0.005 ∧ (12 / 1.8 : ℝ) < 10 ∧ (12 / 1.8 : ℝ) < 20 := by
  refine ⟨?_, ?_, by norm_num [abs_lt], by norm_num, by norm_num⟩
  · unfold Vzp; constructor <;> rintro ⟨a, b, c⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rw [eq_div_iff (by norm_num)]; exact eq_comm

/-- Razlaga 2: iz delitve toka in Ohmovega zakona (U ≠ 0, pozitivna upora) sledi pravilo obratnih vrednosti.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#obratne-vrednosti
besedilo: »$$\frac{1}{R} = \frac{1}{R_1} + \frac{1}{R_2}$$« -/
theorem obratne_vrednosti (U I I₁ I₂ R₁ R₂ R : ℝ) (hU : U ≠ 0) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂)
    (hR : U = R * I) : 1 / R = 1 / R₁ + 1 / R₂ := by
  rw [(vzp_tok h₁ h₂ h).2.2] at hR
  have h1 : R * (1 / R₁ + 1 / R₂) = 1 := by
    apply mul_left_cancel₀ hU; linear_combination -hR
  exact (eq_one_div_of_mul_eq_one_right h1).symm

example := obratne_vrednosti 12 1.8 1.2 0.6 10 20 (20 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vzp])
  (by norm_num)

/-- Iz pravila obratnih vrednosti sledi obrazec s produktom in vsoto.
pomozno -/
theorem vzp_iz_obratnih {R₁ R₂ R : ℝ} (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : 1 / R = 1 / R₁ + 1 / R₂) : R = vzp R₁ R₂ := by
  have : R = 1 / (1 / R₁ + 1 / R₂) := by rw [← h, one_div_one_div]
  rw [this, vzp]; field_simp; ring

/-- Vzporedno vezje ima nadomestni upor `vzp`.
pomozno -/
theorem vzp_nad {U I I₁ I₂ R₁ R₂ : ℝ} (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂) : U = vzp R₁ R₂ * I := by
  rw [(vzp_tok h₁ h₂ h).2.2, vzp]; field_simp; ring

/-- Vsak od n enakih vzporednih upornikov R₀ na napetosti U.
pomozno -/
theorem n_enakih {n : ℕ} (hn : 0 < n) (U R₀ R I : ℝ) (i : Fin n → ℝ) (hU : U ≠ 0) (h₀ : 0 < R₀) (h : ∀ k, U = R₀ * i k)
    (hI : I = ∑ k, i k) (hR : U = R * I) : R = R₀ / n := by
  have hi : ∀ k, i k = U / R₀ := fun k => by rw [eq_div_iff h₀.ne']; linarith [h k]
  have hn' : (n : ℝ) ≠ 0 := by positivity
  rw [hI, Finset.sum_congr rfl fun k _ => hi k, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hR
  rw [eq_div_iff hn']
  apply mul_left_cancel₀ hU
  field_simp at hR
  linear_combination -U * hR

/-- Razlaga 2: za dva vzporedna upornika je R = R₁R₂/(R₁ + R₂), za n enakih (n > 0) pa R₀/n.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#dva-in-n
besedilo: »Za dva upornika je hitrejša oblika $R = \dfrac{R_1 R_2}{R_1 + R_2}$, za $n$ enakih uporov $R_0$ pa $R = \dfrac{R_0}{n}$.« -/
theorem dva_in_n (U I I₁ I₂ R₁ R₂ R : ℝ) (hU : U ≠ 0) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂) (hR : U = R * I) :
    R = R₁ * R₂ / (R₁ + R₂) ∧ ∀ (n : ℕ) (R₀ S J : ℝ) (i : Fin n → ℝ), 0 < n → 0 < R₀ → (∀ k, U = R₀ * i k) → J = ∑ k, i k →
      U = S * J → S = R₀ / n :=
  ⟨vzp_iz_obratnih h₁ h₂ (obratne_vrednosti U I I₁ I₂ R₁ R₂ R hU h₁ h₂ h hR),
    fun _ R₀ S J i hn h₀ hi hJ hS => n_enakih hn U R₀ S J i hU h₀ hi hJ hS⟩

example := (dva_in_n 12 1.8 1.2 0.6 10 20 (20 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vzp])
  (by norm_num)).2 3 6 2 6 (fun _ => 2) (by norm_num) (by norm_num) (fun _ => by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 2, preizkus: dva vzporedna upora po 8 Ω dasta 4 Ω pri vsaki napetosti.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#preizkus-vzporedno
besedilo: »*Preizkus:* dva upora po $8\,\Omega$ vzporedno? *(Odgovor: $4\,\Omega$« -/
theorem preizkus_vzporedno (U I I₁ I₂ : ℝ) (h : Vzp U I I₁ I₂ 8 8) : U = 4 * I ∧ vzp 8 8 = 4 := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by linarith, by norm_num [vzp]⟩

example := preizkus_vzporedno 8 2 1 1 (by norm_num [Vzp])

/-- Tabela, vrstica I: v zaporedni vezavi teče skozi oba isti tok U₁/R₁ = U₂/R₂, v vzporedni je tok vira vsota tokov U/R₁ in U/R₂.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tabela-tok
besedilo: »| $I$ | enak | $I_1 + I_2$ |« -/
theorem tabela_tok (U I J U₁ U₂ J₁ J₂ R₁ R₂ : ℝ) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (hz : Zap U I U₁ U₂ R₁ R₂)
    (hv : Vzp U J J₁ J₂ R₁ R₂) : U₁ / R₁ = I ∧ U₂ / R₂ = I ∧ J = J₁ + J₂ ∧ J = U / R₁ + U / R₂ := by
  have h := vzp_tok h₁ h₂ hv
  refine ⟨?_, ?_, hv.1, by rw [h.2.2]; ring⟩
  · rw [hz.2.1]; field_simp
  · rw [hz.2.2]; field_simp

example := tabela_tok 12 0.4 1.8 4 8 1.2 0.6 10 20 (by norm_num) (by norm_num) (by norm_num [Zap]) (by norm_num [Vzp])

/-- Tabela, vrstica U: zaporedno se napetosti U₁ = R₁I in U₂ = R₂I seštejeta v U, vzporedno imata obe veji napetost R₁J₁ = R₂J₂ = U.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tabela-napetost
besedilo: »| $U$ | $U_1 + U_2$ | enaka |« -/
theorem tabela_napetost (U I J U₁ U₂ J₁ J₂ R₁ R₂ : ℝ) (hz : Zap U I U₁ U₂ R₁ R₂) (hv : Vzp U J J₁ J₂ R₁ R₂) :
    U = U₁ + U₂ ∧ R₁ * I + R₂ * I = U ∧ R₁ * J₁ = R₂ * J₂ ∧ R₁ * J₁ = U := by
  obtain ⟨a, b, c⟩ := hz
  obtain ⟨_, e, f⟩ := hv
  exact ⟨a, by linarith, by linarith, e.symm⟩

example := tabela_napetost 12 0.4 1.8 4 8 1.2 0.6 10 20 (by norm_num [Zap]) (by norm_num [Vzp])

/-- Skupni upor vsaj dveh vzporednih pozitivnih uporov je manjši od vsakega od njih.
pomozno -/
theorem manjsi_od_vseh {n : ℕ} (hn : 2 ≤ n) (R : Fin n → ℝ) (hR : ∀ k, 0 < R k) (j : Fin n) : 1 / ∑ k, 1 / R k < R j := by
  have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr hn
  obtain ⟨i, hi⟩ := exists_ne j
  have h : 1 / R j < ∑ k, 1 / R k :=
    Finset.single_lt_sum (f := fun k => 1 / R k) hi (Finset.mem_univ j) (Finset.mem_univ i) (one_div_pos.mpr (hR i))
      fun k _ _ => (one_div_pos.mpr (hR k)).le
  exact (one_div_lt (hR j) ((one_div_pos.mpr (hR j)).trans h)).mp h

/-- Tabela, vrstica R: pri vsaj dveh pozitivnih uporih je zaporedna vsota večja od vsakega, vzporedni upor 1/(vsota 1/R) manjši od vsakega.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tabela-upor
besedilo: »| $R$ | večji od vseh | manjši od vseh |« -/
theorem tabela_upor (n : ℕ) (hn : 2 ≤ n) (R : Fin n → ℝ) (hR : ∀ k, 0 < R k) (j : Fin n) :
    R j < ∑ k, R k ∧ 1 / ∑ k, 1 / R k < R j := by
  refine ⟨?_, manjsi_od_vseh hn R hR j⟩
  have : Nontrivial (Fin n) := Fin.nontrivial_iff_two_le.mpr hn
  obtain ⟨i, hi⟩ := exists_ne j
  exact Finset.single_lt_sum hi (Finset.mem_univ j) (Finset.mem_univ i) (hR i) fun k _ _ => (hR k).le

example := tabela_upor 2 le_rfl (fun _ => 8) (fun _ => by norm_num) 0

/-- Premisli: ob tretji vzporedni žarnici ostanejo tok, napetost in moč prvih dveh enaki, tok iz baterije naraste za tok tretje veje, upor pade.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tretja-zarnica
besedilo: »Prvi dve svetita enako kot prej, saj imata še vedno vso napetost baterije. Tok iz baterije pa naraste, ker se mu pridruži tok tretje veje. Skupni upor se je zmanjšal.« -/
theorem tretja_zarnica (U R₁ R₂ R₃ I I₁ I₂ J J₁ J₂ J₃ R S : ℝ) (hU : 0 < U) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h₃ : 0 < R₃)
    (h : Vzp U I I₁ I₂ R₁ R₂) (hJ : J = J₁ + J₂ + J₃) (k₁ : U = R₁ * J₁) (k₂ : U = R₂ * J₂) (k₃ : U = R₃ * J₃)
    (hR : U = R * I) (hS : U = S * J) :
    J₁ = I₁ ∧ J₂ = I₂ ∧ U * J₁ = U * I₁ ∧ U * J₂ = U * I₂ ∧ J = I + J₃ ∧ I < J ∧ S < R := by
  obtain ⟨a, b, c⟩ := h
  have e₁ : J₁ = I₁ := mul_left_cancel₀ h₁.ne' (by linarith)
  have e₂ : J₂ = I₂ := mul_left_cancel₀ h₂.ne' (by linarith)
  have p₁ : 0 < I₁ := (mul_pos_iff_of_pos_left h₁).mp (by linarith)
  have p₂ : 0 < I₂ := (mul_pos_iff_of_pos_left h₂).mp (by linarith)
  have p₃ : 0 < J₃ := (mul_pos_iff_of_pos_left h₃).mp (by linarith)
  have eJ : J = I + J₃ := by linarith
  refine ⟨e₁, e₂, by rw [e₁], by rw [e₂], eJ, by linarith, ?_⟩
  by_contra! hc
  have hI : 0 < I := by linarith
  have hRp : 0 < R := (mul_pos_iff_of_pos_right hI).mp (by linarith)
  nlinarith [mul_pos hRp p₃, mul_le_mul_of_nonneg_right hc (by linarith : 0 ≤ J)]

example := tretja_zarnica 12 6 6 6 4 2 2 6 2 2 2 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vzp])
  (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Razlaga 3 in 4 -/

/-- Mešana vezava: nadomestni upor in tokova vej.
pomozno -/
theorem mes_nad {U I U₁ U₂ I₂ I₃ R₁ R₂ R₃ : ℝ} (h₂ : 0 < R₂) (h₃ : 0 < R₃) (h : Mes U I U₁ U₂ I₂ I₃ R₁ R₂ R₃) :
    U = (R₁ + vzp R₂ R₃) * I ∧ I₂ = I * (R₃ / (R₂ + R₃)) ∧ I₃ = I * (R₂ / (R₂ + R₃)) := by
  obtain ⟨a, b, c, d, e⟩ := h
  have hv : U₂ = vzp R₂ R₃ * I := vzp_nad h₂ h₃ ⟨b, d, e⟩
  have hp : R₂ + R₃ ≠ 0 := by positivity
  refine ⟨by rw [a, c, hv]; ring, ?_, ?_⟩
  · rw [← mul_div_assoc, eq_div_iff hp, b]; linear_combination e - d
  · rw [← mul_div_assoc, eq_div_iff hp, b]; linear_combination d - e

/-- Razlaga 3, preizkus: 6 Ω zaporedno z vzporednima 12 Ω in 4 Ω je pri vsaki napetosti enako uporu 3 Ω + 6 Ω = 9 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#preizkus-mesano
besedilo: »*Preizkus:* $6\,\Omega$ zaporedno z vzporedno vezanima $12\,\Omega$ in $4\,\Omega$? *(Odgovor: $3\,\Omega + 6\,\Omega = 9\,\Omega$« -/
theorem preizkus_mesano (U I U₁ U₂ I₂ I₃ : ℝ) (h : Mes U I U₁ U₂ I₂ I₃ 6 12 4) :
    vzp 12 4 = 3 ∧ (3 : ℝ) + 6 = 9 ∧ U = 9 * I := by
  have := (mes_nad (by norm_num) (by norm_num) h).1
  have hv : vzp 12 4 = 3 := by norm_num [vzp]
  rw [hv] at this
  exact ⟨hv, by norm_num, by linarith⟩

example := preizkus_mesano 9 1 6 3 0.25 0.75 (by norm_num [Mes])

/-- Limita: zelo majhen dodani zaporedni upor r ne spremeni toka.
pomozno -/
theorem lim_majhen (U R : ℝ) (hR : 0 < R) : Tendsto (fun r : ℝ => U / (R + r)) (𝓝 0) (𝓝 (U / R)) := by
  have h : ContinuousAt (fun r : ℝ => U / (R + r)) 0 :=
    ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hR.ne')
  simpa using h.tendsto

/-- Razlaga 4: ampermeter z uporom r zaporedno z R zmanjša tok z U/R na U/(R + r); ko gre r proti 0, zmanjšanja ni več.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#ampermeter
besedilo: »Imeti mora zelo majhen upor, da toka ne zmanjša.« -/
theorem ampermeter (U R : ℝ) (hU : 0 < U) (hR : 0 < R) :
    (∀ r, 0 < r → U / (R + r) < U / R) ∧ Tendsto (fun r : ℝ => U / (R + r)) (𝓝 0) (𝓝 (U / R)) :=
  ⟨fun r hr => div_lt_div_of_pos_left hU hR (by linarith), lim_majhen U R hR⟩

example := (ampermeter 12 24 (by norm_num) (by norm_num)).1 0.1 (by norm_num)

/-- Razlaga 4: tok U/r skozi voltmeter z uporom r pade pod vsako mejo ε, ko je r dovolj velik (r > U/ε).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#voltmeter
besedilo: »Imeti mora zelo velik upor, da skozenj skoraj nič ne teče.« -/
theorem voltmeter (U : ℝ) (hU : 0 < U) : (∀ ε r, 0 < ε → U / ε < r → U / r < ε) ∧ Tendsto (fun r : ℝ => U / r) atTop (𝓝 0) := by
  refine ⟨fun ε r he hr => ?_, tendsto_const_nhds.div_atTop tendsto_id⟩
  have hr0 : 0 < r := (div_pos hU he).trans hr
  rw [div_lt_iff₀ he] at hr
  rw [div_lt_iff₀ hr0]; linarith

example := (voltmeter 12 (by norm_num)).1 0.001 20000 (by norm_num) (by norm_num)

/-- Premisli: delež toka, ki teče skozi žarnico R ob vzporednem ampermetru r, je r/(R + r); ko gre r proti 0, gre proti 0.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#ampermeter-vzporedno
besedilo: »Ampermeter ima skoraj nič upora, zato tok steče skozenj mimo žarnice.« -/
theorem ampermeter_vzporedno (R : ℝ) (hR : 0 < R) :
    (∀ U I Iz Ia r : ℝ, 0 < r → Vzp U I Iz Ia R r → Iz = I * (r / (R + r)) ∧ Ia = I * (R / (R + r))) ∧
    Tendsto (fun r : ℝ => r / (R + r)) (𝓝 0) (𝓝 0) := by
  constructor
  · rintro U I Iz Ia r hr ⟨a, b, c⟩
    have hp : R + r ≠ 0 := by positivity
    constructor <;> rw [← mul_div_assoc, eq_div_iff hp, a]
    · linear_combination c - b
    · linear_combination b - c
  · have h : ContinuousAt (fun r : ℝ => r / (R + r)) 0 :=
      ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hR.ne')
    simpa using h.tendsto

example := (ampermeter_vzporedno 10 (by norm_num)).1 1 10.1 0.1 10 0.1 (by norm_num) (by norm_num [Vzp])

/-! ## Primer 1 -/

/-- Primer 1 (obrazec): zaporedno vezje je pri R₁ + R₂ ≠ 0 natanko določeno z R = R₁ + R₂, I = U/R, U₁ = R₁I (in U₂ = R₂I).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer1-obrazec
besedilo: »$R = R_1 + R_2$, $I = \dfrac{U}{R}$, $U_1 = R_1 I$« -/
theorem primer1_obrazec (U I U₁ U₂ R₁ R₂ : ℝ) (hR : R₁ + R₂ ≠ 0) :
    Zap U I U₁ U₂ R₁ R₂ ↔ I = U / (R₁ + R₂) ∧ U₁ = R₁ * I ∧ U₂ = R₂ * I := by
  rw [eq_div_iff hR]
  constructor
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, b, c⟩
  · rintro ⟨a, b, c⟩; exact ⟨by linarith, b, c⟩

example := primer1_obrazec 12 0.5 8 4 16 8 (by norm_num)

/-- Primer 1, korak 1: skupni upor grelca 16 Ω in upornika 8 Ω je 24 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer1-upor
besedilo: »Skupni upor, ker sta zaporedno: $R = 16\,\Omega + 8\,\Omega = 24\,\Omega$.« -/
theorem primer1_upor (U I U₁ U₂ R : ℝ) (hI : I ≠ 0) (h : Zap U I U₁ U₂ 16 8) : (U = R * I ↔ R = 16 + 8) ∧ (16 : ℝ) + 8 = 24 :=
  ⟨zaporedni_upor U I U₁ U₂ 16 8 R hI h, by norm_num⟩

example := primer1_upor 12 0.5 8 4 24 (by norm_num) (by norm_num [Zap])

/-- Primer 1, korak 2: tok v vezju je 12/24 = 0,5 A.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer1-tok
besedilo: »Tok, ki je povsod enak: $I = \dfrac{12\,\mathrm{V}}{24\,\Omega} = 0{,}5\,\mathrm{A}$.« -/
theorem primer1_tok (I U₁ U₂ : ℝ) (h : Zap 12 I U₁ U₂ 16 8) : I = 12 / 24 ∧ (12 : ℝ) / 24 = 0.5 := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by linarith, by norm_num⟩

example := primer1_tok 0.5 8 4 (by norm_num [Zap])

/-- Primer 1, korak 3: napetost na grelcu je 16·0,5 = 8 V.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer1-napetost
besedilo: »Napetost na grelcu: $U_1 = 16\,\Omega \cdot 0{,}5\,\mathrm{A} = 8\,\mathrm{V}$.« -/
theorem primer1_napetost (I U₁ U₂ : ℝ) (h : Zap 12 I U₁ U₂ 16 8) : U₁ = 16 * 0.5 ∧ (16 : ℝ) * 0.5 = 8 := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by linarith, by norm_num⟩

example := primer1_napetost 0.5 8 4 (by norm_num [Zap])

/-- Primer 1, korak 4: na uporniku je 8·0,5 = 4 V, vsota je 12 V.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer1-preverba
besedilo: »Preverba: na upornik ostane $8\,\Omega \cdot 0{,}5\,\mathrm{A} = 4\,\mathrm{V}$, skupaj $12\,\mathrm{V}$.« -/
theorem primer1_preverba (I U₁ U₂ : ℝ) (h : Zap 12 I U₁ U₂ 16 8) : U₂ = 8 * 0.5 ∧ (8 : ℝ) * 0.5 = 4 ∧ (8 : ℝ) + 4 = 12 := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by linarith, by norm_num, by norm_num⟩

example := primer1_preverba 0.5 8 4 (by norm_num [Zap])

/-- Primer 1, odgovor: vezje je natanko določeno: 0,5 A, na grelcu 8 V (na uporniku 4 V).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer1-odgovor
besedilo: »Odgovor: teče tok $0{,}5\,\mathrm{A}$, na grelcu je $8\,\mathrm{V}$.« -/
theorem primer1_odgovor (I U₁ U₂ : ℝ) : Zap 12 I U₁ U₂ 16 8 ↔ I = 0.5 ∧ U₁ = 8 ∧ U₂ = 4 := by
  unfold Zap; constructor <;> rintro ⟨a, b, c⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith

/-! ## Primer 2 -/

/-- Primer 2 (obrazec): pri treh vejah s pozitivnimi upori je I_k = U/R_k, I vsota, R = U/I (za I ≠ 0).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer2-obrazec
besedilo: »$I_k = \dfrac{U}{R_k}$, $I = I_1 + I_2 + I_3$, $R = \dfrac{U}{I}$« -/
theorem primer2_obrazec (U I R : ℝ) (Rk Ik : Fin 3 → ℝ) (hR : ∀ k, 0 < Rk k) (hO : ∀ k, U = Rk k * Ik k) (hI : I = ∑ k, Ik k)
    (h0 : I ≠ 0) : (∀ k, Ik k = U / Rk k) ∧ I = Ik 0 + Ik 1 + Ik 2 ∧ (U = R * I ↔ R = U / I) := by
  refine ⟨fun k => ?_, by rw [hI, Fin.sum_univ_three], ?_⟩
  · rw [eq_div_iff (hR k).ne']; linarith [hO k]
  · rw [eq_div_iff h0]; exact eq_comm

example := primer2_obrazec 6 6 1 (fun _ => 3) (fun _ => 2) (fun _ => by norm_num) (fun _ => by norm_num)
  (by norm_num) (by norm_num)

/-- Primer 2, korak 2: Ohmov zakon da tokove 1 A, 0,5 A in 0,25 A.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer2-tokovi
besedilo: »Tokovi: $I_1 = \dfrac{12}{12} = 1\,\mathrm{A}$, $I_2 = \dfrac{12}{24} = 0{,}5\,\mathrm{A}$, $I_3 = \dfrac{12}{48} = 0{,}25\,\mathrm{A}$.« -/
theorem primer2_tokovi (I₁ I₂ I₃ : ℝ) : (12 = 12 * I₁ ↔ I₁ = 12 / 12) ∧ (12 = 24 * I₂ ↔ I₂ = 12 / 24) ∧
    (12 = 48 * I₃ ↔ I₃ = 12 / 48) ∧ (12 : ℝ) / 12 = 1 ∧ (12 : ℝ) / 24 = 0.5 ∧ (12 : ℝ) / 48 = 0.25 := by
  refine ⟨?_, ?_, ?_, by norm_num, by norm_num, by norm_num⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 2, korak 3: vsota tokov je 1,75 A.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer2-vsota
besedilo: »Tok iz akumulatorja je vsota: $I = 1 + 0{,}5 + 0{,}25 = 1{,}75\,\mathrm{A}$.« -/
theorem primer2_vsota (I I₁ I₂ I₃ : ℝ) (h : I = I₁ + I₂ + I₃) (h₁ : 12 = 12 * I₁) (h₂ : 12 = 24 * I₂) (h₃ : 12 = 48 * I₃) :
    I = 1 + 0.5 + 0.25 ∧ (1 : ℝ) + 0.5 + 0.25 = 1.75 := ⟨by linarith, by norm_num⟩

example := primer2_vsota 1.75 1 0.5 0.25 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 2, korak 4: R = 12/1,75 ≈ 6,86; po obratnih vrednostih 7/48, torej natanko 48/7, kar je ista vrednost in manj kot 12 Ω (najmanjši upor).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer2-upor
besedilo: »Skupni upor: $R = \dfrac{12}{1{,}75} \approx 6{,}86\,\Omega$. Preverba: $\dfrac{1}{12} + \dfrac{1}{24} + \dfrac{1}{48} = \dfrac{7}{48}$, torej $R = \dfrac{48}{7} \approx 6{,}86\,\Omega$, manj kot najmanjši upor.« -/
theorem primer2_upor (R : ℝ) : (12 = R * 1.75 ↔ R = 12 / 1.75) ∧ (1 / 12 + 1 / 24 + 1 / 48 : ℝ) = 7 / 48 ∧
    (1 / R = 1 / 12 + 1 / 24 + 1 / 48 ↔ R = 48 / 7) ∧ (12 / 1.75 : ℝ) = 48 / 7 ∧ |(48 / 7 : ℝ) - 6.86| < 0.005 ∧
    (48 / 7 : ℝ) < 12 ∧ (12 : ℝ) < 24 ∧ (12 : ℝ) < 48 := by
  refine ⟨?_, by norm_num, ?_, by norm_num, by norm_num [abs_lt], by norm_num, by norm_num, by norm_num⟩
  · rw [eq_div_iff (by norm_num)]; exact eq_comm
  · rw [show (1 / 12 + 1 / 24 + 1 / 48 : ℝ) = 1 / (48 / 7) by norm_num, one_div, one_div, inv_inj]

/-- Primer 2, odgovor: tok iz akumulatorja 1,75 A, skupni upor (12 = R·I) približno 6,86 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer2-odgovor
besedilo: »Odgovor: iz akumulatorja priteče $1{,}75\,\mathrm{A}$, skupni upor je približno $6{,}86\,\Omega$.« -/
theorem primer2_odgovor (I I₁ I₂ I₃ R : ℝ) (h : I = I₁ + I₂ + I₃) (h₁ : 12 = 12 * I₁) (h₂ : 12 = 24 * I₂) (h₃ : 12 = 48 * I₃)
    (hR : 12 = R * I) : I = 1.75 ∧ |R - 6.86| < 0.005 := by
  have e : I = 1.75 := by linarith
  rw [e, (primer2_upor R).1] at hR
  exact ⟨e, by rw [hR]; norm_num [abs_lt]⟩

example := primer2_odgovor 1.75 1 0.5 0.25 (48 / 7) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-! ## Primer 3 -/

/-- Primer 3 (obrazec): iz izmerjenega I₂ in uporov (R₃ ≠ 0) je mešano vezje natanko določeno po zapisanih obrazcih (in U₁ = R₁I).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-obrazec
besedilo: »$U_2 = R_2 I_2$, $I_3 = \dfrac{U_2}{R_3}$, $I = I_2 + I_3$, $U = U_1 + U_2$« -/
theorem primer3_obrazec (U I U₁ U₂ I₂ I₃ R₁ R₂ R₃ : ℝ) (h₃ : R₃ ≠ 0) : Mes U I U₁ U₂ I₂ I₃ R₁ R₂ R₃ ↔
    U₂ = R₂ * I₂ ∧ I₃ = U₂ / R₃ ∧ I = I₂ + I₃ ∧ U = U₁ + U₂ ∧ U₁ = R₁ * I := by
  rw [eq_div_iff h₃, mul_comm I₃, Mes]
  constructor
  · rintro ⟨a, b, c, d, e⟩; exact ⟨d, e.symm, b, a, c⟩
  · rintro ⟨d, e, b, a, c⟩; exact ⟨a, b, c, d, e.symm⟩

example := primer3_obrazec 9 1 6 3 0.25 0.75 6 12 4 (by norm_num)

/-- Primer 3, korak 1: napetost na paru je 12·0,25 = 3 V in je enaka tudi na veji R₃.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-par
besedilo: »Napetost na vzporednem paru: $U_2 = 12\,\Omega \cdot 0{,}25\,\mathrm{A} = 3\,\mathrm{V}$. Enaka je na obeh vejah.« -/
theorem primer3_par (U I U₁ U₂ I₃ : ℝ) (h : Mes U I U₁ U₂ 0.25 I₃ 6 12 4) :
    U₂ = 12 * 0.25 ∧ (12 : ℝ) * 0.25 = 3 ∧ 4 * I₃ = 12 * 0.25 := by
  obtain ⟨a, b, c, d, e⟩ := h
  exact ⟨d, by norm_num, by linarith⟩

example := primer3_par 9 1 6 3 0.75 (by norm_num [Mes])

/-- Primer 3, korak 2: tok skozi R₃ je 3/4 = 0,75 A.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-tok3
besedilo: »Tok skozi $R_3$: $I_3 = \dfrac{3\,\mathrm{V}}{4\,\Omega} = 0{,}75\,\mathrm{A}$.« -/
theorem primer3_tok3 (U I U₁ U₂ I₃ : ℝ) (h : Mes U I U₁ U₂ 0.25 I₃ 6 12 4) : I₃ = 3 / 4 ∧ (3 : ℝ) / 4 = 0.75 := by
  obtain ⟨a, b, c, d, e⟩ := h
  exact ⟨by linarith, by norm_num⟩

example := primer3_tok3 9 1 6 3 0.75 (by norm_num [Mes])

/-- Primer 3, korak 3: tok skozi R₁ je 0,25 + 0,75 = 1 A.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-tok
besedilo: »Tok skozi $R_1$ je vsota obeh vej: $I = 0{,}25 + 0{,}75 = 1\,\mathrm{A}$.« -/
theorem primer3_tok (U I U₁ U₂ I₃ : ℝ) (h : Mes U I U₁ U₂ 0.25 I₃ 6 12 4) : I = 0.25 + 0.75 ∧ (0.25 : ℝ) + 0.75 = 1 := by
  obtain ⟨a, b, c, d, e⟩ := h
  exact ⟨by linarith, by norm_num⟩

example := primer3_tok 9 1 6 3 0.75 (by norm_num [Mes])

/-- Primer 3, korak 4: voltmeter na R₁ kaže 6·1 = 6 V.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-voltmeter
besedilo: »Voltmeter na $R_1$: $U_1 = 6\,\Omega \cdot 1\,\mathrm{A} = 6\,\mathrm{V}$.« -/
theorem primer3_voltmeter (U I U₁ U₂ I₃ : ℝ) (h : Mes U I U₁ U₂ 0.25 I₃ 6 12 4) : U₁ = 6 * 1 ∧ (6 : ℝ) * 1 = 6 := by
  obtain ⟨a, b, c, d, e⟩ := h
  exact ⟨by linarith, by norm_num⟩

example := primer3_voltmeter 9 1 6 3 0.75 (by norm_num [Mes])

/-- Primer 3, korak 5: napetost vira je 6 + 3 = 9 V; po skupnem uporu 6 + 3 = 9 Ω pri 1 A je enako 9 V.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-vir
besedilo: »Napetost vira: $U = 6\,\mathrm{V} + 3\,\mathrm{V} = 9\,\mathrm{V}$. Preverba s skupnim uporom: vzporedna $12\,\Omega$ in $4\,\Omega$ dasta $3\,\Omega$, zato $R = 6 + 3 = 9\,\Omega$ in $9\,\Omega \cdot 1\,\mathrm{A} = 9\,\mathrm{V}$.« -/
theorem primer3_vir (U I U₁ U₂ I₃ : ℝ) (h : Mes U I U₁ U₂ 0.25 I₃ 6 12 4) :
    U = 6 + 3 ∧ (6 : ℝ) + 3 = 9 ∧ vzp 12 4 = 3 ∧ U = 9 * I ∧ (9 : ℝ) * 1 = 9 := by
  have h9 := preizkus_mesano U I U₁ U₂ 0.25 I₃ h
  obtain ⟨a, b, c, d, e⟩ := h
  exact ⟨by linarith, by norm_num, h9.1, h9.2.2, by norm_num⟩

example := primer3_vir 9 1 6 3 0.75 (by norm_num [Mes])

/-- Primer 3, odgovor: vezje je natanko določeno: vir 9 V, voltmeter 6 V.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer3-odgovor
besedilo: »Odgovor: vir ima $9\,\mathrm{V}$, voltmeter kaže $6\,\mathrm{V}$.« -/
theorem primer3_odgovor (U I U₁ U₂ I₃ : ℝ) :
    Mes U I U₁ U₂ 0.25 I₃ 6 12 4 ↔ U = 9 ∧ U₁ = 6 ∧ U₂ = 3 ∧ I₃ = 0.75 ∧ I = 1 := by
  unfold Mes; constructor <;> rintro ⟨a, b, c, d, e⟩ <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-! ## Primer 4 -/

/-- Primer 4 (obrazec): R = R₁ + R_T, I = U/R, U_T = R_T·I za zaporedno vezavo (upornik prvi, termistor drugi).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer4-obrazec
besedilo: »$R = R_1 + R_T$, $I = \dfrac{U}{R}$, $U_T = R_T I$« -/
theorem primer4_obrazec (U I U₁ UT R₁ RT : ℝ) (hR : 0 < R₁ + RT) (h : Zap U I U₁ UT R₁ RT) :
    I = U / (R₁ + RT) ∧ UT = RT * I ∧ UT = RT * (U / (R₁ + RT)) := by
  have := (primer1_obrazec U I U₁ UT R₁ RT hR.ne').mp h
  exact ⟨this.1, this.2.2, by rw [← this.1]; exact this.2.2⟩

example := primer4_obrazec 9 0.1 3 6 30 60 (by norm_num) (by norm_num [Zap])

/-- Primer 4, korak 1: skupni upor je 90 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer4-upor
besedilo: »Skupni upor: $R = 30\,\Omega + 60\,\Omega = 90\,\Omega$.« -/
theorem primer4_upor (U I U₁ UT R : ℝ) (hI : I ≠ 0) (h : Zap U I U₁ UT 30 60) : (U = R * I ↔ R = 30 + 60) ∧ (30 : ℝ) + 60 = 90 :=
  ⟨zaporedni_upor U I U₁ UT 30 60 R hI h, by norm_num⟩

example := primer4_upor 9 0.1 3 6 90 (by norm_num) (by norm_num [Zap])

/-- Primer 4, korak 2: tok je 9/90 = 0,1 A.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer4-tok
besedilo: »Tok: $I = \dfrac{9\,\mathrm{V}}{90\,\Omega} = 0{,}1\,\mathrm{A}$.« -/
theorem primer4_tok (I U₁ UT : ℝ) (h : Zap 9 I U₁ UT 30 60) : I = 9 / 90 ∧ (9 : ℝ) / 90 = 0.1 := by
  obtain ⟨a, b, c⟩ := h
  exact ⟨by linarith, by norm_num⟩

example := primer4_tok 0.1 3 6 (by norm_num [Zap])

/-- Primer 4, rešitev: U_T = 60·0,1 = 6 V, na 30 Ω so 3 V, skupaj 9 V; dvakrat večji upor ima vedno dvakrat večjo napetost.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#primer4-resitev
besedilo: »$U_T = 60\,\Omega \cdot 0{,}1\,\mathrm{A} = 6\,\mathrm{V}$. Na upornik $30\,\Omega$ ostanejo $3\,\mathrm{V}$, skupaj $9\,\mathrm{V}$. Dvakrat večji upor dobi dvakrat večjo napetost.« -/
theorem primer4_resitev (I U₁ UT : ℝ) : (Zap 9 I U₁ UT 30 60 ↔ I = 0.1 ∧ U₁ = 3 ∧ UT = 6) ∧ (60 : ℝ) * 0.1 = 6 ∧
    (3 : ℝ) + 6 = 9 ∧ ∀ U J V₁ V₂ R : ℝ, Zap U J V₁ V₂ R (2 * R) → V₂ = 2 * V₁ := by
  refine ⟨?_, by norm_num, by norm_num, ?_⟩
  · unfold Zap; constructor <;> rintro ⟨a, b, c⟩ <;> refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro U J V₁ V₂ R ⟨_, b, c⟩; rw [b, c]; ring

example := (primer4_resitev 0.1 3 6).2.2.2 9 0.1 3 6 30 (by norm_num [Zap])

/-! ## Pogoste napake -/

/-- Pogoste napake: v verigi porabnikov, kjer se na nobenem odseku med njimi naboj ne kopiči, je tok skozi vsakega enak toku skozi prvega.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#tok-se-ne-porabi
besedilo: »Tok se ne porabi, v zaporedni vezavi je povsod enak.« -/
theorem tok_se_ne_porabi (I : ℕ → ℝ) (q : ℕ → ℝ → ℝ) (t : ℝ) (hq : ∀ k s, q k s = q k 0)
    (h : ∀ k, HasDerivAt (q k) (I k - I (k + 1)) t) (k : ℕ) : I k = I 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [← ih]; exact (stik (q k) _ _ t (hq k) (h k)).symm

example := tok_se_ne_porabi (fun _ => 2) (fun _ _ => 5) 0 (fun _ _ => rfl)
  (fun _ => by simpa using hasDerivAt_const (0 : ℝ) (5 : ℝ)) 3

/-- Pogoste napake: 10 + 20 = 30 velja zaporedno; vzporedno teče iz istega vira večji tok, upor pa je manjši od 10 Ω; splošno je skupni upor vsaj
dveh vzporednih manjši od vsakega, tudi najmanjšega.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#napaka-sestevanje
besedilo: »Kdor sešteje $10\,\Omega + 20\,\Omega$, dobi $30\,\Omega$, a vzporedno je tok večji, upor pa manjši. Pravilo za preverbo: skupni vzporedni upor je manjši od najmanjšega.« -/
theorem napaka_sestevanje : (10 : ℝ) + 20 = 30 ∧
    (∀ U I U₁ U₂ J J₁ J₂ : ℝ, 0 < U → Zap U I U₁ U₂ 10 20 → Vzp U J J₁ J₂ 10 20 → I < J) ∧ vzp 10 20 < 30 ∧ vzp 10 20 < 10 ∧
    ∀ (n : ℕ) (R : Fin n → ℝ), 2 ≤ n → (∀ k, 0 < R k) → ∀ j, 1 / ∑ k, 1 / R k < R j := by
  refine ⟨by norm_num, ?_, by norm_num [vzp], by norm_num [vzp], fun n R hn hR j => manjsi_od_vseh hn R hR j⟩
  rintro U I U₁ U₂ J J₁ J₂ hU ⟨a, b, c⟩ ⟨d, e, f⟩
  linarith

example := napaka_sestevanje.2.1 12 0.4 4 8 1.8 1.2 0.6 (by norm_num) (by norm_num [Zap]) (by norm_num [Vzp])
example := napaka_sestevanje.2.2.2.2 2 (fun _ => 8) le_rfl (fun _ => by norm_num) 0

/-- Pogoste napake: iz 1/R = 7/48 je R = 48/7 in ne 7/48.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#napaka-obrat
besedilo: »Iz $\dfrac{1}{R} = \dfrac{1}{12} + \dfrac{1}{24} + \dfrac{1}{48} = \dfrac{7}{48}$ ni $R = \dfrac{7}{48}\,\Omega$. Na koncu ulomek obrni: $R = \dfrac{48}{7}\,\Omega$.« -/
theorem napaka_obrat (R : ℝ) : (1 / 12 + 1 / 24 + 1 / 48 : ℝ) = 7 / 48 ∧ (1 / R = 1 / 12 + 1 / 24 + 1 / 48 ↔ R = 48 / 7) ∧
    (48 / 7 : ℝ) ≠ 7 / 48 := ⟨by norm_num, (primer2_upor R).2.2.1, by norm_num⟩

/-- Pogoste napake: v vzporedni vezavi je napetost na vsaki veji R₁I₁ = R₂I₂ = U, tok pa se razdeli v deležih R₂/(R₁ + R₂) in R₁/(R₁ + R₂).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#napaka-napetost
besedilo: »Vsaka veja ima vso napetost med vozliščema. Deli se tok, ne napetost.« -/
theorem napaka_napetost (U I I₁ I₂ R₁ R₂ : ℝ) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂) :
    R₁ * I₁ = U ∧ R₂ * I₂ = U ∧ I₁ + I₂ = I ∧ I₁ = I * (R₂ / (R₁ + R₂)) ∧ I₂ = I * (R₁ / (R₁ + R₂)) := by
  have := (ampermeter_vzporedno R₁ h₁).1 U I I₁ I₂ R₂ h₂ h
  exact ⟨h.2.1.symm, h.2.2.symm, h.1.symm, this.1, this.2⟩

example := napaka_napetost 12 1.8 1.2 0.6 10 20 (by norm_num) (by norm_num) (by norm_num [Vzp])

/-- Pogoste napake: voltmeter z uporom r zaporedno z R pusti tok U/(R + r), ki gre z rastočim r proti 0.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#voltmeter-zaporedno
besedilo: »voltmeter zaporedno skoraj ustavi tok, ker ima velik upor.« -/
theorem voltmeter_zaporedno (U R : ℝ) (hU : 0 < U) (hR : 0 < R) : (∀ r, 0 < r → U / (R + r) < U / R) ∧
    Tendsto (fun r : ℝ => U / (R + r)) atTop (𝓝 0) :=
  ⟨(ampermeter U R hU hR).1, tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ R tendsto_id)⟩

example := (voltmeter_zaporedno 12 24 (by norm_num) (by norm_num)).1 10000000 (by norm_num)

/-! ## Povzetek -/

/-- Povzetek, zaporedno: isti tok, vsota napetosti, vsota uporov, večji upor ima večjo napetost.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#povzetek-zaporedno
besedilo: »Zaporedno: tok povsod enak, $U = U_1 + U_2$, $R = R_1 + R_2$; večji upor dobi večjo napetost.« -/
theorem povzetek_zaporedno (U I U₁ U₂ R₁ R₂ : ℝ) (hI : 0 < I) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Zap U I U₁ U₂ R₁ R₂) :
    U₁ / R₁ = U₂ / R₂ ∧ U = U₁ + U₂ ∧ (∀ R, U = R * I ↔ R = R₁ + R₂) ∧ (R₁ < R₂ ↔ U₁ < U₂) := by
  refine ⟨?_, h.1, fun R => zaporedni_upor U I U₁ U₂ R₁ R₂ R hI.ne' h, (zgled_zaporedno 0 0 0).2.2.2 U I U₁ U₂ R₁ R₂ hI h⟩
  rw [h.2.1, h.2.2]; field_simp

example := povzetek_zaporedno 12 0.4 4 8 10 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Zap])

/-- Povzetek, vzporedno: enaka napetost, vsota tokov, obratne vrednosti, skupni upor manjši od obeh.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#povzetek-vzporedno
besedilo: »Vzporedno: napetost na vseh vejah enaka, $I = I_1 + I_2$, $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$; skupni upor je manjši od najmanjšega.« -/
theorem povzetek_vzporedno (U I I₁ I₂ R₁ R₂ R : ℝ) (hU : U ≠ 0) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂)
    (hR : U = R * I) : R₁ * I₁ = R₂ * I₂ ∧ I = I₁ + I₂ ∧ 1 / R = 1 / R₁ + 1 / R₂ ∧ R < min R₁ R₂ := by
  have ho := obratne_vrednosti U I I₁ I₂ R₁ R₂ R hU h₁ h₂ h hR
  refine ⟨h.2.1.symm.trans h.2.2, h.1, ho, ?_⟩
  rw [vzp_iz_obratnih h₁ h₂ ho, vzp, lt_min_iff, div_lt_iff₀ (by positivity), div_lt_iff₀ (by positivity)]
  constructor <;> nlinarith [mul_pos h₁ h₁, mul_pos h₂ h₂]

example := povzetek_vzporedno 12 1.8 1.2 0.6 10 20 (20 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vzp])
  (by norm_num)

/-- Povzetek: dva vzporedna R₁R₂/(R₁ + R₂), n enakih R₀/n (tokovi po Ohmovem zakonu, U ≠ 0).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#povzetek-dva-in-n
besedilo: »Dva vzporedna: $R = \dfrac{R_1 R_2}{R_1 + R_2}$; $n$ enakih: $\dfrac{R_0}{n}$.« -/
theorem povzetek_dva_in_n (U : ℝ) (hU : U ≠ 0) : (∀ I I₁ I₂ R₁ R₂ R : ℝ, 0 < R₁ → 0 < R₂ → Vzp U I I₁ I₂ R₁ R₂ → U = R * I →
      R = R₁ * R₂ / (R₁ + R₂)) ∧ ∀ (n : ℕ) (R₀ S J : ℝ) (i : Fin n → ℝ), 0 < n → 0 < R₀ → (∀ k, U = R₀ * i k) →
      J = ∑ k, i k → U = S * J → S = R₀ / n :=
  ⟨fun I I₁ I₂ R₁ R₂ R h₁ h₂ h hR => (dva_in_n U I I₁ I₂ R₁ R₂ R hU h₁ h₂ h hR).1,
    fun _ R₀ S J i hn h₀ hi hJ hS => n_enakih hn U R₀ S J i hU h₀ hi hJ hS⟩

example := (povzetek_dva_in_n 12 (by norm_num)).1 1.8 1.2 0.6 10 20 (20 / 3) (by norm_num) (by norm_num) (by norm_num [Vzp])
  (by norm_num)
example := (povzetek_dva_in_n 12 (by norm_num)).2 3 6 2 6 (fun _ => 2) (by norm_num) (by norm_num) (fun _ => by norm_num)
  (by norm_num) (by norm_num)

/-- Povzetek: mešano vezje: najprej par nadomestimo z `vzp`, nato prištejemo R₁; dobljeni tok se po vejah deli v deležih R₃/(R₂ + R₃), R₂/(R₂ + R₃).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#povzetek-mesano
besedilo: »Mešano vezje poenostavljaš od znotraj navzven, nato tok razdeliš nazaj po vejah.« -/
theorem povzetek_mesano (U I U₁ U₂ I₂ I₃ R₁ R₂ R₃ : ℝ) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h₃ : 0 < R₃)
    (h : Mes U I U₁ U₂ I₂ I₃ R₁ R₂ R₃) :
    I = U / (R₁ + R₂ * R₃ / (R₂ + R₃)) ∧ I₂ = I * (R₃ / (R₂ + R₃)) ∧ I₃ = I * (R₂ / (R₂ + R₃)) := by
  have hm := mes_nad h₂ h₃ h
  refine ⟨?_, hm.2.1, hm.2.2⟩
  rw [eq_div_iff (by positivity)]
  have := hm.1
  rw [vzp] at this; linarith

example := povzetek_mesano 9 1 6 3 0.25 0.75 6 12 4 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Mes])

/-- Vzporedni upor je manjši od prvega in mu je pri velikem drugem uporu poljubno blizu.
pomozno -/
theorem lim_velik (R : ℝ) (hR : 0 < R) : (∀ r, 0 < r → vzp R r < R) ∧ Tendsto (fun r : ℝ => vzp R r) atTop (𝓝 R) := by
  constructor
  · intro r hr
    rw [vzp, div_lt_iff₀ (by positivity)]; nlinarith [mul_pos hR hR]
  · have h : Tendsto (fun r : ℝ => R - R * R / (R + r)) atTop (𝓝 (R - 0)) :=
      tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ R tendsto_id))
    rw [sub_zero] at h
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with r hr
    have : R + r ≠ 0 := by positivity
    rw [vzp]; field_simp; ring

/-- Povzetek: zakaj majhen in velik upor: zaporedni ampermeter r → 0 toka ne spremeni, vzporedni voltmeter r → ∞ pa ne nadomestnega upora porabnika.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#povzetek-merilnika
besedilo: »Ampermeter zaporedno (majhen upor), voltmeter vzporedno (velik upor).« -/
theorem povzetek_merilnika (U R : ℝ) (hR : 0 < R) : Tendsto (fun r : ℝ => U / (R + r)) (𝓝 0) (𝓝 (U / R)) ∧
    Tendsto (fun r : ℝ => vzp R r) atTop (𝓝 R) := ⟨lim_majhen U R hR, (lim_velik R hR).2⟩

example := povzetek_merilnika 12 24 (by norm_num)

/-! ## Drugače -/

/-- Na sliki: pri enaki višini (napetosti) nese rokav z manjšim uporom več vode (večji tok); tokova se seštejeta (20 + 10 = 30).
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#reka-vzporedno
besedilo: »Vode je skupaj toliko, kot je je prej teklo v enem koritu (tokova se seštejeta). Širši rokav (manjši upor) nese več vode.« -/
theorem reka_vzporedno (U I I₁ I₂ R₁ R₂ : ℝ) (hU : 0 < U) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Vzp U I I₁ I₂ R₁ R₂) :
    I = I₁ + I₂ ∧ (R₁ < R₂ ↔ I₂ < I₁) := by
  have ht := vzp_tok h₁ h₂ h
  refine ⟨h.1, ?_⟩
  rw [ht.1, ht.2.1, div_lt_div_iff_of_pos_left hU h₂ h₁]

example := reka_vzporedno 1 30 20 10 0.05 0.1 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vzp])

/-- Na sliki: skozi obe brzici teče isti tok, višina U se razdeli; večji upor pomeni večjo izgubo višine.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#reka-zaporedno
besedilo: »Skozi obe teče ista voda (enak tok), višina se razdeli: kjer je brzica bolj strma (večji upor), voda izgubi več višine.« -/
theorem reka_zaporedno (U I U₁ U₂ R₁ R₂ : ℝ) (hI : 0 < I) (h₁ : 0 < R₁) (h₂ : 0 < R₂) (h : Zap U I U₁ U₂ R₁ R₂) :
    U₁ / R₁ = U₂ / R₂ ∧ U₁ + U₂ = U ∧ (R₁ < R₂ ↔ U₁ < U₂) := by
  have := povzetek_zaporedno U I U₁ U₂ R₁ R₂ hI h₁ h₂ h
  exact ⟨this.1, h.1.symm, this.2.2.2⟩

example := reka_zaporedno 12 0.4 4 8 10 20 (by norm_num) (by norm_num) (by norm_num) (by norm_num [Zap])

/-- Na sliki: nov vzporedni porabnik S > 0 poveča tok (U > 0) in zmanjša skupni upor R obstoječega vezja.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#nov-porabnik
besedilo: »Vsak nov rokav reki olajša pot, zato steče več vode. Tako tudi vsak nov vzporedni porabnik zmanjša skupni upor.« -/
theorem nov_porabnik (U R S I J J₁ J₂ : ℝ) (hU : 0 < U) (hR : 0 < R) (hS : 0 < S) (hI : U = R * I) (h : Vzp U J J₁ J₂ R S) :
    I < J ∧ vzp R S < R := by
  refine ⟨?_, (lim_velik R hR).1 S hS⟩
  obtain ⟨a, b, c⟩ := h
  have e : J₁ = I := mul_left_cancel₀ hR.ne' (by linarith)
  have p : 0 < J₂ := (mul_pos_iff_of_pos_left hS).mp (by linarith)
  linarith

example := nov_porabnik 12 10 20 1.2 1.8 1.2 0.6 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [Vzp])

/-- Bolj natančno: izpeljava vzporednega obrazca (I = U/R ≠ 0) in obnašanje pri zelo velikem R₂: 1/R₂ → 0 in R → R₁.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#izpeljava-vzporedno
besedilo: »Iz $I = I_1 + I_2$ in $I_k = \dfrac{U}{R_k}$ dobiš $\dfrac{U}{R} = \dfrac{U}{R_1} + \dfrac{U}{R_2}$. Deliš z $U$ in imaš $\dfrac{1}{R} = \dfrac{1}{R_1} + \dfrac{1}{R_2}$. Če je $R_2$ zelo velik, je $\dfrac{1}{R_2}$ skoraj nič in $R$ skoraj enak $R_1$.« -/
theorem izpeljava_vzporedno (U I I₁ I₂ R₁ R₂ R : ℝ) (hU : U ≠ 0) (h₁ : 0 < R₁) (h : I = I₁ + I₂)
    (h' : I₁ = U / R₁) (h'' : I₂ = U / R₂) (hR : I = U / R) :
    U / R = U / R₁ + U / R₂ ∧ 1 / R = 1 / R₁ + 1 / R₂ ∧ Tendsto (fun r : ℝ => 1 / r) atTop (𝓝 0) ∧
      Tendsto (fun r : ℝ => vzp R₁ r) atTop (𝓝 R₁) := by
  have e : U / R = U / R₁ + U / R₂ := by rw [← hR, h, h', h'']
  refine ⟨e, ?_, tendsto_const_nhds.div_atTop tendsto_id, (lim_velik R₁ h₁).2⟩
  apply mul_left_cancel₀ hU
  rw [mul_add, mul_one_div, mul_one_div, mul_one_div, e]

example := izpeljava_vzporedno 12 1.8 1.2 0.6 10 20 (20 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)

/-- Bolj natančno, delilnik: U₁ = U·R₁/(R₁ + R₂), napetosti sta v razmerju uporov, in ko upor R₁ (termistor) pade, pade tudi njegova napetost.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#delilnik
besedilo: »Pri dveh zaporednih uporih velja $U_1 = U \dfrac{R_1}{R_1 + R_2}$. Napetosti sta v istem razmerju kot upora. Na tem temelji termometer iz Primera 4: ko se zjutraj termistor segreje in mu upor pade, pade tudi njegova napetost.« -/
theorem delilnik (U R₂ : ℝ) (hU : 0 < U) (h₂ : 0 < R₂) :
    (∀ I U₁ U₂ R₁, 0 < R₁ → Zap U I U₁ U₂ R₁ R₂ → U₁ = U * (R₁ / (R₁ + R₂)) ∧ U₁ / U₂ = R₁ / R₂) ∧
    ∀ R₁ R₁' : ℝ, 0 < R₁' → R₁' < R₁ → U * (R₁' / (R₁' + R₂)) < U * (R₁ / (R₁ + R₂)) := by
  constructor
  · intro I U₁ U₂ R₁ h₁ h
    have hs : 0 < R₁ + R₂ := by positivity
    have hp := (primer1_obrazec U I U₁ U₂ R₁ R₂ hs.ne').mp h
    have hI : I ≠ 0 := by rw [hp.1]; positivity
    refine ⟨by rw [hp.2.1, hp.1]; ring, ?_⟩
    rw [hp.2.1, hp.2.2, mul_div_mul_right _ _ hI]
  · intro R₁ R₁' h' hlt
    apply mul_lt_mul_of_pos_left _ hU
    rw [div_lt_div_iff₀ (by positivity) (by linarith)]
    nlinarith [mul_lt_mul_of_pos_right hlt h₂]

example := (delilnik 9 30 (by norm_num) (by norm_num)).1 0.1 6 3 60 (by norm_num) (by norm_num [Zap])
example := (delilnik 9 30 (by norm_num) (by norm_num)).2 60 40 (by norm_num) (by norm_num)

/-- Bolj natančno: porabnik R ob voltmetru 10 MΩ ima relativno R/(R + 10⁷) manjši upor: pri R ≤ 1000 Ω je razlika pod 0,01 %, pri
R ≥ 1 MΩ pa več kot 9 %.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#pravi-voltmeter
besedilo: »Porabnik skupaj z voltmetrom ob sebi ima zato malo manjši upor kot porabnik sam. Pri majhnih uporih je razlika neopazna, pri uporih reda megaohmov pa ne več.« -/
theorem pravi_voltmeter (R : ℝ) (hR : 0 < R) : vzp R (10 * 10 ^ 6) < R ∧ (R ≤ 1000 → (R - vzp R (10 * 10 ^ 6)) / R < 0.0001) ∧
    (10 ^ 6 ≤ R → 0.09 < (R - vzp R (10 * 10 ^ 6)) / R) := by
  have e : (R - vzp R (10 * 10 ^ 6)) / R = R / (R + 10 * 10 ^ 6) := by rw [vzp]; field_simp; ring
  refine ⟨(lim_velik R hR).1 _ (by norm_num), fun h => ?_, fun h => ?_⟩ <;> rw [e]
  · rw [div_lt_iff₀ (by positivity)]; linarith
  · rw [lt_div_iff₀ (by positivity)]; linarith

example := (pravi_voltmeter 1000 (by norm_num)).2.1 (by norm_num)
example := (pravi_voltmeter 1000000 (by norm_num)).2.2 (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1, napačno: ampermeter z uporom r vzporedno s porabnikom R na stalni napetosti: tok U/R + U/r naraste čez vse meje, ko gre r proti 0.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz1-kratek-stik
besedilo: »Ampermeter ima majhen upor in bi vzporedno naredil kratek stik.« -/
theorem kviz1_kratek_stik (U R : ℝ) (hU : 0 < U) : Tendsto (fun r : ℝ => U / R + U / r) (𝓝[>] 0) atTop := by
  have h : Tendsto (fun r : ℝ => U / r) (𝓝[>] 0) atTop := by
    simpa only [div_eq_mul_inv] using tendsto_inv_nhdsGT_zero.const_mul_atTop hU
  exact tendsto_atTop_add_const_left _ (U / R) h

example := kviz1_kratek_stik 12 24 (by norm_num)

/-- Kviz 1: med porabnikom in ampermetrom v isti veji se naboj ne kopiči, zato ampermeter meri tok skozi porabnik.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz1
besedilo: »V zaporedni vezavi je tok povsod enak, zato ampermeter v isti veji pokaže tok skozi porabnik.« -/
theorem kviz1 (q : ℝ → ℝ) (Ip Ia t : ℝ) (hq : ∀ s, q s = q 0) (h : HasDerivAt q (Ip - Ia) t) : Ia = Ip :=
  (stik q Ip Ia t hq h).symm

example := kviz1 (fun _ => 3) 0.4 0.4 0 (fun _ => rfl) (by simpa using hasDerivAt_const (0 : ℝ) (3 : ℝ))

/-- Kviz 2: upori štirih vezav treh upornikov po 6 Ω so 2, 4, 9 in 18 Ω, urejeni naraščajoče.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz2
besedilo: »Skupni upori: $\dfrac{6}{3} = 2\,\Omega$; $\dfrac{12 \cdot 6}{12 + 6} = 4\,\Omega$; $3 + 6 = 9\,\Omega$; $3 \cdot 6 = 18\,\Omega$« -/
theorem kviz2 : vzp (vzp 6 6) 6 = 6 / 3 ∧ (6 : ℝ) / 3 = 2 ∧ vzp (6 + 6) 6 = 12 * 6 / (12 + 6) ∧ (12 * 6 / (12 + 6) : ℝ) = 4 ∧
    vzp 6 6 + 6 = 3 + 6 ∧ (3 : ℝ) + 6 = 9 ∧ (6 : ℝ) + 6 + 6 = 3 * 6 ∧ (3 : ℝ) * 6 = 18 ∧ (2 : ℝ) < 4 ∧ (4 : ℝ) < 9 ∧ (9 : ℝ) < 18 := by
  norm_num [vzp]

/-- Kviz 3, napačno: 100 + 1 = 101 je zaporedni upor; vzporedni je manjši od 1 Ω, najmanjšega.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz3-vsota
besedilo: »Upora si seštel. To velja za zaporedno vezavo; vzporedni upor je manjši od najmanjšega.« -/
theorem kviz3_vsota : (100 : ℝ) + 1 = 101 ∧ vzp 100 1 ≠ 101 ∧ vzp 100 1 < min 100 1 := by norm_num [vzp]

/-- Kviz 3, napačno: povprečje je 50,5; vzporedni upor je manjši od 1 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz3-povprecje
besedilo: »To je povprečje. Vzporedni upor ni povprečje, ampak je manjši od $1\,\Omega$.« -/
theorem kviz3_povprecje : ((100 : ℝ) + 1) / 2 = 50.5 ∧ vzp 100 1 ≠ 50.5 ∧ vzp 100 1 < 1 := by norm_num [vzp]

/-- Kviz 3, napačno: vsota obratnih vrednosti je 1,01 = 1/R; pravi upor je R = 1/1,01.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz3-obrat
besedilo: »To je $\dfrac{1}{R}$. Na koncu moraš ulomek obrniti: $R = \dfrac{1}{1{,}01}$.« -/
theorem kviz3_obrat (R : ℝ) (h : 1 / R = 1 / 100 + 1 / 1) : 1 / R = 1.01 ∧ R = 1 / 1.01 ∧ R ≠ 1.01 := by
  have e : 1 / R = 1.01 := by rw [h]; norm_num
  have e' : R = 1 / 1.01 := by rw [← e, one_div_one_div]
  exact ⟨e, e', by rw [e']; norm_num⟩

example := kviz3_obrat (100 / 101) (by norm_num)

/-- Kviz 3: R = 100/101 ≈ 0,99 Ω, le malo manj kot 1 Ω; skozi 1 Ω teče 100/101 (nad 99 %) vsega toka.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz3
besedilo: »$R = \dfrac{100 \cdot 1}{100 + 1} \approx 0{,}99\,\Omega$. Skoraj ves tok teče skozi $1\,\Omega$, velik upor ob njem skupni upor le malo zmanjša.« -/
theorem kviz3 (U I I₁ I₂ : ℝ) (h : Vzp U I I₁ I₂ 100 1) : U = 100 * 1 / (100 + 1) * I ∧ |(100 * 1 / (100 + 1) : ℝ) - 0.99| < 0.005 ∧
    I₂ = 100 / 101 * I ∧ (0.99 : ℝ) < 100 / 101 ∧ (1 : ℝ) - 100 * 1 / (100 + 1) < 0.01 := by
  refine ⟨vzp_nad (by norm_num) (by norm_num) h, by norm_num [abs_lt], ?_, by norm_num, by norm_num⟩
  obtain ⟨a, b, c⟩ := h
  linarith

example := kviz3 100 101 1 100 (by norm_num [Vzp])

/-- Kviz 4, napačno: vsota vseh treh da 12/13 ≈ 0,92 A; par 6 Ω in 3 Ω ima 2 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz4-vsota
besedilo: »Vse tri upore si seštel. Upora $6\,\Omega$ in $3\,\Omega$ sta vzporedno: skupaj imata $2\,\Omega$.« -/
theorem kviz4_vsota : (4 : ℝ) + 6 + 3 = 13 ∧ |(12 / 13 : ℝ) - 0.92| < 0.005 ∧ (12 / 13 : ℝ) ≠ 2 ∧ vzp 6 3 = 2 := by
  norm_num [vzp, abs_lt]

/-- Kviz 4, napačno: 1/R = 1/6 + 1/3 = 0,5 vzeto kot upor da 12/4,5 ≈ 2,67 A; obrnjeno je R = 2 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz4-obrat
besedilo: »Za vzporedni par si vzel $\dfrac{1}{R} = 0{,}5$ kot upor. Obrni: par ima $2\,\Omega$.« -/
theorem kviz4_obrat : (1 / 6 + 1 / 3 : ℝ) = 0.5 ∧ |(12 / (4 + 0.5) : ℝ) - 2.67| < 0.005 ∧ (12 / (4 + 0.5) : ℝ) ≠ 2 ∧
    (1 / 0.5 : ℝ) = 2 ∧ vzp 6 3 = 2 := by norm_num [vzp, abs_lt]

/-- Kviz 4: vezje 4 Ω zaporedno s parom 6 Ω in 3 Ω na 12 V ima tok 2 A (edina rešitev), par 2 Ω, skupaj 6 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz4
besedilo: »Vzporedni par: $\dfrac{6 \cdot 3}{6 + 3} = 2\,\Omega$. Skupaj $4 + 2 = 6\,\Omega$, tok $I = \dfrac{12}{6} = 2\,\mathrm{A}$.« -/
theorem kviz4 (I U₁ U₂ I₂ I₃ : ℝ) : (Mes 12 I U₁ U₂ I₂ I₃ 4 6 3 ↔ I = 2 ∧ U₁ = 8 ∧ U₂ = 4 ∧ I₂ = 2 / 3 ∧ I₃ = 4 / 3) ∧
    vzp 6 3 = 6 * 3 / (6 + 3) ∧ (6 * 3 / (6 + 3) : ℝ) = 2 ∧ (4 : ℝ) + 2 = 6 ∧ (12 : ℝ) / 6 = 2 := by
  refine ⟨?_, rfl, by norm_num, by norm_num, by norm_num⟩
  unfold Mes; constructor <;> rintro ⟨a, b, c, d, e⟩ <;> refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- Kviz 5: vezje je natanko določeno: tok 4/20 = 0,2 A, na R_x je 12 − 4 = 8 V, R_x = 8/0,2 = 40 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz5
besedilo: »Tok: $I = \dfrac{4\,\mathrm{V}}{20\,\Omega} = 0{,}2\,\mathrm{A}$. Na $R_x$ je $12 - 4 = 8\,\mathrm{V}$, zato $R_x = \dfrac{8\,\mathrm{V}}{0{,}2\,\mathrm{A}} = 40\,\Omega$.« -/
theorem kviz5 (I Ux Rx : ℝ) : (Zap 12 I 4 Ux 20 Rx ↔ I = 0.2 ∧ Ux = 8 ∧ Rx = 40) ∧ (4 : ℝ) / 20 = 0.2 ∧ (12 : ℝ) - 4 = 8 ∧
    (8 : ℝ) / 0.2 = 40 := by
  refine ⟨?_, by norm_num, by norm_num, by norm_num⟩
  constructor
  · rintro ⟨a, b, c⟩
    have hI : I = 0.2 := by linarith
    rw [hI] at c
    exact ⟨hI, by linarith, by linarith⟩
  · rintro ⟨rfl, rfl, rfl⟩; norm_num [Zap]

/-- Kviz 5, napačno: 12/0,2 = 60 Ω je skupni upor; brez 20 Ω ostane 40 Ω.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz5-skupni
besedilo: »To je skupni upor kroga, $\dfrac{12\,\mathrm{V}}{0{,}2\,\mathrm{A}}$. Odšteti moraš še $20\,\Omega$« -/
theorem kviz5_skupni (I Ux Rx : ℝ) (h : Zap 12 I 4 Ux 20 Rx) : 20 + Rx = 12 / 0.2 ∧ (12 : ℝ) / 0.2 = 60 ∧ Rx = 60 - 20 ∧
    (60 : ℝ) ≠ 40 := by
  have := ((kviz5 I Ux Rx).1.mp h).2.2
  rw [this]; norm_num

example := kviz5_skupni 0.2 8 40 (by norm_num [Zap])

/-- Kviz 5, napačno: obrnjeno razmerje 20·4/8 da 10 Ω; na R_x je 8 V, dvakrat več kot 4 V, zato je večji R_x = 2·20.
trditev: FIZ-TEK-OS/vezja-z-vec-porabniki#kviz5-razmerje
besedilo: »Razmerje si obrnil. Večji upor dobi večjo napetost: na $R_x$ je $8\,\mathrm{V}$, dvakrat več kot na $20\,\Omega$.« -/
theorem kviz5_razmerje (I Ux Rx : ℝ) (h : Zap 12 I 4 Ux 20 Rx) : (20 : ℝ) * (4 / 8) = 10 ∧ Rx ≠ 10 ∧ Ux = 8 ∧ Ux = 2 * 4 ∧
    Rx = 2 * 20 := by
  have := (kviz5 I Ux Rx).1.mp h
  rw [this.2.1, this.2.2]; norm_num

example := kviz5_razmerje 0.2 8 40 (by norm_num [Zap])

end Evklid.Lekcije.FIZ_TEK_OS.VezjaZVecPorabniki
