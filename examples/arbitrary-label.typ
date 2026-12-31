// Escape hatch: any Typst content can be a label.
#import "@preview/modern-mailmerge:0.1.0": mail-merge-labels
#import "../presets.typ": avery-zweckform-3490

#mail-merge-labels(
  (
    (title: "Freezer", body: "Batch 12"),
    (title: "Pantry", body: "Rice"),
  ),
  record => [
    #set align(center + horizon)
    #text(size: 14pt, weight: "bold")[#record.title] \
    #text(size: 10pt)[#record.body]
  ],
  preset: avery-zweckform-3490,
  cell-padding: 2mm,
  show-cut-lines: true,
)
