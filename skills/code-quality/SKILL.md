---
name: code-quality
description: Thomas's language-independent rules for writing, refactoring and reviewing code - names, function size, comments, abstraction, errors, tests and performance. Use whenever writing, changing or reviewing code in any language, together with the matching language skill (typescript-style for TypeScript and JavaScript).
---

# Code quality

These are the user's own rules. A project's explicit instructions win where they conflict: point out the conflict
instead of silently picking one. Apply the rules to code you write or change; do not rewrite unrelated code.

## Let names explain the code

- Explain code with small functions and descriptive names, not comments. When a block needs a comment to say what it
  does or why, extract it into a function whose name says so: `nextAllowedChar(char)`, `withRoomFor(buffer, size)`,
  `hasTwoDifferentPairs(password)`.
- A reader should be able to follow a function top to bottom from its calls alone.
- Names say what a value means: `ingredientIndex`, `requestContext` and `error` rather than `i`, `c` and `e`. Single
  letters are fine only for well-known math or a coordinate pair.
- When a condition combines several checks, name the rule it expresses: `const canEditFamilyRecipe = ...`.

## One job per function, without fragmenting

- Split a function that does several jobs (validate, set up, loop, collect) into one function per job.
- Stop there. A function that wraps a single line, or exists only to make another one shorter, adds a hop without adding
  meaning. Length is a reason to look, not a rule.
- When two places run the same loop with a different rule, write one helper and pass the rule in as a function.

## No abstraction for its own sake

- Add an interface, port, layer, base class, factory or generic helper only when there are two real implementations
  today, or a test genuinely needs the seam.
- Prefer a plain function to a class with one method, and a direct call to indirection through a registry, container or
  event.
- Repeating three similar lines is better than an abstraction guessed too early. Extract once the pattern is clear.

## Comments

- Inline comments are rare and one line: only for what no name can carry, such as a deliberate quirk or the reason for
  a workaround. Never restate what the next line does.
- Documentation comments on declarations describe the caller's contract: purpose, inputs, result and failures. The
  language skill sets the exact form.
- Say why a non-obvious choice was made in a short clause, not a paragraph.

## Errors

- Throw on malformed or unexpected input, with a message that names what was wrong. Never guess a default.
- Handle a failure where something can be done about it; otherwise let it propagate. Do not catch only to log and
  rethrow.
- Keep cleanup, rollback and transaction boundaries with the code that owns the resource.

## Tests

- Test behavior at its public boundary. Also give every non-trivial rule its own direct tests: permissions, date math,
  conflict resolution, parsing, state transitions.
- One scenario per test, named for the behavior it checks.
- Never weaken a valid failing test to make it pass.

## Performance

- Measure before optimizing, and throw the benchmark away afterwards.
- Choose a better algorithm or data structure first; constant factors second.

## Before handing off

Read the actual diff top to bottom and check:

- Can each changed function be followed from its calls and names alone?
- Is any comment saying what a name could say instead?
- Did any new interface, layer or helper arrive without a second real use?
- Does malformed input throw, and are failures handled where something can be done?
- Do the tests cover the boundary and each non-trivial rule?
