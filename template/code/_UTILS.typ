// IEEE 830-1998 SRS Template — Utility Functions

// Config directory — overridable via: typst compile --input config-dir=path/to/config/
#let DEFAULT_CONFIG_DIR = "../../config/"
#let CONFIG_DIR = sys.inputs.at("config-dir", default: DEFAULT_CONFIG_DIR)

#let load-toml(path) = {
  toml(path)
}

#let load-config(filename) = {
  load-toml(CONFIG_DIR + filename)
}

// Parse a length string from TOML (e.g. "1.5em") into a Typst length value.
#let parse-length(s) = {
  if type(s) == length { s } else if type(s) == str { eval(s) } else { 0pt }
}

// Load theme config with length values parsed from strings.
#let load-theme(filename) = {
  let raw = load-config(filename)
  let result = (:)
  for (key, val) in raw {
    if type(val) == str {
      result.insert(key, parse-length(val))
    } else if type(val) == dictionary {
      result.insert(key, val)
    } else {
      result.insert(key, val)
    }
  }
  result
}

// Interpret a TOML string as Typst markup (handles - lists, *bold*, etc.)
#let render-markup(s) = {
  if type(s) == str and s != "" { eval(s, mode: "markup") } else { s }
}

#let render(content, fallback) = {
  if content == none or content == "" or content == () { fallback } else if type(content) == str {
    render-markup(content)
  } else { content }
}

#let coerce = render

#let reduceable(unknown, delimiter: ", ") = {
  if type(unknown) == array { unknown.join(delimiter) } else {
    unknown
  }
}
