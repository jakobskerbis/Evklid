/-
vir: content/lessons/UNI-ULFKKT-ANORG/kristalne-strukture.md
sha256: 759c8b5911f4f9c09daeed657b183c020ba9b5751c1edb181eed96a39da6bc46
Model: mrežne točke kubične celice z robom a so trojice celih števil v enotah a/2 (`Tocka`); razdalja točke od izhodišča je a/2·√N, N = x² + y² + z².
Preprosta kubična mreža `Sc`: vse koordinate sode; `Bcc`: vse sode ali vse lihe; `Fcc`: soda vsota; `Okt`: liha vsota (oktaedrske luknje fcc,
Na⁺ v NaCl); `Tel`: vse lihe (Cs⁺ v CsCl). Delež točke v celici je 1/(število celic, ki jo vsebujejo), Z je vsota deležev mrežnih točk celice,
koordinacijsko število je število najbližjih neničelnih mrežnih točk, stik krogel pomeni, da je najmanjša razdalja med središči enaka vsoti polmerov
(`Razmik`); zveze med a in r so iz tega izpeljane. Gostota snovi je masa celice Z·M/N_A na prostornino a³ (`ro`, a v cm), N_A = 6,022·10²³. Ioni so toge
krogle; koordinacija je mogoča, če se anioni v ogliščih oktaedra, kocke ali tetraedra ob dotiku s kationom ne prekrivajo (`Sega`). Dolžine so v pm,
če ni zapisano drugače; enote so izpuščene. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta, »=« pri zaokroženih vrednostih le kot ≈.
Ni v Leanu: da je π/(3√2) največja možna gostota (Kepler, Hales) in 64 % pri stresanju; meteorit, rentgenski poskus in merjeni podatki; definicije
baze in osnovne celice, splošne (nekubične) mreže; da so središča osmih manjših kock vse tetraedrske luknje celice fcc
(dokazano je, da vsako obdajajo štirje atomi); Millerjevi indeksi kot postopek (dokazana je razdalja med sosednjima ravninama hx + ky + lz = m·a);
da pravilo razmerja polmerov res napove strukturo; izbirna pravila za fcc in intenziteta uklona; hcp razen razmerja c/a; topnost ogljika, jeklo,
baterije, fazna analiza; risba; besedila nalog (podatki so v predpostavkah izrekov) in vprašanja.
-/
module

public import Mathlib

@[expose] public section

set_option linter.unusedSimpArgs false
set_option maxRecDepth 4000

namespace Evklid.Lekcije.UNI_ULFKKT_ANORG.KristalneStrukture

open Real

/-- Točka v enotah a/2. -/
abbrev Tocka := ℤ × ℤ × ℤ
/-- Kvadrat razdalje od izhodišča v enotah (a/2)². -/
def N (v : Tocka) : ℤ := v.1 ^ 2 + v.2.1 ^ 2 + v.2.2 ^ 2

/-- Preprosta kubična mreža. -/
abbrev Sc (v : Tocka) : Prop := Even v.1 ∧ Even v.2.1 ∧ Even v.2.2
/-- Središča kock. -/
abbrev Tel (v : Tocka) : Prop := Odd v.1 ∧ Odd v.2.1 ∧ Odd v.2.2
/-- Telesno centrirana mreža: oglišča in središča kock. -/
abbrev Bcc (v : Tocka) : Prop := Sc v ∨ Tel v
/-- Ploskovno centrirana mreža: oglišča in središča ploskev. -/
abbrev Fcc (v : Tocka) : Prop := Even (v.1 + v.2.1 + v.2.2)
/-- Sredine robov in središča kock (oktaedrske luknje fcc). -/
abbrev Okt (v : Tocka) : Prop := Odd (v.1 + v.2.1 + v.2.2)

/-- Točke zaprte osnovne celice. -/
abbrev Cel := Fin 3 × Fin 3 × Fin 3
/-- Točka celice kot mrežna točka. -/
def tc (p : Cel) : Tocka := ((p.1 : ℕ), (p.2.1 : ℕ), (p.2.2 : ℕ))
/-- Število osnovnih celic (premaknjenih za −1, 0, 1 v vsaki smeri), ki vsebujejo točko p. -/
def celic (p : Cel) : ℕ := (Finset.univ.filter fun s : Cel => (2 * (s.1 : ℕ) ≤ p.1 + 2 ∧ (p.1 : ℕ) ≤ 2 * s.1) ∧
  (2 * (s.2.1 : ℕ) ≤ p.2.1 + 2 ∧ (p.2.1 : ℕ) ≤ 2 * s.2.1) ∧ (2 * (s.2.2 : ℕ) ≤ p.2.2 + 2 ∧ (p.2.2 : ℕ) ≤ 2 * s.2.2)).card
/-- Koliko koordinat točke je na sredini roba: 0 oglišče, 1 sredina roba, 2 sredina ploskve, 3 središče. -/
def sredin (p : Cel) : ℕ := (if p.1 = 1 then 1 else 0) + (if p.2.1 = 1 then 1 else 0) + (if p.2.2 = 1 then 1 else 0)
/-- Število delcev, ki v celoti pripadajo celici. -/
def Z (L : Tocka → Prop) [DecidablePred L] : ℚ := ∑ p : Cel with L (tc p), 1 / (celic p : ℚ)
/-- Število mrežnih točk celice vrste k (glej `sredin`). -/
def stevilo (L : Tocka → Prop) [DecidablePred L] (k : ℕ) : ℕ := (Finset.univ.filter fun p : Cel => L (tc p) ∧ sredin p = k).card

/-- Najmanjša razdalja od izhodišča do neničelne točke iz L pri robu a je D. -/
def Razmik (L : Tocka → Prop) (a D : ℝ) : Prop := IsLeast {d : ℝ | ∃ v, L v ∧ v ≠ 0 ∧ d = a / 2 * √(N v : ℝ)} D
/-- Število najbližjih točk iz L (koordinacijsko število izhodišča). -/
noncomputable def KS (L : Tocka → Prop) : ℕ := {v | L v ∧ v ≠ 0 ∧ ∀ w, L w → w ≠ 0 → N v ≤ N w}.ncard

/-- Gostota zloga: Z krogel s polmerom r v kocki z robom a. -/
noncomputable def zlog (Z r a : ℝ) : ℝ := Z * (4 / 3 * π * r ^ 3) / a ^ 3
/-- Avogadrova konstanta iz lekcije. -/
noncomputable def NA : ℝ := 6.022 * 10 ^ 23
/-- Gostota snovi: masa celice na prostornino celice; a v cm. -/
noncomputable def ro (Z M a : ℝ) : ℝ := Z * (M / NA) / a ^ 3

/-- Smeri do anionov: oglišča oktaedra. -/
def okta : Finset Tocka := {(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)}
/-- Oglišča kocke. -/
def kocka : Finset Tocka := {(1, 1, 1), (1, 1, -1), (1, -1, 1), (1, -1, -1), (-1, 1, 1), (-1, 1, -1), (-1, -1, 1), (-1, -1, -1)}
/-- Oglišča tetraedra. -/
def tetra : Finset Tocka := {(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)}
/-- Anioni (polmer s) v smereh S (dolžine √n) se dotikajo kationa (polmer q) v središču in se med seboj ne prekrivajo. -/
def Sega (S : Finset Tocka) (n q s : ℝ) : Prop := ∀ v ∈ S, ∀ w ∈ S, v ≠ w → 2 * s ≤ (q + s) / √n * √(N (v - w) : ℝ)
/-- Meja: najmanjša razdalja med središči anionov je natanko 2s (sosednji anioni se dotikajo). -/
def Meja (S : Finset Tocka) (n q s : ℝ) : Prop :=
  IsLeast {d : ℝ | ∃ v ∈ S, ∃ w ∈ S, v ≠ w ∧ d = (q + s) / √n * √(N (v - w) : ℝ)} (2 * s)

/-! ## Pomožno -/

/-- pomozno -/
theorem s2 : 1.41421 < √2 ∧ √2 < 1.41422 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem s3 : 1.73205 < √3 ∧ √3 < 1.73206 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩
/-- pomozno -/
theorem s32 : 1.22474 < √(3 / 2) ∧ √(3 / 2) < 1.22475 :=
  ⟨Real.lt_sqrt_of_sq_lt (by norm_num), (Real.sqrt_lt' (by norm_num)).2 (by norm_num)⟩

/-- pomozno -/
theorem razmik_iff {L : Tocka → Prop} {m : ℤ} (h : ∀ v, L v → v ≠ 0 → m ≤ N v) (e : ∃ v, L v ∧ v ≠ 0 ∧ N v = m) {a D : ℝ} (ha : 0 < a) :
    Razmik L a D ↔ D = a / 2 * √(m : ℝ) := by
  have g : IsLeast {d : ℝ | ∃ v, L v ∧ v ≠ 0 ∧ d = a / 2 * √(N v : ℝ)} (a / 2 * √(m : ℝ)) := by
    obtain ⟨v, h1, h2, h3⟩ := e
    refine ⟨⟨v, h1, h2, by rw [h3]⟩, ?_⟩
    rintro _ ⟨w, h4, h5, rfl⟩
    exact mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (Int.cast_le.2 (h w h4 h5))) (by positivity)
  exact ⟨fun k => k.unique g, fun k => k ▸ g⟩

/-- pomozno -/
def skatla : Finset Tocka := Finset.Icc (-2) 2 ×ˢ Finset.Icc (-2) 2 ×ˢ Finset.Icc (-2) 2

/-- pomozno -/
theorem ks_je {L : Tocka → Prop} [DecidablePred L] {m : ℤ} (h : ∀ v, L v → v ≠ 0 → m ≤ N v) (e : ∃ v, L v ∧ v ≠ 0 ∧ N v = m) (hm : m ≤ 4) :
    KS L = (skatla.filter fun v => L v ∧ v ≠ 0 ∧ N v = m).card := by
  rw [KS, ← Set.ncard_coe_finset]
  congr 1; ext v
  obtain ⟨u, h1, h2, h3⟩ := e
  have b : ∀ x : ℤ, x ^ 2 ≤ 4 → -2 ≤ x ∧ x ≤ 2 := fun x hx => ⟨by nlinarith, by nlinarith⟩
  simp only [Set.mem_ofPred_eq, Finset.coe_filter, skatla, Finset.mem_product, Finset.mem_Icc]
  constructor
  · rintro ⟨k1, k2, k3⟩
    have k : N v = m := le_antisymm (h3 ▸ k3 u h1 h2) (h v k1 k2)
    have k' := k; unfold N at k'
    exact ⟨⟨b _ (by nlinarith [sq_nonneg v.2.1, sq_nonneg v.2.2]), b _ (by nlinarith [sq_nonneg v.1, sq_nonneg v.2.2]),
      b _ (by nlinarith [sq_nonneg v.2.1, sq_nonneg v.1])⟩, k1, k2, k⟩
  · rintro ⟨-, k1, k2, k3⟩
    exact ⟨k1, k2, fun w h4 h5 => k3 ▸ h w h4 h5⟩

/-- pomozno -/
theorem nn (v : Tocka) (h : v ≠ 0) : 0 < N v := by
  obtain ⟨x, y, z⟩ := v
  unfold N
  by_contra k
  have h1 := sq_nonneg x; have h2 := sq_nonneg y; have h3 := sq_nonneg z
  simp only [not_lt] at k
  have a : x = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linarith)
  have b : y = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linarith)
  have c : z = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 (by linarith)
  exact h (by rw [a, b, c]; rfl)

/-- pomozno -/
theorem m_sc (v : Tocka) (h : Sc v) (h0 : v ≠ 0) : 4 ≤ N v := by
  have p := nn v h0
  obtain ⟨x, y, z⟩ := v
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, ⟨c, hc⟩⟩ := h
  simp only at ha hb hc
  unfold N at p ⊢
  simp only at p ⊢
  subst ha hb hc
  ring_nf at p ⊢; omega

/-- pomozno -/
theorem m_tel (v : Tocka) (h : Tel v) : 3 ≤ N v := by
  obtain ⟨x, y, z⟩ := v
  have k : ∀ t : ℤ, Odd t → 1 ≤ t ^ 2 := fun t ht => by
    have : t ≠ 0 := by rintro rfl; exact absurd ht (by decide)
    have := sq_pos_of_ne_zero this; omega
  have := k _ h.1; have := k _ h.2.1; have := k _ h.2.2
  unfold N; linarith

/-- pomozno -/
theorem m_bcc (v : Tocka) (h : Bcc v) (h0 : v ≠ 0) : 3 ≤ N v := by
  rcases h with h | h
  · linarith [m_sc v h h0]
  · exact m_tel v h

/-- pomozno -/
theorem N_par (v : Tocka) : Even (N v) ↔ Even (v.1 + v.2.1 + v.2.2) := by
  unfold N; simp [Int.even_add, Int.even_pow]

/-- pomozno -/
theorem m_fcc (v : Tocka) (h : Fcc v) (h0 : v ≠ 0) : 2 ≤ N v := by
  obtain ⟨k, hk⟩ := (N_par v).2 h
  have := nn v h0; omega

/-- pomozno -/
theorem m_okt (v : Tocka) (_ : Okt v) (h0 : v ≠ 0) : 1 ≤ N v := nn v h0

