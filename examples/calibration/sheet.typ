// Outline sheet for checking printer alignment.
#import "../../presets.typ": preset

#let calibration(preset-name) = {
  let sheet = preset(preset-name)
  let count = sheet.columns * sheet.rows

  set page(paper: sheet.paper, margin: sheet.page-margin)
  set text(font: ("Comic Sans MS", "Comic Neue"), size: 9pt)

  grid(
    columns: (sheet.width,) * sheet.columns,
    rows: (sheet.height,) * sheet.rows,
    column-gutter: sheet.column-gutter,
    row-gutter: sheet.row-gutter,
    ..range(count).map(i => rect(
      width: 100%,
      height: 100%,
      stroke: 0.4pt + rgb("#888888"),
      inset: 2mm,
    )[
      #align(center + horizon)[
        #text(size: 14pt, weight: "bold")[#(i + 1)] \
        #sheet.name \
        #sheet.width × #sheet.height
      ]
    ]),
  )

  pagebreak()
  set page(paper: sheet.paper, margin: 20mm)
  align(center + horizon)[
    #text(size: 16pt, weight: "bold")[Calibration ruler] \
    #v(4mm)
    Print at 100% / Actual size. The line below must measure 100 mm. \
    #v(8mm)
    #line(length: 100mm, stroke: 0.8pt + black) \
    #text(size: 9pt)[100 mm]
  ]
}
