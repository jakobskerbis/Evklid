# Matematično jedro: popravki za profil A (Lean)

Izhodišče: `origin/main` `92071f666` (8. 12. 2026), `lean/Evklid/Jedro/MaturaVR.lean` in `lean/jedro-matura-vr.json`.
Vir: neodvisni pregled zvestobe 111 družin P1 (koordinator B, 8. 12. 2026), register AUDIT-172 in AUDIT-173.
Delitev (j, 8. 12.): **A** = Lean podpisi, dokazi, `lean.yml`, gradnja; **B** = pregled zvestobe, adapter, povezava z aplikacijo.

Pravila:
- En PR na skupino (A1, A2 …), majhen; v opisu ID družin in AUDIT.
- Ne spreminjaj kalkulatorskih datotek, `prompts/**` ali `server/**`. Jedro ostane neaktivno (`odobreno_za_runtime: false`).
- Po vsaki spremembi podpisa uskladi `formalni_tip` v `lean/jedro-matura-vr.json` (pregled B primerja oba znak za znakom).
- Ne briši javnih imen izrekov (možni odvisniki); zastarelo ime ohrani kot `@[deprecated]` ali alias.
- Brez `sorry`, `axiom`, `native_decide`. Zelen Lean CI. Pregled po `docs/pregled.md` (B pregleda zvestobo).
- ChatGPT je neobvezni recenzent (j 8. 12.); združitve ne čakajo nanj.

## A1 – Nujno (P2, napačna trditev v šolskem smislu)

| # | Družina | Mesto | Kaj | Popravek | Sprejem |
|---|---|---|---|---|---|
| 1 | POW-003 (AUDIT-172) | `MaturaVR.lean:1640` `dopolnitev_pow_003_celo_potenca` | (a^m)^n = a^(m·n) za m, n ∈ ℤ brez a ≠ 0; velja le zaradi 0⁻¹ = 0 v Leanu, potrdi npr. (0^(−1))^(−1) = 0^1 | dodaj `(ha : a ≠ 0)` kot pri `pow_001_zpow`, `pow_002` | izrek ima `ha`; JSON usklajen; CI zelen |

## A2 – Prestroge hipoteze v analizi (pravilne rešitve ostanejo nepotrjene)

| # | Družina | Mesto | Kaj | Popravek | Sprejem |
|---|---|---|---|---|---|
| 2 | DER-017 | `:1316` | odvedljivost na vsej ℝ; ne pokrije ln x na (0, ∞), 1/x, √x | `hd : ∀ x ∈ interior S, HasDerivAt f (g x) x`, `hc : ContinuousOn f S`, S konveksen | nov ali razširjen izrek potrdi naraščanje `Real.log` na `Set.Ioi 0` (primer v datoteki) |
| 3 | DER-021 | `:1332` | f in f′ odvedljiva na vsej ℝ; ne pokrije x + 1/x pri x = 1 | odvedljivost v okolici točke (`∀ᶠ x in 𝓝 a`) | primer: x + 1/x ima lokalni minimum v 1 |
| 4 | INT-013 | `:868` | Newton–Leibniz zahteva `HasDerivAt F` tudi v krajiščih | `ContinuousOn F (Icc a b)` + `HasDerivAt` na `Ioo a b` (Mathlib `integral_eq_sub_of_hasDerivAt_of_le`) | podpis kot šolski pogoj |
| 5 | DER-024 | `:1338` | isti vzorec (globalna odvedljivost / brez postopka primerjave) | uskladi z 2 | — |

## A3 – Limite na totalnih funkcijah

| # | Družina | Mesto | Kaj | Popravek | Sprejem |
|---|---|---|---|---|---|
| 6 | FUN-063 | `:1206` | √x ima v Leanu v 0 dvostransko limito (√x = 0 za x < 0) | limite po `𝓝[D \ {a}] a` z eksplicitno domeno D | primer: desna limita √x v 0 da 0, dvostranska ni izrek |
| 7 | FUN-061 | `:1203` | isto | isto | — |

