// IEEE 830-1998 SRS Template — Configuration Loader
// Depends on: _UTILS.typ (load-config), _DEPENDENCIES.typ (apa7ish)

#import "_UTILS.typ": *
#import "dependencies/apa7-ish/src/apa7ish.typ": *

#let CONFIG = (
  COVER: load-config("1-COVER.toml"),
  TABLE_OF_CONTENTS: load-config("2-TABLE_OF_CONTENTS.toml"),
  INTRODUCTION: load-config("3-INTRODUCTION.toml"),
  DESCRIPTION: load-config("4-DESCRIPTION.toml"),
  INTERFACES: load-config("5-INTERFACES.toml"),
  SYSTEM_FEATURES: load-config("6-SYSTEM_FEATURES.toml"),
  REQUIREMENTS: load-config("7-REQUIREMENTS.toml"),
  EXTRANEOUS_CONSTRAINTS: load-config("8-EXTRANEOUS_CONSTRAINTS.toml"),
  GLOSSARY: load-config("9-GLOSSARY.toml"),
  ANALYSIS_MODELS: load-config("10-ANALYSIS_MODELS.toml"),
  TO_BE_DETERMINED: load-config("11-TO_BE_DETERMINED.toml"),
  RUBRIC: load-config("12-RUBRIC.toml"),
  THEME: load-theme("00-THEME.toml"),
  METADATA: load-config("0-METADATA.toml"),
)
