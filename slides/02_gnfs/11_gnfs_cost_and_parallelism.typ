#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/touying:0.7.4": utils
#import "10_gnfs_in_practice.typ": gnfs-pipeline

#slide(title: [Quelles sont les étapes difficiles ?], repeat: 7, self => {
  let uncover = utils.uncover.with(self: self)
  set align(top + center)
  set text(size: 21pt)

  v(2cm)
  table(
    columns:(auto, auto, auto),
    inset: (x: 10pt, y: 6pt),
    align: horizon,
    table.header(
      [], [*Coût*], [*Parallélisation*]
    ),
    [*Sélection polynomiale*],
    uncover("3-", emoji.face.concern),
    uncover("6-", emoji.face.beam),
    [*Criblage*],
    uncover("4-", emoji.face.shock),
    uncover("6-", emoji.face.beam),
    [*Filtrage*],
    uncover("2-", emoji.face.smile),
    uncover("5-", emoji.beach.umbrella),
    [*Algèbre linéaire*],
    uncover("3-", emoji.face.concern),
    uncover("7-", emoji.face.concern),
    [*Racine carrée*],
    uncover("2-", emoji.face.beam),
    uncover("5-", emoji.beach.umbrella),
  )

  v(1fr)
  let easy = rgb("#70bf83")
  let moderate = rgb("#f2c94c")
  let hard = rgb("#e76a63")
  uncover(7, gnfs-pipeline(6, stage-fills: (
    polyselect: moderate,
    sieving: hard,
    filtering: easy,
    linear-algebra: moderate,
    square-root: easy,
  )))
  v(0.5cm)
})
