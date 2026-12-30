// Tipkovnica za skupino gumbov z eno izbiro (role="radiogroup", vzorec W3C): puščice, Home in End izberejo gumb, Tab gre
// na izbrani gumb in nato iz skupine (premični tabindex). Uporabljata jo pregledovalnik.js in atlas.js.

// Samo izbrani gumb (aria-checked) je v vrstnem redu tipke Tab; brez izbire prvi. Kliči po vsaki spremembi izbire od zunaj.
export function uskladiTab(skupina) {
  const gumbi = [...skupina.querySelectorAll('[role="radio"]')];
  const izbran = gumbi.find((b) => b.getAttribute("aria-checked") === "true") || gumbi[0];
  for (const b of gumbi) b.tabIndex = b === izbran ? 0 : -1;
}

export function tipkeIzbire(skupina) {
  uskladiTab(skupina);
  skupina.addEventListener("click", () => uskladiTab(skupina)); // gumb je izbiro že zapisal v aria-checked
  skupina.addEventListener("keydown", (e) => {
    if (e.altKey || e.ctrlKey || e.metaKey || e.shiftKey) return;
    const gumbi = [...skupina.querySelectorAll('[role="radio"]')];
    const i = gumbi.indexOf(document.activeElement);
    if (i < 0) return;
    const naprej = getComputedStyle(skupina).direction === "rtl" ? "ArrowLeft" : "ArrowRight";
    let n;
    if (e.key === "Home") n = 0;
    else if (e.key === "End") n = gumbi.length - 1;
    else if (e.key === "ArrowDown" || e.key === naprej) n = (i + 1) % gumbi.length;
    else if (["ArrowUp", "ArrowLeft", "ArrowRight"].includes(e.key)) n = (i - 1 + gumbi.length) % gumbi.length;
    else return;
    e.preventDefault(); // puščica sicer pomakne ploščo
    gumbi[n].focus();
    if (gumbi[n].getAttribute("aria-checked") !== "true") gumbi[n].click();
  });
}
