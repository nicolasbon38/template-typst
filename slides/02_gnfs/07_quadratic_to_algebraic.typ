#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/touying:0.7.4": *


#slide(title: "Quadratic to Algebraic", self=> {
  set math.frac(style:"horizontal")

  [Let $f in ZZ[X]$ be a polynomial of degree $d$ with an algebraic root $theta$.]

  $
    ZZ[theta] tilde.equiv ZZ[X]/f
  $

  v(2em)

  uncover("2-")[A root $m$ of $f$ modulo $N$ defines the following ring homomorphism.]

  uncover("2-")[$
    phi &: ZZ[theta] -> ZZ_N\
    & P(theta) mapsto P(m)
  $]
})
