# §3 External Interface Requirements — `5-INTERFACES.typ`

## Purpose

Documents all external interfaces per IEEE 830 §3: User, Hardware, Software, and Communications interfaces.

## Config-Driven

Interfaces are defined in `config/interfaces.toml`:

```toml
[[interface]]
title = "Interface Name"
type = "user"  # user | hardware | software | communications
description = "Detailed description of the interface"
```

The section auto-categorizes interfaces by `type` and renders each as a styled card with title, type badge, and description. Empty categories display placeholder guidance text.

## IEEE 830 Sub-Sections

- §3.1 User Interfaces
- §3.2 Hardware Interfaces
- §3.3 Software Interfaces
- §3.4 Communications Interfaces
- Other Interfaces (for entries with unrecognized types)
