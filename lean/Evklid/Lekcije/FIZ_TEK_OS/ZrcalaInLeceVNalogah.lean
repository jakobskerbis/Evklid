/-
vir: content/lessons/FIZ-TEK-OS/zrcala-in-lece-v-nalogah.md
sha256: 88fb76aec48c9a999fa09f905a173b7bf1d241cbead233873dac01eefeb89efc
Model: dolžine so realna števila v eni enoti (m ali cm, povedano pri izreku; enote so izpuščene). Ravno zrcalo je premica x = 0; odbojni zakon (kota do
pravokotnice sta enaka) je predpostavka in določa odbojišče. Slika točke (x, y) je (−x, y). Leča je tanka, v osi x = 0, svetloba gre v desno: žarek, ki pade
nanjo na višini y s strmino k, gre naprej s strmino `smer f y k` = k − y/f (zakon tanke leče za žarke blizu osi, privzet). Iz njega so izpeljani vsi trije
značilni žarki, enačba leče in povečava. `Slika a b f` je enačba leče z a, f > 0, b ≠ 0; b < 0 pomeni sliko na strani predmeta (navidezna). Višina slike −P·b/a:
negativna je obrnjena, pozitivna pokončna. »Zelo oddaljen« je limita a → ∞, »≈« meja napake pol zadnjega zapisanega mesta.
Ni v Leanu: da odbojni zakon in zakon leče veljata za resnično svetlobo, definicije (gorišče, optična os, navidezna in realna slika), svetlost slike
pri zakriti leči (dokazano je, da se preostali žarki zberejo v isti točki), napake debelih leč, število slik med dvema zrcaloma pod kotom, simulaciji, poskusi, risbe.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_TEK_OS.ZrcalaInLeceVNalogah

open Filter Topology

/-- Odbojni zakon: žarek iz točke na višini y do oči na višini o, obe d pred zrcalom, se odbije na višini s, če sta kota do pravokotnice enaka. -/
def Odboj (d y o s : ℝ) : Prop := Real.arctan ((y - s) / d) = Real.arctan ((s - o) / d)

/-- Slika točke v zrcalu x = 0. -/
def zrcalna (p : ℝ × ℝ) : ℝ × ℝ := (-p.1, p.2)

/-- Strmina žarka po tanki leči: pred lečo k, višina na leči y, goriščna razdalja f. -/
noncomputable def smer (f y k : ℝ) : ℝ := k - y / f

/-- Višina žarka na razdalji x za lečo; žarek gre iz vrha predmeta (a pred lečo, višina P) skozi lečo na višini y. -/
noncomputable def visina (P a f y x : ℝ) : ℝ := y + x * smer f y ((y - P) / a)

/-- Enačba leče s pogoji: predmet a > 0 pred zbiralno lečo f > 0, slika na razdalji b ≠ 0 (b < 0: na strani predmeta). -/
def Slika (a b f : ℝ) : Prop := 0 < a ∧ 0 < f ∧ b ≠ 0 ∧ 1 / a + 1 / b = 1 / f

/-! ## Ravno zrcalo -/

/-- Odbojišče je na sredini med višinama.
pomozno -/
theorem sredina {d y o s : ℝ} (hd : d ≠ 0) : Odboj d y o s ↔ s = (y + o) / 2 := by
  rw [Odboj, Real.arctan_inj, div_left_inj₀ hd]
  constructor <;> intro h <;> linarith

