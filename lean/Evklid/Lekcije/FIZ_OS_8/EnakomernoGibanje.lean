/-
vir: content/lessons/FIZ-OS-8/enakomerno-gibanje.md
sha256: 06f0bd1e3339684c7476a06406e01529405c2d585bd65fccd45bba4948f343b8
Model: količine so realna števila v osnovnih enotah SI; enota je faktor (m = 1, km = 1000, sek = 1, minuta = 60,
ura = 3600), zato je »36 km/h« število 36 · (km / ura) in je pretvorba enot enakost dveh takih števil. Naloga je
enačba za neznanko (s = v · t s podatki), izrek pove njeno edino rešitev. Gibanje je funkcija s(t); »v enakih časovnih
razmikih enake poti« je s(t + d) − s(t) = s(d) − s(0) za vse t, d, graf je množica točk (t, s(t)). »≈« in »približno«
sta meji napake, ki ustrezata zapisanim mestom.
Ni v Leanu: merjeni podatki (hitrost zvoka 340 m/s, hitrost lista, vetra in srne) in to, da se resnična telesa gibljejo
skoraj enakomerno; svetloba pride skoraj v trenutku; »km · km/h ni enota za čas« (razsežnosti količin niso modelirane);
presoje smiselnosti (hitra hoja, hitreje od letala); opisi pojmov in enot, simulacija, navodila, zgodbe kot besedilo.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.FIZ_OS_8.EnakomernoGibanje

open MeasureTheory

/-- meter -/
noncomputable def m : ℝ := 1
/-- kilometer -/
noncomputable def km : ℝ := 1000
/-- sekunda -/
noncomputable def sek : ℝ := 1
/-- minuta -/
noncomputable def minuta : ℝ := 60
/-- ura -/
noncomputable def ura : ℝ := 3600

/-- Telo v enakih časovnih razmikih prepotuje enake poti (in poti ne preskakuje: s je zvezna). -/
structure Enakomerno (s : ℝ → ℝ) : Prop where
  zvezna : Continuous s
  enake_poti : ∀ t d, s (t + d) - s t = s d - s 0

