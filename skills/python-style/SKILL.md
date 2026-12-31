---
name: python-style
description: Apply Thomas's Python style and documentation preferences when writing, changing, or reviewing Python code; use alongside code-quality.
---

# Python style

Follow PEP 8 for Python code style and PEP 257 for docstring conventions. Honor explicit project instructions when they
set a different convention. Apply these rules to code being written or changed; do not rewrite unrelated code.

Annotate every parameter and return value on new or changed functions and methods, including private helpers,
fixtures, and tests. Leave ordinary `self` and `cls` implicit. Use `-> None` for functions that return no value.

Use Google-style docstrings for public functions and methods. Start with a summary, then document the caller's contract:

- Under `Args:`, give each caller-supplied parameter its own named entry in signature order. Explain relevant units,
  accepted formats, and the meaning of optional values such as `None`. Keep types in the signature.
- Use `Returns:` for results, `Yields:` for values yielded by generators and generator-based context managers, and
  `Raises:` for failures the caller needs to handle.
- When an operation creates, mutates, or deletes a resource, describe the side effect, who owns cleanup, and how long
  the resource remains usable. For example, a context manager yielding a temporary file path should say when it deletes
  the file.

A one-line docstring is sufficient for a parameterless function whose summary conveys the entire contract.
Use inline comments sparingly, for information names cannot convey, in accordance with the code-quality skill.

Prefer idiomatic Python. Follow the existing project's tools and conventions rather than introducing a formatter,
linter, or dependency solely to enforce this skill.
