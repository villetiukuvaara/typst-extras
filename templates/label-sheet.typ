// Render a CSV or array of records onto a named label sheet.
#import "@preview/modern-mailmerge:0.1.0": mail-merge-labels
#import "../presets.typ": preset
#import "icon-text-label.typ": icon-text-label

#let label-sheet(
  data,
  preset-name: "avery-zweckform-3490",
  template: none,
  skip: 0,
  show-cut-lines: false,
  mark-size: auto,
) = {
  let sheet = preset(preset-name)
  let renderer = if template != none {
    template
  } else {
    let size = if mark-size == auto {
      if sheet.width > 80mm { 20mm } else { 16mm }
    } else {
      mark-size
    }
    record => icon-text-label(record, mark-size: size)
  }

  let records = if type(data) == str { csv(data, row-type: dictionary) } else { data }
  let padded = if skip > 0 {
    let blanks = range(skip).map(_ => (text: "", fill: "", mark: "", skip: "1"))
    blanks + records
  } else {
    records
  }

  mail-merge-labels(
    padded,
    renderer,
    preset: sheet,
    cell-padding: 0pt,
    show-cut-lines: show-cut-lines,
  )
}
