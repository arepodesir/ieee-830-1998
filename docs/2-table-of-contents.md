# §TOC — `2-TABLE_OF_CONTENTS.typ`

## Purpose

Auto-generates a table of contents from document headings using Typst's `#outline()` function.

## Behavior

- Depth: 3 levels of heading hierarchy
- Indent: 1.5em per level
- Clickable: all entries link to their respective sections
- Auto-updates on recompile — no manual maintenance needed

## Notes

The TOC heading itself is excluded from the outline (`outlined: false`) to prevent self-reference. A `#pagebreak()` follows the TOC to ensure content starts on a clean page.
