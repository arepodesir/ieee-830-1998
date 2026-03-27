// § Cover — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "1-COVER"

#let COVER_PAGE() = {
  show: conf.with(
    title: CONFIG.METADATA.title,
    subtitle: CONFIG.METADATA.subtitle,
    documenttype: render(CONFIG.METADATA.documenttype, APP.TEXT.coverpage.documenttype),
    anonymous: coerce(CONFIG.METADATA.anonymous, false),
    authors: CONFIG.METADATA.authors,
    abstract: CONFIG.METADATA.abstract,
    date: CONFIG.METADATA.date,
    keywords: reduceable(CONFIG.METADATA.keywords),
  )
}

#COVER_PAGE()
