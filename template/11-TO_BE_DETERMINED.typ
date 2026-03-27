// §11 Appendix C: To Be Determined List — IEEE 830-1998

#import "PRELUDE.typ": *

#let PAGE_ID = "11-TO_BE_DETERMINED"



#let TO_BE_DETERMINED() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  let tbd-items = CONFIG.TO_BE_DETERMINED.at("item", default: ())

  [= #HEADINGS.main

    #APP.TEXT.at("tbd-intro")

    #if tbd-items.len() > 0 {
      for (idx, item) in tbd-items.enumerate() {
        [- *TBD-#(idx + 1):* #item.at("description", default: "TBD")]
      }
    } else {
      [_No outstanding TBD items identified._]
    }
  ]
  pagebreak()
}

#TO_BE_DETERMINED()
