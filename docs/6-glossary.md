# Appendix A: Glossary — `9-GLOSSARY.typ`

## Purpose

Defines all terms necessary to properly interpret the SRS, including acronyms and abbreviations. Per IEEE 830, Appendix A.

## Config-Driven

Terms are defined in `config/glossary.toml`:

```toml
[[term]]
term = "SRS"
definition = "Software Requirements Specification"
```

When terms are configured, the section auto-generates a Typst definition list. When empty, it displays default terms (SRS, IEEE 830, TBD, FR, NFR) and instructions for adding custom terms.
