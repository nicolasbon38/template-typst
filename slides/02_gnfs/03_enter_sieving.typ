#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox

#slide(title: [Principe du criblage], self=> {
  propertybox([On peut *combiner* les congruences], [Si $Q(x_1)Q(x_2) mod N equiv v^2$, alors, en posant $u=x_1x_2$, on obtient $ u^2 equiv v^2 mod N $])

  v(2em)

  questionbox([Si l’on collecte un grand ensemble $\{Q(x_i)\}$, comment trouver un sous-ensemble $cal(S)$ tel que $product_(x_i in cal(S)) Q(x_i) mod n$ soit un carré ?])
})
