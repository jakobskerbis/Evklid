/-
vir: content/lessons/FIZ-OS-9/magneti-in-magnetno-polje.md
sha256: c309f6e63461ad18e7524aaf883d029d9eb9f0d479a43d7fbd5b519cf1a2112b
Model: azimut je realno število stopinj od severa v smeri urinega kazalca; `smer x` = (vzhodna, severna komponenta) enotskega vektorja z azimutom x. Igla kompasa kaže v smer
z azimutom δ (odklon proti vzhodu), azimut na kompasu je kot od igle do cilja v smeri urinega kazalca. Razrezan magnet je n kosov v vrsti, `pol i konec` je pol na
levem ali desnem koncu kosa i (predpostavka iz lekcije: vsak kos ima severni pol na levi in južnega na desni). Pola se odbijata, če sta enaka, sicer se privlačita (pravilo lekcije). Dolžine so v m.
Ni v Leanu: magnetni poli in njihove sile, tudi da ima vsak kos spet oba pola (izkustveno dejstvo), feromagnetne snovi, silnice, Zemljino polje, vrednost odklona v Sloveniji, poskusi, simulacija, prispodobe,
zgodbe, navodila. Obrazec α_k = α_z − δ je dokazan za 0 ≤ δ ≤ α_z < 360, za α_z < δ < 360 pa α_z − δ + 360 (`povzetek_odklon`).
-/
module

public import Mathlib

@[expose] public section

namespace Evklid.Lekcije.FIZ_OS_9.MagnetiInMagnetnoPolje

open Real

/-- Stopinje v radianih. -/
noncomputable def st (x : ℝ) : ℝ := x * π / 180
/-- Smer z azimutom x: (vzhod, sever). -/
noncomputable def smer (x : ℝ) : ℝ × ℝ := (sin (st x), cos (st x))

/-- Magnetna pola. -/
inductive Pol where
  | severni
  | juzni
deriving DecidableEq

/-- Konca kosa. -/
inductive Konec where
  | levi
  | desni
deriving DecidableEq

/-- Pol na koncu kosa i, če ima celi magnet severni pol na levem koncu. -/
def pol {n : ℕ} (_i : Fin n) : Konec → Pol
  | .levi => .severni
  | .desni => .juzni

/-- Vsi konci n kosov. -/
def konci (n : ℕ) : Finset (Fin n × Konec) := Finset.univ ×ˢ {Konec.levi, Konec.desni}

/-- Pola se privlačita, če sta raznoimenska. -/
def Privlak (a b : Pol) : Prop := a ≠ b

/-- Koncev, na vsakem od njih je en pol, je 2n.
pomozno -/
theorem stevilo (n : ℕ) : (konci n).card = 2 * n := by simp [konci, mul_comm]

/-- pomozno -/
theorem vsi (n : ℕ) (x : Fin n × Konec) : x ∈ konci n := by
  rcases x with ⟨i, k⟩; cases k <;> simp [konci]

/-- Smeri z azimutoma x in y sta enaki natanko tedaj, ko se razlikujeta za večkratnik 360.
pomozno -/
theorem smer_enaka (x y : ℝ) : smer x = smer y ↔ ∃ n : ℤ, x - y = 360 * n := by
  constructor
  · intro h
    simp only [smer, Prod.mk.injEq] at h
    have : cos (st x - st y) = 1 := by
      rw [cos_sub, h.1, h.2]; linarith [sin_sq_add_cos_sq (st y)]
    obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 this
    refine ⟨n, ?_⟩
    unfold st at hn
    have : π * (x - y - 360 * n) = 0 := by linarith
    linarith [(mul_eq_zero.1 this).resolve_left pi_ne_zero]
  · rintro ⟨n, hn⟩
    have : st x = st y + n * (2 * π) := by
      unfold st; rw [show x = y + 360 * n by linarith]; ring
    simp only [smer, this, sin_add_int_mul_two_pi, cos_add_int_mul_two_pi]

