// §7 Requirements — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "7-REQUIREMENTS"

#let REQUIREMENTS() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  [= #HEADINGS.main

    #for key in APP.KEYS.REQUIREMENTS {
      ContentSection(HEADINGS, CONFIG.REQUIREMENTS, key)
    }

    #(COMPONENTS.RequirementTable)(
      CONFIG.REQUIREMENTS.at("requirements", default: ()),
      title: HEADINGS.at("functional", default: "Functional Requirements"),
    )
    #pagebreak()
  ]
}

#REQUIREMENTS()