/-- Najkrajše razdalje v posameznih mrežah.
pomozno -/
theorem r_sc {a D : ℝ} (ha : 0 < a) : Razmik Sc a D ↔ D = a := by
  rw [razmik_iff m_sc ⟨(2, 0, 0), by decide⟩ ha, show ((4 : ℤ) : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem r_bcc {a D : ℝ} (ha : 0 < a) : Razmik Bcc a D ↔ a * √3 = 2 * D := by
  rw [razmik_iff m_bcc ⟨(1, 1, 1), by decide⟩ ha, show ((3 : ℤ) : ℝ) = 3 by norm_num]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem r_fcc {a D : ℝ} (ha : 0 < a) : Razmik Fcc a D ↔ a * √2 = 2 * D := by
  rw [razmik_iff m_fcc ⟨(1, 1, 0), by decide⟩ ha, show ((2 : ℤ) : ℝ) = 2 by norm_num]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem r_okt {a D : ℝ} (ha : 0 < a) : Razmik Okt a D ↔ a = 2 * D := by
  rw [razmik_iff m_okt ⟨(1, 0, 0), by decide⟩ ha, show ((1 : ℤ) : ℝ) = 1 by norm_num, Real.sqrt_one]
  constructor <;> intro h <;> linarith
/-- pomozno -/
theorem r_tel {a D : ℝ} (ha : 0 < a) : Razmik Tel a D ↔ a * √3 = 2 * D := by
  rw [razmik_iff (fun v h _ => m_tel v h) ⟨(1, 1, 1), by decide⟩ ha, show ((3 : ℤ) : ℝ) = 3 by norm_num]
  constructor <;> intro h <;> linarith

/-- pomozno -/
theorem k_sc : KS Sc = 6 := by rw [ks_je m_sc ⟨(2, 0, 0), by decide⟩ (by norm_num)]; decide +kernel
/-- pomozno -/
theorem k_bcc : KS Bcc = 8 := by rw [ks_je m_bcc ⟨(1, 1, 1), by decide⟩ (by norm_num)]; decide +kernel
/-- pomozno -/
theorem k_fcc : KS Fcc = 12 := by rw [ks_je m_fcc ⟨(1, 1, 0), by decide⟩ (by norm_num)]; decide +kernel
/-- pomozno -/
theorem k_okt : KS Okt = 6 := by rw [ks_je m_okt ⟨(1, 0, 0), by decide⟩ (by norm_num)]; decide +kernel
/-- pomozno -/
theorem k_tel : KS Tel = 8 := by rw [ks_je (fun v h _ => m_tel v h) ⟨(1, 1, 1), by decide⟩ (by norm_num)]; decide +kernel

/-- pomozno -/
theorem z_sc : Z Sc = 1 := by decide +kernel
/-- pomozno -/
theorem z_bcc : Z Bcc = 2 := by decide +kernel
/-- pomozno -/
theorem z_fcc : Z Fcc = 4 := by decide +kernel
/-- pomozno -/
theorem z_okt : Z Okt = 4 := by decide +kernel
/-- pomozno -/
theorem z_tel : Z Tel = 1 := by decide +kernel

/-- pomozno -/
theorem f_sc {a : ℝ} (ha : 0 < a) : zlog 1 (a / 2) a = π / 6 := by unfold zlog; field_simp; ring
/-- pomozno -/
theorem k3b (a : ℝ) : (a * √3 / 4) ^ 3 = 3 * √3 * a ^ 3 / 64 := by
  have h : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  linear_combination (a ^ 3 * √3 / 64) * h
/-- pomozno -/
theorem k3f (a : ℝ) : (a * √2 / 4) ^ 3 = 2 * √2 * a ^ 3 / 64 := by
  have h : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  linear_combination (a ^ 3 * √2 / 64) * h
/-- pomozno -/
theorem f_bcc {a : ℝ} (ha : 0 < a) : zlog 2 (a * √3 / 4) a = π * √3 / 8 := by
  unfold zlog; rw [k3b]; field_simp; ring
/-- pomozno -/
theorem f_fcc {a : ℝ} (ha : 0 < a) : zlog 4 (a * √2 / 4) a = π / (3 * √2) := by
  have h : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have : 0 < √2 := by positivity
  unfold zlog; rw [k3f, eq_div_iff (by positivity)]; field_simp; linear_combination 32 * h
/-- pomozno -/
theorem f_meje : |π / 6 - 0.524| < 0.0005 ∧ |π * √3 / 8 - 0.680| < 0.0005 ∧ |π / (3 * √2) - 0.740| < 0.0005 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  obtain ⟨a, b⟩ := s3
  obtain ⟨c, d⟩ := s2
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_, ?_⟩
  · rw [abs_lt]; constructor <;> nlinarith
  · have : 0 < 3 * √2 := by linarith
    rw [abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ this, div_lt_iff₀ this]
    constructor <;> linarith

/-- Vsa oglišča razpoznamo po najmanjši razdalji m: ne prekrivajo se natanko pri razmerju vsaj √(4n/m) − 1, dotikajo pri enakosti.
pomozno -/
theorem meja_iff {S : Finset Tocka} {n m : ℕ} {q s : ℝ} (hn : 0 < n) (hm : 0 < m) (h : ∀ v ∈ S, ∀ w ∈ S, v ≠ w → (m : ℤ) ≤ N (v - w))
    (e : ∃ v ∈ S, ∃ w ∈ S, v ≠ w ∧ N (v - w) = m) (hq : 0 < q) (hs : 0 < s) :
    (Sega S n q s ↔ √(4 * n / m) - 1 ≤ q / s) ∧ (Meja S n q s ↔ q / s = √(4 * n / m) - 1) := by
  have hn' : (0 : ℝ) < n := Nat.cast_pos.2 hn
  have hm' : (0 : ℝ) < m := Nat.cast_pos.2 hm
  have c : 0 < (q + s) / √(n : ℝ) := by positivity
  have k : ∀ v ∈ S, ∀ w ∈ S, v ≠ w → (q + s) / √(n : ℝ) * √(m : ℝ) ≤ (q + s) / √(n : ℝ) * √(N (v - w) : ℝ) := fun v hv w hw hvw =>
    mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (by exact_mod_cast h v hv w hw hvw)) c.le
  have t : √(4 * n / m) * √(m : ℝ) = 2 * √(n : ℝ) := by
    rw [← Real.sqrt_mul (by positivity), div_mul_cancel₀ _ hm'.ne', Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num)]
  have p : 0 < √(n : ℝ) := Real.sqrt_pos.2 hn'
  have p' : 0 < √(m : ℝ) := Real.sqrt_pos.2 hm'
  have t' : √(4 * n / m) = 2 * √(n : ℝ) / √(m : ℝ) := by rw [eq_div_iff p'.ne', t]
  obtain ⟨v, hv, w, hw, hvw, e1⟩ := e
  have e2 : √(N (v - w) : ℝ) = √(m : ℝ) := by rw [e1]; norm_num
  constructor
  · have : Sega S n q s ↔ 2 * s ≤ (q + s) / √(n : ℝ) * √(m : ℝ) :=
      ⟨fun g => e2 ▸ g v hv w hw hvw, fun g v hv w hw hvw => g.trans (k v hv w hw hvw)⟩
    rw [this, t', sub_le_iff_le_add, show q / s + 1 = (q + s) / s by field_simp, div_le_div_iff₀ p' hs, div_mul_eq_mul_div, le_div_iff₀ p]
    constructor <;> intro g <;> linarith
  · have g : IsLeast {d : ℝ | ∃ v ∈ S, ∃ w ∈ S, v ≠ w ∧ d = (q + s) / √(n : ℝ) * √(N (v - w) : ℝ)} ((q + s) / √(n : ℝ) * √(m : ℝ)) :=
      ⟨⟨v, hv, w, hw, hvw, by rw [e2]⟩, by rintro _ ⟨v, hv, w, hw, hvw, rfl⟩; exact k v hv w hw hvw⟩
    have : Meja S n q s ↔ 2 * s = (q + s) / √(n : ℝ) * √(m : ℝ) := ⟨fun f => f.unique g, fun f => by unfold Meja; rw [f]; exact g⟩
    rw [this, t', eq_sub_iff_add_eq, show q / s + 1 = (q + s) / s by field_simp, div_eq_div_iff hs.ne' p'.ne', div_mul_eq_mul_div, eq_div_iff p.ne']
    constructor <;> intro g <;> linarith

/-- pomozno -/
theorem m6 {q s : ℝ} (hq : 0 < q) (hs : 0 < s) : (Sega okta 1 q s ↔ √2 - 1 ≤ q / s) ∧ (Meja okta 1 q s ↔ q / s = √2 - 1) := by
  have := meja_iff (S := okta) (n := 1) (m := 2) (by norm_num) (by norm_num) (by decide +kernel) (by decide +kernel) hq hs
  norm_num at this; rwa [← sub_le_iff_le_add] at this
/-- pomozno -/
theorem m8 {q s : ℝ} (hq : 0 < q) (hs : 0 < s) : (Sega kocka 3 q s ↔ √3 - 1 ≤ q / s) ∧ (Meja kocka 3 q s ↔ q / s = √3 - 1) := by
  have := meja_iff (S := kocka) (n := 3) (m := 4) (by norm_num) (by norm_num) (by decide +kernel) (by decide +kernel) hq hs
  rw [show (4 * ((3 : ℕ) : ℝ) / ((4 : ℕ) : ℝ)) = 3 by norm_num] at this; norm_num at this; rwa [← sub_le_iff_le_add] at this
/-- pomozno -/
theorem m4 {q s : ℝ} (hq : 0 < q) (hs : 0 < s) : (Sega tetra 3 q s ↔ √(3 / 2) - 1 ≤ q / s) ∧ (Meja tetra 3 q s ↔ q / s = √(3 / 2) - 1) := by
  have := meja_iff (S := tetra) (n := 3) (m := 8) (by norm_num) (by norm_num) (by decide +kernel) (by decide +kernel) hq hs
  rw [show (4 * ((3 : ℕ) : ℝ) / ((8 : ℕ) : ℝ)) = 3 / 2 by norm_num, show ((3 : ℕ) : ℝ) = 3 by norm_num] at this
  exact this

/-- pomozno -/
theorem ro_pm {Z M p : ℝ} (hp : 0 < p) : ro Z M (p * 10 ^ (-10 : ℤ)) = Z * M / 6.022 * 10 ^ 7 / p ^ 3 := by
  unfold ro NA; rw [mul_pow]; field_simp

/-- Taylorjevi vsoti za sinus in kosinus.
pomozno -/
theorem taylor_sin_cos (x : ℝ) (hx : |x| ≤ 1) : |Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320)| ≤ |x| ^ 10 * (11 / 36288000) ∧
    |Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880)| ≤
      |x| ^ 10 * (11 / 36288000) := by
  have hb := Complex.exp_bound (x := (x : ℂ) * Complex.I) (by simpa using hx) (n := 10) (by norm_num)
  have h2 : Complex.I ^ 2 = -1 := Complex.I_sq; have h3 : Complex.I ^ 3 = -Complex.I := by rw [pow_succ, h2]; ring
  have h4 : Complex.I ^ 4 = 1 := by rw [pow_succ, h3]; ring_nf; rw [h2]; ring
  have h5 : Complex.I ^ 5 = Complex.I := by rw [pow_succ, h4, one_mul]
  have h6 : Complex.I ^ 6 = -1 := by rw [pow_succ, h5, Complex.I_mul_I]
  have h7 : Complex.I ^ 7 = -Complex.I := by rw [pow_succ, h6]; ring
  have h8 : Complex.I ^ 8 = 1 := by rw [pow_succ, h7]; ring_nf; rw [h2]; ring
  have h9 : Complex.I ^ 9 = Complex.I := by rw [pow_succ, h8, one_mul]
  have hsum : ∑ m ∈ Finset.range 10, ((x : ℂ) * Complex.I) ^ m / (m.factorial : ℂ) =
      ((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, mul_pow, h2, h3, h4, h5, h6, h7, h8, h9,
      Nat.factorial]
    push_cast
    ring
  rw [hsum, Complex.exp_ofReal_mul_I] at hb; have hn : ‖(x : ℂ) * Complex.I‖ = |x| := by simp
  rw [hn] at hb; have e : (Real.cos x : ℂ) + (Real.sin x : ℂ) * Complex.I -
      (((1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 : ℝ) : ℂ) +
      ((x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880 : ℝ) : ℂ) * Complex.I) =
      ((Real.cos x - (1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320) : ℝ) : ℂ) +
      ((Real.sin x - (x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040 + x ^ 9 / 362880) : ℝ) : ℂ) *
        Complex.I := by push_cast; ring
  rw [e] at hb; have hk : |x| ^ 10 * ((Nat.succ 10 : ℕ) * ((Nat.factorial 10 : ℕ) * (10 : ℕ) : ℝ)⁻¹) =
      |x| ^ 10 * (11 / 36288000) := by norm_num [Nat.factorial]
  rw [hk] at hb; constructor
  · refine le_trans (le_of_eq ?_) ((Complex.abs_re_le_norm _).trans hb)
    rw [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul, Complex.I_re, mul_zero, add_zero]
  · refine le_trans (le_of_eq ?_) ((Complex.abs_im_le_norm _).trans hb)
    rw [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add]

/-- pomozno -/
theorem pi_blizu : |π - 3.1415926536| ≤ 1 / 10 ^ 10 := by
  have h1 := pi_gt_d20; have h2 := pi_lt_d20; rw [abs_le]; constructor <;> norm_num at * <;> linarith


/-- pomozno -/
theorem sin_stopinj (θ q : ℝ) (hq : q = θ * 3.1415926536 / 180) (h0 : 0 ≤ θ) (h1 : θ ≤ 57) : |Real.sin (θ * π / 180) - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880)| ≤
      θ / 180 * (1 / 10 ^ 10) + q ^ 10 * (11 / 36288000) := by
  have hq0 : 0 ≤ q := by rw [hq]; positivity
  have hq1 : |q| ≤ 1 := by rw [abs_of_nonneg hq0, hq]; linarith
  have ht := (taylor_sin_cos q hq1).2; rw [abs_of_nonneg hq0] at ht; have hd : |θ * π / 180 - q| ≤ θ / 180 * (1 / 10 ^ 10) := by
    rw [hq, show θ * π / 180 - θ * 3.1415926536 / 180 = θ / 180 * (π - 3.1415926536) by ring, abs_mul,
      abs_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left pi_blizu (by positivity)
  calc _ = |(Real.sin (θ * π / 180) - Real.sin q) +
        (Real.sin q - (q - q ^ 3 / 6 + q ^ 5 / 120 - q ^ 7 / 5040 + q ^ 9 / 362880))| := by ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add ((abs_sin_sub_sin_le _ _).trans hd) ht)

/-- Kot v stopinjah. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180

/-- pomozno -/
theorem kot {θ s lo hi : ℝ} (h0 : 0 < θ) (h1 : θ < 90) (e : sin (st θ) = s) (hlo : lo ≤ 90) (hhi : 0 ≤ hi) (a : sin (st lo) < s) (b : s < sin (st hi)) :
    lo < θ ∧ θ < hi := by
  have p := pi_pos
  have m : ∀ x y, 0 ≤ x → x ≤ y → y ≤ 90 → sin (st x) ≤ sin (st y) := fun x y hx hxy hy => by
    unfold st
    refine sin_le_sin_of_le_of_le_pi_div_two ?_ ?_ ?_
    · have : 0 ≤ x * π / 180 := by positivity
      linarith
    · nlinarith
    · gcongr
  constructor
  · by_contra h; have := m θ lo h0.le (not_lt.1 h) hlo; linarith
  · by_contra h; have := m hi θ hhi (not_lt.1 h) h1.le; linarith

/-- Kot (v stopinjah) s sinusom 154,06/407,8.
pomozno -/
noncomputable def kotB : ℝ := arcsin (154.06 / (2 * 203.9)) * 180 / π
/-- pomozno -/
theorem kotB_je : 0 < kotB ∧ kotB < 90 ∧ 1 * 154.06 = 2 * 203.9 * sin (st kotB) := by
  have p := pi_pos
  have e : st kotB = arcsin (154.06 / (2 * 203.9)) := by unfold st kotB; field_simp
  have u : arcsin (154.06 / (2 * 203.9)) < π / 2 := arcsin_lt_pi_div_two.2 (by norm_num)
  refine ⟨?_, ?_, ?_⟩
  · have : 0 < arcsin (154.06 / (2 * 203.9)) := arcsin_pos.2 (by norm_num)
    unfold kotB; positivity
  · unfold kotB; rw [div_lt_iff₀ p]; linarith
  · rw [e, sin_arcsin (by norm_num) (by norm_num)]; norm_num

/-! ## Osnovne celice -/

