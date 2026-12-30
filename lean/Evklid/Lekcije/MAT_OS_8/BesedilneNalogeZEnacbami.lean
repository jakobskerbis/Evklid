/-
vir: content/lessons/MAT-OS-8/besedilne-naloge-z-enacbami.md
sha256: 7952b584033b2778e459fe33414cd2dc47d769c7bfce06d828525316713a99d9
Model: količine so realna števila brez enot (€, cm, leta so le v docstringih); decimalna števila so točni
ulomki v ℝ (1,20 = 6/5). Reševanje enačbe je veriga `calc` ekvivalenc (↔) z vmesnimi enačbami iz lekcije, zato je
dokazana celotna množica rešitev. Primer 4 (zaporedna naravna števila) je v ℕ; v `taksi_enacba` so
kilometri naravno število, realni x obravnava `taksi`. Pogoji besedila so zapisani kot sistem za
vse iskane količine (npr. b = 3a in a + b = 36), starost čez t let je današnja + t; obseg pravokotnika je vsota razdalj med
zaporednimi oglišči v evklidski ravnini.
Ni v Leanu: prevod zgodbe v enačbo (izbira neznanke, »kaj pomeni x«, tabela besedilo → izraz kot dogovor zapisa;
dokazano je le, da sta napačna zapisa iz Premisli in Pogostih napak drugačna izraza), postopek v šestih korakih,
navodila »preizkus v besedilu«, »odgovori s stavkom«, »zapiši enoto« in kviz 1 (navodila, ne matematične trditve; pri pogosti
napaki »odgovor je samo x« je dokazano, da je odgovor par stranic);
»rešitev mora biti smiselna« (razlaga pomena; dokazano je le, da 24,5 ni naravno število); simulacija »Od besedila do enačbe«
(dokazana je le njena enačba 4x + 4 = 40); risba s trakovi (dokazana je enačba 4x = 36 in 36 : 4 = 9);
nasvet »izberi neznanko brez ulomkov« (nasvet; dokazano je, da obe izbiri neznanke dasta isti rezultat).
-/
module

public import Mathlib

public section

namespace Evklid.Lekcije.MAT_OS_8.BesedilneNalogeZEnacbami

/-! ## Zakaj se tega učimo -/

/-- Zakaj se tega učimo (zvezki): 3x + 1,20 = 7,20 ima natanko rešitev x = 2; na pamet:
(7,20 − 1,20) : 3 = 2.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#zvezki
besedilo: »od 7,20 € odšteješ svinčnik in ostanek razdeliš na tri dele, torej zvezek stane 2 €« -/
theorem zvezki (x : ℝ) : 3 * x + 6 / 5 = 36 / 5 ↔ x = 2 := by
  constructor <;> intro h <;> linarith

/-- Zakaj se tega učimo, račun na pamet: (7,20 − 1,20) : 3 = 2.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#zvezki-na-pamet
besedilo: »od 7,20 € odšteješ svinčnik in ostanek razdeliš na tri dele, torej zvezek stane 2 €« -/
theorem zvezki_na_pamet : ((36 : ℝ) / 5 - 6 / 5) / 3 = 2 := by norm_num

/-! ## Razlaga -/

/-- Razlaga 1, Premisli in Pogoste napake (obrnjeno odštevanje): za Ano z 20 € ima Bor x − 5 = 15 €, napačni
izraz 5 − x pa da −15; izraza sta torej različna.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#obrnjeno-odstevanje
besedilo: »Če ima Ana $20$ evrov, ima Bor $15$ evrov, izraz $5 - 20$ pa da $-15$.« -/
theorem obrnjeno_odstevanje : (20 : ℝ) - 5 = 15 ∧ (5 : ℝ) - 20 = -15 ∧ (20 : ℝ) - 5 ≠ 5 - 20 := by norm_num

/-- Razlaga 1 in Pogoste napake: »za 3 več« (x + 3) in »trikrat toliko« (3x) sta različna izraza, npr. pri
x = 2 (5 ≠ 6).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#za-vec-ni-krat
besedilo: »Pazi na razliko: »za $3$ več« pomeni prištevanje ($x + 3$), »trikrat toliko« (pogovorno tudi »trikrat več«) pa množenje ($3x$).« -/
theorem za_vec_ni_krat : ∃ x : ℝ, x + 3 ≠ 3 * x := ⟨2, by norm_num⟩

/-- Razlaga 2: pogoja »skupaj 36« (a + b = 36) in »trikrat toliko« (b = 3a) sta skupaj ista kot b = 3a in enačba
a + 3a = 36; edina rešitev je a = 9, b = 27.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#ana-bor-pogoja
besedilo: »Enakost pove stavek »skupaj imata $36$«:  $$x + 3x = 36$$« -/
theorem ana_bor_pogoja (a b : ℝ) : (a + b = 36 ∧ b = 3 * a ↔ a + 3 * a = 36 ∧ b = 3 * a) ∧
    (a + b = 36 ∧ b = 3 * a ↔ a = 9 ∧ b = 27) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Razlaga 2 in 3: x + 3x = 36 ima natanko rešitev x = 9 (4x = 36).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#ana-bor