## A4 – Manjkajoča šolska pravila (»ne ustreza«: zdaj le primer)

| # | Družina | Mesto | Šolsko pravilo | Predlagani podpis |
|---|---|---|---|---|
| 8 | PRO-010 | `:1511` | P(a ≤ X ≤ b) = Φ((b−μ)/σ) − Φ((a−μ)/σ) | `(hσ : 0 < σ) : ∫ x in a..b, Statistika.f μ σ x = Φ ((b-μ)/σ) - Φ ((a-μ)/σ)` (Φ = ∫₀^z kot v slovenski tabeli) |
| 9 | FUN-066 | `:1489` | poševna asimptota: k = lim f/x, n = lim (f − kx) | `Tendsto (fun x => f x - (k*x+n)) atTop (𝓝 0) ↔ (Tendsto (fun x => f x/x) atTop (𝓝 k) ∧ Tendsto (fun x => f x - k*x) atTop (𝓝 n))`, enako `atBot` |
| 10 | DER-013 | `:1301` | implicitni odvod y′ = −F_x/F_y, F_y ≠ 0 | `HasFDerivAt F F' (x, y x)`, `∀ᶠ t, F (t, y t) = 0`, `F' (0,1) ≠ 0` ⇒ `y' = -F' (1,0) / F' (0,1)` |
| 11 | STA-004 | `:1584`, `:1872` | mediana: srednji člen (lih n) / povprečje srednjih (sod n) | definiraj `mediana` na urejenem vzorcu, dokaži obe veji in `#{xᵢ ≤ med} ≥ n/2`, `#{xᵢ ≥ med} ≥ n/2` |
| 12 | STA-009 | `:1600`, `:1909`, `:2689` | IQR = Q₃ − Q₁ | izberi konvencijo kataloga (mediana spodnje/zgornje polovice), definiraj kvartile, nato IQR |
| 13 | INT-017 | `:1508`, `:1829` | V = π∫(R² − r²) dx | v šoli je to definicija: dokaži vsaj, da se za valj, stožec in kroglo ujema z geometrijsko prostornino |

## A5 – Čiščenje in razširitve (nizko)

| # | Družina | Kaj |
|---|---|---|
| 14 | POW-001 | isti celoštevilski izrek dvakrat (`:442` in `:1637`): obdrži eno ime, drugo kot alias |
| 15 | FUN-022 | dodaj nestroge različice (≤) za eksponentne neenačbe ([VR]) |
| 16 | FUN-038 | navpične asimptote in luknje racionalne funkcije |
| 17 | FUN-043 | periodičnost za k·T (k ∈ ℤ), ne le en korak |
| 18 | FUN-059 | levi inverzi in monotonost krožnih funkcij |
| 19 | INT-011 | parcialni ulomki: večkratni in nerazcepni kvadratni faktorji |
| 20 | INT-001…010 | primitivne funkcije na intervalu (zdaj točkovno) |
| 21 | JSON | ocene »delno« za FUN-013, FUN-020, FUN-037, FUN-050 so zastarele (dopolnitve jih pokrijejo): posodobi `predpregled` |

## Ni za A (naredi B v adapterju)

- `rpow` pri negativni osnovi ni šolski koren ((−8)^(1/3) = 1 v Mathlibu; S1, POW-010): adapter nikoli ne prevede šolskega ⁿ√a ali a^(m/n) z a < 0 v `rpow`/`koren`.
- 0^0 = 1 v ℕ-potencah (POW-001/004, SEQ-003/004) in x/0 = 0 pri n = 0 (STA-007/010): adapter pred uporabo izreka preveri šolsko domeno vsakega podizraza.
- Stopinje proti radianom, »+C na vsaki komponenti«.

## Naslednji pregled

Po A1–A3 B pregleda še družine P2 in P3 (184), nato odločitev j o senčnem načinu.
