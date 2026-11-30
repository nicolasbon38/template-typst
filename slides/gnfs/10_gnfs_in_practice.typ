#import "../../theme/touying/theme-crx.typ": slide

#slide(title: [GNFS in practice], self =>{
  set align(left)
  set math.frac(style:"horizontal")
  [Works in five steps:]
  v(1em)
  [
    / Polynomial selection: Choose the polynomials $f$ and $g$.
    / Sieving: Collect as many pairs (a, b) such that
      - $a - b theta_f$ is smooth in $ZZ[X]/f$ #emoji.arrow.r.filled $b^d F(a / b)$ is smooth in $ZZ$ *AND*
      - $a - b theta_g$ is smooth in $ZZ[X]/g$ #emoji.arrow.r.filled $b G(a / b)$ is smooth in $ZZ$.
    / Filtering: Remove useless pairs: duplicates, singletons, ...
    / Linear algebra: Find a subset of relations that produces a quadratic relation.
    / Square root: Compute the prime factors.
  ]
})
