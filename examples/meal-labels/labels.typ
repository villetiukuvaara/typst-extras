#import "../../templates/label-sheet.typ": label-sheet

#label-sheet(
  csv("labels.csv", row-type: dictionary),
  preset-name: "avery-zweckform-3490",
)
