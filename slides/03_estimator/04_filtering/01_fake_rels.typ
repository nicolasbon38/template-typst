#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../macros.typ": *


#slide(title: [Fake Relations], self => {
  let card(body) = block(
    width: 100%,
    inset: (x: 18pt, y: 13pt),
    stroke: (left: 3pt + self.colors.primary),
    fill: self.colors.primary-light.lighten(25%),
    align(left, body),
  )

  block(width: 86%, stack(
    spacing: 0.7em,
    card[
      The previous step has produced a *small number of genuine relations*.
    ],
    card[
      We use the `fake_rels` tool in #cado to generate enough fake relations.
    ],
    card[
      This program extrapolates a synthetic set of relations with similar combinatorial and statistical properties.
    ],
  ))
})
