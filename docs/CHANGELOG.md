# Changelog

All notable changes to the IEEE 830-1998 SRS Template.

## [1.0.0] — 2026-02-28

### Added
- Complete config-driven template architecture (`config/*.toml` → `PRELUDE.typ` → sections)
- Auto-generated Table of Contents via `#outline()`
- 12 section files in proper IEEE 830 order
- Reusable components: `req-table`, `interface-card`, `glossary-entry`, `feature-block`
- Powerful IEEE 830 compliance rubric with 4 audit tables (30-item structure, 8 quality criteria, FR audit, scoring)
- KINESIS example: fictional distributive economy platform with full SRS content
- Comprehensive docs for all sections with TOML schema documentation

### Changed
- Section files renumbered to match IEEE 830-1998 standard ordering
- `INDEX.typ` rewritten with correct `#include` calls
- `typst.toml` updated with correct entrypoints
- `_VARS.typ` expanded with helpers, components, and config loading
- `PRELUDE.typ` built as central configuration hub

### Fixed
- `apa7-ish` dependency typo: `affiliations-parsed` → `affiliation-parsed`
- Author generation ensures affiliation and corresponding author always set

### Removed
- Hardcoded TRANSLUX-specific content from template sections
- Manual markdown-style TOC (replaced with auto-generated)
- Broken `#include` references to non-existent files
