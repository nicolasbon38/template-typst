#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox


#slide(title: [Estimation of the best $alpha$-value],   self => {
  [
    Root optimization is achieved by *rotating* the pair $(f, g)$:
    $ f_op("rot")(x) = f(x) + lambda(x) dot g(x) $
  ]
  v(2em)

  propertybox([Prediction of $alpha$],
    [We developed a model that predicts the space of possible values of $lambda$ given the predicted lognorm.
  ])


})
