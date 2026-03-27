// §3 External Interface Requirements — IEEE 830-1998 SRS

#import "PRELUDE.typ": *

#let PAGE_ID = "5-INTERFACES"

#let HEADINGS = APP.TEXT.headings.at(PAGE_ID)

#let INTERFACES() = {
  [= #HEADINGS.main]

  for (title, type, id) in APP.TEXT.at("default-interfaces") {
    let ifaces = CONFIG
      .INTERFACES
      .at("interface", default: ())
      .filter(i => {
        let t = i.at("type", default: "")
        if type != none { t == type } else { t not in APP.KEYS.INTERFACE_TYPES }
      })
    InterfaceSection(title, ifaces, id, CONFIG.THEME)
  }
}

#INTERFACES()