/-- Cilj ima azimut z od severa, igla azimut δ; kot k od igle do cilja je edini v [0, 360).
pomozno -/
theorem kompas {z δ k : ℝ} (hδ : 0 ≤ δ) (hz : δ ≤ z) (hz' : z < 360) (hk : 0 ≤ k) (hk' : k < 360) :
    smer (δ + k) = smer z ↔ k = z - δ := by
  rw [smer_enaka]
  constructor
  · rintro ⟨n, hn⟩
    have a : (-1 : ℝ) < n := by linarith
    have b : (n : ℝ) < 1 := by linarith
    have : n = 0 := by
      have a' : -1 < n := by exact_mod_cast a
      have b' : n < 1 := by exact_mod_cast b
      omega
    rw [this] at hn; push_cast at hn; linarith
  · intro h; exact ⟨0, by rw [h]; push_cast; ring⟩

/-! ## Pola -/

/-- Primer 2: n kosov ima 2n polov; raznoimenska pola se privlačita.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#stevilo-polov
besedilo: »Vsak kos ima dva pola: $p = 2 \cdot n$. Raznoimenska pola se privlačita.« -/
theorem stevilo_polov (n : ℕ) : (konci n).card = 2 * n ∧ (∀ x, x ∈ konci n) ∧ Privlak .severni .juzni :=
  ⟨stevilo n, vsi n, by simp [Privlak]⟩

/-- Primer 2: trije kosi.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#trije-kosi
besedilo: »Vsak kos je cel magnet z dvema poloma: $p = 2 \cdot 3 = 6$.« -/
theorem trije_kosi : (konci 3).card = 2 * 3 ∧ 2 * 3 = 6 := ⟨stevilo 3, rfl⟩

/-- Primer 2: levi konec srednjega kosa (kosi 0, 1, 2).
trditev: FIZ-OS-9/magneti-in-magnetno-polje#srednji-kos
besedilo: »Levi konec srednjega kosa je torej severni pol.« -/
theorem srednji_kos : pol (1 : Fin 3) .levi = .severni := rfl

/-- Primer 2: prvi rez je med kosoma 0 in 1.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#prvi-rez
besedilo: »Na prvem rezu se srečata južni pol levega kosa in severni pol srednjega. Pola sta raznoimenska, zato se kosa privlačita.« -/
theorem prvi_rez : pol (0 : Fin 3) .desni = .juzni ∧ pol (1 : Fin 3) .levi = .severni ∧
    Privlak (pol (0 : Fin 3) .desni) (pol (1 : Fin 3) .levi) := ⟨rfl, rfl, by simp [Privlak, pol]⟩

/-- Primer 2, odgovor.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#prerezan-odgovor
besedilo: »Odgovor: skupaj je $6$ polov; levi konec srednjega kosa je severni pol; kosa se na rezu privlačita.« -/
theorem prerezan_odgovor : (konci 3).card = 6 ∧ pol (1 : Fin 3) .levi = .severni ∧
    Privlak (pol (0 : Fin 3) .desni) (pol (1 : Fin 3) .levi) := ⟨stevilo 3, rfl, prvi_rez.2.2⟩

/-! ## Azimut -/

/-- Tabela: sever (0, 1), vzhod (1, 0), jug (0, −1), zahod (−1, 0).
trditev: FIZ-OS-9/magneti-in-magnetno-polje#tabela-azimut
besedilo: »| sever | $0^\circ$ | | vzhod | $90^\circ$ | | jug | $180^\circ$ | | zahod | $270^\circ$ |« -/
theorem tabela_azimut : smer 0 = (0, 1) ∧ smer 90 = (1, 0) ∧ smer 180 = (0, -1) ∧ smer 270 = (-1, 0) := by
  have a : st 90 = π / 2 := by unfold st; ring
  have b : st 180 = π := by unfold st; ring
  have c : st 270 = π / 2 + π := by unfold st; ring
  refine ⟨by simp [smer, st], by simp [smer, a], by simp [smer, b], ?_⟩
  simp only [smer, c, sin_add_pi, cos_add_pi, sin_pi_div_two, cos_pi_div_two, neg_zero]

/-- Igla kaže v smer δ ≥ 0, cilj ima azimut z (δ ≤ z < 360) na zemljevidu in k na kompasu: k je za δ manjši.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kot-od-igle
besedilo: »Igla je zasukana za $\delta$ proti vzhodu, torej v smeri urinega kazalca. Zato je kot od igle do cilja za $\delta$ manjši« -/
theorem kot_od_igle (z δ k : ℝ) (hδ : 0 ≤ δ) (hz : δ ≤ z) (hz' : z < 360) (hk : 0 ≤ k) (hk' : k < 360) (h : smer (δ + k) = smer z) :
    z - k = δ ∧ k ≤ z := by
  have := (kompas hδ hz hz' hk hk').1 h
  constructor <;> linarith

