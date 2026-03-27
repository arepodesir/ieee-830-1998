// § Introduction — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "3-INTRODUCTION"

#let INTRODUCTION() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)
  [= #HEADINGS.main
    #for key in APP.KEYS.INTRODUCTION {
      ContentSection(HEADINGS, CONFIG.INTRODUCTION, key)
    }
  ]
  pagebreak()
}

#INTRODUCTION()

