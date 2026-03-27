// Tyk-Tawk Concept SRS
#import "../spec/template/PRELUDE.typ": *

// Override the config directory to point to our absurd examples
#let MY_CONFIG_DIR = "config/"

#let CONFIG = (
  COVER: toml(MY_CONFIG_DIR + "1-COVER.toml"),
  TABLE_OF_CONTENTS: load-config("2-TABLE_OF_CONTENTS.toml"),
  INTRODUCTION: load-config("3-INTRODUCTION.toml"),
  DESCRIPTION: toml(MY_CONFIG_DIR + "4-DESCRIPTION.toml"),
  INTERFACES: load-config("5-INTERFACES.toml"),
  REQUIREMENTS: load-config("7-REQUIREMENTS.toml"),
  EXTRANEOUS_CONSTRAINTS: load-config("8-EXTRANEOUS_CONSTRAINTS.toml"),
  GLOSSARY: load-config("9-GLOSSARY.toml"),
  ANALYSIS_MODELS: load-config("10-ANALYSIS_MODELS.toml"),
  TO_BE_DETERMINED: load-config("11-TO_BE_DETERMINED.toml"),
  RUBRIC: load-config("12-RUBRIC.toml"),
  THEME: (
    section-gap: 1.5em,
    subsection-gap: 1em,
    paragraph-gap: 0.65em,
    colors: (
      primary: rgb("#111111"),
      accent: rgb("#ff0050"),
      background: rgb("#ffffff"),
      text: rgb("#e2e8f0"),
    ),
  ),
  METADATA: (
    document-type: "Software Requirements Specification",
    keywords: ("hyper-capitalism", "dystopia", "time-theft", "SaaS"),
    description: "Software Requirements Specification for Tyk-Tawk.",
    title: "Tyk-Tawk",
    subtitle: "Monetizing Your Finite Existence",
    version: "0.0.1",
    status: "Alpha",
    date: datetime.today().display("[month repr:long] [day], [year]"),
    organization: "Late Stage Capitalism Corp",
    abstract: "This document specifies the software requirements for Tyk-Tawk, a revolutionary platform where users trade their actual, finite lifespan as a currency for gig-economy micro-tasks. It outlines the dystopian core mechanics required to successfully convert human existence into shareholder value.",
    glossary: (),
    interfaces: "https://tyk-tawk.io/",
    authors: (
      (
        name: "Billionaire Tech Bro #42",
        email: "synergy@tyktawk.io",
        corresponding: true,
      ),
    ),
  ),
)

// Re-bind PRELUDE components with our custom config
#let COVER_PAGE() = {
  let HEADINGS = APP.TEXT.headings.at("1-COVER")

  show: conf.with(
    title: HEADINGS.title,
    subtitle: [ #CONFIG.COVER.metadata.version - #upper(CONFIG.COVER.metadata.status) ],
    documenttype: CONFIG.COVER.metadata.at("document-type", default: "Software Requirements Specification"),
    anonymous: false,
    authors: CONFIG.COVER.metadata.authors,
    abstract: CONFIG.COVER.metadata.abstract,
    date: CONFIG.COVER.metadata.date,
    keywords: if type(CONFIG.COVER.metadata.keywords) == array { CONFIG.COVER.metadata.keywords.join(", ") } else {
      CONFIG.COVER.metadata.keywords
    },
  )
}

#let TABLE_OF_CONTENTS() = {
  let h = APP.TEXT.headings.at("2-TABLE_OF_CONTENTS")
  [ #h.main ]
  v(1em)
  outline(
    title: none,
    depth: 3,
    indent: 1.5em,
  )
}

#let INTRODUCTION() = {
  let HEADINGS = APP.TEXT.headings.at("3-INTRODUCTION")
  [= #HEADINGS.main]
  [== #HEADINGS.purpose]
  [#(render)(CONFIG.INTRODUCTION.at("purpose", default: none), APP.TEXT.at("purpose"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #HEADINGS.conventions]
  [#(render)(CONFIG.INTRODUCTION.at("conventions", default: none), APP.TEXT.at("conventions"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #HEADINGS.audience]
  [#(render)(CONFIG.INTRODUCTION.at("audience", default: none), APP.TEXT.at("audience"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #HEADINGS.scope]
  [#(render)(CONFIG.INTRODUCTION.at("scope", default: none), APP.TEXT.at("scope"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #HEADINGS.references]
  [#(render)(CONFIG.INTRODUCTION.at("references", default: none), APP.TEXT.at("references"))]
  [#pagebreak()]
}

#let DESCRIPTION() = {
  let h = APP.TEXT.headings.at("4-DESCRIPTION")
  [= #h.main]
  [== #h.perspective]
  [#(render)(CONFIG.DESCRIPTION.at("perspective", default: none), APP.TEXT.at("perspective"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #h.functions]
  if CONFIG.DESCRIPTION.at("features", default: ()).len() > 0 {
    [The major functions of *#CONFIG.METADATA.title* include:]
    v(0.5em)
    for feature in CONFIG.DESCRIPTION.at("features", default: ()) {
      [
        - *#feature.at("name", default: feature.at("id", default: "Feature")):* #feature.at("description", default: "TBD")
      ]
    }
  } else {
    [#APP.TEXT.at("product-functions-default", default: [_No function summary available._])]
  }
  [#v(CONFIG.THEME.subsection-gap)]
  [== #h.user-classes]
  [#(render)(CONFIG.DESCRIPTION.at("user-classes", default: none), APP.TEXT.at("user-classes"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #h.environment]
  [#(render)(CONFIG.DESCRIPTION.at("environment", default: none), APP.TEXT.at("environment"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #h.constraints]
  [#(render)(CONFIG.DESCRIPTION.at("constraints", default: none), APP.TEXT.at("constraints"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #h.user-documentation]
  [#(render)(CONFIG.DESCRIPTION.at("user-documentation", default: none), APP.TEXT.at("user-documentation"))]
  [#v(CONFIG.THEME.subsection-gap)]
  [== #h.assumptions]
  [#(render)(CONFIG.DESCRIPTION.at("assumptions", default: none), APP.TEXT.at("assumptions"))]
  [#pagebreak()]
}

// Write the document
#COVER_PAGE()
#TABLE_OF_CONTENTS()
#pagebreak()
#INTRODUCTION()
#DESCRIPTION()