besedilo: »V našem primeru: $4x = 36$, zato $x = 9$.« -/
theorem ana_bor (x : ℝ) : x + 3 * x = 36 ↔ x = 9 := by
  calc x + 3 * x = 36 ↔ 4 * x = 36 := by constructor <;> intro h <;> linarith
    _ ↔ x = 9 := by constructor <;> intro h <;> linarith

/-- Razlaga 3, preizkus: Bor ima 3 · 9 = 27, 9 + 27 = 36 in 27 = 3 · 9.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#ana-bor-preizkus
besedilo: »Ana ima $9$ evrov, Bor $27$ evrov. Preizkus: $9 + 27 = 36$ in $27 = 3 \cdot 9$.« -/
theorem ana_bor_preizkus : (3 : ℝ) * 9 = 27 ∧ (9 : ℝ) + 27 = 36 ∧ (27 : ℝ) = 3 * 9 := by norm_num

/-- Razlaga 3, Premisli: 24,5 ni naravno število.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#ucenci
besedilo: »Število učencev mora biti naravno število, zato $24{,}5$ ni smiseln odgovor.« -/
theorem ucenci : ¬ ∃ n : ℕ, (n : ℝ) = 24.5 := by
  rintro ⟨n, h⟩
  have h2 : ((2 * n : ℕ) : ℝ) = ((49 : ℕ) : ℝ) := by push_cast; rw [h]; norm_num
  have := Nat.cast_injective h2
  omega

/-- Razlaga 4 (simulacija): če ima Bor trikrat toliko in še 4 več (b = 3a + 4), Ana pa 9, je vsota 40; pogoj »skupaj 40« da
enačbo 4a + 4 = 40.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#simulacija-clen-4
besedilo: »v enačbi člen $+\,4$ ($4x + 4 = 40$)« -/
theorem simulacija_clen_4 : (9 : ℝ) + (3 * 9 + 4) = 40 ∧
    ∀ a b : ℝ, b = 3 * a + 4 → (a + b = 40 ↔ 4 * a + 4 = 40) := by
  refine ⟨by norm_num, fun a b h => ?_⟩
  rw [h]; constructor <;> intro e <;> linarith
/-- Predpostavka trditve `simulacija_clen_4` se da izpolniti (Ana 9, Bor 31). -/
example := simulacija_clen_4.2 9 31 (by norm_num)

/-- Razlaga 4 (simulacija, »za koliko več« = 4): 4x + 4 = 40 ima natanko rešitev x = 9.
pomozno – besedilo ob simulaciji pove le enačbo 4x + 4 = 40, njene rešitve x = 9 ne navede -/
theorem simulacija (x : ℝ) : 4 * x + 4 = 40 ↔ x = 9 := by
  constructor <;> intro h <;> linarith

/-! ## Rešeni primeri -/

/-- Primer 1, nastavek: operaciji v vrstnem redu besedila (najprej · 3, nato + 7) dasta 3x + 7 = 34; v obrnjenem vrstnem redu
bi dobili 3(x + 7), kar je pri vsakem x drugače.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer1-nastavek
besedilo: »Operacije zapišemo v istem vrstnem redu kot v besedilu: $3x + 7 = 34$« -/
theorem primer1_nastavek (x : ℝ) :
    (((fun u : ℝ => u + 7) ∘ fun v : ℝ => 3 * v) x = 34 ↔ 3 * x + 7 = 34) ∧ 3 * (x + 7) ≠ 3 * x + 7 :=
  ⟨Iff.rfl, fun h => by linarith⟩

/-- Primer 1 (mišljeno število): 3x + 7 = 34 ima natanko rešitev x = 9, po korakih 3x = 27, x = 9.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer1
besedilo: »Odgovor: mislim si število $9$.« -/
theorem primer1 (x : ℝ) : 3 * x + 7 = 34 ↔ x = 9 := by
  calc 3 * x + 7 = 34 ↔ 3 * x = 27 := by constructor <;> intro h <;> linarith
    _ ↔ x = 9 := by constructor <;> intro h <;> linarith

/-- Primer 1, korak 3: če je p potrojeno število (p = 3x) in r rezultat po prištevanju 7 (r = p + 7), je »dobim 34« natanko
enačba 3x + 7 = 34.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer1-korak3
besedilo: »»Dobim $34$« je enakost: $3x + 7 = 34$.« -/
theorem primer1_korak3 (x p r : ℝ) (hp : p = 3 * x) (hr : r = p + 7) : r = 34 ↔ 3 * x + 7 = 34 := by
  rw [hr, hp]
/-- Predpostavki trditve `primer1_korak3` se dasta izpolniti (x = 9, p = 27, r = 34). -/
example := primer1_korak3 9 27 34 (by norm_num) (by norm_num)

