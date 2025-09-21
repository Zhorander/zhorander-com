// tailwind.config.js
const { nextui, divider } = require("@nextui-org/react");

/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./index.html",
    "./src/**/*.{js,ts,jsx,tsx}",
    "./node_modules/@nextui-org/theme/dist/**/*.{js,ts,jsx,tsx}"
  ],
  theme: {
    fontFamily: {
      'display': "Quicksand, sans-serif",
      'title': "Quicksand, sans-serif"
    }
  },
  darkMode: "class",
  plugins: [nextui({
    themes: {
      dark: {
        colors: {
          background: "#1e293b",
          foreground: '#a1a1aa',
          content1: "#18181b50",
          primary: "#334155",
          default: {
            100: "#334155"
          }
        }
      },
    }
  })]
}