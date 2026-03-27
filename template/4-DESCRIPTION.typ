// §4 Description — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "4-DESCRIPTION"

#let DESCRIPTION() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  [= #HEADINGS.main

    == #HEADINGS.perspective

    #(render)(CONFIG.DESCRIPTION.at("perspective", default: none), APP.TEXT.at("perspective"))

    // Render architecture diagram from config if provided
    #if CONFIG.DESCRIPTION.at("perspective-diagram", default: "") != "" {
      figure(
        rect(width: 100%, inset: 8pt, stroke: 0.5pt)[
          #align(center)[
            #text(size: 9pt, font: "DejaVu Sans Mono")[
              #CONFIG.DESCRIPTION.at("perspective-diagram")
            ]
          ]
        ],
        caption: [#CONFIG.DESCRIPTION.at("perspective-diagram-caption", default: "System Architecture")],
      )
    }

    #v(CONFIG.THEME.subsection-gap)

    == #HEADINGS.functions

    // Features from canonical source (6-SYSTEM_FEATURES.toml)
    #if CONFIG.SYSTEM_FEATURES.at("feature", default: ()).len() > 0 {
      [The major functions of *#CONFIG.METADATA.title* include:]
      v(0.5em)
      for feature in CONFIG.SYSTEM_FEATURES.at("feature", default: ()) {
        [
          - *#feature.at("name", default: feature.at("id", default: "Feature")):* #feature.at("description", default: "TBD")
        ]
      }
    } else {
      [#APP.TEXT.at("product-functions-default", default: [_No function summary available._])]
    }

    #v(CONFIG.THEME.subsection-gap)

    // Iterate remaining subsections from APP.KEYS
    #for key in APP.KEYS.DESCRIPTION {
      ContentSection(HEADINGS, CONFIG.DESCRIPTION, key)
    }

    #pagebreak()
  ]
}

#DESCRIPTION()
