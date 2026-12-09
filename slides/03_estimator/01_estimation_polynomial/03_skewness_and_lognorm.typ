#import "../../../theme/touying/theme-crx.typ": slide
#import "@preview/cetz:0.5.3"

#slide(title: [How skewness lowers the lognorm], repeat: 2, self => {
  let accent = self.colors.primary-dark
  let skewed = self.subslide >= 2
  let chart = cetz.canvas({
    import cetz.draw: content, line, rect

    let positions = (1.3, 3.5, 5.7, 7.9)
    let heights = if skewed { (0.6, 1.8, 3.0, 4.2) } else { (2.4,) * 4 }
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
    content((0, 4.88), [Log weight], anchor: "west")


    if skewed {
      line(
        (positions.first(), heights.first()),
        (positions.last(), heights.last()),
        stroke: (paint: accent, thickness: 1.2pt, dash: "dashed"),
      )
      content((4.7, 3.85), [Slope $log s$])
    }
  })

  block(width: 86%)[
    #set text(size: 20pt)
    #v(0.7em)
    #if skewed [*After skewing:* higher degrees get more weight.] else [
      *Before skewing:* every degree gets the same weight.
    ]

    #v(0.45em)
    #chart
    #v(0.45em)

    #if skewed [All the terms are balanced: this reduces the lognorm *while keeping the sieving area constant*.] else [The term of degree 3 dominates in the lognorm expression.]
  ]
})
