#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/touying:0.7.4": utils

#slide(title: [What exactly is hard in this?], repeat: 7, self => {
  let uncover = utils.uncover.with(self: self)

  table(
    columns:(auto, auto, auto),
    inset:10pt,
    align: horizon,
    table.header(
      [], [*Cost*], [*Parallelizability*]
    ),
    [*Polyselect*],
    uncover("3-", emoji.face.concern),
    uncover("6-", emoji.face.beam),
    [*Sieving*],
    uncover("4-", emoji.face.shock),
    uncover("6-", emoji.face.beam),
    [*Filtering*],
    uncover("2-", emoji.face.smile),
    uncover("5-", emoji.beach.umbrella),
    [*Linear Algebra*],
    uncover("3-", emoji.face.concern),
    uncover("7-", emoji.face.concern),
    [*Square Root*],
    uncover("2-", emoji.face.beam),
    uncover("5-", emoji.beach.umbrella),
  )
})
