#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/touying:0.7.4": utils


#slide(title: [GNFS in practice], repeat: 6, self => {
  let uncover = utils.uncover.with(self: self)
  set align(left)
  set math.frac(style:"horizontal")
  [Works in five steps:]
  v(1em)
  uncover("2-")[
    / Polynomial selection: Choose the polynomials $f$ and $g$.
  ]
  uncover("3-")[
    / Sieving: Collect as many pairs (a, b) such that
      - $a - b theta_f$ is smooth in $ZZ[X]/f$ #emoji.arrow.r.filled $b^d F(a / b)$ is smooth in $ZZ$ *AND*
      - $a - b theta_g$ is smooth in $ZZ[X]/g$ #emoji.arrow.r.filled $b G(a / b)$ is smooth in $ZZ$.
  ]
  uncover("4-")[
    / Filtering: Remove useless pairs: duplicates, singletons, ...
  ]
  uncover("5-")[
    / Linear algebra: Find a subset of relations that produces a quadratic relation.
  ]
  uncover("6-")[
    / Square root: Compute the prime factors.
  ]
})
