// §6 System Features — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "6-SYSTEM_FEATURES"

#let SYSTEM_FEATURES() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  [= #HEADINGS.main

    #if CONFIG.SYSTEM_FEATURES.at("feature", default: ()).len() > 0 {
      for (idx, feature) in CONFIG.SYSTEM_FEATURES.at("feature", default: ()).enumerate() {
        (COMPONENTS.FeatureBlock)(feature, index: idx, theme: CONFIG.THEME)
        v(CONFIG.THEME.section-gap)
      }
    } else {
      [#APP.TEXT.at("default-system-features")]
    }

    #pagebreak()
  ]
}

#SYSTEM_FEATURES()
