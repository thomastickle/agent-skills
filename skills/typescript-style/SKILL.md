---
name: typescript-style
description: Thomas's TypeScript and JavaScript conventions - WebStorm-style layout with no Prettier, JSDoc on exported functions, strict compiler settings, and ESLint Stylistic as a checker rather than a formatter. Use when writing, reviewing or configuring linting or formatting for TypeScript or JavaScript, together with code-quality.
---

# TypeScript style

Use with `code-quality`, which holds the language-independent rules. If a project has not adopted this style yet (for
example it still runs Prettier), follow the project and point out the difference. Do not reformat a project unasked.

## Layout

- 4-space indents (never tabs), double quotes, no semicolons, LF line endings, lines at most 120 columns.
- Tight braces in imports, object literals and object types: `import {a, b} from "x"`, `{name, servings}`.
- Trailing commas when a list spans lines.
- The author chooses the line breaks. When a call, parameter list, object or array is split, put one item per line
  ("chop down"); otherwise keep it on one line. Do not mix the two in one list.
- Never run Prettier, Biome, dprint or any formatter that reflows code. The user formats in WebStorm, which keeps
  existing line breaks.
- Agents: when the WebStorm MCP server is connected, format a file with its reformat tool. Otherwise write the layout by
  hand and check for stray semicolons (`grep -n ';$'`) and long lines (`awk 'length > 120'`).
- Keep Markdown tables aligned: pad cells so the pipes line up.

## Language

- Strict TypeScript, including `noUncheckedIndexedAccess`, `exactOptionalPropertyTypes` and `erasableSyntaxOnly`: no
  enums, namespaces or parameter properties, and `array[index]` can be `undefined`.
- Every named function and method declares its return type. Predicates and success/failure operations return `boolean`
  or `Promise<boolean>`.
- Braces around every control-flow body.
- Ternaries only for simple value choices; never nested. Use `if`/`else` or a helper when a branch does real work.
- A blank line after the imports, and between functions, methods and exported declarations.
- Prefer `const`, plain objects and functions. Use a class when state and behavior belong together, or when a framework
  such as Angular requires one.

## Documentation

- Every exported function, method and class gets a JSDoc block with:
  - a summary line;
  - a `@param` for each parameter saying what it holds, with an example of the format when it is not obvious
    (`"<length>x<width>x<height>", e.g. "2x3x4"`);
  - `@returns` with its meaning and units;
  - `@throws` for each failure a caller should know about.
- Non-exported functions get at least a summary line, plus tags where they help. Do not split code into extra small
  functions just to have more to document.
- Always use the multi-line form, even for one sentence. Never the one-line `/** ... */` form:

  ```ts
  /**
   * A recipe's position in the reading order, updated on every save.
   */
  ```

- Interfaces and type aliases get one summary comment above them; their fields do not get their own unless a field's
  meaning is not obvious from its name and type.
- Notes inside a function use `//` (one line) or `/* */`, never `/**`.

## Tooling

Make the checkable part of this style a lint error, and leave line breaks to the author:

- ESLint with `@stylistic/eslint-plugin` checks indent (4), quotes (double), semicolons (never), object-curly-spacing
  (never), comma-dangle (always-multiline) and max-len (120). The newline rules (`function-call-argument-newline`,
  `object-curly-newline`, `array-bracket-newline`, `array-element-newline`) use their `consistent` settings, which
  accept either one line or one item per line and never re-chop an expression. That keeps `eslint --fix` safe.
- `eslint-plugin-jsdoc` requires JSDoc on exported functions and enforces the multi-line block form.
- `.editorconfig` carries the WebStorm settings with `ij_` properties, so the style travels with the repository instead
  of a gitignored `.idea` folder:

  ```ini
  [*]
  indent_style = space
  indent_size = 4
  max_line_length = 120

  [*.{ts,js,mjs,cjs}]
  ij_typescript_use_semicolon_after_statement = false
  ij_typescript_use_double_quotes = true
  ij_typescript_spaces_within_imports = false
  ij_typescript_spaces_within_object_literal_braces = false
  ij_typescript_spaces_within_object_type_braces = false
  ij_typescript_enforce_trailing_comma = whenmultiline
  ij_javascript_use_semicolon_after_statement = false
  ij_javascript_use_double_quotes = true
  ij_javascript_spaces_within_imports = false
  ij_javascript_spaces_within_object_literal_braces = false
  ij_javascript_enforce_trailing_comma = whenmultiline

  [*.{json,yml,yaml}]
  indent_size = 2
  ```

- `markdownlint-cli2` checks table alignment with only `MD060` (`style: aligned`) enabled, so it does not start
  enforcing prose line lengths.

The ESLint and markdownlint settings above are the intended configuration. Treat them as a starting point until a
project has proven them, and record the tested configuration here afterwards.