/-- Pri enakomernem gibanju je pot linearna funkcija časa, hitrost je pot v prvi sekundi.
pomozno -/
theorem linearna {s : ℝ → ℝ} (h : Enakomerno s) (t : ℝ) : s t = s 0 + (s 1 - s 0) * t := by
  let f : ℝ →+ ℝ :=
    { toFun := fun t => s t - s 0
      map_zero' := by simp
      map_add' := fun a b => by have := h.enake_poti a b; linarith }
  have hf : Continuous f := h.zvezna.sub continuous_const
  have := (f.toRealLinearMap hf).map_smul t 1
  simp only [smul_eq_mul, mul_one] at this
  change s t - s 0 = t * (s 1 - s 0) at this
  linarith

/-- Obratno: s(t) = s₀ + v·t je enakomerno gibanje.
pomozno -/
theorem je_enakomerno (s₀ v : ℝ) : Enakomerno (fun t => s₀ + v * t) :=
  ⟨by fun_prop, fun t d => by ring⟩

/-! ## Razlaga -/

/-- Tabela lista: pari (t, s) = (5, 4), (10, 8), (15, 12), (20, 16). -/
def list : List (ℝ × ℝ) := [(5, 4), (10, 8), (15, 12), (20, 16)]

/-- Razlaga 1: v tabeli lista je količnik s : t v vsaki vrstici 0,8, pot pa v vsakih 5 s zraste za 4 m.
trditev: FIZ-OS-8/enakomerno-gibanje#tabela-lista
besedilo: »V vsakih $5\,\mathrm{s}$ se pot poveča za enako, za $4\,\mathrm{m}$. Poglej tretji stolpec. Količnik poti in časa je v vsaki vrstici enak.« -/
theorem tabela_lista : (8 : ℝ) - 4 = 4 ∧ (12 : ℝ) - 8 = 4 ∧ (16 : ℝ) - 12 = 4 ∧
    ∀ p ∈ list, p.2 / p.1 = 0.8 := by
  norm_num [list]

example := tabela_lista.2.2.2 (5, 4) (by simp [list])

/-- Razlaga 2 in 3: enake poti v enakih časih dajo stalen količnik v = s/t (za vsak t ≠ 0 isti, s(0) = 0).
trditev: FIZ-OS-8/enakomerno-gibanje#hitrost
besedilo: »$$v = \frac{s}{t}$$« -/
theorem hitrost (s : ℝ → ℝ) (h : Enakomerno s) (h₀ : s 0 = 0) : ∃! v : ℝ, ∀ t, t ≠ 0 → v = s t / t := by
  have hl := linearna h
  refine ⟨s 1, fun t ht => ?_, fun w hw => ?_⟩
  · rw [hl t, h₀]; field_simp; ring
  · simpa using hw 1 one_ne_zero

example := hitrost (fun t => 0 + 0.8 * t) (je_enakomerno 0 0.8) (by norm_num)

/-- Razlaga 3: list s hitrostjo 0,8 m/s v vsaki sekundi napreduje za 0,8 m.
trditev: FIZ-OS-8/enakomerno-gibanje#list-vsako-sekundo
besedilo: »List ima hitrost $0{,}8\,\mathrm{m/s}$: vsako sekundo ga voda odnese $0{,}8\,\mathrm{m}$ naprej.« -/
theorem list_vsako_sekundo (s : ℝ → ℝ) (hs : ∀ t, s t = 0.8 * (m / sek) * t) (t : ℝ) :
    s (t + 1 * sek) - s t = 0.8 * m := by
  rw [hs, hs]; norm_num [m, sek]; ring

example := list_vsako_sekundo (fun t => 0.8 * (m / sek) * t) (fun _ => rfl) 3

/-- Premisli: list po 30 s je 24 m od starta; 30-krat 0,8 m, in dvakrat 12 m.
trditev: FIZ-OS-8/enakomerno-gibanje#list-po-30
besedilo: »$24\,\mathrm{m}$ od starta. Vsako sekundo prepotuje $0{,}8\,\mathrm{m}$, v $30\,\mathrm{s}$ torej $30$-krat toliko. Tudi iz tabele: v $15\,\mathrm{s}$ je $12\,\mathrm{m}$, v dvakrat daljšem času dvakrat daljša pot.« -/
theorem list_po_30 (s : ℝ → ℝ) (v : ℝ) (hs : ∀ t, s t = v * t) (h : s (15 * sek) = 12 * m) :
    s (30 * sek) = 24 * m ∧ s (1 * sek) = 0.8 * m ∧ s (30 * sek) = 30 * (0.8 * m) ∧
      ∀ t, s (2 * t) = 2 * s t := by
  rw [hs] at h
  have hv : v = 0.8 := by norm_num [m, sek] at h; linarith
  subst hv
  refine ⟨?_, ?_, ?_, fun t => ?_⟩ <;> simp only [hs, m, sek] <;> ring

example := list_po_30 (fun t => 0.8 * t) 0.8 (fun _ => rfl) (by norm_num [m, sek])

/-- Razlaga 4: v = s/t, s = v·t in t = s/v so tri oblike iste zveze (t ≠ 0, v ≠ 0).
trditev: FIZ-OS-8/enakomerno-gibanje#tri-oblike
besedilo: »$$s = v \cdot t \qquad t = \frac{s}{v}$$« -/
theorem tri_oblike (s v t : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) :
    (v = s / t ↔ s = v * t) ∧ (v = s / t ↔ t = s / v) := by
  constructor
  · rw [eq_div_iff ht, eq_comm]
  · rw [eq_div_iff ht, eq_div_iff hv, mul_comm]

example := tri_oblike 16 0.8 20 (by norm_num) (by norm_num)

/-- Razlaga 4: iz v = s/t dobimo še pot (množenje) in čas (deljenje).
trditev: FIZ-OS-8/enakomerno-gibanje#pot-in-cas
besedilo: »Pot dobimo z množenjem, čas z deljenjem.« -/
theorem pot_in_cas (s v t : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) (h : v = s / t) : s = v * t ∧ t = s / v :=
  ⟨(tri_oblike s v t ht hv).1.mp h, (tri_oblike s v t ht hv).2.mp h⟩

example := pot_in_cas 16 0.8 20 (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga 5: 1 m = 0,001 km, 1 h = 3600 s; v uri telo prepotuje 3600-krat toliko kot v sekundi, pri 1 m/s je to
3600 m = 3,6 km.
trditev: FIZ-OS-8/enakomerno-gibanje#v-eni-uri
besedilo: »Velja $1\,\mathrm{m} = 0{,}001\,\mathrm{km}$ in $1\,\mathrm{h} = 3600\,\mathrm{s}$. V eni uri telo prepotuje $3600$-krat toliko kot v eni sekundi. Pri $1\,\mathrm{m/s}$ je to $3600\,\mathrm{m} = 3{,}6\,\mathrm{km}$ na uro:« -/
theorem v_eni_uri : 1 * m = 0.001 * km ∧ 1 * ura = 3600 * sek ∧
    (∀ v, v * (1 * ura) = 3600 * (v * (1 * sek))) ∧ 1 * (m / sek) * (1 * ura) = 3600 * m ∧
    3600 * m = 3.6 * km := by
  refine ⟨?_, ?_, fun v => ?_, ?_, ?_⟩ <;> norm_num [m, km, sek, ura]
  ring

/-- Razlaga 5: 1 m/s = 3,6 km/h.
trditev: FIZ-OS-8/enakomerno-gibanje#pretvorba
besedilo: »$$1\,\mathrm{m/s} = 3{,}6\,\mathrm{km/h}$$« -/
theorem pretvorba : 1 * (m / sek) = 3.6 * (km / ura) := by norm_num [m, km, sek, ura]

/-- Razlaga 5: hitrost x m/s je y km/h natanko tedaj, ko je y = 3,6·x oziroma x = y : 3,6.
trditev: FIZ-OS-8/enakomerno-gibanje#mnozimo-delimo
besedilo: »Iz $\mathrm{m/s}$ v $\mathrm{km/h}$ **množimo** s $3{,}6$, v obratni smeri **delimo** s $3{,}6$.« -/
theorem mnozimo_delimo (x y : ℝ) :
    (x * (m / sek) = y * (km / ura) ↔ y = x * 3.6) ∧ (x * (m / sek) = y * (km / ura) ↔ x = y / 3.6) := by
  norm_num [m, km, sek, ura]
  constructor <;> constructor <;> intro h <;> linarith

/-- Razlaga 6: točke tabele ležijo na premici skozi izhodišče s = 0,8·t; graf vsakega enakomernega gibanja, ki začne na
startu, je premica skozi izhodišče.
trditev: FIZ-OS-8/enakomerno-gibanje#premica
besedilo: »Točke $(5, 4)$, $(10, 8)$, $(15, 12)$ in $(20, 16)$ ležijo na **premici skozi izhodišče**. To velja za vsako enakomerno gibanje, ki se začne ob času $0$ na startu.« -/
theorem premica (s : ℝ → ℝ) (h : Enakomerno s) (h₀ : s 0 = 0) :
    (∀ p ∈ list, p.2 = 0.8 * p.1) ∧ ∃ v : ℝ, {p : ℝ × ℝ | p.2 = s p.1} = {p | p.2 = v * p.1} := by
  refine ⟨by norm_num [list], s 1, ?_⟩
  have hs : ∀ t, s t = s 1 * t := fun t => by have := linearna h t; rw [h₀] at this; linarith
  ext p
  change p.2 = s p.1 ↔ p.2 = s 1 * p.1
  rw [hs p.1]

example := premica (fun t => 0 + 0.8 * t) (je_enakomerno 0 0.8) (by norm_num)

/-- Razlaga 6: naklon premice s = v·t (prirastek poti na sekundo in prirastek na enoto časa) je hitrost.
trditev: FIZ-OS-8/enakomerno-gibanje#strmina
besedilo: »Strmina pove, za koliko metrov se pot poveča v eni sekundi, in to je ravno hitrost.« -/
theorem strmina (s₀ v t : ℝ) : (s₀ + v * (t + 1)) - (s₀ + v * t) = v ∧
    ∀ t₁ t₂, t₁ ≠ t₂ → ((s₀ + v * t₂) - (s₀ + v * t₁)) / (t₂ - t₁) = v := by
  refine ⟨by ring, fun t₁ t₂ h => ?_⟩
  have : t₂ - t₁ ≠ 0 := sub_ne_zero.mpr h.symm
  field_simp
  ring

example := (strmina 0 0.8 3).2 5 10 (by norm_num)

/-- Premisli o kamnu: pot ostaja enaka natanko tedaj, ko je hitrost 0 (s(t) = s₀ + v·t).
trditev: FIZ-OS-8/enakomerno-gibanje#kamen
besedilo: »Vodoravna črta: čas teče, pot pa ostaja enaka. Kamen miruje, njegova hitrost je $0$.« -/
theorem kamen (s₀ v : ℝ) : (∀ t₁ t₂ : ℝ, s₀ + v * t₁ = s₀ + v * t₂) ↔ v = 0 := by
  refine ⟨fun h => by have := h 1 0; linarith, fun h _ _ => by rw [h]; ring⟩

/-- Razlaga 7: pravokotnik pod grafom v(t) = 0,8 do časa 20 ima ploščino 0,8·20 = 16 (pot iz tabele); splošno je
ploščina pod stalno hitrostjo v od 0 do t enaka v·t, to je poti.
trditev: FIZ-OS-8/enakomerno-gibanje#ploscina-lista
besedilo: »Pod črto do časa $20\,\mathrm{s}$ nastane pravokotnik z višino $0{,}8$ in širino $20$. Njegova ploščina je $0{,}8 \cdot 20 = 16$, natanko pot $16\,\mathrm{m}$ iz tabele. Ploščina pod grafom $v(t)$ je prepotovana pot.« -/
theorem ploscina_lista : (∫ _t in (0 : ℝ)..20, (0.8 : ℝ)) = 0.8 * 20 ∧ (0.8 : ℝ) * 20 = 16 ∧ (20, 16) ∈ list ∧
    ∀ v t : ℝ, (∫ _u in (0 : ℝ)..t, v) = v * t := by
  refine ⟨by simp; norm_num, by norm_num, by simp [list], fun v t => by simp [mul_comm]⟩

/-! ## Primer 1: lastovka -/

/-- Uporabljena obrazca: v = s/t in pretvorba.
trditev: FIZ-OS-8/enakomerno-gibanje#formula-1
besedilo: »$v = \dfrac{s}{t}$; $1\,\mathrm{m/s} = 3{,}6\,\mathrm{km/h}$« -/
theorem formula_1 (s v t : ℝ) (ht : t ≠ 0) :
    (s = v * t ↔ v = s / t) ∧ 1 * (m / sek) = 3.6 * (km / ura) :=
  ⟨by rw [eq_div_iff ht, eq_comm], pretvorba⟩

example := formula_1 60 15 4 (by norm_num)

/-- Primer 1, 1. korak: hitrost, pri kateri v 4 s preleti 60 m, je natanko 15 m/s.
trditev: FIZ-OS-8/enakomerno-gibanje#lastovka-1
besedilo: »Iščemo hitrost, zato pot delimo s časom: $v = \dfrac{60\,\mathrm{m}}{4\,\mathrm{s}} = 15\,\mathrm{m/s}$.« -/
theorem lastovka_1 : 60 * m / (4 * sek) = 15 * (m / sek) ∧
    ∀ v, 60 * m = v * (4 * sek) ↔ v = 15 * (m / sek) := by
  norm_num [m, sek]
  intro v; constructor <;> intro h <;> linarith

/-- Primer 1, 2. korak: v uri 3600-krat več kot v sekundi, 15·3,6 = 54.
trditev: FIZ-OS-8/enakomerno-gibanje#lastovka-2
besedilo: »V $\mathrm{km/h}$ množimo s $3{,}6$, ker v uri preleti $3600$-krat več kot v sekundi: $15 \cdot 3{,}6 = 54$.« -/
theorem lastovka_2 : (15 : ℝ) * 3.6 = 54 ∧ 15 * (m / sek) = 15 * 3.6 * (km / ura) ∧
    ∀ v, v * ura = 3600 * (v * sek) := by
  norm_num [m, km, sek, ura]
  intro v; ring

/-- Primer 1, odgovor.
trditev: FIZ-OS-8/enakomerno-gibanje#lastovka-3
besedilo: »Odgovor: lastovka leti s hitrostjo $15\,\mathrm{m/s}$, to je $54\,\mathrm{km/h}$.« -/
theorem lastovka_3 (v : ℝ) (h : 60 * m = v * (4 * sek)) : v = 15 * (m / sek) ∧ v = 54 * (km / ura) := by
  norm_num [m, km, sek, ura] at *
  linarith

example := lastovka_3 15 (by norm_num [m, sek])

/-! ## Primer 2: strela -/

/-- Primer 2, 2. korak.
trditev: FIZ-OS-8/enakomerno-gibanje#strela-2
besedilo: »Iščemo pot, zato hitrost množimo s časom: $s = 340\,\mathrm{m/s} \cdot 6\,\mathrm{s} = 2040\,\mathrm{m}$.« -/
theorem strela_2 (s v t : ℝ) (h : s = v * t) (hv : v = 340 * (m / sek)) (ht : t = 6 * sek) : s = 2040 * m := by
  subst h hv ht; norm_num [m, sek]

example := strela_2 2040 340 6 (by norm_num) (by norm_num [m, sek]) (by norm_num [sek])

/-- Primer 2, 3. korak: 2040 m je 2 km na 40 m natančno; v 3 s zvok prepotuje 1020 m, za 1 km rabi 3 s (na desetinko).
trditev: FIZ-OS-8/enakomerno-gibanje#strela-3
besedilo: »$2040\,\mathrm{m}$ je približno $2\,\mathrm{km}$. En kilometer zvok prepotuje v približno $3\,\mathrm{s}$, saj je $3 \cdot 340\,\mathrm{m} = 1020\,\mathrm{m}$.« -/
theorem strela_3 : |2040 * m - 2 * km| ≤ 40 * m ∧ 3 * (340 * m) = 1020 * m ∧
    |1 * km / (340 * (m / sek)) - 3 * sek| < 0.1 * sek := by
  norm_num [m, km, sek, abs_lt, abs_le]

/-- Primer 2, odgovor: v t sekundah zvok prepotuje približno t/3 km (na 0,02 km za vsako sekundo), nikoli t km.
trditev: FIZ-OS-8/enakomerno-gibanje#strela-4
besedilo: »Odgovor: strela je udarila približno $2\,\mathrm{km}$ daleč. Jan se je zmotil: sekunde je treba deliti s $3$, ne vzeti za kilometre.« -/
theorem strela_4 (t : ℝ) (ht : 0 < t) : |340 * (m / sek) * (6 * sek) - 2 * km| ≤ 40 * m ∧
    |340 * (m / sek) * (t * sek) - t / 3 * km| ≤ 0.02 * t * km ∧ 340 * (m / sek) * (t * sek) ≠ t * km := by
  norm_num [m, km, sek, abs_le]
  refine ⟨⟨by linarith, by linarith⟩, by intro h; linarith⟩

example := strela_4 6 (by norm_num)

/-! ## Primer 3: nevihtni oblak -/

/-- Obrazca: t = s/v (v ≠ 0) in 1 h = 60 min.
trditev: FIZ-OS-8/enakomerno-gibanje#formula-3
besedilo: »$t = \dfrac{s}{v}$; $1\,\mathrm{h} = 60\,\mathrm{min}$« -/
theorem formula_3 (s v t : ℝ) (hv : v ≠ 0) : (s = v * t ↔ t = s / v) ∧ 1 * ura = 60 * minuta :=
  ⟨by rw [eq_div_iff hv, eq_comm, mul_comm], by norm_num [ura, minuta]⟩

example := formula_3 15 36 (15 / 36) (by norm_num)

/-- Primer 3, 2. korak: t = 15/36 h ≈ 0,417 h (na tri decimalke).
trditev: FIZ-OS-8/enakomerno-gibanje#oblak-2
besedilo: »Iščemo čas, zato pot delimo s hitrostjo: $t = \dfrac{15\,\mathrm{km}}{36\,\mathrm{km/h}} \approx 0{,}417\,\mathrm{h}$.« -/
theorem oblak_2 (t : ℝ) (h : 15 * km = 36 * (km / ura) * t) :
    t = 15 * km / (36 * (km / ura)) ∧ |t - 0.417 * ura| < 0.0005 * ura := by
  norm_num [km, ura] at *
  have : t = 1500 := by linarith
  subst this
  norm_num [abs_lt]

example := oblak_2 1500 (by norm_num [km, ura])

/-- Primer 3, 3. korak: 15/36 h = 15/36 · 60 min = 25 min.
trditev: FIZ-OS-8/enakomerno-gibanje#oblak-3
besedilo: »Ure pretvorimo v minute: $t = \dfrac{15}{36} \cdot 60\,\mathrm{min} = 25\,\mathrm{min}$.« -/
theorem oblak_3 : 15 * km / (36 * (km / ura)) = 15 / 36 * (60 * minuta) ∧ 15 / 36 * (60 * minuta) = 25 * minuta := by
  norm_num [km, ura, minuta]

/-- Primer 3, 4. korak: preverjanje v m/s.
trditev: FIZ-OS-8/enakomerno-gibanje#oblak-4
besedilo: »Preverimo po drugi poti: $36\,\mathrm{km/h} = 10\,\mathrm{m/s}$ in $15\,000\,\mathrm{m} : 10\,\mathrm{m/s} = 1500\,\mathrm{s}$, kar je $25\,\mathrm{min}$.« -/
theorem oblak_4 : 36 * (km / ura) = 10 * (m / sek) ∧ 15000 * m / (10 * (m / sek)) = 1500 * sek ∧
    1500 * sek = 25 * minuta := by
  norm_num [km, ura, minuta, m, sek]

/-- Primer 3, odgovor: edini čas, po katerem oblak prepotuje 15 km, je 25 min.
trditev: FIZ-OS-8/enakomerno-gibanje#oblak-5
besedilo: »Odgovor: oblak bo nad vasjo čez približno $25\,\mathrm{min}$.« -/
theorem oblak_5 (t : ℝ) : 15 * km = 36 * (km / ura) * t ↔ t = 25 * minuta := by
  norm_num [km, ura, minuta]
  constructor <;> intro h <;> linarith

/-! ## Primer 4: srna -/

/-- Obrazec: hitrost iz prvega para (s, t), nato pot v času t₂.
trditev: FIZ-OS-8/enakomerno-gibanje#formula-4
besedilo: »$v = \dfrac{s}{t}$, nato $s_2 = v \cdot t_2$« -/
theorem formula_4 (s t s₂ t₂ v : ℝ) (ht : t ≠ 0) (h : s = v * t) (h₂ : s₂ = v * t₂) :
    v = s / t ∧ s₂ = s / t * t₂ := by
  have : v = s / t := by rw [h]; field_simp
  exact ⟨this, by rw [← this, h₂]⟩

example := formula_4 40 8 300 60 5 (by norm_num) (by norm_num) (by norm_num)

/-- Primer 4, 1. korak: premica s = v·t gre skozi točko (8, 40) natanko pri v = 5 m/s.
trditev: FIZ-OS-8/enakomerno-gibanje#srna-1
besedilo: »Iz točke na grafu: $v = \dfrac{40\,\mathrm{m}}{8\,\mathrm{s}} = 5\,\mathrm{m/s}$.« -/
theorem srna_1 : 40 * m / (8 * sek) = 5 * (m / sek) ∧ ∀ v, 40 * m = v * (8 * sek) ↔ v = 5 * (m / sek) := by
  norm_num [m, sek]
  intro v; constructor <;> intro h <;> linarith

/-- Primer 4, 2. korak.
trditev: FIZ-OS-8/enakomerno-gibanje#srna-2
besedilo: »Hitrost je v $\mathrm{m/s}$, zato minuto pretvori v sekunde: $t_2 = 60\,\mathrm{s}$.« -/
theorem srna_2 : 1 * minuta = 60 * sek := by norm_num [minuta, sek]

/-- Primer 4: v minuti 300 m; brez pretvorbe (čas 1 namesto 60) bi dobili 5 m, kar ni prav.
trditev: FIZ-OS-8/enakomerno-gibanje#srna-3
besedilo: »$s_2 = 300\,\mathrm{m}$. Če bi pozabil pretvoriti minuto, bi dobil napačnih $5\,\mathrm{m}$.« -/
theorem srna_3 (v s₂ : ℝ) (h : 40 * m = v * (8 * sek)) (h₂ : s₂ = v * (1 * minuta)) :
    s₂ = 300 * m ∧ v * 1 = 5 * m ∧ s₂ ≠ 5 * m := by
  norm_num [m, sek, minuta] at *
  have : v = 5 := by linarith
  subst this h₂
  norm_num

example := srna_3 5 300 (by norm_num [m, sek]) (by norm_num [minuta])

/-! ## Pogoste napake -/

/-- Mešanje enot: 36·25 = 900, a pot je 36 · 25/60 = 15 km, ne 900 km.
trditev: FIZ-OS-8/enakomerno-gibanje#mesanje-enot
besedilo: »»Oblak potuje $36\,\mathrm{km/h}$, v $25\,\mathrm{min}$ prepotuje $36 \cdot 25 = 900\,\mathrm{km}$.« Ta rezultat je napačen, ker so v hitrosti ure, v času pa minute. Pred računom čas izrazi v urah: $25\,\mathrm{min} = \dfrac{25}{60}\,\mathrm{h}$, pot je $36 \cdot \dfrac{25}{60} = 15\,\mathrm{km}$.« -/
theorem mesanje_enot : (36 : ℝ) * 25 = 900 ∧ 36 * (km / ura) * (25 * minuta) ≠ 900 * km ∧
    25 * minuta = 25 / 60 * ura ∧ (36 : ℝ) * (25 / 60) = 15 ∧ 36 * (km / ura) * (25 * minuta) = 15 * km := by
  norm_num [km, ura, minuta]

/-- Napačna smer: 15 : 3,6 ≈ 4, a število v km/h je pri vsaki hitrosti večje od števila v m/s, saj je y = 3,6·x.
trditev: FIZ-OS-8/enakomerno-gibanje#napacna-smer
besedilo: »»$15\,\mathrm{m/s}$ je $15 : 3{,}6 \approx 4\,\mathrm{km/h}$.« Ne drži: v uri telo prepotuje veliko več kot v sekundi, zato je število v $\mathrm{km/h}$ **večje**. Iz $\mathrm{m/s}$ v $\mathrm{km/h}$ množi s $3{,}6$.« -/
theorem napacna_smer (x y : ℝ) (hx : 0 < x) (h : x * (m / sek) = y * (km / ura)) :
    |(15 : ℝ) / 3.6 - 4| < 0.5 ∧ 15 * (m / sek) ≠ 15 / 3.6 * (km / ura) ∧ x < y ∧ y = x * 3.6 := by
  have hy := (mnozimo_delimo x y).1.mp h
  refine ⟨by norm_num [abs_lt], by norm_num [m, km, sek, ura], by linarith, hy⟩

example := napacna_smer 15 54 (by norm_num) (by norm_num [m, km, sek, ura])

/-- Ura ima 60 minut, zato 1,5 h ni 150 min, ampak 90 min.
trditev: FIZ-OS-8/enakomerno-gibanje#ure-decimalno
besedilo: »»$1{,}5\,\mathrm{h}$ je $150\,\mathrm{min}$.« Ura nima $100$ minut, ampak $60$, zato je $1{,}5\,\mathrm{h} = 1{,}5 \cdot 60\,\mathrm{min} = 90\,\mathrm{min}$.« -/
theorem ure_decimalno : 1.5 * ura ≠ 150 * minuta ∧ 1 * ura ≠ 100 * minuta ∧ 1 * ura = 60 * minuta ∧
    1.5 * ura = 1.5 * (60 * minuta) ∧ 1.5 * (60 * minuta) = 90 * minuta := by
  norm_num [ura, minuta]

/-- t = s/v: pri poti a km in hitrosti b km/h se km pokrajšajo, ostane a/b ur.
trditev: FIZ-OS-8/enakomerno-gibanje#km-se-pokrajsajo
besedilo: »Pravilno je $t = \dfrac{s}{v}$, kjer se $\mathrm{km}$ pokrajšajo in ostanejo ure.« -/
theorem km_se_pokrajsajo (a b t : ℝ) (hb : b ≠ 0) (h : a * km = b * (km / ura) * t) :
    t = a * km / (b * (km / ura)) ∧ t = a / b * ura := by
  have h1 : km ≠ 0 := by norm_num [km]
  have h2 : ura ≠ 0 := by norm_num [ura]
  have : t = a / b * ura := by field_simp at h ⊢; linarith
  exact ⟨by rw [this]; field_simp, this⟩

example := km_se_pokrajsajo 15 36 1500 (by norm_num) (by norm_num [km, ura])

/-- Vodoravna črta v grafu s(t) = s₀ + v·t je natanko mirovanje; v grafu v(t) stalna hitrost, ki da v s(t) (za v ≠ 0)
poševno premico: različna časa imata različni poti.
trditev: FIZ-OS-8/enakomerno-gibanje#vodoravna-crta
besedilo: »pot se ne spreminja, telo miruje. Stalna hitrost je vodoravna črta v grafu $v(t)$, v grafu $s(t)$ pa poševna premica.« -/
theorem vodoravna_crta (s₀ v : ℝ) : ((∀ t₁ t₂ : ℝ, s₀ + v * t₁ = s₀ + v * t₂) ↔ v = 0) ∧
    (v ≠ 0 ↔ ∀ t₁ t₂ : ℝ, t₁ ≠ t₂ → s₀ + v * t₁ ≠ s₀ + v * t₂) := by
  refine ⟨kamen s₀ v, fun hv t₁ t₂ h e => h (mul_left_cancel₀ hv (by linarith)), fun h hv => ?_⟩
  exact h 0 1 zero_ne_one (by rw [hv]; ring)

example := (vodoravna_crta 0 5).2.mp (by norm_num) 1 2 (by norm_num)

/-! ## Povzetek -/

/-- Enake poti v enakih časih ↔ stalna hitrost (za zvezno s): s(t) = s(0) + v·t.
trditev: FIZ-OS-8/enakomerno-gibanje#povzetek-enakomerno
besedilo: »Enakomerno gibanje: v enakih časih telo prepotuje enake poti, hitrost je stalna.« -/
theorem povzetek_enakomerno (s : ℝ → ℝ) : Enakomerno s ↔ ∃ v : ℝ, ∀ t, s t = s 0 + v * t := by
  refine ⟨fun h => ⟨_, linearna h⟩, fun ⟨v, h⟩ => ?_⟩
  have : s = fun t => s 0 + v * t := funext h
  rw [this]
  exact je_enakomerno _ v

/-- Povzetek: tri oblike.
trditev: FIZ-OS-8/enakomerno-gibanje#povzetek-oblike
besedilo: »Hitrost $v = \dfrac{s}{t}$, pot $s = v \cdot t$, čas $t = \dfrac{s}{v}$.« -/
theorem povzetek_oblike (s v t : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) :
    [v = s / t, s = v * t, t = s / v].TFAE := by
  tfae_have 1 ↔ 2 := (tri_oblike s v t ht hv).1
  tfae_have 1 ↔ 3 := (tri_oblike s v t ht hv).2
  tfae_finish

example := povzetek_oblike 60 15 4 (by norm_num) (by norm_num)

/-- Povzetek: pretvorba.
trditev: FIZ-OS-8/enakomerno-gibanje#povzetek-pretvorba
besedilo: »$1\,\mathrm{m/s} = 3{,}6\,\mathrm{km/h}$« -/
theorem povzetek_pretvorba (x : ℝ) : x * (m / sek) = 3.6 * x * (km / ura) := by
  norm_num [m, km, sek, ura]; ring

/-- Povzetek: enakomerno gibanje s s(0) = 0 ima graf s(t) = v·t, premico skozi izhodišče (v = s(1)); pri večji hitrosti je po istem
času t > 0 višje (strmejša premica).
trditev: FIZ-OS-8/enakomerno-gibanje#povzetek-graf
besedilo: »Če je ob $t = 0$ pot $0$, je graf $s(t)$ premica skozi izhodišče; strmejša premica pomeni večjo hitrost.« -/
theorem povzetek_graf (s : ℝ → ℝ) (hs : Enakomerno s) (h0 : s 0 = 0) (v₁ v₂ : ℝ) :
    (∀ t, s t = s 1 * t) ∧ v₁ * 0 = 0 ∧ ((∀ t : ℝ, 0 < t → v₁ * t < v₂ * t) ↔ v₁ < v₂) :=
  ⟨fun t => by have := linearna hs t; rw [h0] at this; linarith, mul_zero _, fun h => by simpa using h 1 one_pos, fun h _ ht => mul_lt_mul_of_pos_right h ht⟩

example := (povzetek_graf _ (je_enakomerno 0 5) (by norm_num) 1 2).2.2.mpr (by norm_num) 3 (by norm_num)

/-- Povzetek: ploščina pod vodoravno črto v(t) = v od t₁ do t₂ je pot, prepotovana v tem času.
trditev: FIZ-OS-8/enakomerno-gibanje#povzetek-ploscina
besedilo: »Graf $v(t)$ je vodoravna črta; ploščina pod njo je pot.« -/
theorem povzetek_ploscina (s₀ v t₁ t₂ : ℝ) : (∫ _u in t₁..t₂, v) = (s₀ + v * t₂) - (s₀ + v * t₁) := by
  simp; ring

/-- Povzetek: za 1 km zvok (340 m/s) potrebuje približno 3 s.
trditev: FIZ-OS-8/enakomerno-gibanje#povzetek-grom
besedilo: »zvok groma prepotuje $1\,\mathrm{km}$ v približno $3\,\mathrm{s}$.« -/
theorem povzetek_grom (t : ℝ) (h : 1 * km = 340 * (m / sek) * t) : |t - 3 * sek| < 0.1 * sek := by
  norm_num [km, m, sek, abs_lt] at *
  constructor <;> linarith

example := povzetek_grom (1000 / 340) (by norm_num [km, m, sek])

/-! ## Drugače: korak za korakom -/

/-- 2. korak: 2 min = 120 s.
trditev: FIZ-OS-8/enakomerno-gibanje#korak-2
besedilo: »Uskladi enote: $t = 2\,\mathrm{min} = 120\,\mathrm{s}$.« -/
theorem korak_2 : 2 * minuta = 120 * sek := by norm_num [minuta, sek]

/-- 3. korak: izbira oblike (t ≠ 0, v ≠ 0).
trditev: FIZ-OS-8/enakomerno-gibanje#korak-3
besedilo: »Izberi obliko: iščem $v$ → $\dfrac{s}{t}$, iščem $s$ → $v \cdot t$, iščem $t$ → $\dfrac{s}{v}$.« -/
theorem korak_3 (s v t : ℝ) (ht : t ≠ 0) (hv : v ≠ 0) (h : s = v * t) : v = s / t ∧ s = v * t ∧ t = s / v :=
  have h' := (tri_oblike s v t ht hv).1.mpr h
  ⟨h', h, (tri_oblike s v t ht hv).2.mp h'⟩

example := korak_3 180 1.5 120 (by norm_num) (by norm_num) (by norm_num)

/-- 4. korak: 180 m v 2 min pomeni 1,5 m/s.
trditev: FIZ-OS-8/enakomerno-gibanje#korak-4
besedilo: »Vstavi z enotami: $v = \dfrac{180\,\mathrm{m}}{120\,\mathrm{s}} = 1{,}5\,\mathrm{m/s}$.« -/
theorem korak_4 (v : ℝ) (h : 180 * m = v * (2 * minuta)) :
    v = 180 * m / (120 * sek) ∧ v = 1.5 * (m / sek) := by
  norm_num [m, sek, minuta] at *
  linarith

example := korak_4 1.5 (by norm_num [m, minuta])

/-- Tabela čolna: pot raste za 2 m na sekundo, količnik je povsod 2; gibanje z nestalnim količnikom ni s = v·t.
trditev: FIZ-OS-8/enakomerno-gibanje#tabela-colna
besedilo: »Vsako sekundo pot zraste za $2\,\mathrm{m}$, količnik $s : t$ je povsod enak. Če bi se količnik od vrstice do vrstice spreminjal, gibanje ne bi bilo enakomerno.« -/
theorem tabela_colna : (∀ t : ℝ, 2 * (t + 1) - 2 * t = 2) ∧
    (∀ p ∈ ([(1, 2), (2, 4), (3, 6), (4, 8)] : List (ℝ × ℝ)), p.2 / p.1 = 2) ∧
    ∀ s : ℝ → ℝ, s 0 = 0 → ∀ t₁ t₂, t₁ ≠ 0 → t₂ ≠ 0 → s t₁ / t₁ ≠ s t₂ / t₂ → ¬ Enakomerno s := by
  refine ⟨fun t => by ring, by norm_num, fun s h₀ t₁ t₂ h₁ h₂ hne h => hne ?_⟩
  obtain ⟨v, hv, -⟩ := hitrost s h h₀
  rw [← hv t₁ h₁, ← hv t₂ h₂]

example := tabela_colna.2.2 (fun t => t ^ 2) (by norm_num) 1 2 (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače: zgodba in bolj natančno -/

/-- Eva: 0,8; 1,6; 2,4 km po 10, 20, 30 min; 0,8 km v 10 min je 4,8 km/h.
trditev: FIZ-OS-8/enakomerno-gibanje#eva
besedilo: »Vsakih deset minut enak kos poti, torej hodi enakomerno, s hitrostjo $0{,}8\,\mathrm{km}$ v $10\,\mathrm{min}$, kar je $4{,}8\,\mathrm{km/h}$.« -/
theorem eva (v : ℝ) (h : 0.8 * km = v * (10 * minuta)) : v = 4.8 * (km / ura) ∧
    v * (20 * minuta) = 1.6 * km ∧ v * (30 * minuta) = 2.4 * km ∧
    (1.6 : ℝ) - 0.8 = 0.8 ∧ (2.4 : ℝ) - 1.6 = 0.8 := by
  norm_num [km, minuta, ura] at *
  refine ⟨?_, ?_, ?_⟩ <;> linarith

example := eva (800 / 600) (by norm_num [km, minuta])

/-- Eva po počitku: v 20 min 1,6 km, skupaj 30 + 10 + 20 min = 1 h in 2,4 + 1,6 = 4 km.
trditev: FIZ-OS-8/enakomerno-gibanje#eva-koca
besedilo: »V $20\,\mathrm{min}$ naredi še $1{,}6\,\mathrm{km}$ in po eni uri od odhoda je pri koči, $4\,\mathrm{km}$ od starta.« -/
theorem eva_koca : 4.8 * (km / ura) * (20 * minuta) = 1.6 * km ∧
    30 * minuta + 10 * minuta + 20 * minuta = 1 * ura ∧
    4.8 * (km / ura) * (30 * minuta) + 0 * (10 * minuta) + 4.8 * (km / ura) * (20 * minuta) = 4 * km := by
  norm_num [km, minuta, ura]

/-- Bolj natančno: s = v·t je premo sorazmerje; dvakratni čas da dvakratno pot, koeficient k v s = k·t je hitrost.
trditev: FIZ-OS-8/enakomerno-gibanje#premo-sorazmerno
besedilo: »Pri enakomernem gibanju sta pot in čas **premo sorazmerna**: podvojeni čas da podvojeno pot. Zato je graf $s(t)$ premica skozi izhodišče in njena enačba $s = v \cdot t$ je oblike $y = k \cdot x$ iz matematike (premo sorazmerje); koeficient $k$ je hitrost.« -/
theorem premo_sorazmerno (v : ℝ) : (∀ t, v * (2 * t) = 2 * (v * t)) ∧ (∀ c t, v * (c * t) = c * (v * t)) ∧
    v * 0 = 0 ∧ ∀ k : ℝ, (∀ t, v * t = k * t) ↔ k = v := by
  refine ⟨fun t => by ring, fun c t => by ring, by ring, fun k => ⟨fun h => ?_, fun h t => by rw [h]⟩⟩
  have := h 1; linarith

/-- Telo, ki je ob času 0 že s₀ od starta in v času t prepotuje v·t (stalna hitrost = odvod lege), je od starta
s₀ + v·t; naklon je enak, graf je za s₀ višje.
trditev: FIZ-OS-8/enakomerno-gibanje#premik-grafa
besedilo: »Če telo ob času $0$ ni na startu, ampak že $s_0$ od njega, je njegova razdalja od starta ob času $t$ enaka $s_0 + v \cdot t$. Graf je premica z enako strmino, le premaknjena navzgor za $s_0$.« -/
theorem premik_grafa (x : ℝ → ℝ) (s₀ v : ℝ) (h₀ : x 0 = s₀) (hv : ∀ t, HasDerivAt x v t) (t : ℝ) :
    x t = s₀ + v * t ∧ x t - v * t = s₀ ∧ x (t + 1) - x t = v * (t + 1) - v * t := by
  have h : ∀ t, x t = s₀ + v * t := fun t => by
    have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := t) (fun u _ => hv u) (by simp)
    simp [h₀] at this
    linarith
  refine ⟨h t, by rw [h]; ring, by rw [h, h]; ring⟩

example := premik_grafa (fun t => 3 + 2 * t) 3 2 (by norm_num)
  (fun t => by simpa using ((hasDerivAt_id t).const_mul (2 : ℝ)).const_add 3) 5

/-- Tudi pri spremenljivi (zvezni) hitrosti v(t) ≥ 0, ki je odvod lege x, je ploščina pod grafom prepotovana pot (∫|v|), ta pa je
sprememba lege.
trditev: FIZ-OS-8/enakomerno-gibanje#ploscina-splosno
besedilo: »Da je ploščina pod grafom $v(t)$ enaka poti, velja tudi takrat, ko hitrost ni stalna.« -/
theorem ploscina_splosno (x v : ℝ → ℝ) (hx : ∀ t, HasDerivAt x (v t) t) (hv : Continuous v) (a b : ℝ)
    (hab : a ≤ b) (hv₀ : ∀ t ∈ Set.Icc a b, 0 ≤ v t) :
    ∫ t in a..b, v t = ∫ t in a..b, |v t| ∧ ∫ t in a..b, v t = x b - x a :=
  ⟨intervalIntegral.integral_congr fun t ht => (abs_of_nonneg (hv₀ t (Set.uIcc_of_le hab ▸ ht))).symm,
    intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hx t) (hv.intervalIntegrable a b)⟩

example := ploscina_splosno (fun t => t ^ 2) (fun t => 2 * t) (fun t => by simpa using hasDerivAt_pow 2 t)
  (by fun_prop) 0 3 (by norm_num) (fun t ht => by have := ht.1; linarith)

/-! ## Preveri se -/

/-- Kviz 1: vsako sekundo se enako poveča pot, hitrost (odvod poti) je stalna.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-1
besedilo: »Pri enakomernem gibanju se vsako sekundo enako poveča pot, hitrost pa ostane enaka.« -/
theorem kviz_1 (s : ℝ → ℝ) (h : Enakomerno s) :
    (∀ t₁ t₂, s (t₁ + 1) - s t₁ = s (t₂ + 1) - s t₂) ∧ ∃ v, ∀ t, HasDerivAt s v t := by
  refine ⟨fun a b => by rw [h.enake_poti, h.enake_poti], s 1 - s 0, fun t => ?_⟩
  have e : s = fun t => s 0 + (s 1 - s 0) * t := funext (linearna h)
  have hd := ((hasDerivAt_id t).const_mul (s 1 - s 0)).const_add (s 0)
  rw [mul_one] at hd
  exact hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => linearna h u)

