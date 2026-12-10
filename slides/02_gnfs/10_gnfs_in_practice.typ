#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/touying:0.7.4": utils
#import "@preview/cetz:0.5.3"

#let gnfs-pipeline(step, stage-fills: (:)) = cetz.canvas({
  import cetz.draw: content, line, rect

  let ink = rgb("#302923")
  let wire = 1.15pt + ink
  let mid = 1.85
  let fill-for(stage) = stage-fills.at(stage, default: rgb("#c9c8f4"))
  let connect(from, to) = line(from, to, stroke: wire)
  let arrow(from, to) = line(from, to, stroke: wire, mark: (end: ">"))
  let node(x, y, fill, half-size: 0.26) = rect(
    (x - half-size, y - half-size),
    (x + half-size, y + half-size),
    stroke: wire,
    fill: fill,
  )
  let caption(x, body) = content((x, 4.05), align(center, text(size: 16pt, fill: ink, body)))
  let fan(left, x, right, offsets, fill, half-size: 0.26) = {
    for offset in offsets {
      let y = mid + offset
      arrow((left, mid), (x - half-size, y))
      connect((x + half-size, y), (right, mid))
      node(x, y, fill, half-size: half-size)
    }
  }

  rect((0, 0), (24, 4.9), radius: 0.35, stroke: 0.8pt + gray, fill: rgb("#fcf8d7"))
  content((0.9, mid), text(fill: ink, $N$))

  if step >= 2 {
    caption(4.5, [Sélection\ polynomiale])
    connect((1.6, mid), (2.9, mid))
    fan(2.9, 4.5, 5.85, (-0.72, 0, 0.72), fill-for("polyselect"))
  }
  if step >= 3 {
    caption(9.0, [Criblage])
    connect((5.85, mid), (6.65, mid))
    fan(6.65, 9.0, 11.25, (-1.38, -0.69, 0, 0.69, 1.38), fill-for("sieving"))
  }
  if step >= 4 {
    caption(13.0, [Filtrage])
    arrow((11.25, mid), (12.74, mid))
    node(13.0, mid, fill-for("filtering"))
  }
  if step >= 5 {
    caption(16.6, [Algèbre\ linéaire])
    connect((13.26, mid), (14.6, mid))
    let x = 16.6
    let offset = 0.98
    let half-size = 0.45
    let inner-edge = offset - half-size
    fan(14.6, x, 18.6, (-offset, offset), fill-for("linear-algebra"), half-size: half-size)
    arrow((x - 0.15, mid - inner-edge), (x - 0.15, mid + inner-edge))
    arrow((x + 0.15, mid + inner-edge), (x + 0.15, mid - inner-edge))
  }
  if step >= 6 {
    caption(20.3, [Racine\ carrée])
    arrow((18.6, mid), (20.04, mid))
    node(20.3, mid, fill-for("square-root"))
    arrow((20.56, mid), (22.15, mid))
    content((23.05, mid), text(fill: ink, $p, q$))
  }
})

#slide(title: [Le GNFS en pratique], repeat: 6, self => {
  let uncover = utils.uncover.with(self: self)
  set align(top + left)
  set text(size: 20pt)
  set math.frac(style:"horizontal")
  v(2cm)
  uncover("2-")[
    / Sélection polynomiale : choisir les polynômes $f$ et $g$.
  ]
  uncover("3-")[
    / Criblage : collecter autant de couples $(a, b)$ que possible satisfaisant les deux conditions.
      - $a - b theta_f$ est friable dans $ZZ[X]/f$ #emoji.arrow.r.filled $F(a, b)$ est friable dans $ZZ$ *ET*
      - $a - b theta_g$ est friable dans $ZZ[X]/g$ #emoji.arrow.r.filled $b g(a / b)$ est friable dans $ZZ$.
  ]
  uncover("4-")[
    / Filtrage : éliminer les couples inutilisables, notamment les doublons et les singletons.
  ]
  uncover("5-")[
    / Algèbre linéaire : trouver un sous-ensemble de relations qui donne une relation quadratique.
  ]
  uncover("6-")[
    / Racine carrée : calculer les facteurs premiers.
  ]

  v(1fr)
  align(center, gnfs-pipeline(self.subslide))
  v(0.5cm)
})
