/-
vir: content/lessons/UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti.md
sha256: 9a8243784e608f3856adc603535540aa007e63ce2f3ff9af366e367906d4e42f
Model: vse količine so realna števila. `gam v c` = 1/√(1 − v²/c²); `lx`, `lt` sta Lorentzovi transformaciji za sistem S', ki se giblje s hitrostjo v v smeri +x; dogodek je par (x, t).
Kjer lekcija meri v svetlobnih letih in letih, je c = 1; energije in pc so v MeV. Einsteinovi načeli nastopata kot predpostavki izpeljav: hitrost svetlobe je v obeh sistemih c
(svetlobna ura `Ura`, blisk) in obratna zveza ima enako obliko. Iz njiju sta izpeljana faktor γ in transformaciji. Gibalna količina je masa krat premik na lastni čas,
celotna energija pa c² krat masa krat čas sistema na lastni čas (`Gib`, `Ene`); obrazca γmv in γmc² sledita iz teh definicij. Kinetična energija je delo sile dp/dt na poti (`delo_sile`).
Razpad piona je ohranitev energije in gibalne količine. »v ≪ c« je limita c → ∞ pri stalnem v. »≈« je dokazan z mejo pol enote zadnjega zapisanega mesta; kjer lekcija računa z
zaokroženo vmesno vrednostjo, je to povedano pri izreku.
Ni v Leanu: da načeli veljata v naravi; da se prečne razsežnosti ne spremenijo (y' = y, z' = z, predpostavka modela); da se γmv ohranja pri trkih; da ima mirujoče telo energijo mc² (konstanta je v definiciji `Ene`); obstoj inercialnih sistemov; povprečni
življenjski čas kot statistična količina (pot je le hitrost krat čas); poraba elektrike na svetu; pospeševalniki, navigacija; zemljevida kot zgodba; vprašanja in besedila nalog.
-/
module

public import Mathlib

public section

set_option linter.unusedSimpArgs false

namespace Evklid.Lekcije.UNI_ULFMF_MODERNA1.PosebnaTeorijaRelativnosti

open Real Filter Topology

/-! ## Lorentzov faktor in transformaciji -/

/-- Lorentzov faktor. -/
noncomputable def gam (v c : ℝ) : ℝ := 1 / √(1 - v ^ 2 / c ^ 2)
/-- Koordinata dogodka (x, t) v sistemu S'. -/
noncomputable def lx (v c x t : ℝ) : ℝ := gam v c * (x - v * t)
/-- Čas dogodka (x, t) v sistemu S'. -/
noncomputable def lt (v c x t : ℝ) : ℝ := gam v c * (t - v * x / c ^ 2)
/-- pomozno -/ theorem gp {v c : ℝ} (h : |v| < c) : 0 < 1 - v ^ 2 / c ^ 2 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have : v ^ 2 < c ^ 2 := by rw [← sq_abs v]; gcongr
  rw [sub_pos, div_lt_one (by positivity)]; exact this
