#import "../../../theme/touying/theme-crx.typ": slide
#import "@preview/cetz:0.5.3"

#slide(title: [Comment l’allongement réduit la lognorme], repeat: 2, self => {
  let accent = self.colors.primary-dark
  let show-profile = self.subslide >= 2
  let chart = cetz.canvas({
    import cetz.draw: content, line, rect

    let positions = (1.3, 3.5, 5.7, 7.9)
    let heights = if show-profile { (4.2, 3.0, 1.8, 0.6) } else { (2.4,) * 4 }
    let labels = ($c_0$, $c_1$, $c_2$, $c_3$)

    for (index, x) in positions.enumerate() {
      let height = heights.at(index)
      rect(
        (x - 0.68, 0), (x + 0.68, height),
        fill: self.colors.primary.transparentize(45%),
        stroke: 0.8pt + accent,
      )
      content((x, -0.3), labels.at(index))
    }

    line((0, 0), (9.1, 0), stroke: 0.8pt + accent)
    line((0, 0), (0, 4.65), stroke: 0.8pt + accent)
    content((0, 4.88), [Logarithme de la valeur absolue], anchor: "west")


    if show-profile {
      line(
        (positions.first(), heights.first()),
        (positions.last(), heights.last()),
        stroke: (paint: accent, thickness: 1.2pt, dash: "dashed"),
      )
      content((5.5, 3.85), [Pente $-log s$])
    }
  })

  block(width: 86%)[
    #set text(size: 20pt)
    #v(0.7em)
    #if show-profile [*Coefficients initiaux* : les coefficients de bas degré sont plus grands.] else [
      *Objectif après allongement* : équilibrer les coefficients effectifs.
    ]

    #v(0.45em)
    #chart
    #v(0.45em)

    L’allongement donne plus de poids aux termes de haut degré et peut réduire la lognorme
    *à aire de criblage constante*.
  ]
})
