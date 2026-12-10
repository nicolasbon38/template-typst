#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../macros.typ": *


#slide(title: [Relations artificielles], self => {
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
      L’étape précédente a produit un *petit nombre de relations réelles*.
    ],
    card[
      On utilise l’outil `fake_rels` de #cado pour générer suffisamment de relations artificielles.
    ],
    card[
      Cet outil extrapole un ensemble de relations synthétiques aux propriétés combinatoires et statistiques similaires.
    ],
  ))
})
