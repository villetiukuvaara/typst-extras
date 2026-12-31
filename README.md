# typst-extras

Typst templates, sheet presets, fonts, vendored packages, and example assets for print-ready PDFs. The usual job is an Avery Zweckform label sheet.

This repo does not include the Typst compiler. Compile with a local `typst` binary.

## Layout

```
presets.typ                 Avery Zweckform 3490 and 4781 measurements
templates/label-sheet.typ   CSV or array of records onto a named sheet
templates/icon-text-label.typ
                            Default label: mark on the left, text box on the right
packages/preview/           Vendored Typst packages (modern-mailmerge, tiaoma)
fonts/                      Comic Neue Regular and Bold
examples/meal-labels/       Worked 3490 sheet with CSV, images, and QR marks
examples/calibration/       Alignment sheets for 3490 and 4781
examples/arbitrary-label.typ
                            Custom label content on a 3490 sheet
```

On Hermes, keep a checkout at `/opt/data/profiles/zeus/typst-extras`.

## Compile

Always set `--root` to the checkout so root-relative paths such as `/templates/label-sheet.typ` and `/examples/meal-labels/assets/drumstick.png` resolve. Point `--package-path` at the vendored packages so compiles do not need the network.

```sh
ROOT=/opt/data/profiles/zeus/typst-extras
OUT=/opt/data/profiles/zeus/cache/scratch

typst compile \
  --root "$ROOT" \
  --package-path "$ROOT/packages" \
  --font-path "$ROOT/fonts" \
  --font-path /usr/local/share/fonts/host \
  "$ROOT/examples/meal-labels/labels.typ" \
  "$OUT/meal-labels.pdf"

typst compile \
  --root "$ROOT" \
  --package-path "$ROOT/packages" \
  --font-path "$ROOT/fonts" \
  --font-path /usr/local/share/fonts/host \
  --format png \
  "$ROOT/examples/meal-labels/labels.typ" \
  "$OUT/meal-labels.page1.png"
```

`--font-path /usr/local/share/fonts/host` is the Hermes mount of the Mac Supplemental fonts, including Comic Sans MS. If that directory is missing, Comic Neue from `fonts/` is the fallback.

Write job files under the agent workspace, not back into the checkout, unless you are editing the templates themselves.

## Label CSV

`examples/meal-labels/labels.typ` reads `labels.csv` from the same directory. Columns:

| Column | Meaning |
| --- | --- |
| `text` | Label text. Newlines are allowed. |
| `fill` | Rounded box colour, e.g. `#FFFD78`. Default `#FFFD78`. Use `#D9D9D9` for the grey leftover style. |
| `mark` | `qr:payload`, a root-relative image path such as `/examples/meal-labels/assets/drumstick.png`, or `stack:path1\|path2` |
| `font` | Optional font name |
| `text_color` | Optional text colour |
| `text_size` | Optional size in pt |

`skip` on `label-sheet` leaves that many leading cells empty. Count from the top-left, left to right.

A custom template is any Typst content that fits one cell. See `examples/arbitrary-label.typ`. To keep the sheet geometry, import `label-sheet` and pass `template`.

QR codes come from the vendored `tiaoma` package (`#import "@preview/tiaoma:0.4.0": qrcode`). Prefer `qr:payload` in the CSV over a guessed package name.

The default label draws the mark to the left of the coloured text box. If the QR must sit inside the die-cut sticker, write a custom cell template.

## Sheet presets

Defined in `presets.typ`. Aliases `3490` and `4781` work as well as the full names.

- **Avery Zweckform 3490**: A4, 70 × 36 mm, 3 columns × 8 rows, 24 labels, top/bottom margin 4.5 mm, left/right margin 0 mm
- **Avery Zweckform 4781**: A4, 97 × 42.3 mm, 2 columns × 6 rows, 12 labels, top/bottom margin 21.6 mm, left/right margin 8 mm

Print at **100% / Actual size**, not “Fit to page”. First print `examples/calibration/3490.typ` or `4781.typ` on plain paper and hold it against a label sheet. The 100 mm ruler on page 2 must measure 100 mm.
