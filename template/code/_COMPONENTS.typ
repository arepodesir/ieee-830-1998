#import "_APP.typ": *
#import "_UTILS.typ": *
#import "_CONFIG.typ": *

#let RequirementTable(requirements, title: none) = {
  if title != none { [== #title] }
  if requirements.len() == 0 {
    [_No requirements defined._]
  } else {
    table(
      columns: (auto, 1fr, auto, auto),
      align: (center, left, center, center),
      table.header([*ID*], [*Description*], [*Priority*], [*Status*]),
      ..requirements
        .map(r => (
          [#r.at("id", default: "—")],
          [#r.at("description", default: "TBD")],
          [#r.at("priority", default: "—")],
          [#r.at("status", default: "☐")],
        ))
        .flatten(),
    )
  }
}

#let InterfaceCard(iface) = {
  block(
    width: 100%,
    inset: 12pt,
    stroke: 0.5pt + luma(180),
    radius: 3pt,
    [
      #text(weight: "bold", size: 11pt)[#iface.at("title", default: "Untitled Interface")]
      #h(1fr)
      #text(size: 9pt, style: "italic", fill: luma(100))[#iface.at("type", default: "general")]
      #v(0.5em)
      #iface.at("description", default: [_No description provided._])
    ],
  )
}

#let InterfaceSection(title, items, default-key, theme) = {
  [== #title]
  v(0.5em)
  if items.len() > 0 {
    for iface in items {
      InterfaceCard(iface)
      v(0.5em)
    }
  } else {
    [_#APP.TEXT.at(default-key)_]
  }
  v(theme.subsection-gap)
}

#let GlossaryEntry(entry) = {
  [/ #entry.at("term", default: "Term"): #entry.at("definition", default: "Definition pending.")]
}


// Generic content section: renders heading from headings dict, content from config with APP.TEXT fallback.
// Usage: ContentSection(HEADINGS, CONFIG.SECTION_NAME, "key")
#let ContentSection(headings, source, key) = [
  == #headings.at(key)
  #(render)(source.at(key, default: none), APP.TEXT.at(key))
  #v(CONFIG.THEME.subsection-gap)
]

#let FeatureBlock(feature, index: 0, theme: none) = {
  let fid = feature.at("id", default: "SF-" + str(index + 1))
  let fname = feature.at("name", default: "System Feature " + str(index + 1))

  [== #fid: #fname]
  if theme != none { v(theme.paragraph-gap) }

  [=== Description and Priority]
  v(0.3em)
  [#render(feature.at("description", default: none), [_Description pending._])]
  v(0.3em)
  [*Priority:* #feature.at("priority", default: "Medium")]
  if theme != none { v(theme.paragraph-gap) }

  [=== Stimulus/Response Sequences]
  v(0.3em)
  [#render(feature.at("stimulus-response", default: none), [_Sequences pending._])]
  if theme != none { v(theme.paragraph-gap) }

  [=== Functional Requirements]
  v(0.3em)
  let reqs = feature.at("requirements", default: ())
  if reqs == () or reqs == none {
    [_Requirements pending._]
  } else {
    for req in reqs {
      [- *#req.at("id", default: "REQ")*: #req.at("description", default: "TBD")]
    }
  }
}

#let COMPONENTS = (
  RequirementTable: RequirementTable,
  InterfaceCard: InterfaceCard,
  GlossaryEntry: GlossaryEntry,
  FeatureBlock: FeatureBlock,
  ContentSection: ContentSection,
)