/-- Razlaga: koliko celic si deli točko; oglišče osem, sredina ploskve dve, sredina roba štiri (središče pripada eni).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#delitev
besedilo: »Atom v oglišču si deli osem celic, zato pripada eni celici le $\tfrac18$ atoma. Na ploskvi si atom delita dve celici, na robu štiri.« -/
theorem delitev : ∀ p : Cel, (sredin p = 0 → celic p = 8) ∧ (sredin p = 1 → celic p = 4) ∧ (sredin p = 2 → celic p = 2) ∧ (sredin p = 3 → celic p = 1) := by
  decide +kernel

example := (delitev (0, 0, 0)).1 (by decide)
example := (delitev (1, 0, 0)).2.1 (by decide)
example := (delitev (1, 1, 0)).2.2.1 (by decide)
example := (delitev (1, 1, 1)).2.2.2 (by decide)

/-- Razlaga, preprosta kubična celica: osem oglišč, stik vzdolž roba, šest najbližjih sosedov.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#sc-celica
besedilo: »$Z = 8 \cdot \tfrac18 = 1$. Atomi se dotikajo vzdolž roba, zato $a = 2r$. Vsak atom ima 6 najbližjih sosedov« -/
theorem sc_celica {a r : ℝ} (ha : 0 < a) (h : Razmik Sc a (2 * r)) :
    stevilo Sc 0 = 8 ∧ Z Sc = 8 * (1 / 8) ∧ Z Sc = 1 ∧ a = 2 * r ∧ KS Sc = 6 :=
  ⟨by decide +kernel, by rw [z_sc]; norm_num, z_sc, ((r_sc ha).1 h).symm, k_sc⟩

example := sc_celica (a := 2) (r := 1) (by norm_num) ((r_sc (by norm_num)).2 (by norm_num))

/-- Razlaga, telesno centrirana celica: osem oglišč in središče, stik na telesni diagonali, osem sosedov.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#bcc-celica
besedilo: »$Z = 8 \cdot \tfrac18 + 1 = 2$. Stik je zdaj vzdolž **telesne diagonale** (dolga $a\sqrt3$), na kateri ležijo polmer, premer in polmer: $a\sqrt3 = 4r$. KŠ je 8.« -/
theorem bcc_celica {a r : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * r)) :
    stevilo Bcc 0 = 8 ∧ stevilo Bcc 3 = 1 ∧ Z Bcc = 8 * (1 / 8) + 1 ∧ Z Bcc = 2 ∧ √(a ^ 2 + a ^ 2 + a ^ 2) = a * √3 ∧ a * √3 = 4 * r ∧ KS Bcc = 8 := by
  refine ⟨by decide +kernel, by decide +kernel, by rw [z_bcc]; norm_num, z_bcc, ?_, by linarith [(r_bcc ha).1 h], k_bcc⟩
  rw [show a ^ 2 + a ^ 2 + a ^ 2 = a ^ 2 * 3 by ring, Real.sqrt_mul (by positivity), Real.sqrt_sq ha.le]

/-- pomozno -/
theorem bcc_je {r : ℝ} (hr : 0 < r) : Razmik Bcc (4 * r / √3) (2 * r) := (r_bcc (by positivity)).2 (by field_simp; norm_num)
/-- pomozno -/
theorem fcc_je {r : ℝ} (hr : 0 < r) : Razmik Fcc (4 * r / √2) (2 * r) := (r_fcc (by positivity)).2 (by field_simp; norm_num)

example := bcc_celica (r := 1) (by positivity) (bcc_je one_pos)

/-- Razlaga, ploskovno centrirana celica: osem oglišč in šest ploskev, stik na ploskovni diagonali, dvanajst sosedov.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#fcc-celica
besedilo: »$Z = 8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$. Stik je zdaj vzdolž **ploskovne diagonale**: $a\sqrt2 = 4r$. KŠ je 12.« -/
theorem fcc_celica {a r : ℝ} (ha : 0 < a) (h : Razmik Fcc a (2 * r)) :
    stevilo Fcc 0 = 8 ∧ stevilo Fcc 2 = 6 ∧ Z Fcc = 8 * (1 / 8) + 6 * (1 / 2) ∧ Z Fcc = 4 ∧ a * √2 = 4 * r ∧ KS Fcc = 12 :=
  ⟨by decide +kernel, by decide +kernel, by rw [z_fcc]; norm_num, z_fcc, by linarith [(r_fcc ha).1 h], k_fcc⟩

example := fcc_celica (r := 1) (by positivity) (fcc_je one_pos)

/-- Premisli: v bcc iz atomov s polmerom r je razdalja med sosednjima ogliščema (rob a) večja od 2r, stik je le na telesni diagonali.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#bcc-razmaknjena
besedilo: »Atoma v sosednjih ogliščih se ne dotikata, razdalja med njima je večja od $2r$. Dotikajo se le atomi na telesni diagonali, zato velja $a\sqrt3 = 4r$.« -/
theorem bcc_razmaknjena {a r : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * r)) : 2 * r < a ∧ a * √3 = 4 * r := by
  have := (r_bcc ha).1 h
  refine ⟨?_, by linarith⟩
  nlinarith [s3.2]

example := bcc_razmaknjena (r := 1) (by positivity) (bcc_je one_pos)

/-- Pogoste napake: a = 2r velja pri sc, pri bcc in fcc pa se atomi v ogliščih ne dotikajo (a > 2r).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#povsod-2r
besedilo: »**Povsod $a = 2r$.** Velja le za sc. Pri bcc in fcc se oglišča ne dotikajo.« -/
theorem povsod_2r {a r : ℝ} (ha : 0 < a) : (Razmik Sc a (2 * r) ↔ a = 2 * r) ∧ (Razmik Bcc a (2 * r) → 2 * r < a) ∧ (Razmik Fcc a (2 * r) → 2 * r < a) := by
  refine ⟨by rw [r_sc ha, eq_comm], fun h => (bcc_razmaknjena ha h).1, fun h => ?_⟩
  have := (r_fcc ha).1 h
  nlinarith [s2.2]

example := (povsod_2r (a := 4 * 1 / √3) (r := 1) (by positivity)).2.1 (bcc_je one_pos)
example := (povsod_2r (a := 4 * 1 / √2) (r := 1) (by positivity)).2.2 (fcc_je one_pos)

/-! ## Gostota zloga -/

/-- Razlaga: delež prostornine celice, ki ga zasede Z krogel s polmerom r; prostornina krogle je prostorninska mera.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#gostota-zloga
besedilo: »$$f = \frac{Z \cdot \tfrac43 \pi r^3}{a^3}$$« -/
theorem gostota_zloga (Z : ℝ) {r a : ℝ} (hr : 0 ≤ r) (x : EuclideanSpace ℝ (Fin 3)) :
    Z * (MeasureTheory.volume (Metric.ball x r)).toReal / a ^ 3 = Z * (4 / 3 * π * r ^ 3) / a ^ 3 := by
  rw [EuclideanSpace.volume_ball_fin_three, ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_ofReal hr, ENNReal.toReal_ofReal (by positivity)]
  ring

example := gostota_zloga 4 (r := 1) (a := 2) (by norm_num) 0

/-- Razlaga: pri fcc iz stika sledi r = a√2/4, r³ = 2√2a³/64 in f = π/(3√2); pri sc π/6, pri bcc π√3/8.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#zlog-izpeljava
besedilo: »Za fcc je $r = a\sqrt2/4$, torej $r^3 = 2\sqrt2\,a^3/64$ in $f = 4 \cdot \tfrac43\pi \cdot \dfrac{2\sqrt2\,a^3}{64} \Big/ a^3 = \dfrac{\pi}{3\sqrt2}$. Enako iz $r = a/2$ dobimo za sc $\pi/6$, iz $r = a\sqrt3/4$ za bcc $\pi\sqrt3/8$.« -/
theorem zlog_izpeljava {a r : ℝ} (ha : 0 < a) :
    (Razmik Fcc a (2 * r) → r = a * √2 / 4 ∧ r ^ 3 = 2 * √2 * a ^ 3 / 64 ∧ zlog 4 r a = 4 * (4 / 3 * π * (2 * √2 * a ^ 3 / 64)) / a ^ 3 ∧
      zlog 4 r a = π / (3 * √2)) ∧
    (Razmik Sc a (2 * r) → r = a / 2 ∧ zlog 1 r a = π / 6) ∧ (Razmik Bcc a (2 * r) → r = a * √3 / 4 ∧ zlog 2 r a = π * √3 / 8) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
  · have e : r = a * √2 / 4 := by linarith [(r_fcc ha).1 h]
    subst e; exact ⟨rfl, k3f a, by unfold zlog; rw [k3f], f_fcc ha⟩
  · have e : r = a / 2 := by linarith [(r_sc ha).1 h]
    subst e; exact ⟨rfl, f_sc ha⟩
  · have e : r = a * √3 / 4 := by linarith [(r_bcc ha).1 h]
    subst e; exact ⟨rfl, f_bcc ha⟩

example := (zlog_izpeljava (r := 1) (by positivity)).1 (fcc_je one_pos)
example := (zlog_izpeljava (a := 2) (r := 1) (by norm_num)).2.1 ((r_sc (by norm_num)).2 (by norm_num))
example := (zlog_izpeljava (r := 1) (by positivity)).2.2 (bcc_je one_pos)

/-- Preglednica, vrstica sc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#tabela-sc
besedilo: »| sc | 1 | 6 | $\pi/6 \approx 0{,}524$ |« -/
theorem tabela_sc {a r : ℝ} (ha : 0 < a) (h : Razmik Sc a (2 * r)) : Z Sc = 1 ∧ KS Sc = 6 ∧ zlog 1 r a = π / 6 ∧ |π / 6 - 0.524| < 0.0005 :=
  ⟨z_sc, k_sc, ((zlog_izpeljava ha).2.1 h).2, f_meje.1⟩

example := tabela_sc (a := 2) (r := 1) (by norm_num) ((r_sc (by norm_num)).2 (by norm_num))

/-- Preglednica, vrstica bcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#tabela-bcc
besedilo: »| bcc | 2 | 8 | $\pi\sqrt3/8 \approx 0{,}680$ |« -/
theorem tabela_bcc {a r : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * r)) :
    Z Bcc = 2 ∧ KS Bcc = 8 ∧ zlog 2 r a = π * √3 / 8 ∧ |π * √3 / 8 - 0.680| < 0.0005 :=
  ⟨z_bcc, k_bcc, ((zlog_izpeljava ha).2.2 h).2, f_meje.2.1⟩

example := tabela_bcc (r := 1) (by positivity) (bcc_je one_pos)

/-- Preglednica, vrstica fcc (za hcp ni dokazano).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#tabela-fcc
besedilo: »| 4 | 12 | $\pi/(3\sqrt2) \approx 0{,}740$ |« -/
theorem tabela_fcc {a r : ℝ} (ha : 0 < a) (h : Razmik Fcc a (2 * r)) :
    Z Fcc = 4 ∧ KS Fcc = 12 ∧ zlog 4 r a = π / (3 * √2) ∧ |π / (3 * √2) - 0.740| < 0.0005 :=
  ⟨z_fcc, k_fcc, ((zlog_izpeljava ha).1 h).2.2.2, f_meje.2.2⟩

example := tabela_fcc (r := 1) (by positivity) (fcc_je one_pos)

/-- Bolj natančno, sc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#zlog-sc
besedilo: »sc: $r = a/2$, $f = 1 \cdot \tfrac43\pi \tfrac{a^3}{8} / a^3 = \tfrac{\pi}{6} \approx 0{,}524$.« -/
theorem zlog_sc {a : ℝ} (ha : 0 < a) : Razmik Sc a (2 * (a / 2)) ∧ zlog 1 (a / 2) a = 1 * (4 / 3 * π * (a ^ 3 / 8)) / a ^ 3 ∧ zlog 1 (a / 2) a = π / 6 ∧
    |π / 6 - 0.524| < 0.0005 :=
  ⟨(r_sc ha).2 (by ring), by unfold zlog; ring, f_sc ha, f_meje.1⟩

example := zlog_sc (a := 2) (by norm_num)

/-- Bolj natančno, bcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#zlog-bcc
besedilo: »bcc: $r = a\sqrt3/4$, $f = 2 \cdot \tfrac43\pi \tfrac{3\sqrt3\,a^3}{64} / a^3 = \tfrac{\pi\sqrt3}{8} \approx 0{,}680$.« -/
theorem zlog_bcc {a : ℝ} (ha : 0 < a) : Razmik Bcc a (2 * (a * √3 / 4)) ∧
    zlog 2 (a * √3 / 4) a = 2 * (4 / 3 * π * (3 * √3 * a ^ 3 / 64)) / a ^ 3 ∧ zlog 2 (a * √3 / 4) a = π * √3 / 8 ∧ |π * √3 / 8 - 0.680| < 0.0005 :=
  ⟨(r_bcc ha).2 (by ring), by unfold zlog; rw [k3b], f_bcc ha, f_meje.2.1⟩

example := zlog_bcc (a := 2) (by norm_num)

/-- Bolj natančno, fcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#zlog-fcc
besedilo: »fcc: $r = a\sqrt2/4$, $f = 4 \cdot \tfrac43\pi \tfrac{2\sqrt2\,a^3}{64} / a^3 = \tfrac{\pi}{3\sqrt2} \approx 0{,}740$.« -/
theorem zlog_fcc {a : ℝ} (ha : 0 < a) : Razmik Fcc a (2 * (a * √2 / 4)) ∧
    zlog 4 (a * √2 / 4) a = 4 * (4 / 3 * π * (2 * √2 * a ^ 3 / 64)) / a ^ 3 ∧ zlog 4 (a * √2 / 4) a = π / (3 * √2) ∧
      |π / (3 * √2) - 0.740| < 0.0005 :=
  ⟨(r_fcc ha).2 (by ring), by unfold zlog; rw [k3f], f_fcc ha, f_meje.2.2⟩

example := zlog_fcc (a := 2) (by norm_num)

/-- Povzetek: vse tri celice.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#povzetek-celice
besedilo: »sc: $Z=1$, $a=2r$, KŠ 6, $f=0{,}524$. bcc: $Z=2$, $a\sqrt3=4r$, KŠ 8, $f=0{,}680$. fcc: $Z=4$, $a\sqrt2=4r$, KŠ 12, $f=0{,}740$« -/
theorem povzetek_celice {a r : ℝ} (ha : 0 < a) :
    (Z Sc = 1 ∧ KS Sc = 6 ∧ (Razmik Sc a (2 * r) ↔ a = 2 * r) ∧ (Razmik Sc a (2 * r) → |zlog 1 r a - 0.524| < 0.0005)) ∧
    (Z Bcc = 2 ∧ KS Bcc = 8 ∧ (Razmik Bcc a (2 * r) ↔ a * √3 = 4 * r) ∧ (Razmik Bcc a (2 * r) → |zlog 2 r a - 0.680| < 0.0005)) ∧
    (Z Fcc = 4 ∧ KS Fcc = 12 ∧ (Razmik Fcc a (2 * r) ↔ a * √2 = 4 * r) ∧ (Razmik Fcc a (2 * r) → |zlog 4 r a - 0.740| < 0.0005)) := by
  obtain ⟨f1, f2, f3⟩ := zlog_izpeljava (r := r) ha
  refine ⟨⟨z_sc, k_sc, by rw [r_sc ha, eq_comm], fun h => by rw [(f2 h).2]; exact f_meje.1⟩,
    ⟨z_bcc, k_bcc, ?_, fun h => by rw [(f3 h).2]; exact f_meje.2.1⟩, z_fcc, k_fcc, ?_, fun h => by rw [(f1 h).2.2.2]; exact f_meje.2.2⟩
  · rw [r_bcc ha]; constructor <;> intro h <;> linarith
  · rw [r_fcc ha]; constructor <;> intro h <;> linarith

