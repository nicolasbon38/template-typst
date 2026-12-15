#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox
#import "@preview/touying:0.7.4": utils

#slide(title: [Principe du criblage], repeat: 5, self => {
  let uncover = utils.uncover.with(self: self, cover-fn: hide)
  let decomposition = uncover.with("3-")
  let alternatives = utils.alternatives.with(self: self)

  v(0.6em)
  questionbox([Quels sont les facteurs premiers de 2041 ?])

  uncover("2-", {
    set text(size: 20pt)
    grid(
      columns: (auto, auto, auto),
      column-gutter: 20pt,
      gutter:8pt,
      fill: (_, row) => if self.subslide >= 4 and row in (1, 2, 4, 6) {
        self.colors.tertiary.transparentize(78%)
      },
      [$x$], [$Q(x) mod N$], decomposition[$"Décomposition"$],
      [$46^2$], [$75$], decomposition[$3 times 5^2$],
      [$47^2$], [$168$], decomposition[$2^3 times 3 times 7$],
      [$48^2$], [$263$], decomposition[$263 space "(premier)"$],
      [$49^2$], [$360$], decomposition[$2^3 times 3^2 times 5$],
      [$50^2$], [$459$], decomposition[$3^3 times 17$],
      [$51^2$], [$560$], decomposition[$2^4 times 5 times 7$],
    )
  })


  let callout = alternatives(start: 4)[
    #propertybox([On peut *combiner* les lignes!], [$ Q(46) times Q(47) times Q(49) times Q(51) = 2^10 times 3^4 times 5^4 times 7^2 = (2^5 times 3^2 times 5^2 times 7) ^2$])
  ][

    #questionbox([Comment trouver les lignes qui donnent un carré une fois combinée?])
  ]

  block(width: 100%, height: 3cm, align(top + center, callout))
})