example := kviz_1 (fun t => 1 + 5 * t) (je_enakomerno 1 5)

/-- Kviz 1: vodoravni graf s(t) pomeni hitrost 0.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-1-vodoravna
besedilo: »Vodoravna črta v grafu $s(t)$ pomeni, da se pot ne spreminja: telo miruje.« -/
theorem kviz_1_vodoravna (s : ℝ → ℝ) (c : ℝ) (h : ∀ t, s t = c) (t₁ t₂ : ℝ) :
    s t₂ - s t₁ = 0 ∧ (s t₂ - s t₁) / (t₂ - t₁) = 0 := by
  simp [h]

example := kviz_1_vodoravna (fun _ => 3) 3 (fun _ => rfl) 1 2

/-- Kviz 1, razlaga: pri v ≠ 0 je v(t) stalna, s(t) pa ima pri različnih časih različne vrednosti in stalen naklon.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-1-razlaga
besedilo: »Pri enakomernem gibanju je hitrost stalna, zato je graf $v(t)$ vodoravna črta. Graf $s(t)$ je poševna premica.« -/
theorem kviz_1_razlaga (s : ℝ → ℝ) (h : Enakomerno s) (hp : s 1 ≠ s 0) :
    ∃ v, v ≠ 0 ∧ (∀ t, s t = s 0 + v * t) ∧ (∀ t, deriv s t = v) ∧ ∀ t₁ t₂, t₁ ≠ t₂ → s t₁ ≠ s t₂ := by
  refine ⟨s 1 - s 0, sub_ne_zero.mpr hp, linearna h, fun t => ?_, fun a b hab he => hab ?_⟩
  · have hd := ((hasDerivAt_id t).const_mul (s 1 - s 0)).const_add (s 0)
    rw [mul_one] at hd
    exact (hd.congr_of_eventuallyEq (Filter.Eventually.of_forall fun u => linearna h u)).deriv
  · rw [linearna h a, linearna h b] at he
    exact mul_left_cancel₀ (sub_ne_zero.mpr hp) (by linarith)

