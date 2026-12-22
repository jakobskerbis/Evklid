/-
vir: content/lessons/MAT-TEK-OS/delo-hitrost-in-mesanice.md
sha256: 2275494f4f7a425498f5db9844fd773dd7c45037a5b64e883c2f0fdf4afd22fb
Model: enote so izpuščene (h, km, m, kg, L; pri pretvorbah je 1 h = 60 min). Kdor celo delo konča v T urah, v h urah opravi
delež h/T dela; skupaj končata v času t, ko je t/t₁ + t/t₂ = 1. Povprečna hitrost je celotna pot, deljena s celotnim časom.
Pri srečevanju sta udeleženca na premici na mestih v₁·t in d − v₂·t (nasproti) oziroma v₁·t in d + v₂·t (dohitevanje); srečata
se, ko je razmik 0. Delež snovi je masa snovi, deljena z maso mešanice; odstotek p % je p/100.
Ni v Leanu: zgodbe, simulacija, risanje grafa in presečišče črt; nasveti (»vprašaj se«, »vedno zapiši«); načeli »nikoli ne
seštevaj odstotkov« in »skupna nit« kot navodili (dokazana so pravila, na katerih temeljita); vprašanja in ponujeni odgovori kviza.
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_TEK_OS.DeloHitrostInMesanice

/-- Delež dela, ki ga v h urah opravi nekdo, ki celo delo konča v T urah. -/
noncomputable def opravljeno (h T : ℝ) : ℝ := h / T

/-- Povprečna hitrost: celotna pot s, deljena s celotnim časom t. -/
noncomputable def povprecna (s t : ℝ) : ℝ := s / t

/-- Razmik po času t, ko gresta udeleženca z začetnega razmika d drug proti drugemu. -/
def razmikNasproti (d v₁ v₂ t : ℝ) : ℝ := (d - v₂ * t) - v₁ * t

/-- Razmik po času t, ko hitrejši (v₁) dohiteva počasnejšega (v₂), ki ima prednost d. -/
def razmikDohitevanje (d v₁ v₂ t : ℝ) : ℝ := (d + v₂ * t) - v₁ * t

/-- Delež snovi v mešanici. -/
noncomputable def delez (snov masa : ℝ) : ℝ := snov / masa

/-! ## Pomožne trditve -/

/-- Pomožno: skupaj opravljeno delo je celo natanko tedaj, ko se seštejejo hitrosti dela.
pomozno -/
theorem celo_iff {t t₁ t₂ : ℝ} (ht : 0 < t) (h₁ : 0 < t₁) (h₂ : 0 < t₂) :
    opravljeno t t₁ + opravljeno t t₂ = 1 ↔ 1 / t = 1 / t₁ + 1 / t₂ := by
  unfold opravljeno
  constructor <;> intro h <;> field_simp at h ⊢ <;> linarith

/-- Pomožno: skupni čas je t₁t₂/(t₁ + t₂).
pomozno -/
theorem celo_iff_cas {t t₁ t₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂) :
    opravljeno t t₁ + opravljeno t t₂ = 1 ↔ t = t₁ * t₂ / (t₁ + t₂) := by
  unfold opravljeno
  have : t₁ + t₂ ≠ 0 := by positivity
  constructor <;> intro h <;> field_simp at h ⊢ <;> linarith

/-- Pomožno: skupni čas je krajši od časa vsakega posameznika.
pomozno -/
theorem krajsi {t t₁ t₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂) (h : opravljeno t t₁ + opravljeno t t₂ = 1) :
    0 < t ∧ t < t₁ ∧ t < t₂ := by
  rw [celo_iff_cas h₁ h₂] at h
  have hv : 0 < t₁ + t₂ := by positivity
  refine ⟨h ▸ by positivity, ?_, ?_⟩ <;> rw [h, div_lt_iff₀ hv] <;> nlinarith

/-- Pomožno: povprečna hitrost za enaki poti s tja in nazaj.
pomozno -/
theorem tja_nazaj {s v₁ v₂ : ℝ} (hs : 0 < s) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    povprecna (s + s) (s / v₁ + s / v₂) = 2 * v₁ * v₂ / (v₁ + v₂) := by
  unfold povprecna
  field_simp
  ring

