#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/lilaq:0.6.0" as lq

#slide(title: [Historique des records de factorisation], self => {
  let records = csv("../../assets/data/records_data.csv").slice(1)
    .sorted(key: row => row.at(0))
  let dates = records.map(row => {
    let (date, time) = row.at(0).split(" ")
    let (year, month, day) = date.split("-").map(int)
    let (hour, minute) = time.split(":").map(int)
    datetime(year: year, month: month, day: day, hour: hour, minute: minute, second: 0)
  })
  let bits = records.map(row => int(row.at(1)))

  block[
    #set text(size: 17pt)
    #lq.diagram(
      width: 82%,
      height: 9cm,
      xlabel: [Année],
      ylabel: [Taille en bits],
      xaxis: (format-ticks: lq.tick-format.datetime.with(format: "[year]")),
      lq.plot(dates, bits, color: self.colors.primary-dark, stroke: 2pt, mark: "o", mark-size: 6pt),
    )
  ]
})
