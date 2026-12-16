# Register 150 meril kakovosti

Nit »Dvigni celoten Evklid na 9,5« (j, 10. 12. 2026). Načrt: https://claude.ai/artifact/2PzXhngBPbhbsctf2VuWve

- `register-150.csv`: 30 področij po 5 meril. Vsako merilo ima metodo, smer (»večje je boljše« ali »manjše je boljše«), izhodišče 10. 12. 2026, cilj, prioriteto (P0–P3), lastnika (nit) in povezano izboljšavo (I-xx) ali PR.
- `node scripts/meritve/merila-150.mjs` izmeri merila, ki jih koda zmore brez omrežja, AI in brskalnika, in pove premik glede na izhodišče (`--json` za stroje). Izhodišče teh meril je izmerjeno z istim skriptom na `main` `e247f407`.
- Merila iz registra revizije (`docs/revizija/register.md` na veji `review/chatgpt-audit`) se izmerijo le, ko je veja dosegljiva: `git fetch origin review/chatgpt-audit`.
- Ko nit spremeni stanje merila (PR, meritev), popravi stolpca »Status« in »Povezano«. Izhodišča ne spreminjaj.
- Samodejna meritev ni strokovni pregled: merila, ki zahtevajo učitelja, pilot ali zunanji varnostni pregled, ostanejo »NI IZMERJENO«, dokler jih ne izmeri človek.