/-- pomozno -/ theorem g_poz {v c : ℝ} (h : |v| < c) : 0 < gam v c := by have := gp h; unfold gam; positivity
/-- pomozno -/ theorem g_kv {v c : ℝ} (h : |v| < c) : gam v c ^ 2 * (1 - v ^ 2 / c ^ 2) = 1 := by
  have := gp h; unfold gam; rw [div_pow, one_pow, sq_sqrt this.le, one_div, inv_mul_cancel₀ this.ne']
/-- pomozno -/ theorem g_c {v c : ℝ} (h : |v| < c) : gam v c ^ 2 * (c ^ 2 - v ^ 2) = c ^ 2 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have := g_kv h; field_simp at this; linarith
/-- pomozno -/ theorem g_ena {v c : ℝ} (h : |v| < c) : 1 ≤ gam v c ∧ (v ≠ 0 → 1 < gam v c) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have k := g_kv h; have p := g_poz h; have q : 0 ≤ v ^ 2 / c ^ 2 := by positivity
  refine ⟨by nlinarith [sq_nonneg (gam v c)], fun hv => ?_⟩
  have q : 0 < v ^ 2 / c ^ 2 := by positivity
  nlinarith [mul_pos (pow_pos p 2) q]
/-- pomozno -/ theorem g_nic (c : ℝ) : gam 0 c = 1 := by simp [gam]
/-- pomozno -/ theorem g_t {v c b s : ℝ} (hc : 0 < c) (hv : v = b * c) (hs : 0 < s) (h : s ^ 2 = 1 - b ^ 2) : gam v c = 1 / s := by
  unfold gam; rw [hv, mul_pow, mul_div_cancel_right₀ _ (by positivity), ← h, sqrt_sq hs.le]
/-- pomozno -/ theorem g_m {v c b : ℝ} (hc : 0 < c) (hv : v = b * c) (lo hi : ℝ) (h1 : 0 ≤ hi) (a : lo ^ 2 * (1 - b ^ 2) < 1) (e : 1 < hi ^ 2 * (1 - b ^ 2)) :
    lo < gam v c ∧ gam v c < hi := by
  have p : 0 < 1 - b ^ 2 := pos_of_mul_pos_right (one_pos.trans e) (by positivity)
  have q : gam v c ^ 2 * (1 - b ^ 2) = 1 := by
    unfold gam; rw [hv, mul_pow, mul_div_cancel_right₀ _ (by positivity), div_pow, sq_sqrt p.le]; field_simp
  have z : 0 ≤ gam v c := by unfold gam; positivity
  exact ⟨lt_of_pow_lt_pow_left₀ 2 z (lt_of_mul_lt_mul_right (a.trans_eq q.symm) p.le), lt_of_pow_lt_pow_left₀ 2 h1 (lt_of_mul_lt_mul_right (q.trans_lt e) p.le)⟩
/-- pomozno -/ theorem g98 : 5.0251 < gam 0.98 1 ∧ gam 0.98 1 < 5.0253 := g_m (b := 0.98) one_pos (by norm_num) _ _ (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem g60 {v c : ℝ} (hc : 0 < c) (hv : v = 0.6 * c) : gam v c = 1.25 := by rw [g_t hc hv (s := 0.8) (by norm_num) (by norm_num)]; norm_num
/-- pomozno -/ theorem g80 {v c : ℝ} (hc : 0 < c) (hv : v = 0.8 * c) : gam v c = 5 / 3 := by rw [g_t hc hv (s := 0.6) (by norm_num) (by norm_num)]; norm_num
/-- pomozno -/ theorem g90 {v c : ℝ} (hc : 0 < c) (hv : v = 0.9 * c) : 2.2941 < gam v c ∧ gam v c < 2.2942 :=
  g_m hc hv _ _ (by norm_num) (by norm_num) (by norm_num)
/-- pomozno -/ theorem kor {x lo hi : ℝ} (h1 : 0 ≤ hi) (a : lo ^ 2 < x) (e : x < hi ^ 2) : lo < √x ∧ √x < hi :=
  ⟨lt_sqrt_of_sq_lt a, (sqrt_lt' (lt_of_le_of_ne h1 (by rintro rfl; nlinarith))).2 e⟩
/-- Obratni transformaciji.
pomozno -/
theorem obrat {v c : ℝ} (h : |v| < c) (x t : ℝ) : gam v c * (lx v c x t + v * lt v c x t) = x ∧ gam v c * (lt v c x t + v * lx v c x t / c ^ 2) = t := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have k := g_kv h
  constructor
  · calc _ = (gam v c ^ 2 * (1 - v ^ 2 / c ^ 2)) * x := by unfold lx lt; field_simp; ring
      _ = x := by rw [k, one_mul]
  · calc _ = (gam v c ^ 2 * (1 - v ^ 2 / c ^ 2)) * t := by unfold lx lt; field_simp; ring
      _ = t := by rw [k, one_mul]
/-- Transformacija razlik koordinat dveh dogodkov.
pomozno -/
theorem raz (v c x₁ t₁ x₂ t₂ : ℝ) : lx v c x₂ t₂ - lx v c x₁ t₁ = lx v c (x₂ - x₁) (t₂ - t₁) ∧ lt v c x₂ t₂ - lt v c x₁ t₁ = lt v c (x₂ - x₁) (t₂ - t₁) := by
  unfold lx lt; constructor <;> ring

/-! ## Razlaga 1 in 2: račun z Zemlje, svetlobna ura -/

/-- Razlaga 1: enakomerno gibanje s hitrostjo 0,98 (c = 1) prepotuje 4,24 svetlobnega leta natanko v času 4,24/0,98.
besedilo-kratko: enačba je v lekciji sama v vrstici
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#cas-z-zemlje
besedilo: »$$t = \frac{4{,}24}{0{,}98} \approx 4{,}33$$« -/
theorem cas_z_zemlje (t : ℝ) (h : 0.98 * t = 4.24) : t = 4.24 / 0.98 ∧ |t - 4.33| < 0.005 := by
  have : t = 4.24 / 0.98 := by rw [eq_div_iff (by norm_num)]; linarith
  exact ⟨this, by rw [this]; norm_num [abs_lt]⟩
example := cas_z_zemlje (4.24 / 0.98) (by norm_num)
/-- Svetlobna ura z zrcaloma v razmiku d. Za potnico blisk v času Δτ prepotuje 2d s hitrostjo c; v sistemu, v katerem se ura giblje s hitrostjo v, je pol poti bliska
hipotenuza trikotnika s katetama d in vΔt/2, hitrost bliska pa je spet c. -/
structure Ura (v c d Δτ Δt : ℝ) : Prop where
  potnica : c * Δτ = 2 * d
  zemlja : (c * Δt / 2) ^ 2 = d ^ 2 + (v * Δt / 2) ^ 2
/-- pomozno -/ theorem ura_g {v c d Δτ Δt : ℝ} (h : |v| < c) (h0 : 0 ≤ Δτ) (h1 : 0 ≤ Δt) (u : Ura v c d Δτ Δt) : Δt = gam v c * Δτ := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have k := g_c h; have p := g_poz h; have a := u.zemlja; have b := u.potnica
  have d' : d = c * Δτ / 2 := by linarith
  rw [d'] at a
  have e : (c * Δt) ^ 2 = (c * (gam v c * Δτ)) ^ 2 := by linear_combination 4 * gam v c ^ 2 * a - Δt ^ 2 * k
  have := (pow_left_inj₀ (by positivity) (by positivity) two_ne_zero).1 e
  exact mul_left_cancel₀ hc.ne' this
/-- pomozno -/ theorem ura_p : Ura 0.6 1 1 2 2.5 := by constructor <;> norm_num
/-- Razlaga 2: blisk za potnico prepotuje pot 2d s hitrostjo c.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#tik-na-ladji
besedilo: »En »tik« traja $\Delta\tau = 2d/c$.« -/
theorem tik_na_ladji (v c d Δτ Δt : ℝ) (hc : 0 < c) (u : Ura v c d Δτ Δt) : Δτ = 2 * d / c := by rw [eq_div_iff hc.ne', mul_comm]; exact u.potnica
example := tik_na_ladji 0.6 1 1 2 2.5 one_pos ura_p
/-- Razlaga 2, izpeljava: Pitagorov izrek za trikotnik bliska, vstavljen d = cΔτ/2 da Δt = γΔτ; za v ≠ 0 je tik z Zemlje daljši.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#pitagora-ura
besedilo: »V pravokotnem trikotniku s katetama $d$ in $v\Delta t/2$ ter hipotenuzo $c\Delta t/2$ velja Pitagorov izrek. Ko vanj vstavimo $d = c\Delta\tau/2$ in izrazimo $\Delta t$, dobimo« -/
theorem pitagora_ura (v c d Δτ Δt : ℝ) (h : |v| < c) (h0 : 0 < Δτ) (h1 : 0 ≤ Δt) (u : Ura v c d Δτ Δt) :
    (c * Δt / 2) ^ 2 = d ^ 2 + (v * Δt / 2) ^ 2 ∧ d = c * Δτ / 2 ∧ Δt = gam v c * Δτ ∧ (v ≠ 0 → Δτ < Δt) := by
  have e := ura_g h h0.le h1 u
  exact ⟨u.zemlja, by linarith [u.potnica], e, fun hv => by have := (g_ena h).2 hv; rw [e]; nlinarith⟩
example := pitagora_ura 0.6 1 1 2 2.5 (by norm_num [abs_lt]) two_pos (by norm_num) ura_p
example := (pitagora_ura 0.6 1 1 2 2.5 (by norm_num [abs_lt]) two_pos (by norm_num) ura_p).2.2.2 (by norm_num)
/-- Razlaga 2, isti rezultat iz Lorentzovih transformacij: dogodka (x₁, t₁) in (x₂, t₂) na istem mestu v S' sta v S narazen za γ-krat več časa kot v S'.
besedilo-kratko: enačba je v lekciji sama v vrstici
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#podaljsanje-casa
besedilo: »$$\Delta t = \gamma\,\Delta\tau$$« -/
theorem podaljsanje (v c x₁ t₁ x₂ t₂ : ℝ) (h : |v| < c) (hx : lx v c x₂ t₂ = lx v c x₁ t₁) : t₂ - t₁ = gam v c * (lt v c x₂ t₂ - lt v c x₁ t₁) := by
  have o := (obrat h (x₂ - x₁) (t₂ - t₁)).2; obtain ⟨a, b⟩ := raz v c x₁ t₁ x₂ t₂
  rw [← a, ← b, hx, sub_self, mul_zero, zero_div, add_zero] at o; exact o.symm
example := podaljsanje 0.6 1 0 0 3 5 (by norm_num [abs_lt]) (by norm_num [lx])
/-- Razlaga 2: edino razmerje k = Δt/Δτ, ki ga da svetlobna ura, je 1/√(1 − v²/c²).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#faktor-gama
besedilo: »$$\gamma = \frac{1}{\sqrt{1 - v^2/c^2}}$$« -/
theorem faktor_gama (v c k : ℝ) (h : |v| < c) (hk : 0 ≤ k) : (∀ d Δτ : ℝ, 0 ≤ Δτ → c * Δτ = 2 * d → Ura v c d Δτ (k * Δτ)) ↔ k = 1 / √(1 - v ^ 2 / c ^ 2) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  constructor
  · intro a
    have := ura_g h zero_le_one (by simpa using hk) (a (c / 2) 1 zero_le_one (by ring)); simpa [gam] using this
  · intro e d Δτ _ hd
    have k' := g_c h; rw [show gam v c = k from e.symm] at k'
    refine ⟨hd, ?_⟩
    have : d = c * Δτ / 2 := by linarith
    rw [this]; linear_combination Δτ ^ 2 / 4 * k'
example := faktor_gama 0.6 1 1.25 (by norm_num [abs_lt]) (by norm_num)
/-- Razlaga 2: ura, ki je pri obeh dogodkih, kaže najmanj; v sistemu, v katerem dogodka nista na istem mestu, je čas daljši (dogodka: tika ure, ki se v S giblje s hitrostjo v ≠ 0).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#lastni-cas-najkrajsi
besedilo: »Vsak drug opazovalec izmeri daljši čas.« -/
theorem lastni_najkrajsi (v c x₁ t₁ x₂ t₂ : ℝ) (h : |v| < c) (hv : v ≠ 0) (hx : lx v c x₂ t₂ = lx v c x₁ t₁) (ht : t₁ < t₂) :
    lt v c x₂ t₂ - lt v c x₁ t₁ < t₂ - t₁ := by
  have e := podaljsanje v c x₁ t₁ x₂ t₂ h hx; have g := (g_ena h).2 hv
  have : 0 < lt v c x₂ t₂ - lt v c x₁ t₁ := pos_of_mul_pos_right (by rw [← e]; linarith) (g_poz h).le
  rw [e]; nlinarith
example := lastni_najkrajsi 0.6 1 0 0 3 5 (by norm_num [abs_lt]) (by norm_num) (by norm_num [lx]) (by norm_num)
/-- Tabela, 1. vrstica.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#tabela-01
besedilo: »| $0{,}1$ | $1{,}005$ | $0{,}995$ |« -/
theorem tabela_01 (v c : ℝ) (hc : 0 < c) (hv : v / c = 0.1) : |gam v c - 1.005| < 0.0005 ∧ |1 / gam v c - 0.995| < 0.0005 := by
  obtain ⟨a, b⟩ := g_m hc ((div_eq_iff hc.ne').1 hv) 1.005 1.0051 (by norm_num) (by norm_num) (by norm_num)
  have p : 0 < gam v c := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith
example := tabela_01 0.1 1 one_pos (by norm_num)
/-- Tabela, 2. vrstica (natančno).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#tabela-06
besedilo: »| $0{,}6$ | $1{,}25$ | $0{,}80$ |« -/
theorem tabela_06 (v c : ℝ) (hc : 0 < c) (hv : v / c = 0.6) : gam v c = 1.25 ∧ 1 / gam v c = 0.80 := by
  rw [g60 hc ((div_eq_iff hc.ne').1 hv)]; norm_num
example := tabela_06 0.6 1 one_pos (by norm_num)
/-- Tabela, 3. vrstica (γ = 5/3).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#tabela-08
besedilo: »| $0{,}8$ | $1{,}667$ | $0{,}60$ |« -/
theorem tabela_08 (v c : ℝ) (hc : 0 < c) (hv : v / c = 0.8) : |gam v c - 1.667| < 0.0005 ∧ 1 / gam v c = 0.60 := by
  rw [g80 hc ((div_eq_iff hc.ne').1 hv)]; norm_num [abs_lt]
example := tabela_08 0.8 1 one_pos (by norm_num)
/-- Tabela, 4. vrstica.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#tabela-098
besedilo: »| $0{,}98$ | $5{,}03$ | $0{,}199$ |« -/
theorem tabela_098 (v c : ℝ) (hc : 0 < c) (hv : v / c = 0.98) : |gam v c - 5.03| < 0.005 ∧ |1 / gam v c - 0.199| < 0.0005 := by
  obtain ⟨a, b⟩ := g_m hc ((div_eq_iff hc.ne').1 hv) 5.0251 5.0253 (by norm_num) (by norm_num) (by norm_num)
  have p : 0 < gam v c := by linarith
  refine ⟨by rw [abs_lt]; constructor <;> linarith, ?_⟩
  rw [abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith
example := tabela_098 0.98 1 one_pos (by norm_num)
/-- Čas potnice: natančna vrednost (4,24/0,98)/γ.
pomozno -/
theorem potnica : 0.8609 < 4.24 / 0.98 / gam 0.98 1 ∧ 4.24 / 0.98 / gam 0.98 1 < 0.861 := by
  obtain ⟨a, b⟩ := g98; have p : 0 < gam 0.98 1 := by linarith
  constructor
  · rw [lt_div_iff₀ p]; linarith
  · rw [div_lt_iff₀ p]; linarith
/-- Razlaga 2: odhod je dogodek (0, 0), prihod (4,24, t) s 0,98 t = 4,24; ura na ladji kaže t' prihoda, t/γ. Deset mesecev je 10/12 leta (od 0,861 leta manj kot pol meseca).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#deset-mesecev
besedilo: »Pri $0{,}98\,c$ je $\gamma \approx 5{,}03$, zato potnica izmeri $\tau \approx 4{,}33 / 5{,}03 \approx 0{,}861$ leta. To je tistih deset mesecev.« -/
theorem deset_mesecev (t : ℝ) (h : 0.98 * t = 4.24) : |gam 0.98 1 - 5.03| < 0.005 ∧ lx 0.98 1 4.24 t = 0 ∧ lt 0.98 1 4.24 t = t / gam 0.98 1 ∧
    |lt 0.98 1 4.24 t - 0.861| < 0.0005 ∧ |12 * lt 0.98 1 4.24 t - 10| < 0.5 := by
  obtain ⟨a, b⟩ := g98; have hv : |(0.98 : ℝ)| < 1 := by norm_num [abs_lt]
  have x0 : lx 0.98 1 4.24 t = 0 := by unfold lx; rw [h, sub_self, mul_zero]
  have e : lt 0.98 1 4.24 t = t / gam 0.98 1 := by
    have := (obrat hv 4.24 t).2; rw [x0] at this; rw [eq_div_iff (by linarith)]; linarith
  have q := potnica; rw [← (cas_z_zemlje t h).1, ← e] at q
  refine ⟨by rw [abs_lt]; constructor <;> linarith, x0, e, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := deset_mesecev (4.24 / 0.98) (by norm_num)
/-- Premisli: razdalja med Zemljo in Proksimo je za potnico 4,24/γ; to pri 0,98 mine v istem času kot na njeni uri.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#razdalja-potnice
besedilo: »Za njo razdalja med Zemljo in Proksimo ni $4{,}24$ svetlobnega leta, ampak je skrčena za faktor $\gamma$: približno $0{,}84$ svetlobnega leta. Ta krajša razdalja pri $0{,}98\,c$ mine v $0{,}86$ leta.« -/
theorem razdalja_potnice : |4.24 / gam 0.98 1 - 0.84| < 0.005 ∧ |4.24 / gam 0.98 1 / 0.98 - 0.86| < 0.005 ∧ 4.24 / gam 0.98 1 / 0.98 = 4.24 / 0.98 / gam 0.98 1 := by
  obtain ⟨a, b⟩ := potnica
  have e : 4.24 / gam 0.98 1 / 0.98 = 4.24 / 0.98 / gam 0.98 1 := div_right_comm _ _ _
  have e' : 4.24 / gam 0.98 1 = 0.98 * (4.24 / 0.98 / gam 0.98 1) := by rw [← e]; ring
  refine ⟨?_, ?_, e⟩
  · rw [e', abs_lt]; constructor <;> linarith
  · rw [e, abs_lt]; constructor <;> linarith

/-! ## Razlaga 3 in 4: krčenje dolžin, Lorentzove transformacije -/

/-- Razlaga 3: konca mirujeta v S' na mestih a in b (L₀ = b − a); v S sta legi x₁, x₂ koncev odčitani ob istem času t. Dolžina v S je L₀/γ.
besedilo-kratko: enačba je v lekciji sama v vrstici
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#krcenje-dolzin
besedilo: »$$L = \frac{L_0}{\gamma}$$« -/
theorem krcenje (v c x₁ x₂ t a b : ℝ) (h : |v| < c) (h1 : lx v c x₁ t = a) (h2 : lx v c x₂ t = b) : x₂ - x₁ = (b - a) / gam v c := by
  rw [eq_div_iff (g_poz h).ne', ← h1, ← h2]; unfold lx; ring
example := krcenje 0.6 1 0 4 0 0 5 (by norm_num [abs_lt]) (by norm_num [lx]) (by rw [lx, g60 one_pos (by norm_num)]; norm_num)
/-- Razlaga 3, kot računa lekcija (γ zaokrožen na 5,03): 4,24/5,03 in 0,843/0,98; natančna dolžina 4,24/γ se od 0,843 loči za manj kot 0,001 (zaokroži se na 0,844).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#dolzina-potnice
besedilo: »Za potnico je $L = 4{,}24 / 5{,}03 \approx 0{,}843$ svetlobnega leta. Pri $0{,}98\,c$ to res mine v $0{,}843 / 0{,}98 \approx 0{,}86$ leta.« -/
theorem dolzina_potnice : |(4.24 / 5.03 : ℝ) - 0.843| < 0.0005 ∧ |(0.843 / 0.98 : ℝ) - 0.86| < 0.005 ∧ |4.24 / gam 0.98 1 - 0.843| < 0.001 := by
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], ?_⟩
  obtain ⟨a, b⟩ := potnica
  rw [show 4.24 / gam 0.98 1 = 0.98 * (4.24 / 0.98 / gam 0.98 1) by ring, abs_lt]; constructor <;> linarith
/-- Razlaga 4: izhodišče sistema S' (x' = 0) se v S giblje po x = vt, ob t = 0 pa je v obeh sistemih v x = x' = 0, t = t' = 0.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#sistema
besedilo: »Sistem $S$ je Zemlja, sistem $S'$ je ladja, ki se giblje s hitrostjo $v$ v smeri $+x$. Ob $t = t' = 0$ sta izhodišči na istem mestu. Koordinate istega dogodka v obeh sistemih povezujejo **Lorentzove transformacije**:« -/
theorem sistema (v c : ℝ) (h : |v| < c) : (∀ x t, lx v c x t = 0 ↔ x = v * t) ∧ lx v c 0 0 = 0 ∧ lt v c 0 0 = 0 := by
  refine ⟨fun x t => ?_, by simp [lx], by simp [lt]⟩
  unfold lx; rw [mul_eq_zero, or_iff_right (g_poz h).ne', sub_eq_zero]
example := sistema 0.6 1 (by norm_num [abs_lt])
/-- Izpeljava transformacij: linearna zveza x' = g(x − vt), obratna zveza enake oblike in blisk x = ct ⇒ x' = ct'.
pomozno -/
theorem izpeljava {v c g : ℝ} {X T : ℝ → ℝ → ℝ} (h : |v| < c) (hv : v ≠ 0) (hg : 0 < g) (h1 : ∀ x t, X x t = g * (x - v * t)) (h2 : ∀ x t, x = g * (X x t + v * T x t))
    (h3 : ∀ t, X (c * t) t = c * T (c * t) t) : g = gam v c ∧ ∀ x t, X x t = lx v c x t ∧ T x t = lt v c x t := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have a := h1 (c * 1) 1; have b := h2 (c * 1) 1; have d := h3 1
  have e : g ^ 2 * (c ^ 2 - v ^ 2) = c ^ 2 := by rw [a] at d b; linear_combination (g * v) * d - c * b
  have k := g_c h
  have q : 0 < c ^ 2 - v ^ 2 := pos_of_mul_pos_right (by rw [e]; positivity) (by positivity)
  have gg : g = gam v c := (pow_left_inj₀ hg.le (g_poz h).le two_ne_zero).1 (mul_right_cancel₀ q.ne' (e.trans k.symm))
  refine ⟨gg, fun x t => ⟨by rw [h1, gg]; rfl, ?_⟩⟩
  have b := h2 x t; rw [h1] at b
  refine mul_left_cancel₀ (mul_ne_zero hg.ne' hv) ?_
  have : c ^ 2 ≠ 0 := by positivity
  rw [lt, ← gg]
  have e' : g ^ 2 * (1 - v ^ 2 / c ^ 2) = 1 := by rw [gg]; exact g_kv h
  linear_combination -b - x * e'
/-- pomozno -/ theorem h0 : |(0.6 : ℝ)| < 1 := by norm_num [abs_lt]
/-- pomozno -/ theorem priL (x t : ℝ) : x = gam 0.6 1 * (lx 0.6 1 x t + 0.6 * lt 0.6 1 x t) := (obrat h0 x t).1.symm
/-- pomozno -/ theorem priB (t : ℝ) : lx 0.6 1 (1 * t) t = 1 * lt 0.6 1 (1 * t) t := by unfold lx lt; ring
/-- Razlaga 4: iz linearne zveze, načela relativnosti (obratna zveza ima enako obliko) in enake hitrosti bliska v obeh sistemih sledi prva transformacija z g = γ.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#lorentz-x
besedilo: »$$x' = \gamma\,(x - v t)$$« -/
theorem lorentz_x (v c g : ℝ) (X T : ℝ → ℝ → ℝ) (h : |v| < c) (hv : v ≠ 0) (hg : 0 < g) (h1 : ∀ x t, X x t = g * (x - v * t)) (h2 : ∀ x t, x = g * (X x t + v * T x t))
    (h3 : ∀ t, X (c * t) t = c * T (c * t) t) (x t : ℝ) : X x t = gam v c * (x - v * t) := ((izpeljava h hv hg h1 h2 h3).2 x t).1
example := lorentz_x 0.6 1 (gam 0.6 1) (lx 0.6 1) (lt 0.6 1) h0 (by norm_num) (g_poz h0) (fun _ _ => rfl) priL priB 3 1
/-- Razlaga 4: iz istih predpostavk sledi transformacija časa.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#lorentz-t
besedilo: »$$t' = \gamma\left(t - \frac{v x}{c^2}\right)$$« -/
theorem lorentz_t (v c g : ℝ) (X T : ℝ → ℝ → ℝ) (h : |v| < c) (hv : v ≠ 0) (hg : 0 < g) (h1 : ∀ x t, X x t = g * (x - v * t)) (h2 : ∀ x t, x = g * (X x t + v * T x t))
    (h3 : ∀ t, X (c * t) t = c * T (c * t) t) (x t : ℝ) : T x t = gam v c * (t - v * x / c ^ 2) := ((izpeljava h hv hg h1 h2 h3).2 x t).2
example := lorentz_t 0.6 1 (gam 0.6 1) (lx 0.6 1) (lt 0.6 1) h0 (by norm_num) (g_poz h0) (fun _ _ => rfl) priL priB 3 1
/-- Razlaga 4: transformacija z −v vrne prvotni koordinati.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#obratne-enacbe
besedilo: »Obratne enačbe dobiš z zamenjavo $v \to -v$.« -/
theorem obratne (v c x t : ℝ) (h : |v| < c) : lx (-v) c (lx v c x t) (lt v c x t) = x ∧ lt (-v) c (lx v c x t) (lt v c x t) = t := by
  obtain ⟨a, b⟩ := obrat h x t
  have e : gam (-v) c = gam v c := by unfold gam; rw [neg_sq]
  exact ⟨by rw [lx, e]; linear_combination a, by rw [lt, e]; linear_combination b⟩
example := obratne 0.6 1 3 1 h0
/-- Razlaga 4: dogodek (4,24, 4,3265) z zaokroženim γ = 5,025, kot računa lekcija, in z natančnim γ.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#ladja-prispe
besedilo: »Dogodek »ladja prispe« ima v $S$ koordinati $x = 4{,}24$ in $t = 4{,}3265$. Tedaj je $x' = 5{,}025 \cdot (4{,}24 - 0{,}98 \cdot 4{,}3265) \approx 0$, kot mora biti, saj potnica sedi v izhodišču svojega sistema. In $t' = 5{,}025 \cdot (4{,}3265 - 0{,}98 \cdot 4{,}24) \approx 0{,}861$ leta, ista vrednost kot zgoraj.« -/
theorem ladja_prispe : |gam 0.98 1 - 5.025| < 0.0005 ∧ |(5.025 * (4.24 - 0.98 * 4.3265) : ℝ)| < 0.0005 ∧ |(5.025 * (4.3265 - 0.98 * 4.24) : ℝ) - 0.861| < 0.0005 ∧
    |lx 0.98 1 4.24 4.3265| < 0.0005 ∧ |lt 0.98 1 4.24 4.3265 - 0.861| < 0.0005 := by
  obtain ⟨a, b⟩ := g98; unfold lx lt
  refine ⟨?_, by norm_num [abs_lt], by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> norm_num <;> linarith
/-- pomozno -/ theorem g_lim (v : ℝ) : Tendsto (fun c => gam v c) atTop (𝓝 1) := by
  have a : Tendsto (fun c : ℝ => v ^ 2 / c ^ 2) atTop (𝓝 0) := tendsto_const_nhds.div_atTop (tendsto_pow_atTop two_ne_zero)
  have b := ((tendsto_const_nhds (x := (1 : ℝ))).sub a).sqrt
  have d := (tendsto_const_nhds (x := (1 : ℝ))).div b (by simp)
  rw [sub_zero, sqrt_one, div_one] at d; exact d
/-- pomozno -/ theorem lim_xt (v x t : ℝ) : Tendsto (fun c => gam v c) atTop (𝓝 1) ∧ Tendsto (fun c : ℝ => v * x / c ^ 2) atTop (𝓝 0) ∧
    Tendsto (fun c => lx v c x t) atTop (𝓝 (x - v * t)) ∧ Tendsto (fun c => lt v c x t) atTop (𝓝 t) := by
  have a : Tendsto (fun c : ℝ => v * x / c ^ 2) atTop (𝓝 0) := tendsto_const_nhds.div_atTop (tendsto_pow_atTop two_ne_zero)
  refine ⟨g_lim v, a, ?_, ?_⟩
  · simpa [lx] using (g_lim v).mul_const (x - v * t)
  · simpa [lt] using (g_lim v).mul ((tendsto_const_nhds (x := t)).sub a)
/-- Razlaga 4: limita, v kateri je hitrost v zanemarljiva proti c.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#galilejeva
besedilo: »Pri majhnih hitrostih je $\gamma \approx 1$ in člen $vx/c^2$ zanemarljiv. Ostane $x' = x - vt$ in $t' = t$, kar je Galilejeva transformacija iz klasične mehanike.« -/
theorem galilejeva (v x t : ℝ) : Tendsto (fun c => gam v c) atTop (𝓝 1) ∧ Tendsto (fun c : ℝ => v * x / c ^ 2) atTop (𝓝 0) ∧
    Tendsto (fun c => lx v c x t) atTop (𝓝 (x - v * t)) ∧ Tendsto (fun c => lt v c x t) atTop (𝓝 t) := lim_xt v x t
/-- Razlaga 5: v S sočasna dogodka (x₁, t), (x₂, t) na različnih mestih v S' (v ≠ 0) nista sočasna.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#relativnost-socasnosti
besedilo: »Dva dogodka na različnih mestih, ki sta v $S$ sočasna ($\Delta t = 0$), v $S'$ nista: $\Delta t' = -\gamma\,v\,\Delta x / c^2$.« -/
theorem socasnost (v c x₁ x₂ t : ℝ) (h : |v| < c) (hv : v ≠ 0) (hx : x₁ ≠ x₂) :
    lt v c x₂ t - lt v c x₁ t = -(gam v c * v * (x₂ - x₁) / c ^ 2) ∧ lt v c x₂ t ≠ lt v c x₁ t := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have e : lt v c x₂ t - lt v c x₁ t = -(gam v c * v * (x₂ - x₁) / c ^ 2) := by unfold lt; ring
  refine ⟨e, fun hh => ?_⟩
  rw [hh, sub_self, eq_comm, neg_eq_zero, div_eq_zero_iff] at e
  have := g_poz h; have := sub_ne_zero.2 hx.symm
  rcases e with e | e
  · exact mul_ne_zero (mul_ne_zero (g_poz h).ne' hv) this e
  · exact (pow_ne_zero 2 hc.ne') e
example := socasnost 0.6 1 0 3 1 h0 (by norm_num) (by norm_num)

/-! ## Razlaga 6: gibalna količina in energija -/

/-- Gibalna količina: masa krat premik vΔt delca na lastni čas, ki pri tem mine na delčevi uri. -/
noncomputable def Gib (m v c : ℝ) : ℝ := m * (v * 1 / lt v c (v * 1) 1)
/-- Celotna energija: mc² krat čas sistema na lastni čas delca. -/
noncomputable def Ene (m v c : ℝ) : ℝ := m * c ^ 2 * (1 / lt v c (v * 1) 1)
/-- Kinetična energija: presežek nad energijo mirujočega delca. -/
noncomputable def Kin (m v c : ℝ) : ℝ := Ene m v c - Ene m 0 c
/-- pomozno -/ theorem lastni_dt {v c : ℝ} (h : |v| < c) (Δt : ℝ) : lt v c (v * Δt) Δt = Δt / gam v c := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  rw [eq_div_iff (g_poz h).ne']; have k := g_kv h; unfold lt
  linear_combination Δt * k
/-- pomozno -/ theorem gib {v c : ℝ} (h : |v| < c) (m : ℝ) : Gib m v c = gam v c * m * v := by unfold Gib; rw [lastni_dt h]; field_simp
/-- pomozno -/ theorem ene {v c : ℝ} (h : |v| < c) (m : ℝ) : Ene m v c = gam v c * m * c ^ 2 := by unfold Ene; rw [lastni_dt h]; field_simp
/-- pomozno -/ theorem ene0 {c : ℝ} (hc : 0 < c) (m : ℝ) : Ene m 0 c = m * c ^ 2 := by rw [ene (by simpa using hc), g_nic, one_mul]
/-- pomozno -/ theorem kin {v c : ℝ} (h : |v| < c) (m : ℝ) : Kin m v c = (gam v c - 1) * m * c ^ 2 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  unfold Kin; rw [ene h, ene0 hc]; ring
/-- pomozno -/ theorem ep {v c : ℝ} (h : |v| < c) (m : ℝ) : Ene m v c ^ 2 = (Gib m v c * c) ^ 2 + (m * c ^ 2) ^ 2 := by
  rw [ene h, gib h]; linear_combination m ^ 2 * c ^ 2 * g_c h
/-- Razlaga 6: masa krat premik Δx = vΔt na lastni čas Δτ, ki na delčevi uri mine med dogodkoma (0, 0) in (vΔt, Δt).
besedilo-kratko: enačba je v lekciji sama v vrstici
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#gibalna-kolicina
besedilo: »$$p = \gamma\,m\,v$$« -/
theorem gibalna (m v c Δt : ℝ) (h : |v| < c) (ht : 0 < Δt) : m * (v * Δt / lt v c (v * Δt) Δt) = gam v c * m * v ∧ Gib m v c = gam v c * m * v := by
  refine ⟨?_, gib h m⟩
  rw [lastni_dt h]; field_simp
example := gibalna 2 0.6 1 5 h0 (by norm_num)
/-- Razlaga 6: mc² krat čas sistema na lastni čas.
besedilo-kratko: enačba je v lekciji sama v vrstici
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#celotna-energija
besedilo: »$$E = \gamma\,m\,c^2$$« -/
theorem celotna (m v c Δt : ℝ) (h : |v| < c) (ht : 0 < Δt) : m * c ^ 2 * (Δt / lt v c (v * Δt) Δt) = gam v c * m * c ^ 2 ∧ Ene m v c = gam v c * m * c ^ 2 := by
  refine ⟨?_, ene h m⟩
  rw [lastni_dt h]; field_simp
example := celotna 2 0.6 1 5 h0 (by norm_num)
/-- Razlaga 6: mirujoč delec ima energijo mc², presežek gibajočega se delca je nenegativen in nič le pri v = 0.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mirovna-energija
besedilo: »Mirujoč delec ima **mirovno energijo** $E_0 = m c^2$. **Kinetična energija** je presežek nad njo:« -/
theorem mirovna (m v c : ℝ) (h : |v| < c) (hm : 0 < m) : Ene m 0 c = m * c ^ 2 ∧ Kin m v c = Ene m v c - m * c ^ 2 ∧ 0 ≤ Kin m v c ∧ (Kin m v c = 0 ↔ v = 0) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have k : 0 < m * c ^ 2 := by positivity
  obtain ⟨g1, g2⟩ := g_ena h
  have e : Kin m v c = (gam v c - 1) * (m * c ^ 2) := by rw [kin h]; ring
  refine ⟨ene0 hc m, by unfold Kin; rw [ene0 hc], by rw [e]; exact mul_nonneg (by linarith) k.le, ?_⟩
  rw [e, mul_eq_zero, or_iff_left k.ne', sub_eq_zero]
  refine ⟨fun hh => ?_, fun hh => by rw [hh, g_nic]⟩
  by_contra hv; exact (g2 hv).ne' hh
example := mirovna 2 0.6 1 h0 two_pos
/-- Odvod Lorentzovega faktorja po hitrosti: γ³v/c².
pomozno -/
theorem g_odv {v c : ℝ} (h : |v| < c) : HasDerivAt (fun u => gam u c) (gam v c ^ 3 * v / c ^ 2) v := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have p := gp h
  have a : HasDerivAt (fun u : ℝ => 1 - u ^ 2 / c ^ 2) (-(2 * v / c ^ 2)) v := by
    have := ((hasDerivAt_pow 2 v).div_const (c ^ 2)).const_sub 1; simpa using this
  have b := (a.sqrt p.ne').inv (sqrt_pos.2 p).ne'
  have s : √(1 - v ^ 2 / c ^ 2) ≠ 0 := (sqrt_pos.2 p).ne'
  have e : (fun u => gam u c) = (fun u : ℝ => √(1 - u ^ 2 / c ^ 2))⁻¹ := by funext u; simp [gam]
  rw [e]; refine b.congr_deriv ?_
  unfold gam; set r := √(1 - v ^ 2 / c ^ 2); field_simp
/-- pomozno -/ theorem p_odv {v c : ℝ} (h : |v| < c) (m : ℝ) : HasDerivAt (fun u => gam u c * m * u) (m * gam v c ^ 3) v := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  refine (((g_odv h).mul_const m).mul (hasDerivAt_id' v)).congr_deriv ?_
  have k := g_kv h
  linear_combination (gam v c * m) * (-1) * k + 0 * k
/-- Razlaga 6: kinetična energija T(u) kot delo sile dp/dt na poti dx = u dt, torej dT = u dp, T(0) = 0; edina taka funkcija je (γ − 1)mc² in je enaka presežku nad mirovno energijo.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kineticna-energija
besedilo: »$$E_k = (\gamma - 1)\,m\,c^2$$« -/
theorem delo_sile (m c : ℝ) (hc : 0 < c) (T p : ℝ → ℝ) (p' : ℝ → ℝ) (hp : ∀ u, |u| < c → p u = Gib m u c) (hp' : ∀ u, |u| < c → HasDerivAt p (p' u) u) (h0 : T 0 = 0)
    (hT : ∀ u, |u| < c → HasDerivAt T (u * p' u) u) (v : ℝ) (h : |v| < c) : T v = (gam v c - 1) * m * c ^ 2 ∧ T v = Kin m v c := by
  have q : ∀ u, |u| < c → p' u = m * gam u c ^ 3 := fun u hu => by
    refine (hp' u hu).unique ((p_odv hu m).congr_of_eventuallyEq ?_)
    filter_upwards [(isOpen_lt continuous_abs continuous_const).mem_nhds hu] with w hw
    rw [hp w hw, gib hw]
  have d : ∀ u ∈ Set.Ioo (-c) c, HasDerivAt (fun w => T w - (gam w c - 1) * m * c ^ 2) 0 u := fun u hu => by
    have hu' : |u| < c := abs_lt.2 hu
    have e := (hT u hu').sub ((((g_odv hu').sub_const 1).mul_const m).mul_const (c ^ 2))
    refine e.congr_deriv ?_
    rw [q u hu']; field_simp; ring
  have cc := (convex_Ioo (-c) c).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ) (f := fun w => T w - (gam w c - 1) * m * c ^ 2)
    (fun u hu => (d u hu).differentiableAt.differentiableWithinAt)
    (fun u hu => by rw [fderivWithin_eq_fderiv (isOpen_Ioo.uniqueDiffWithinAt hu) (d u hu).differentiableAt]; ext; simp [(d u hu).hasFDerivAt.fderiv])
    (abs_lt.1 h) (show (0 : ℝ) ∈ Set.Ioo (-c) c from ⟨by linarith, hc⟩)
  have e : T v = (gam v c - 1) * m * c ^ 2 := by
    simp only [h0, g_nic] at cc; linarith
  exact ⟨e, by rw [e, kin h]⟩
example := delo_sile 1 1 one_pos (fun u => (gam u 1 - 1) * 1 * 1 ^ 2) (fun u => gam u 1 * 1 * u) (fun u => 1 * gam u 1 ^ 3) (fun u hu => by rw [gib hu])
  (fun u hu => p_odv hu 1) (by simp [g_nic]) (fun u hu => ((((g_odv hu).sub_const 1).mul_const 1).mul_const (1 ^ 2)).congr_deriv (by ring)) 0.6 h0
/-- (γ − 1)c² v obliki brez razlike: γ²v²/(γ + 1).
pomozno -/
theorem g_raz {v c : ℝ} (h : |v| < c) : (gam v c - 1) * c ^ 2 = gam v c ^ 2 * v ^ 2 / (gam v c + 1) := by
  have := g_poz h; rw [eq_div_iff (by positivity)]; linear_combination g_c h
/-- pomozno -/ theorem kin_lim (m v : ℝ) : Tendsto (fun c => Kin m v c) atTop (𝓝 (1 / 2 * m * v ^ 2)) := by
  have g := g_lim v
  have a := (((g.pow 2).mul_const (v ^ 2)).div (g.add_const 1) (by norm_num)).mul_const m
  rw [show (1 : ℝ) ^ 2 * v ^ 2 / (1 + 1) * m = 1 / 2 * m * v ^ 2 by ring] at a
  refine a.congr' ?_
  filter_upwards [eventually_gt_atTop |v|] with c hc
  rw [kin hc, mul_right_comm, g_raz hc]; rfl
/-- Razlaga 6: limita c → ∞ pri stalni hitrosti.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#klasicna-kineticna
besedilo: »Pri $v \ll c$ ta izraz preide v znani $\tfrac{1}{2} m v^2$.« -/
theorem klasicna_kineticna (m v : ℝ) : Tendsto (fun c => Kin m v c) atTop (𝓝 (1 / 2 * m * v ^ 2)) := kin_lim m v
/-- Razlaga 6: energija, gibalna količina in masa.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#energija-gibalna
besedilo: »$$E^2 = (p c)^2 + (m c^2)^2$$« -/
theorem energija_gibalna (m v c : ℝ) (h : |v| < c) : Ene m v c ^ 2 = (Gib m v c * c) ^ 2 + (m * c ^ 2) ^ 2 := ep h m
example := energija_gibalna 2 0.6 1 h0
/-- Razlaga 6: v zvezi med E in p je m = 0.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#foton
besedilo: »Za delec brez mase, na primer foton, sledi $E = p c$.« -/
theorem foton (E p c m : ℝ) (hE : 0 ≤ E) (hp : 0 ≤ p) (hc : 0 < c) (hm : m = 0) (h : E ^ 2 = (p * c) ^ 2 + (m * c ^ 2) ^ 2) : E = p * c := by
  rw [hm, zero_mul, zero_pow two_ne_zero, add_zero] at h
  exact (pow_left_inj₀ hE (by positivity) two_ne_zero).1 h
example := foton 6 2 3 0 (by norm_num) (by norm_num) (by norm_num) rfl (by norm_num)
/-- pomozno -/ theorem g_inf {c : ℝ} (hc : 0 < c) : Tendsto (fun v => gam v c) (𝓝[<] c) atTop := by
  have a : Tendsto (fun v : ℝ => √(1 - v ^ 2 / c ^ 2)) (𝓝[<] c) (𝓝[>] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have : ContinuousAt (fun v : ℝ => √(1 - v ^ 2 / c ^ 2)) c := by fun_prop
      have e : √(1 - c ^ 2 / c ^ 2) = 0 := by rw [div_self (by positivity), sub_self, sqrt_zero]
      rw [ContinuousAt, e] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [Ioo_mem_nhdsLT (show -c < c by linarith)] with v hv
      exact sqrt_pos.2 (gp (abs_lt.2 hv))
  refine a.inv_tendsto_nhdsGT_zero.congr fun v => ?_
  simp [gam]
/-- Premisli: ko gre v proti c (z leve), gre 1 − v²/c² proti 0, γ in kinetična energija pa čez vse meje (m > 0).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#hitrost-svetlobe-nedosegljiva
besedilo: »Ko gre $v$ proti $c$, gre $1 - v^2/c^2$ proti nič in $\gamma$ raste čez vse meje. Kinetična energija $(\gamma - 1)\,mc^2$ bi morala postati neskončna« -/
theorem nedosegljiva (m c : ℝ) (hc : 0 < c) (hm : 0 < m) : Tendsto (fun v : ℝ => 1 - v ^ 2 / c ^ 2) (𝓝[<] c) (𝓝 0) ∧ Tendsto (fun v => gam v c) (𝓝[<] c) atTop ∧
    Tendsto (fun v => Kin m v c) (𝓝[<] c) atTop := by
  refine ⟨?_, g_inf hc, ?_⟩
  · have : ContinuousAt (fun v : ℝ => 1 - v ^ 2 / c ^ 2) c := by fun_prop
    have e : 1 - c ^ 2 / c ^ 2 = 0 := by rw [div_self (by positivity), sub_self]
    rw [ContinuousAt, e] at this; exact this.mono_left nhdsWithin_le_nhds
  · have a := ((tendsto_atTop_add_const_right _ (-1) (g_inf hc)).atTop_mul_const (show 0 < m * c ^ 2 by positivity))
    refine a.congr' ?_
    filter_upwards [Ioo_mem_nhdsLT (show -c < c by linarith)] with v hv
    rw [kin (abs_lt.2 hv)]; ring
example := nedosegljiva 1 1 one_pos one_pos

/-! ## Primer 1: hiter elektron -/

/-- Formula primera: gibalna količina v enoti energije.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#pc-iz-energije
besedilo: »$\quad p c = \gamma m c^2 \cdot \dfrac{v}{c}$« -/
theorem pc_iz_energije (m v c : ℝ) (h : |v| < c) : Gib m v c * c = gam v c * m * c ^ 2 * (v / c) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  rw [gib h]; field_simp
example := pc_iz_energije 2 0.6 1 h0
/-- pomozno -/ theorem m8 {v c : ℝ} (hc : 0 < c) (hv : v = 0.8 * c) : |v| < c := by rw [hv, abs_lt]; constructor <;> linarith
/-- Primer 1, korak 1: v = 0,8 c.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#elektron-gama
besedilo: »$\gamma = 1 / \sqrt{1 - 0{,}64} = 1 / 0{,}6 \approx 1{,}667$.« -/
theorem elektron_gama (v c : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) : gam v c = 1 / √(1 - 0.64) ∧ gam v c = 1 / 0.6 ∧ |gam v c - 1.667| < 0.0005 := by
  have : √(1 - 0.64 : ℝ) = 0.6 := by rw [show (1 - 0.64 : ℝ) = 0.6 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  rw [g80 hc hv, this]; norm_num [abs_lt]
example := elektron_gama 0.8 1 one_pos (by norm_num)
/-- Elektron z mc² = 0,511 pri 0,8 c: natančne vrednosti.
pomozno -/
theorem elektron {m v c : ℝ} (hc : 0 < c) (hv : v = 0.8 * c) (hm : m * c ^ 2 = 0.511) : Ene m v c = 5 / 3 * 0.511 ∧ Kin m v c = 2 / 3 * 0.511 ∧ Gib m v c * c = 4 / 3 * 0.511 := by
  have h := m8 hc hv
  refine ⟨by rw [ene h, g80 hc hv, mul_assoc, hm], by rw [kin h, g80 hc hv, mul_assoc, hm]; norm_num, ?_⟩
  rw [gib h, g80 hc hv, hv]; linear_combination 4 / 3 * hm
/-- Primer 1, korak 2 (natančna energija in račun z zaokroženim γ).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#elektron-energija
besedilo: »Celotna energija: $E = 1{,}667 \cdot 0{,}511 \approx 0{,}852\,\mathrm{MeV}$.« -/
theorem elektron_energija (m v c : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) (hm : m * c ^ 2 = 0.511) : |Ene m v c - 0.852| < 0.0005 ∧ |(1.667 * 0.511 : ℝ) - 0.852| < 0.0005 := by
  rw [(elektron hc hv hm).1]; norm_num [abs_lt]
example := elektron_energija 0.511 0.8 1 one_pos (by norm_num) (by norm_num)
/-- Primer 1, korak 3 (natančna kinetična energija in razlika zaokroženih vrednosti).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#elektron-kineticna
besedilo: »Kinetična energija je razlika do mirovne: $E_k = 0{,}852 - 0{,}511 = 0{,}341\,\mathrm{MeV}$.« -/
theorem elektron_kineticna (m v c : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) (hm : m * c ^ 2 = 0.511) :
    Kin m v c = Ene m v c - 0.511 ∧ |Kin m v c - 0.341| < 0.0005 ∧ (0.852 - 0.511 : ℝ) = 0.341 := by
  obtain ⟨a, b, -⟩ := elektron hc hv hm; rw [a, b]; norm_num [abs_lt]
example := elektron_kineticna 0.511 0.8 1 one_pos (by norm_num) (by norm_num)
/-- Primer 1, korak 4.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#elektron-gibalna
besedilo: »Gibalna količina: $p c = 0{,}8517 \cdot 0{,}8 \approx 0{,}681\,\mathrm{MeV}$, torej $p \approx 0{,}681\,\mathrm{MeV}/c$.« -/
theorem elektron_gibalna (m v c : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) (hm : m * c ^ 2 = 0.511) :
    Gib m v c * c = Ene m v c * 0.8 ∧ |Gib m v c * c - 0.681| < 0.0005 ∧ |(0.8517 * 0.8 : ℝ) - 0.681| < 0.0005 := by
  obtain ⟨a, -, b⟩ := elektron hc hv hm; rw [a, b]; norm_num [abs_lt]
example := elektron_gibalna 0.511 0.8 1 one_pos (by norm_num) (by norm_num)
/-- Primer 1, korak 5: z zaokroženo gibalno količino 0,851, z natančno pa točno E.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#elektron-preverba
besedilo: »Preverba: $\sqrt{0{,}681^2 + 0{,}511^2} \approx 0{,}851$, kar se do zaokrožitve ujema z $E$.« -/
theorem elektron_preverba (m v c : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) (hm : m * c ^ 2 = 0.511) :
    |√(0.681 ^ 2 + 0.511 ^ 2 : ℝ) - 0.851| < 0.0005 ∧ √((Gib m v c * c) ^ 2 + (m * c ^ 2) ^ 2) = Ene m v c := by
  constructor
  · obtain ⟨a, b⟩ := kor (x := 0.681 ^ 2 + 0.511 ^ 2) (lo := 0.8505) (hi := 0.8515) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · rw [← ep (m8 hc hv), sqrt_sq]; rw [(elektron hc hv hm).1]; norm_num
example := elektron_preverba 0.511 0.8 1 one_pos (by norm_num) (by norm_num)
/-- Primer 1, korak 6: vse tri vrednosti in klasični izraz, ki je več kot dvakrat premajhen.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#elektron-odgovor
besedilo: »$E \approx 0{,}852\,\mathrm{MeV}$, $E_k \approx 0{,}341\,\mathrm{MeV}$, $p \approx 0{,}681\,\mathrm{MeV}/c$. Klasični izraz $\tfrac12 m v^2$ bi dal le $0{,}16\,\mathrm{MeV}$.« -/
theorem elektron_odgovor (m v c : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) (hm : m * c ^ 2 = 0.511) :
    |Ene m v c - 0.852| < 0.0005 ∧ |Kin m v c - 0.341| < 0.0005 ∧ |Gib m v c * c - 0.681| < 0.0005 ∧ |1 / 2 * m * v ^ 2 - 0.16| < 0.005 ∧ 2 * (1 / 2 * m * v ^ 2) < Kin m v c := by
  obtain ⟨a, b, d⟩ := elektron hc hv hm
  have : 1 / 2 * m * v ^ 2 = 0.32 * 0.511 := by rw [hv]; linear_combination 0.32 * hm
  rw [a, b, d, this]; norm_num [abs_lt]
example := elektron_odgovor 0.511 0.8 1 one_pos (by norm_num) (by norm_num)

/-! ## Primer 2: dva svetilnika (c = 1) -/

/-- Formula primera: dogodek (x, t) v S ima v S' natanko en par koordinat (x', t'); to je par, iz katerega obratna transformacija vrne (x, t).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#transformaciji
besedilo: »$x' = \gamma\,(x - v t)$, $\quad t' = \gamma\left(t - \dfrac{v x}{c^2}\right)$« -/
theorem transformaciji (v c x t x' t' : ℝ) (h : |v| < c) :
    (x' = gam v c * (x - v * t) ∧ t' = gam v c * (t - v * x / c ^ 2)) ↔ (x = gam v c * (x' + v * t') ∧ t = gam v c * (t' + v * x' / c ^ 2)) := by
  constructor
  · rintro ⟨rfl, rfl⟩; exact ⟨(obrat h x t).1.symm, (obrat h x t).2.symm⟩
  · rintro ⟨a, b⟩
    have k := g_kv h; have hc : 0 < c := (abs_nonneg v).trans_lt h
    constructor
    · rw [a, b]; linear_combination -x' * k
    · rw [a, b]; linear_combination -t' * k
example := transformaciji 0.6 1 3 1 3 (-1) h0
/-- Primer 2, korak 1.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#svetilnika-gama
besedilo: »Pri $v = 0{,}6\,c$ je $\gamma = 1 / \sqrt{1 - 0{,}36} = 1{,}25$.« -/
theorem svetilnika_gama (v c : ℝ) (hc : 0 < c) (hv : v = 0.6 * c) : gam v c = 1 / √(1 - 0.36) ∧ gam v c = 1.25 := by
  have : √(1 - 0.36 : ℝ) = 0.8 := by rw [show (1 - 0.36 : ℝ) = 0.8 ^ 2 by norm_num, sqrt_sq (by norm_num)]
  rw [g60 hc hv, this]; norm_num
example := svetilnika_gama 0.6 1 one_pos (by norm_num)
/-- pomozno -/ theorem g61 : gam 0.6 1 = 1.25 := g60 one_pos (by norm_num)
/-- Primer 2, korak 2: dogodek B je (3, 1).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#svetilnik-x
besedilo: »V enotah, kjer je $c = 1$: $x'_B = 1{,}25 \cdot (3 - 0{,}6 \cdot 1) = 3$ svetlobna leta.« -/
theorem svetilnik_x : lx 0.6 1 3 1 = 1.25 * (3 - 0.6 * 1) ∧ lx 0.6 1 3 1 = 3 := by rw [lx, g61]; norm_num
/-- Primer 2, korak 3.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#svetilnik-t
besedilo: »$t'_B = 1{,}25 \cdot (1 - 0{,}6 \cdot 3) = -1$ leto.« -/
theorem svetilnik_t : lt 0.6 1 3 1 = 1.25 * (1 - 0.6 * 3) ∧ lt 0.6 1 3 1 = -1 := by rw [lt, g61]; norm_num
/-- Primer 2, korak 4: dogodek A je (0, 0), za vsako hitrost ladje.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#svetilnik-a
besedilo: »Dogodek A ima v sistemu ladje $x'_A = 0$ in $t'_A = 0$« -/
theorem svetilnik_a (v c : ℝ) : lx v c 0 0 = 0 ∧ lt v c 0 0 = 0 := by simp [lx, lt]
/-- pomozno -/ theorem red {v c x t : ℝ} (h : |v| < c) (hx : |x| ≤ c * t) (ht : 0 < t) : 0 < lt v c x t := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  unfold lt; refine mul_pos (g_poz h) ?_
  rw [sub_pos, div_lt_iff₀ (by positivity)]
  calc v * x ≤ |v| * |x| := by rw [← abs_mul]; exact le_abs_self _
    _ ≤ |v| * (c * t) := by gcongr
    _ < c * (c * t) := by gcongr
    _ = t * c ^ 2 := by ring
/-- Primer 2, korak 5: B je v S leto za A, v S' leto pred A; razdalja 3 je večja od poti svetlobe v 1 letu. Splošno: kjer svetloba (ali kaj počasnejšega) utegne od A do poznejšega B
(|x| ≤ ct), je B po A v vsakem sistemu, zato se vzrok in posledica nikoli ne zamenjata.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#obrnjen-vrstni-red
besedilo: »Vrstni red se je obrnil, ker je razdalja $3$ svetlobna leta večja od poti, ki jo svetloba opravi v $1$ letu. A zato ne more povzročiti B, in noben opazovalec ne vidi kršitve vzročnosti.« -/
theorem obrnjen_red : lt 0.6 1 3 1 < lt 0.6 1 0 0 ∧ (0 : ℝ) < 1 ∧ (1 * 1 : ℝ) < 3 ∧ ∀ v c x t : ℝ, |v| < c → 0 < t → |x| ≤ c * t → lt v c 0 0 < lt v c x t := by
  refine ⟨by rw [svetilnik_t.2, (svetilnik_a 0.6 1).2]; norm_num, by norm_num, by norm_num, fun v c x t h ht hx => ?_⟩
  rw [(svetilnik_a v c).2]; exact red h hx ht
example := obrnjen_red.2.2.2 0.6 1 0.5 1 h0 one_pos (by norm_num [abs_le])
/-- Primer 2, korak 6.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#svetilnika-odgovor
besedilo: »v sistemu ladje B zasveti ob $t'_B = -1$ leto na mestu $x'_B = 3$ svetlobna leta, torej pred A.« -/
theorem svetilnika_odgovor : lt 0.6 1 3 1 = -1 ∧ lx 0.6 1 3 1 = 3 ∧ lt 0.6 1 3 1 < lt 0.6 1 0 0 := ⟨svetilnik_t.2, svetilnik_x.2, obrnjen_red.1⟩

/-! ## Primer 3: do Proksime v enem letu -/

/-- Formula primera: τ je čas, v katerem s hitrostjo v mine skrčena pot L₀/γ; druga zveza je iz definicije γ.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#formula-leto
besedilo: »$\tau = \dfrac{L_0}{\gamma v}$, $\quad \gamma^2 = 1 + \left(\dfrac{\gamma v}{c}\right)^2$, $\quad E_k = (\gamma - 1)\,m c^2$« -/
theorem formula_leto (v c L₀ τ m : ℝ) (h : |v| < c) (hv : 0 < v) (hτ : v * τ = L₀ / gam v c) :
    τ = L₀ / (gam v c * v) ∧ gam v c ^ 2 = 1 + (gam v c * v / c) ^ 2 ∧ Kin m v c = (gam v c - 1) * m * c ^ 2 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have p := g_poz h
  refine ⟨?_, ?_, kin h m⟩
  · rw [eq_div_iff (by positivity)]; rw [eq_div_iff p.ne'] at hτ; linarith
  · linear_combination g_kv h
example := formula_leto 0.6 1 0.75 1 1 h0 (by norm_num) (by rw [g61]; norm_num)
/-- Potovanje, pri katerem v enem lastnem letu mine pot 4,24 (c = 1).
pomozno -/
theorem leto {v : ℝ} (h : |v| < 1) (hτ : v * 1 = 4.24 / gam v 1) : gam v 1 * v = 4.24 ∧ gam v 1 = √(1 + 4.24 ^ 2) ∧ v = 4.24 / √(1 + 4.24 ^ 2) := by
  have p := g_poz h
  have a : gam v 1 * v = 4.24 := by rw [eq_div_iff p.ne'] at hτ; linarith
  have b : gam v 1 = √(1 + 4.24 ^ 2) := by
    rw [eq_comm, sqrt_eq_iff_mul_self_eq (by positivity) p.le]
    have := g_c h; rw [← a]; linear_combination -this
  exact ⟨a, b, by rw [← b, eq_div_iff p.ne']; linarith⟩
/-- pomozno -/ theorem kor424 : 4.3563 < √(1 + 4.24 ^ 2 : ℝ) ∧ √(1 + 4.24 ^ 2 : ℝ) < 4.3564 := kor (by norm_num) (by norm_num) (by norm_num)
/-- Taka hitrost obstaja.
pomozno -/
theorem leto_p : |4.24 / √(1 + 4.24 ^ 2 : ℝ)| < 1 ∧ 4.24 / √(1 + 4.24 ^ 2 : ℝ) * 1 = 4.24 / gam (4.24 / √(1 + 4.24 ^ 2)) 1 := by
  obtain ⟨a, b⟩ := kor424; set r := √(1 + 4.24 ^ 2 : ℝ) with hr
  have r2 : r ^ 2 = 1 + 4.24 ^ 2 := sq_sqrt (by norm_num)
  have rp : 0 < r := by linarith
  refine ⟨by rw [abs_of_pos (by positivity), div_lt_one rp]; linarith, ?_⟩
  have : gam (4.24 / r) 1 = r := by
    unfold gam
    rw [show 1 - (4.24 / r) ^ 2 / 1 ^ 2 = (1 / r) ^ 2 by field_simp; rw [r2]; norm_num, sqrt_sq (by positivity), one_div_one_div]
  rw [this, mul_one]
/-- Primer 3, korak 1: pot L₀/γ mine na potničini uri v τ = 1.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#proksima-pogoj
besedilo: »Za potnico je pot skrčena na $L_0/\gamma$, zato $\tau = L_0 / (\gamma v)$. Od tod $\gamma v / c = 4{,}24$.« -/
theorem proksima_pogoj (v : ℝ) (h : |v| < 1) (hv : 0 < v) (hτ : v * 1 = 4.24 / gam v 1) : 1 = 4.24 / (gam v 1 * v) ∧ gam v 1 * v / 1 = 4.24 :=
  ⟨(formula_leto v 1 4.24 1 1 h hv hτ).1, by rw [div_one, (leto h hτ).1]⟩
example := proksima_pogoj _ leto_p.1 (by have := kor424.1; positivity) leto_p.2
/-- Primer 3, korak 2.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#proksima-gama
besedilo: »Iz definicije $\gamma$ velja $\gamma^2 (1 - v^2/c^2) = 1$, torej $\gamma^2 = 1 + (\gamma v/c)^2$. Dobimo $\gamma = \sqrt{1 + 4{,}24^2} \approx 4{,}356$.« -/
theorem proksima_gama (v : ℝ) (h : |v| < 1) (hτ : v * 1 = 4.24 / gam v 1) : gam v 1 ^ 2 * (1 - v ^ 2 / 1 ^ 2) = 1 ∧ gam v 1 ^ 2 = 1 + (gam v 1 * v / 1) ^ 2 ∧
    gam v 1 = √(1 + 4.24 ^ 2) ∧ |gam v 1 - 4.356| < 0.0005 := by
  have k := g_kv h; obtain ⟨a, b, -⟩ := leto h hτ
  refine ⟨k, by linear_combination k, b, ?_⟩
  obtain ⟨p, q⟩ := kor424; rw [b, abs_lt]; constructor <;> linarith
example := proksima_gama _ leto_p.1 leto_p.2
/-- Primer 3, korak 3.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#proksima-hitrost
besedilo: »Hitrost: $v/c = 4{,}24 / 4{,}356 \approx 0{,}9733$. Ladja mora leteti s $97{,}3\,\%$ svetlobne hitrosti.« -/
theorem proksima_hitrost (v : ℝ) (h : |v| < 1) (hτ : v * 1 = 4.24 / gam v 1) : v = 4.24 / gam v 1 ∧ |v - 0.9733| < 0.00005 ∧ |100 * v - 97.3| < 0.05 := by
  obtain ⟨-, b, d⟩ := leto h hτ; obtain ⟨p, q⟩ := kor424
  have r : 0 < √(1 + 4.24 ^ 2 : ℝ) := by linarith
  have x : 0.97327 < v ∧ v < 0.97331 := by rw [d]; constructor
                                           · rw [lt_div_iff₀ r]; linarith
                                           · rw [div_lt_iff₀ r]; linarith
  refine ⟨by linarith, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := proksima_hitrost _ leto_p.1 leto_p.2
/-- Primer 3, korak 4.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#proksima-podatka
besedilo: »$\gamma - 1 \approx 3{,}356$ in $c^2 = 9{,}00 \cdot 10^{16}\,\mathrm{m^2/s^2}$« -/
theorem proksima_podatka (v : ℝ) (h : |v| < 1) (hτ : v * 1 = 4.24 / gam v 1) : |gam v 1 - 1 - 3.356| < 0.0005 ∧ ((3.00 * 10 ^ 8) ^ 2 : ℝ) = 9.00 * 10 ^ 16 := by
  obtain ⟨p, q⟩ := kor424; rw [(leto h hτ).2.1]
  exact ⟨by rw [abs_lt]; constructor <;> linarith, by norm_num⟩
example := proksima_podatka _ leto_p.1 leto_p.2
/-- Premisli v Primeru 3: ladja z γ = √(1 + 4,24²), m = 1 kg, c = 3,00·10⁸ m/s.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#proksima-energija
besedilo: »$E_k \approx 3{,}356 \cdot 9{,}00 \cdot 10^{16}\,\mathrm{J} \approx 3{,}02 \cdot 10^{17}\,\mathrm{J}$ na kilogram.« -/
theorem proksima_energija (v : ℝ) (h : |v| < 3.00 * 10 ^ 8) (hg : gam v (3.00 * 10 ^ 8) = √(1 + 4.24 ^ 2)) :
    |Kin 1 v (3.00 * 10 ^ 8) - 3.02 * 10 ^ 17| < 0.005 * 10 ^ 17 ∧ |(3.356 * (9.00 * 10 ^ 16) : ℝ) - 3.02 * 10 ^ 17| < 0.005 * 10 ^ 17 := by
  obtain ⟨p, q⟩ := kor424; rw [kin h, hg]; generalize √(1 + 4.24 ^ 2 : ℝ) = r at p q
  constructor
  · rw [abs_lt]; constructor <;> linarith
  · norm_num [abs_lt]
/-- Enak delež hitrosti svetlobe da enak γ v vseh enotah.
pomozno -/
theorem enote (b c : ℝ) (hc : 0 < c) : gam (b * c) c = gam b 1 := by unfold gam; rw [mul_pow, mul_div_cancel_right₀ _ (by positivity), one_pow, div_one]
example := proksima_energija (4.24 / √(1 + 4.24 ^ 2) * (3.00 * 10 ^ 8)) (by rw [abs_mul, abs_of_pos (show (0 : ℝ) < 3.00 * 10 ^ 8 by norm_num)]; have := leto_p.1; nlinarith)
  (by rw [enote _ _ (by norm_num)]; exact (leto leto_p.1 leto_p.2).2.1)

/-! ## Pogoste napake in povzetek -/

/-- Med dogodkoma (0, 0) in (vΔt, Δt), ki sta v S' na istem mestu, v vsakem drugem sistemu (hitrost u) mine vsaj toliko časa.
pomozno -/
theorem najkrajsi {u v c Δt : ℝ} (hu : |u| < c) (h : |v| < c) (ht : 0 ≤ Δt) : lt v c (v * Δt) Δt ≤ lt u c (v * Δt) Δt := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have a := g_kv hu; have b := g_kv h; have pu := g_poz hu; have pv := g_poz h
  have q : 0 < 1 - u * v / c ^ 2 := by
    rw [sub_pos, div_lt_one (by positivity)]
    calc u * v ≤ |u| * |v| := by rw [← abs_mul]; exact le_abs_self _
      _ < c * c := mul_lt_mul'' hu h (abs_nonneg _) (abs_nonneg _)
      _ = c ^ 2 := by ring
  have s : 1 ≤ gam u c * gam v c * (1 - u * v / c ^ 2) := by
    refine (one_le_sq_iff₀ (by positivity)).1 ?_
    have e : (gam u c * gam v c * (1 - u * v / c ^ 2)) ^ 2 = (gam u c ^ 2 * (1 - u ^ 2 / c ^ 2)) * (gam v c ^ 2 * (1 - v ^ 2 / c ^ 2)) + (gam u c * gam v c * (u - v) / c) ^ 2 := by
      field_simp; ring
    rw [e, a, b]; nlinarith [sq_nonneg (gam u c * gam v c * (u - v) / c)]
  rw [lastni_dt h, div_le_iff₀ pv]
  calc Δt = 1 * Δt := (one_mul _).symm
    _ ≤ gam u c * gam v c * (1 - u * v / c ^ 2) * Δt := by gcongr
    _ = _ := by unfold lt; ring
/-- Pogoste napake: potnica (na mestu x = vt) ima τ = t/γ, kar je najmanj med časi v vseh sistemih (hitrost u); γt za v ≠ 0 ni njen čas.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#napaka-lastna-ura
besedilo: »Kdor potovalni čas potnice dobi kot $\gamma t$, je zamenjal vlogi. Lastni čas meri ura, ob kateri se oba dogodka zgodita na istem mestu, in je vedno *najkrajši*: $\tau = t/\gamma$.« -/
theorem napaka_ura (v c t : ℝ) (h : |v| < c) (hv : v ≠ 0) (ht : 0 < t) :
    lt v c (v * t) t = t / gam v c ∧ (∀ u, |u| < c → lt v c (v * t) t ≤ lt u c (v * t) t) ∧ lt v c (v * t) t ≠ gam v c * t := by
  have g := (g_ena h).2 hv
  refine ⟨lastni_dt h t, fun u hu => najkrajsi hu h ht.le, ?_⟩
  rw [lastni_dt h, ne_eq, div_eq_iff (g_poz h).ne']; nlinarith [mul_pos ht (sub_pos.2 g), mul_pos (mul_pos ht (sub_pos.2 g)) (sub_pos.2 g)]
example := napaka_ura 0.6 1 5 h0 (by norm_num) (by norm_num)
/-- Pogoste napake: palica miruje v S', konca sta v S odčitana ob istem času; izmerjena dolžina je največ L₀, enaka le pri v = 0.
besedilo-kratko: trditev je v lekciji en sam kratek stavek
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#lastna-najdaljsa
besedilo: »Lastna dolžina $L_0$ je vedno najdaljša.« -/
theorem lastna_najdaljsa (v c x₁ x₂ t L₀ : ℝ) (h : |v| < c) (hL : 0 < L₀) (h1 : lx v c x₂ t - lx v c x₁ t = L₀) : x₂ - x₁ ≤ L₀ ∧ (x₂ - x₁ = L₀ ↔ v = 0) := by
  have e := krcenje v c x₁ x₂ t _ _ h rfl rfl; rw [h1] at e
  obtain ⟨g1, g2⟩ := g_ena h
  refine ⟨by rw [e]; exact div_le_self hL.le g1, ⟨fun hh => ?_, fun hh => by rw [e, hh, g_nic, div_one]⟩⟩
  by_contra hv; rw [e] at hh; exact (div_lt_self hL (g2 hv)).ne hh
example := lastna_najdaljsa 0.6 1 0 4 0 5 h0 (by norm_num) (by unfold lx; rw [g61]; norm_num)
/-- Pogoste napake: brez člena vx/c² je γt vedno istega predznaka kot t; z njim se v Primeru 2 predznak obrne.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#napaka-socasnost
besedilo: »Kdor v $t' = \gamma(t - vx/c^2)$ izpusti člen $vx/c^2$, dobi $t' = \gamma t$ in nikoli ne opazi obrnjenega vrstnega reda kot v primeru 2.« -/
theorem napaka_socasnost : (∀ v c x t : ℝ, |v| < c → lt v c x t = gam v c * t - gam v c * (v * x / c ^ 2) ∧ (0 < t ↔ 0 < gam v c * t)) ∧ 0 < gam 0.6 1 * 1 ∧ lt 0.6 1 3 1 < 0 :=
  ⟨fun v c x t h => ⟨by unfold lt; ring, (mul_pos_iff_of_pos_left (g_poz h)).symm⟩, by rw [g61]; norm_num, by rw [svetilnik_t.2]; norm_num⟩
example := napaka_socasnost.1 0.6 1 3 1 h0
/-- Pogoste napake: za v > 0 in m > 0 sta oba izraza premajhna, prav tako mv.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#napaka-klasicna
besedilo: »$\tfrac12 mv^2$ ali $\tfrac12 \gamma m v^2$ sta pri $v$ blizu $c$ napačna. Pravilno je $E_k = (\gamma - 1)mc^2$; enako velja za $p = \gamma mv$ namesto $mv$.« -/
theorem napaka_klasicna (m v c : ℝ) (h : |v| < c) (hv : 0 < v) (hm : 0 < m) :
    1 / 2 * m * v ^ 2 < Kin m v c ∧ 1 / 2 * gam v c * m * v ^ 2 < Kin m v c ∧ Kin m v c = (gam v c - 1) * m * c ^ 2 ∧ Gib m v c = gam v c * m * v ∧ m * v < Gib m v c := by
  have g := (g_ena h).2 hv.ne'
  have k : 1 / 2 * gam v c * m * v ^ 2 < Kin m v c := by
    have e : Kin m v c = m * (gam v c ^ 2 * v ^ 2 / (gam v c + 1)) := by rw [← g_raz h, kin h]; ring
    have : 1 / 2 * gam v c * v ^ 2 < gam v c ^ 2 * v ^ 2 / (gam v c + 1) := by
      rw [lt_div_iff₀ (by linarith)]
      have : 0 < gam v c * v ^ 2 := by have := g_poz h; positivity
      nlinarith
    rw [e]; nlinarith
  have q : 0 < m * v ^ 2 := by positivity
  have q' : 0 < m * v := by positivity
  exact ⟨by nlinarith, k, kin h m, gib h m, by rw [gib h]; nlinarith⟩
example := napaka_klasicna 1 0.6 1 h0 (by norm_num) one_pos
/-- Povzetek: γ iz svetlobne ure, čas ure in dolžina palice iz Lorentzovih transformacij.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#povzetek-gama
besedilo: »$\gamma = 1/\sqrt{1 - v^2/c^2}$; podaljšanje časa $\Delta t = \gamma\,\Delta\tau$, krčenje dolžin $L = L_0/\gamma$.« -/
theorem povzetek_gama (v c : ℝ) (h : |v| < c) : (∀ d Δτ Δt, 0 ≤ Δτ → 0 ≤ Δt → Ura v c d Δτ Δt → Δt = 1 / √(1 - v ^ 2 / c ^ 2) * Δτ) ∧
    (∀ x₁ t₁ x₂ t₂, lx v c x₂ t₂ = lx v c x₁ t₁ → t₂ - t₁ = gam v c * (lt v c x₂ t₂ - lt v c x₁ t₁)) ∧
    ∀ x₁ x₂ t, x₂ - x₁ = (lx v c x₂ t - lx v c x₁ t) / gam v c :=
  ⟨fun _ _ _ a b u => by have := ura_g h a b u; rwa [gam] at this, fun x₁ t₁ x₂ t₂ => podaljsanje v c x₁ t₁ x₂ t₂ h, fun x₁ x₂ t => krcenje v c x₁ x₂ t _ _ h rfl rfl⟩
example := (povzetek_gama 0.6 1 h0).1 1 2 2.5 (by norm_num) (by norm_num) ura_p
example := (povzetek_gama 0.6 1 h0).2.1 0 0 3 5 (by norm_num [lx])
/-- Povzetek: transformaciji sta edini linearni zvezi, ki ustrezata načeloma; njuna limita za c → ∞.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#povzetek-lorentz
besedilo: »Lorentzove transformacije: $x' = \gamma(x - vt)$, $t' = \gamma(t - vx/c^2)$; pri $v \ll c$ preideta v Galilejevo.« -/
theorem povzetek_lorentz (v c g : ℝ) (X T : ℝ → ℝ → ℝ) (h : |v| < c) (hv : v ≠ 0) (hg : 0 < g) (h1 : ∀ x t, X x t = g * (x - v * t)) (h2 : ∀ x t, x = g * (X x t + v * T x t))
    (h3 : ∀ t, X (c * t) t = c * T (c * t) t) (x t : ℝ) : (X x t = gam v c * (x - v * t) ∧ T x t = gam v c * (t - v * x / c ^ 2)) ∧
      Tendsto (fun c => lx v c x t) atTop (𝓝 (x - v * t)) ∧ Tendsto (fun c => lt v c x t) atTop (𝓝 t) :=
  ⟨(izpeljava h hv hg h1 h2 h3).2 x t, (lim_xt v x t).2.2⟩
example := povzetek_lorentz 0.6 1 (gam 0.6 1) (lx 0.6 1) (lt 0.6 1) h0 (by norm_num) (g_poz h0) (fun _ _ => rfl) priL priB 3 1
/-- Povzetek: količine za delec z maso m in hitrostjo v; za m = 0 iz zveze med E in p.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#povzetek-energija
besedilo: »$p = \gamma m v$, $E = \gamma m c^2$, $E_0 = mc^2$, $E_k = (\gamma - 1)mc^2$, $E^2 = (pc)^2 + (mc^2)^2$; za foton $E = pc$.« -/
theorem povzetek_energija (m v c : ℝ) (h : |v| < c) : Gib m v c = gam v c * m * v ∧ Ene m v c = gam v c * m * c ^ 2 ∧ Ene m 0 c = m * c ^ 2 ∧ Kin m v c = (gam v c - 1) * m * c ^ 2 ∧
    Ene m v c ^ 2 = (Gib m v c * c) ^ 2 + (m * c ^ 2) ^ 2 ∧ ∀ E p : ℝ, 0 ≤ E → 0 ≤ p → E ^ 2 = (p * c) ^ 2 + (0 * c ^ 2) ^ 2 → E = p * c := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  exact ⟨gib h m, ene h m, ene0 hc m, kin h m, ep h m, fun E p hE hp e => foton E p c 0 hE hp hc rfl e⟩
example := povzetek_energija 1 0.6 1 h0
example := (povzetek_energija 1 0.6 1 h0).2.2.2.2.2 2 2 (by norm_num) (by norm_num) (by norm_num)
/-- Za izpit: zveza in obe limiti.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#izpit-energija
besedilo: »zvezo $E^2 = (pc)^2 + (mc^2)^2$, njeno limito za delec brez mase in klasično limito $E_k \approx \tfrac12 mv^2$;« -/
theorem izpit_energija (m v c : ℝ) (h : |v| < c) (hv : 0 < v) : Ene m v c ^ 2 = (Gib m v c * c) ^ 2 + (m * c ^ 2) ^ 2 ∧ Tendsto (fun c => Kin m v c) atTop (𝓝 (1 / 2 * m * v ^ 2)) ∧
    Tendsto (fun M : ℝ => √((Gib m v c * c) ^ 2 + (M * c ^ 2) ^ 2)) (𝓝 0) (𝓝 (|Gib m v c| * c)) := by
  have hc : 0 < c := hv.trans ((le_abs_self v).trans_lt h)
  refine ⟨ep h m, kin_lim m v, ?_⟩
  have : ContinuousAt (fun M : ℝ => √((Gib m v c * c) ^ 2 + (M * c ^ 2) ^ 2)) 0 := by fun_prop
  have e : √((Gib m v c * c) ^ 2 + (0 * c ^ 2) ^ 2) = |Gib m v c| * c := by rw [zero_mul, zero_pow two_ne_zero, add_zero, sqrt_sq_eq_abs, abs_mul, abs_of_pos hc]
  rw [ContinuousAt, e] at this; exact this
example := izpit_energija 1 0.6 1 h0 (by norm_num)

/-! ## Naloga 1: razpad piona -/

/-- Razpad mirujočega piona (mirovna energija A) v mion (B) in nevtrino brez mase; P, Q sta pc obeh delcev z znakom, E, F njuni energiji: skupna gibalna količina je nič,
energija se ohrani. -/
structure Pion (A B P Q E F : ℝ) : Prop where
  gibalna : P + Q = 0
  energija : A = E + F
  mion : E ^ 2 = P ^ 2 + B ^ 2
  nevtrino : F ^ 2 = Q ^ 2 + 0 ^ 2
  eE : 0 ≤ E
  eF : 0 ≤ F
/-- pomozno -/ theorem pion_r {A B P Q E F : ℝ} (hA : 0 < A) (h : Pion A B P Q E F) : F = |Q| ∧ |Q| = |P| ∧ E = A - |P| ∧ |P| = (A ^ 2 - B ^ 2) / (2 * A) := by
  have a := h.gibalna; have b := h.energija; have d := h.mion; have e := h.nevtrino
  have f : F = |Q| := by rw [← abs_of_nonneg h.eF]; exact (sq_eq_sq_iff_abs_eq_abs _ _).1 (by linarith)
  have g : |Q| = |P| := by rw [show Q = -P by linarith, abs_neg]
  have i : E = A - |P| := by linarith
  refine ⟨f, g, i, ?_⟩
  rw [eq_div_iff (by positivity)]; rw [i, ← sq_abs P] at d; linarith
/-- Velikost pc in energija miona.
pomozno -/
theorem pion_m {P Q E F : ℝ} (h : Pion 139.57 105.66 P Q E F) : (29.790 < |P| ∧ |P| < 29.791) ∧ 109.779 < E ∧ E < 109.780 := by
  obtain ⟨-, -, a, b⟩ := pion_r (by norm_num) h
  have : 29.790 < |P| ∧ |P| < 29.791 := by rw [b]; norm_num
  refine ⟨this, ?_⟩; rw [a]; constructor <;> linarith
/-- pomozno -/ noncomputable def Pz : ℝ := (139.57 ^ 2 - 105.66 ^ 2) / (2 * 139.57)
/-- pomozno -/ theorem pion_p : Pion 139.57 105.66 Pz (-Pz) (139.57 - Pz) Pz := by constructor <;> norm_num [Pz]
/-- Naloga 1, korak 1: v sistemu piona sta gibalni količini nasprotno enaki, energija nevtrina je pc.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#pion-gibalni
besedilo: »V sistemu piona je skupna gibalna količina nič, zato imata mion in nevtrino enako veliki in nasprotni gibalni količini $p$. Nevtrino brez mase ima energijo $E_\nu = pc$.« -/
theorem pion_gibalni (A B P Q E F : ℝ) (hA : 0 < A) (h : Pion A B P Q E F) : Q = -P ∧ |Q| = |P| ∧ F = |P| := by
  obtain ⟨a, b, -, -⟩ := pion_r hA h; exact ⟨by linarith [h.gibalna], b, a.trans b⟩
example := pion_gibalni _ _ _ _ _ _ (by norm_num) pion_p
/-- Naloga 1, korak 2: iz ohranitve energije in zveze med E in p.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#pion-izpeljava
besedilo: »Ohranitev energije: $m_\pi c^2 = E_\mu + pc$, torej $E_\mu = m_\pi c^2 - pc$. To vstavimo v $E_\mu^2 = (pc)^2 + (m_\mu c^2)^2$. Člen $(pc)^2$ se pokrajša in ostane $pc = \dfrac{(m_\pi c^2)^2 - (m_\mu c^2)^2}{2\,m_\pi c^2}$.« -/
theorem pion_izpeljava (A B P Q E F : ℝ) (hA : 0 < A) (h : Pion A B P Q E F) : A = E + |P| ∧ E = A - |P| ∧ (A - |P|) ^ 2 = |P| ^ 2 + B ^ 2 ∧ |P| = (A ^ 2 - B ^ 2) / (2 * A) := by
  obtain ⟨-, -, a, b⟩ := pion_r hA h; exact ⟨by linarith, a, by rw [← a, sq_abs]; exact h.mion, b⟩
example := pion_izpeljava _ _ _ _ _ _ (by norm_num) pion_p
/-- Naloga 1, korak 3.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#pion-pc
besedilo: »$pc = \dfrac{139{,}57^2 - 105{,}66^2}{2 \cdot 139{,}57} \approx 29{,}79\,\mathrm{MeV}$, torej $p \approx 29{,}79\,\mathrm{MeV}/c$.« -/
theorem pion_pc (P Q E F : ℝ) (h : Pion 139.57 105.66 P Q E F) : |P| = (139.57 ^ 2 - 105.66 ^ 2) / (2 * 139.57) ∧ |(|P| - 29.79)| < 0.005 := by
  obtain ⟨a, -⟩ := pion_m h
  exact ⟨(pion_r (by norm_num) h).2.2.2, by rw [abs_lt]; constructor <;> linarith [a.1, a.2]⟩
example := pion_pc _ _ _ _ pion_p
/-- Naloga 1, korak 4: razlike zaokroženih vrednosti so natančne, prava energija in kinetična energija se z njimi ujemata na dve decimalki.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#pion-energija
besedilo: »$E_\mu = 139{,}57 - 29{,}79 = 109{,}78\,\mathrm{MeV}$ in $E_k = 109{,}78 - 105{,}66 = 4{,}12\,\mathrm{MeV}$.« -/
theorem pion_energija (P Q E F : ℝ) (h : Pion 139.57 105.66 P Q E F) :
    (139.57 - 29.79 : ℝ) = 109.78 ∧ (109.78 - 105.66 : ℝ) = 4.12 ∧ |E - 109.78| < 0.005 ∧ |E - 105.66 - 4.12| < 0.005 := by
  obtain ⟨-, a, b⟩ := pion_m h
  refine ⟨by norm_num, by norm_num, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
example := pion_energija _ _ _ _ pion_p
/-- pomozno -/ theorem v_iz_ep {m v c : ℝ} (h : |v| < c) (hm : 0 < m) : v / c = Gib m v c * c / Ene m v c := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have := g_poz h; rw [gib h, ene h]; field_simp
/-- Naloga 1, korak 5: splošno v/c = pc/E; za mion z mc² = 105,66 in vrednostma iz razpada.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mion-hitrost
besedilo: »Iz $p = \gamma m v$ in $E = \gamma m c^2$ sledi $v/c = pc/E$. Za mion je $v/c = 29{,}79 / 109{,}78 \approx 0{,}271$ in $\gamma = 109{,}78 / 105{,}66 \approx 1{,}039$.« -/
theorem mion_hitrost (P Q E F m v c : ℝ) (h : Pion 139.57 105.66 P Q E F) (hv : |v| < c) (hm : 0 < m) (hB : m * c ^ 2 = 105.66) (hE : Ene m v c = E) (hP : Gib m v c * c = |P|) :
    v / c = Gib m v c * c / Ene m v c ∧ |v / c - 0.271| < 0.0005 ∧ gam v c = E / 105.66 ∧ |gam v c - 1.039| < 0.0005 ∧
      |(29.79 / 109.78 : ℝ) - 0.271| < 0.0005 ∧ |(109.78 / 105.66 : ℝ) - 1.039| < 0.0005 := by
  obtain ⟨⟨a, b⟩, d, e⟩ := pion_m h
  have k := v_iz_ep hv hm
  have g : gam v c = E / 105.66 := by rw [← hE, ene hv, mul_assoc, hB]; field_simp
  refine ⟨k, ?_, g, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  · have : 0 < E := by linarith
    rw [k, hE, hP, abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ this]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ this]; linarith
  · rw [g, abs_lt]; constructor
    · rw [lt_sub_iff_add_lt, lt_div_iff₀ (by norm_num)]; linarith
    · rw [sub_lt_iff_lt_add, div_lt_iff₀ (by norm_num)]; linarith
/-- Mion iz razpada piona obstaja (c = 1).
pomozno -/
theorem mion_p : |Pz / (139.57 - Pz)| < 1 ∧ Ene 105.66 (Pz / (139.57 - Pz)) 1 = 139.57 - Pz ∧ Gib 105.66 (Pz / (139.57 - Pz)) 1 * 1 = |Pz| := by
  have z : |Pz / (139.57 - Pz)| < 1 := by norm_num [Pz, abs_lt]
  have g : gam (Pz / (139.57 - Pz)) 1 = (139.57 - Pz) / 105.66 := by
    rw [g_t one_pos (mul_one _).symm (s := 105.66 / (139.57 - Pz)) (by norm_num [Pz]) (by norm_num [Pz]), one_div_div]
  refine ⟨z, by rw [ene z, g]; norm_num [Pz], by rw [gib z, g]; norm_num [Pz, abs_of_pos]⟩
example := mion_hitrost _ _ _ _ 105.66 (Pz / (139.57 - Pz)) 1 pion_p mion_p.1 (by norm_num) (by norm_num) mion_p.2.1 mion_p.2.2
/-- Naloga 1, korak 6: τ je lastni čas; ura na delcu ga pokaže v dogodku (vt, t) s t = γτ. Pot v tem času je pc/(mc²)·cτ.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mion-pot
besedilo: »V laboratoriju mion živi $\gamma\tau_\mu$ in v tem času preleti $s = \gamma v \tau_\mu = \dfrac{pc}{m_\mu c^2}\,c\,\tau_\mu$. Ker je $c\,\tau_\mu = 3{,}00 \cdot 10^8 \cdot 2{,}197 \cdot 10^{-6} \approx 659{,}1\,\mathrm{m}$, je $s = \dfrac{29{,}79}{105{,}66} \cdot 659{,}1 \approx 185{,}8\,\mathrm{m}$.« -/
theorem mion_pot (m v c τ t : ℝ) (h : |v| < c) (hm : 0 < m) (ht : lt v c (v * t) t = τ) :
    t = gam v c * τ ∧ v * t = gam v c * v * τ ∧ v * t = Gib m v c * c / (m * c ^ 2) * (c * τ) ∧
      |(3.00 * 10 ^ 8 * (2.197 * 10 ^ (-6 : ℤ)) : ℝ) - 659.1| < 0.05 ∧ |(29.79 / 105.66 * 659.1 : ℝ) - 185.8| < 0.05 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have p := g_poz h
  rw [lastni_dt h, div_eq_iff p.ne'] at ht
  refine ⟨by linarith, by rw [ht]; ring, ?_, by norm_num [abs_lt], by norm_num [abs_lt]⟩
  rw [gib h, ht]; field_simp
example := mion_pot 1 0.6 1 0.8 1 h0 one_pos (by rw [lastni_dt h0, g61]; norm_num)
/-- Seštevanje hitrosti: delec s hitrostjo u ima v S' hitrost u' = Δx'/Δt'; faktor zanjo je γ(u)γ(v)(1 − uv/c²).
pomozno -/
theorem hit {u v c : ℝ} (hu : |u| < c) (h : |v| < c) (u' : ℝ) (e : u' = lx v c (u * 1) 1 / lt v c (u * 1) 1) :
    |u'| < c ∧ gam u' c = gam u c * gam v c * (1 - u * v / c ^ 2) ∧ u' = (u - v) / (1 - u * v / c ^ 2) ∧ 0 < 1 - u * v / c ^ 2 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have a := g_kv hu; have b := g_kv h; have pu := g_poz hu; have pv := g_poz h
  have q : 0 < 1 - u * v / c ^ 2 := by
    rw [sub_pos, div_lt_one (by positivity)]
    calc u * v ≤ |u| * |v| := by rw [← abs_mul]; exact le_abs_self _
      _ < c * c := mul_lt_mul'' hu h (abs_nonneg _) (abs_nonneg _)
      _ = c ^ 2 := by ring
  have e' : u' = (u - v) / (1 - u * v / c ^ 2) := by
    rw [e, lx, lt, mul_one, mul_one, mul_div_mul_left _ _ pv.ne', mul_comm v u]
  generalize hq : 1 - u * v / c ^ 2 = w at q e' ⊢
  have k : w ^ 2 * (1 - u' ^ 2 / c ^ 2) = (1 - u ^ 2 / c ^ 2) * (1 - v ^ 2 / c ^ 2) := by
    rw [e']
    have : w ^ 2 * (1 - ((u - v) / w) ^ 2 / c ^ 2) = w ^ 2 - (u - v) ^ 2 / c ^ 2 := by field_simp
    rw [this, ← hq]; field_simp; ring
  have z : 0 < 1 - u' ^ 2 / c ^ 2 := pos_of_mul_pos_right (by rw [k]; exact mul_pos (gp hu) (gp h)) (by positivity)
  have hu' : |u'| < c := by
    rw [sub_pos, div_lt_one (by positivity)] at z; exact abs_lt_of_sq_lt_sq z hc.le
  refine ⟨hu', ?_, e', q⟩
  refine (pow_left_inj₀ (g_poz hu').le (by positivity) two_ne_zero).1 (mul_right_cancel₀ z.ne' ?_)
  rw [g_kv hu']; calc (1 : ℝ) = (gam u c ^ 2 * (1 - u ^ 2 / c ^ 2)) * (gam v c ^ 2 * (1 - v ^ 2 / c ^ 2)) := by rw [a, b, one_mul]
    _ = gam u c ^ 2 * gam v c ^ 2 * (w ^ 2 * (1 - u' ^ 2 / c ^ 2)) := by rw [k]; ring
    _ = _ := by ring
/-- Energija in gibalna količina v S' iz količin v S.
pomozno -/
theorem par {u v c : ℝ} (hu : |u| < c) (h : |v| < c) (m u' : ℝ) (e : u' = lx v c (u * 1) 1 / lt v c (u * 1) 1) :
    Ene m u' c = gam v c * (Ene m u c - v * Gib m u c) ∧ Gib m u' c = gam v c * (Gib m u c - v * Ene m u c / c ^ 2) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  obtain ⟨a, b, d, q⟩ := hit hu h u' e
  rw [ene a, ene hu, gib a, gib hu, b]
  refine ⟨by field_simp, ?_⟩
  have k : ∀ w : ℝ, w ≠ 0 → gam u c * gam v c * w * m * ((u - v) / w) = gam u c * gam v c * m * (u - v) := fun w hw => by field_simp
  rw [d, k _ q.ne']; field_simp
/-- Obratna transformacija: delec ima v S' (hitrost v) hitrost u', v S pa u.
pomozno -/
theorem par' {u' v c : ℝ} (hu : |u'| < c) (h : |v| < c) (m u : ℝ) (e : u = lx (-v) c (u' * 1) 1 / lt (-v) c (u' * 1) 1) :
    Ene m u c = gam v c * (Ene m u' c + v * Gib m u' c) ∧ Gib m u c = gam v c * (Gib m u' c + v * Ene m u' c / c ^ 2) := by
  have := par hu (v := -v) (by rwa [abs_neg]) m u e
  have g : gam (-v) c = gam v c := by unfold gam; rw [neg_sq]
  rw [g] at this; exact ⟨by rw [this.1]; ring, by rw [this.2]; ring⟩
/-- Naloga 1, korak 7: v sistemu piona ima mion hitrost u', v laboratoriju u (premik na čas po obratni transformaciji); energija je γ(E' + vp').
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mion-laboratorij
besedilo: »Za (c) je sistem piona $S'$, ki se giblje z $v = 0{,}9\,c$, $\gamma = 1/\sqrt{1 - 0{,}81} \approx 2{,}294$. Iz obratne transformacije para $(E/c,\,p)$ dobimo $E = \gamma\,(E' + v p')$, kjer je $v p' = 0{,}9 \cdot 29{,}79 \approx 26{,}81\,\mathrm{MeV}$.« -/
theorem mion_laboratorij (m u u' v c : ℝ) (hc : 0 < c) (hv : v = 0.9 * c) (hu : |u'| < c) (e : u = lx (-v) c (u' * 1) 1 / lt (-v) c (u' * 1) 1) :
    gam v c = 1 / √(1 - 0.81) ∧ |gam v c - 2.294| < 0.0005 ∧ Ene m u c = gam v c * (Ene m u' c + v * Gib m u' c) ∧ v * Gib m u' c = 0.9 * (Gib m u' c * c) ∧
      |(0.9 * 29.79 : ℝ) - 26.81| < 0.005 := by
  have h : |v| < c := by rw [hv, abs_lt]; constructor <;> linarith
  obtain ⟨a, b⟩ := g90 hc hv
  refine ⟨?_, by rw [abs_lt]; constructor <;> linarith, (par' hu h m u e).1, by rw [hv]; ring, by norm_num [abs_lt]⟩
  unfold gam; rw [hv, mul_pow, mul_div_cancel_right₀ _ (by positivity)]; norm_num
example := mion_laboratorij 1 _ 0.6 0.9 1 one_pos (by norm_num) h0 rfl
/-- Naloga 1, korak 8: naprej p' = +|P|, nazaj p' = −|P|; račun z zaokroženimi vrednostmi, natančni energiji se od zapisanih ločita za manj kot 0,1.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mion-naprej-nazaj
besedilo: »Mion naprej ($p' = +p$): $E \approx 2{,}294 \cdot (109{,}78 + 26{,}81) \approx 313{,}3\,\mathrm{MeV}$. Mion nazaj ($p' = -p$): $E \approx 2{,}294 \cdot (109{,}78 - 26{,}81) \approx 190{,}3\,\mathrm{MeV}$.« -/
theorem naprej_nazaj (P Q E F g : ℝ) (h : Pion 139.57 105.66 P Q E F) (hg : g = gam (0.9 * 1) 1) :
    |(2.294 * (109.78 + 26.81) : ℝ) - 313.3| < 0.05 ∧ |(2.294 * (109.78 - 26.81) : ℝ) - 190.3| < 0.05 ∧ |g * (E + 0.9 * |P|) - 313.3| < 0.1 ∧ |g * (E - 0.9 * |P|) - 190.3| < 0.1 := by
  obtain ⟨⟨a, b⟩, d, e⟩ := pion_m h; obtain ⟨p, q⟩ := g90 one_pos (v := 0.9 * 1) rfl; rw [← hg] at p q
  refine ⟨by norm_num [abs_lt], by norm_num [abs_lt], ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> nlinarith
example := naprej_nazaj _ _ _ _ _ pion_p rfl
/-- Naloga 1, korak 9: transformacija gibalne količine (pc = γ(p'c + (v/c)E')), račun z zaokroženimi vrednostmi in natančno na 0,1.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mion-gibalna
besedilo: »$pc = \gamma\,(p'c + \tfrac{v}{c} E') \approx 2{,}294 \cdot (29{,}79 + 0{,}9 \cdot 109{,}78) \approx 295{,}0\,\mathrm{MeV}$. Preverba: $\sqrt{313{,}3^2 - 295{,}0^2} \approx 105{,}5\,\mathrm{MeV}$, kar se do zaokrožitve ujema z $m_\mu c^2$.« -/
theorem mion_gibalna (m u u' v c : ℝ) (hu : |u'| < c) (h : |v| < c) (e : u = lx (-v) c (u' * 1) 1 / lt (-v) c (u' * 1) 1) :
    Gib m u c * c = gam v c * (Gib m u' c * c + v / c * Ene m u' c) ∧ |(2.294 * (29.79 + 0.9 * 109.78) : ℝ) - 295.0| < 0.05 ∧ |√(313.3 ^ 2 - 295.0 ^ 2 : ℝ) - 105.5| < 0.05 ∧
      ∀ P Q E F : ℝ, Pion 139.57 105.66 P Q E F → |gam (0.9 * 1) 1 * (|P| + 0.9 * E) - 295.0| < 0.05 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  refine ⟨by rw [(par' hu h m u e).2]; field_simp, by norm_num [abs_lt], ?_, fun P Q E F k => ?_⟩
  · obtain ⟨a, b⟩ := kor (x := 313.3 ^ 2 - 295.0 ^ 2) (lo := 105.46) (hi := 105.54) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · obtain ⟨⟨a, b⟩, d, e⟩ := pion_m k; obtain ⟨p, q⟩ := g90 one_pos (v := 0.9 * 1) rfl
    rw [abs_lt]; constructor <;> nlinarith
example := mion_gibalna 1 _ 0.6 0.9 1 h0 (by norm_num [abs_lt]) rfl
example := (mion_gibalna 1 _ 0.6 0.9 1 h0 (by norm_num [abs_lt]) rfl).2.2.2 _ _ _ _ pion_p
/-- Naloga 1, korak 10: pot je pc/(mc²)·cτ kot v koraku 6, zdaj s pc = 295,0.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#mion-pot-naprej
besedilo: »Povprečna pot: $s = \dfrac{295{,}0}{105{,}66} \cdot 659{,}1 \approx 1840\,\mathrm{m}$.« -/
theorem pot_naprej (m v c τ t : ℝ) (h : |v| < c) (hm : 0 < m) (hB : m * c ^ 2 = 105.66) (hp : Gib m v c * c = 295.0) (hτ : c * τ = 659.1) (ht : lt v c (v * t) t = τ) :
    v * t = 295.0 / 105.66 * 659.1 ∧ |v * t - 1840| < 5 := by
  have e := (mion_pot m v c τ t h hm ht).2.2.1
  rw [hB, hp, hτ] at e; exact ⟨e, by rw [e]; norm_num [abs_lt]⟩
/-- Delec z dano količino pc = P in mirovno energijo B obstaja (c = 1).
pomozno -/
theorem delec_p {B P : ℝ} (hB : 0 < B) : |P / √(P ^ 2 + B ^ 2)| < 1 ∧ Gib B (P / √(P ^ 2 + B ^ 2)) 1 * 1 = P := by
  have s : 0 < √(P ^ 2 + B ^ 2) := by positivity
  have s2 : √(P ^ 2 + B ^ 2) ^ 2 = P ^ 2 + B ^ 2 := sq_sqrt (by positivity)
  generalize √(P ^ 2 + B ^ 2) = r at s s2 ⊢
  have g : gam (P / r) 1 = r / B := by rw [g_t one_pos (mul_one _).symm (s := B / r) (by positivity) (by field_simp; linarith), one_div_div]
  have z : |P / r| < 1 := by rw [abs_div, abs_of_pos s, div_lt_one s]; exact abs_lt_of_sq_lt_sq (by nlinarith) s.le
  exact ⟨z, by rw [gib z, g]; field_simp⟩
/-- pomozno -/ theorem delec_295 : |295.0 / √(295.0 ^ 2 + 105.66 ^ 2 : ℝ)| < 1 ∧ Gib 105.66 (295.0 / √(295.0 ^ 2 + 105.66 ^ 2)) 1 * 1 = 295.0 ∧
    ∀ τ : ℝ, lt (295.0 / √(295.0 ^ 2 + 105.66 ^ 2)) 1 (295.0 / √(295.0 ^ 2 + 105.66 ^ 2) * (gam (295.0 / √(295.0 ^ 2 + 105.66 ^ 2)) 1 * τ)) (gam (295.0 / √(295.0 ^ 2 + 105.66 ^ 2)) 1 * τ) = τ := by
  obtain ⟨a, b⟩ := delec_p (B := 105.66) (P := 295.0) (by norm_num)
  exact ⟨a, b, fun τ => by rw [lastni_dt a]; exact mul_div_cancel_left₀ _ (g_poz a).ne'⟩
example := pot_naprej 105.66 _ 1 659.1 _ delec_295.1 (by norm_num) (by norm_num) delec_295.2.1 (by norm_num) (delec_295.2.2 659.1)

/-! ## Naloga 2: ladja in blisk (sekunde, metri, c = 3,00·10⁸) -/

/-- Hitrost svetlobe iz naloge. -/
def c0 : ℝ := 3.00 * 10 ^ 8
/-- pomozno -/ theorem c0p : 0 < c0 := by norm_num [c0]
/-- pomozno -/ theorem g8 : gam (0.8 * c0) c0 = 5 / 3 := g80 c0p rfl
/-- Naloga 2, korak 1: blisk do nosa (600 = ct₁') in nazaj (600 = c(t₂' − t₁')).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#blisk-v-ladji
besedilo: »Blisk do nosa potrebuje $t'_1 = \dfrac{600}{3{,}00 \cdot 10^8}\,\mathrm{s} = 2{,}00\,\mathrm{\mu s}$, nazaj prav toliko. Odboj: $(x'_1, t'_1) = (600\,\mathrm{m};\ 2{,}00\,\mathrm{\mu s})$. Vrnitev: $(x'_2, t'_2) = (0;\ 4{,}00\,\mathrm{\mu s})$.« -/
theorem blisk_ladja (t₁ t₂ : ℝ) (h1 : c0 * t₁ = 600) (h2 : c0 * (t₂ - t₁) = 600) : t₁ = 600 / (3.00 * 10 ^ 8) ∧ t₁ = 2.00 * 10 ^ (-6 : ℤ) ∧ t₂ - t₁ = t₁ ∧ t₂ = 4.00 * 10 ^ (-6 : ℤ) := by
  unfold c0 at h1 h2
  have a : t₁ = 2.00 * 10 ^ (-6 : ℤ) := by norm_num at h1 ⊢; linarith
  refine ⟨by rw [a]; norm_num, a, ?_, ?_⟩ <;> norm_num at * <;> linarith
example := blisk_ladja (2 * 10 ^ (-6 : ℤ)) (4 * 10 ^ (-6 : ℤ)) (by norm_num [c0]) (by norm_num [c0])
/-- Naloga 2, korak 2: γ in obratni transformaciji.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#ladja-gama
besedilo: »Pri $v = 0{,}8\,c$ je $\gamma = 1/\sqrt{1 - 0{,}64} = 1/0{,}6 \approx 1{,}667$. Obratni transformaciji sta $x = \gamma\,(x' + v t')$ in $t = \gamma\,(t' + v x'/c^2)$.« -/
theorem ladja_gama (v c x t : ℝ) (hc : 0 < c) (hv : v = 0.8 * c) : gam v c = 1 / √(1 - 0.64) ∧ gam v c = 1 / 0.6 ∧ |gam v c - 1.667| < 0.0005 ∧
    x = gam v c * (lx v c x t + v * lt v c x t) ∧ t = gam v c * (lt v c x t + v * lx v c x t / c ^ 2) := by
  obtain ⟨a, b, d⟩ := elektron_gama v c hc hv; obtain ⟨e, f⟩ := obrat (m8 hc hv) x t
  exact ⟨a, b, d, e.symm, f.symm⟩
example := ladja_gama 0.8 1 1 1 one_pos (by norm_num)
/-- pomozno -/ theorem nazaj {x t x' t' : ℝ} (a : lx (0.8 * c0) c0 x t = x') (b : lt (0.8 * c0) c0 x t = t') :
    x = (x' + 0.8 * (c0 * t')) / 0.6 ∧ t = (t' + 0.8 * x' / c0) / 0.6 := by
  obtain ⟨e, f⟩ := obrat (m8 c0p rfl) x t; rw [a, b, g8] at e f; have := c0p
  exact ⟨by rw [← e]; ring, by rw [← f]; field_simp; ring⟩
/-- Naloga 2, korak 3: dogodek, ki ima v S' koordinati (600, 2,00·10⁻⁶).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#odboj
besedilo: »Odboj: $v t'_1 = 0{,}8 \cdot 600 = 480\,\mathrm{m}$, zato $x_1 = \dfrac{600 + 480}{0{,}6} = 1800\,\mathrm{m}$. Člen $v x'_1/c^2 = 0{,}8 \cdot 2{,}00 = 1{,}60\,\mathrm{\mu s}$, zato $t_1 = \dfrac{2{,}00 + 1{,}60}{0{,}6} = 6{,}00\,\mathrm{\mu s}$.« -/
theorem odboj (x t : ℝ) (a : lx (0.8 * c0) c0 x t = 600) (b : lt (0.8 * c0) c0 x t = 2.00 * 10 ^ (-6 : ℤ)) :
    0.8 * c0 * (2.00 * 10 ^ (-6 : ℤ)) = 480 ∧ (0.8 * 600 : ℝ) = 480 ∧ x = (600 + 480) / 0.6 ∧ x = 1800 ∧ 0.8 * c0 * 600 / c0 ^ 2 = 1.60 * 10 ^ (-6 : ℤ) ∧
      t = (2.00 + 1.60) / 0.6 * 10 ^ (-6 : ℤ) ∧ t = 6.00 * 10 ^ (-6 : ℤ) := by
  obtain ⟨e, f⟩ := nazaj a b; rw [e, f]; norm_num [c0]
/-- pomozno -/ theorem naprej8 (x t : ℝ) : lx (0.8 * c0) c0 x t = 5 / 3 * (x - 0.8 * c0 * t) ∧ lt (0.8 * c0) c0 x t = 5 / 3 * (t - 0.8 * c0 * x / c0 ^ 2) := by
  unfold lx lt; rw [g8]; exact ⟨rfl, rfl⟩
example := odboj 1800 (6 * 10 ^ (-6 : ℤ)) (by rw [(naprej8 _ _).1]; norm_num [c0]) (by rw [(naprej8 _ _).2]; norm_num [c0])
/-- Naloga 2, korak 4: dogodek, ki ima v S' koordinati (0, 4,00·10⁻⁶).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#vrnitev
besedilo: »Vrnitev: $v t'_2 = 0{,}8 \cdot 1200 = 960\,\mathrm{m}$, zato $x_2 = \dfrac{0 + 960}{0{,}6} = 1600\,\mathrm{m}$ in $t_2 = \dfrac{4{,}00 + 0}{0{,}6} \approx 6{,}67\,\mathrm{\mu s}$.« -/
theorem vrnitev (x t : ℝ) (a : lx (0.8 * c0) c0 x t = 0) (b : lt (0.8 * c0) c0 x t = 4.00 * 10 ^ (-6 : ℤ)) :
    0.8 * c0 * (4.00 * 10 ^ (-6 : ℤ)) = 960 ∧ (0.8 * 1200 : ℝ) = 960 ∧ x = (0 + 960) / 0.6 ∧ x = 1600 ∧ t = (4.00 + 0) / 0.6 * 10 ^ (-6 : ℤ) ∧ |t - 6.67 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  obtain ⟨e, f⟩ := nazaj a b; rw [e, f]; norm_num [c0, abs_lt]
/-- pomozno -/ theorem vr_p : lx (0.8 * c0) c0 1600 (4 / 0.6 * 10 ^ (-6 : ℤ)) = 0 ∧ lt (0.8 * c0) c0 1600 (4 / 0.6 * 10 ^ (-6 : ℤ)) = 4.00 * 10 ^ (-6 : ℤ) := by
  rw [(naprej8 _ _).1, (naprej8 _ _).2]; norm_num [c0]
example := vrnitev _ _ vr_p.1 vr_p.2
/-- Naloga 2, korak 5: nos je pri L + vt, rep pri vt; blisk ct dohiti nos ob t₁, nato gre nazaj (ct₁ − c(t − t₁)) in sreča rep ob t₂. L je skrčena dolžina ladje.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#neposredni-racun
besedilo: »Neposredno v sistemu postaje: ladja je skrčena na $L = 600 \cdot 0{,}6 = 360\,\mathrm{m}$. Blisk dohiteva nos z relativno hitrostjo $c - v = 0{,}2\,c$: $t_1 = \dfrac{360}{0{,}2 \cdot 3{,}00 \cdot 10^8}\,\mathrm{s} = 6{,}00\,\mathrm{\mu s}$. Nazaj se blisk in rep približujeta s $c + v = 1{,}8\,c$: $\dfrac{360}{1{,}8 \cdot 3{,}00 \cdot 10^8}\,\mathrm{s} \approx 0{,}67\,\mathrm{\mu s}$. Skupaj $6{,}67\,\mathrm{\mu s}$, enako kot v koraku 4.« -/
theorem neposredni (L t₁ t₂ : ℝ) (hL : L = 600 / gam (0.8 * c0) c0) (h1 : c0 * t₁ = L + 0.8 * c0 * t₁) (h2 : c0 * t₁ - c0 * (t₂ - t₁) = 0.8 * c0 * t₂) :
    L = 600 * 0.6 ∧ L = 360 ∧ c0 - 0.8 * c0 = 0.2 * c0 ∧ t₁ = 360 / (0.2 * c0) ∧ t₁ = 6.00 * 10 ^ (-6 : ℤ) ∧ c0 + 0.8 * c0 = 1.8 * c0 ∧ t₂ - t₁ = 360 / (1.8 * c0) ∧
      |t₂ - t₁ - 0.67 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) ∧ |t₂ - 6.67 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ) := by
  have l : L = 360 := by rw [hL, g8]; norm_num
  rw [l] at h1
  have a : t₁ = 6.00 * 10 ^ (-6 : ℤ) := by unfold c0 at h1; norm_num at h1 ⊢; linarith
  have b : t₂ = 4 / 0.6 * 10 ^ (-6 : ℤ) := by rw [a] at h2; unfold c0 at h2; norm_num at h2 ⊢; linarith
  rw [a, b, l]; norm_num [c0, abs_lt]
example := neposredni 360 (6 * 10 ^ (-6 : ℤ)) (4 / 0.6 * 10 ^ (-6 : ℤ)) (by rw [g8]; norm_num) (by norm_num [c0]) (by norm_num [c0])
/-- Naloga 2, korak 6: legi iz časov v koraku 5 (t₂ = 4,00/0,6 µs, zaokroženo 6,67).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#preverba-lege
besedilo: »Še preverba lege: odboj je pri $x_1 = c\,t_1 = 3{,}00 \cdot 10^8 \cdot 6{,}00 \cdot 10^{-6} = 1800\,\mathrm{m}$, rep pa je ob $t_2$ pri $x_2 = v\,t_2 = 0{,}8 \cdot 3{,}00 \cdot 10^8 \cdot 6{,}67 \cdot 10^{-6} \approx 1600\,\mathrm{m}$. Oboje se ujema.« -/
theorem preverba_lege : c0 * (6.00 * 10 ^ (-6 : ℤ)) = 1800 ∧ |0.8 * c0 * (6.67 * 10 ^ (-6 : ℤ)) - 1600| < 1 ∧ 0.8 * c0 * (4.00 / 0.6 * 10 ^ (-6 : ℤ)) = 1600 := by norm_num [c0, abs_lt]
/-- Naloga 2, korak 7: odhod (0, 0) in vrnitev sta v S' na istem mestu, odboj pa je pri x' = 600; tam čas ni γ-krat daljši.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kdaj-podaljsanje
besedilo: »Odhod in vrnitev bliska se v $S'$ zgodita na istem mestu (v repu), zato je $4{,}00\,\mathrm{\mu s}$ lastni čas in velja $t_2 = \gamma\,t'_2 = 1{,}667 \cdot 4{,}00 \approx 6{,}67\,\mathrm{\mu s}$. Odhod in odboj pa sta v $S'$ na različnih mestih ($\Delta x' = 600\,\mathrm{m}$). Tu prispeva še člen $v\,\Delta x'/c^2$ in dobimo $6{,}00\,\mathrm{\mu s}$ namesto $\gamma \cdot 2{,}00 \approx 3{,}33\,\mathrm{\mu s}$.« -/
theorem kdaj_podaljsanje (x₁ t₁ x₂ t₂ : ℝ) (a₁ : lx (0.8 * c0) c0 x₁ t₁ = 600) (b₁ : lt (0.8 * c0) c0 x₁ t₁ = 2.00 * 10 ^ (-6 : ℤ)) (a₂ : lx (0.8 * c0) c0 x₂ t₂ = 0)
    (b₂ : lt (0.8 * c0) c0 x₂ t₂ = 4.00 * 10 ^ (-6 : ℤ)) :
    t₂ = gam (0.8 * c0) c0 * (4.00 * 10 ^ (-6 : ℤ)) ∧ |(1.667 * 4.00 : ℝ) - 6.67| < 0.005 ∧ t₁ = 6.00 * 10 ^ (-6 : ℤ) ∧ t₁ ≠ gam (0.8 * c0) c0 * (2.00 * 10 ^ (-6 : ℤ)) ∧
      |gam (0.8 * c0) c0 * 2.00 - 3.33| < 0.005 ∧ t₁ = gam (0.8 * c0) c0 * (2.00 * 10 ^ (-6 : ℤ) + 0.8 * c0 * 600 / c0 ^ 2) := by
  obtain ⟨-, f⟩ := nazaj a₁ b₁; obtain ⟨-, k⟩ := nazaj a₂ b₂; rw [f, k, g8]; norm_num [c0, abs_lt]
example := kdaj_podaljsanje 1800 (6 * 10 ^ (-6 : ℤ)) _ _ (by rw [(naprej8 _ _).1]; norm_num [c0]) (by rw [(naprej8 _ _).2]; norm_num [c0]) vr_p.1 vr_p.2
/-- Naloga 2, korak 8: koordinate obeh dogodkov; zveza Δt = γΔt' velja (za v ≠ 0) natanko za dogodka na istem mestu v S'.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#ladja-odgovor
besedilo: »Odgovor: v sistemu postaje je odboj pri $x_1 = 1800\,\mathrm{m}$ ob $t_1 = 6{,}00\,\mathrm{\mu s}$, vrnitev pri $x_2 = 1600\,\mathrm{m}$ ob $t_2 \approx 6{,}67\,\mathrm{\mu s}$. Zveza $\Delta t = \gamma\,\Delta t'$ velja le za dogodka, ki sta v $S'$ na istem mestu.« -/
theorem ladja_odgovor (v c x t : ℝ) (h : |v| < c) (hv : v ≠ 0) : (t = gam v c * lt v c x t ↔ lx v c x t = 0) ∧
    (∀ x₁ t₁ x₂ t₂, lx (0.8 * c0) c0 x₁ t₁ = 600 → lt (0.8 * c0) c0 x₁ t₁ = 2.00 * 10 ^ (-6 : ℤ) → lx (0.8 * c0) c0 x₂ t₂ = 0 → lt (0.8 * c0) c0 x₂ t₂ = 4.00 * 10 ^ (-6 : ℤ) →
      x₁ = 1800 ∧ t₁ = 6.00 * 10 ^ (-6 : ℤ) ∧ x₂ = 1600 ∧ |t₂ - 6.67 * 10 ^ (-6 : ℤ)| < 0.005 * 10 ^ (-6 : ℤ)) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  refine ⟨?_, fun x₁ t₁ x₂ t₂ a b d e => ⟨(odboj _ _ a b).2.2.2.1, (odboj _ _ a b).2.2.2.2.2.2, (vrnitev _ _ d e).2.2.2.1, (vrnitev _ _ d e).2.2.2.2.2⟩⟩
  have o := (obrat h x t).2
  constructor
  · intro k
    have : gam v c * (v * lx v c x t / c ^ 2) = 0 := by linear_combination o + k
    have p := g_poz h
    have : v * lx v c x t / c ^ 2 = 0 := (mul_eq_zero.1 this).resolve_left p.ne'
    have : v * lx v c x t = 0 := (div_eq_zero_iff.1 this).resolve_right (by positivity)
    exact (mul_eq_zero.1 this).resolve_left hv
  · intro k; rw [k] at o; linear_combination -o
example := ladja_odgovor 0.6 1 3 5 h0 (by norm_num)
example := (ladja_odgovor 0.6 1 3 5 h0 (by norm_num)).2 1800 (6 * 10 ^ (-6 : ℤ)) _ _ (by rw [(naprej8 _ _).1]; norm_num [c0]) (by rw [(naprej8 _ _).2]; norm_num [c0]) vr_p.1 vr_p.2

/-! ## Naloga 3: izpeljavi iz transformacij -/

/-- Naloga 3, korak 1: razlike koordinat dveh dogodkov.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#razlike
besedilo: »Ker so transformacije linearne, veljajo tudi za razlike koordinat dveh dogodkov: $\Delta x' = \gamma\,(\Delta x - v\,\Delta t)$, $\Delta t' = \gamma\,(\Delta t - v\,\Delta x/c^2)$, obratno pa $\Delta x = \gamma\,(\Delta x' + v\,\Delta t')$ in $\Delta t = \gamma\,(\Delta t' + v\,\Delta x'/c^2)$.« -/
theorem razlike (v c x₁ t₁ x₂ t₂ dx dt dx' dt' : ℝ) (h : |v| < c) (e1 : dx = x₂ - x₁) (e2 : dt = t₂ - t₁) (e3 : dx' = lx v c x₂ t₂ - lx v c x₁ t₁) (e4 : dt' = lt v c x₂ t₂ - lt v c x₁ t₁) :
    dx' = gam v c * (dx - v * dt) ∧ dt' = gam v c * (dt - v * dx / c ^ 2) ∧ dx = gam v c * (dx' + v * dt') ∧ dt = gam v c * (dt' + v * dx' / c ^ 2) := by
  obtain ⟨a, b⟩ := raz v c x₁ t₁ x₂ t₂; rw [a, ← e1, ← e2] at e3; rw [b, ← e1, ← e2] at e4
  rw [e3, e4]; exact ⟨rfl, rfl, (obrat h dx dt).1.symm, (obrat h dx dt).2.symm⟩
example := razlike 0.6 1 0 0 3 1 _ _ _ _ h0 rfl rfl rfl rfl
/-- Naloga 3, korak 2: ura miruje v S' na mestu a (je pri obeh tikih ob njej); razlika njenih kazanj je razlika t'.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#tika-ure
besedilo: »Dogodka sta dva zaporedna tika te ure. Pogoj: zgodita se na istem mestu v $S'$, $\Delta x' = 0$, in $\Delta t' = \Delta\tau$ je lastni čas.« -/
theorem tika_ure (v c a τ₁ τ₂ x₁ t₁ x₂ t₂ : ℝ) (h1 : lx v c x₁ t₁ = a ∧ lt v c x₁ t₁ = τ₁) (h2 : lx v c x₂ t₂ = a ∧ lt v c x₂ t₂ = τ₂) :
    lx v c (x₂ - x₁) (t₂ - t₁) = 0 ∧ lt v c (x₂ - x₁) (t₂ - t₁) = τ₂ - τ₁ := by
  obtain ⟨a, b⟩ := raz v c x₁ t₁ x₂ t₂; rw [← a, ← b, h1.1, h1.2, h2.1, h2.2]; exact ⟨sub_self _, rfl⟩
example := tika_ure 0.6 1 0 0 4 0 0 3 5 (by simp [lx, lt]) (by rw [lx, lt, g61]; norm_num)
/-- Naloga 3, korak 3: iz obratnih enačb za Δx' = 0.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#podaljsanje-izpeljava
besedilo: »Iz obratne enačbe za čas sledi $\Delta t = \gamma\,(\Delta\tau + 0) = \gamma\,\Delta\tau$. V $S$ se tika zgodita na različnih mestih, $\Delta x = \gamma v\,\Delta\tau$, zato ju $S$ izmeri z dvema svojima usklajenima urama.« -/
theorem podaljsanje_izpeljava (v c dx dt τ : ℝ) (h : |v| < c) (hx : lx v c dx dt = 0) (ht : lt v c dx dt = τ) :
    dt = gam v c * (τ + 0) ∧ dt = gam v c * τ ∧ dx = gam v c * v * τ ∧ (v ≠ 0 → 0 < τ → dx ≠ 0) := by
  obtain ⟨a, b⟩ := obrat h dx dt; rw [hx, ht] at a b
  have e : dx = gam v c * v * τ := by linear_combination -a
  refine ⟨by linear_combination -b, by linear_combination -b, e, fun hv hτ => ?_⟩
  rw [e]; exact mul_ne_zero (mul_ne_zero (g_poz h).ne' hv) hτ.ne'
example := podaljsanje_izpeljava 0.6 1 3 5 4 h0 (by rw [lx, g61]; norm_num) (by rw [lt, g61]; norm_num)
example := (podaljsanje_izpeljava 0.6 1 3 5 4 h0 (by rw [lx, g61]; norm_num) (by rw [lt, g61]; norm_num)).2.2.2 (by norm_num) (by norm_num)
/-- Naloga 3, korak 4: konca palice mirujeta v S' na mestih a, b; odčitka ob istem času t v S imata Δt = 0 in Δx' = L₀ ob vsakem t.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#odcitka
besedilo: »Palica miruje v $S'$ vzdolž osi $x'$, njena lastna dolžina je $L_0 = \Delta x'$. Dolžino gibajoče se palice v $S$ določimo tako, da legi obeh koncev odčitamo ob istem času v $S$. Dogodka sta torej »odčitek levega konca« in »odčitek desnega konca«. Pogoj: $\Delta t = 0$, in $L = \Delta x$.« -/
theorem odcitka (v c a b x₁ x₂ t : ℝ) (h1 : lx v c x₁ t = a) (h2 : lx v c x₂ t = b) : t - t = 0 ∧ lx v c (x₂ - x₁) 0 = b - a ∧ gam v c * (x₂ - x₁) = b - a := by
  have k := (raz v c x₁ t x₂ t).1; rw [h1, h2, sub_self] at k
  exact ⟨sub_self t, k.symm, by rw [k]; unfold lx; ring⟩
example := odcitka 0.6 1 0 5 0 4 0 (by simp [lx]) (by rw [lx, g61]; norm_num)
/-- Naloga 3, korak 5: Δt = 0, Δx = L; odčitka v S' nista sočasna (v ≠ 0, L ≠ 0).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#krcenje-izpeljava
besedilo: »Iz $\Delta x' = \gamma\,(\Delta x - v\,\Delta t)$ sledi $L_0 = \gamma\,L$, torej $L = L_0/\gamma$. Ker palica v $S'$ miruje, ni pomembno, da odčitka v $S'$ nista sočasna: $\Delta t' = -\gamma\,v\,L/c^2 \neq 0$.« -/
theorem krcenje_izpeljava (v c L L₀ : ℝ) (h : |v| < c) (hv : v ≠ 0) (hL : L ≠ 0) (e : lx v c L 0 = L₀) :
    L₀ = gam v c * L ∧ L = L₀ / gam v c ∧ lt v c L 0 = -(gam v c * v * L / c ^ 2) ∧ lt v c L 0 ≠ 0 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have p := g_poz h
  have a : L₀ = gam v c * L := by rw [← e]; unfold lx; ring
  have b : lt v c L 0 = -(gam v c * v * L / c ^ 2) := by unfold lt; ring
  exact ⟨a, by rw [a]; field_simp, b, by rw [b]; exact neg_ne_zero.2 (div_ne_zero (mul_ne_zero (mul_ne_zero p.ne' hv) hL) (by positivity))⟩
example := krcenje_izpeljava 0.6 1 4 5 h0 (by norm_num) (by norm_num) (by rw [lx, g61]; norm_num)
/-- Naloga 3, korak 6: isti enačbi, različna pogoja. Δx' = 0 (ura): Δt' ≤ Δt; Δt = 0 (palica): Δx ≤ Δx'.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#razlika-pogojev
besedilo: »Pri uri je razmik med dogodkoma nič v prostoru sistema, v katerem ura miruje ($\Delta x' = 0$). Pri palici je razmik nič v času sistema, v katerem se palica giblje ($\Delta t = 0$). Zato je v prvem primeru količina iz mirovnega sistema ($\Delta\tau$) najmanjša, v drugem ($L_0$) največja.« -/
theorem razlika_pogojev (v c : ℝ) (h : |v| < c) (hv : v ≠ 0) : (∀ dx dt, lx v c dx dt = 0 → 0 < dt → dt = gam v c * lt v c dx dt ∧ lt v c dx dt < dt) ∧
    ∀ dx dt, dt = 0 → 0 < dx → lx v c dx dt = gam v c * dx ∧ dx < lx v c dx dt := by
  have g := (g_ena h).2 hv; have p := g_poz h
  constructor
  · intro dx dt hx ht
    have e := (podaljsanje_izpeljava v c dx dt _ h hx rfl).2.1
    have q : 0 < lt v c dx dt := pos_of_mul_pos_right (by rw [← e]; exact ht) p.le
    exact ⟨e, by nlinarith⟩
  · rintro dx dt rfl hx
    have e : lx v c dx 0 = gam v c * dx := by unfold lx; ring
    exact ⟨e, by rw [e]; nlinarith⟩
example := razlika_pogojev 0.6 1 h0 (by norm_num)
example := (razlika_pogojev 0.6 1 h0 (by norm_num)).1 3 5 (by norm_num [lx]) (by norm_num)
example := (razlika_pogojev 0.6 1 h0 (by norm_num)).2 4 0 rfl (by norm_num)
/-- Interval je v obeh sistemih enak.
pomozno -/
theorem interval {v c : ℝ} (h : |v| < c) (dx dt : ℝ) : c ^ 2 * lt v c dx dt ^ 2 - lx v c dx dt ^ 2 = c ^ 2 * dt ^ 2 - dx ^ 2 := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have k := g_kv h
  calc _ = (gam v c ^ 2 * (1 - v ^ 2 / c ^ 2)) * (c ^ 2 * dt ^ 2 - dx ^ 2) := by unfold lx lt; field_simp; ring
    _ = _ := by rw [k, one_mul]
/-- Naloga 3, korak 7: dt = γτ, dx = γvτ.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#preverba-interval
besedilo: »Preverba z invarianto: za tika ure je $c^2\Delta t^2 - \Delta x^2 = \gamma^2 (c^2 - v^2)\,\Delta\tau^2 = c^2\Delta\tau^2$, enako kot v $S'$.« -/
theorem preverba_interval (v c dx dt τ : ℝ) (h : |v| < c) (hx : lx v c dx dt = 0) (ht : lt v c dx dt = τ) :
    c ^ 2 * dt ^ 2 - dx ^ 2 = gam v c ^ 2 * (c ^ 2 - v ^ 2) * τ ^ 2 ∧ gam v c ^ 2 * (c ^ 2 - v ^ 2) * τ ^ 2 = c ^ 2 * τ ^ 2 ∧ c ^ 2 * τ ^ 2 = c ^ 2 * lt v c dx dt ^ 2 - lx v c dx dt ^ 2 := by
  obtain ⟨-, a, b, -⟩ := podaljsanje_izpeljava v c dx dt τ h hx ht
  exact ⟨by rw [a, b]; ring, by rw [g_c h], by rw [hx, ht]; ring⟩
example := preverba_interval 0.6 1 3 5 4 h0 (by rw [lx, g61]; norm_num) (by rw [lt, g61]; norm_num)
/-- Naloga 3, korak 8: oba pogoja sta (za v ≠ 0) tudi potrebna.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#sklep-pogoja
besedilo: »$\Delta t = \gamma\,\Delta\tau$ velja za dogodka na istem mestu v mirovnem sistemu ure; $L = L_0/\gamma$ velja za sočasna odčitka koncev v sistemu, v katerem se palica giblje.« -/
theorem sklep_pogoja (v c dx dt : ℝ) (h : |v| < c) (hv : v ≠ 0) : (dt = gam v c * lt v c dx dt ↔ lx v c dx dt = 0) ∧ (dx = lx v c dx dt / gam v c ↔ dt = 0) := by
  refine ⟨(ladja_odgovor v c dx dt h hv).1, ?_⟩
  have p := g_poz h
  rw [eq_div_iff p.ne', lx, mul_comm dx, mul_right_inj' p.ne', eq_sub_iff_add_eq, add_eq_left, mul_eq_zero, or_iff_right hv]
example := sklep_pogoja 0.6 1 3 5 h0 (by norm_num)

/-! ## Drugače: interval, izpeljava transformacij, štirivektor -/

/-- Z analogijo: transformacija ohrani interval; za pot do Proksime je koren intervala potničin lastni čas.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#interval-proksima
besedilo: »Lorentzova transformacija je podoben »zasuk« med prostorom in časom. Premeša $x$ in $t$, ohrani pa **interval** $c^2\Delta t^2 - \Delta x^2$. Za potovanje do Proksime v sistemu Zemlje velja $4{,}3265^2 - 4{,}24^2 \approx 0{,}741$, koren pa je $0{,}861$: natanko lastni čas potnice, ki ima v svojem sistemu $\Delta x' = 0$.« -/
theorem interval_proksima : (∀ v c dx dt : ℝ, |v| < c → c ^ 2 * lt v c dx dt ^ 2 - lx v c dx dt ^ 2 = c ^ 2 * dt ^ 2 - dx ^ 2) ∧ |(4.3265 ^ 2 - 4.24 ^ 2 : ℝ) - 0.741| < 0.0005 ∧
    |√(4.3265 ^ 2 - 4.24 ^ 2 : ℝ) - 0.861| < 0.0005 ∧ √(1 ^ 2 * (4.24 / 0.98) ^ 2 - 4.24 ^ 2) = lt 0.98 1 4.24 (4.24 / 0.98) ∧ lx 0.98 1 4.24 (4.24 / 0.98) = 0 := by
  have hv : |(0.98 : ℝ)| < 1 := by norm_num [abs_lt]
  obtain ⟨-, x0, e, -, -⟩ := deset_mesecev (4.24 / 0.98) (by norm_num)
  refine ⟨fun v c dx dt h => interval h dx dt, by norm_num [abs_lt], ?_, ?_, x0⟩
  · obtain ⟨a, b⟩ := kor (x := 4.3265 ^ 2 - 4.24 ^ 2) (lo := 0.8607) (hi := 0.8611) (by norm_num) (by norm_num) (by norm_num)
    rw [abs_lt]; constructor <;> linarith
  · rw [← interval hv, x0, zero_pow two_ne_zero, sub_zero, one_pow, one_mul, sqrt_sq]
    rw [e]; have := g_poz hv; positivity
example := interval_proksima.1 0.6 1 3 5 h0
/-- Z analogijo: časovna os ladje je x = vt; ob vsakem t > 0 je pred njo svetlobna črta x = ct, a se ji os z rastočo hitrostjo poljubno približa.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#casovna-os
besedilo: »Časovna os ladje se nagne proti svetlobni črti $x = ct$, nikoli pa je ne preseže.« -/
theorem casovna_os (c t : ℝ) (ht : 0 < t) : (∀ v, |v| < c → |v * t| < c * t) ∧ Tendsto (fun v => v * t) (𝓝[<] c) (𝓝 (c * t)) := by
  refine ⟨fun v h => by rw [abs_mul, abs_of_pos ht]; gcongr, ?_⟩
  have : ContinuousAt (fun v : ℝ => v * t) c := by fun_prop
  exact this.mono_left nhdsWithin_le_nhds
example := casovna_os 1 2 two_pos
example := (casovna_os 1 2 two_pos).1 0.6 h0
/-- Bolj natančno: izhodišče x' = 0 ustreza x = vt; edina linearna zveza x' = ax + bt s to lastnostjo je a(x − vt); svetlobni blisk ima x = ct in x' = ct'.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#nastavek
besedilo: »Zahtevamo linearno zvezo $x' = \gamma(x - vt)$, saj mora izhodišče $S'$ ($x' = 0$) ustrezati $x = vt$.« -/
theorem nastavek (v a b : ℝ) (h : ∀ t, a * (v * t) + b * t = 0) (x t : ℝ) : a * x + b * t = a * (x - v * t) := by have := h 1; linear_combination t * this
example := nastavek 2 3 (-6) (fun t => by ring) 1 1
/-- Bolj natančno: blisk x = ct, x' = ct' v prvi zvezi.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#blisk-1
besedilo: »$$c\,t' = \gamma\,(c - v)\,t$$« -/
theorem blisk_1 (v c g x t x' t' : ℝ) (h1 : x' = g * (x - v * t)) (a : x = c * t) (b : x' = c * t') : c * t' = g * (c - v) * t := by rw [← b, h1, a]; ring
example := blisk_1 0.6 1 1.25 1 1 0.5 0.5 (by norm_num) (by norm_num) (by norm_num)
/-- Bolj natančno: blisk v obratni zvezi.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#blisk-2
besedilo: »$$c\,t = \gamma\,(c + v)\,t'$$« -/
theorem blisk_2 (v c g x t x' t' : ℝ) (h2 : x = g * (x' + v * t')) (a : x = c * t) (b : x' = c * t') : c * t = g * (c + v) * t' := by rw [← a, h2, b]; ring
example := blisk_2 0.6 1 1.25 1 1 0.5 0.5 (by norm_num) (by norm_num) (by norm_num)
/-- Bolj natančno: zmnožek enačb za blisk (t, t' > 0, g > 0), nato izločitev x' iz obeh zvez.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#gama-iz-bliska
besedilo: »Zmnožek obeh enačb da $c^2 = \gamma^2 (c^2 - v^2)$, torej $\gamma = 1/\sqrt{1 - v^2/c^2}$. Ko iz obeh linearnih zvez izločimo $x'$, dobimo $t' = \gamma(t - vx/c^2)$.« -/
theorem gama_iz_bliska (v c g t t' : ℝ) (h : |v| < c) (hv : v ≠ 0) (hg : 0 < g) (ht : 0 < t) (ht' : 0 < t') (h1 : c * t' = g * (c - v) * t) (h2 : c * t = g * (c + v) * t') :
    c ^ 2 = g ^ 2 * (c ^ 2 - v ^ 2) ∧ g = 1 / √(1 - v ^ 2 / c ^ 2) ∧ ∀ x t x' t', x' = g * (x - v * t) → x = g * (x' + v * t') → t' = g * (t - v * x / c ^ 2) := by
  have hc : 0 < c := (abs_nonneg v).trans_lt h
  have e : c ^ 2 = g ^ 2 * (c ^ 2 - v ^ 2) := by
    refine mul_right_cancel₀ (mul_pos ht ht').ne' ?_
    linear_combination c * t * h1 + g * (c - v) * t * h2
  have k := g_c h
  have q : 0 < c ^ 2 - v ^ 2 := pos_of_mul_pos_right (by rw [← e]; positivity) (by positivity)
  have gg : g = gam v c := (pow_left_inj₀ hg.le (g_poz h).le two_ne_zero).1 (mul_right_cancel₀ q.ne' (e.symm.trans k.symm))
  refine ⟨e, gg, fun x t x' t' a b => mul_left_cancel₀ (mul_ne_zero hg.ne' hv) ?_⟩
  have e' : g ^ 2 * (1 - v ^ 2 / c ^ 2) = 1 := by rw [gg]; exact g_kv h
  rw [a] at b; linear_combination -b - x * e'
example := gama_iz_bliska 0.6 1 1.25 2 1 h0 (by norm_num) (by norm_num) two_pos one_pos (by norm_num) (by norm_num)
example := (gama_iz_bliska 0.6 1 1.25 2 1 h0 (by norm_num) (by norm_num) two_pos one_pos (by norm_num) (by norm_num)).2.2 1 1 0.5 0.5 (by norm_num) (by norm_num)
/-- Bolj natančno: u' je hitrost delca v S', izračunana iz transformiranega premika in časa.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#stirivektor-e
besedilo: »$$E' = \gamma\,(E - v p)$$« -/
theorem stirivektor_e (m u u' v c : ℝ) (hu : |u| < c) (h : |v| < c) (e : u' = lx v c (u * 1) 1 / lt v c (u * 1) 1) : Ene m u' c = gam v c * (Ene m u c - v * Gib m u c) := (par hu h m u' e).1
example := stirivektor_e 1 0.8 _ 0.6 1 (by norm_num [abs_lt]) h0 rfl
/-- Bolj natančno: gibalna količina v S'.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#stirivektor-p
besedilo: »$$p' = \gamma\left(p - \frac{v E}{c^2}\right)$$« -/
theorem stirivektor_p (m u u' v c : ℝ) (hu : |u| < c) (h : |v| < c) (e : u' = lx v c (u * 1) 1 / lt v c (u * 1) 1) : Gib m u' c = gam v c * (Gib m u c - v * Ene m u c / c ^ 2) := (par hu h m u' e).2
example := stirivektor_p 1 0.8 _ 0.6 1 (by norm_num [abs_lt]) h0 rfl
/-- Bolj natančno: vrednost E² − (pc)² je v S in v S' enaka (mc²)².
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#invarianta
besedilo: »Invarianta je $E^2 - (pc)^2 = (mc^2)^2$, analog intervala. Zato je masa delca enaka v vseh sistemih.« -/
theorem invarianta (m u u' v c : ℝ) (hu : |u| < c) (h : |v| < c) (e : u' = lx v c (u * 1) 1 / lt v c (u * 1) 1) :
    Ene m u c ^ 2 - (Gib m u c * c) ^ 2 = (m * c ^ 2) ^ 2 ∧ Ene m u' c ^ 2 - (Gib m u' c * c) ^ 2 = Ene m u c ^ 2 - (Gib m u c * c) ^ 2 := by
  rw [ep hu, ep (hit hu h u' e).1]; constructor <;> ring
example := invarianta 1 0.8 _ 0.6 1 (by norm_num [abs_lt]) h0 rfl
/-- Bolj natančno: γ − 1 je med ½v²/c² in ½γ²v²/c² (zato γ ≈ 1 + ½v²/c² z napako reda v⁴/c⁴), limiti za c → ∞.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#klasicna-limita
besedilo: »**Klasična limita.** Za $v \ll c$ razvijemo $\gamma \approx 1 + \tfrac12 v^2/c^2$. Tedaj je $E_k = (\gamma - 1)mc^2 \approx \tfrac12 mv^2$ in $p \approx mv$.« -/
theorem klasicna_limita (m v : ℝ) : (∀ c, |v| < c → 1 + 1 / 2 * (v ^ 2 / c ^ 2) ≤ gam v c ∧ gam v c - (1 + 1 / 2 * (v ^ 2 / c ^ 2)) ≤ gam v c ^ 2 * (v ^ 2 / c ^ 2) ^ 2) ∧
    Tendsto (fun c => Kin m v c) atTop (𝓝 (1 / 2 * m * v ^ 2)) ∧ Tendsto (fun c => Gib m v c) atTop (𝓝 (m * v)) := by
  refine ⟨fun c h => ?_, kin_lim m v, ?_⟩
  · have k := g_kv h; have g1 := (g_ena h).1
    have hc : 0 < c := (abs_nonneg v).trans_lt h
    generalize v ^ 2 / c ^ 2 = b at k ⊢; generalize gam v c = g at *
    have b1 : g ^ 2 * b = (g - 1) * (g + 1) := by linear_combination -k
    have p : 0 < g ^ 2 := by positivity
    have d : 0 ≤ g - 1 := sub_nonneg.2 g1
    constructor
    · have : g ^ 2 * b ≤ g ^ 2 * (2 * (g - 1)) := by rw [b1]; nlinarith [mul_nonneg d d, mul_nonneg d (mul_nonneg d d)]
      linarith [le_of_mul_le_mul_left this p]
    · refine le_of_mul_le_mul_left ?_ p
      have e1 : g ^ 2 * (g - (1 + 1 / 2 * b)) = (g - 1) ^ 2 * (2 * g + 1) / 2 := by linear_combination -1 / 2 * b1
      have e2 : g ^ 2 * (g ^ 2 * b ^ 2) = (g - 1) ^ 2 * (g + 1) ^ 2 := by linear_combination (g ^ 2 * b + (g - 1) * (g + 1)) * b1
      rw [e1, e2]; nlinarith [mul_nonneg (sq_nonneg (g - 1)) (sq_nonneg g), sq_nonneg (g - 1)]
  · have := ((g_lim v).mul_const m).mul_const v; rw [one_mul] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop |v|] with c hc
    rw [gib hc]
example := (klasicna_limita 1 0.6).1 1 h0

/-! ## Preveri se -/

/-- Preveri se 1, povratna informacija: med odhodom in prihodom je potnica pri obeh dogodkih, drugi opazovalec izmeri γ-krat več.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-lastni-cas
besedilo: »lastni čas je najkrajši, drugi opazovalci izmerijo $\gamma$-krat daljšega.« -/
theorem kviz_lastni (v c t : ℝ) (h : |v| < c) (hv : v ≠ 0) (ht : 0 < t) : t = gam v c * lt v c (v * t) t ∧ lt v c (v * t) t < t := by
  have e := lastni_dt h t; have g := (g_ena h).2 hv
  rw [e]; exact ⟨by have := g_poz h; field_simp, div_lt_self ht g⟩
example := kviz_lastni 0.6 1 5 h0 (by norm_num) (by norm_num)
/-- Preveri se 2: faktorji pri 0,99 c, 0,9 c in 0,5 c.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-gama
besedilo: »$\gamma$ je odvisen samo od $v$: $7{,}09$ (mion), $2{,}29$ (elektron), $1{,}15$ (proton).« -/
theorem kviz_gama : |gam 0.99 1 - 7.09| < 0.005 ∧ |gam 0.9 1 - 2.29| < 0.005 ∧ |gam 0.5 1 - 1.15| < 0.005 := by
  obtain ⟨a, b⟩ := g_m (b := 0.99) (v := 0.99) one_pos (by norm_num) 7.088 7.09 (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨d, e⟩ := g_m (b := 0.9) (v := 0.9) one_pos (by norm_num) 2.294 2.295 (by norm_num) (by norm_num) (by norm_num)
  obtain ⟨f, g⟩ := g_m (b := 0.5) (v := 0.5) one_pos (by norm_num) 1.1546 1.1548 (by norm_num) (by norm_num) (by norm_num)
  refine ⟨?_, ?_, ?_⟩ <;> rw [abs_lt] <;> constructor <;> linarith
/-- pomozno -/ theorem g40 {v c : ℝ} (hc : 0 < c) (hv : v = 0.4 * c) : 1.09108 < gam v c ∧ gam v c < 1.0911 := g_m hc hv _ _ (by norm_num) (by norm_num) (by norm_num)
/-- Preveri se 3, povratna informacija: klasično se p = mv podvoji, γ pa se poveča.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-klasicna-p
besedilo: »To bi veljalo za klasično $p = mv$. Relativistično se poveča tudi $\gamma$.« -/
theorem kviz_klasicna (m c : ℝ) (hc : 0 < c) : m * (0.8 * c) = 2 * (m * (0.4 * c)) ∧ gam (0.4 * c) c < gam (0.8 * c) c := by
  refine ⟨by ring, ?_⟩
  rw [g80 hc rfl]; linarith [(g40 hc rfl).2]
example := kviz_klasicna 1 1 one_pos
/-- Preveri se 3: razmerje gibalnih količin je natančno 2γ(0,8c)/γ(0,4c).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-trikrat
besedilo: »$p = \gamma m v$: $\gamma$ zraste z $1{,}09$ na $1{,}67$, $v$ se podvoji, skupaj $\approx 3{,}06$-krat.« -/
theorem kviz_trikrat (m c : ℝ) (hc : 0 < c) (hm : 0 < m) : |gam (0.4 * c) c - 1.09| < 0.005 ∧ |gam (0.8 * c) c - 1.67| < 0.005 ∧ |Gib m (0.8 * c) c / Gib m (0.4 * c) c - 3.06| < 0.005 := by
  obtain ⟨a, b⟩ := g40 hc rfl
  have p : 0 < gam (0.4 * c) c := by linarith
  have h4 : |0.4 * c| < c := by rw [abs_lt]; constructor <;> linarith
  have e : Gib m (0.8 * c) c / Gib m (0.4 * c) c = 10 / 3 / gam (0.4 * c) c := by rw [gib h4, gib (m8 hc rfl), g80 hc rfl]; field_simp; norm_num
  refine ⟨by rw [abs_lt]; constructor <;> linarith, by rw [g80 hc rfl]; norm_num [abs_lt], ?_⟩
  rw [e, abs_lt]; constructor
  · rw [lt_sub_iff_add_lt, lt_div_iff₀ p]; linarith
  · rw [sub_lt_iff_lt_add, div_lt_iff₀ p]; linarith
example := kviz_trikrat 1 1 one_pos one_pos
/-- pomozno -/ theorem m6 {v c : ℝ} (hc : 0 < c) (hv : v = 0.6 * c) : |v| < c := by rw [hv, abs_lt]; constructor <;> linarith
/-- Preveri se 4, povratna informacija: klasični izraz da 168,9 namesto 234,6.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-klasicna-energija
besedilo: »To je klasični $\tfrac12 m v^2$« -/
theorem kviz_klasicna_energija (m v c : ℝ) (hc : 0 < c) (hv : v = 0.6 * c) (hm : m * c ^ 2 = 938.3) : |1 / 2 * m * v ^ 2 - 168.9| < 0.05 ∧ 1 / 2 * m * v ^ 2 < Kin m v c - 65 := by
  have : 1 / 2 * m * v ^ 2 = 0.18 * 938.3 := by rw [hv]; linear_combination 0.18 * hm
  rw [this, kin (m6 hc hv), g60 hc hv, mul_assoc, hm]; norm_num [abs_lt]
example := kviz_klasicna_energija 938.3 0.6 1 one_pos (by norm_num) (by norm_num)
/-- Preveri se 4, povratna informacija: celotna energija je 1172,9, za mirovno energijo prevelika.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-celotna
besedilo: »To je celotna energija $\gamma m c^2$; mirovne energije nisi odštel.« -/
theorem kviz_celotna (m v c : ℝ) (hc : 0 < c) (hv : v = 0.6 * c) (hm : m * c ^ 2 = 938.3) : |Ene m v c - 1172.9| < 0.05 ∧ Ene m v c - Kin m v c = 938.3 := by
  rw [ene (m6 hc hv), kin (m6 hc hv), g60 hc hv, mul_assoc, mul_assoc, hm]; norm_num [abs_lt]
example := kviz_celotna 938.3 0.6 1 one_pos (by norm_num) (by norm_num)
/-- Preveri se 4: kinetična energija protona.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-proton
besedilo: »$\gamma = 1{,}25$, $E_k = (\gamma - 1)\,mc^2 = 0{,}25 \cdot 938{,}3\,\mathrm{MeV} \approx 234{,}6\,\mathrm{MeV}$.« -/
theorem kviz_proton (m v c : ℝ) (hc : 0 < c) (hv : v = 0.6 * c) (hm : m * c ^ 2 = 938.3) : gam v c = 1.25 ∧ Kin m v c = 0.25 * 938.3 ∧ |Kin m v c - 234.6| < 0.05 := by
  rw [kin (m6 hc hv), g60 hc hv, mul_assoc, hm]; norm_num [abs_lt]
example := kviz_proton 938.3 0.6 1 one_pos (by norm_num) (by norm_num)
/-- pomozno -/ theorem g81 : gam 0.8 1 = 5 / 3 := g80 one_pos (by norm_num)
/-- Preveri se 5, povratna informacija: γt = 8,33, pravilen t' je manjši za γvx/c².
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-brez-clena
besedilo: »To je $\gamma t$: izpustil si člen $v x / c^2$« -/
theorem kviz_brez_clena : |gam 0.8 1 * 5 - 8.33| < 0.005 ∧ lt 0.8 1 2 5 = gam 0.8 1 * 5 - gam 0.8 1 * (0.8 * 2 / 1 ^ 2) ∧ lt 0.8 1 2 5 ≠ gam 0.8 1 * 5 := by
  unfold lt; rw [g81]; norm_num [abs_lt]
/-- Preveri se 5, povratna informacija: t/γ = 3,00, a dogodek ni na mestu ladje (x' ≠ 0).
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-ni-lastni
besedilo: »To je $t/\gamma$, formula za lastni čas, a dogodek ni na mestu ladje.« -/
theorem kviz_ni_lastni : 5 / gam 0.8 1 = 3.00 ∧ lx 0.8 1 2 5 ≠ 0 ∧ lt 0.8 1 2 5 ≠ 5 / gam 0.8 1 := by unfold lt lx; rw [g81]; norm_num
/-- Preveri se 5: čas dogodka (2, 5) v sistemu ladje.
trditev: UNI-ULFMF-MODERNA1/posebna-teorija-relativnosti#kviz-cas
besedilo: »$t' = \gamma\,(t - v x/c^2) = 1{,}667 \cdot (5 - 0{,}8 \cdot 2) \approx 5{,}67$ leta.« -/
theorem kviz_cas : lt 0.8 1 2 5 = gam 0.8 1 * (5 - 0.8 * 2 / 1 ^ 2) ∧ |(1.667 * (5 - 0.8 * 2) : ℝ) - 5.67| < 0.005 ∧ |lt 0.8 1 2 5 - 5.67| < 0.005 := by
  unfold lt; rw [g81]; norm_num [abs_lt]

end Evklid.Lekcije.UNI_ULFMF_MODERNA1.PosebnaTeorijaRelativnosti
