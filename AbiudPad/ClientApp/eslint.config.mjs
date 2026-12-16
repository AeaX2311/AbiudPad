import js from "@eslint/js";
import globals from "globals";
import react from "eslint-plugin-react";
import reactHooks from "eslint-plugin-react-hooks";
import jsxA11y from "eslint-plugin-jsx-a11y";

export default [
  { ignores: ["dist/", ".wrangler/", "lighthouse-reports/"] },
  js.configs.recommended,
  react.configs.flat.recommended,
  react.configs.flat["jsx-runtime"],
  jsxA11y.flatConfigs.recommended,
  reactHooks.configs.flat.recommended,
  {
    files: ["**/*.{js,jsx,mjs}"],
    languageOptions: {
      ecmaVersion: "latest",
      sourceType: "module",
      globals: { ...globals.browser },
    },
    settings: { react: { version: "detect" } },
    rules: {
      // Plain JavaScript project: the service contracts are documented with JSDoc instead.
      "react/prop-types": "off",
      eqeqeq: ["error", "always"],
    },
  },
  {
    files: ["*.config.mjs", "scripts/**"],
    languageOptions: { globals: { ...globals.node } },
  },
];