example := kviz_1_razlaga (fun t => 1 + 5 * t) (je_enakomerno 1 5) (by norm_num)

/-- Kviz 2: 2 min = 120 s; brez pretvorbe bi bilo 1,5·2 = 3, kar ni pot.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-2-minute
besedilo: »Tu je čas ostal v minutah, hitrost pa je v metrih na **sekundo**. Najprej pretvori: $2\,\mathrm{min} = 120\,\mathrm{s}$.« -/
theorem kviz_2_minute : 2 * minuta = 120 * sek ∧ (1.5 : ℝ) * 2 = 3 ∧
    1.5 * (m / sek) * (2 * minuta) ≠ 3 * m := by
  norm_num [minuta, sek, m]

/-- Kviz 2: 120 : 1,5 = 80 ni pot, ta je v·t.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-2-deljenje
besedilo: »To je $120 : 1{,}5$. Pot dobiš z množenjem, $s = v \cdot t$, ne z deljenjem.« -/
theorem kviz_2_deljenje : (120 : ℝ) / 1.5 = 80 ∧ 1.5 * (m / sek) * (2 * minuta) ≠ 80 * m := by
  norm_num [minuta, sek, m]

/-- Kviz 2: 1,5 : 120 = 0,0125 ni pot.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-2-obrat
besedilo: »To je $1{,}5 : 120$, deljenje hitrosti s časom nima pomena poti.« -/
theorem kviz_2_obrat : (1.5 : ℝ) / 120 = 0.0125 ∧ 1.5 * (m / sek) * (2 * minuta) ≠ 0.0125 * m := by
  norm_num [minuta, sek, m]

