# Wiki v Obsidianu

[Obsidian](https://obsidian.md) je brezplačen program za zapiske. Mapo z datotekami Markdown odpre kot »trezor«
(vault): strani se povezujejo med seboj, vidiš graf povezav, iščeš po vsem in pišeš svoje zapiske. Datoteke ostanejo
navadne datoteke na tvojem disku. Nazaj na [Domov](Domov.md).

## Prvič (Windows)

1. Prenesi in namesti Obsidian z [obsidian.md/download](https://obsidian.md/download).
2. V Obsidianu klikni **Open folder as vault** (Odpri mapo kot trezor).
3. Izberi mapo **`docs`** v mapi Evklida na svojem računalniku (v tisti, kjer je `zagon-windows.bat`).
4. Na levi odpri `wiki` → `Domov`. Desni klik na Domov → **Bookmark** (zaznamek), da je vedno pri roki.

Trezor je mapa `docs`, ne cela mapa Evklida: v celi mapi so tudi knjižnice (`node_modules`) s tisoči datotek, ki
bi Obsidian upočasnile.

## Kako ostane svež

Mapa Evklida na računalniku se posodobi z najnovejšo različico z GitHuba, ko dvakrat klikneš `posodobi-windows.bat` (ali sama,
kadar Evklid teče na računalniku). Posodobitev zamenja samo datoteke iz repozitorija; **tvoji zapiski v
`wiki/zapiski/` ostanejo**, ker jih repozitorij ne pozna.

Tvoji zapiski so samo na tvojem računalniku. Če želiš, da jih vidi Claude, kopiraj besedilo v nit ali ga prosi, naj
zapis prenese v repozitorij.

## Kaj je nastavljeno vnaprej

Mapa `docs/.obsidian/` ima dve datoteki z nastavitvami, `app.json` in `templates.json` (drugo si Obsidian ustvari sam
in ne gre v repozitorij):

- **nove strani** gredo v `wiki/zapiski/`, priloge (slike) v `wiki/zapiski/priloge/`;
- **povezave** so v obliki Markdown (`[besedilo](pot.md)`), da delujejo tudi na GitHubu;
- **predloge** so v `wiki/predloge/`.

## Uporabno v Obsidianu

| Kaj | Kako |
|---|---|
| Iskanje po vsem | `Ctrl` + `Shift` + `F` |
| Hitro odpri stran | `Ctrl` + `O` |
| Graf povezav | levi rob, ikona grafa (Open graph view) |
| Vstavi predlogo | `Ctrl` + `P` → »Templates: Insert template« |
| Kaj kaže na to stran | desni rob, **Backlinks** |
| Zemljevid (platno) | klikni [Zemljevid](Zemljevid.canvas) |

Vtičnikov skupnosti (community plugins) wiki ne potrebuje.