example := (povzetek_celice (a := 2) (r := 1) (by norm_num)).1.2.2.2 ((r_sc (by norm_num)).2 (by norm_num))
example := (povzetek_celice (r := 1) (a := 4 * 1 / √3) (by positivity)).2.1.2.2.2 (bcc_je one_pos)
example := (povzetek_celice (r := 1) (a := 4 * 1 / √2) (by positivity)).2.2.2.2.2 (fcc_je one_pos)

/-- Pogoste napake: v zaprti celici fcc je 14 mrežnih točk (narisanih krogel), Z pa je 4.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#stetje-krogel
besedilo: »Na sliki fcc je 14 krogel, zato »$Z = 14$«. Napaka: oglišča in ploskve si celica deli s sosedi. Prav: utež vsakega položaja ($\tfrac18$, $\tfrac14$, $\tfrac12$, $1$), za fcc $Z = 4$.« -/
theorem stetje_krogel : (Finset.univ.filter fun p : Cel => Fcc (tc p)).card = 14 ∧ Z Fcc = 4 ∧ Z Fcc ≠ 14 := by
  refine ⟨by decide +kernel, z_fcc, by rw [z_fcc]; norm_num⟩

/-- Pogoste napake: povečava vseh atomov (in s tem celice) za faktor t ≠ 0 gostote zloga ne spremeni, gostoto snovi pri isti molski masi pa deli s t³.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#vecji-atomi
besedilo: »$r$ se v $f$ pokrajša. Prav: $f$ določa le geometrija celice; velikost atomov vpliva na gostoto $\rho$, ne na $f$.« -/
theorem vecji_atomi (Z M r a : ℝ) {t : ℝ} (ht : t ≠ 0) : zlog Z (t * r) (t * a) = zlog Z r a ∧ ro Z M (t * a) = ro Z M a / t ^ 3 := by
  constructor
  · unfold zlog
    rw [mul_pow, mul_pow, show Z * (4 / 3 * π * (t ^ 3 * r ^ 3)) = t ^ 3 * (Z * (4 / 3 * π * r ^ 3)) by ring, mul_div_mul_left _ _ (pow_ne_zero 3 ht)]
  · unfold ro; rw [mul_pow, mul_comm (t ^ 3), div_div]

example := vecji_atomi 4 60 1 3 (t := 2) (by norm_num)

/-! ## Gostota snovi in uklon -/

/-- Razlaga: masa celice je Z·M/N_A, prostornina a³.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#gostota-snovi
besedilo: »$$\rho = \frac{Z \cdot M}{N_\mathrm{A} \cdot a^3}$$« -/
theorem gostota_snovi {ρ m V Z M NA a : ℝ} (hm : m = Z * (M / NA)) (hV : V = a ^ 3) (h : ρ = m / V) : ρ = Z * M / (NA * a ^ 3) := by
  rw [h, hm, hV, ← mul_div_assoc, div_div]

example := gostota_snovi (Z := 2) (M := 3) (NA := 4) (a := 5) rfl rfl rfl