/-- Kviz 2, razlaga.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-2
besedilo: »$t = 2\,\mathrm{min} = 120\,\mathrm{s}$, $s = v \cdot t = 1{,}5\,\mathrm{m/s} \cdot 120\,\mathrm{s} = 180\,\mathrm{m}$.« -/
theorem kviz_2 (s v t : ℝ) (h : s = v * t) (hv : v = 1.5 * (m / sek)) (ht : t = 2 * minuta) :
    t = 120 * sek ∧ s = 1.5 * (m / sek) * (120 * sek) ∧ s = 180 * m := by
  subst h hv ht; norm_num [minuta, sek, m]

example := kviz_2 180 1.5 120 (by norm_num) (by norm_num [m, sek]) (by norm_num [minuta])

/-- Kviz 3: 18 : 20 = 0,9 ni prava pot (ta je 6 km).
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-3-deljenje
besedilo: »Formula $s = v \cdot t$ je prava. Deljenje bi dalo $0{,}9$, kar tudi ni prava pot.« -/
theorem kviz_3_deljenje : (18 : ℝ) / 20 = 0.9 ∧ 18 * (km / ura) * (20 * minuta) ≠ 0.9 * km := by
  norm_num [km, ura, minuta]

/-- Kviz 3, razlaga: 20 min = 1/3 h, pot je 6 km (ne 18·20 = 360 km).
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-3
besedilo: »Hitrost je v $\mathrm{km/h}$, zato mora biti čas v urah: $s = 18\,\mathrm{km/h} \cdot \dfrac{1}{3}\,\mathrm{h} = 6\,\mathrm{km}$.« -/
theorem kviz_3 : 20 * minuta = 1 / 3 * ura ∧ 18 * (km / ura) * (1 / 3 * ura) = 6 * km ∧
    18 * (km / ura) * (20 * minuta) = 6 * km ∧ 18 * (km / ura) * (20 * minuta) ≠ 360 * km := by
  norm_num [km, ura, minuta]

