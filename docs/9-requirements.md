# §5 Non-Functional Requirements — `7-REQUIREMENTS.typ`

## Purpose

Documents non-functional requirements per IEEE 830 §5: Performance, Safety, Security, Software Quality Attributes, and Business Rules.

## Config Override

Each sub-section can be independently overridden via `config/meta.toml`:

| Sub-Section | TOML Key |
|---|---|
| Performance | `metadata.performance` |
| Safety | `metadata.safety` |
| Security | `metadata.security` |
| Quality Attributes | `metadata.quality-attributes` |
| Business Rules | `metadata.business-rules` |

Default content provides substantive placeholder text with example requirements (response time targets, encryption standards, availability SLAs) that can be customized per project.
