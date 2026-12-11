#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": alertbox
#import "@preview/touying:0.7.4": utils

#slide(title: [Algebraic Hurdles], repeat: 4, self => {
  let uncover = utils.uncover.with(self: self)
  set align(left)
  uncover("1-")[
   - Unique factorization may fail in $ZZ[theta]$ #emoji.arrow.r.filled *Ideals* factor uniquely.
  ]
  uncover("2-")[
   - To test an ideal for smoothness #emoji.arrow.r.filled use its *norm*.
  ]
  uncover("3-")[
    - In practice, we use a *second* polynomial $g$ of degree 1 for the other side. $f$ and $g$ should share a root $m$ modulo $N$.
  ]
  set align(center)
  uncover("4-")[
    #alertbox([In practice, we sieve pairs $(a, b) in ZZ^2$ and check both conditions.
      - $a-b theta_0$ is smooth in $ZZ[theta_0]$ #emoji.arrow.r.filled $b g(a/b)$ is smooth in $ZZ$
      - $a-b theta_1$ is smooth in $ZZ[theta_1]$ #emoji.arrow.r.filled $F(a,b)$ is smooth in $ZZ$
    ])
  #text(weight:"light")[$F(x, y) = y^d f(x/y)$ is the *_homogenization_* of $f$.]
  ]
})
