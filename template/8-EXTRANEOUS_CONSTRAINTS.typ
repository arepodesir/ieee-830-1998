// §8 Extraneous Constraints — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "8-EXTRANEOUS_CONSTRAINTS"

#let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

#let EXTRANEOUS_CONSTRAINTS() = {
  [= #HEADINGS.main

    #(render)(CONFIG.EXTRANEOUS_CONSTRAINTS.at("constraints", default: none), APP.TEXT.at("constraints-instr"))

    #pagebreak()
  ]
}

#EXTRANEOUS_CONSTRAINTS()
