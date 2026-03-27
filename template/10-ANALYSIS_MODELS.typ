// §10 Appendix B: Analysis Models — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "10-ANALYSIS_MODELS"

#let ANALYSIS_MODELS() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  [= #HEADINGS.main

    #(render)(CONFIG.ANALYSIS_MODELS.at("analysis-models", default: none), APP.TEXT.at("analysis-models-intro"))

    #v(CONFIG.THEME.subsection-gap)

    #for key in APP.KEYS.ANALYSIS_MODELS {
      ContentSection(HEADINGS, CONFIG.ANALYSIS_MODELS, key)
    }

    #pagebreak()
  ]
}

#ANALYSIS_MODELS()