example := kot_od_igle 62 5 57 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Zveza med azimutoma: cilj ima azimut z na zemljevidu in k na kompasu, igla kaže v smer δ (0 ≤ δ ≤ z < 360).
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kompas-zemljevid
besedilo: »$$\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$$« -/
theorem kompas_zemljevid (z δ k : ℝ) (hδ : 0 ≤ δ) (hz : δ ≤ z) (hz' : z < 360) (hk : 0 ≤ k) (hk' : k < 360) :
    smer (δ + k) = smer z ↔ k = z - δ := kompas hδ hz hz' hk hk'

example := kompas_zemljevid 62 5 57 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1: vmesna smer je enako oddaljena od obeh sosednjih; severozahod.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#vmesna-smer
besedilo: »Vmesna smer leži na sredini med sosednjima: $\alpha = \dfrac{\alpha_1 + \alpha_2}{2}$ (med zahodom in severom sever štejemo kot $360^\circ$, npr. severozahod $= \dfrac{270^\circ + 360^\circ}{2} = 315^\circ$)« -/
theorem vmesna_smer (a b x : ℝ) : (x - a = b - x ↔ x = (a + b) / 2) ∧ ((270 : ℝ) + 360) / 2 = 315 ∧ smer 360 = smer 0 := by
  refine ⟨?_, by norm_num, (smer_enaka _ _).2 ⟨1, by norm_num⟩⟩
  constructor <;> intro h <;> linarith

/-- Primer 1: jugovzhod; smer z azimutom 135° ima enaki komponenti proti vzhodu in jugu.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#jugovzhod
besedilo: »$\alpha = \dfrac{90 + 180}{2} = 135$, torej $135^\circ$.« -/
theorem jugovzhod : ((90 : ℝ) + 180) / 2 = 135 ∧ (smer 135).1 = -(smer 135).2 ∧ 0 < (smer 135).1 := by
  have e : st 135 = π - π / 4 := by unfold st; ring
  refine ⟨by norm_num, ?_, ?_⟩
  · simp only [smer, e, sin_pi_sub, cos_pi_sub, sin_pi_div_four, cos_pi_div_four, neg_neg]
  · simp only [smer, e, sin_pi_sub, sin_pi_div_four]; positivity

