// Barve, robovi in pisava privzetega spletnega sloga »Čist« (public/style.css :root in :root.dark,
// docs/oblikovanje.md »Slogi«), za vse zaslone aplikacije. Spremeniš splet? Spremeni tudi tukaj.
// Zasloni barv ne pišejo neposredno, vedno vzamejo barvo iz useTheme().
import { useColorScheme, type TextStyle } from "react-native";

const light = {
  bg: "#FBF9F2",
  surface: "#FFFDF7",
  surface2: "#F0EEE5",
  text: "#25382E",
  muted: "#59665B",
  border: "#D8D8CA",
  accent: "#245744",
  accentSoft: "#E7EBDF",
  accentText: "#FFFFFF",
  ok: "#1E7A4C",
  okSoft: "#E5F4EC",
  danger: "#D33A3F",
  dangerText: "#FFFFFF", // besedilo na gumbu »danger« (kontrast AA tudi v temnem načinu)
  dangerSoft: "#FDECEC",
  gold: "#F5A524",
  goldSoft: "#FFF6E0",
  warm: "#B0500A",
  heroA: "#244B39",
  heroB: "#305840",
};

const dark: typeof light = {
  bg: "#202B27",
  surface: "#28352F",
  surface2: "#34433A",
  text: "#F2F1E7",
  muted: "#B8C5B8",
  border: "#46554C",
  accent: "#D4EB96",
  accentSoft: "#3A4936",
  accentText: "#202B27",
  ok: "#4CD38C",
  okSoft: "#12301F",
  danger: "#FF6B6E",
  dangerText: "#202B27",
  dangerSoft: "#3A1A1F",
  gold: "#F5A524",
  goldSoft: "#3A2E10",
  warm: "#F5A35C",
  heroA: "#244B39",
  heroB: "#305840",
};

export type Theme = typeof light & { dark: boolean };

// Isti predmet pri vsakem izrisu (stabilne odvisnosti za useMemo in WebView).
const LIGHT: Theme = { ...light, dark: false };
const DARK: Theme = { ...dark, dark: true };

export function useTheme(): Theme {
  return useColorScheme() === "dark" ? DARK : LIGHT;
}

// Folio na testni veji: robovi kartic 6 px in gumbov 4 px.
export const radius = { card: 6, button: 4, pill: 999 };

// Pisava Instrument Sans (spletni --font). Statične datoteke TTF v assets/fonts so izrezane iz
// spremenljive pisave @fontsource-variable/instrument-sans (latin + latin-ext, OFL); Android ne bere woff2.
// Vsaka debelina je svoja družina: fontWeight ob lastni pisavi na Androidu doda še umetno odebelitev.
export const fonts = {
  "InstrumentSans-Regular": require("../../assets/fonts/InstrumentSans-Regular.ttf"),
  "InstrumentSans-SemiBold": require("../../assets/fonts/InstrumentSans-SemiBold.ttf"),
  "InstrumentSans-Bold": require("../../assets/fonts/InstrumentSans-Bold.ttf"),
};
let fontsReady = false;
export const setFontsReady = (ok: boolean) => void (fontsReady = ok);
// font(700) namesto fontWeight: "700". Če se pisava ne naloži, ostane sistemska z isto debelino.
export function font(weight: 400 | 600 | 700 = 400): TextStyle {
  if (!fontsReady) return weight === 400 ? {} : { fontWeight: String(weight) as TextStyle["fontWeight"] };
  return { fontFamily: weight === 700 ? "InstrumentSans-Bold" : weight === 600 ? "InstrumentSans-SemiBold" : "InstrumentSans-Regular" };
}
export const space = (n: number) => n * 4;
