// §9 Appendix A: Glossary — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "9-GLOSSARY"

#let GLOSSARY() = {
  let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

  [= #HEADINGS.main

    #let ERROR = (EMPTY_GLOSSARY: "The glossary is currently empty. Add `[[term]]` entries to `9-GLOSSARY.toml`.")

    #let INTRO_KEY = "intro"

    #let TERM_KEY = "term"

    #(render)(CONFIG.GLOSSARY.at(INTRO_KEY, default: none), APP.TEXT.at("glossary-instr"))

    #if CONFIG.GLOSSARY.at(TERM_KEY, default: ()).len() > 0 {
      for entry in CONFIG.GLOSSARY.at(TERM_KEY, default: ()) {
        (COMPONENTS.GlossaryEntry)(entry)
      }
    } else {
      ERROR.EMPTY_GLOSSARY
    }

    #pagebreak()
  ]
}

#GLOSSARY()
