// Barve, robovi in pisava privzetega spletnega sloga »Čist« (public/style.css :root in :root.dark,
// docs/oblikovanje.md »Slogi«), za vse zaslone aplikacije. Spremeniš splet? Spremeni tudi tukaj.
// Zasloni barv ne pišejo neposredno, vedno vzamejo barvo iz useTheme().
import { useColorScheme, type TextStyle } from "react-native";

const light = {
  bg: "#F6ECD7",
  surface: "#FFF8E9",
  surface2: "#EEE0C7",
  text: "#28211D",
  muted: "#594A3E",
  border: "#C5B194",
  accent: "#92372C",
  accentSoft: "#F0D7B9",
  accentText: "#FFFFFF",
  ok: "#1E7A4C",
  okSoft: "#E5F4EC",
  danger: "#D33A3F",
  dangerText: "#FFFFFF", // besedilo na gumbu »danger« (kontrast AA tudi v temnem načinu)
  dangerSoft: "#FDECEC",
  gold: "#F5A524",
  goldSoft: "#FFF6E0",
  warm: "#B0500A",
  heroA: "#7A2C25",
  heroB: "#8B382B",
};

const dark: typeof light = {
  bg: "#25211F",
  surface: "#302925",
  surface2: "#382F29",
  text: "#F6ECD8",
  muted: "#D4C2AA",
  border: "#69594D",
  accent: "#F4A27E",
  accentSoft: "#4D342D",
  accentText: "#25211F",
  ok: "#4CD38C",
  okSoft: "#12301F",
  danger: "#FF999B",
  dangerText: "#25211F",
  dangerSoft: "#3A1A1F",
  gold: "#F5A524",
  goldSoft: "#3A2E10",
  warm: "#F5A35C",
  heroA: "#7A2C25",
  heroB: "#8B382B",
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
