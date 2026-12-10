#import "../../theme/touying/theme-crx.typ": slide
#import "@preview/touying:0.7.4": *


#slide(title: "Du quadratique à l’algébrique", self=> {
  set math.frac(style:"horizontal")

  [Soit $f in ZZ[X]$ un polynôme de degré $d$ de racine algébrique $theta$.]

  $
    ZZ[theta] tilde.equiv ZZ[X]/f
  $

  v(2em)

  uncover("2-")[Une racine $m$ de $f$ modulo $N$ définit le morphisme d’anneaux suivant.]

  uncover("2-")[$
    phi &: ZZ[theta] -> ZZ_N\
    & P(theta) mapsto P(m)
  $]
})
