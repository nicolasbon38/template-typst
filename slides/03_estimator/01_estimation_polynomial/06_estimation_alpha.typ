#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox


#slide(title: [Estimation de la meilleure valeur de $alpha$],   self => {
  [
    L’optimisation des racines se fait par *rotation* de la paire $(f, g)$.
    $ f_op("rot")(x) = f(x) + lambda(x) dot g(x) $
  ]
  v(2em)

  propertybox([Prédiction de $alpha$],
    [Notre modèle prédit l’ensemble des valeurs possibles de $lambda$ à partir de la lognorme prédite.
  ])


})
