// §12 RUBRIC — IEEE 830-1998

#import "PRELUDE.typ": *

#let PAGE_ID = "12-RUBRIC"

#let RUBRIC() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  [= #HEADINGS.main

    #APP.TEXT.at("rubric-intro")

    == #HEADINGS.completeness

    #table(
      columns: (1fr, 4fr, auto),
      table.header([*Section*], [*Reference*], [*Status*]),
      ..CONFIG
        .RUBRIC
        .at("sections", default: ())
        .map(s => (
          [#s.at("name", default: "—")],
          [#s.at("xref", default: "—")],
          [#if s.at("status", default: false) { "✅" } else { "☐" }],
        ))
        .flatten(),
    )

    #v(CONFIG.THEME.section-gap)

    == #HEADINGS.quality

    #table(
      columns: (2fr, 3fr, auto),
      table.header([*Criterion*], [*Description*], [*Met*]),
      ..CONFIG
        .RUBRIC
        .at("criteria", default: ())
        .map(c => (
          [#c.at("criterion", default: "—")],
          [#c.at("description", default: "—")],
          [#if c.at("met", default: false) { "✅" } else { "☐" }],
        ))
        .flatten(),
    )

    #v(CONFIG.THEME.section-gap)

    == #HEADINGS.audit

    // Features from canonical source (6-SYSTEM_FEATURES.toml)
    #if CONFIG.SYSTEM_FEATURES.at("feature", default: ()).len() > 0 {
      for (idx, feature) in CONFIG.SYSTEM_FEATURES.at("feature", default: ()).enumerate() {
        (COMPONENTS.FeatureBlock)(feature, index: idx, theme: CONFIG.THEME)
        v(CONFIG.THEME.section-gap)
      }
    } else {
      [_#APP.TEXT.at("rubric-audit-feature-placeholder", default: [Add features to config to populate audit table.])_]
    }

    #v(CONFIG.THEME.section-gap)

    == #HEADINGS.traceability

    #(render)(
      CONFIG.RUBRIC.at("traceability-intro", default: none),
      APP.TEXT.at("rubric-audit-placeholder"),
    )

    #if CONFIG.RUBRIC.at("requirements", default: ()).len() > 0 {
      table(
        columns: (2fr, 3fr),
        table.header([*Requirement ID*], [*Implementation Unit*]),
        ..CONFIG
          .RUBRIC
          .at("requirements", default: ())
          .map(r => (
            [#r.at("id", default: "—")],
            [#r.at("unit", default: "TBD")],
          ))
          .flatten(),
      )
    } else {
      [_Add `[[requirements]]` entries with `id` and `unit` fields to `12-RUBRIC.toml`._]
    }

    #v(CONFIG.THEME.section-gap)

    == #HEADINGS.summary

    #rect(
      width: 100%,
      inset: 15pt,
      fill: luma(240),
      stroke: 1pt,
      {
        let standard = APP.CONSTANTS.at("COMPLIANCE_STANDARD", default: "IEEE SRS 830-1998")
        let auditor = CONFIG.METADATA.at("authors", default: ((name: "Auditor"),)).at(0).at("name", default: "Auditor")
        let date = datetime.today().display()
        [
          *Standard:* #standard \
          *Auditor:* #auditor \
          *Date:* #date
        ]
      },
    )
  ]
  pagebreak()
}

#RUBRIC()
