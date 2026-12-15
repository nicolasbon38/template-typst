#import "../../theme/touying/theme-crx.typ": slide

#slide(title: [Coût des derniers records de factorisation], self => {
  let records = csv("../../assets/data/cpu_years.csv").slice(1)
  let ink = self.colors.primary-dark
  let border = 1.25pt + ink

  table(
    columns: (auto, auto, auto),
    align: (center, center, center),
    inset: (x: 1.15em, y: 0.6em),
    stroke: (bottom: 0.6pt + ink.transparentize(65%)),
    fill: (_, row) => if row == 0 { ink } else if calc.rem(row, 2) == 1 {
      self.colors.primary-light.lighten(30%)
    },
    table.header(
      text(fill: white, weight: "bold")[Année],
      text(fill: white, weight: "bold")[Taille (bits)],
      text(fill: white, weight: "bold")[Coût],
    ),
    table.hline(y: 0, stroke: border),
    table.hline(y: records.len() + 1, stroke: border),
    table.vline(x: 0, stroke: border),
    table.vline(x: 3, stroke: border),
    ..records.map(((year,bits, cost)) => {
      let (amount, unit) = cost.split(" ")
      let unit-color = if unit.starts-with("GPU") { self.colors.tertiary } else { ink }
      (
        text(year),
        text(bits),
        text(fill: unit-color, weight: "bold", [#amount.replace(".", ",") #unit]),
      )
    }).flatten(),

  )
})
