#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox

#slide(title: [Enter sieving], self=> {
  propertybox([Congruences can be *combined*], [If $Q(x_1)Q(x_2) mod N equiv v^2$, then with $u=x_1x_2$, we have $ u^2 equiv v^2 mod N $])

  v(2em)

  questionbox([If we collect a large set $\{Q(x_i)\}$, how do we find a subset $cal(S)$ such that $product_(x_i in cal(S)) Q(x_i) mod n$ is a square?])
})