/-- Povzetek: iz obrazca za gostoto se izrazita tudi Z in a³ (vse količine so pozitivne).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#gostota-povzetek
besedilo: »Gostota: $\rho = Z M/(N_\mathrm{A} a^3)$, $a$ v cm.« -/
theorem gostota_povzetek {ρ Z M NA a : ℝ} (hρ : 0 < ρ) (hM : 0 < M) (hN : 0 < NA) (ha : 0 < a) :
    (ρ = Z * M / (NA * a ^ 3) ↔ Z = ρ * NA * a ^ 3 / M) ∧ (ρ = Z * M / (NA * a ^ 3) ↔ a ^ 3 = Z * M / (NA * ρ)) := by
  rw [eq_div_iff (by positivity), eq_div_iff hM.ne', eq_div_iff (by positivity)]
  constructor <;> constructor <;> intro h <;> linarith

example := gostota_povzetek (ρ := 1) (Z := 2) (M := 3) (NA := 4) (a := 5) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake: 1 pm = 10⁻¹² m = 10⁻¹⁰ cm (1 cm = 10⁻² m); brez pretvorbe je vrednost izraza za faktor 10³⁰ napačna (premajhna).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#pikometri
besedilo: »**Pikometri naravnost v formulo.** Kdor vstavi $a = 286{,}6$ in deli z $a^3$ brez pretvorbe, dobi gostoto, napačno za faktor $10^{30}$. Prav: $1\,\mathrm{pm} = 10^{-10}\,\mathrm{cm}$, šele nato kubiraj.« -/
theorem pikometri {Z M p : ℝ} : (10 : ℝ) ^ (-12 : ℤ) = 10 ^ (-10 : ℤ) * 10 ^ (-2 : ℤ) ∧ ro Z M (p * 10 ^ (-10 : ℤ)) = 10 ^ 30 * ro Z M p := by
  refine ⟨by norm_num, ?_⟩
  unfold ro; rw [mul_pow, div_mul_eq_div_div_swap]; norm_num; ring

/-- Razlaga, Braggov zakon: vpadni žarek ima smer (cos θ, −sin θ), odbiti (cos θ, sin θ); točka na globlji ravnini je pri (0, −d). Dodatna pot je
2d sin θ; vsota enakih valov z razliko faz 2πΔ/λ ima ob vsakem času dvojno amplitudo natanko tedaj, ko je Δ celi mnogokratnik λ.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#bragg
besedilo: »ojačano odbijejo natanko tedaj, ko je $n\lambda = 2d\sin\theta$ ($n$ naravno število, $\theta$ kot med žarkom in ravnino). Izpeljava: žarek, odbit na sosednji globlji ravnini, prepotuje dodatno pot $2d\sin\theta$; valovi se ojačajo, ko je ta razlika celi mnogokratnik $\lambda$.« -/
theorem bragg {d θ Λ Δ : ℝ} (hd : 0 < d) (hθ : 0 < θ) (hθ' : θ < π) (hΛ : 0 < Λ) (hΔ : Δ = (cos θ * 0 + -sin θ * -d) - (cos θ * 0 + sin θ * -d)) :
    Δ = 2 * d * sin θ ∧ ((∀ t, cos t + cos (t - 2 * π * Δ / Λ) = 2 * cos t) ↔ ∃ n : ℕ, 1 ≤ n ∧ n * Λ = 2 * d * sin θ) := by
  have e : Δ = 2 * d * sin θ := by rw [hΔ]; ring
  have p : 0 < Δ := by rw [e]; have := sin_pos_of_pos_of_lt_pi hθ hθ'; positivity
  refine ⟨e, ?_⟩
  rw [← e]
  constructor
  · intro h
    have h0 := h 0
    rw [cos_zero, zero_sub, cos_neg] at h0
    obtain ⟨k, hk⟩ := (cos_eq_one_iff _).1 (by linarith : cos (2 * π * Δ / Λ) = 1)
    have hk' : (k : ℝ) * Λ = Δ := by
      rw [eq_div_iff hΛ.ne'] at hk
      have : 2 * π * ((k : ℝ) * Λ) = 2 * π * Δ := by linarith
      exact mul_left_cancel₀ (by positivity) this
    have k0 : 0 < k := by
      by_contra g
      have : (k : ℝ) ≤ 0 := by exact_mod_cast not_lt.1 g
      nlinarith
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le k0.le
    exact ⟨n, by omega, by exact_mod_cast hk'⟩
  · rintro ⟨n, -, hn⟩ t
    rw [← hn, show t - 2 * π * (n * Λ) / Λ = t - n * (2 * π) by field_simp, cos_sub_nat_mul_two_pi]; ring

example := bragg (d := 1) (θ := 1) (Λ := 1) one_pos one_pos (by linarith [pi_gt_three]) one_pos rfl

/-- Razlaga: med sosednjima ravninama hx + ky + lz = 0 in hx + ky + lz = a je razdalja a/√(h² + k² + l²) (najmanjša oddaljenost točke druge ravnine
od izhodišča na prvi).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#razmik-ravnin
besedilo: »V kubični celici je razmik ravnin $(hkl)$ enak $d_{hkl} = a/\sqrt{h^2+k^2+l^2}$.« -/
theorem razmik_ravnin {h k l a : ℝ} (ha : 0 < a) (hk : 0 < h ^ 2 + k ^ 2 + l ^ 2) :
    IsLeast {d : ℝ | ∃ x y z, h * x + k * y + l * z = a ∧ d = √(x ^ 2 + y ^ 2 + z ^ 2)} (a / √(h ^ 2 + k ^ 2 + l ^ 2)) := by
  set S := h ^ 2 + k ^ 2 + l ^ 2 with hS
  constructor
  · refine ⟨a * h / S, a * k / S, a * l / S, ?_, ?_⟩
    · field_simp; rw [hS]
    · rw [show (a * h / S) ^ 2 + (a * k / S) ^ 2 + (a * l / S) ^ 2 = a ^ 2 / S by field_simp; rw [hS], Real.sqrt_div (by positivity),
        Real.sqrt_sq ha.le]
  · rintro _ ⟨x, y, z, e, rfl⟩
    rw [div_le_iff₀ (Real.sqrt_pos.2 hk), ← Real.sqrt_mul (by positivity)]
    refine Real.le_sqrt_of_sq_le ?_
    rw [← e, hS]
    nlinarith [sq_nonneg (h * y - k * x), sq_nonneg (h * z - l * x), sq_nonneg (k * z - l * y)]

example := razmik_ravnin (h := 1) (k := 1) (l := 0) (a := 2) (by norm_num) (by norm_num)

/-- Za izpit: d je razmik sosednjih ravnin hx + ky + lz = m·a (najmanjša razdalja točk ravnine m = 1 od izhodišča, ki leži na ravnini m = 0); enak je
a/√(h² + k² + l²), skupaj z Braggovim zakonom pa da sin²θ = (nλ/2a)²(h² + k² + l²).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#bragg-razmik
besedilo: »$d_{hkl} = a/\sqrt{h^2+k^2+l^2}$.« -/
theorem bragg_razmik {n Λ d θ a h k l : ℝ} (ha : 0 < a) (hk : 0 < h ^ 2 + k ^ 2 + l ^ 2)
    (hd : IsLeast {d : ℝ | ∃ x y z, h * x + k * y + l * z = a ∧ d = √(x ^ 2 + y ^ 2 + z ^ 2)} d) (b : n * Λ = 2 * d * sin θ) :
    d = a / √(h ^ 2 + k ^ 2 + l ^ 2) ∧ sin θ ^ 2 = (n * Λ / (2 * a)) ^ 2 * (h ^ 2 + k ^ 2 + l ^ 2) := by
  have hd := hd.unique (razmik_ravnin ha hk)
  have s : 0 < √(h ^ 2 + k ^ 2 + l ^ 2) := Real.sqrt_pos.2 hk
  have e : sin θ = n * Λ / (2 * a) * √(h ^ 2 + k ^ 2 + l ^ 2) := by rw [b, hd]; field_simp
  exact ⟨hd, by rw [e, mul_pow, Real.sq_sqrt hk.le]⟩

example := bragg_razmik (n := 1) (Λ := 2 * (1 / √(1 ^ 2 + 0 ^ 2 + 0 ^ 2)) * sin 1) (θ := 1) (a := 1) (h := 1) (k := 0) (l := 0) one_pos (by norm_num)
  (razmik_ravnin one_pos (by norm_num)) (by ring)

/-! ## Ionski kristali -/

/-- Razlaga: mejna razmerja, pri katerih se ob stiku s kationom dotikajo tudi sosednji anioni: šest anionov (oktaeder), osem (kocka), štirje (tetraeder).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#razmerja-meje
besedilo: »Izpeljava za KŠ 6: štirje od šestih anionov ležijo v kvadratu okoli kationa s stranico $2r_-$ (na meji se dotikajo); po diagonali kvadrata je $2(r_+ + r_-) = 2\sqrt2\,r_-$, torej $r_+/r_- = \sqrt2 - 1 \approx 0{,}414$. Za KŠ 8 (kocka anionov z robom $2r_-$) je po telesni diagonali $2(r_+ + r_-) = 2\sqrt3\,r_-$, meja $\sqrt3 - 1 \approx 0{,}732$; za KŠ 4 (tetraeder) je meja $\sqrt{3/2} - 1 \approx 0{,}225$.« -/
theorem razmerja_meje {q s : ℝ} (hq : 0 < q) (hs : 0 < s) :
    (okta.card = 6 ∧ (Meja okta 1 q s ↔ 2 * (q + s) = 2 * √2 * s) ∧ (Meja okta 1 q s ↔ q / s = √2 - 1) ∧ |√2 - 1 - 0.414| < 0.0005) ∧
    (kocka.card = 8 ∧ (Meja kocka 3 q s ↔ 2 * (q + s) = 2 * √3 * s) ∧ (Meja kocka 3 q s ↔ q / s = √3 - 1) ∧ |√3 - 1 - 0.732| < 0.0005) ∧
    (tetra.card = 4 ∧ (Meja tetra 3 q s ↔ q / s = √(3 / 2) - 1) ∧ |√(3 / 2) - 1 - 0.225| < 0.0005) := by
  have k : ∀ t : ℝ, q / s = t - 1 ↔ 2 * (q + s) = 2 * t * s := fun t => by
    rw [div_eq_iff hs.ne']; constructor <;> intro h <;> linarith
  refine ⟨⟨by decide, by rw [(m6 hq hs).2, k], (m6 hq hs).2, ?_⟩, ⟨by decide, by rw [(m8 hq hs).2, k], (m8 hq hs).2, ?_⟩, by decide, (m4 hq hs).2, ?_⟩
  · rw [abs_lt]; constructor <;> linarith [s2.1, s2.2]
  · rw [abs_lt]; constructor <;> linarith [s3.1, s3.2]
  · rw [abs_lt]; constructor <;> linarith [s32.1, s32.2]

example := razmerja_meje (q := 1) (s := 2) (by norm_num) (by norm_num)

/-- Razlaga in naloga 2: anioni se ne prekrivajo natanko tedaj, ko je razmerje vsaj mejna vrednost.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#razmerja-pravilo
besedilo: »KŠ $k$ je stabilno, dokler je $r_+/r_-$ vsaj meja, pri kateri se dotikajo še anioni med seboj.« -/
theorem razmerja_pravilo {q s : ℝ} (hq : 0 < q) (hs : 0 < s) : (Sega okta 1 q s ↔ √2 - 1 ≤ q / s) ∧ (Sega kocka 3 q s ↔ √3 - 1 ≤ q / s) ∧
    (Sega tetra 3 q s ↔ √(3 / 2) - 1 ≤ q / s) := ⟨(m6 hq hs).1, (m8 hq hs).1, (m4 hq hs).1⟩

example := razmerja_pravilo (q := 1) (s := 2) (by norm_num) (by norm_num)

/-- Razlaga: oktaedrske luknje (središče in sredine robov, 1 + 12·¼) in središča osmih manjših kock; v kristalu iz n celic, torej z N = 4n atomi, je N
oktaedrskih in 2N tetraedrskih lukenj. Oktaedrsko obdaja šest atomov na razdalji a/2, tetraedrsko štirje na razdalji a√3/4 (enote a/4).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#luknje
besedilo: »V fcc z $N$ atomi je $N$ oktaedrskih in $2N$ tetraedrskih lukenj. V celici ($Z = 4$) so oktaedrske v središču kocke in na sredinah robov, $1 + 12 \cdot \tfrac14 = 4$, tetraedrske pa v središčih osmih manjših kock z robom $a/2$, torej $8$.« -/
theorem luknje : stevilo Okt 3 = 1 ∧ stevilo Okt 1 = 12 ∧ Z Okt = 1 + 12 * (1 / 4) ∧ Z Okt = 4 ∧ Z Fcc = 4 ∧
    (∀ n N : ℚ, N = n * Z Fcc → n * Z Okt = N ∧ n * 8 = 2 * N) ∧
    (∀ v u : Tocka, Okt v → N u = 1 → Fcc (v + u)) ∧ (skatla.filter fun u => N u = 1).card = 6 ∧
    ∀ i j k : Fin 2, (Finset.univ.filter fun p : Cel => Fcc (tc p) ∧ N (tc p + tc p - ((2 * ((i : ℕ) : ℤ) + 1, 2 * ((j : ℕ) : ℤ) + 1, 2 * ((k : ℕ) : ℤ) + 1) : Tocka)) = 3).card = 4 := by
  refine ⟨by decide +kernel, by decide +kernel, by rw [z_okt]; norm_num, z_okt, z_fcc, fun n N h => ?_, fun v u hv hu => ?_, by decide +kernel,
    by decide +kernel⟩
  · rw [h, z_okt, z_fcc]; constructor <;> ring
  · have o : Odd (u.1 + u.2.1 + u.2.2) := by
      rw [← Int.not_even_iff_odd, ← N_par, hu]; decide
    have := hv.add_odd o
    have e : v.1 + v.2.1 + v.2.2 + (u.1 + u.2.1 + u.2.2) = (v + u).1 + (v + u).2.1 + (v + u).2.2 := by simp only [Prod.fst_add, Prod.snd_add]; ring
    rwa [e] at this

example := (luknje.2.2.2.2.2.1) 1 4 (by rw [z_fcc]; norm_num)
example := (luknje.2.2.2.2.2.2.1) (1, 0, 0) (1, 0, 0) (by decide) (by decide)

/-- Razlaga, struktura NaCl: Cl⁻ v fcc, Na⁺ na sredinah robov in v središču; šest najbližjih sosedov, stik vzdolž roba.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#nacl
besedilo: »Ionov $\mathrm{Na^+}$ je $12 \cdot \tfrac14 + 1 = 4$, ionov $\mathrm{Cl^-}$ prav tako 4. Torej $Z = 4$ formulske enote. Kation in anion se dotikata vzdolž roba: $a = 2(r_+ + r_-)$.« -/
theorem nacl {a q s : ℝ} (ha : 0 < a) (h : Razmik Okt a (q + s)) :
    Z Okt = 12 * (1 / 4) + 1 ∧ Z Okt = 4 ∧ Z Fcc = 4 ∧ KS Okt = 6 ∧ a = 2 * (q + s) :=
  ⟨by rw [z_okt]; norm_num, z_okt, z_fcc, k_okt, (r_okt ha).1 h⟩

example := nacl (a := 6) (q := 1) (s := 2) (by norm_num) ((r_okt (by norm_num)).2 (by norm_num))

/-- Razlaga, struktura CsCl: Cl⁻ v ogliščih, Cs⁺ v središču.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#cscl
besedilo: »$Z = 1$, KŠ je 8, stik vzdolž telesne diagonale: $a\sqrt3 = 2(r_+ + r_-)$.« -/
theorem cscl {a q s : ℝ} (ha : 0 < a) (h : Razmik Tel a (q + s)) : Z Sc = 1 ∧ Z Tel = 1 ∧ KS Tel = 8 ∧ a * √3 = 2 * (q + s) :=
  ⟨z_sc, z_tel, k_tel, (r_tel ha).1 h⟩

/-- pomozno -/
theorem tel_je {a s : ℝ} (ha : 0 < a) : Razmik Tel a (a * √3 / 2 - s + s) := (r_tel ha).2 (by ring)

example := cscl (a := 4) (q := 4 * √3 / 2 - 1) (s := 1) (by norm_num) (tel_je (by norm_num))

/-- pomozno -/
theorem o1 (x : ℤ) : Odd (x + 1) ↔ Even x := by rw [← Int.not_even_iff_odd, Int.even_add_one, not_not]
/-- pomozno -/
theorem e1 (x : ℤ) : Even (x + 1) ↔ Odd x := by rw [Int.even_add_one, Int.not_even_iff_odd]

/-- Premisli: premik za pol telesne diagonale, (1, 1, 1) v enotah a/2, ohrani mrežo bcc; v CsCl prestavi vsa mesta Cl⁻ na mesta Cs⁺ (ki niso mesta Cl⁻).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#cscl-ni-bcc
besedilo: »Pri bcc mora biti delec v središču enak delcem v ogliščih, da celico premaknemo za pol diagonale in dobimo isto sliko« -/
theorem cscl_ni_bcc : (∀ v : Tocka, Bcc v ↔ Bcc (v + (1, 1, 1))) ∧ ∀ v : Tocka, Sc v → Tel (v + (1, 1, 1)) ∧ ¬ Sc (v + (1, 1, 1)) := by
  constructor
  · rintro ⟨x, y, z⟩; simp only [Bcc, Sc, Tel, Prod.mk_add_mk, o1, e1]; exact or_comm
  · rintro ⟨x, y, z⟩ ⟨h1, h2, h3⟩
    simp only [Sc, Tel, Prod.mk_add_mk, o1, e1] at *
    exact ⟨⟨h1, h2, h3⟩, fun h => absurd h.1 (Int.not_odd_iff_even.2 h1)⟩

example := cscl_ni_bcc.2 (0, 2, 0) (by decide)

/-- Pogoste napake: v celici CsCl je ena formulska enota, mreža anionov je preprosta kubična (šest najbližjih istovrstnih ionov, ne osem kot v bcc).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#cscl-enota
besedilo: »mreža je preprosta kubična, $Z = 1$ formulska enota.« -/
theorem cscl_enota : Z Sc = 1 ∧ Z Tel = 1 ∧ KS Sc = 6 ∧ KS Bcc = 8 := ⟨z_sc, z_tel, k_sc, k_bcc⟩

/-- Povzetek: NaCl in CsCl.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#ioni-povzetek
besedilo: »NaCl: fcc anionov, kationi v oktaedrskih luknjah, $Z=4$, $a = 2(r_+ + r_-)$. CsCl: preprosta kubična, $Z=1$, $a\sqrt3 = 2(r_+ + r_-)$.« -/
theorem ioni_povzetek {a q s : ℝ} (ha : 0 < a) : (Z Fcc = 4 ∧ Z Okt = 4 ∧ (Razmik Okt a (q + s) ↔ a = 2 * (q + s))) ∧
    (Z Sc = 1 ∧ Z Tel = 1 ∧ (Razmik Tel a (q + s) ↔ a * √3 = 2 * (q + s))) := ⟨⟨z_fcc, z_okt, r_okt ha⟩, z_sc, z_tel, r_tel ha⟩

example := ioni_povzetek (a := 6) (q := 1) (s := 2) (by norm_num)

/-! ## Primera 1 in 2: kamacit -/

/-- Obrazca v Primeru 1.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer1-obrazca
besedilo: »$Z = 8 \cdot \tfrac18 + 1$, $\quad a\sqrt3 = 4r \Rightarrow r = \dfrac{a\sqrt3}{4}$« -/
theorem primer1_obrazca {a r : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * r)) : Z Bcc = 8 * (1 / 8) + 1 ∧ a * √3 = 4 * r ∧ r = a * √3 / 4 := by
  have := (bcc_celica ha h).2.2.2.2.2.1
  exact ⟨by rw [z_bcc]; norm_num, this, by linarith⟩

example := primer1_obrazca (r := 1) (by positivity) (bcc_je one_pos)

/-- Primer 1, korak 1: prispevek oglišč in središča.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer1-z
besedilo: »Oglišča prispevajo $8 \cdot \tfrac18 = 1$ atom, središče še enega: $Z = 2$.« -/
theorem primer1_z : Z Sc = 8 * (1 / 8) ∧ Z Sc = 1 ∧ Z Tel = 1 ∧ Z Bcc = Z Sc + Z Tel ∧ Z Bcc = 2 := by
  rw [z_sc, z_tel, z_bcc]; norm_num

/-- pomozno -/
theorem kam_je : Razmik Bcc 286.6 (2 * (286.6 * √3 / 4)) := (r_bcc (by norm_num)).2 (by ring)

/-- Primer 1, korak 2.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer1-stik
besedilo: »Atomi se dotikajo na telesni diagonali, zato vzamemo $a\sqrt3 = 4r$.« -/
theorem primer1_stik {r : ℝ} (h : Razmik Bcc 286.6 (2 * r)) : 286.6 * √3 = 4 * r := by linarith [(r_bcc (by norm_num)).1 h]

example := primer1_stik kam_je

/-- Primer 1, korak 3.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer1-polmer
besedilo: »$r = \dfrac{286{,}6\,\mathrm{pm} \cdot \sqrt3}{4} \approx 124{,}1\,\mathrm{pm}$.« -/
theorem primer1_polmer {r : ℝ} (h : Razmik Bcc 286.6 (2 * r)) : r = 286.6 * √3 / 4 ∧ |r - 124.1| < 0.05 := by
  have := primer1_stik h
  refine ⟨by linarith, ?_⟩
  rw [abs_lt]; constructor <;> linarith [s3.1, s3.2]

example := primer1_polmer kam_je

/-- Primer 1, odgovor.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer1-odgovor
besedilo: »v celici sta 2 atoma železa, polmer atoma je približno $124\,\mathrm{pm}$.« -/
theorem primer1_odgovor {r : ℝ} (h : Razmik Bcc 286.6 (2 * r)) : Z Bcc = 2 ∧ |r - 124| < 0.5 := by
  have := (abs_lt.1 (primer1_polmer h).2)
  refine ⟨z_bcc, ?_⟩
  rw [abs_lt]; constructor <;> linarith [this.1, this.2]

example := primer1_odgovor kam_je

/-- Primer 2, korak 1.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer2-pretvorba
besedilo: »Pretvorimo: $a = 286{,}6 \cdot 10^{-10}\,\mathrm{cm} = 2{,}866 \cdot 10^{-8}\,\mathrm{cm}$.« -/
theorem primer2_pretvorba : (286.6 * 10 ^ (-10 : ℤ) : ℝ) = 2.866 * 10 ^ (-8 : ℤ) := by norm_num

/-- Primer 2, korak 2.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer2-prostornina
besedilo: »Prostornina celice: $a^3 \approx 2{,}354 \cdot 10^{-23}\,\mathrm{cm^3}$.« -/
theorem primer2_prostornina : |((286.6 * 10 ^ (-10 : ℤ)) ^ 3 : ℝ) - 2.354 * 10 ^ (-23 : ℤ)| < 0.0005 * 10 ^ (-23 : ℤ) := by rw [abs_lt]; norm_num

/-- Primer 2, korak 3: Z je število atomov v celici bcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer2-masa
besedilo: »Masa v celici: $Z \cdot M = 2 \cdot 55{,}85 = 111{,}7\,\mathrm{g/mol}$.« -/
theorem primer2_masa : ((Z Bcc : ℚ) : ℝ) * 55.85 = 2 * 55.85 ∧ (2 * 55.85 : ℝ) = 111.7 := by rw [z_bcc]; norm_num

/-- Primer 2, korak 4.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer2-imenovalec
besedilo: »Imenovalec: $6{,}022 \cdot 2{,}354 \approx 14{,}18$ (potenci $10^{23}$ in $10^{-23}$ se pokrajšata).« -/
theorem primer2_imenovalec : |(6.022 * 2.354 : ℝ) - 14.18| < 0.005 ∧ (10 : ℝ) ^ (23 : ℤ) * 10 ^ (-23 : ℤ) = 1 := by
  refine ⟨by rw [abs_lt]; norm_num, by norm_num⟩

/-- Primer 2, korak 5.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer2-gostota
besedilo: »$\rho \approx \dfrac{111{,}7}{14{,}18}\,\mathrm{g/cm^3} \approx 7{,}88\,\mathrm{g/cm^3}$.« -/
theorem primer2_gostota : |(111.7 / 14.18 : ℝ) - 7.88| < 0.005 ∧ |ro 2 55.85 (286.6 * 10 ^ (-10 : ℤ)) - 7.88| < 0.005 := by
  rw [ro_pm (by norm_num)]; simp only [abs_lt]; norm_num

/-- Primer 2, odgovor: razlika do tabelirane gostote 7,87 je manjša od 0,02.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer2-odgovor
besedilo: »gostota je približno $7{,}88\,\mathrm{g/cm^3}$, kar se ujema s tabelirano gostoto železa ($7{,}87\,\mathrm{g/cm^3}$).« -/
theorem primer2_odgovor : |ro 2 55.85 (286.6 * 10 ^ (-10 : ℤ)) - 7.88| < 0.005 ∧ |ro 2 55.85 (286.6 * 10 ^ (-10 : ℤ)) - 7.87| < 0.02 := by
  rw [ro_pm (by norm_num)]; simp only [abs_lt]; norm_num

/-! ## Primer 3: halit

p je rob celice v pm, q polmer kationa; podatki: gostota 2,165, Z = 4, M = 58,44, polmer aniona 181, stik vzdolž roba. -/

/-- pomozno -/
theorem halit {p : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) :
    p ^ 3 = 4 * 58.44 / (6.022 * 2.165) * 10 ^ 7 ∧ 563.88 < p ∧ p < 563.89 := by
  rw [ro_pm hp, div_eq_iff (by positivity)] at h
  have e : p ^ 3 = 4 * 58.44 / (6.022 * 2.165) * 10 ^ 7 := by
    have : p ^ 3 = 4 * 58.44 / 6.022 * 10 ^ 7 / 2.165 := by rw [h]; field_simp
    rw [this]; norm_num
  refine ⟨e, lt_of_pow_lt_pow_left₀ 3 hp.le ?_, lt_of_pow_lt_pow_left₀ 3 (by norm_num) ?_⟩ <;> rw [e] <;> norm_num

/-- Rob, ki ustreza izmerjeni gostoti.
pomozno -/
noncomputable def robH : ℝ := (4 * 58.44 / (6.022 * 2.165) * 10 ^ 7) ^ (1 / 3 : ℝ)
/-- pomozno -/
theorem hp : 0 < robH := by unfold robH; positivity
/-- pomozno -/
theorem hg : ro 4 58.44 (robH * 10 ^ (-10 : ℤ)) = 2.165 := by
  have : robH ^ 3 = 4 * 58.44 / (6.022 * 2.165) * 10 ^ 7 := by
    unfold robH; rw [← Real.rpow_mul_natCast (by norm_num)]; norm_num
  rw [ro_pm hp, this]; norm_num
/-- pomozno -/
theorem hr : Razmik Okt robH (robH / 2 - 181 + 181) := (r_okt hp).2 (by ring)

/-- Obrazci v Primeru 3: rob iz gostote, stik in delež prostornine z dvema vrstama krogel (f₁ in f₂ sta deleža kationov in anionov).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-obrazci
besedilo: »$a^3 = \dfrac{Z \cdot M}{N_\mathrm{A} \cdot \rho}$, $\quad a = 2(r_+ + r_-)$, $\quad f = \dfrac{Z \cdot \tfrac43\pi (r_+^3 + r_-^3)}{a^3}$« -/
theorem primer3_obrazci {ρ Z M a q s f₁ f₂ : ℝ} (hρ : 0 < ρ) (ha : 0 < a) (h : ρ = ro Z M a) (hs : Razmik Okt a (q + s))
    (h1 : f₁ = zlog Z q a) (h2 : f₂ = zlog Z s a) :
    a ^ 3 = Z * M / (NA * ρ) ∧ a = 2 * (q + s) ∧ f₁ + f₂ = Z * (4 / 3) * π * (q ^ 3 + s ^ 3) / a ^ 3 := by
  have n : 0 < NA := by unfold NA; positivity
  refine ⟨?_, (r_okt ha).1 hs, by rw [h1, h2]; unfold zlog; ring⟩
  unfold ro at h
  rw [eq_div_iff (by positivity)] at h ⊢
  field_simp at h; linarith

example := primer3_obrazci (Z := 4) (M := 5) (a := 6) (q := 1) (s := 2) (by unfold ro NA; positivity) (by norm_num) rfl
  ((r_okt (by norm_num)).2 (by norm_num)) rfl rfl

/-- Primer 3, korak 1 (a = p·10⁻¹⁰ cm).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-kub
besedilo: »Obrnemo enačbo za gostoto: $a^3 = \dfrac{4 \cdot 58{,}44}{6{,}022 \cdot 10^{23} \cdot 2{,}165}\,\mathrm{cm^3} \approx 1{,}793 \cdot 10^{-22}\,\mathrm{cm^3}$.« -/
theorem primer3_kub {p : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) :
    (p * 10 ^ (-10 : ℤ)) ^ 3 = 4 * 58.44 / (6.022 * 10 ^ 23 * 2.165) ∧
      |(p * 10 ^ (-10 : ℤ)) ^ 3 - 1.793 * 10 ^ (-22 : ℤ)| < 0.0005 * 10 ^ (-22 : ℤ) := by
  have e : (p * 10 ^ (-10 : ℤ)) ^ 3 = 4 * 58.44 / (6.022 * 10 ^ 23 * 2.165) := by rw [mul_pow, (halit hp h).1]; norm_num
  refine ⟨e, ?_⟩
  rw [e, abs_lt]; norm_num

example := primer3_kub hp hg

/-- Primer 3, korak 2: rob v cm in pm.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-rob
besedilo: »Kubični koren: $a \approx 5{,}639 \cdot 10^{-8}\,\mathrm{cm} = 563{,}9\,\mathrm{pm}$.« -/
theorem primer3_rob {p : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) :
    |p * 10 ^ (-10 : ℤ) - 5.639 * 10 ^ (-8 : ℤ)| < 0.0005 * 10 ^ (-8 : ℤ) ∧ |p - 563.9| < 0.05 := by
  obtain ⟨-, h1, h2⟩ := halit hp h
  norm_num
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

example := primer3_rob hp hg

/-- pomozno -/
theorem halit_q {p q : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) : 100.94 < q ∧ q < 100.945 := by
  obtain ⟨-, h1, h2⟩ := halit hp h
  have := (r_okt hp).1 s
  constructor <;> linarith

/-- Primer 3, korak 3.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-vsota
besedilo: »Ioni se dotikajo vzdolž roba, zato $r_+ + r_- = \dfrac{a}{2} \approx 281{,}9\,\mathrm{pm}$.« -/
theorem primer3_vsota {p q : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) :
    q + 181 = p / 2 ∧ |q + 181 - 281.9| < 0.05 := by
  have := (r_okt hp).1 s
  have k := halit_q hp h s
  refine ⟨by linarith, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := primer3_vsota hp hg hr

/-- Primer 3, korak 4.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-kation
besedilo: »$r_+ = 281{,}9\,\mathrm{pm} - 181\,\mathrm{pm} = 100{,}9\,\mathrm{pm}$.« -/
theorem primer3_kation {p q : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) :
    (281.9 - 181 : ℝ) = 100.9 ∧ |q - 100.9| < 0.05 := by
  have k := halit_q hp h s
  refine ⟨by norm_num, ?_⟩
  rw [abs_lt]; constructor <;> linarith

example := primer3_kation hp hg hr

/-- Primer 3, korak 5: razmerje med mejama; šest anionov se ne prekriva, osem bi se.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-razmerje
besedilo: »Razmerje: $\dfrac{r_+}{r_-} \approx \dfrac{101}{181} \approx 0{,}56$; leži med $0{,}414$ in $0{,}732$.« -/
theorem primer3_razmerje {p q : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) :
    |(101 / 181 : ℝ) - 0.56| < 0.005 ∧ |q / 181 - 0.56| < 0.005 ∧ √2 - 1 < q / 181 ∧ q / 181 < √3 - 1 ∧ Sega okta 1 q 181 ∧ ¬ Sega kocka 3 q 181 := by
  have k := halit_q hp h s
  have a : √2 - 1 < q / 181 := by linarith [s2.2]
  have b : q / 181 < √3 - 1 := by linarith [s3.1]
  refine ⟨by rw [abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith, a, b, (m6 (by linarith) (by norm_num)).1.2 a.le, fun g => ?_⟩
  exact absurd ((m8 (by linarith) (by norm_num)).1.1 g) (not_le.2 b)

example := primer3_razmerje hp hg hr

/-- Primer 3, korak 6: z zaokroženimi in z nezaokroženimi podatki.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-zlog
besedilo: »Gostota zloga: v celici so 4 kationi in 4 anioni, $f = \dfrac{4 \cdot \tfrac43\pi\,(100{,}9^3 + 181^3)}{563{,}9^3} \approx 0{,}650$.« -/
theorem primer3_zlog {p q : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) :
    |4 * (4 / 3) * π * (100.9 ^ 3 + 181 ^ 3) / 563.9 ^ 3 - 0.650| < 0.0005 ∧ |zlog 4 q p + zlog 4 181 p - 0.650| < 0.0005 := by
  have p1 := pi_gt_d4; have p2 := pi_lt_d4
  obtain ⟨k1, k2⟩ := halit_q hp h s
  have e : zlog 4 q p + zlog 4 181 p = 16 / 3 * (6.022 * 2.165) / (4 * 58.44 * 10 ^ 7) * (π * (q ^ 3 + 181 ^ 3)) := by
    unfold zlog; rw [(halit hp h).1]; norm_num; ring
  have l : (100.94 : ℝ) ^ 3 < q ^ 3 := pow_lt_pow_left₀ k1 (by norm_num) (by norm_num)
  have u : q ^ 3 < (100.945 : ℝ) ^ 3 := pow_lt_pow_left₀ k2 (by linarith) (by norm_num)
  norm_num at l u
  have a1 : (3.1415 : ℝ) * 6958000 < π * (q ^ 3 + 181 ^ 3) := mul_lt_mul'' p1 (by norm_num; linarith) (by norm_num) (by norm_num)
  have a2 : π * (q ^ 3 + 181 ^ 3) < (3.1416 : ℝ) * 6958500 := mul_lt_mul'' p2 (by norm_num; linarith) pi_pos.le (by norm_num; linarith)
  constructor
  · rw [abs_lt]; norm_num; constructor <;> linarith
  · rw [e, abs_lt]; norm_num at a1 a2 ⊢; constructor <;> linarith

example := primer3_zlog hp hg hr

/-- Primer 3, korak 7: luknja med dotikajočimi se anioni ima polmer (√2 − 1)·181 ≈ 75, kation je večji; sosednja aniona (najkrajša razdalja v fcc) sta
narazen a/√2 ≈ 398,7, več kot 362.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-razmaknjeni
besedilo: »kation je večji od oktaedrske luknje ($0{,}414 \cdot 181\,\mathrm{pm} \approx 75\,\mathrm{pm}$), zato anione razmakne. Razdalja med sosednjima $\mathrm{Cl^-}$ je pol ploskovne diagonale, $\dfrac{a}{\sqrt2} \approx 398{,}7\,\mathrm{pm}$, več kot $2r_- = 362\,\mathrm{pm}$: anioni se ne dotikajo.« -/
theorem primer3_razmaknjeni {p q D : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) (hD : Razmik Fcc p D) :
    |0.414 * 181 - 75| < (0.5 : ℝ) ∧ (√2 - 1) * 181 < q ∧ D = p * √2 / 2 ∧ D = p / √2 ∧ |D - 398.7| < 0.05 ∧ (2 * 181 : ℝ) = 362 ∧ 362 < D := by
  obtain ⟨k1, k2⟩ := halit_q hp h s
  obtain ⟨-, h1, h2⟩ := halit hp h
  obtain ⟨a, b⟩ := s2
  have e : D = p * √2 / 2 := by linarith [(r_fcc hp).1 hD]
  have t : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have l : 398.7 - 0.05 < D := by rw [e]; nlinarith
  have u : D < 398.7 + 0.05 := by rw [e]; nlinarith
  refine ⟨by rw [abs_lt]; norm_num, by linarith, e, ?_, by rw [abs_lt]; constructor <;> linarith, by norm_num, by linarith⟩
  rw [e, eq_div_iff (by linarith)]; linear_combination p / 2 * t

example := primer3_razmaknjeni (D := robH * √2 / 2) hp hg hr ((r_fcc hp).2 (by ring))

/-- Primer 3, odgovor.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer3-odgovor
besedilo: »$a \approx 564\,\mathrm{pm}$, $r(\mathrm{Na^+}) \approx 101\,\mathrm{pm}$; razmerje $0{,}56$ res ustreza KŠ 6. Ioni zasedajo $65\,\%$ prostornine« -/
theorem primer3_odgovor {p q : ℝ} (hp : 0 < p) (h : ro 4 58.44 (p * 10 ^ (-10 : ℤ)) = 2.165) (s : Razmik Okt p (q + 181)) :
    |p - 564| < 0.5 ∧ |q - 101| < 0.5 ∧ |q / 181 - 0.56| < 0.005 ∧ (Sega okta 1 q 181 ∧ ¬ Sega kocka 3 q 181) ∧
      |zlog 4 q p + zlog 4 181 p - 65 / 100| < 0.5 / 100 := by
  obtain ⟨-, h1, h2⟩ := halit hp h
  obtain ⟨k1, k2⟩ := halit_q hp h s
  have r := primer3_razmerje hp h s
  have z := abs_lt.1 (primer3_zlog hp h s).2
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, r.2.1, r.2.2.2.2, ?_⟩
  rw [abs_lt]; constructor <;> linarith [z.1, z.2]

example := primer3_odgovor hp hg hr

/-! ## Primer 4: CsCl -/

/-- pomozno -/
theorem cs {q : ℝ} (h : Razmik Tel 412.3 (q + 181)) : q + 181 = 412.3 * √3 / 2 ∧ 176.05 < q ∧ q < 176.07 := by
  have := (r_tel (by norm_num)).1 h
  refine ⟨by linarith, ?_, ?_⟩ <;> linarith [s3.1, s3.2]

/-- Obrazec v Primeru 4: iz roba in enega polmera sledi drugi.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer4-obrazec
besedilo: »$a\sqrt3 = 2(r_+ + r_-)$« -/
theorem primer4_obrazec {a q s : ℝ} (ha : 0 < a) : (Razmik Tel a (q + s) ↔ a * √3 = 2 * (q + s)) ∧ (Razmik Tel a (q + s) ↔ q = a * √3 / 2 - s) := by
  refine ⟨r_tel ha, ?_⟩
  rw [r_tel ha]; constructor <;> intro h <;> linarith

example := primer4_obrazec (a := 4) (q := 1) (s := 2) (by norm_num)

/-- Primer 4, korak 2.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer4-vsota
besedilo: »$r_+ + r_- = \dfrac{a\sqrt3}{2} \approx 357{,}1\,\mathrm{pm}$.« -/
theorem primer4_vsota {q : ℝ} (h : Razmik Tel 412.3 (q + 181)) : q + 181 = 412.3 * √3 / 2 ∧ |q + 181 - 357.1| < 0.05 := by
  obtain ⟨e, a, b⟩ := cs h
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith⟩

example := primer4_vsota (tel_je (by norm_num))

/-- Premisli po Primeru 4: razmerje presega √3 − 1 ≈ 0,732, zato se tudi osem anionov ne prekriva.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#primer4-cezij
besedilo: »$r_+ \approx 357{,}1 - 181 = 176\,\mathrm{pm}$, razmerje $\approx 0{,}97$. To je nad $0{,}732$, zato KŠ 8 ustreza.« -/
theorem primer4_cezij {q : ℝ} (h : Razmik Tel 412.3 (q + 181)) :
    |q - 176| < 0.5 ∧ |q / 181 - 0.97| < 0.005 ∧ 0.732 < q / 181 ∧ √3 - 1 < q / 181 ∧ Sega kocka 3 q 181 := by
  obtain ⟨-, a, b⟩ := cs h
  have k : √3 - 1 < q / 181 := by linarith [s3.2]
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [abs_lt]; constructor <;> linarith, by linarith, k,
    (m8 (by linarith) (by norm_num)).1.2 k.le⟩

example := primer4_cezij (tel_je (by norm_num))

/-! ## Naloga 1: krom -/

/-- pomozno -/
theorem krb {a : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * 124.9)) : a = 4 * 124.9 / √3 ∧ 288.442 < a ∧ a < 288.446 := by
  have e := (r_bcc ha).1 h
  obtain ⟨p, q⟩ := s3
  have s : 0 < √3 := by linarith
  have k : a = 4 * 124.9 / √3 := by rw [eq_div_iff s.ne']; linarith
  refine ⟨k, ?_, ?_⟩ <;> rw [k]
  · rw [lt_div_iff₀ s]; linarith
  · rw [div_lt_iff₀ s]; linarith

/-- pomozno -/
theorem krb3 {a : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * 124.9)) : 23997500 < a ^ 3 ∧ a ^ 3 < 23999500 := by
  obtain ⟨-, l, u⟩ := krb ha h
  have l3 := pow_lt_pow_left₀ l (by norm_num) (n := 3) (by norm_num)
  have u3 := pow_lt_pow_left₀ u ha.le (n := 3) (by norm_num)
  norm_num at l3 u3; constructor <;> linarith

/-- Naloga 1, korak 1 (a v pm, prostornina v cm³).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-bcc
besedilo: »Če je bcc: $a = \dfrac{4r}{\sqrt3} = \dfrac{4 \cdot 124{,}9\,\mathrm{pm}}{\sqrt3} \approx 288{,}4\,\mathrm{pm}$, $a^3 \approx 2{,}400 \cdot 10^{-23}\,\mathrm{cm^3}$.« -/
theorem naloga1_bcc {a : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * 124.9)) : a = 4 * 124.9 / √3 ∧ |a - 288.4| < 0.05 ∧
    |(a * 10 ^ (-10 : ℤ)) ^ 3 - 2.400 * 10 ^ (-23 : ℤ)| < 0.0005 * 10 ^ (-23 : ℤ) := by
  obtain ⟨e, l, u⟩ := krb ha h
  obtain ⟨l3, u3⟩ := krb3 ha h
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [mul_pow, abs_lt]; norm_num; constructor <;> linarith

example := naloga1_bcc (by positivity) (bcc_je (by norm_num))

/-- Naloga 1, korak 2.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-gostota-bcc
besedilo: »$\rho_\text{bcc} = \dfrac{2 \cdot 52{,}00\,\mathrm{g/mol}}{6{,}022 \cdot 10^{23}\,\mathrm{mol^{-1}} \cdot 2{,}400 \cdot 10^{-23}\,\mathrm{cm^3}} \approx 7{,}20\,\mathrm{g/cm^3}$.« -/
theorem naloga1_gostota_bcc {a : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * 124.9)) :
    |2 * 52.00 / (6.022 * 10 ^ 23 * (2.400 * 10 ^ (-23 : ℤ))) - 7.20| < (0.005 : ℝ) ∧ |ro 2 52.00 (a * 10 ^ (-10 : ℤ)) - 7.20| < 0.005 := by
  obtain ⟨l3, u3⟩ := krb3 ha h
  have p : 0 < a ^ 3 := by positivity
  refine ⟨by rw [abs_lt]; norm_num, ?_⟩
  rw [ro_pm ha, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
  norm_num; constructor <;> linarith

example := naloga1_gostota_bcc (by positivity) (bcc_je (by norm_num))

/-- pomozno -/
theorem krf {a : ℝ} (ha : 0 < a) (h : Razmik Fcc a (2 * 124.9)) : a = 2 * √2 * 124.9 ∧ 353.268 < a ∧ a < 353.274 := by
  have e := (r_fcc ha).1 h
  have t : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have k : a = 2 * √2 * 124.9 := by
    have : a * √2 ^ 2 = 2 * (2 * 124.9) * √2 := by linear_combination √2 * e
    rw [t] at this; linarith
  refine ⟨k, ?_, ?_⟩ <;> rw [k] <;> linarith [s2.1, s2.2]

/-- Naloga 1, korak 3.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-fcc
besedilo: »Če je fcc: $a = 2\sqrt2\,r \approx 353{,}3\,\mathrm{pm}$, $a^3 \approx 4{,}409 \cdot 10^{-23}\,\mathrm{cm^3}$, $\rho_\text{fcc} = \dfrac{4 \cdot 52{,}00}{6{,}022 \cdot 4{,}409}\,\mathrm{g/cm^3} \approx 7{,}83\,\mathrm{g/cm^3}$.« -/
theorem naloga1_fcc {a : ℝ} (ha : 0 < a) (h : Razmik Fcc a (2 * 124.9)) : a = 2 * √2 * 124.9 ∧ |a - 353.3| < 0.05 ∧
    |(a * 10 ^ (-10 : ℤ)) ^ 3 - 4.409 * 10 ^ (-23 : ℤ)| < 0.0005 * 10 ^ (-23 : ℤ) ∧ |4 * 52.00 / (6.022 * 4.409) - 7.83| < (0.005 : ℝ) ∧
      |ro 4 52.00 (a * 10 ^ (-10 : ℤ)) - 7.83| < 0.005 := by
  obtain ⟨e, l, u⟩ := krf ha h
  have l3 := pow_lt_pow_left₀ l (by norm_num) (n := 3) (by norm_num)
  have u3 := pow_lt_pow_left₀ u ha.le (n := 3) (by norm_num)
  have p : 0 < a ^ 3 := by positivity
  norm_num at l3 u3
  refine ⟨e, by rw [abs_lt]; constructor <;> linarith, ?_, by rw [abs_lt]; norm_num, ?_⟩
  · rw [mul_pow, abs_lt]; norm_num; constructor <;> linarith
  · rw [ro_pm ha, abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ p, div_lt_iff₀ p]
    norm_num; constructor <;> linarith

example := naloga1_fcc (by positivity) (fcc_je (by norm_num))

/-- Naloga 1, korak 4: izračun za bcc se od izmerjene gostote razlikuje za manj kot 0,02, za fcc za več kot 0,6; Z iz izmerjene gostote je 2,00.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-odlocitev
besedilo: »Izmerjeni $7{,}19\,\mathrm{g/cm^3}$ se ujema z bcc; kontrola: $Z = \dfrac{\rho N_\mathrm{A} a^3}{M} \approx 2{,}00$.« -/
theorem naloga1_odlocitev {a b : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * 124.9)) (hb : 0 < b) (h' : Razmik Fcc b (2 * 124.9)) :
    |ro 2 52.00 (a * 10 ^ (-10 : ℤ)) - 7.19| < 0.02 ∧ 0.6 < |ro 4 52.00 (b * 10 ^ (-10 : ℤ)) - 7.19| ∧
      |7.19 * NA * (a * 10 ^ (-10 : ℤ)) ^ 3 / 52.00 - 2.00| < 0.005 := by
  have x := abs_lt.1 (naloga1_gostota_bcc ha h).2
  have y := abs_lt.1 (naloga1_fcc hb h').2.2.2.2
  obtain ⟨l3, u3⟩ := krb3 ha h
  refine ⟨by rw [abs_lt]; constructor <;> linarith [x.1, x.2], lt_of_lt_of_le ?_ (le_abs_self _), ?_⟩
  · linarith [y.1]
  · unfold NA; rw [mul_pow, abs_lt]; norm_num; constructor <;> linarith

example := naloga1_odlocitev (by positivity) (bcc_je (by norm_num)) (by positivity) (fcc_je (by norm_num))

/-- Naloga 1, korak 5: z zaokroženim robom 288,4 pm iz koraka 1 (z nezaokroženim je 203,96).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-razmik
besedilo: »Razmik ravnin: $d_{110} = \dfrac{a}{\sqrt{1^2 + 1^2 + 0^2}} = \dfrac{288{,}4\,\mathrm{pm}}{\sqrt2} \approx 203{,}9\,\mathrm{pm}$.« -/
theorem naloga1_razmik {d : ℝ} (hd : IsLeast {d : ℝ | ∃ x y z : ℝ, 1 * x + 1 * y + 0 * z = 288.4 ∧ d = √(x ^ 2 + y ^ 2 + z ^ 2)} d) :
    d = 288.4 / √(1 ^ 2 + 1 ^ 2 + 0 ^ 2) ∧ d = 288.4 / √2 ∧ |d - 203.9| < 0.05 := by
  have e := hd.unique (razmik_ravnin (h := 1) (k := 1) (l := 0) (a := 288.4) (by norm_num) (by norm_num))
  have e' : d = 288.4 / √2 := by rw [e]; norm_num
  have s : 0 < √2 := by linarith [s2.1]
  refine ⟨e, e', ?_⟩
  rw [e', abs_lt, lt_sub_iff_add_lt, sub_lt_iff_lt_add, lt_div_iff₀ s, div_lt_iff₀ s]
  constructor <;> linarith [s2.1, s2.2]

example := naloga1_razmik (razmik_ravnin (h := 1) (k := 1) (l := 0) (a := 288.4) (by norm_num) (by norm_num))

/-- pomozno -/
theorem krk {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 90) (b : 1 * 154.06 = 2 * 203.9 * sin (st θ)) :
    sin (st θ) = 154.06 / (2 * 203.9) ∧ 22.195 < θ ∧ θ < 22.205 := by
  have e : sin (st θ) = 154.06 / (2 * 203.9) := by rw [eq_div_iff (by norm_num)]; linarith
  have a := abs_le.1 (sin_stopinj 22.195 _ rfl (by norm_num) (by norm_num))
  have c := abs_le.1 (sin_stopinj 22.205 _ rfl (by norm_num) (by norm_num))
  refine ⟨e, kot h0 h1 e (by norm_num) (by norm_num) ?_ ?_⟩
  · have := a.2; rw [st]; norm_num at this ⊢; linarith
  · have := c.1; rw [st]; norm_num at this ⊢; linarith

/-- Naloga 1, korak 6 (Bragg za n = 1, z zaokroženim d = 203,9; kot v stopinjah).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-bragg
besedilo: »Bragg za $n = 1$: $\sin\theta = \dfrac{\lambda}{2d} = \dfrac{154{,}06\,\mathrm{pm}}{2 \cdot 203{,}9\,\mathrm{pm}} \approx 0{,}3778$, $\theta \approx 22{,}20^\circ$.« -/
theorem naloga1_bragg {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 90) (b : 1 * 154.06 = 2 * 203.9 * sin (st θ)) :
    sin (st θ) = 154.06 / (2 * 203.9) ∧ |sin (st θ) - 0.3778| < 0.00005 ∧ |θ - 22.20| < 0.005 := by
  obtain ⟨e, l, u⟩ := krk h0 h1 b
  refine ⟨e, by rw [e, abs_lt]; norm_num, by rw [abs_lt]; constructor <;> linarith⟩

example := naloga1_bragg kotB_je.1 kotB_je.2.1 kotB_je.2.2

/-- Naloga 1, odgovor.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga1-odgovor
besedilo: »uklon $(110)$ je pri $2\theta \approx 44{,}4^\circ$.« -/
theorem naloga1_odgovor {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 90) (b : 1 * 154.06 = 2 * 203.9 * sin (st θ)) : |2 * θ - 44.4| < 0.05 := by
  obtain ⟨-, l, u⟩ := krk h0 h1 b
  rw [abs_lt]; constructor <;> linarith

example := naloga1_odgovor kotB_je.1 kotB_je.2.1 kotB_je.2.2

/-! ## Naloga 2: pravilo razmerja polmerov -/

/-- Naloga 2, korak 3.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga2-meja
besedilo: »Diagonala kvadrata gre skozi kation: $2r_- \cdot \sqrt2 = 2(r_+ + r_-)$, zato $r_+ = (\sqrt2 - 1)\,r_-$ in meja je $r_+/r_- = \sqrt2 - 1 \approx 0{,}414$.« -/
theorem naloga2_meja {q s : ℝ} (hq : 0 < q) (hs : 0 < s) (h : Meja okta 1 q s) :
    2 * s * √2 = 2 * (q + s) ∧ q = (√2 - 1) * s ∧ q / s = √2 - 1 ∧ |√2 - 1 - 0.414| < 0.0005 := by
  have e := (m6 hq hs).2.1 h
  have e' := e; rw [div_eq_iff hs.ne'] at e'
  exact ⟨by linarith, e', e, by rw [abs_lt]; constructor <;> linarith [s2.1, s2.2]⟩

/-- pomozno -/
theorem okta_je : Meja okta 1 (√2 - 1) 1 := (m6 (by linarith [s2.1]) one_pos).2.2 (by rw [div_one])

example := naloga2_meja (by linarith [s2.1]) one_pos okta_je

/-- pomozno -/
theorem sol : √(3 / 2) - 1 < (63 / 180 : ℝ) ∧ (63 / 180 : ℝ) < √2 - 1 := by constructor <;> linarith [s2.1, s32.2]

/-- Naloga 2, korak 4: v oktaedru bi se anioni ob stiku s kationom prekrivali.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga2-sol
besedilo: »Za dano sol: $\dfrac{63\,\mathrm{pm}}{180\,\mathrm{pm}} = 0{,}35 < 0{,}414$. Kation bi v oktaedrski luknji ne dosegel vseh šestih anionov.« -/
theorem naloga2_sol : (63 / 180 : ℝ) = 0.35 ∧ (0.35 : ℝ) < 0.414 ∧ ¬ Sega okta 1 63 180 := by
  refine ⟨by norm_num, by norm_num, fun h => ?_⟩
  exact absurd ((m6 (by norm_num) (by norm_num)).1.1 h) (not_le.2 sol.2)

/-- Naloga 2, korak 5: štirje anioni se ne prekrivajo, šest bi se.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga2-ks4
besedilo: »Ker je $0{,}35$ med $0{,}225$ in $0{,}414$, model napove KŠ 4 (kation v tetraedrskih luknjah, npr. tip sfalerita), ne NaCl.« -/
theorem naloga2_ks4 : √(3 / 2) - 1 < (0.35 : ℝ) ∧ (0.35 : ℝ) < √2 - 1 ∧ Sega tetra 3 63 180 ∧ ¬ Sega okta 1 63 180 := by
  have := sol
  norm_num at this ⊢
  exact ⟨this.1, this.2, (m4 (by norm_num) (by norm_num)).1.2 (by norm_num; linarith), naloga2_sol.2.2⟩

/-- Naloga 2, korak 6.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga2-luknje
besedilo: »Luknje: v celici fcc ($Z = 4$) so oktaedrske v središču ($1$) in na sredinah $12$ robov, vsaka deljena s štirimi celicami: $1 + 12 \cdot \tfrac14 = 4$, torej ena luknja na atom.« -/
theorem naloga2_luknje : stevilo Okt 3 = 1 ∧ stevilo Okt 1 = 12 ∧ Z Okt = 1 + 12 * (1 / 4) ∧ Z Okt = 4 ∧ Z Okt / Z Fcc = 1 := by
  refine ⟨by decide +kernel, by decide +kernel, by rw [z_okt]; norm_num, z_okt, by rw [z_okt, z_fcc]; norm_num⟩

/-- Naloga 2, odgovor.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#naloga2-odgovor
besedilo: »meja za KŠ 6 je $\sqrt2 - 1 \approx 0{,}414$« -/
theorem naloga2_odgovor {q s : ℝ} (hq : 0 < q) (hs : 0 < s) : (Sega okta 1 q s ↔ √2 - 1 ≤ q / s) ∧ |√2 - 1 - 0.414| < 0.0005 :=
  ⟨(m6 hq hs).1, by rw [abs_lt]; constructor <;> linarith [s2.1, s2.2]⟩

example := naloga2_odgovor (q := 63) (s := 180) (by norm_num) (by norm_num)

/-! ## Drugače -/

/-- Na sliki: diagonala ploskve in telesna diagonala (iz pravokotnika a × a√2).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#diagonali
besedilo: »diagonala pa je $a\sqrt2$. Pri bcc isto naredi v prerezu skozi telesno diagonalo: pravokotnik s stranicama $a$ in $a\sqrt2$, njegova diagonala je $a\sqrt3$.« -/
theorem diagonali {a : ℝ} (ha : 0 < a) : √(a ^ 2 + a ^ 2) = a * √2 ∧ √(a ^ 2 + (a * √2) ^ 2) = a * √3 := by
  have t : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  constructor
  · rw [show a ^ 2 + a ^ 2 = a ^ 2 * 2 by ring, Real.sqrt_mul (by positivity), Real.sqrt_sq ha.le]
  · rw [mul_pow, t, show a ^ 2 + a ^ 2 * 2 = a ^ 2 * 3 by ring, Real.sqrt_mul (by positivity), Real.sqrt_sq ha.le]

example := diagonali (a := 2) (by norm_num)

/-- Uporaba v stroki: krogla v oktaedrski luknji (sredina roba) med ogliščema sega do atoma s polmerom r: polmer je a/2 − r.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#luknje-jeklo
besedilo: »polmer $0{,}414\,r$ proti $0{,}155\,r$ v bcc« -/
theorem luknje_jeklo {a b r : ℝ} (ha : 0 < a) (hb : 0 < b) (hr : 0 < r) (h : Razmik Fcc a (2 * r)) (h' : Razmik Bcc b (2 * r)) :
    |(a / 2 - r) / r - 0.414| < 0.0005 ∧ |(b / 2 - r) / r - 0.155| < 0.0005 := by
  have e := (r_fcc ha).1 h
  have e' := (r_bcc hb).1 h'
  have t : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have t' : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have k : a = 2 * √2 * r := by have : a * √2 ^ 2 = 2 * (2 * r) * √2 := by linear_combination √2 * e
                                rw [t] at this; linarith
  have k' : b = 4 / 3 * √3 * r := by have : b * √3 ^ 2 = 2 * (2 * r) * √3 := by linear_combination √3 * e'
                                     rw [t'] at this; linarith
  constructor
  · rw [show (a / 2 - r) / r = √2 - 1 by rw [k]; field_simp, abs_lt]; constructor <;> linarith [s2.1, s2.2]
  · rw [show (b / 2 - r) / r = 2 / 3 * √3 - 1 by rw [k']; field_simp; ring, abs_lt]; constructor <;> linarith [s3.1, s3.2]

example := luknje_jeklo (by positivity) (by positivity) one_pos (fcc_je one_pos) (bcc_je one_pos)

/-- Idealni hcp: atom na višini h nad središčem (težiščem) enakostraničnega trikotnika s stranico a je od vseh oglišč oddaljen a; razdalja med plastema A je c = 2h.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#hcp
besedilo: »Višina tetraedra je $a\sqrt{2/3}$, razmik med plastema A je dvakratna višina, zato $c/a = 2\sqrt{2/3} = \sqrt{8/3} \approx 1{,}633$.« -/
theorem hcp {a h c : ℝ} (ha : 0 < a) (hh : 0 < h) (h1 : (a / 2) ^ 2 + (a * √3 / 6) ^ 2 + h ^ 2 = a ^ 2) (hc : c = 2 * h) :
    h = a * √(2 / 3) ∧ c / a = 2 * √(2 / 3) ∧ 2 * √(2 / 3) = √(8 / 3) ∧ |√(8 / 3) - 1.633| < 0.0005 := by
  have t : √3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have e : h ^ 2 = a ^ 2 * (2 / 3) := by linear_combination h1 - a ^ 2 / 36 * t
  have e' : h = a * √(2 / 3) := by rw [← Real.sqrt_sq hh.le, e, Real.sqrt_mul (by positivity), Real.sqrt_sq ha.le]
  refine ⟨e', by rw [hc, e']; field_simp, ?_, ?_⟩
  · rw [show (8 / 3 : ℝ) = 2 ^ 2 * (2 / 3) by norm_num, Real.sqrt_mul (by norm_num), Real.sqrt_sq (by norm_num)]
  · have l : 1.6325 < √(8 / 3) := Real.lt_sqrt_of_sq_lt (by norm_num)
    have u : √(8 / 3) < 1.6335 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
    rw [abs_lt]; constructor <;> linarith

example := hcp (a := 1) (h := √(2 / 3)) one_pos (by positivity)
  (by rw [Real.sq_sqrt (by norm_num), show (1 * √3 / 6) ^ 2 = √3 ^ 2 / 36 by ring, Real.sq_sqrt (by norm_num)]; norm_num) rfl

/-- Izbirno pravilo za bcc: val, sipan na sredinskem atomu (½, ½, ½), ima glede na oglišče razliko faz 2π(h/2 + k/2 + l/2); pri lihi vsoti h + k + l se
valova izničita, pri sodi ne.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#izbirno-bcc
besedilo: »Pri bcc se odboji z lihim $h + k + l$ izničijo, ker sredinski atom leži na pol poti med ravninami in sipa v protifazi.« -/
theorem izbirno_bcc (h k l : ℤ) : Odd (h + k + l) ↔ ∀ t : ℝ, cos t + cos (t + 2 * π * (h * (1 / 2) + k * (1 / 2) + l * (1 / 2))) = 0 := by
  rw [show 2 * π * ((h : ℝ) * (1 / 2) + k * (1 / 2) + l * (1 / 2)) = π * ((h + k + l : ℤ) : ℝ) by push_cast; ring]
  generalize h + k + l = n
  constructor
  · rintro ⟨k, rfl⟩ t
    rw [show t + π * ((2 * k + 1 : ℤ) : ℝ) = t + π + k * (2 * π) by push_cast; ring, cos_add_int_mul_two_pi, cos_add_pi]; ring
  · intro h
    by_contra g
    obtain ⟨k, rfl⟩ := Int.not_odd_iff_even.1 g
    have := h 0
    rw [show 0 + π * ((k + k : ℤ) : ℝ) = 0 + k * (2 * π) by push_cast; ring, cos_add_int_mul_two_pi, cos_zero] at this
    norm_num at this

/-! ## Preveri se -/

/-- Kviz 1: narisanih je 14 krogel, celici pripadajo 4.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-14
besedilo: »14 je število narisanih krogel. Oglišča in ploskve si celica deli s sosedi, zato je $Z = 4$.« -/
theorem kviz_14 : stevilo Fcc 0 + stevilo Fcc 2 = 14 ∧ Z Fcc = 4 := ⟨by decide +kernel, z_fcc⟩

/-- Kviz 1: KŠ 6 in f ≈ 0,52 ima sc (stik vzdolž roba).
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-sc
besedilo: »KŠ 6 in $f = 0{,}52$ sodita k preprosti kubični celici, kjer se atomi dotikajo le vzdolž robov.« -/
theorem kviz_sc {a r : ℝ} (ha : 0 < a) (h : Razmik Sc a (2 * r)) : KS Sc = 6 ∧ |zlog 1 r a - 0.52| < 0.005 ∧ a = 2 * r := by
  have e := ((zlog_izpeljava ha).2.1 h).2
  have := abs_lt.1 f_meje.1
  refine ⟨k_sc, ?_, ((r_sc ha).1 h).symm⟩
  rw [e, abs_lt]; constructor <;> linarith [this.1, this.2]

example := kviz_sc (a := 2) (r := 1) (by norm_num) ((r_sc (by norm_num)).2 (by norm_num))

/-- Kviz 1: pravilni odgovor.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-fcc
besedilo: »fcc: $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$ atomi, vsak ima 12 najbližjih sosedov, zasedenega je $74\,\%$ prostora.« -/
theorem kviz_fcc {a r : ℝ} (ha : 0 < a) (h : Razmik Fcc a (2 * r)) :
    Z Fcc = 8 * (1 / 8) + 6 * (1 / 2) ∧ Z Fcc = 4 ∧ KS Fcc = 12 ∧ |zlog 4 r a - 74 / 100| < 0.5 / 100 := by
  have e := ((zlog_izpeljava ha).1 h).2.2.2
  have := abs_lt.1 f_meje.2.2
  refine ⟨by rw [z_fcc]; norm_num, z_fcc, k_fcc, ?_⟩
  rw [e, abs_lt]; constructor <;> linarith [this.1, this.2]

example := kviz_fcc (r := 1) (by positivity) (fcc_je one_pos)

/-- Kviz 2: prazen del v bcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-prazno
besedilo: »Za bcc je $f \approx 0{,}68$, prazen je torej $1 - 0{,}68 = 0{,}32$, približno tretjina prostora.« -/
theorem kviz_prazno {a r : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * r)) :
    |zlog 2 r a - 0.68| < 0.005 ∧ (1 - 0.68 : ℝ) = 0.32 ∧ |1 - zlog 2 r a - 0.32| < 0.005 ∧ |1 - zlog 2 r a - 1 / 3| < 0.02 := by
  have e := ((zlog_izpeljava ha).2.2 h).2
  have := abs_lt.1 f_meje.2.1
  rw [e]
  refine ⟨?_, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith [this.1, this.2]

example := kviz_prazno (r := 1) (by positivity) (bcc_je one_pos)

/-- Kviz 3: a = 2r pri sc, a = 4r/√3 > 2r pri bcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-rob
besedilo: »$a = 2r$ velja za preprosto kubično celico, kjer se oglišča **dotikajo**. Pri bcc je $a = 4r/\sqrt3 > 2r$.« -/
theorem kviz_rob {a r : ℝ} (ha : 0 < a) (hr : 0 < r) : (Razmik Sc a (2 * r) ↔ a = 2 * r) ∧ (Razmik Bcc a (2 * r) ↔ a = 4 * r / √3) ∧ 4 * r / √3 > 2 * r := by
  have s : 0 < √3 := by linarith [s3.1]
  refine ⟨by rw [r_sc ha, eq_comm], ?_, ?_⟩
  · rw [r_bcc ha, eq_div_iff s.ne']; constructor <;> intro h <;> linarith
  · rw [gt_iff_lt, lt_div_iff₀ s]; nlinarith [s3.2]

example := kviz_rob (a := 2) (r := 1) (by norm_num) (by norm_num)

/-- Kviz 3: razdalja oglišč je večja od premera, ker je √3 < 2.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-oglisca
besedilo: »Na telesni diagonali ležijo polmer, premer in polmer: $a\sqrt3 = 4r$. Zato je $a > 2r$ in oglišča se ne dotikajo.« -/
theorem kviz_oglisca {a r : ℝ} (ha : 0 < a) (h : Razmik Bcc a (2 * r)) : r + 2 * r + r = a * √3 ∧ a * √3 = 4 * r ∧ a > 2 * r := by
  obtain ⟨h1, h2⟩ := bcc_razmaknjena ha h
  exact ⟨by linarith, h2, h1⟩

example := kviz_oglisca (r := 1) (by positivity) (bcc_je one_pos)

/-- pomozno -/
theorem cu {r : ℝ} (h : Razmik Fcc 361.5 (2 * r)) : r = 361.5 * √2 / 4 ∧ |r - 127.8| < 0.05 := by
  have := (r_fcc (by norm_num)).1 h
  refine ⟨by linarith, ?_⟩
  rw [abs_lt]; constructor <;> linarith [s2.1, s2.2]

/-- pomozno -/
theorem cu_je : Razmik Fcc 361.5 (2 * (361.5 * √2 / 4)) := (r_fcc (by norm_num)).2 (by ring)

/-- Kviz 4: a/2 = 180,75 (zaokroženo 180,8) bi bil polmer pri stiku vzdolž roba (sc), za fcc je napačen.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-cu-sc
besedilo: »To je $a/2$, kot da bi se atomi dotikali vzdolž roba (sc). Pri fcc je stik na ploskovni diagonali.« -/
theorem kviz_cu_sc {r : ℝ} (h : Razmik Fcc 361.5 (2 * r)) : |(361.5 / 2 : ℝ) - 180.8| ≤ 0.05 ∧ Razmik Sc 361.5 (2 * (361.5 / 2)) ∧ r ≠ 361.5 / 2 := by
  have := abs_lt.1 (cu h).2
  refine ⟨by rw [abs_le]; norm_num, (r_sc (by norm_num)).2 (by norm_num), fun e => ?_⟩
  linarith [this.2]

example := kviz_cu_sc cu_je

/-- Kviz 4: a√3/4 ≈ 156,5 je izraz za bcc.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-cu-bcc
besedilo: »To je $a\sqrt3/4$, formula za bcc. Baker ima fcc.« -/
theorem kviz_cu_bcc {r : ℝ} (h : Razmik Fcc 361.5 (2 * r)) :
    |361.5 * √3 / 4 - 156.5| < 0.05 ∧ Razmik Bcc 361.5 (2 * (361.5 * √3 / 4)) ∧ r ≠ 361.5 * √3 / 4 := by
  have := abs_lt.1 (cu h).2
  refine ⟨by rw [abs_lt]; constructor <;> linarith [s3.1, s3.2], (r_bcc (by norm_num)).2 (by ring), fun e => ?_⟩
  linarith [this.2, s3.1]

example := kviz_cu_bcc cu_je

/-- Kviz 4: a√2/2 ≈ 255,6 je dvakratni polmer.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-cu-pol
besedilo: »To je $a\sqrt2/2$, polovica ploskovne diagonale. Na diagonali so štirje polmeri, ne dva.« -/
theorem kviz_cu_pol {r : ℝ} (h : Razmik Fcc 361.5 (2 * r)) :
    |361.5 * √2 / 2 - 255.6| < 0.05 ∧ 361.5 * √2 / 2 = 361.5 * √2 * (1 / 2) ∧ 361.5 * √2 / 2 = 2 * r ∧ r ≠ 361.5 * √2 / 2 := by
  have e := (cu h).1
  refine ⟨by rw [abs_lt]; constructor <;> linarith [s2.1, s2.2], by ring, by linarith, fun k => ?_⟩
  linarith [s2.1]

example := kviz_cu_pol cu_je

/-- Kviz 4: pravilni odgovor.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-cu
besedilo: »$a\sqrt2 = 4r$, zato $r = \dfrac{361{,}5\,\mathrm{pm} \cdot \sqrt2}{4} \approx 127{,}8\,\mathrm{pm}$.« -/
theorem kviz_cu {r : ℝ} (h : Razmik Fcc 361.5 (2 * r)) : 361.5 * √2 = 4 * r ∧ r = 361.5 * √2 / 4 ∧ |r - 127.8| < 0.05 :=
  ⟨by linarith [(cu h).1], (cu h).1, (cu h).2⟩

example := kviz_cu cu_je

/-- Kviz 5: v zaprti celici je 14 mest anionov in 13 mest kationov, pripadajo pa ji 4 in 4.
trditev: UNI-ULFKKT-ANORG/kristalne-strukture#kviz-mgo
besedilo: »Anioni: $8 \cdot \tfrac18 + 6 \cdot \tfrac12 = 4$. Kationi: $12 \cdot \tfrac14 + 1 = 4$. Torej $Z = 4$ formulske enote $\mathrm{MgO}$.« -/
theorem kviz_mgo : Z Fcc = 8 * (1 / 8) + 6 * (1 / 2) ∧ Z Fcc = 4 ∧ Z Okt = 12 * (1 / 4) + 1 ∧ Z Okt = 4 ∧
    (Finset.univ.filter fun p : Cel => Fcc (tc p)).card = 14 ∧ (Finset.univ.filter fun p : Cel => Okt (tc p)).card = 13 := by
  rw [z_fcc, z_okt]
  refine ⟨by norm_num, rfl, by norm_num, rfl, by decide +kernel, by decide +kernel⟩

end Evklid.Lekcije.UNI_ULFKKT_ANORG.KristalneStrukture