/-- Pomožno: srečanje pri gibanju drug proti drugemu.
pomozno -/
theorem nasproti {d v₁ v₂ : ℝ} (h : 0 < v₁ + v₂) (t : ℝ) : razmikNasproti d v₁ v₂ t = 0 ↔ t = d / (v₁ + v₂) := by
  unfold razmikNasproti
  rw [eq_div_iff h.ne']
  constructor <;> intro h <;> linarith

/-- Pomožno: srečanje pri dohitevanju.
pomozno -/
theorem dohiti {d v₁ v₂ : ℝ} (h : v₂ < v₁) (t : ℝ) : razmikDohitevanje d v₁ v₂ t = 0 ↔ t = d / (v₁ - v₂) := by
  unfold razmikDohitevanje
  rw [eq_div_iff (sub_pos.2 h).ne']
  constructor <;> intro h <;> linarith

/-! ## Razlaga: skupno delo -/

/-- Razpredelnica, 1 h: Jure 1/6, vajenec 1/12, skupaj 3/12 = 1/4.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#tabela-1h
besedilo: »| $1\,\mathrm{h}$ | $\frac{1}{6}$ | $\frac{1}{12}$ | $\frac{3}{12} = \frac{1}{4}$ |« -/
theorem tabela_1h : opravljeno 1 6 = 1 / 6 ∧ opravljeno 1 12 = 1 / 12 ∧
    opravljeno 1 6 + opravljeno 1 12 = 3 / 12 ∧ (3 / 12 : ℝ) = 1 / 4 := by
  norm_num [opravljeno]

/-- Razpredelnica, 2 h: Jure 2/6, vajenec 2/12, skupaj 1/2.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#tabela-2h
besedilo: »| $2\,\mathrm{h}$ | $\frac{2}{6}$ | $\frac{2}{12}$ | $\frac{1}{2}$ |« -/
theorem tabela_2h : opravljeno 2 6 = 2 / 6 ∧ opravljeno 2 12 = 2 / 12 ∧
    opravljeno 2 6 + opravljeno 2 12 = 1 / 2 := by
  norm_num [opravljeno]

/-- Razpredelnica, 4 h: Jure 4/6, vajenec 4/12, skupaj 1 (cela kopalnica).
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#tabela-4h
besedilo: »| $4\,\mathrm{h}$ | $\frac{4}{6}$ | $\frac{4}{12}$ | $1$ |« -/
theorem tabela_4h : opravljeno 4 6 = 4 / 6 ∧ opravljeno 4 12 = 4 / 12 ∧
    opravljeno 4 6 + opravljeno 4 12 = 1 := by
  norm_num [opravljeno]

/-- Razlaga: v vsaki uri skupaj opravita četrtino, celo delo je končano natanko po 4 urah (in ne po 9).
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#stiri-ure
besedilo: »Vsako uro skupaj opravita četrtino dela, zato končata v $4$ urah, ne v $9$.« -/
theorem stiri_ure : (∀ t : ℝ, (opravljeno (t + 1) 6 + opravljeno (t + 1) 12) - (opravljeno t 6 + opravljeno t 12) = 1 / 4) ∧
    (∀ t : ℝ, opravljeno t 6 + opravljeno t 12 = 1 ↔ t = 4) ∧ opravljeno 9 6 + opravljeno 9 12 ≠ 1 := by
  unfold opravljeno
  refine ⟨fun t => by ring, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Razlaga, pravilo: pri skupnem delu (skupaj opravljeno je celo delo) je 1/t = 1/t₁ + 1/t₂ in obratno.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#pravilo-delo
besedilo: »$$\frac{1}{t} = \frac{1}{t_1} + \frac{1}{t_2}$$« -/
theorem pravilo_delo {t t₁ t₂ : ℝ} (ht : 0 < t) (h₁ : 0 < t₁) (h₂ : 0 < t₂) :
    opravljeno t t₁ + opravljeno t t₂ = 1 ↔ 1 / t = 1 / t₁ + 1 / t₂ := celo_iff ht h₁ h₂

example := pravilo_delo (t := 4) (t₁ := 6) (t₂ := 12) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga (premisli): trije skupaj opravijo tretjino na uro in končajo v 3 urah; kdor koli se pridruži s hitrostjo dela 1/T,
čas skrajša (h je dotedanja skupna hitrost dela, 1/h dotedanji čas).
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#trije
besedilo: »$\dfrac{1}{6} + \dfrac{1}{12} + \dfrac{1}{12} = \dfrac{4}{12} = \dfrac{1}{3}$ kopalnice na uro, torej $3$ ure. Vsak nov delavec skrajša čas, tudi počasen.« -/
theorem trije {h T : ℝ} (hh : 0 < h) (hT : 0 < T) : (1 / 6 + 1 / 12 + 1 / 12 : ℝ) = 4 / 12 ∧ (4 / 12 : ℝ) = 1 / 3 ∧
    (∀ t : ℝ, opravljeno t 6 + opravljeno t 12 + opravljeno t 12 = 1 ↔ t = 3) ∧ 1 / (h + 1 / T) < 1 / h := by
  refine ⟨by norm_num, by norm_num, fun t => ?_, ?_⟩
  · unfold opravljeno
    exact ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩
  · exact one_div_lt_one_div_of_lt hh (lt_add_of_pos_right h (by positivity))

example := trije (h := 1 / 4) (T := 12) (by norm_num) (by norm_num)

/-! ## Razlaga: povprečna hitrost -/

/-- Razpredelnica: 120 km v eno smer, časa 2 h in 3 h, povprečje 240/5 = 48.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#tabela-120
besedilo: »| $120\,\mathrm{km}$ | $2\,\mathrm{h}$ | $3\,\mathrm{h}$ | $\frac{240}{5} = 48\,\mathrm{km/h}$ |« -/
theorem tabela_120 : (120 / 60 : ℝ) = 2 ∧ (120 / 40 : ℝ) = 3 ∧
    povprecna (120 + 120) (120 / 60 + 120 / 40) = 240 / 5 ∧ (240 / 5 : ℝ) = 48 := by
  norm_num [povprecna]

/-- Razpredelnica: 60 km v eno smer, časa 1 h in 1,5 h, povprečje 120/2,5 = 48.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#tabela-60
besedilo: »| $60\,\mathrm{km}$ | $1\,\mathrm{h}$ | $1{,}5\,\mathrm{h}$ | $\frac{120}{2{,}5} = 48\,\mathrm{km/h}$ |« -/
theorem tabela_60 : (60 / 60 : ℝ) = 1 ∧ (60 / 40 : ℝ) = 1.5 ∧
    povprecna (60 + 60) (60 / 60 + 60 / 40) = 120 / 2.5 ∧ (120 / 2.5 : ℝ) = 48 := by
  norm_num [povprecna]

/-- Razlaga: povprečje je 48 (in ne 50) za vsako razdaljo; za enaki poti velja 2v₁v₂/(v₁ + v₂); preizkus 2·60·40/100 = 48.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#krajsa-formula
besedilo: »Obakrat dobimo $48$, ne $50$. Razdalja ne vpliva na rezultat. Povprečna hitrost je vedno **celotna pot, deljena s celotnim časom**: $v_\mathrm{p} = \dfrac{s}{t}$. Če sta poti tja in nazaj enaki, velja krajša formula $v_\mathrm{p} = \dfrac{2 v_1 v_2}{v_1 + v_2}$. Preveri: $\dfrac{2 \cdot 60 \cdot 40}{100} = 48$.« -/
theorem krajsa_formula {s v₁ v₂ : ℝ} (hs : 0 < s) (h₁ : 0 < v₁) (h₂ : 0 < v₂) :
    povprecna (s + s) (s / 60 + s / 40) = 48 ∧ (48 : ℝ) ≠ 50 ∧ (∀ pot cas : ℝ, povprecna pot cas = pot / cas) ∧
    povprecna (s + s) (s / v₁ + s / v₂) = 2 * v₁ * v₂ / (v₁ + v₂) ∧ (2 * 60 * 40 / 100 : ℝ) = 48 := by
  refine ⟨?_, by norm_num, fun _ _ => rfl, tja_nazaj hs h₁ h₂, by norm_num⟩
  rw [tja_nazaj hs (by norm_num) (by norm_num)]; norm_num

example := krajsa_formula (s := 120) (v₁ := 60) (v₂ := 40) (by norm_num) (by norm_num) (by norm_num)

/-- Razlaga (premisli): 120 km s 40 km/h traja 3 ure, s 60 km/h 2 uri; povprečje, uteženo s časoma, je 48, bližje 40 kot 60.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#dlje-casa
besedilo: »Ker kombi s $40\,\mathrm{km/h}$ vozi dlje časa: $3$ ure, s $60\,\mathrm{km/h}$ pa le $2$ uri. Povprečna hitrost upošteva, koliko časa vozi s posamezno hitrostjo.« -/
theorem dlje_casa : (120 / 40 : ℝ) = 3 ∧ (120 / 60 : ℝ) = 2 ∧ (2 : ℝ) < 3 ∧
    povprecna (40 * 3 + 60 * 2) (3 + 2) = 48 ∧ |(48 : ℝ) - 40| < |(48 : ℝ) - 60| := by
  norm_num [povprecna, abs_of_pos, abs_of_neg]

/-! ## Razlaga: srečevanje -/

/-- Razlaga, srečevanje: v vsaki uri se razmik skrajša za v₁ + v₂ (nasproti) oziroma v₁ − v₂ (dohitevanje); srečanje je natanko
ob času razdalja : hitrost približevanja.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#priblizevanje
besedilo: »Ko gresta drug proti drugemu, se skrajša za $v_1 + v_2$. Ko hitrejši dohiteva počasnejšega, se skrajša le za $v_1 - v_2$. Čas do srečanja je zato razdalja, deljena s to **hitrostjo približevanja**.« -/
theorem priblizevanje {d v₁ v₂ : ℝ} (h₂ : 0 < v₂) (h : v₂ < v₁) (t : ℝ) :
    razmikNasproti d v₁ v₂ t - razmikNasproti d v₁ v₂ (t + 1) = v₁ + v₂ ∧
    razmikDohitevanje d v₁ v₂ t - razmikDohitevanje d v₁ v₂ (t + 1) = v₁ - v₂ ∧
    (razmikNasproti d v₁ v₂ t = 0 ↔ t = d / (v₁ + v₂)) ∧ (razmikDohitevanje d v₁ v₂ t = 0 ↔ t = d / (v₁ - v₂)) :=
  ⟨by unfold razmikNasproti; ring, by unfold razmikDohitevanje; ring, nasproti (by linarith) t, dohiti h t⟩

example := priblizevanje (d := 100) (v₁ := 60) (v₂ := 40) (by norm_num) (by norm_num) 1

/-- Razlaga (nastavitve simulacije 60, 40, 100): nasproti se srečata po 1 uri, pri dohitevanju po 5 urah, razmik se zmanjša za 20.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#simulacija
besedilo: »Opazi, da se srečata po $1$ uri. Preklopi na »Dohitevanje« z enakimi nastavitvami: zdaj traja $5$ ur, ker se razmik vsako uro zmanjša le za $20\,\mathrm{km}$.« -/
theorem simulacija (t : ℝ) : (razmikNasproti 100 60 40 t = 0 ↔ t = 1) ∧ (razmikDohitevanje 100 60 40 t = 0 ↔ t = 5) ∧
    razmikDohitevanje 100 60 40 t - razmikDohitevanje 100 60 40 (t + 1) = 20 := by
  unfold razmikNasproti razmikDohitevanje
  exact ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by ring⟩

/-! ## Razlaga: mešanice -/

/-- Razlaga, mešanica: 1 + 9 = 10 kg cementa v 40 kg je 25 %, ne 20 %; do 10 % je trikrat dlje kot do 30 %, ker je druge mešanice
trikrat več: splošno sta odmika deleža c od p₁ in p₂ v obratnem razmerju mas.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#zidar
besedilo: »Preštejmo kilograme cementa: $1\,\mathrm{kg} + 9\,\mathrm{kg} = 10\,\mathrm{kg}$ v $40\,\mathrm{kg}$ mešanice, torej $25\,\%$. Rezultat je bližje odstotku večje količine: od $25\,\%$ do $10\,\%$ je trikrat dlje kot do $30\,\%$, ker je druge mešanice trikrat več.« -/
theorem zidar {m₁ m₂ : ℝ} (h₁ : 0 < m₁) (h₂ : 0 < m₂) (p₁ p₂ : ℝ) :
    (10 / 100 * 10 : ℝ) = 1 ∧ (30 / 100 * 30 : ℝ) = 9 ∧ (1 + 9 : ℝ) = 10 ∧ (10 + 30 : ℝ) = 40 ∧
    delez (10 / 100 * 10 + 30 / 100 * 30) (10 + 30) = 25 / 100 ∧ (25 - 10 : ℝ) = 3 * (30 - 25) ∧ (30 : ℝ) = 3 * 10 ∧
    m₁ * (delez (p₁ * m₁ + p₂ * m₂) (m₁ + m₂) - p₁) = m₂ * (p₂ - delez (p₁ * m₁ + p₂ * m₂) (m₁ + m₂)) := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num [delez], by norm_num, by norm_num, ?_⟩
  unfold delez
  field_simp
  ring

example := zidar (m₁ := 10) (m₂ := 30) (by norm_num) (by norm_num) (10 / 100) (30 / 100)

/-! ## Primer 1: dva pleskarja -/

/-- Primer 1 (formula): 1/t = 1/t₁ + 1/t₂ velja natanko za čas, ko je skupaj opravljeno celo delo; ta čas je t₁t₂/(t₁ + t₂).
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#primer-1-formula
besedilo: »$\dfrac{1}{t} = \dfrac{1}{t_1} + \dfrac{1}{t_2}$« -/
theorem primer1_formula {t t₁ t₂ : ℝ} (ht : 0 < t) (h₁ : 0 < t₁) (h₂ : 0 < t₂) :
    (1 / t = 1 / t₁ + 1 / t₂ ↔ opravljeno t t₁ + opravljeno t t₂ = 1) ∧
    (1 / t = 1 / t₁ + 1 / t₂ ↔ t = t₁ * t₂ / (t₁ + t₂)) :=
  ⟨(celo_iff ht h₁ h₂).symm, (celo_iff ht h₁ h₂).symm.trans (celo_iff_cas h₁ h₂)⟩

example := primer1_formula (t := 2) (t₁ := 3) (t₂ := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Primer 1, korak 1: v eni uri Ana 1/3 sobe, Bor 1/6.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#ana-bor
besedilo: »Ana na uro prepleska $\dfrac{1}{3}$ sobe, Bor $\dfrac{1}{6}$ sobe.« -/
theorem ana_bor : opravljeno 1 3 = 1 / 3 ∧ opravljeno 1 6 = 1 / 6 := ⟨rfl, rfl⟩

/-- Primer 1, korak 2: skupaj na uro polovica sobe.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#pol-sobe
besedilo: »Skupaj na uro: $\dfrac{1}{3} + \dfrac{1}{6} = \dfrac{1}{2}$ sobe, ker se hitrosti dela seštevajo.« -/
theorem pol_sobe : opravljeno 1 3 + opravljeno 1 6 = 1 / 3 + 1 / 6 ∧ (1 / 3 + 1 / 6 : ℝ) = 1 / 2 := by
  norm_num [opravljeno]

/-- Primer 1, korak 3: pol sobe na uro je cela soba natanko po 2 urah.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#pol-na-uro
besedilo: »Pol sobe na uro pomeni celo sobo v $2$ urah.« -/
theorem pol_na_uro (t : ℝ) : 1 / 2 * t = 1 ↔ t = 2 := ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩

/-- Primer 1, odgovor.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#primer-1
besedilo: »Odgovor: skupaj sobo prepleskata v $2$ urah.« -/
theorem primer1 (t : ℝ) : opravljeno t 3 + opravljeno t 6 = 1 ↔ t = 2 := by
  unfold opravljeno
  exact ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩

/-! ## Primer 2: jarek -/

/-- Primer 2 (formula): bagra se srečata natanko ob t = d/(v_A + v_B); A je tedaj izkopal v_A·t, B pa preostanek jarka.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#jarek-formula
besedilo: »$t = \dfrac{d}{v_A + v_B}$, nato $s_A = v_A \cdot t$« -/
theorem jarek_formula {vA vB : ℝ} (hA : 0 < vA) (hB : 0 < vB) (d t : ℝ) :
    (razmikNasproti d vA vB t = 0 ↔ t = d / (vA + vB)) ∧ (razmikNasproti d vA vB t = 0 ↔ vA * t = d - vB * t) := by
  refine ⟨nasproti (by linarith) t, ?_⟩
  unfold razmikNasproti
  constructor <;> intro h <;> linarith

example := jarek_formula (vA := 12) (vB := 8) (by norm_num) (by norm_num) 180 9

/-- Primer 2, korak 1: neizkopani del se vsako uro skrajša za 12 + 8 = 20.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#dvajset-metrov
besedilo: »Bagra se približujeta drug drugemu, zato se neizkopani del vsako uro skrajša za $12 + 8 = 20$ metrov.« -/
theorem dvajset_metrov (t : ℝ) : razmikNasproti 180 12 8 t - razmikNasproti 180 12 8 (t + 1) = 12 + 8 ∧
    (12 + 8 : ℝ) = 20 := by
  unfold razmikNasproti
  exact ⟨by ring, by norm_num⟩

/-- Primer 2, korak 2: čas srečanja je 180 : 20 = 9.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#devet-ur
besedilo: »$t = 180 : 20 = 9$ ur.« 
besedilo-kratko: cel korak je le ta račun -/
theorem devet_ur (t : ℝ) : (razmikNasproti 180 12 8 t = 0 ↔ t = 180 / 20) ∧ (180 / 20 : ℝ) = 9 := by
  unfold razmikNasproti
  exact ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Primer 2, korak 3: A izkoplje 108 m, B 72 m.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#izkopano
besedilo: »Bager A izkoplje $12 \cdot 9 = 108$ metrov, bager B $8 \cdot 9 = 72$ metrov.« -/
theorem izkopano : (12 * 9 : ℝ) = 108 ∧ (8 * 9 : ℝ) = 72 := by norm_num

/-- Primer 2, korak 4: skupaj cel jarek 180 m, razmik ob 9 h je 0.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#cel-jarek
besedilo: »Preverimo: $108 + 72 = 180$, kar je cel jarek.« -/
theorem cel_jarek : (108 + 72 : ℝ) = 180 ∧ razmikNasproti 180 12 8 9 = 0 := by norm_num [razmikNasproti]

/-- Primer 2, odgovor: sistem »razmik je 0 in s = 12t« ima natanko rešitev t = 9, s = 108.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#primer-2
besedilo: »Odgovor: srečata se po $9$ urah, bager A izkoplje $108\,\mathrm{m}$.« -/
theorem primer2 (t s : ℝ) : (razmikNasproti 180 12 8 t = 0 ∧ s = 12 * t) ↔ (t = 9 ∧ s = 108) := by
  unfold razmikNasproti
  constructor
  · rintro ⟨h, rfl⟩
    exact ⟨by linarith, by linarith⟩
  · rintro ⟨rfl, rfl⟩
    norm_num

/-! ## Primer 3: koliko cementa dodati -/

/-- Primer 3 (formula): delež po dodajanju x kg cementa mešanici s 30 kg in 20 % cementa je (6 + x)/(30 + x); zahteva 25 % je
enačba (6 + x)/(30 + x) = 0,25.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#cement-formula
besedilo: »$\text{delež} = \dfrac{\text{masa cementa}}{\text{masa mešanice}}$, torej $\dfrac{6 + x}{30 + x} = 0{,}25$« -/
theorem cement_formula (c m x : ℝ) : delez c m = c / m ∧ delez (20 / 100 * 30 + x) (30 + x) = (6 + x) / (30 + x) ∧
    (delez (20 / 100 * 30 + x) (30 + x) = 25 / 100 ↔ (6 + x) / (30 + x) = 0.25) := by
  have h : delez (20 / 100 * 30 + x) (30 + x) = (6 + x) / (30 + x) := by unfold delez; norm_num
  exact ⟨rfl, h, by rw [h]; norm_num⟩

/-- Primer 3, korak 1.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#sest-kilogramov
besedilo: »Cementa je zdaj $0{,}2 \cdot 30 = 6$ kilogramov.« -/
theorem sest_kilogramov : (0.2 * 30 : ℝ) = 6 ∧ (0.2 : ℝ) = 20 / 100 := by norm_num

/-- Primer 3, korak 2: z dodanim x > 0 se povečata masa cementa in masa mešanice; želeni delež da enačbo (6 + x)/(30 + x) = 0,25.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#dodamo-x
besedilo: »Ko dodamo $x$ kilogramov, se poveča masa cementa in tudi masa vse mešanice: $\dfrac{6 + x}{30 + x} = 0{,}25$.« -/
theorem dodamo_x {x : ℝ} (hx : 0 < x) : 6 < 6 + x ∧ 30 < 30 + x ∧
    (delez (6 + x) (30 + x) = 25 / 100 ↔ (6 + x) / (30 + x) = 0.25) := by
  refine ⟨by linarith, by linarith, ?_⟩
  unfold delez; norm_num

example := dodamo_x (x := 2) (by norm_num)

/-- Primer 3, korak 3: množenje z imenovalcem 30 + x ≠ 0 je enakovredno.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#mnozimo
besedilo: »Pomnožimo z imenovalcem: $6 + x = 7{,}5 + 0{,}25x$.« -/
theorem mnozimo {x : ℝ} (hx : 0 ≤ x) : (6 + x) / (30 + x) = 0.25 ↔ 6 + x = 7.5 + 0.25 * x := by
  rw [div_eq_iff (by linarith)]
  constructor <;> intro h <;> linarith

example := mnozimo (x := 2) (by norm_num)

/-- Primer 3, korak 4.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#uredimo
besedilo: »Uredimo: $0{,}75x = 1{,}5$, zato $x = 2$.« -/
theorem uredimo (x : ℝ) : (6 + x = 7.5 + 0.25 * x ↔ 0.75 * x = 1.5) ∧ (0.75 * x = 1.5 ↔ x = 2) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 3, korak 5: preizkus z x = 2.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#preverimo-cement
besedilo: »Preverimo: $\dfrac{8}{32} = 0{,}25$.« -/
theorem preverimo_cement : (8 / 32 : ℝ) = 0.25 ∧ (6 + 2 : ℝ) / (30 + 2) = 8 / 32 := by norm_num

/-- Primer 3, odgovor: 25 % cementa dobimo natanko pri dodanih 2 kg.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#primer-3
besedilo: »Odgovor: dodati mora $2\,\mathrm{kg}$ cementa.« -/
theorem primer3 {x : ℝ} (hx : 0 ≤ x) : delez (20 / 100 * 30 + x) (30 + x) = 25 / 100 ↔ x = 2 := by
  rw [(cement_formula 0 0 x).2.2, mnozimo hx, (uredimo x).1, (uredimo x).2]

example := primer3 (x := 2) (by norm_num)

/-! ## Primer 4: pot nazaj -/

/-- Primer 4 (formula): povprečna hitrost je celotna pot, deljena s celotnim časom, torej tista stalna hitrost, s katero bi v istem
času prevozili isto pot.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#primer-4-formula
besedilo: »$v_\mathrm{p} = \dfrac{\text{celotna pot}}{\text{celotni čas}}$« -/
theorem primer4_formula {t : ℝ} (ht : 0 < t) (s v : ℝ) : povprecna s t = s / t ∧ (v = povprecna s t ↔ v * t = s) :=
  ⟨rfl, eq_div_iff ht.ne'⟩

example := primer4_formula (t := 3) (by norm_num) 120 40

/-- Primer 4, korak 1.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#dve-uri-tja
besedilo: »Tja potrebuje $60 : 30 = 2$ uri.« -/
theorem dve_uri_tja (t : ℝ) : (30 * t = 60 ↔ t = 60 / 30) ∧ (60 / 30 : ℝ) = 2 :=
  ⟨⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩, by norm_num⟩

/-- Primer 4, korak 2: 120 km s povprečjem 40 km/h je natanko v 120 : 40 = 3 urah.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#tri-ure
besedilo: »Za $120$ kilometrov (tja in nazaj) s povprečjem $40\,\mathrm{km/h}$ sme porabiti $120 : 40 = 3$ ure.« -/
theorem tri_ure {t : ℝ} (ht : 0 < t) : (60 + 60 : ℝ) = 120 ∧ (povprecna 120 t = 40 ↔ t = 120 / 40) ∧
    (120 / 40 : ℝ) = 3 := by
  refine ⟨by norm_num, ?_, by norm_num⟩
  unfold povprecna
  rw [div_eq_iff ht.ne']
  constructor <;> intro h <;> linarith

example := tri_ure (t := 3) (by norm_num)

/-- Primer 4, odgovor: povprečje 40 km/h dobi natanko pri v₂ = 60; povprečenje hitrosti (30 + v)/2 = 40 bi dalo 50, kar je narobe.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#primer-4
besedilo: »Za pot nazaj ostane $3 - 2 = 1$ ura, zato je $v_2 = 60\,\mathrm{km} : 1\,\mathrm{h} = 60\,\mathrm{km/h}$. Ne $50\,\mathrm{km/h}$, kot bi dalo povprečenje hitrosti.« -/
theorem primer4 {v : ℝ} (hv : 0 < v) : (3 - 2 : ℝ) = 1 ∧ (60 / 1 : ℝ) = 60 ∧
    (povprecna (60 + 60) (60 / 30 + 60 / v) = 40 ↔ v = 60) ∧ ((30 + v) / 2 = 40 ↔ v = 50) ∧
    povprecna (60 + 60) (60 / 30 + 60 / 50) ≠ 40 := by
  refine ⟨by norm_num, by norm_num, ?_, ?_, by norm_num [povprecna]⟩
  · unfold povprecna
    rw [div_eq_iff (by positivity)]
    constructor
    · intro h; field_simp at h; linarith
    · rintro rfl; norm_num
  · constructor <;> intro h <;> linarith

example := primer4 (v := 60) (by norm_num)

/-! ## Pogoste napake -/

/-- Pogoste napake 1: (6 + 12)/2 = 9, pravi čas pa je 4; splošno je skupni čas krajši od obeh časov, zato ni ne njuna vsota ne
njuno povprečje.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#napaka-povprecje-casov
besedilo: »Žanov račun $\dfrac{6 + 12}{2} = 9$ ur je napačen, ker časi skupnega dela niso količina, ki bi se seštevala. Skupni čas mora biti krajši od časa hitrejšega delavca.« -/
theorem napaka_povprecje_casov {t t₁ t₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂) (h : opravljeno t t₁ + opravljeno t t₂ = 1) :
    ((6 + 12) / 2 : ℝ) = 9 ∧ opravljeno 9 6 + opravljeno 9 12 ≠ 1 ∧ t < min t₁ t₂ ∧ t ≠ t₁ + t₂ ∧ t ≠ (t₁ + t₂) / 2 := by
  obtain ⟨-, a, b⟩ := krajsi h₁ h₂ h
  exact ⟨by norm_num, by norm_num [opravljeno], lt_min a b, by linarith |> ne_of_lt, by linarith |> ne_of_lt⟩

example := napaka_povprecje_casov (t := 4) (t₁ := 6) (t₂ := 12) (by norm_num) (by norm_num) (by norm_num [opravljeno])

/-- Pogoste napake 2: povprečje s hitrostma 60 (t₁ ur) in 40 (t₂ ur) je 50 natanko tedaj, ko sta časa enaka; če s 40 vozi dlje, je
manjše od 50.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#napaka-povprecje-hitrosti
besedilo: »$\dfrac{60 + 40}{2} = 50$ bi veljalo le, če bi kombi z obema hitrostma vozil enako dolgo. Ker počasneje vozi dlje, je povprečje manjše.« -/
theorem napaka_povprecje_hitrosti {t₁ t₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂) : ((60 + 40) / 2 : ℝ) = 50 ∧
    (povprecna (60 * t₁ + 40 * t₂) (t₁ + t₂) = 50 ↔ t₁ = t₂) ∧
    (povprecna (60 * t₁ + 40 * t₂) (t₁ + t₂) < 50 ↔ t₁ < t₂) := by
  have hv : 0 < t₁ + t₂ := by linarith
  unfold povprecna
  rw [div_eq_iff hv.ne', div_lt_iff₀ hv]
  refine ⟨by norm_num, ?_, ?_⟩ <;> constructor <;> intro h <;> linarith

example := napaka_povprecje_hitrosti (t₁ := 2) (t₂ := 3) (by norm_num) (by norm_num)

/-- Pogoste napake 3: seštevek hitrosti pri dohitevanju da prekratek čas; razmik se v eni uri zmanjša za v₁ + v₂ (nasproti)
oziroma v₁ − v₂ (v isto smer).
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#napaka-znaka
besedilo: »Kdor pri dohitevanju sešteje hitrosti, dobi prekratek čas. Vprašaj se, za koliko se razmik zmanjša v eni uri: nasproti $v_1 + v_2$, v isto smer $v_1 - v_2$.« -/
theorem napaka_znaka {d v₁ v₂ : ℝ} (hd : 0 < d) (h₂ : 0 < v₂) (h : v₂ < v₁) :
    razmikDohitevanje d v₁ v₂ (d / (v₁ - v₂)) = 0 ∧ d / (v₁ + v₂) < d / (v₁ - v₂) ∧
    ∀ t : ℝ, razmikNasproti d v₁ v₂ t - razmikNasproti d v₁ v₂ (t + 1) = v₁ + v₂ ∧
      razmikDohitevanje d v₁ v₂ t - razmikDohitevanje d v₁ v₂ (t + 1) = v₁ - v₂ :=
  ⟨(dohiti h _).2 rfl, div_lt_div_of_pos_left hd (by linarith) (by linarith),
    fun t => ⟨(priblizevanje h₂ h t).1, (priblizevanje h₂ h t).2.1⟩⟩

example := napaka_znaka (d := 100) (v₁ := 60) (v₂ := 40) (by norm_num) (by norm_num) (by norm_num)

/-- Pogoste napake 4: 5 % od 30 kg je 1,5 kg; delež po dodajanju je 7,5/31,5, na desetinko odstotka 23,8 %, in ne 25 %.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#napaka-masa
besedilo: »Kdor pri Primeru 3 doda $5\,\%$ od $30\,\mathrm{kg}$, torej $1{,}5\,\mathrm{kg}$, pozabi, da se z dodajanjem poveča tudi masa mešanice. Tako dobi le približno $23{,}8\,\%$.« -/
theorem napaka_masa : (5 / 100 * 30 : ℝ) = 1.5 ∧ (30 : ℝ) < 30 + 1.5 ∧ |delez (6 + 1.5) (30 + 1.5) - 23.8 / 100| < 0.05 / 100 ∧
    delez (6 + 1.5) (30 + 1.5) < 25 / 100 := by
  refine ⟨by norm_num, by norm_num, ?_, by norm_num [delez]⟩
  unfold delez
  rw [abs_lt]; constructor <;> norm_num

/-- Pogoste napake 5: 1,2 h je 72 min = 1 h 12 min, 1 h 20 min pa 80 min; 0,2 · 60 = 12.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#decimalne-ure
besedilo: »$1{,}2\,\mathrm{h}$ ni $1\,\mathrm{h}\,20\,\mathrm{min}$, ampak $1\,\mathrm{h}\,12\,\mathrm{min}$, ker je $0{,}2 \cdot 60 = 12$.« -/
theorem decimalne_ure : (1.2 * 60 : ℝ) ≠ 1 * 60 + 20 ∧ (1.2 * 60 : ℝ) = 1 * 60 + 12 ∧ (0.2 * 60 : ℝ) = 12 := by norm_num

/-! ## Povzetek -/

/-- Povzetek, hitrost dela: v eni uri opravi 1/t dela (po t urah celo); pri skupnem delu se hitrosti seštejejo.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#povzetek-delo
besedilo: »Hitrost dela: kdor konča v času $t$, opravi $\dfrac{1}{t}$ dela na uro. Pri skupnem delu se hitrosti seštevajo: $\dfrac{1}{t} = \dfrac{1}{t_1} + \dfrac{1}{t_2}$.« -/
theorem povzetek_delo {t t₁ t₂ : ℝ} (ht : 0 < t) (h₁ : 0 < t₁) (h₂ : 0 < t₂) :
    opravljeno t t = 1 ∧ (∀ u : ℝ, opravljeno (u + 1) t - opravljeno u t = 1 / t) ∧
    (opravljeno t t₁ + opravljeno t t₂ = 1 ↔ 1 / t = 1 / t₁ + 1 / t₂) :=
  ⟨div_self ht.ne', fun u => by unfold opravljeno; ring, celo_iff ht h₁ h₂⟩

example := povzetek_delo (t := 2) (t₁ := 3) (t₂ := 6) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek, povprečna hitrost: za enaki poti 2v₁v₂/(v₁ + v₂), pri različnih hitrostih manj od (v₁ + v₂)/2.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#povzetek-hitrost
besedilo: »Povprečna hitrost je celotna pot, deljena s celotnim časom. Za enaki poti: $\dfrac{2v_1v_2}{v_1 + v_2}$, pri različnih hitrostih vedno manj od navadnega povprečja.« -/
theorem povzetek_hitrost {s v₁ v₂ : ℝ} (hs : 0 < s) (h₁ : 0 < v₁) (h₂ : 0 < v₂) (h : v₁ ≠ v₂) :
    (∀ pot cas : ℝ, povprecna pot cas = pot / cas) ∧
    povprecna (s + s) (s / v₁ + s / v₂) = 2 * v₁ * v₂ / (v₁ + v₂) ∧ 2 * v₁ * v₂ / (v₁ + v₂) < (v₁ + v₂) / 2 := by
  refine ⟨fun _ _ => rfl, tja_nazaj hs h₁ h₂, ?_⟩
  rw [div_lt_iff₀ (by linarith)]
  nlinarith [sq_pos_of_pos (abs_pos.2 (sub_ne_zero.2 h)), sq_abs (v₁ - v₂)]

example := povzetek_hitrost (s := 120) (v₁ := 60) (v₂ := 40) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

/-- Povzetek, srečevanje.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#povzetek-srecevanje
besedilo: »Srečevanje: čas je razdalja, deljena z $v_1 + v_2$ (nasproti) ali $v_1 - v_2$ (dohitevanje).« -/
theorem povzetek_srecevanje {d v₁ v₂ : ℝ} (h₂ : 0 < v₂) (h : v₂ < v₁) (t : ℝ) :
    (razmikNasproti d v₁ v₂ t = 0 ↔ t = d / (v₁ + v₂)) ∧ (razmikDohitevanje d v₁ v₂ t = 0 ↔ t = d / (v₁ - v₂)) :=
  (priblizevanje h₂ h t).2.2

example := povzetek_srecevanje (d := 100) (v₁ := 60) (v₂ := 40) (by norm_num) (by norm_num) 5

/-- Povzetek, preizkus: skupni čas je krajši od najkrajšega; delež v mešanici dveh različnih deležev je strogo med njima.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#povzetek-preizkus
besedilo: »Rezultat preveri: skupni čas je krajši od najkrajšega, mešanica je med obema odstotkoma.« -/
theorem povzetek_preizkus {t t₁ t₂ m₁ m₂ p₁ p₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂)
    (h : opravljeno t t₁ + opravljeno t t₂ = 1) (hm₁ : 0 < m₁) (hm₂ : 0 < m₂) (hp : p₁ < p₂) :
    t < min t₁ t₂ ∧ p₁ < delez (p₁ * m₁ + p₂ * m₂) (m₁ + m₂) ∧ delez (p₁ * m₁ + p₂ * m₂) (m₁ + m₂) < p₂ := by
  obtain ⟨-, a, b⟩ := krajsi h₁ h₂ h
  have hv : 0 < m₁ + m₂ := by linarith
  refine ⟨lt_min a b, ?_, ?_⟩ <;> unfold delez
  · rw [lt_div_iff₀ hv]; nlinarith
  · rw [div_lt_iff₀ hv]; nlinarith

example := povzetek_preizkus (t := 4) (t₁ := 6) (t₂ := 12) (m₁ := 10) (m₂ := 30) (p₁ := 1 / 10) (p₂ := 3 / 10) (by norm_num)
  (by norm_num) (by norm_num [opravljeno]) (by norm_num) (by norm_num) (by norm_num)

/-! ## Drugače: korak za korakom in zgodba -/

/-- Drugače 1: 1/6 = 2/12, 2/12 + 1/12 = 3/12 = 1/4 na uro, celo delo v 4 urah.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#drugace-delo
besedilo: »(Jure $6\,\mathrm{h}$, vajenec $12\,\mathrm{h}$): $\dfrac{1}{6} = \dfrac{2}{12}$, $\dfrac{2}{12} + \dfrac{1}{12} = \dfrac{3}{12} = \dfrac{1}{4}$ na uro, torej $4\,\mathrm{h}$.« -/
theorem drugace_delo : (1 / 6 : ℝ) = 2 / 12 ∧ (2 / 12 + 1 / 12 : ℝ) = 3 / 12 ∧ (3 / 12 : ℝ) = 1 / 4 ∧
    ∀ t : ℝ, opravljeno t 6 + opravljeno t 12 = 1 ↔ t = 4 :=
  ⟨by norm_num, by norm_num, by norm_num, stiri_ure.2.1⟩

/-- Drugače 2: časa 2 h in 3 h, skupaj 5 h, pot 240 km, 240 : 5 = 48.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#drugace-hitrost
besedilo: »($120\,\mathrm{km}$ tja s $60$, nazaj s $40$): časa $2\,\mathrm{h}$ in $3\,\mathrm{h}$, skupaj $5\,\mathrm{h}$; pot $240\,\mathrm{km}$; $240 : 5 = 48\,\mathrm{km/h}$.« -/
theorem drugace_hitrost : (120 / 60 : ℝ) = 2 ∧ (120 / 40 : ℝ) = 3 ∧ (2 + 3 : ℝ) = 5 ∧ (120 + 120 : ℝ) = 240 ∧
    povprecna 240 5 = 48 := by
  norm_num [povprecna]

/-- Drugače 3: približevanje 20 m/h, srečanje po 180 : 20 = 9 h.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#drugace-srecevanje
besedilo: »(jarek $180\,\mathrm{m}$, $12$ in $8\,\mathrm{m/h}$): približevanje $20\,\mathrm{m/h}$; $180 : 20 = 9\,\mathrm{h}$.« -/
theorem drugace_srecevanje (t : ℝ) : razmikNasproti 180 12 8 t - razmikNasproti 180 12 8 (t + 1) = 20 ∧
    (180 / 20 : ℝ) = 9 ∧ (razmikNasproti 180 12 8 t = 0 ↔ t = 9) := by
  unfold razmikNasproti
  exact ⟨by ring, by norm_num, fun h => by linarith, fun h => by rw [h]; norm_num⟩

/-- Drugače 4: cement 1 + 9 = 10 kg v 40 kg je 25 %.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#drugace-mesanica
besedilo: »($10\,\mathrm{kg}$ z $10\,\%$ in $30\,\mathrm{kg}$ s $30\,\%$): cement $1 + 9 = 10\,\mathrm{kg}$; vsega $40\,\mathrm{kg}$; $10 : 40 = 25\,\%$.« -/
theorem drugace_mesanica : (10 / 100 * 10 : ℝ) = 1 ∧ (30 / 100 * 30 : ℝ) = 9 ∧ (1 + 9 : ℝ) = 10 ∧ (10 + 30 : ℝ) = 40 ∧
    delez 10 40 = 25 / 100 := by
  norm_num [delez]

/-- Drugače 5: preizkus smisla rezultatov 4 h, 48 km/h in 25 %.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#drugace-preizkus
besedilo: »$4\,\mathrm{h} < 6\,\mathrm{h}$; $48$ je med $40$ in $60$; $25\,\%$ je med $10\,\%$ in $30\,\%$.« -/
theorem drugace_preizkus : (4 : ℝ) < 6 ∧ ((40 : ℝ) < 48 ∧ (48 : ℝ) < 60) ∧
    ((10 / 100 : ℝ) < 25 / 100 ∧ (25 / 100 : ℝ) < 30 / 100) := by norm_num

/-- Zgodba: od 12 pasov jih Jure (6 ur za vse) naredi 2 na uro, vajenec (12 ur za vse) 1, skupaj 3; vseh 12 je po 4 urah.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#pasovi
besedilo: »»Jaz bom vsako uro naredil dva pasova, ti enega. Skupaj trije na uro.« Po štirih urah je vseh dvanajst pasov pokritih.« -/
theorem pasovi : 12 * opravljeno 1 6 = 2 ∧ 12 * opravljeno 1 12 = 1 ∧ (2 + 1 : ℝ) = 3 ∧ ∀ t : ℝ, 3 * t = 12 ↔ t = 4 := by
  refine ⟨by norm_num [opravljeno], by norm_num [opravljeno], by norm_num, fun t => ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩⟩

/-! ## Preveri se (razlage) -/

/-- Preveri se 1, razlaga: v eni uri 1/t dela; skupni čas je obratna vrednost vsote deležev.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-pravilo
besedilo: »Kdor konča v času $t$, opravi $\dfrac{1}{t}$ dela na uro. Te deleže seštejemo, skupni čas je obratna vrednost vsote.« -/
theorem kviz_pravilo {t₁ t₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂) (t : ℝ) : opravljeno 1 t = 1 / t ∧
    (opravljeno t t₁ + opravljeno t t₂ = 1 ↔ t = 1 / (opravljeno 1 t₁ + opravljeno 1 t₂)) := by
  refine ⟨rfl, ?_⟩
  rw [celo_iff_cas h₁ h₂]
  have e : 1 / (opravljeno 1 t₁ + opravljeno 1 t₂) = t₁ * t₂ / (t₁ + t₂) := by
    unfold opravljeno
    field_simp
    ring
  rw [e]

example := kviz_pravilo (t₁ := 6) (t₂ := 12) (by norm_num) (by norm_num) 4

/-- Preveri se 1, povratna informacija: vsota časov je daljša od povprečja; skupaj končata prej kot vsak sam.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-vsota
besedilo: »Vsota časov je še daljša. Dva delavca končata prej kot vsak sam.« -/
theorem kviz_vsota {t t₁ t₂ : ℝ} (h₁ : 0 < t₁) (h₂ : 0 < t₂) (h : opravljeno t t₁ + opravljeno t t₂ = 1) :
    (t₁ + t₂) / 2 < t₁ + t₂ ∧ t < t₁ ∧ t < t₂ := ⟨by linarith, (krajsi h₁ h₂ h).2⟩

example := kviz_vsota (t := 4) (t₁ := 6) (t₂ := 12) (by norm_num) (by norm_num) (by norm_num [opravljeno])

/-- Preveri se 2, razlaga: 1/2 + 1/3 = 5/6 na uro, čas 6/5 h = 1,2 h = 72 min.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-crpalki
besedilo: »$\dfrac{1}{2} + \dfrac{1}{3} = \dfrac{5}{6}$ jame na uro, torej $\dfrac{6}{5}\,\mathrm{h} = 1{,}2\,\mathrm{h} = 72\,\mathrm{min}$.« -/
theorem kviz_crpalki : (1 / 2 + 1 / 3 : ℝ) = 5 / 6 ∧ (∀ t : ℝ, opravljeno t 2 + opravljeno t 3 = 1 ↔ t = 6 / 5) ∧
    (6 / 5 : ℝ) = 1.2 ∧ (1.2 * 60 : ℝ) = 72 := by
  refine ⟨by norm_num, fun t => ?_, by norm_num, by norm_num⟩
  unfold opravljeno
  exact ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩

/-- Preveri se 2, povratna informacija: 0,2 h je 12 minut in ne 20.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-minute
besedilo: »Pravilno je $1{,}2\,\mathrm{h}$, a $0{,}2\,\mathrm{h}$ je $12$ minut, ne $20$.« -/
theorem kviz_minute : opravljeno 1.2 2 + opravljeno 1.2 3 = 1 ∧ (0.2 * 60 : ℝ) = 12 ∧ (0.2 * 60 : ℝ) ≠ 20 := by
  norm_num [opravljeno]

/-- Preveri se 3, razlaga: za vsako dolžino poti s je povprečje s 4 in 6 enako 4,8, manj od 5, ker s 4 hodi dlje (s/6 < s/4).
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-tesar
besedilo: »Za enaki poti je $v_\mathrm{p} = \dfrac{2 \cdot 4 \cdot 6}{4 + 6} = 4{,}8\,\mathrm{km/h}$, manj od $5$, ker počasneje hodi dlje časa.« -/
theorem kviz_tesar {s : ℝ} (hs : 0 < s) : povprecna (s + s) (s / 4 + s / 6) = 2 * 4 * 6 / (4 + 6) ∧
    (2 * 4 * 6 / (4 + 6) : ℝ) = 4.8 ∧ (4.8 : ℝ) < 5 ∧ s / 6 < s / 4 :=
  ⟨tja_nazaj hs (by norm_num) (by norm_num), by norm_num, by norm_num, by linarith⟩

example := kviz_tesar (s := 12) (by norm_num)

/-- Preveri se 4, razlaga: A (1 L z 10 %, 1 L s 30 %) ima 20 %, B (1 L z 10 %, 3 L s 30 %) 25 %, torej B več.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-barva
besedilo: »A: $\dfrac{0{,}1 + 0{,}3}{2} = 20\,\%$. B: $\dfrac{0{,}1 + 0{,}9}{4} = 25\,\%$.« -/
theorem kviz_barva : delez (10 / 100 * 1 + 30 / 100 * 1) (1 + 1) = (0.1 + 0.3) / 2 ∧ ((0.1 + 0.3) / 2 : ℝ) = 20 / 100 ∧
    delez (10 / 100 * 1 + 30 / 100 * 3) (1 + 3) = (0.1 + 0.9) / 4 ∧ ((0.1 + 0.9) / 4 : ℝ) = 25 / 100 ∧
    (20 / 100 : ℝ) < 25 / 100 := by
  norm_num [delez]

/-- Preveri se 5, razlaga (m = minute po 7.00): prednost 15 · 1/3 = 5 km, razlika hitrosti 30, čas 5/30 h = 10 min; poti sta enaki
natanko ob 30. minuti, torej ob 7.30.
trditev: MAT-TEK-OS/delo-hitrost-in-mesanice#kviz-dohitevanje
besedilo: »Do $7.20$ delavec prevozi $15 \cdot \dfrac{1}{3} = 5\,\mathrm{km}$. Razmik se manjša za $45 - 15 = 30\,\mathrm{km/h}$, torej $\dfrac{5}{30}\,\mathrm{h} = 10\,\mathrm{min}$. Dohiti ga ob $7.30$.« -/
theorem kviz_dohitevanje : (20 / 60 : ℝ) = 1 / 3 ∧ (15 * (1 / 3) : ℝ) = 5 ∧ (45 - 15 : ℝ) = 30 ∧
    (∀ t : ℝ, razmikDohitevanje 5 45 15 t = 0 ↔ t = 5 / 30) ∧ (5 / 30 * 60 : ℝ) = 10 ∧ (20 + 10 : ℝ) = 30 ∧
    ∀ m : ℝ, 15 * (m / 60) = 45 * ((m - 20) / 60) ↔ m = 30 := by
  refine ⟨by norm_num, by norm_num, by norm_num, fun t => ?_, by norm_num, by norm_num, fun m => ?_⟩
  · unfold razmikDohitevanje
    exact ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩
  · exact ⟨fun h => by linarith, fun h => by rw [h]; norm_num⟩

end Evklid.Lekcije.MAT_TEK_OS.DeloHitrostInMesanice
