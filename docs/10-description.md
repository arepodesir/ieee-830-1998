# §2 Overall Description — `4-DESCRIPTION.typ`

## Purpose

Provides the overall product context per IEEE 830 §2, including 7 sub-sections.

## Config Override

Each sub-section can be overridden via `config/meta.toml`:

| Sub-Section | TOML Key |
|---|---|
| Product Perspective | `metadata.perspective` |
| Product Functions | auto-generated from `[[feature]]` entries |
| User Classes | `metadata.user-classes` |
| Operating Environment | `metadata.environment` |
| Design Constraints | `metadata.constraints` |
| User Documentation | `metadata.user-documentation` |
| Assumptions & Dependencies | `metadata.assumptions` |

## Product Functions (Auto-Generated)

When `[[feature]]` entries exist in `config/meta.toml`, the Product Functions sub-section automatically generates a bulleted summary of all features. When no features are configured, placeholder guidance is displayed.
