# IEEE 830-1998 Compliance Rubric — `12-RUBRIC.typ`

## Purpose

A reusable compliance rubric for auditing any SRS against the IEEE 830-1998 standard. Designed for use across all projects — not specific to any single product.

## Audit Tables

### SRS Structure Completeness (30 items)
Tracks presence of all IEEE 830 required sections and sub-sections. Each row maps a section to its status (☐/✓) and cross-reference location.

### Quality Criteria (8 items)
Evaluates the SRS against the 8 IEEE 830 quality attributes:
- Correct, Unambiguous, Complete, Consistent
- Ranked for Importance, Verifiable, Modifiable, Traceable

### Functional Requirements Audit
Auto-populates from `[[feature]]` entries in `config/meta.toml`, creating a row per feature with columns for FR ID, Description, Implementation status, and Test status.

### Compliance Summary
Scoring table with 4 areas: Structure Completeness, Quality Criteria, Requirements Coverage, and Traceability. Provides a quick quantitative compliance assessment.

## Config-Driven

- Project title, version, and date auto-populate from config
- FR audit table auto-generates from configured features
- IEEE 830 quality criteria definitions are stored in `_VARS.typ` (`ieee-830-criteria`)
