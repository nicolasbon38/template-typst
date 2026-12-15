#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": alertbox

#import "@preview/touying:0.7.4": *


#slide(title: "Du quadratique à l’algébrique", self=> {
  [Au lieu d'utiliser $Q(x) = x^2 - N$, on utilise *deux* polynômes $f$ et $g$.]

  v(2em)

  [
    On crible pour trouver des $x$ tels que $f(x)$ ET $g(x)$ sont friables en même temps. On appelle cela une *relation*.
  ]

  v(2em)

  alertbox([$f$ et $g$ doivent partager une racine commune modulo $N$, ce qui n'est pas facile à trouver !])

})
