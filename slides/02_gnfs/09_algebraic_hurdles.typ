#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": alertbox
#import "@preview/touying:0.7.4": uncover

#slide(title: [Algebraic Hurdles], self => {
  set align(left)
  [
   - Unique factorization may not exist in $ZZ[theta]$ #emoji.arrow.r.filled but it exists for *ideals*
   - Smoothness does not have any sense for the ideals #emoji.arrow.r.filled we map to the *norm* of the ideal.
   - In practice we use a *second* polynomial $g$ of degree 1 for the other side
  ]

  set align(center)


  uncover("2-")[
    #alertbox([In practice: we sieve $(a, b) in ZZ^2$ and check if:
      - $a-b alpha_0$ is smooth in $ZZ[alpha_0]$ #emoji.arrow.r.filled $b G(a/b)$ is smooth in $ZZ$
      - $a-b alpha_1$ is smooth in $ZZ[alpha_1]$ #emoji.arrow.r.filled $b^d F(a/b)$ is smooth in $ZZ$
    ])
  ]


  text(weight:"light")[$F$ is the *_homogeneized_* version of $f$:  $F(x, y) = 1/y^d f(x/y)$ ]
})
