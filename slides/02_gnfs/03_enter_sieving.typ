#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox

#slide(title: [Principe du criblage], self=> {
  propertybox([On peut *combiner* les congruences], [Si $Q(x_1)Q(x_2) mod N equiv v^2$, alors, en posant $u=x_1x_2$, on obtient $ u^2 equiv v^2 mod N $])

  v(2em)

  questionbox([If we collect a large set $\{Q(x_i)\}$, how do we find a subset $cal(S)$ such that $product_(x_i in cal(S)) Q(x_i) mod N$ is a square?])
})
