#import "../theme/touying/theme-crx.typ": slide

#slide(title: [Comparaison avec l'approche d'estimation basée sur la théorie de la complexité], self => {
  let ink = self.colors.primary-dark
  let highlight = self.colors.tertiary

  block(width: 68%, table(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    inset: (x: 18pt, y: 12pt),
    stroke: (bottom: 0.6pt + ink.transparentize(65%), rest: none),
    fill: (_, row) => {
      if row == 0 { ink }
      else if row == 3 { highlight.lighten(80%) }
      else if row == 1 { self.colors.primary-light.lighten(30%) }
    },
    table.header(
      text(fill: white)[*Estimation*],
      text(fill: white)[*Coût (années-CPU)*],
    ),
    [Théorique, optimiste], [$557 times 10^3$],
    [Théorique, conservatrice], [$30 times 10^3$],
    text(fill: highlight, weight: "bold")[RSA-Estimator],
    text(fill: highlight, weight: "bold")[$493 times 10^3$],
  ))
})