/-- Kviz 4: 20·3,6 = 72, ne 70.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-4-enako
besedilo: »$20 \cdot 3{,}6 = 72$, ne $70$. Razlika je majhna, a obstaja.« -/
theorem kviz_4_enako : (20 : ℝ) * 3.6 = 72 ∧ (20 : ℝ) * 3.6 ≠ 70 ∧ 20 * (m / sek) ≠ 70 * (km / ura) := by
  norm_num [m, sek, km, ura]

/-- Kviz 4: 5,6 je 20 : 3,6 (na desetinko); število v km/h je v resnici večje od števila v m/s.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-4-deljeno
besedilo: »Tu je bilo deljeno s $3{,}6$ namesto množeno. V uri veter prepiha več kot v sekundi, zato je število v $\mathrm{km/h}$ večje.« -/
theorem kviz_4_deljeno : |(20 : ℝ) / 3.6 - 5.6| < 0.05 ∧
    ∀ x y : ℝ, 0 < x → x * (m / sek) = y * (km / ura) → x < y := by
  refine ⟨by norm_num [abs_lt], fun x y hx h => ?_⟩
  have := (mnozimo_delimo x y).1.mp h
  linarith

example := kviz_4_deljeno.2 20 72 (by norm_num) (by norm_num [m, km, sek, ura])

