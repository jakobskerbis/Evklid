/-
vir: content/lessons/KEM-OS-8/varno-delo-v-laboratoriju.md
sha256: 51f58a4ad37fff1ac6fc7314cd8459ce302b6fd8772fc42dc2723eead96015c1
Model: prostornine (mL) in cene (evri) so realna števila, učenci, pari rokavic in škatle naravna. Pravilo »največ tretjina« pomeni
`v ≤ V / 3`. Razredčenje 1 : n po delih: en del je `V / (1 + n)`, kisline je 1 del, vode `n` delov, prostornini se seštejeta.
Ni v Leanu: pravila varnega dela in zakaj veljajo, znaki za nevarnost, vrstni red mešanja, brizganje, prva pomoč, zaščitna oprema,
seštevanje prostornin pri mešanju (privzeto), zgodbe in simulacija.
-/
module

public import Mathlib

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false

@[expose] public section

namespace Evklid.Lekcije.KEM_OS_8.VarnoDeloVLaboratoriju

/-- Največja prostornina: tretjina epruvete je dovoljena in je največja med dovoljenimi (trikratnik ne preseže epruvete).
trditev: KEM-OS-8/varno-delo-v-laboratoriju#tretjina
besedilo: »$V_\text{največ} = \dfrac{V_\text{epruvete}}{3}$« -/
theorem tretjina (V : ℝ) : IsGreatest {v : ℝ | 3 * v ≤ V} (V / 3) := by
  constructor
  · simp only [Set.mem_ofPred_eq]; linarith
  · intro v hv; simp only [Set.mem_ofPred_eq] at hv; linarith

/-- Epruveta 24 mL: največ 8 mL.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer1-najvec
besedilo: »Največja dovoljena prostornina: $V_\text{največ} = \dfrac{24\,\mathrm{mL}}{3} = 8\,\mathrm{mL}$« -/
theorem primer1_najvec : (24 / 3 : ℝ) = 8 ∧ IsGreatest {v : ℝ | 3 * v ≤ 24} 8 := by
  refine ⟨by norm_num, ?_⟩
  have h := tretjina 24
  norm_num at h ⊢
  exact h

/-- 10 mL je več kot 8 mL, pravilo ni izpolnjeno.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer1-prevec
besedilo: »V epruveti je $10\,\mathrm{mL}$, kar je več kot $8\,\mathrm{mL}$« -/
theorem primer1_prevec : (8 : ℝ) < 10 ∧ ¬ (3 * 10 ≤ (24 : ℝ)) := by norm_num

/-- Odliti je treba 2 mL.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer1-odliti
besedilo: »Odliti morata $10\,\mathrm{mL} - 8\,\mathrm{mL} = 2\,\mathrm{mL}$.« -/
theorem primer1_odliti : (10 - 8 : ℝ) = 2 := by norm_num

/-- Po odlitju `x` mL je pravilo izpolnjeno natanko tedaj, ko je x vsaj 2.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer1-odgovor
besedilo: »Vsaj $2\,\mathrm{mL}$ morata odliti« -/
theorem primer1_odgovor (x : ℝ) : 3 * (10 - x) ≤ 24 ↔ 2 ≤ x := by constructor <;> intro h <;> linarith

/-- Skupna cena `n` enakih kosov je n · c; parov rokavic pri `u` učencih in `v` vajah (vsak par enkrat) je u · v.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#cena
besedilo: »cena = število kosov $\cdot$ cena enega kosa; parov rokavic = učenci $\cdot$ vaje« -/
theorem cena (n u v : ℕ) (c : ℝ) :
    (∑ _i : Fin n, c) = n * c ∧ Fintype.card (Fin u × Fin v) = u * v := by
  simp

/-- Primer 2: manjka 6 očal, cena 22,80.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer2-ocala
besedilo: »Manjka $26 - 20 = 6$ očal. Ta stanejo $6 \cdot 3{,}80\,€ = 22{,}80\,€$« -/
theorem primer2_ocala : 26 - 20 = 6 ∧ (6 * 3.80 : ℝ) = 22.80 := ⟨rfl, by norm_num⟩

/-- Primer 2: 26 učencev, 3 vaje, vsakič nov par.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer2-rokavice
besedilo: »Rokavice so za enkratno uporabo, zato potrebujejo $26 \cdot 3 = 78$ parov.« -/
theorem primer2_rokavice : 26 * 3 = 78 ∧ Fintype.card (Fin 26 × Fin 3) = 78 := ⟨rfl, by simp⟩

/-- Primer 2: število škatel po 50 parov zadošča za 78 parov natanko od dveh naprej; dve imata 100 parov in staneta 13,80.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer2-skatle
besedilo: »Ena škatla ima $50$ parov, kar je premalo; dve škatli imata $100$ parov. Staneta $2 \cdot 6{,}90\,€ = 13{,}80\,€$.« -/
theorem primer2_skatle (s : ℕ) : (78 ≤ s * 50 ↔ 2 ≤ s) ∧ 2 * 50 = 100 ∧ (2 * 6.90 : ℝ) = 13.80 :=
  ⟨by omega, rfl, by norm_num⟩

/-- Primer 2: skupaj 36,60.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer2-skupaj
besedilo: »Skupaj: $22{,}80\,€ + 13{,}80\,€ = 36{,}60\,€$.« -/
theorem primer2_skupaj : (22.80 + 13.80 : ℝ) = 36.60 := by norm_num

