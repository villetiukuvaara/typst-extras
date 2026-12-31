// One label: optional mark on the left, rounded text box on the right.
#import "@preview/tiaoma:0.4.0": qrcode

#let default-font = ("Comic Sans MS", "Comic Neue")

#let parse-color(value, fallback) = {
  if value == none or value == "" { fallback }
  else if type(value) == color { value }
  else { rgb(str(value)) }
}

#let asset-path(path) = {
  let value = str(path).trim()
  if value.starts-with("/") { value } else { "/" + value }
}

#let render-mark(mark, size: 16mm) = {
  let value = if mark == none { "" } else { str(mark).trim() }
  if value == "" {
    none
  } else if value.starts-with("qr:") {
    qrcode(value.slice(3), width: size)
  } else if value.starts-with("stack:") {
    let paths = value.slice(6).split("|").map(p => asset-path(p)).filter(p => p != "/")
    stack(
      dir: ttb,
      spacing: 1.2mm,
      ..paths.map(path => image(path, width: size, fit: "contain")),
    )
  } else {
    image(asset-path(value), width: size, fit: "contain")
  }
}

#let icon-text-label(
  record,
  mark-size: 16mm,
  box-radius: 3.2mm,
  inset: 1.6mm,
  font: default-font,
) = {
  if str(record.at("skip", default: "")).trim() == "1" {
    return box(width: 100%, height: 100%)[]
  }
  let text-value = str(record.at("text", default: "")).trim()
  let fill = parse-color(record.at("fill", default: ""), rgb("#FFFD78"))
  let text-fill = parse-color(record.at("text_color", default: record.at("text-color", default: "")), black)
  let font-name = {
    let custom = str(record.at("font", default: "")).trim()
    if custom == "" { font } else { (custom,) + font }
  }
  let size = {
    let custom = str(record.at("text_size", default: record.at("text-size", default: ""))).trim()
    if custom == "" { 13pt } else { float(custom) * 1pt }
  }
  let mark = render-mark(record.at("mark", default: ""), size: mark-size)

  box(width: 100%, height: 100%, inset: inset)[
    #grid(
      columns: (mark-size + 1.4mm, 1fr),
      column-gutter: 1.2mm,
      align: horizon,
      align(center + horizon)[
        #if mark != none { mark }
      ],
      box(
        width: 100%,
        height: 100%,
        fill: fill,
        radius: box-radius,
        inset: (x: 2.2mm, y: 1.6mm),
      )[
        #set align(center + horizon)
        #set text(font: font-name, size: size, fill: text-fill, hyphenate: false)
        #set par(leading: 0.45em, justify: false)
        #text-value
      ],
    )
  ]
}