/-- Kviz 4, razlaga: prvi veter je bil močnejši.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-4
besedilo: »$20\,\mathrm{m/s} \cdot 3{,}6 = 72\,\mathrm{km/h}$, kar je več od $70\,\mathrm{km/h}$.« -/
theorem kviz_4 : 20 * (m / sek) = 20 * 3.6 * (km / ura) ∧ 20 * 3.6 * (km / ura) = 72 * (km / ura) ∧
    70 * (km / ura) < 20 * (m / sek) := by
  norm_num [m, sek, km, ura]

/-- Kviz 5: v sekundi zvok (340 m/s) prepotuje tretjino kilometra (na 7 m), ne kilometra.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-5-pravilo
besedilo: »To je pravilo »sekunda je kilometer«, ki ne drži. Zvok v sekundi prepotuje le okoli tretjino kilometra.« -/
theorem kviz_5_pravilo : 340 * (m / sek) * (1 * sek) ≠ 1 * km ∧
    |340 * (m / sek) * (1 * sek) - 1 / 3 * km| < 7 * m := by
  norm_num [m, sek, km, abs_lt]

/-- Kviz 5: 340 : 9 ≈ 38 ni pot.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-5-deljenje
besedilo: »To je $340 : 9$. Pot dobiš z množenjem hitrosti in časa, ne z deljenjem.« -/
theorem kviz_5_deljenje : |(340 : ℝ) / 9 - 38| < 0.5 ∧ 340 * (m / sek) * (9 * sek) ≠ 340 / 9 * m := by
  norm_num [m, sek, abs_lt]

/-- Kviz 5, razlaga: 3060 m, približno 3 km.
trditev: FIZ-OS-8/enakomerno-gibanje#kviz-5
besedilo: »$s = v \cdot t = 340\,\mathrm{m/s} \cdot 9\,\mathrm{s} = 3060\,\mathrm{m}$, približno $3\,\mathrm{km}$.« -/
theorem kviz_5 : 340 * (m / sek) * (9 * sek) = 3060 * m ∧ |3060 * m - 3 * km| < 0.5 * km := by
  norm_num [m, sek, km, abs_lt]

end Evklid.Lekcije.FIZ_OS_8.EnakomernoGibanje