/-- Primer 2, odgovor: 6 očal in 2 škatli sta najmanjša zadostna nakupa; vsak zadosten nakup stane vsaj 36,60, ta pa natanko toliko.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer2-odgovor
besedilo: »kupiti morajo $6$ očal in $2$ škatli rokavic, kar stane $36{,}60\,€$« -/
theorem primer2_odgovor (o s : ℕ) (ho : 26 ≤ 20 + o) (hs : 26 * 3 ≤ s * 50) :
    6 ≤ o ∧ 2 ≤ s ∧ (36.60 : ℝ) ≤ o * 3.80 + s * 6.90 ∧ (6 * 3.80 + 2 * 6.90 : ℝ) = 36.60 := by
  have h1 : 6 ≤ o := by omega
  have h2 : 2 ≤ s := by omega
  have h3 : (6 : ℝ) ≤ o := by exact_mod_cast h1
  have h4 : (2 : ℝ) ≤ s := by exact_mod_cast h2
  refine ⟨h1, h2, by linarith, by norm_num⟩

example := primer2_odgovor 6 2 (by norm_num) (by norm_num)

/-- Vsi deli so enaki `d` in skupaj dajo `V`: en del je V, deljeno s številom vseh delov.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#en-del
besedilo: »en del $= \dfrac{V}{\text{število vseh delov}}$« -/
theorem en_del (n : ℕ) (V d : ℝ) (hn : 0 < n) (h : (∑ _i : Fin n, d) = V) : d = V / n := by
  have : (n : ℝ) ≠ 0 := by positivity
  rw [← h]; simp; field_simp

example := en_del 5 250 50 (by norm_num) (by simp; norm_num)

/-- Primer 3: 1 del kisline in 4 deli vode je 5 delov.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer3-deli
besedilo: »Vseh delov je $1 + 4 = 5$.« -/
theorem primer3_deli : 1 + 4 = 5 := rfl

/-- Primer 3: en del je 50 mL.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer3-del
besedilo: »En del je $\dfrac{250\,\mathrm{mL}}{5} = 50\,\mathrm{mL}$.« -/
theorem primer3_del : (250 / 5 : ℝ) = 50 := by norm_num

/-- Primer 3: kisline 50 mL, vode štirikrat toliko, skupaj 250 mL; to je edina možnost.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#primer3-prostornini
besedilo: »Kisline je $1$ del, torej $50\,\mathrm{mL}$, vode pa $4$ deli, torej $4 \cdot 50\,\mathrm{mL} = 200\,\mathrm{mL}$« -/
theorem primer3_prostornini (k v : ℝ) : (k + v = 250 ∧ v = 4 * k) ↔ (k = 50 ∧ v = 4 * 50 ∧ v = 200) := by
  constructor
  · rintro ⟨h1, h2⟩; refine ⟨?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨h1, -, h3⟩; constructor <;> linarith

/-- 9 mL je polovica epruvete 18 mL in več kot tretjina.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#kviz-polovica
besedilo: »To je polovica. Pravilo dovoli največ tretjino« -/
theorem kviz_polovica : (9 : ℝ) = 18 / 2 ∧ (18 / 3 : ℝ) < 9 := by norm_num

/-- Največ 6 mL.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#kviz-tretjina
besedilo: »Največ tretjina: $\dfrac{18\,\mathrm{mL}}{3} = 6\,\mathrm{mL}$.« -/
theorem kviz_tretjina : (18 / 3 : ℝ) = 6 ∧ IsGreatest {v : ℝ | 3 * v ≤ 18} 6 := by
  refine ⟨by norm_num, ?_⟩
  have h := tretjina 18
  norm_num at h ⊢
  exact h

/-- Pri 200 mL in razmerju 1 : 9 je 180 mL prostornina vode, kisline pa je 20 mL.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#kviz-voda
besedilo: »To je prostornina vode ($9$ delov), ne kisline.« -/
theorem kviz_voda (k v : ℝ) (h : k + v = 200) (h9 : v = 9 * k) : v = 180 ∧ k = 20 ∧ k ≠ 180 := by
  have : k = 20 := by linarith
  refine ⟨by linarith, this, by rw [this]; norm_num⟩

example := kviz_voda 20 180 (by norm_num) (by norm_num)

/-- Deljenje z 9 da približno 22 (napačno); vseh delov je 10.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#kviz-devet
besedilo: »Tako dobiš, če deliš z $9$. Vseh delov je $1 + 9 = 10$.« -/
theorem kviz_devet : |(200 / 9 : ℝ) - 22| < 0.5 ∧ 1 + 9 = 10 := ⟨by norm_num [abs_lt], rfl⟩

/-- Kisline 20 mL, vode 180 mL.
trditev: KEM-OS-8/varno-delo-v-laboratoriju#kviz-kislina
besedilo: »Vseh delov je $10$, en del je $\dfrac{200\,\mathrm{mL}}{10} = 20\,\mathrm{mL}$. Kisline je $1$ del, torej $20\,\mathrm{mL}$, vode $180\,\mathrm{mL}$.« -/
theorem kviz_kislina (k v : ℝ) (h : k + v = 200) (h9 : v = 9 * k) :
    1 + 9 = 10 ∧ (200 / 10 : ℝ) = 20 ∧ k = 20 ∧ v = 180 := by
  refine ⟨rfl, by norm_num, by linarith, by linarith⟩

example := kviz_kislina 20 180 (by norm_num) (by norm_num)

end Evklid.Lekcije.KEM_OS_8.VarnoDeloVLaboratoriju
