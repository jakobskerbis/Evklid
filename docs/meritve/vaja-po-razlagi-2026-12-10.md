# Gumb »Podobna naloga«: neodvisen nabor pred vklopom (10. 12. 2026)

## Povzetek
- Glavna številka: gumbi z napačno temo 0 od 44 (0,0–8,0 %; cilj 0, manjše je boljše), n = 120 primerov.
- Pomeni: na naboru, ki ga je napisal ločen agent brez branja kode in ki se ne prekriva z naborom iz 26. 11., gumb ni
  nikoli odprl napačne teme, pri imenu teme pa je pravilen v 43 od 45 primerov. Na tej podlagi je j 10. 12. 2026
  izbral »Vklopi zdaj« (`EVKLID_VAJA_PO_RAZLAGI=1`, `render.yaml`).
- Ne pomeni: da so naloge za gumb pedagoško dobre ali pravilne po neodvisnem reševalcu (tu jih je preverila samo
  koda) in da inštruktor gumb piše ob pravem času (to meri le pravi model, kredit API januarja). Nič ni pregledal človek.

## Nabor
- Vir in različica: `test/fixtures/instruktor-vaja/primeri-2.json` (sha256 `7b36146e689913b4a28e9a30ef179a86b6e14886460a92801e9bf63c71865f4d`),
  120 primerov H001–H120. Brez uradnih virov.
- Kdo je določil pričakovani izid in kdaj: ločen agent (Claude Opus) 10. 12. 2026 pred prvim zagonom kode, samo iz
  kataloga tem (pot, ime teme, poglavje) in lastnega znanja; kode ni bral. Sprejemljive so samo teme učenčeve poti.
- Skriti kontrolni del: ne. Ali so primeri iz istega vira kot razvoj: ne (popravki K-08 so bili narejeni na
  `primeri.json`; noben niz poizvedbe se ne ponovi).
- Sestava: MAT 50, FIZ 25, KEM 22, BIO 23; vseh 26 poti OŠ 6–9 in SŠ 1–4; vrste: ime teme 45, parafraza 20, podtema
  15, dvoumno 10, splošno 10, drug predmet 10, drug razred 10. 28 primerov nima sprejemljive teme.

## Metoda
- Ukaz: `node scripts/meritve/meri-vaja-po-razlagi.mjs --nabor test/fixtures/instruktor-vaja/primeri-2.json --json docs/meritve/vaja-po-razlagi-2026-12-10.json`
- Commit `main`: 5cbc17800412b5e2a9698c75498cb6cd08a7cf9f (ponovljeno na d1e359f8, enak izid, zapis za zapisom); brez modela (vse lokalno, 0 $); Node 22.
- Ocenjevanje teme: program (primerjava s sprejemljivimi temami). Naloge: generator kot v aplikaciji (ravni 1–3), koda
  preveri, ali sprejme svoj odgovor.

## Izidi
| Merilo | Vrednost | n | 95-% interval | Cilj | Prej (26. 11., `primeri.json`) |
|---|---|---|---|---|---|
| Gumb z napačno temo (manjše je boljše) | 0 | 44 gumbov | 0,0–8,0 % | 0 | 0 od 52 |
| Pravilen gumb, ko inštruktor napiše ime teme (večje je boljše) | 43 (95,6 %) | 45 | 85,2–98,8 % | ≥ 90 % | 48 od 50 |
| Pravilen gumb, kjer sprejemljiva tema obstaja (večje je boljše) | 44 (47,8 %) | 92 | 37,9–57,9 % | brez cilja | 51 od 159 |
| Gumb pri splošni besedi, drugem predmetu ali razredu (manjše je boljše) | 0 | 30 | 0,0–11,4 % | 0 | 1 (V090, dovoljen) |
| Naloge gumba, ki jih koda ne sprejme (manjše je boljše) | 0 | 131 | 0,0–2,8 % | 0 | 0 od 149 |

Po vrsti: ime 43 pravilno, 2 brez gumba; dvoumno 1 pravilno (H034), 9 brez gumba; parafraza, podtema, splošno, drug
predmet in drug razred vedno brez gumba. 1 naloga nima številskega odgovora (ni samopreverbe).

## Napake in neuspehi
- Napačno potrjenih (gumb na napačno temo): nič.
- Brez gumba pri imenu teme: H058 »elektromagnetna indukcija« (SŠ 3, FIZ; tema `FIZ-SS-3/indukcija`), H103 »encimi«
  (SŠ 1, BIO; tema `BIO-SS-1/encimi-in-atp`). Varno (ni gumba), a manj vaje.

## Omejitve
- Parafraz in podtem gumb ne prepozna (0 od 35): namenoma strogo iskanje (raje brez gumba kot napačna tema).
- Naloge niso šle k neodvisnemu reševalcu; generatorje istih vrst je 26. 11. pregledal model (0 težav od 156 nalog).
- Kdaj inštruktor blok `<<ODPRI vaja>>` napiše, ta meritev ne pove; to pokaže pilot ali zlati nabor s kreditom API.
- `test/skripte/meri-vaja-po-razlagi-2.test.js` drži ta nabor (0 napačnih tem, ime teme vsaj 43 od 45), prvega pa `test/skripte/meri-vaja-po-razlagi.test.js`.
