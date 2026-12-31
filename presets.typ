// Named Avery Zweckform sheet presets.
// Measurements are the published A4 values for each product code.

#let avery-zweckform-3490 = (
  name: "avery-zweckform-3490",
  paper: "a4",
  columns: 3,
  rows: 8,
  width: 70mm,
  height: 36mm,
  column-gutter: 0mm,
  row-gutter: 0mm,
  page-margin: (top: 4.5mm, bottom: 4.5mm, left: 0mm, right: 0mm),
  cell-padding: 0pt,
)

#let avery-zweckform-4781 = (
  name: "avery-zweckform-4781",
  paper: "a4",
  columns: 2,
  rows: 6,
  width: 97mm,
  height: 42.3mm,
  column-gutter: 0mm,
  row-gutter: 0mm,
  page-margin: (top: 21.6mm, bottom: 21.6mm, left: 8mm, right: 8mm),
  cell-padding: 0pt,
)

#let presets = (
  "avery-zweckform-3490": avery-zweckform-3490,
  "3490": avery-zweckform-3490,
  "avery-zweckform-4781": avery-zweckform-4781,
  "4781": avery-zweckform-4781,
)

#let preset(name) = {
  let key = lower(str(name))
  if key not in presets {
    panic("unknown label preset: " + str(name) + ". Use avery-zweckform-3490 or avery-zweckform-4781.")
  }
  presets.at(key)
}
