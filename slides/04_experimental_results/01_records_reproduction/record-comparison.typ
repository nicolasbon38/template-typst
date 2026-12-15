#let record-comparison(self, first, second, unit: "chiffres", headers: ([*Record*], [*Estimation*])) = {
  let ink = self.colors.primary-dark
  let results(size, relations, matrix, cost) = table(
    columns: (1fr,) + (auto,) * headers.len(),
    align: (left + horizon,) + (right + horizon,) * headers.len(),
    inset: (x: 10pt, y: 9pt),
    stroke: (bottom: 0.6pt + ink.transparentize(65%), rest: none),
    fill: (_, row) => {
      if row == 0 { ink }
      else if row == 1 or row == 3 { self.colors.primary-light.lighten(30%) }
    },
    table.header(
      table.cell(colspan: 1 + headers.len(), align: left)[
        #text(fill: white, size: 21pt)[*RSA-#size* · #size #unit]
      ],
      [], ..headers,
    ),
    [Relations uniques], ..relations,
    [Taille de la matrice], ..matrix,
    [Coût (années-CPU)], ..cost,
  )

  block(width: 94%)[
    #set text(size: 17pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 0.9em,
      align: top,
      results(..first),
      results(..second),
    )
  ]
}
