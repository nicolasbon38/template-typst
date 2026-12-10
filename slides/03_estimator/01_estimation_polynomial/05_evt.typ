#import "../../../theme/touying/theme-crx.typ": slide
#import "@preview/cetz:0.5.3"

#slide(title: [Meilleure lognorme et théorie des valeurs extrêmes], self => {
  let axis-color = self.colors.primary-dark
  let tail-color = self.colors.primary
  let bin-width = 0.1
  let start = 61

  // Synthetic counts approximate the shape of the reference histogram.
  let counts = range(135).map(i => {
    let midpoint = start + (i + 0.5) * bin-width
    let offset = midpoint - 66.35
    let spread = if offset < 0 { 0.95 } else { 0.47 }
    let peak = 2480 * calc.exp(-0.5 * (offset / spread) * (offset / spread))
    let variation = 1 + 0.10 * calc.sin(i * 127deg) + 0.05 * calc.sin(i * 71deg)
    let background = if offset > 0 { 12 * calc.exp(-offset / 3) } else { 0 }
    peak * variation + background
  })

  let chart = cetz.canvas({
    import cetz.draw: content, line, rect

    let x(value) = (value - start) * 1.05
    let y(count) = count / 440
    let remaining = 0.1 * counts.sum()
    let cutoff = start

    // Split the boundary bin proportionally to mark the lowest 10% by mass.
    for (i, count) in counts.enumerate() {
      let left = start + i * bin-width
      let right = left + bin-width
      let height = y(count)
      let highlighted = calc.min(count, remaining)
      let split = left + bin-width * highlighted / count

      if highlighted > 0 {
        rect((x(left), 0), (x(split), height), fill: tail-color, stroke: none)
        remaining -= highlighted
        cutoff = split
      }
      if split < right {
        rect((x(split), 0), (x(right), height), fill: self.colors.secondary, stroke: none)
      }
    }

    line((0, 0), (x(74.5), 0), stroke: 0.8pt + axis-color)
    line((0, 0), (0, y(3000)), stroke: 0.8pt + axis-color)
    for tick in range(62, 75, step: 2) {
      line((x(tick), 0), (x(tick), -0.12), stroke: 0.6pt + axis-color)
      content((x(tick), -0.34), str(tick))
    }
    for count in range(0, 3000, step: 500) {
      line((0, y(count)), (-0.12, y(count)), stroke: 0.6pt + axis-color)
      content((-0.25, y(count)), str(count), anchor: "east")
    }
    content((x(67.75), -1.02), [Lognorme optimisée])
    content((-2, y(1500)), [Effectif], angle: 90deg)

    line(
      (x(cutoff), 0), (x(cutoff), y(1800)),
      stroke: (paint: axis-color, thickness: 1pt, dash: "dashed"),
    )
    content((x(cutoff) - 0.2, y(1900)), [*10 % inférieurs*], anchor: "east")
  })

  set text(size: 16pt)
  grid(
    columns: (3fr, 2fr),
    column-gutter: 1em,
    align: center + horizon,
    stack(spacing: 0.35em, chart, text(size: 12pt)[Distribution illustrative]),
    [On peut approcher la queue gauche de toute distribution par une *loi de Pareto généralisée*.
      $ G_{gamma, sigma}(x) = 1 - (1 + gamma x/sigma)^(-1 / sigma) $
      On ajuste cette loi aux données expérimentales pour prédire le minimum d’un échantillon de la taille attendue.
    ]

  )
})
