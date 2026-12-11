#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": alertbox
#import "@preview/touying:0.7.4": utils

#slide(title: [Difficultés algébriques], repeat: 4, self => {
  let uncover = utils.uncover.with(self: self)
  set align(left)
  uncover("1-")[
   - La factorisation dans $ZZ[theta]$ peut ne pas être unique #emoji.arrow.r.filled elle l’est pour les *idéaux*.
  ]
  uncover("2-")[
   - Pour tester la friabilité d’un idéal #emoji.arrow.r.filled on utilise sa *norme*.
  ]
  uncover("3-")[
    - In practice, we use a *second* polynomial $g$ of degree 1 for the other side. $f$ and $g$ should share a root $m$ modulo $N$.
  ]
  set align(center)
  uncover("4-")[
    #alertbox([En pratique, on crible les couples $(a, b) in ZZ^2$ et on vérifie les deux conditions suivantes.
      - $a-b theta_0$ est friable dans $ZZ[theta_0]$ #emoji.arrow.r.filled $b g(a/b)$ est friable dans $ZZ$
      - $a-b theta_1$ est friable dans $ZZ[theta_1]$ #emoji.arrow.r.filled $F(a,b)$ est friable dans $ZZ$
    ])
  #text(weight:"light")[$F(x, y) = y^d f(x/y)$ est l’*_homogénéisé_* de $f$.]
  ]
})