/-- Razlaga: žarek iz (a, y) se na zrcalu na višini s odbije v smer (a, s − y); vsi podaljški nazaj gredo skozi (−a, y), dva različna odbita žarka
pa se drugje ne sekata.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#odbiti-zarki
besedilo: »Žarki iz točke predmeta se po odboju razhajajo, kot da bi prihajali iz točke za zrcalom.« -/
theorem odbiti_zarki (a y : ℝ) (ha : 0 < a) : (∀ s : ℝ, ∃ t < 0, (t * a, s + t * (s - y)) = (-a, y)) ∧
    ∀ s s' t t' : ℝ, s ≠ s' → (t * a, s + t * (s - y)) = (t' * a, s' + t' * (s' - y)) → (t * a, s + t * (s - y)) = (-a, y) := by
  constructor
  · intro s; exact ⟨-1, by norm_num, by ext <;> simp⟩
  · intro s s' t t' hs h
    rw [Prod.mk.injEq] at h
    obtain ⟨h₁, h₂⟩ := h
    have e : t = t' := mul_right_cancel₀ ha.ne' h₁
    subst e
    have h3 : (s - s') * (1 + t) = 0 := by linear_combination h₂
    rcases mul_eq_zero.mp h3 with h0 | h0
    · exact absurd (sub_eq_zero.mp h0) hs
    · have : t = -1 := by linarith
      subst this; ext <;> simp

example := (odbiti_zarki 1 2 (by norm_num)).2 1 3 (-1) (-1) (by norm_num) (by norm_num)

/-- Razlaga: slika je enako velika (razdalje med točkami se ohranijo), pokončna (višine ostanejo) in enako daleč za zrcalom.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#slika-v-zrcalu
besedilo: »Slika v ravnem zrcalu je zrcalna slika predmeta čez ravnino zrcala: enako velika, pokončna in enako daleč **za** zrcalom, kot je predmet pred njim.« -/
theorem slika_v_zrcalu (p q : ℝ × ℝ) : ((zrcalna p).1 - (zrcalna q).1) ^ 2 + ((zrcalna p).2 - (zrcalna q).2) ^ 2 =
      (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 ∧ (p.2 < q.2 ↔ (zrcalna p).2 < (zrcalna q).2) ∧ |(zrcalna p).1| = |p.1| ∧
    (0 < p.1 ↔ (zrcalna p).1 < 0) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [zrcalna]
  · ring
  · exact abs_neg _
  · rw [neg_lt_zero]

/-- Razlaga: 1,5 m pred zrcalom je slika 1,5 + 1,5 = 3 m od tebe; pri hitrosti 1 m/s (razdalja do zrcala 1,5 − t) se razdalja do slike manjša z 2 m/s.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#vprasanje-zrcalo
besedilo: »$3\,\mathrm{m}$, ker je slika še $1{,}5\,\mathrm{m}$ za zrcalom. Če greš proti zrcalu z $1\,\mathrm{m/s}$, se ti slika približuje z $2\,\mathrm{m/s}$« -/
theorem vprasanje_zrcalo (y t : ℝ) : (1.5 : ℝ) - (zrcalna (1.5, y)).1 = 3 ∧
    HasDerivAt (fun t : ℝ => (1.5 - t) - (zrcalna (1.5 - t, y)).1) (-2) t := by
  constructor
  · norm_num [zrcalna]
  · have h : HasDerivAt (fun t : ℝ => 3 - 2 * t) (-2) t := by
      simpa using ((hasDerivAt_id t).const_mul (2 : ℝ)).const_sub 3
    convert h using 2
    simp only [zrcalna]; ring

/-- Razlaga: iz enakih kotov: žarek s temena H se odbije na (H + o)/2, s stopal 0 na o/2; med njima je (H − o)/2 + o/2 = H/2.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#pol-visine
besedilo: »Ker sta kota enaka, se žarek s temena, ki pride v tvoje oči, odbije od zrcala na sredini med temenom in očmi. Žarek s stopal se odbije na polovici višine oči. Med tema mestoma je pol razdalje od temena do oči in pol razdalje od oči do stopal, skupaj pol tvoje višine. Zrcalo, v katerem se vidiš v celoti, je zato visoko polovico tvoje višine.« -/
theorem pol_visine (d H o s₁ s₂ : ℝ) (hd : 0 < d) (h₁ : Odboj d H o s₁) (h₂ : Odboj d 0 o s₂) :
    s₁ = (H + o) / 2 ∧ s₂ = o / 2 ∧ s₁ - s₂ = (H - o) / 2 + o / 2 ∧ s₁ - s₂ = H / 2 := by
  rw [sredina hd.ne'] at h₁ h₂
  refine ⟨h₁, ?_, ?_, ?_⟩ <;> linarith

example := pol_visine 1 1.6 1.5 1.55 0.75 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num))

/-- Premisli: odbojišča so za vsako oddaljenost d > 0 ista (sredine višin), del zrcala s sliko obraza od y₁ do y₂ je vedno pol tako visok kot obraz.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#korak-nazaj
besedilo: »Obe meji sta določeni s polovicami višin (teme in oči, oči in stopala), oddaljenost pa v račun sploh ne pride. Oznaki ostaneta na istem mestu, slika obraza na zrcalu je vedno pol tako visoka kot obraz.« -/
theorem korak_nazaj (d d' y₁ y₂ o s₁ s₂ s₁' s₂' : ℝ) (hd : 0 < d) (hd' : 0 < d') (h₁ : Odboj d y₁ o s₁) (h₂ : Odboj d y₂ o s₂)
    (h₁' : Odboj d' y₁ o s₁') (h₂' : Odboj d' y₂ o s₂') : s₁ = (y₁ + o) / 2 ∧ s₁' = s₁ ∧ s₂' = s₂ ∧ s₂ - s₁ = (y₂ - y₁) / 2 := by
  rw [sredina hd.ne'] at h₁ h₂
  rw [sredina hd'.ne'] at h₁' h₂'
  refine ⟨h₁, ?_, ?_, ?_⟩ <;> linarith

example := korak_nazaj 1 2 1.4 1.6 1.5 1.45 1.55 1.45 1.55 (by norm_num) (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num)) ((sredina (by norm_num)).mpr (by norm_num)) ((sredina (by norm_num)).mpr (by norm_num))

/-! ## Zbiralna leča -/

/-- Razdalja slike iz enačbe leče.
pomozno -/
theorem b_enacba {a b f : ℝ} (h : Slika a b f) : b * (a - f) = a * f := by
  obtain ⟨ha, hf, hb, h⟩ := h
  have ha' := ha.ne'
  have hf' := hf.ne'
  field_simp at h
  linear_combination -h

/-- Enačba leče iz oblike brez ulomkov.
pomozno -/
theorem slika_iz {a b f : ℝ} (ha : 0 < a) (hf : 0 < f) (hb : b ≠ 0) (h : b * (a - f) = a * f) : Slika a b f := by
  refine ⟨ha, hf, hb, ?_⟩
  have ha' := ha.ne'
  have hf' := hf.ne'
  field_simp
  linear_combination -h

/-- Pri zelo oddaljenem predmetu gre razdalja slike proti f.
pomozno -/
theorem dalec (f : ℝ) (hf : 0 < f) : Tendsto (fun a : ℝ => 1 / (1 / f - 1 / a)) atTop (𝓝 f) := by
  have h : Tendsto (fun a : ℝ => 1 / f - 1 / a) atTop (𝓝 (1 / f - 0)) :=
    tendsto_const_nhds.sub (tendsto_const_nhds.div_atTop tendsto_id)
  rw [sub_zero] at h
  have h1 : Tendsto (fun a : ℝ => 1 / (1 / f - 1 / a)) atTop (𝓝 (1 / (1 / f))) :=
    tendsto_const_nhds.div h (one_div_pos.mpr hf).ne'
  rwa [one_div_one_div] at h1

/-- Razlaga: žarki, vzporedni z osjo (strmina 0, poljubna višina y), gredo po leči vsi skozi gorišče na razdalji f; razdalja slike 1/(1/f − 1/a) gre
z rastočo oddaljenostjo a proti f.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#slika-sonca
besedilo: »Žarki z zelo oddaljenega telesa, na primer s Sonca, so skoraj vzporedni. Zato se slika Sonca naredi v gorišču. Razdalja, ki si jo izmeril pri poskusu z lupo, je kar njena goriščna razdalja.« -/
theorem slika_sonca (f : ℝ) (hf : 0 < f) : (∀ y, y + f * smer f y 0 = 0) ∧
    Tendsto (fun a : ℝ => 1 / (1 / f - 1 / a)) atTop (𝓝 f) := by
  refine ⟨fun y => ?_, dalec f hf⟩
  rw [smer]; field_simp; ring

example := slika_sonca 5 (by norm_num)

/-- Razlaga: slika zvezde pri f = 20 cm je 20 cm za lečo, v gorišču.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#vprasanje-zvezda
besedilo: »$20\,\mathrm{cm}$ za lečo, v gorišču.« -/
theorem vprasanje_zvezda : (∀ y, y + 20 * smer 20 y 0 = 0) ∧ Tendsto (fun a : ℝ => 1 / (1 / 20 - 1 / a)) atTop (𝓝 20) :=
  slika_sonca 20 (by norm_num)

/-- Žarek 1: vzporeden z osjo (strmina 0) gre po leči skozi točko (f, 0).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#zarek-1
besedilo: »žarek, vzporeden z optično osjo, gre po leči skozi gorišče na drugi strani;« -/
theorem zarek_1 (f y : ℝ) (hf : f ≠ 0) : ∀ x, y ≠ 0 → (y + x * smer f y 0 = 0 ↔ x = f) := by
  intro x hy
  have e : y + x * smer f y 0 = y * (f - x) / f := by rw [smer]; field_simp; ring
  rw [e, div_eq_zero_iff, mul_eq_zero, sub_eq_zero]
  constructor
  · rintro ((h | h) | h)
    · exact absurd h hy
    · exact h.symm
    · exact absurd h hf
  · intro h; exact Or.inl (Or.inr h.symm)

example := zarek_1 2 2 (by norm_num) 2 (by norm_num)

/-- Žarek 2: skozi središče leče (višina 0) ohrani strmino.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#zarek-2
besedilo: »žarek skozi središče leče ne spremeni smeri;« -/
theorem zarek_2 (f k : ℝ) : smer f 0 k = k := by simp [smer]

/-- Žarek 3: žarek skozi gorišče pred lečo (−f, 0), ki pade na lečo na višini y (strmina y/f), gre po leči vzporedno z osjo.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#zarek-3
besedilo: »žarek skozi gorišče na strani predmeta gre po leči vzporedno z osjo.« -/
theorem zarek_3 (f y k : ℝ) (hf : f ≠ 0) (h : y - k * f = 0) : smer f y k = 0 := by
  have : k = y / f := by rw [eq_div_iff hf]; linarith
  rw [smer, this, sub_self]

example := zarek_3 2 (-1) (-(1 / 2)) (by norm_num) (by norm_num)

/-- Vsak žarek iz vrha predmeta gre za lečo skozi isto točko (b, −Pb/a), če velja enačba leče.
pomozno -/
theorem vsi_zarki {a b f : ℝ} (P y : ℝ) (h : Slika a b f) : visina P a f y b = -(P * (b / a)) := by
  have e := b_enacba h
  obtain ⟨ha, hf, hb, _⟩ := h
  have ha' := ha.ne'
  have hf' := hf.ne'
  rw [visina, smer]; field_simp; linear_combination -y * e

/-- Kjer se sekata žarek 1 (y = P ≠ 0) in žarek 2 (y = 0), velja enačba leče.
pomozno -/
theorem iz_dveh_zarkov {P a b f : ℝ} (hP : P ≠ 0) (ha : 0 < a) (hf : 0 < f) (hb : b ≠ 0) (h : visina P a f P b = visina P a f 0 b) :
    Slika a b f := by
  apply slika_iz ha hf hb
  have ha' := ha.ne'
  have hf' := hf.ne'
  rw [visina, visina, smer, smer] at h
  field_simp at h
  apply mul_left_cancel₀ hP
  linear_combination -h

/-- Razlaga: P = 2, a = 6, f = 2 (cm): žarki 1 (y = 2), 2 (y = 0) in 3 (y = −1, skozi gorišče pred lečo) se sečejo 3 cm za lečo na višini −1: slika je
obrnjena, visoka 1 cm; žarka 1 in 2 se drugje ne sekata.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#risba-slika
besedilo: »Vsi trije žarki se sečejo $3\,\mathrm{cm}$ za lečo, kjer je obrnjena slika $S$, visoka $1\,\mathrm{cm}$.« -/
theorem risba_slika : visina 2 6 2 2 3 = -1 ∧ visina 2 6 2 0 3 = -1 ∧ visina 2 6 2 (-1) 3 = -1 ∧ smer 2 (-1) ((-1 - 2) / 6) = 0 ∧
    ∀ x, visina 2 6 2 2 x = visina 2 6 2 0 x ↔ x = 3 := by
  refine ⟨by norm_num [visina, smer], by norm_num [visina, smer], by norm_num [visina, smer], by norm_num [smer], fun x => ?_⟩
  norm_num [visina, smer]
  constructor <;> intro h <;> linarith

/-- Tabela: a > 2f natanko tedaj, ko f < b < 2f (realna slika), in slika je pomanjšana (b/a < 1).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#tabela-dalec
besedilo: »| $a > 2f$ | $f < b < 2f$ | pomanjšana |« -/
theorem tabela_dalec (a b f : ℝ) (h : Slika a b f) : (2 * f < a ↔ f < b ∧ b < 2 * f) ∧ (2 * f < a → b / a < 1) := by
  have e := b_enacba h
  obtain ⟨ha, hf, hb, _⟩ := h
  have k : 2 * f < a → f < b ∧ b < 2 * f := by
    intro h2
    have hp : 0 < a - f := by linarith
    constructor
    · by_contra! hc; nlinarith [mul_le_mul_of_nonneg_right hc hp.le, mul_pos hf hf]
    · by_contra! hc; nlinarith [mul_le_mul_of_nonneg_right hc hp.le, mul_pos hf (by linarith : 0 < a - 2 * f)]
  refine ⟨⟨k, fun ⟨h1, h2⟩ => ?_⟩, fun h2 => ?_⟩
  · have hb0 : 0 < b := by linarith
    have hp : 0 < a - f := by
      by_contra! hc; nlinarith [mul_pos ha hf, mul_nonneg hb0.le (neg_nonneg.mpr hc)]
    by_contra! hc
    nlinarith [mul_lt_mul_of_pos_right h2 hp, mul_nonneg hf.le (by linarith : 0 ≤ 2 * f - a)]
  · rw [div_lt_one ha]; linarith [(k h2).2]

example := tabela_dalec 6 3 2 (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Tabela: a = 2f natanko tedaj, ko b = 2f, in slika je enako velika (b/a = 1).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#tabela-dvojna
besedilo: »| $a = 2f$ | $b = 2f$ | enako velika |« -/
theorem tabela_dvojna (a b f : ℝ) (h : Slika a b f) : (a = 2 * f ↔ b = 2 * f) ∧ (a = 2 * f → b / a = 1) := by
  have e := b_enacba h
  obtain ⟨ha, hf, hb, _⟩ := h
  have k : a = 2 * f → b = 2 * f := by
    rintro rfl; apply mul_right_cancel₀ hf.ne'; linear_combination e
  refine ⟨⟨k, fun h2 => ?_⟩, fun h2 => ?_⟩
  · rw [h2] at e; apply mul_right_cancel₀ hf.ne'; linear_combination e
  · rw [k h2, h2, div_self (by positivity)]

example := tabela_dvojna 4 4 2 (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Tabela: f < a < 2f natanko tedaj, ko b > 2f, in slika je povečana (b/a > 1).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#tabela-blizu
besedilo: »| $f < a < 2f$ | $b > 2f$ | povečana |« -/
theorem tabela_blizu (a b f : ℝ) (h : Slika a b f) : (f < a ∧ a < 2 * f ↔ 2 * f < b) ∧ (f < a ∧ a < 2 * f → 1 < b / a) := by
  have e := b_enacba h
  obtain ⟨ha, hf, hb, _⟩ := h
  have k : f < a ∧ a < 2 * f → 2 * f < b := by
    rintro ⟨h1, h2⟩
    have hp : 0 < a - f := by linarith
    by_contra! hc; nlinarith [mul_le_mul_of_nonneg_right hc hp.le, mul_pos hf (by linarith : 0 < 2 * f - a)]
  refine ⟨⟨k, fun h2 => ?_⟩, fun h2 => ?_⟩
  · have hb0 : 0 < b := by linarith
    have hp : 0 < a - f := by
      by_contra! hc; nlinarith [mul_pos ha hf, mul_nonneg hb0.le (neg_nonneg.mpr hc)]
    refine ⟨by linarith, ?_⟩
    by_contra! hc
    nlinarith [mul_lt_mul_of_pos_right h2 hp, mul_nonneg hf.le (by linarith : 0 ≤ a - 2 * f)]
  · rw [lt_div_iff₀ ha]; linarith [k h2, h2.2]

example := tabela_blizu 3 6 2 (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Tabela: a < f natanko tedaj, ko je b < 0 (slika pred lečo), in slika je povečana (|b|/a > 1).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#tabela-lupa
besedilo: »| $a < f$ | pred lečo | povečana |« -/
theorem tabela_lupa (a b f : ℝ) (h : Slika a b f) : (a < f ↔ b < 0) ∧ (a < f → 1 < |b| / a) := by
  have e := b_enacba h
  obtain ⟨ha, hf, hb, _⟩ := h
  have haf : 0 < a * f := mul_pos ha hf
  have k : a < f → b < 0 := by
    intro h1; by_contra! hc; nlinarith [mul_nonneg hc (by linarith : 0 ≤ f - a)]
  refine ⟨⟨k, fun h2 => ?_⟩, fun h2 => ?_⟩
  · by_contra! hc; nlinarith [mul_nonneg (neg_nonneg.mpr h2.le) (sub_nonneg.mpr hc)]
  · rw [lt_div_iff₀ ha, abs_of_neg (k h2), one_mul]
    by_contra! hc
    nlinarith [mul_le_mul_of_nonneg_right hc (by linarith : 0 ≤ f - a), mul_pos ha ha]

example := tabela_lupa 1 (-2) 2 (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Za a > f je b > 0 in višina slike negativna, za a < f je b < 0 in višina slike pozitivna.
pomozno -/
theorem vrsta {P a b f : ℝ} (hP : 0 < P) (h : Slika a b f) :
    (f < a → 0 < b ∧ -(P * (b / a)) < 0) ∧ (a < f → b < 0 ∧ 0 < -(P * (b / a))) := by
  have e := b_enacba h
  have ha := h.1
  constructor
  · intro h1
    have hb0 : 0 < b := by
      by_contra! hc; nlinarith [mul_pos ha h.2.1, mul_nonneg (neg_nonneg.mpr hc) (sub_nonneg.mpr h1.le)]
    exact ⟨hb0, neg_lt_zero.mpr (mul_pos hP (div_pos hb0 ha))⟩
  · intro h1
    have hb0 := (tabela_lupa a b f h).1.mp h1
    exact ⟨hb0, neg_pos.mpr (mul_neg_of_pos_of_neg hP (div_neg_of_neg_of_pos hb0 ha))⟩

/-- Iz enačbe leče pri f = 20 in b = 4a sledi a = 25.
pomozno -/
theorem stirikratna {a b : ℝ} (h : Slika a b 20) (hb : b = 4 * a) : a = 25 := by
  have e := b_enacba h
  have ha := h.1
  rw [hb] at e
  apply mul_left_cancel₀ ha.ne'
  linarith

/-- Razlaga: v prvih treh vrsticah (a > f) je b > 0 (žarki se res sekajo za lečo) in višina slike −Pb/a negativna: obrnjena.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#realna-obrnjena
besedilo: »V prvih treh vrsticah je slika realna in obrnjena« -/
theorem realna_obrnjena (P a b f y : ℝ) (hP : 0 < P) (h : Slika a b f) (h1 : f < a) : 0 < b ∧ visina P a f y b < 0 := by
  rw [vsi_zarki P y h]; exact (vrsta hP h).1 h1

example := realna_obrnjena 2 6 3 2 0 (by norm_num) (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Premisli: ko gre a z večje strani proti f, razdalja slike af/(a − f) in povečava f/(a − f) presežeta vsako mejo; pri a = f so žarki po leči
vzporedni (strmina −P/f za vse y); pri a < f je b < 0 in slika pokončna.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#cez-gorisce
besedilo: »Tik pred goriščem je slika ogromna in zelo daleč za lečo. V gorišču žarki po leči izstopijo vzporedno, slike ni (je »v neskončnosti«). Ko gre predmet čez gorišče, se žarki za lečo razhajajo: nastane navidezna, pokončna slika na strani predmeta, kot pri lupi.« -/
theorem cez_gorisce (P f : ℝ) (hP : 0 < P) (hf : 0 < f) : Tendsto (fun a : ℝ => a * f / (a - f)) (𝓝[>] f) atTop ∧
    Tendsto (fun a : ℝ => f / (a - f)) (𝓝[>] f) atTop ∧ (∀ y, smer f y ((y - P) / f) = -P / f) ∧ (¬ ∃ b, Slika f b f) ∧
    ∀ a b, Slika a b f → a < f → b < 0 ∧ 0 < -(P * (b / a)) := by
  have h0 : Tendsto (fun a : ℝ => a - f) (𝓝[>] f) (𝓝[>] 0) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Tendsto (fun a : ℝ => a - f) (𝓝 f) (𝓝 (f - f)) := (continuous_id.sub continuous_const).tendsto f
      rw [sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with a ha
      exact sub_pos.mpr ha
  have hi : Tendsto (fun a : ℝ => (a - f)⁻¹) (𝓝[>] f) atTop := tendsto_inv_nhdsGT_zero.comp h0
  refine ⟨?_, ?_, fun y => by rw [smer]; field_simp; ring, ?_, fun a b h h1 => (vrsta hP h).2 h1⟩
  · have hc : Tendsto (fun a : ℝ => a * f) (𝓝[>] f) (𝓝 (f * f)) :=
      ((continuous_id.mul continuous_const).tendsto f).mono_left nhdsWithin_le_nhds
    simpa only [div_eq_mul_inv] using hc.pos_mul_atTop (mul_pos hf hf) hi
  · simpa only [div_eq_mul_inv] using hi.const_mul_atTop hf
  · rintro ⟨b, h⟩
    have := b_enacba h
    rw [sub_self, mul_zero] at this
    exact absurd this.symm (mul_pos hf hf).ne'

example := (cez_gorisce 1 2 (by norm_num) (by norm_num)).2.2.2.2 1 (-2)
  (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by norm_num)

/-- Razlaga: žarek skozi središče doseže na razdalji b višino −S; zato je S/P = b/a.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#povecava
besedilo: »$$\frac{S}{P} = \frac{b}{a}$$« -/
theorem povecava (P S a b f : ℝ) (hP : P ≠ 0) (h : visina P a f 0 b = -S) : S / P = b / a := by
  rw [div_eq_iff hP]
  simp only [visina, zarek_2] at h
  linear_combination h

example := povecava 2 1 6 3 2 (by norm_num) (by norm_num [visina, smer])

/-- Razlaga: enačba leče velja natanko na razdalji b ≠ 0, kjer se sekata žarek 1 (vzporedni, y = P) in žarek 2 (skozi središče, y = 0).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#enacba-lece
besedilo: »$$\frac{1}{a} + \frac{1}{b} = \frac{1}{f}$$« -/
theorem enacba_lece (P a b f : ℝ) (hP : P ≠ 0) (ha : 0 < a) (hf : 0 < f) (hb : b ≠ 0) :
    visina P a f P b = visina P a f 0 b ↔ 1 / a + 1 / b = 1 / f :=
  ⟨fun h => (iz_dveh_zarkov hP ha hf hb h).2.2.2, fun h => by rw [vsi_zarki P P ⟨ha, hf, hb, h⟩, vsi_zarki P 0 ⟨ha, hf, hb, h⟩]⟩

example := enacba_lece 2 6 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga: na risbi (a = 6, b = 3, f = 2, P = 2, S = 1) je 1/6 + 1/3 = 1/2 = 1/f in S/P = 3/6 = 1/2.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#preizkus-risbe
besedilo: »$\dfrac{1}{6} + \dfrac{1}{3} = \dfrac{1}{6} + \dfrac{2}{6} = \dfrac{3}{6} = \dfrac{1}{2}$. Velja tudi $\dfrac{S}{P} = \dfrac{3}{6} = \dfrac{1}{2}$.« -/
theorem preizkus_risbe : (1 / 6 + 1 / 3 : ℝ) = 1 / 6 + 2 / 6 ∧ (1 / 6 + 2 / 6 : ℝ) = 3 / 6 ∧ (3 / 6 : ℝ) = 1 / 2 ∧
    Slika 6 3 2 ∧ -visina 2 6 2 0 3 / 2 = 3 / 6 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num [Slika], by norm_num [visina, smer]⟩

/-- Razlaga: predmet 4 cm pred lečo z f = 2 cm: 1/b = 1/2 − 1/4 = 1/4 natanko za b = 4; a = 2f in b/a = 1, slika je enako velika.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#vprasanje-dvojna
besedilo: »$\dfrac{1}{b} = \dfrac{1}{2} - \dfrac{1}{4} = \dfrac{1}{4}$, torej $b = 4\,\mathrm{cm}$; predmet je v $2f$, slika enako velika.« -/
theorem vprasanje_dvojna (b : ℝ) : (1 / b = 1 / 2 - 1 / 4 ↔ b = 4) ∧ (1 / 2 - 1 / 4 : ℝ) = 1 / 4 ∧ (Slika 4 b 2 ↔ b = 4) ∧
    (4 : ℝ) = 2 * 2 ∧ (4 : ℝ) / 4 = 1 := by
  have e : (1 / 2 - 1 / 4 : ℝ) = 1 / 4 := by norm_num
  refine ⟨by rw [e, one_div, one_div, inv_inj], e, ⟨fun h => ?_, ?_⟩, by norm_num, by norm_num⟩
  · have := b_enacba h; linarith
  · rintro rfl; norm_num [Slika]

/-! ## Primer 1 -/

/-- Primer 1 (obrazec): robova na o/2 in (H + o)/2, višina zrcala H/2, iz enakih kotov pri vsaki razdalji d > 0.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer1-obrazec
besedilo: »Spodnji rob na $\dfrac{h_o}{2}$, zgornji rob na $\dfrac{H + h_o}{2}$; višina zrcala $\dfrac{H}{2}$.« -/
theorem primer1_obrazec (d H o sp zg : ℝ) (hd : 0 < d) (h₁ : Odboj d 0 o sp) (h₂ : Odboj d H o zg) :
    sp = o / 2 ∧ zg = (H + o) / 2 ∧ zg - sp = H / 2 := by
  have := pol_visine d H o zg sp hd h₂ h₁
  exact ⟨this.2.1, this.1, this.2.2.2⟩

example := primer1_obrazec 1 1.6 1.5 0.75 1.55 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num))

/-- Primer 1, korak 1: svetloba s stopal se pri enakih kotih odbije natanko na 1,50 : 2 = 0,75 m.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer1-spodnji
besedilo: »Svetloba s stopal se odbije v oči na polovici višine oči, ker sta vpadni in odbojni kot enaka: spodnji rob je na $1{,}50 : 2 = 0{,}75\,\mathrm{m}$.« -/
theorem primer1_spodnji (d s : ℝ) (hd : 0 < d) : (Odboj d 0 1.5 s ↔ s = 1.5 / 2) ∧ (1.5 : ℝ) / 2 = 0.75 := by
  rw [sredina hd.ne']; norm_num

example := primer1_spodnji 1 0.75 (by norm_num)

/-- Primer 1, korak 2: svetloba s temena se odbije natanko na (1,60 + 1,50) : 2 = 1,55 m.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer1-zgornji
besedilo: »Svetloba s temena se odbije na sredini med temenom in očmi: zgornji rob je na $(1{,}60 + 1{,}50) : 2 = 1{,}55\,\mathrm{m}$.« -/
theorem primer1_zgornji (d s : ℝ) (hd : 0 < d) : (Odboj d 1.6 1.5 s ↔ s = (1.6 + 1.5) / 2) ∧ ((1.6 : ℝ) + 1.5) / 2 = 1.55 := by
  rw [sredina hd.ne']; norm_num

example := primer1_zgornji 1 1.55 (by norm_num)

/-- Primer 1, korak 3: 1,55 − 0,75 = 0,80 je polovica od 1,60.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer1-visina
besedilo: »Višina zrcala: $1{,}55 - 0{,}75 = 0{,}80\,\mathrm{m}$, kar je natanko pol Anine višine.« -/
theorem primer1_visina : (1.55 : ℝ) - 0.75 = 0.8 ∧ (0.8 : ℝ) = 1.6 / 2 := by norm_num

/-- Primer 1, odgovor: pri vsaki razdalji d > 0 od stene so robova 0,75 m in 1,55 m ter višina 0,80 m (oči so na 1,60 − 0,10 = 1,50 m).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer1-odgovor
besedilo: »Odgovor: zrcalo je visoko $0{,}80\,\mathrm{m}$, spodnji rob je na $0{,}75\,\mathrm{m}$, zgornji na $1{,}55\,\mathrm{m}$. Razdalja Ane od stene ni pomembna.« -/
theorem primer1_odgovor (d sp zg : ℝ) (hd : 0 < d) (h₁ : Odboj d 0 (1.6 - 0.1) sp) (h₂ : Odboj d 1.6 (1.6 - 0.1) zg) :
    zg - sp = 0.8 ∧ sp = 0.75 ∧ zg = 1.55 := by
  rw [sredina hd.ne'] at h₁ h₂
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := primer1_odgovor 3 0.75 1.55 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num))

/-! ## Primer 2 -/

/-- Primer 2 (obrazec): iz enačbe leče je 1/b = 1/f − 1/a, vrh slike (velikost S, obrnjena) pa da S = P·b/a.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer2-obrazec
besedilo: »$\dfrac{1}{b} = \dfrac{1}{f} - \dfrac{1}{a}$ in $S = P \cdot \dfrac{b}{a}$« -/
theorem primer2_obrazec (P S a b f : ℝ) (h : Slika a b f) (hS : visina P a f 0 b = -S) : 1 / b = 1 / f - 1 / a ∧ S = P * (b / a) := by
  rw [vsi_zarki P 0 h] at hS
  exact ⟨by linarith [h.2.2.2], by linarith⟩

example := primer2_obrazec 2 1 30 15 10 (by norm_num [Slika]) (by norm_num [visina, smer])

/-- Primer 2, korak 1: 30 > 2·10 = 20, zato je b > 0, slika obrnjena (višina < 0) in pomanjšana.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer2-uvrstitev
besedilo: »Najprej uvrstimo: $a = 30\,\mathrm{cm}$ je več kot $2f = 20\,\mathrm{cm}$, zato bo slika realna, obrnjena in pomanjšana.« -/
theorem primer2_uvrstitev (b : ℝ) (h : Slika 30 b 10) : (2 : ℝ) * 10 = 20 ∧ (20 : ℝ) < 30 ∧ 0 < b ∧ visina 2 30 10 0 b < 0 ∧
    b / 30 < 1 := by
  have h1 := realna_obrnjena 2 30 b 10 0 (by norm_num) h (by norm_num)
  exact ⟨by norm_num, by norm_num, h1.1, h1.2, (tabela_dalec 30 b 10 h).2 (by norm_num)⟩

example := primer2_uvrstitev 15 (by norm_num [Slika])

/-- Primer 2, korak 2: 1/10 − 1/30 = 1/15 = 1/b.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer2-enacba
besedilo: »Iz enačbe leče: $\dfrac{1}{10} - \dfrac{1}{30} = \dfrac{1}{15}$, zato je $\dfrac{1}{b} = \dfrac{1}{15}\,\mathrm{cm}^{-1}$.« -/
theorem primer2_enacba (b : ℝ) (h : Slika 30 b 10) : (1 / 10 - 1 / 30 : ℝ) = 1 / 15 ∧ 1 / b = 1 / 15 := by
  have := h.2.2.2
  exact ⟨by norm_num, by linarith⟩

example := primer2_enacba 15 (by norm_num [Slika])

/-- Primer 2, korak 3: 1/b = 1/15 natanko za b = 15, kar je med 10 in 20.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer2-b
besedilo: »Obrnemo ulomek: $b = 15\,\mathrm{cm}$. To leži med $f$ in $2f$, kot napoveduje tabela.« -/
theorem primer2_b (b : ℝ) : (1 / b = 1 / 15 ↔ b = 15) ∧ (10 : ℝ) < 15 ∧ (15 : ℝ) < 2 * 10 := by
  refine ⟨by rw [one_div, one_div, inv_inj], by norm_num, by norm_num⟩

/-- Primer 2, korak 4: S = 2·15/30 = 1 cm.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer2-velikost
besedilo: »Velikost: $S = 2 \cdot \dfrac{15}{30}\,\mathrm{cm} = 1\,\mathrm{cm}$.« -/
theorem primer2_velikost (S : ℝ) (h : visina 2 30 10 0 15 = -S) : S = 2 * (15 / 30) ∧ (2 * (15 / 30) : ℝ) = 1 := by
  norm_num [visina, smer] at h ⊢; linarith

example := primer2_velikost 1 (by norm_num [visina, smer])

/-- Primer 2, odgovor: enačba leče velja natanko pri b = 15 cm za lečo (b > 0, realna), vsi žarki iz vrha se tam sekajo na višini −1 (obrnjena, 1 cm).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer2-odgovor
besedilo: »Odgovor: slika nastane $15\,\mathrm{cm}$ za lečo, visoka je $1\,\mathrm{cm}$, je realna in obrnjena.« -/
theorem primer2_odgovor (b : ℝ) : (Slika 30 b 10 ↔ b = 15) ∧ ∀ y, visina 2 30 10 y 15 = -1 := by
  refine ⟨⟨fun h => ?_, ?_⟩, fun y => ?_⟩
  · have := b_enacba h; linarith
  · rintro rfl; norm_num [Slika]
  · rw [visina, smer]; ring

/-! ## Primer 3 -/

/-- Primer 3 (obrazec): S/P = b/a in pri zelo velikem a gre b proti f.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer3-obrazec
besedilo: »$\dfrac{S}{P} = \dfrac{b}{a}$, pri zelo oddaljenem predmetu je $b \approx f$« -/
theorem primer3_obrazec (P S a b f : ℝ) (hP : P ≠ 0) (hf : 0 < f) (h : visina P a f 0 b = -S) :
    S / P = b / a ∧ Tendsto (fun a : ℝ => 1 / (1 / f - 1 / a)) atTop (𝓝 f) := ⟨povecava P S a b f hP h, dalec f hf⟩

example := primer3_obrazec 2 1 6 3 2 (by norm_num) (by norm_num) (by norm_num [visina, smer])

/-- Primer 3, korak 1: za a = 384 000 km = 384 000 000 m je 1/a manj kot 10⁻⁸, razdalja slike b pa se od 1,2 m razlikuje za manj kot 10⁻⁸ m.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer3-gorisce
besedilo: »Luna je neprimerno dlje kot $f$, zato je $\dfrac{1}{a}$ skoraj nič in iz enačbe leče sledi $b \approx f = 1{,}2\,\mathrm{m}$. Slika je v gorišču, kot pri Soncu in lupi.« -/
theorem primer3_gorisce (b : ℝ) (h : Slika (384000 * 1000) b 1.2) : (1 / (384000 * 1000) : ℝ) < 1 / 10 ^ 8 ∧
    |b - 1.2| < 1 / 10 ^ 8 := by
  have e := b_enacba h
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> norm_num at e ⊢ <;> linarith

example := primer3_gorisce (384000 * 1000 * 1.2 / (384000 * 1000 - 1.2)) (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Primer 3, korak 2: iz S/P = b/a (P ≠ 0) in b = f je S = P·f/a.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer3-povecava
besedilo: »Povečava: $\dfrac{S}{P} = \dfrac{b}{a}$, zato je $S = P \cdot \dfrac{f}{a}$.« -/
theorem primer3_povecava (P S a b f : ℝ) (hP : P ≠ 0) (h : S / P = b / a) (hb : b = f) : S = P * (f / a) := by
  rw [div_eq_iff hP] at h; rw [h, hb]; ring

example := primer3_povecava 2 1 6 3 3 (by norm_num) (by norm_num) rfl

/-- Primer 3, korak 3: razmerje v km je enako razmerju v m; 1,2·3470/384 000 ≈ 0,0108 m.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer3-velikost
besedilo: »Enoti km se pokrajšata: $S = 1{,}2 \cdot \dfrac{3470}{384\,000}\,\mathrm{m} \approx 0{,}0108\,\mathrm{m}$.« -/
theorem primer3_velikost : (3470 * 1000 / (384000 * 1000) : ℝ) = 3470 / 384000 ∧ |(1.2 * (3470 / 384000) : ℝ) - 0.0108| < 0.00005 := by
  norm_num [abs_lt]

/-- Primer 3, odgovor: premer je približno 10,8 mm, več kot 10 mm; pri isti Luni da večji f večjo sliko.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer3-odgovor
besedilo: »Odgovor: slika Lune ima premer približno $10{,}8\,\mathrm{mm}$, kar je nekaj več kot centimeter. Daljša goriščna razdalja bi dala večjo sliko.« -/
theorem primer3_odgovor : |(1.2 * (3470 / 384000) * 1000 : ℝ) - 10.8| < 0.05 ∧ (10 : ℝ) < 1.2 * (3470 / 384000) * 1000 ∧
    ∀ f f' : ℝ, f < f' → 3470 * (f / 384000) < 3470 * (f' / 384000) := by
  refine ⟨by norm_num [abs_lt], by norm_num, fun f f' h => by linarith⟩

example := primer3_odgovor.2.2 1.2 2 (by norm_num)

/-! ## Primer 4 -/

/-- Primer 4 (obrazec): S/P = b/a in 1/f = 1/a + 1/b za sliko, kjer se žarki iz vrha predmeta sekajo na višini −S.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer4-obrazec
besedilo: »$\dfrac{S}{P} = \dfrac{b}{a}$ in $\dfrac{1}{f} = \dfrac{1}{a} + \dfrac{1}{b}$« -/
theorem primer4_obrazec (P S a b f : ℝ) (hP : P ≠ 0) (ha : 0 < a) (hf : 0 < f) (hb : b ≠ 0)
    (h : ∀ y, visina P a f y b = -S) : S / P = b / a ∧ 1 / f = 1 / a + 1 / b :=
  ⟨povecava P S a b f hP (h 0), ((enacba_lece P a b f hP ha hf hb).mp ((h P).trans (h 0).symm)).symm⟩

example := primer4_obrazec 2 1 30 15 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (primer2_odgovor 15).2

/-- Primer 4, korak 1: b/a = 3 pri b = 1,2 (a ≠ 0) natanko za a = 1,2 : 3 = 0,4 m.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer4-a
besedilo: »Slika je $3$-krat večja, zato je tudi $3$-krat dlje od leče kot sličica: $a = 1{,}2 : 3 = 0{,}4\,\mathrm{m}$.« -/
theorem primer4_a (a : ℝ) (ha : a ≠ 0) : (1.2 / a = 3 ↔ a = 1.2 / 3) ∧ (1.2 / 3 : ℝ) = 0.4 := by
  refine ⟨?_, by norm_num⟩
  rw [div_eq_iff ha]; constructor <;> intro h <;> linarith

example := primer4_a 0.4 (by norm_num)

/-- Primer 4, rešitev: 1/0,4 + 1/1,2 = 10/3, zato f = 0,3 m = 30 cm; 40 cm je med 30 in 60 cm, slika je povečana in realna.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#primer4-resitev
besedilo: »$\dfrac{1}{0{,}4} + \dfrac{1}{1{,}2} = \dfrac{10}{3}$, zato je $\dfrac{1}{f} = \dfrac{10}{3}\,\mathrm{m}^{-1}$ in $f = 0{,}3\,\mathrm{m} = 30\,\mathrm{cm}$. Preizkus: $a = 40\,\mathrm{cm}$ leži med $f$ in $2f$, zato je slika res povečana in realna.« -/
theorem primer4_resitev (f : ℝ) : (1 / 0.4 + 1 / 1.2 : ℝ) = 10 / 3 ∧ (1 / f = 10 / 3 ↔ f = 0.3) ∧ (0.3 : ℝ) * 100 = 30 ∧
    (30 : ℝ) < 40 ∧ (40 : ℝ) < 2 * 30 ∧ ∀ b, Slika 40 b 30 → 0 < b ∧ 1 < b / 40 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num, by norm_num, fun b h => ⟨?_, ?_⟩⟩
  · rw [show (10 / 3 : ℝ) = 1 / 0.3 by norm_num, one_div, one_div, inv_inj]
  · exact (realna_obrnjena 1 40 b 30 0 (by norm_num) h (by norm_num)).1
  · exact (tabela_blizu 40 b 30 h).2 ⟨by norm_num, by norm_num⟩

example := (primer4_resitev 0.3).2.2.2.2.2 120 (by norm_num [Slika])

/-! ## Pogoste napake -/

/-- Pogoste napake: pri vsaki razdalji d > 0 je potrebna višina zrcala H/2.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#napaka-dlje
besedilo: »potrebna višina zrcala je vedno pol tvoje višine, ne glede na razdaljo.« -/
theorem napaka_dlje (H o : ℝ) : ∀ d s₁ s₂, 0 < d → Odboj d H o s₁ → Odboj d 0 o s₂ → s₁ - s₂ = H / 2 :=
  fun d s₁ s₂ hd h₁ h₂ => (pol_visine d H o s₁ s₂ hd h₁ h₂).2.2.2

example := napaka_dlje 1.6 1.5 7 1.55 0.75 (by norm_num) ((sredina (by norm_num)).mpr (by norm_num))
  ((sredina (by norm_num)).mpr (by norm_num))

/-- Pogoste napake: slika točke d > 0 pred zrcalom je na −d (za zrcalom, enako daleč), od predmeta je oddaljena 2d.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#napaka-povrsina
besedilo: »Slika je za zrcalom, enako daleč kot predmet pred njim. Razdalja od tebe do slike je zato dvakratna razdalja do zrcala.« -/
theorem napaka_povrsina (d y : ℝ) (hd : 0 < d) : (zrcalna (d, y)).1 < 0 ∧ |(zrcalna (d, y)).1| = d ∧ d - (zrcalna (d, y)).1 = 2 * d := by
  simp only [zrcalna]
  exact ⟨by linarith, by rw [abs_neg, abs_of_pos hd], by ring⟩

example := napaka_povrsina 1.5 1 (by norm_num)

/-- Pogoste napake: vzporedni žarek (strmina 0) gre po leči skozi (f, 0); žarek skozi (−f, 0) gre po leči vzporedno.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#napaka-zarka
besedilo: »Vzporedni žarek gre *po* leči skozi gorišče. Žarek, ki gre skozi gorišče *pred* lečo, pa gre po leči vzporedno.« -/
theorem napaka_zarka (f y : ℝ) (hf : f ≠ 0) : y + f * smer f y 0 = 0 ∧ ∀ k, y - k * f = 0 → smer f y k = 0 := by
  refine ⟨?_, fun k h => zarek_3 f y k hf h⟩
  rw [smer]; field_simp; ring

example := (napaka_zarka 2 (-1) (by norm_num)).2 (-(1 / 2)) (by norm_num)

/-- Pogoste napake: žarki iz iste točke predmeta (višina P) se skozi vsak del leče (vsak y) zberejo v isti točki; če ostanejo le y < 0, dobi sliko
še vedno vsaka točka predmeta.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#napaka-pol-lece
besedilo: »Vsaka točka predmeta pošlje žarke čez vso lečo in vsak del leče jih usmeri v isto točko slike.« -/
theorem napaka_pol_lece (a b f : ℝ) (h : Slika a b f) : (∀ P y y', visina P a f y b = visina P a f y' b) ∧
    ∀ P, ∀ y < 0, visina P a f y b = -(P * (b / a)) :=
  ⟨fun P y y' => by rw [vsi_zarki P y h, vsi_zarki P y' h], fun P y _ => vsi_zarki P y h⟩

example := (napaka_pol_lece 6 3 2 (by norm_num [Slika])).2 1 (-1) (by norm_num)

/-- Pogoste napake: iz 1/b = 1/15 sledi b = 15, ne 1/15; f nikoli ni a + b pri realni sliki (a, b > 0).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#napaka-obrat
besedilo: »Iz $\dfrac{1}{b} = \dfrac{1}{15}\,\mathrm{cm}^{-1}$ sledi $b = 15\,\mathrm{cm}$, ne $b = \dfrac{1}{15}\,\mathrm{cm}$. Prav tako ni $f = a + b$: enačba leče sešteva obratne vrednosti.« -/
theorem napaka_obrat (b : ℝ) : (1 / b = 1 / 15 ↔ b = 15) ∧ (15 : ℝ) ≠ 1 / 15 ∧
    ∀ a b f : ℝ, 0 < b → Slika a b f → f ≠ a + b := by
  refine ⟨(primer2_b b).1, by norm_num, fun a b f hb h e => ?_⟩
  have h1 := b_enacba h
  rw [e] at h1
  nlinarith [mul_pos h.1 h.1, mul_pos hb hb, mul_pos h.1 hb]

example := (napaka_obrat 15).2.2 6 3 2 (by norm_num) (by norm_num [Slika])

/-! ## Povzetek -/

/-- Povzetek, zrcalo: enaka kota (odbojišče na sredini), slika enako velika, pokončna in enako daleč za zrcalom, podaljški odbitih žarkov gredo skoznjo.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#povzetek-zrcalo
besedilo: »Ravno zrcalo: odbojni kot je enak vpadnemu; slika je navidezna, pokončna, enako velika in enako daleč za zrcalom.« -/
theorem povzetek_zrcalo (d y o s : ℝ) (hd : 0 < d) (p q : ℝ × ℝ) : (Odboj d y o s ↔ s = (y + o) / 2) ∧
    ((zrcalna p).1 - (zrcalna q).1) ^ 2 + ((zrcalna p).2 - (zrcalna q).2) ^ 2 = (p.1 - q.1) ^ 2 + (p.2 - q.2) ^ 2 ∧
    (zrcalna p).2 = p.2 ∧ |(zrcalna p).1| = |p.1| ∧ ∃ t < 0, (t * d, s + t * (s - y)) = zrcalna (d, y) :=
  ⟨sredina hd.ne', (slika_v_zrcalu p q).1, rfl, abs_neg _, (odbiti_zarki d y hd).1 s⟩

example := povzetek_zrcalo 1 1.6 1.5 1.55 (by norm_num) (1, 0) (1, 1.6)

/-- Povzetek: za celo postavo (0 do H) je potrebno zrcalo od o/2 do (H + o)/2, visoko H/2, pri vsaki razdalji.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#povzetek-postava
besedilo: »Za celo postavo potrebuješ zrcalo, visoko pol tvoje višine, ne glede na razdaljo.« -/
theorem povzetek_postava (H o : ℝ) : ∀ d > 0, ∀ s₁ s₂, (Odboj d H o s₁ ∧ Odboj d 0 o s₂) → s₁ - s₂ = H / 2 :=
  fun d hd s₁ s₂ h => napaka_dlje H o d s₁ s₂ hd h.1 h.2

example := povzetek_postava 1.6 1.5 2 (by norm_num) 1.55 0.75
  ⟨(sredina (by norm_num)).mpr (by norm_num), (sredina (by norm_num)).mpr (by norm_num)⟩

/-- Povzetek: vzporedni žarki se zberejo na razdalji f; za a → ∞ gre razdalja slike proti f.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#povzetek-gorisce
besedilo: »Zbiralna leča zbere vzporedne žarke v gorišču $F$ na razdalji $f$; slika zelo oddaljenega telesa nastane v gorišču.« -/
theorem povzetek_gorisce (f : ℝ) (hf : 0 < f) : (∀ y, y + f * smer f y 0 = 0) ∧
    Tendsto (fun a : ℝ => 1 / (1 / f - 1 / a)) atTop (𝓝 f) := slika_sonca f hf

example := povzetek_gorisce 5 (by norm_num)

/-- Povzetek, značilni žarki: vzporedni skozi gorišče, skozi središče naravnost, skozi gorišče pred lečo vzporedno.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#povzetek-zarki
besedilo: »Značilni žarki: vzporedni gre po leči skozi gorišče, žarek skozi središče gre naravnost, žarek skozi gorišče gre po leči vzporedno.« -/
theorem povzetek_zarki (f y : ℝ) (hf : f ≠ 0) : y + f * smer f y 0 = 0 ∧ (∀ k, smer f 0 k = k) ∧ ∀ k, y - k * f = 0 → smer f y k = 0 :=
  ⟨(napaka_zarka f y hf).1, zarek_2 f, (napaka_zarka f y hf).2⟩

example := (povzetek_zarki 2 (-1) (by norm_num)).2.2 (-(1 / 2)) (by norm_num)

/-- Povzetek: enačba leče in povečava (razmerje velikosti |S|/P) iz sečišča žarkov; za a > f je b > 0 in slika obrnjena, za a < f je b < 0 in slika pokončna.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#povzetek-leca
besedilo: »Enačba leče $\dfrac{1}{a} + \dfrac{1}{b} = \dfrac{1}{f}$ in povečava $\dfrac{S}{P} = \dfrac{|b|}{a}$. Za $a > f$ je slika realna in obrnjena, za $a < f$ navidezna in pokončna ($b < 0$).« -/
theorem povzetek_leca (P S a b f : ℝ) (hP : 0 < P) (ha : 0 < a) (hf : 0 < f) (hb : b ≠ 0) (h : ∀ y, visina P a f y b = -S) :
    1 / a + 1 / b = 1 / f ∧ |S| / P = |b| / a ∧ S / P = b / a ∧ (f < a → 0 < b ∧ -S < 0) ∧ (a < f → b < 0 ∧ 0 < -S) := by
  have h1 := primer4_obrazec P S a b f hP.ne' ha hf hb h
  have hs : Slika a b f := ⟨ha, hf, hb, h1.2.symm⟩
  have hv := vrsta hP hs
  rw [← vsi_zarki P 0 hs, h 0] at hv
  refine ⟨h1.2.symm, ?_, h1.1, hv⟩
  rw [show |S| / P = |S / P| by rw [abs_div, abs_of_pos hP], h1.1, abs_div, abs_of_pos ha]

example := povzetek_leca 2 1 30 15 10 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (primer2_odgovor 15).2

/-! ## Drugače -/

/-- Na sliki: slika Ane 1 m pred zrcalom je 1 m za njim; črta od oči (1; 1,50) do slike temena prečka steno x = 0 na 1,55 m, do slike stopal na 0,75 m.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#na-sliki
besedilo: »Ana (visoka $1{,}60\,\mathrm{m}$, oči na $1{,}50\,\mathrm{m}$) stoji $1\,\mathrm{m}$ pred zrcalom, njena slika $1\,\mathrm{m}$ za njim. Žarka v oči narišeš kot ravni črti od oči do slike temena in do slike stopal; kjer prečkata steno, sta robova zrcala:« -/
theorem na_sliki (t t' : ℝ) (h : 1 + t * ((zrcalna (1, 1.6)).1 - 1) = 0) (h' : 1 + t' * ((zrcalna (1, 0)).1 - 1) = 0) :
    zrcalna (1, 1.6) = (-1, 1.6) ∧ zrcalna (1, 0) = (-1, 0) ∧ 1.5 + t * ((zrcalna (1, 1.6)).2 - 1.5) = 1.55 ∧
    1.5 + t' * ((zrcalna (1, 0)).2 - 1.5) = 0.75 := by
  simp only [zrcalna] at h h'
  refine ⟨by simp [zrcalna], by simp [zrcalna], ?_, ?_⟩ <;> simp only [zrcalna] <;> linarith

example := na_sliki (1 / 2) (1 / 2) (by norm_num [zrcalna]) (by norm_num [zrcalna])

/-- Na sliki: pri vsaki razdalji d > 0 črta od oči (d; o) do slike točke (−d; y) prečka steno na isti višini (y + o)/2.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#na-sliki-dlje
besedilo: »Če Ano premakneš dlje, se premakne tudi slika in obe črti še vedno prečkata steno na istih višinah.« -/
theorem na_sliki_dlje (d y o t : ℝ) (hd : 0 < d) (h : d + t * ((zrcalna (d, y)).1 - d) = 0) :
    (zrcalna (d, y)).1 = -d ∧ o + t * ((zrcalna (d, y)).2 - o) = (y + o) / 2 := by
  simp only [zrcalna] at h
  have e : d * (1 - 2 * t) = 0 := by linear_combination h
  have ht : 1 - 2 * t = 0 := (mul_eq_zero.mp e).resolve_left hd.ne'
  have : t = 1 / 2 := by linarith
  exact ⟨by simp [zrcalna], by simp only [zrcalna]; rw [this]; ring⟩

example := na_sliki_dlje 3 1.6 1.5 (1 / 2) (by norm_num) (by norm_num [zrcalna])

/-- Bolj natančno: razmerji S/P = b/a in S/P = (b − f)/f (a, b, f ≠ 0) dasta bf = ab − af, deljeno z abf pa 1/a = 1/f − 1/b.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#izpeljava-lece
besedilo: »Žarek skozi središče da $\dfrac{S}{P} = \dfrac{b}{a}$. Žarek 1 po leči skozi gorišče tvori trikotnik z višino $P$ ob leči in trikotnik z višino $S$ ob sliki. Prvi ima osnovnico $f$, drugi $b - f$, zato je $\dfrac{S}{P} = \dfrac{b - f}{f}$. Ko izenačiš obe razmerji, dobiš $b f = a b - a f$. Če vse deliš z $a b f$, ostane $\dfrac{1}{a} = \dfrac{1}{f} - \dfrac{1}{b}$, kar je enačba leče.« -/
theorem izpeljava_lece (P S a b f : ℝ) (hP : P ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) (hf : f ≠ 0) (h₁ : visina P a f 0 b = -S)
    (h₂ : visina P a f P b = -S) :
    S / P = b / a ∧ S / P = (b - f) / f ∧ b * f = a * b - a * f ∧ 1 / a = 1 / f - 1 / b := by
  have e₁ := povecava P S a b f hP h₁
  have e₂ : S / P = (b - f) / f := by
    rw [div_eq_div_iff hP hf]
    rw [visina, smer, sub_self, zero_div] at h₂
    field_simp at h₂
    linear_combination h₂
  have e₃ : b * f = a * b - a * f := by
    have := e₁.symm.trans e₂
    rw [div_eq_div_iff ha hf] at this
    linear_combination this
  refine ⟨e₁, e₂, e₃, ?_⟩
  field_simp
  linear_combination e₃

example := izpeljava_lece 2 1 6 3 2 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [visina, smer])
  (by norm_num [visina, smer])

/-- Bolj natančno: smeri merimo s koti: pravokotnica n, vpadni žarek v, odbiti o; enaka kota: o − n = n − v. Pri zasuku pravokotnice za φ (isti v) se
vpadni in odbojni kot spremenita za φ, odbiti žarek pa za 2φ.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#zasuk
besedilo: »Če zrcalo zasukaš za kot $\varphi$, se pravokotnica zasuka za $\varphi$. Vpadni kot se spremeni za $\varphi$ in odbojni tudi, zato se odbiti žarek zasuka za $2\varphi$. Na tem temeljijo merilniki majhnih zasukov, kjer svetlobni »kazalec« na oddaljeni steni naredi dolgo pot.« -/
theorem zasuk (n v o o' φ : ℝ) (h : o - n = n - v) (h' : o' - (n + φ) = (n + φ) - v) :
    ((n + φ) - v) - (n - v) = φ ∧ (o' - (n + φ)) - (o - n) = φ ∧ o' - o = 2 * φ := by
  refine ⟨by ring, ?_, ?_⟩ <;> linarith

example := zasuk 0 (-30) 30 40 5 (by norm_num) (by norm_num)

/-! ## Preveri se -/

/-- Kviz 1, napačno: vzporedni žarek A (y = 2, f = 2) gre po leči skozi gorišče (2, 0).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz1-a
besedilo: »Žarek A je vzporeden z osjo, zato gre po leči skozi gorišče. Tako je narisan.« -/
theorem kviz1_a : smer 2 2 0 = -1 ∧ 2 + 2 * smer 2 2 0 = 0 := by norm_num [smer]

/-- Kviz 1, napačno: žarek B skozi središče ohrani strmino, zato gre od (−6, 2) naravnost skozi (3, −1).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz1-b
besedilo: »Žarek skozi središče leče ne spremeni smeri. Tako je narisan.« -/
theorem kviz1_b : smer 2 0 ((0 - 2) / 6) = (0 - 2) / 6 ∧ visina 2 6 2 0 3 = -1 := ⟨zarek_2 2 _, by norm_num [visina, smer]⟩

/-- Kviz 1, napačno: žarek C iz (−6, 2) skozi gorišče (−2, 0) pade na lečo na −1 in gre naprej s strmino 0, zato ne gre skozi drugo gorišče (2, 0).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz1-c
besedilo: »Žarek C gre skozi gorišče pred lečo. Tak žarek gre po leči vzporedno z osjo, ne skozi drugo gorišče.« -/
theorem kviz1_c (y : ℝ) (h : y - (y - 2) / 6 * 2 = 0) : y = -1 ∧ smer 2 y ((y - 2) / 6) = 0 ∧ visina 2 6 2 y 2 ≠ 0 := by
  have : y = -1 := by linarith
  subst this
  norm_num [visina, smer]

example := kviz1_c (-1) (by norm_num)

/-- Kviz 1: žarek C ima po leči na vsaki razdalji x isto višino −1 (vodoravno naprej).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz1
besedilo: »Žarek skozi gorišče pred lečo izstopi vzporedno z osjo. Žarek C bi moral iti od leče vodoravno naprej.« -/
theorem kviz1 (x : ℝ) : smer 2 (-1) ((-1 - 2) / 6) = 0 ∧ visina 2 6 2 (-1) x = -1 := by
  have e : smer 2 (-1) ((-1 - 2) / 6) = 0 := by norm_num [smer]
  exact ⟨e, by rw [visina, e]; ring⟩

/-- Kviz 2, napačno: 5 cm·1,4/150 ≈ 0,047 cm = 0,47 mm.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz2-cm
besedilo: »To je rezultat v centimetrih. $0{,}047\,\mathrm{cm} = 0{,}47\,\mathrm{mm}$.« -/
theorem kviz2_cm : |(5 * (1.4 / 150) : ℝ) - 0.047| < 0.0005 ∧ (0.047 : ℝ) * 10 = 0.47 := by norm_num [abs_lt]

/-- Kviz 2, napačno: obrnjeno razmerje 50·150/1,4 ≈ 5357 je veliko več od goriščne razdalje 50 mm; prava slika je od nje več kot 100-krat manjša.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz2-obrnjeno
besedilo: »Razmerje si obrnil: slika je veliko manjša od goriščne razdalje, ne večja.« -/
theorem kviz2_obrnjeno : |(50 * (150 / 1.4) : ℝ) - 5357| < 0.5 ∧ (50 : ℝ) < 50 * (150 / 1.4) ∧ (50 * (1.4 / 150) : ℝ) * 100 < 50 := by
  norm_num [abs_lt]

/-- Kviz 2: za a = 150 milijonov km (v mm) je b zelo blizu 50 mm, S = 50·1,4/150 ≈ 0,47 mm.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz2
besedilo: »Slika je v gorišču, $b \approx 50\,\mathrm{mm}$. $S = 50\,\mathrm{mm} \cdot \dfrac{1{,}4}{150} \approx 0{,}47\,\mathrm{mm}$.« -/
theorem kviz2 (b : ℝ) (h : Slika (150 * 10 ^ 12) b 50) : |b - 50| < 1 / 10 ^ 10 ∧ |(50 * (1.4 / 150) : ℝ) - 0.47| < 0.005 := by
  have e := b_enacba h
  refine ⟨?_, by norm_num [abs_lt]⟩
  rw [abs_lt]; constructor <;> norm_num at e ⊢ <;> linarith

example := kviz2 (150 * 10 ^ 12 * 50 / (150 * 10 ^ 12 - 50)) (slika_iz (by norm_num) (by norm_num) (by norm_num) (by norm_num))

/-- Kviz 3, napačno: vsak del leče (vsaka višina y) pošlje žarek v sliko vsake točke predmeta (vsak P).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz3-deli
besedilo: »Vsak del leče prispeva k vsem točkam slike. Ni dela leče, ki bi delal samo en del slike.« -/
theorem kviz3_deli (a b f : ℝ) (h : Slika a b f) : ∀ y P, visina P a f y b = -(P * (b / a)) := fun y P => vsi_zarki P y h

example := kviz3_deli 6 3 2 (by norm_num [Slika])

/-- Kviz 3, napačno: slika je obrnjena (P > 0, a > f), a vsaka točka dobi žarke tudi skozi spodnjo polovico leče (y < 0).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz3-spodnja
besedilo: »Tudi ob obrnjeni sliki noben del ne izgine: vsaka točka slike še dobi žarke skozi spodnjo polovico leče.« -/
theorem kviz3_spodnja (a b f : ℝ) (h : Slika a b f) (h1 : f < a) : ∀ P > 0, ∃ y < 0, visina P a f y b = -(P * (b / a)) ∧
    -(P * (b / a)) < 0 := fun P hP => ⟨-1, by norm_num, vsi_zarki P (-1) h, ((vrsta hP h).1 h1).2⟩

example := kviz3_spodnja 6 3 2 (by norm_num [Slika]) (by norm_num) 1 (by norm_num)

/-- Kviz 3, napačno: a in f enolično določata b; žarki skozi preostale y se sekajo v isti točki.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz3-mesto
besedilo: »Mesto slike določata $a$ in $f$, ki se ne spremenita. Žarki, ki gredo še skozi lečo, se zberejo v istih točkah.« -/
theorem kviz3_mesto (a b b' f : ℝ) (h : Slika a b f) (h' : Slika a b' f) : b = b' ∧
    ∀ P y y', visina P a f y b = visina P a f y' b := by
  refine ⟨?_, (napaka_pol_lece a b f h).1⟩
  have := h.2.2.2.trans h'.2.2.2.symm
  rwa [add_right_inj, one_div, one_div, inv_inj] at this

example := kviz3_mesto 6 3 3 2 (by norm_num [Slika]) (by norm_num [Slika])

/-- Kviz 3: žarki iz točke predmeta skozi vso lečo se zberejo v isti točki slike.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz3
besedilo: »Iz vsake točke predmeta gredo žarki čez vso lečo in se zberejo v isti točki slike.« -/
theorem kviz3 (P a b f : ℝ) (h : Slika a b f) : ∃ S, ∀ y, visina P a f y b = S := ⟨_, fun y => vsi_zarki P y h⟩

example := kviz3 2 6 3 2 (by norm_num [Slika])

/-- Kviz 4, napačno: 100 cm je razdalja slike b = 4a, predmet je na 25 cm.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz4-slika
besedilo: »To je razdalja slike $b = 4a$.« -/
theorem kviz4_slika (a b : ℝ) (h : Slika a b 20) (hb : b = 4 * a) : b = 100 ∧ a ≠ 100 := by
  have := stirikratna h hb
  rw [hb, this]; norm_num

example := kviz4_slika 25 100 (by norm_num [Slika]) (by norm_num)

/-- Kviz 4, napačno: 20/4 = 5 ni razdalja predmeta.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz4-deljenje
besedilo: »Goriščne razdalje ne deliš s povečavo. Uporabi $b = 4a$ v enačbi leče.« -/
theorem kviz4_deljenje (a b : ℝ) (h : Slika a b 20) (hb : b = 4 * a) : (20 : ℝ) / 4 = 5 ∧ a ≠ 5 := by
  rw [stirikratna h hb]; norm_num

example := kviz4_deljenje 25 100 (by norm_num [Slika]) (by norm_num)

/-- Kviz 4: iz enačbe leče pri b = 4a sledi 1/a + 1/(4a) = 5/(4a) = 1/20 in a = 25; slika je 100 cm za lečo.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz4
besedilo: »$b = 4a$, zato $\dfrac{1}{a} + \dfrac{1}{4a} = \dfrac{5}{4a} = \dfrac{1}{20}$ in $a = 25\,\mathrm{cm}$ (slika je $100\,\mathrm{cm}$ za lečo).« -/
theorem kviz4 (a b : ℝ) (h : Slika a b 20) (hb : b = 4 * a) :
    1 / a + 1 / (4 * a) = 5 / (4 * a) ∧ 5 / (4 * a) = 1 / 20 ∧ a = 25 ∧ b = 100 := by
  have ha := stirikratna h hb
  subst hb ha; norm_num

example := kviz4 25 100 (by norm_num [Slika]) (by norm_num)

/-- Kviz 5, napačno: smer (u, v) se na navpičnem zrcalu odbije v (−u, v); pravokotna na vpadno je natanko pri |u| = |v| (kot 45°).
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz5-en-odboj
besedilo: »Pravokotno bi šel le po odboju od enega zrcala pod kotom $45^\circ$.« -/
theorem kviz5_en_odboj (u v : ℝ) : u * (zrcalna (u, v)).1 + v * (zrcalna (u, v)).2 = 0 ↔ |u| = |v| := by
  simp only [zrcalna]
  rw [← sq_eq_sq_iff_abs_eq_abs]
  constructor <;> intro h <;> linarith

/-- Kviz 5, napačno: smer po obeh odbojih je za vsako vpadno smer nasprotna, torej ni odvisna od vpadnega kota.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz5-kot
besedilo: »smer vrnjenega žarka od vpadnega kota ni odvisna.« -/
theorem kviz5_kot (p : ℝ × ℝ) : ((zrcalna p).1, -(zrcalna p).2) = -p := by
  ext <;> simp [zrcalna]

/-- Kviz 5: prvo zrcalo obrne vodoravno smer, drugo navpično; po obeh je smer (−u, −v), vzporedna z vpadno in nasprotna, v obeh vrstnih redih.
trditev: FIZ-TEK-OS/zrcala-in-lece-v-nalogah#kviz5
besedilo: »Vsako zrcalo obrne eno smer gibanja žarka: prvo levo-desno, drugo gor-dol. Ko sta obrnjeni obe, gre žarek točno nazaj« -/
theorem kviz5 (u v : ℝ) : zrcalna (u, v) = (-u, v) ∧ ((zrcalna (u, v)).1, -(zrcalna (u, v)).2) = (-1 : ℝ) • (u, v) ∧
    zrcalna (u, -v) = (-1 : ℝ) • (u, v) := by
  refine ⟨rfl, ?_, ?_⟩ <;> ext <;> simp [zrcalna]

end Evklid.Lekcije.FIZ_TEK_OS.ZrcalaInLeceVNalogah
