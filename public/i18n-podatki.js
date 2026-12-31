// Naslov podatkov, ki jih modul prebere ob sebi (slike lekcij .html, podatki 3D .json): angleški modul (?l=en) dobi angleško
// različico, ki jo pripravi strežnik (server/prevodi/moduli.js podatkiZaBrskalnik); brez nje dobi navadno datoteko.
export const angleski = (modul) => /[?&]l=en\b/.test(modul);
export const naslovPodatkov = (pot, modul) => new URL(angleski(modul) ? `${pot}?l=en` : pot, modul).href;
