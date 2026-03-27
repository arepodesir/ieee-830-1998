// § Table of Contents — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "2-TABLE_OF_CONTENTS"

#let TABLE_OF_CONTENTS() = {
  let h = APP.TEXT.headings.at(PAGE_ID)

  [ #h.main ]

  v(1em)

  outline(
    title: none,
    depth: 3,
    indent: 1.5em,
  )
  pagebreak()
}

#TABLE_OF_CONTENTS()
