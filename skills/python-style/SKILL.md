---
name: python-style
description: Apply Thomas's Python style and documentation preferences when writing, changing, or reviewing Python code; use alongside code-quality.
---

# Python style

Follow PEP 8 for Python code style and PEP 257 for docstring conventions. Honor explicit project instructions when they
set a different convention. Apply these rules to code being written or changed; do not rewrite unrelated code.

Use Google-style docstrings to describe a declaration's caller-facing contract: its purpose, inputs, result, and
meaningful failures. Use `Args:`, `Returns:`, and `Raises:` sections when applicable; explain what values mean rather
than repeating type annotations. A concise one-line docstring is appropriate when it fully describes the contract.
Use inline comments sparingly, for information names cannot convey, in accordance with the code-quality skill.

Prefer idiomatic Python and accurate type annotations. Follow the existing project's tools and conventions rather than
introducing a formatter, linter, or dependency solely to enforce this skill.
