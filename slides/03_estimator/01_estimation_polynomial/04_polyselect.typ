#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox
#import "@preview/touying:0.7.4": utils


#slide(title: [Polyselect outline], repeat: 5, self => {
  let uncover = utils.uncover.with(self: self)
  set align(left)
  [Given $N$, a degree $d$ and a search space $[a_d^{(min)}, a_d^{(max)}]$:]
  parbreak()
  uncover("2-")[
    / Candidate generation: Go through all $a_d$ and generate candidate polynomials,
  ]
  uncover("3-")[
    / Size optimization: Refine each candidate to improve their lognorm (*Cheap*),
  ]
  uncover("4-")[
    / Root optimization: Refine *the most promising* candidates to improve their root property (*Expensive*)
  ]

  set align(center)

  uncover("5-")[
    #propertybox([Estimation Strategy], [The estimator generates a *subset* of size-optimized polynomials and uses statistical techniques to predict the best lognorm and the best $alpha$-value that would have been produced by the full run.])
  ]


})