/-- Primer 3: igla kaže 5° vzhodneje, zato je kot od nje do vrha za 5° manjši od kota od severa.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#vrh-razlaga
besedilo: »Igla kaže $5^\circ$ vzhodneje od geografskega severa, zato je smer proti vrhu od igle oddaljena za $5^\circ$ manj.« -/
theorem vrh_razlaga (k : ℝ) (hk : 0 ≤ k) (hk' : k < 360) (h : smer (5 + k) = smer 62) : 62 - k = 5 ∧ k < 62 := by
  have := (kompas (by norm_num) (by norm_num) (by norm_num) hk hk').1 h
  constructor <;> linarith

example := vrh_razlaga 57 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 3: azimut na kompasu, natanko eden.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#vrh
besedilo: »$\alpha_\mathrm{k} = 62 - 5 = 57$, torej $57^\circ$.« -/
theorem vrh (k : ℝ) (hk : 0 ≤ k) (hk' : k < 360) : (smer (5 + k) = smer 62 ↔ k = 62 - 5) ∧ (62 : ℝ) - 5 = 57 :=
  ⟨kompas (by norm_num) (by norm_num) (by norm_num) hk hk', by norm_num⟩

example := vrh 57 (by norm_num) (by norm_num)

/-- Primer 3: razdalja med koncema poti po 2 km v smereh 62° in 57° je 4000·sin 2,5°, to je 174,5 m (lekcija: približno 175 m).
trditev: FIZ-OS-9/magneti-in-magnetno-polje#zanos
besedilo: »na $2\,\mathrm{km}$ poti bi te že zanesla za približno $175\,\mathrm{m}$ vstran.« -/
theorem zanos : √((2000 * (smer 62).1 - 2000 * (smer 57).1) ^ 2 + (2000 * (smer 62).2 - 2000 * (smer 57).2) ^ 2) = 4000 * sin (π / 72) ∧
    |4000 * sin (π / 72) - 175| < 1 := by
  have hp := pi_gt_d4
  have hp' := pi_lt_d4
  have h0 : 0 < π / 72 := by positivity
  have h1 : π / 72 < 0.0437 := by linarith
  have h2 := sin_lt h0
  have h3 := sin_gt_sub_cube h0
  have h4 : (π / 72) ^ 3 < 0.0001 := by
    calc (π / 72) ^ 3 < 0.0437 ^ 3 := pow_lt_pow_left₀ h1 h0.le (by norm_num)
      _ < 0.0001 := by norm_num
  constructor
  · have e : (2000 * (smer 62).1 - 2000 * (smer 57).1) ^ 2 + (2000 * (smer 62).2 - 2000 * (smer 57).2) ^ 2 = (4000 * sin (π / 72)) ^ 2 := by
      have a : st 62 = st 57 + 2 * (π / 72) := by unfold st; ring
      have c := cos_sub (st 62) (st 57)
      rw [show st 62 - st 57 = 2 * (π / 72) by rw [a]; ring, cos_two_mul] at c
      have s1 := sin_sq_add_cos_sq (st 62)
      have s2 := sin_sq_add_cos_sq (st 57)
      have s3 := sin_sq_add_cos_sq (π / 72)
      simp only [smer]
      linear_combination 4000000 * s1 + 4000000 * s2 + 8000000 * c - 16000000 * s3
    rw [e, sqrt_sq (by have := sin_pos_of_pos_of_lt_pi h0 (by linarith); positivity)]
  · rw [abs_lt]; constructor <;> linarith

/-- Primer 3, odgovor.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#vrh-odgovor
besedilo: »Odgovor: na kompasu nastaviš $57^\circ$.« -/
theorem vrh_odgovor (k : ℝ) (hk : 0 ≤ k) (hk' : k < 360) (h : smer (5 + k) = smer 62) : k = 57 := by
  rw [(vrh k hk hk').1.1 h]; norm_num

example := vrh_odgovor 57 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4: obe obliki.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#preoblikovano
besedilo: »$\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$, preoblikovano $\alpha_\mathrm{z} = \alpha_\mathrm{k} + \delta$« -/
theorem preoblikovano (z k δ : ℝ) : k = z - δ ↔ z = k + δ := by constructor <;> intro h <;> linarith

/-- Primer 4: s kompasom 200°, igla 5° vzhodno; azimut z na zemljevidu je edini v [5, 360).
trditev: FIZ-OS-9/magneti-in-magnetno-polje#zemljevid
besedilo: »$\alpha_\mathrm{z} = 200^\circ + 5^\circ = 205^\circ$. Na zemljevidu je smer od geografskega severa za odklon večja kot na kompasu.« -/
theorem zemljevid (z : ℝ) (hz : 5 ≤ z) (hz' : z < 360) : (smer (5 + 200) = smer z ↔ z = 200 + 5) ∧ (200 : ℝ) + 5 = 205 ∧
    (smer (5 + 200) = smer z → z - 200 = 5) := by
  have a := kompas (k := 200) (by norm_num) hz hz' (by norm_num) (by norm_num)
  refine ⟨a.trans ⟨fun h => by linarith, fun h => by linarith⟩, by norm_num, fun h => by linarith [a.1 h]⟩

example := (zemljevid 205 (by norm_num) (by norm_num)).2.2 (by norm_num)

/-- Povzetek (0 ≤ δ < 360, 0 ≤ z < 360): kot k je z − δ, pri negativni razliki pa z − δ + 360.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#povzetek-odklon
besedilo: »Magnetni odklon $\delta$ je kot med smerjo igle in geografskim severom (v Sloveniji okoli $5^\circ$ proti vzhodu): $\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$ (če je razlika negativna, prištej $360^\circ$).« -/
theorem povzetek_odklon (z δ k : ℝ) (hδ : 0 ≤ δ) (hδ' : δ < 360) (hz : 0 ≤ z) (hz' : z < 360) (hk : 0 ≤ k) (hk' : k < 360)
    (h : smer (δ + k) = smer z) : (0 ≤ z - δ → k = z - δ) ∧ (z - δ < 0 → k = z - δ + 360) := by
  refine ⟨fun a => (kompas hδ (by linarith) hz' hk hk').1 h, fun a => ?_⟩
  obtain ⟨n, hn⟩ := (smer_enaka _ _).1 h
  have b : (0 : ℝ) < n := by linarith
  have c : (n : ℝ) < 2 := by linarith
  have : n = 1 := by
    have b' : 0 < n := by exact_mod_cast b
    have c' : n < 2 := by exact_mod_cast c
    omega
  rw [this] at hn; push_cast at hn; linarith

example := (povzetek_odklon 62 5 57 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  (by norm_num)).1 (by norm_num)
example := (povzetek_odklon 2 5 357 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
  ((smer_enaka _ _).2 ⟨1, by norm_num⟩)).2 (by norm_num)

/-! ## Preveri se -/

/-- Kviz: en pol na kos bi dal 4, kar ni prav.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kviz-en-pol
besedilo: »Tako dobiš, če misliš, da ima vsak kos en sam pol. Vsak kos je cel magnet z dvema poloma.« -/
theorem kviz_en_pol : Fintype.card (Fin 4) = 4 ∧ (konci 4).card ≠ 4 ∧ ∀ i : Fin 4, pol i .levi ≠ pol i .desni := by
  refine ⟨by simp, by rw [stevilo]; norm_num, fun i => by simp [pol]⟩

/-- Kviz: štirje kosi.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kviz-stirje-kosi
besedilo: »Vsak kos ima severni in južni pol: $p = 2 \cdot 4 = 8$.« -/
theorem kviz_stirje_kosi : (konci 4).card = 2 * 4 ∧ 2 * 4 = 8 := ⟨stevilo 4, rfl⟩

/-- Kviz: prišteti odklon da 125°, ki ni pravi kot od igle.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kviz-pristet
besedilo: »Odklon si prištel. Igla je zasukana proti vzhodu, zato je kot od igle manjši: $\alpha_\mathrm{k} = \alpha_\mathrm{z} - \delta$.« -/
theorem kviz_pristet (k : ℝ) (hk : 0 ≤ k) (hk' : k < 360) (h : smer (5 + k) = smer 120) : (120 : ℝ) + 5 = 125 ∧ k = 120 - 5 ∧ k < 120 ∧ k ≠ 125 := by
  have := (kompas (by norm_num) (by norm_num) (by norm_num) hk hk').1 h
  exact ⟨by norm_num, this, by linarith, by rw [this]; norm_num⟩

example := kviz_pristet 115 (by norm_num) (by norm_num) (by norm_num)

/-- Kviz: 120° bi bilo prav le pri odklonu 0.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kviz-brez-odklona
besedilo: »Tako bi bilo, če bi kompas kazal točno geografski sever. Kaže proti magnetnemu polu.« -/
theorem kviz_brez_odklona (δ k : ℝ) (hδ : 0 ≤ δ) (hz : δ ≤ 120) (hk : 0 ≤ k) (hk' : k < 360) (h : smer (δ + k) = smer 120) : k = 120 ↔ δ = 0 := by
  have := (kompas hδ hz (by norm_num) hk hk').1 h
  constructor <;> intro h' <;> linarith

example := kviz_brez_odklona 5 115 (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Kviz: azimut na kompasu, natanko eden.
trditev: FIZ-OS-9/magneti-in-magnetno-polje#kviz-kompas
besedilo: »$\alpha_\mathrm{k} = 120^\circ - 5^\circ = 115^\circ$.« -/
theorem kviz_kompas (k : ℝ) (hk : 0 ≤ k) (hk' : k < 360) : (smer (5 + k) = smer 120 ↔ k = 120 - 5) ∧ (120 : ℝ) - 5 = 115 :=
  ⟨kompas (by norm_num) (by norm_num) (by norm_num) hk hk', by norm_num⟩

example := kviz_kompas 115 (by norm_num) (by norm_num)

end Evklid.Lekcije.FIZ_OS_9.MagnetiInMagnetnoPolje