/-- Primer 1, korak 4: 3x + 7 = 34 ⇔ (−7) 3x = 27 ⇔ (: 3) x = 9.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer1-korak4
besedilo: »Na obeh straneh odštejemo $7$: $3x = 27$. Delimo s $3$: $x = 9$.« -/
theorem primer1_korak4 (x : ℝ) : (3 * x + 7 = 34 ↔ 3 * x = 27) ∧ (3 * x = 27 ↔ x = 9) := by
  refine ⟨?_, ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Primer 1, preizkus: 9 · 3 = 27 in 27 + 7 = 34.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer1-preizkus
besedilo: »Preizkus v besedilu: $9 \cdot 3 = 27$ in $27 + 7 = 34$. Drži.« -/
theorem primer1_preizkus : (9 : ℝ) * 3 = 27 ∧ (27 : ℝ) + 7 = 34 := by norm_num

/-- Obseg pravokotnika z oglišči (0, 0), (a, 0), (a, b), (0, b): vsota razdalj med zaporednimi oglišči. -/
noncomputable def obseg (a b : ℝ) : ℝ :=
  dist (!₂[0, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, 0] + dist (!₂[a, 0] : EuclideanSpace ℝ (Fin 2)) !₂[a, b] +
    dist (!₂[a, b] : EuclideanSpace ℝ (Fin 2)) !₂[0, b] + dist (!₂[0, b] : EuclideanSpace ℝ (Fin 2)) !₂[0, 0]

/-- Primer 2, obrazec: obseg pravokotnika s stranicama a, b ≥ 0 je 2a + 2b.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#obseg-pravokotnika
besedilo: »Obseg pravokotnika: $o = 2a + 2b$« -/
theorem obseg_pravokotnika (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) : obseg a b = 2 * a + 2 * b := by
  simp only [obseg, EuclideanSpace.dist_eq, Fin.sum_univ_two, Real.dist_eq, sq_abs]
  simp [Real.sqrt_sq_eq_abs, abs_of_nonneg ha, abs_of_nonneg hb]; ring
/-- Predpostavki trditve `obseg_pravokotnika` se dasta izpolniti (17 in 10). -/
example := obseg_pravokotnika 17 10 (by norm_num) (by norm_num)

/-- Primer 2, korak 1: »dolžina a je za 7 daljša od širine x« (a − x = 7) pomeni a = x + 7.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer2-dolzina
besedilo: »dolžino potem preprosto izrazimo, $a = x + 7$.« -/
theorem primer2_dolzina (a x : ℝ) : a - x = 7 ↔ a = x + 7 := by constructor <;> intro h <;> linarith

/-- Primer 2, korak 2: pravokotnik s širino x > 0 in dolžino x + 7 ima obseg 54 natanko tedaj, ko je 2(x + 7) + 2x = 54.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer2-enacba
besedilo: »Obseg je vsota vseh štirih stranic, zato: $2(x + 7) + 2x = 54$.« -/
theorem primer2_enacba (x : ℝ) (hx : 0 < x) : obseg (x + 7) x = 54 ↔ 2 * (x + 7) + 2 * x = 54 := by
  rw [obseg_pravokotnika _ _ (by linarith) hx.le]
/-- Predpostavka trditve `primer2_enacba` se da izpolniti (širina 10). -/
example := primer2_enacba 10 (by norm_num)

/-- Primer 2, korak 3: 2(x + 7) + 2x = 2x + 14 + 2x = 4x + 14.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer2-korak3
besedilo: »Odpravimo oklepaj: $2x + 14 + 2x = 54$. Združimo podobne člene: $4x + 14 = 54$.« -/
theorem primer2_korak3 (x : ℝ) : 2 * (x + 7) + 2 * x = 2 * x + 14 + 2 * x ∧ 2 * x + 14 + 2 * x = 4 * x + 14 ∧
    (2 * x + 14 + 2 * x = 54 ↔ 4 * x + 14 = 54) := by
  refine ⟨by ring, by ring, ?_⟩; constructor <;> intro h <;> linarith

/-- Primer 2 (pravokotnik z obsegom 54 cm): 2(x + 7) + 2x = 54 ima natanko rešitev x = 10, po korakih
2x + 14 + 2x = 54, 4x + 14 = 54, 4x = 40, x = 10.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer2
besedilo: »Odštejemo $14$: $4x = 40$. Delimo s $4$: $x = 10$.« -/
theorem primer2 (x : ℝ) : 2 * (x + 7) + 2 * x = 54 ↔ x = 10 := by
  calc 2 * (x + 7) + 2 * x = 54 ↔ 2 * x + 14 + 2 * x = 54 := by
        constructor <;> intro h <;> linarith
    _ ↔ 4 * x + 14 = 54 := by constructor <;> intro h <;> linarith
    _ ↔ 4 * x = 40 := by constructor <;> intro h <;> linarith
    _ ↔ x = 10 := by constructor <;> intro h <;> linarith

/-- Primer 2, korak 5: pogoja naloge (dolžina a je za 7 daljša od širine b > 0, obseg je 54) izpolni natanko par b = 10,
a = 10 + 7 = 17.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer2-stranici
besedilo: »Širina je $10\,\text{cm}$, dolžina $10 + 7 = 17\,\text{cm}$.« -/
theorem primer2_stranici : (10 : ℝ) + 7 = 17 ∧
    ∀ a b : ℝ, 0 < b → (a = b + 7 ∧ obseg a b = 54 ↔ b = 10 ∧ a = 17) := by
  refine ⟨by norm_num, fun a b hb => ⟨?_, ?_⟩⟩
  · rintro ⟨h1, h2⟩
    rw [obseg_pravokotnika _ _ (by linarith) hb.le] at h2
    constructor <;> linarith
  · rintro ⟨rfl, rfl⟩
    exact ⟨by norm_num, by rw [obseg_pravokotnika _ _ (by norm_num) (by norm_num)]; norm_num⟩
/-- Predpostavka trditve `primer2_stranici` se da izpolniti (a = 17, b = 10). -/
example := primer2_stranici.2 17 10 (by norm_num)

/-- Primer 2, korak 5 in preizkus: dolžina 10 + 7 = 17, 17 − 10 = 7 in 2 · 17 + 2 · 10 = 54.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer2-preizkus
besedilo: »Preizkus: $17 - 10 = 7$ in $2 \cdot 17 + 2 \cdot 10 = 54$. Oba pogoja držita.« -/
theorem primer2_preizkus : (10 : ℝ) + 7 = 17 ∧ (17 : ℝ) - 10 = 7 ∧ (2 : ℝ) * 17 + 2 * 10 = 54 := by norm_num

/-- Starost čez t let osebe, ki je danes stara s let. -/
def cezLet (s t : ℝ) : ℝ := s + t

/-- Primer 3, nastavek: starost čez 12 let je današnja + 12; pogoja »danes trikrat« (o = 3s) in »čez 12 let dvakrat«
(o + 12 = 2 · (s + 12)) izpolnita natanko s = 12, o = 36.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer3-nastavek
besedilo: »Pogoj čez $12$ let: (oče $+ 12$) $= 2 \cdot$ (sin $+ 12$)« -/
theorem primer3_nastavek (o s : ℝ) : (cezLet o 12 = 2 * cezLet s 12 ↔ o + 12 = 2 * (s + 12)) ∧
    (o = 3 * s ∧ cezLet o 12 = 2 * cezLet s 12 ↔ s = 12 ∧ o = 36) := by
  unfold cezLet
  refine ⟨Iff.rfl, ?_⟩
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-- Primer 3, korak 3: z o = 3x je drugi pogoj 3x + 12 = 2(x + 12); oklepaj je nujen, saj podvojena starost 2(x + 12) ni
2x + 12 (enačba brez oklepaja bi imela rešitev x = 0).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer3-korak3
besedilo: »Drugi pogoj velja za desni stolpec: $3x + 12 = 2(x + 12)$. Oklepaj je nujen, ker podvojimo celotno sinovo starost.« -/
theorem primer3_korak3 (x : ℝ) : (cezLet (3 * x) 12 = 2 * cezLet x 12 ↔ 3 * x + 12 = 2 * (x + 12)) ∧
    2 * (x + 12) ≠ 2 * x + 12 ∧ (3 * x + 12 = 2 * x + 12 ↔ x = 0) := by
  refine ⟨Iff.rfl, fun h => by linarith, ?_⟩; constructor <;> intro h <;> linarith

/-- Primer 3, korak 4: 2(x + 12) = 2x + 24, zato je enačba 3x + 12 = 2x + 24.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer3-korak4
besedilo: »Odpravimo oklepaj: $3x + 12 = 2x + 24$.« -/
theorem primer3_korak4 (x : ℝ) : 2 * (x + 12) = 2 * x + 24 ∧
    (3 * x + 12 = 2 * (x + 12) ↔ 3 * x + 12 = 2 * x + 24) := by
  refine ⟨by ring, ?_⟩; constructor <;> intro h <;> linarith

/-- Primer 3 (oče in sin): 3x + 12 = 2(x + 12) ima natanko rešitev x = 12, po korakih 3x + 12 = 2x + 24,
x = 12.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer3
besedilo: »Odštejemo $2x$ in $12$: $x = 12$.« -/
theorem primer3 (x : ℝ) : 3 * x + 12 = 2 * (x + 12) ↔ x = 12 := by
  calc 3 * x + 12 = 2 * (x + 12) ↔ 3 * x + 12 = 2 * x + 24 := by
        constructor <;> intro h <;> linarith
    _ ↔ x = 12 := by constructor <;> intro h <;> linarith

/-- Primer 3, korak 5 in preizkus: oče je star 3 · 12 = 36; čez 12 let 36 + 12 = 48 in 12 + 12 = 24,
48 = 2 · 24.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer3-preizkus
besedilo: »Preizkus v besedilu: danes $36 = 3 \cdot 12$. Čez $12$ let bo oče star $48$, sin $24$ let, in $48 = 2 \cdot 24$. Drži.« -/
theorem primer3_preizkus :
    (3 : ℝ) * 12 = 36 ∧ (36 : ℝ) + 12 = 48 ∧ (12 : ℝ) + 12 = 24 ∧ (48 : ℝ) = 2 * 24 := by norm_num

/-- Primer 4, korak 2: tri zaporedna naravna števila a, b = a + 1, c = b + 1 imajo vsoto 72 natanko tedaj, ko je
a + (a + 1) + (a + 2) = 72 oziroma 3a + 3 = 72.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer4-enacba
besedilo: »Enačba: $x + (x + 1) + (x + 2) = 72$, po združevanju $3x + 3 = 72$.« -/
theorem primer4_enacba (x : ℕ) : (∀ b c : ℕ, b = x + 1 → c = b + 1 → (x + b + c = 72 ↔ x + (x + 1) + (x + 2) = 72)) ∧
    x + (x + 1) + (x + 2) = 3 * x + 3 ∧ (x + (x + 1) + (x + 2) = 72 ↔ 3 * x + 3 = 72) := by
  refine ⟨fun b c hb hc => ?_, by ring, ?_⟩ <;> omega
/-- Predpostavki trditve `primer4_enacba` se dasta izpolniti (23, 24, 25). -/
example := (primer4_enacba 23).1 24 25 (by norm_num) (by norm_num)

/-- Primer 4 (tri zaporedna naravna števila z vsoto 72): x + (x + 1) + (x + 2) = 72 je isto kot 3x + 3 = 72,
3x = 69 in ima v ℕ natanko rešitev x = 23.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer4
besedilo: »$3x = 69$, $x = 23$.« -/
theorem primer4 (x : ℕ) : x + (x + 1) + (x + 2) = 72 ↔ x = 23 := by
  calc x + (x + 1) + (x + 2) = 72 ↔ 3 * x + 3 = 72 := by constructor <;> intro h <;> omega
    _ ↔ 3 * x = 69 := by constructor <;> intro h <;> omega
    _ ↔ x = 23 := by constructor <;> intro h <;> omega

/-- Primer 4, Premisli, preizkus: števila so 23, 24, 25 in 23 + 24 + 25 = 72.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#primer4-preizkus
besedilo: »Števila so $23$, $24$ in $25$. Preizkus: $23 + 24 + 25 = 72$.« -/
theorem primer4_preizkus : 23 + 1 = 24 ∧ 23 + 2 = 25 ∧ 23 + 24 + 25 = 72 := by norm_num

/-! ## Pogoste napake -/

/-- Pogoste napake (manjkajoč oklepaj): 2x − 4 in 2(x − 4) se pri vsakem x razlikujeta (za 4).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#manjkajoc-oklepaj
besedilo: »Popravek: $2(x - 4)$; oklepaj ohrani vrstni red iz besedila.« -/
theorem manjkajoc_oklepaj (x : ℝ) : 2 * x - 4 ≠ 2 * (x - 4) := by
  intro h; linarith

/-- Pogoste napake (starosti): 2x + 12 in 2(x + 12) se pri vsakem x razlikujeta (za 12).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#manjkajoc-oklepaj-starost
besedilo: »Enako pri starostih: pravilno je $2(x + 12)$, ne $2x + 12$.« -/
theorem manjkajoc_oklepaj_starost (x : ℝ) : 2 * x + 12 ≠ 2 * (x + 12) := by
  intro h; linarith

/-- Pogoste napake (čas le eni osebi): napačna enačba 3x + 12 = 2x ima rešitev x = −12, ne 12.
pomozno – lekcija napačne enačbe 3x + 12 = 2x ne reši (rešitve −12 ne navede) -/
theorem cas_le_eni (x : ℝ) : 3 * x + 12 = 2 * x ↔ x = -12 := by
  constructor <;> intro h <;> linarith

/-- Pogoste napake (čas le eni osebi): enačba 3x + 12 = 2x ima natanko rešitev −12, kar ni starost (noben x ≥ 0 je
ne izpolni, tudi prava rešitev 12 ne); pravilna enačba 3x + 12 = 2(x + 12) pa ima natanko rešitev 12.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#cas-le-eni
besedilo: »Pri starostih zapišeš $3x + 12 = 2x$, kot da se sin ne postara.« -/
theorem cas_le_eni_napaka : (∀ x : ℝ, 3 * x + 12 = 2 * x ↔ x = -12) ∧ (∀ x : ℝ, 0 ≤ x → 3 * x + 12 ≠ 2 * x) ∧
    (3 : ℝ) * 12 + 12 ≠ 2 * 12 ∧ ∀ x : ℝ, 3 * x + 12 = 2 * (x + 12) ↔ x = 12 :=
  ⟨cas_le_eni, fun x hx h => by linarith, by norm_num, primer3⟩
/-- Predpostavka trditve `cas_le_eni_napaka` se da izpolniti (x = 12). -/
example := cas_le_eni_napaka.2.1 12 (by norm_num)

/-- Pogoste napake (odgovor je samo x): x = 10 je le širina; odgovor naloge je par (dolžina, širina) = (17, 10), edini par
(a, b) z a = b + 7 in 2a + 2b = 54, dolžina pa ni 10.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#samo-x
besedilo: »Ko dobiš $x = 10$, napišeš le širino, čeprav naloga sprašuje po obeh stranicah.« -/
theorem samo_x : {p : ℝ × ℝ | p.1 = p.2 + 7 ∧ 2 * p.1 + 2 * p.2 = 54} = {(17, 10)} ∧ (17 : ℝ) ≠ 10 := by
  refine ⟨Set.ext fun ⟨a, b⟩ => ?_, by norm_num⟩
  simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith

/-! ## Drugače -/

/-- Na sliki: štirje trakovi merijo 36, en trak 36 : 4 = 9; enačba 4x = 36 ima natanko rešitev x = 9.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#trakovi
besedilo: »Skupaj so štirje trakovi, ki merijo $36$. En trak je torej $36 : 4 = 9$. To je natanko enačba $4x = 36$.« -/
theorem trakovi (x : ℝ) : (36 : ℝ) / 4 = 9 ∧ (4 * x = 36 ↔ x = 9) :=
  ⟨by norm_num, by constructor <;> intro h <;> linarith⟩

/-- Na sliki (pravokotnik): štirje trakovi x in dva koščka 7 so 2(x + 7) + 2x = 4x + 14.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#trakovi-pravokotnik
besedilo: »Obseg sestavljajo štirje trakovi $x$ in dva koščka $7$« -/
theorem trakovi_pravokotnik (x : ℝ) : 2 * (x + 7) + 2 * x = 4 * x + 14 := by ring

/-- Iz vsakdanjega življenja: cena vožnje je stalni del 3 in po 1,20 za vsak kilometer, C(0) = 3 in C(x + 1) = C(x) + 1,2
z C(x) = 3 + 1,2x; cena je 15 natanko, ko je 3 + 1,2x = 15.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#taksi-enacba
besedilo: »$$3 + 1{,}2x = 15$$« -/
theorem taksi_enacba (C : ℕ → ℝ) (h0 : C 0 = 3) (h1 : ∀ n, C (n + 1) = C n + 1.2) (n : ℕ) :
    C n = 3 + 1.2 * n ∧ (C n = 15 ↔ 3 + 1.2 * (n : ℝ) = 15) ∧ (C n = 15 ↔ n = 10) := by
  have h : C n = 3 + 1.2 * n := by
    induction n with
    | zero => simp [h0]
    | succ k ih => rw [h1, ih]; push_cast; ring
  refine ⟨h, by rw [h], ?_⟩
  rw [h]
  constructor
  · intro e
    have : (n : ℝ) = (10 : ℕ) := by push_cast; linarith
    exact_mod_cast this
  · rintro rfl; norm_num
/-- Predpostavki trditve `taksi_enacba` se dasta izpolniti (C(n) = 3 + 1,2n). -/
example := taksi_enacba (fun n => 3 + 1.2 * (n : ℝ)) (by simp) (fun n => by push_cast; ring) 10

/-- Iz vsakdanjega življenja (taksi): 3 + 1,2x = 15 ima natanko rešitev x = 10, po korakih 1,2x = 12, x = 10.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#taksi
besedilo: »Odšteješ stalni del: $1{,}2x = 12$, nato deliš: $x = 10$.« -/
theorem taksi (x : ℝ) : 3 + 6 / 5 * x = 15 ↔ x = 10 := by
  calc 3 + 6 / 5 * x = 15 ↔ 6 / 5 * x = 12 := by constructor <;> intro h <;> linarith
    _ ↔ x = 10 := by constructor <;> intro h <;> linarith

/-- Korak za korakom (tabela): obseg 2(b + 7) + 2b pri širinah 8, 9, 10 je 46, 50, 54 (dolžine 15, 16, 17).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#tabela-obsegov
besedilo: »| $8$ | $15$ | $46$ | | $9$ | $16$ | $50$ | | $10$ | $17$ | $54$ |« -/
theorem tabela_obsegov :
    (8 : ℝ) + 7 = 15 ∧ (9 : ℝ) + 7 = 16 ∧ (10 : ℝ) + 7 = 17 ∧
    2 * ((8 : ℝ) + 7) + 2 * 8 = 46 ∧ 2 * ((9 : ℝ) + 7) + 2 * 9 = 50 ∧ 2 * ((10 : ℝ) + 7) + 2 * 10 = 54 := by
  norm_num

/-- Korak za korakom: ko se širina poveča za 1, se obseg poveča za 4 (koeficient v 4x + 14).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#obseg-raste-za-4
besedilo: »Opazi še: ko se širina poveča za $1$, se obseg poveča za $4$.« -/
theorem obseg_raste_za_4 (b : ℝ) : 2 * ((b + 1) + 7) + 2 * (b + 1) = (2 * (b + 7) + 2 * b) + 4 := by ring

/-- Bolj natančno: če je y očetova starost in je oče trikrat starejši od sina s, je s = y/3 in pogoj čez 12 let je
y + 12 = 2(y/3 + 12).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#oce-y-enacba
besedilo: »$$y + 12 = 2\left(\frac{y}{3} + 12\right)$$« -/
theorem oce_y_enacba (y s : ℝ) (h : y = 3 * s) : s = y / 3 ∧
    (cezLet y 12 = 2 * cezLet s 12 ↔ y + 12 = 2 * (y / 3 + 12)) := by
  have hs : s = y / 3 := by linarith
  exact ⟨hs, by rw [← hs]; rfl⟩
/-- Predpostavka trditve `oce_y_enacba` se da izpolniti (36 in 12). -/
example := oce_y_enacba 36 12 (by norm_num)

/-- Bolj natančno (neznanka y = očetova starost): y + 12 = 2(y/3 + 12) ima natanko rešitev y = 36, po korakih
y + 12 = 2y/3 + 24, y/3 = 12, y = 36 (isti rezultat kot v primeru 3).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#oce-y
besedilo: »Odpraviš oklepaj: $y + 12 = \dfrac{2y}{3} + 24$, zato $\dfrac{y}{3} = 12$ in $y = 36$.« -/
theorem oce_y (y : ℝ) : y + 12 = 2 * (y / 3 + 12) ↔ y = 36 := by
  calc y + 12 = 2 * (y / 3 + 12) ↔ y + 12 = 2 * y / 3 + 24 := by
        constructor <;> intro h <;> linarith
    _ ↔ y / 3 = 12 := by constructor <;> intro h <;> linarith
    _ ↔ y = 36 := by constructor <;> intro h <;> linarith

/-- Bolj natančno: s samim pogojem »oče je trikrat starejši« (o = 3s) ima naloga neskončno mnogo rešitev
(s, o).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#manjka-pogoj
besedilo: »Če pogoj manjka (na primer samo »oče je trikrat starejši«), ima naloga neskončno mnogo rešitev.« -/
theorem manjka_pogoj : Set.Infinite {p : ℝ × ℝ | p.2 = 3 * p.1} := by
  refine Set.infinite_of_injective_forall_mem (f := fun s : ℝ => (s, 3 * s)) ?_ ?_
  · intro a b h
    exact (Prod.ext_iff.mp h).1
  · intro s
    simp

/-! ## Preveri se -/

/-- Preveri se, vprašanje 2: »x zmanjšamo za 4 in rezultat podvojimo« je 2(x − 4) = 2x − 8, kar ni enako
2x − 4 (glej `manjkajoc_oklepaj`) in pri x = 0 ni enako 4 − 2x.
pomozno – razlaga (>) in povratni informaciji ne navedejo 2(x − 4) = 2x − 8 in ne primerjave s 4 − 2x pri x = 0 -/
theorem kviz2 (x : ℝ) : 2 * (x - 4) = 2 * x - 8 ∧ 2 * ((0 : ℝ) - 4) ≠ 4 - 2 * 0 :=
  ⟨by ring, by norm_num⟩

/-- Preveri se, vprašanje 3: 4x + 5 = 3(x + 5) ima natanko rešitev x = 10; preizkus 4 · 10 = 40,
40 + 5 = 45 = 3 · 15.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz3
besedilo: »Rešitev je $x = 10$« -/
theorem kviz3 (x : ℝ) : 4 * x + 5 = 3 * (x + 5) ↔ x = 10 := by
  constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 3, preizkus: oče 4 · 10 = 40, čez 5 let 45 = 3 · 15.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz3-preizkus
besedilo: »sin $10$ let, oče $40$ let, čez $5$ let $45 = 3 \cdot 15$.« -/
theorem kviz3_preizkus : (4 : ℝ) * 10 = 40 ∧ (40 : ℝ) + 5 = 45 ∧ (45 : ℝ) = 3 * (10 + 5) := by norm_num

/-- Preveri se, vprašanje 3, napačni enačbi: 4x + 5 = 3x + 5 da x = 0, 4x = 3(x + 5) da x = 15 (ne 10).
pomozno – povratni informaciji ne povesta, da napačni enačbi dasta x = 0 in x = 15 -/
theorem kviz3_napacni (x : ℝ) : (4 * x + 5 = 3 * x + 5 ↔ x = 0) ∧ (4 * x = 3 * (x + 5) ↔ x = 15) :=
  ⟨by constructor <;> intro h <;> linarith, by constructor <;> intro h <;> linarith⟩

/-- Preveri se, vprašanje 4: (x + 8)/2 = 11 ima natanko rešitev x = 14 (x + 8 = 22).
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz4
besedilo: »$\dfrac{x + 8}{2} = 11$, zato $x + 8 = 22$ in $x = 14$.« -/
theorem kviz4 (x : ℝ) : (x + 8) / 2 = 11 ↔ x = 14 := by
  calc (x + 8) / 2 = 11 ↔ x + 8 = 22 := by constructor <;> intro h <;> linarith
    _ ↔ x = 14 := by constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 4, napačna odgovora: x/2 + 8 = 11 da x = 6; 22 + 8 = 30, pravilno 22 − 8 = 14;
preizkus 14 + 8 = 22, 22 : 2 = 11.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz4-napacni
besedilo: »Pri obratnem računanju si $8$ prištel namesto odštel: $22 + 8$. Pravilno je $22 - 8$.« -/
theorem kviz4_napacni (x : ℝ) :
    (x / 2 + 8 = 11 ↔ x = 6) ∧ (22 : ℝ) + 8 = 30 ∧ (22 : ℝ) - 8 = 14 ∧ (14 : ℝ) + 8 = 22 ∧ (22 : ℝ) / 2 = 11 :=
  ⟨by constructor <;> intro h <;> linarith, by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- Preveri se, vprašanje 4, napačni odgovor 6: x/2 + 8 = 11 da x = 6, a (6 + 8)/2 = 7 ni 11; razpoloviti je treba vsoto:
(x + 8)/2 = 11 da x = 14.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz4-razpolovljen
besedilo: »Zapisal si $\dfrac{x}{2} + 8 = 11$, torej si najprej razpolovil. Razpolovimo vsoto: $\dfrac{x + 8}{2} = 11$.« -/
theorem kviz4_razpolovljen : (∀ x : ℝ, x / 2 + 8 = 11 ↔ x = 6) ∧ ((6 : ℝ) + 8) / 2 ≠ 11 ∧
    ∀ x : ℝ, (x + 8) / 2 = 11 ↔ x = 14 := by
  refine ⟨fun x => ?_, by norm_num, fun x => ?_⟩ <;> constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 5: 2 · 2x + 2x = 36 ima natanko rešitev x = 6 (6x = 36); dolžina 2 · 6 = 12.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz5
besedilo: »Širina $x$, dolžina $2x$: $2 \cdot 2x + 2x = 36$, $6x = 36$, $x = 6$.« -/
theorem kviz5 (x : ℝ) : 2 * (2 * x) + 2 * x = 36 ↔ x = 6 := by
  calc 2 * (2 * x) + 2 * x = 36 ↔ 6 * x = 36 := by constructor <;> intro h <;> linarith
    _ ↔ x = 6 := by constructor <;> intro h <;> linarith

/-- Preveri se, vprašanje 5, napačni odgovor 12: le dve stranici (x + 2x = 36) data x = 12, a pravokotnik 24 × 12 ima obseg
72; obseg vseh štirih stranic 2x, x, 2x, x je 36 natanko pri širini 6, dolžina je tedaj 2 · 6 = 12.
trditev: MAT-OS-8/besedilne-naloge-z-enacbami#kviz5-dve-stranici
besedilo: »V enačbo si zapisal le dve stranici ($x + 2x = 36$) ali pa navedel dolžino. Obseg je vsota vseh štirih stranic.« -/
theorem kviz5_dve_stranici : (∀ x : ℝ, x + 2 * x = 36 ↔ x = 12) ∧ obseg (2 * 12) 12 = 72 ∧
    (∀ x : ℝ, 0 < x → (obseg (2 * x) x = 36 ↔ x = 6)) ∧ (2 : ℝ) * 6 = 12 := by
  refine ⟨fun x => ?_, ?_, fun x hx => ?_, by norm_num⟩
  · constructor <;> intro h <;> linarith
  · rw [obseg_pravokotnika _ _ (by norm_num) (by norm_num)]; norm_num
  · rw [obseg_pravokotnika _ _ (by linarith) hx.le]; constructor <;> intro h <;> linarith
/-- Predpostavka trditve `kviz5_dve_stranici` se da izpolniti (x = 6). -/
example := kviz5_dve_stranici.2.2.1 6 (by norm_num)

/-- Preveri se, vprašanje 5, napačna odgovora: 36 : 4 = 9 (kot kvadrat); x + 2x = 36 da x = 12.
pomozno – povratni informaciji ne navedeta vrednosti 36 : 4 = 9 in x = 12 iz napačnih enačb -/
theorem kviz5_napacni (x : ℝ) : (36 : ℝ) / 4 = 9 ∧ (x + 2 * x = 36 ↔ x = 12) ∧ (2 : ℝ) * 6 = 12 :=
  ⟨by norm_num, by constructor <;> intro h <;> linarith, by norm_num⟩

end Evklid.Lekcije.MAT_OS_8.BesedilneNalogeZEnacbami
