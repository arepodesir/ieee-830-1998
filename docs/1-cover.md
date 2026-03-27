# §1 Cover Page — `1-COVER.typ`

## Purpose

Generates the title page for the SRS document using the `apa7-ish` academic formatting dependency.

## Config-Driven Fields

All fields are loaded from `config/meta.toml`:

| Field | TOML Key | Default |
|---|---|---|
| Title | `metadata.title` | "Project Title" |
| Subtitle | auto-generated | "SRS — Version X.X.X (Status)" |
| Authors | `metadata.authors` | Single placeholder author |
| Abstract | `metadata.abstract` | Auto-generated from title/version |
| Date | `metadata.date` | Today's date |
| Keywords | `metadata.keywords` | "software requirements, IEEE 830, SRS" |
| Document Type | `metadata.document-type` | "Software Requirements Specification" |

## Author Schema

```toml
[[metadata.authors]]
name = "Author Name"          # Required
email = "email@example.com"   # Optional
affiliation = "Org Name"      # Recommended (defaults to metadata.organization)
orcid = "0000-0000-0000-0000" # Optional
postal = "Address"            # Optional
corresponding = true          # At least one author should be marked
```

## Dependencies

- `PRELUDE.typ` → `_VARS.typ` → `apa7-ish/conf()`
