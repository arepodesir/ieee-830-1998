# §4 System Features — `6-SYSTEM_FEATURES.typ`

## Purpose

Documents system features per IEEE 830 §4. Each feature includes Description & Priority, Stimulus/Response Sequences, and Functional Requirements.

## Config-Driven

Features are defined in `config/meta.toml`:

```toml
[[feature]]
id = "SF-1"
name = "Feature Name"
description = "What the feature does"
priority = "High"  # High | Medium | Low
stimulus-response = "User action → System response"
```

When features are configured, the section auto-generates a feature block for each. When empty, it displays template guidance with instructions for adding features.

## Feature Block Structure

For each `[[feature]]` entry:
1. **Heading:** `== SF-X: Feature Name`
2. **Description and Priority:** Description text + priority level
3. **Stimulus/Response Sequences:** User-system interaction flows
4. **Functional Requirements:** Associated REQ- items (from `requirements` sub-array if present)
