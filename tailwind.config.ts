import type { Config } from "tailwindcss";

// Components use these token names only. Royal Midnight values live in src/app/globals.css.
const token = (name: string) => `var(--c-${name})`;

const config: Config = {
  content: ["./src/**/*.{ts,tsx}"],
  theme: {
    extend: {
      // Keep every section aligned to a wide, responsive 92% viewport content area.
      maxWidth: { site: "92vw" },
      colors: Object.fromEntries(
        [
          "page", "deep", "surface", "elevated", "line", "fg", "muted", "label", "button-fg",
          "royal", "rose", "gold", "warm-white", "espresso", "taupe",
          "violet", "indigo", "lavender", "fuchsia", "cyan", "live", "live-fg",
        ].map((n) => [n, token(n)]),
      ),
      fontFamily: {
        heading: ["var(--font-playfair-display)", "Georgia", "serif"],
        sans: ["var(--font-manrope)", "system-ui", "sans-serif"],
        mono: ["var(--font-jetbrains-mono)", "ui-monospace", "monospace"],
      },
      boxShadow: {
        glow: "0 14px 36px -16px color-mix(in srgb, var(--c-violet) 32%, transparent)",
        button: "0 10px 30px -12px color-mix(in srgb, var(--c-violet) 38%, transparent)",
        nav: "0 8px 30px -12px var(--c-nav-shadow)",
      },
    },
  },
};

export default config;
