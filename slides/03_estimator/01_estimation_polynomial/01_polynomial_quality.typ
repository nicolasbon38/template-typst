#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox

#slide(title:[How to tell "how good" a polynomial pair is?], self => {
  [A "good" pair is a pair that produces many smooth relations]

  propertybox([Size property], [Good polynomials $f$ have small norm])

  propertybox([Root property], [Good polynomials $f$ have many of roots modulo small primes $p$])
})




#slide(title:[Two metrics to minimize], self => {
  propertybox([Lognorm], [$ L(f) = min_(s in RR^+)(1/2 log(integral_(cal(A)) F^2(x sqrt(s), y / sqrt(s)) dif x dif y)) $])

  [$s$ is called the _skewness_ of the polynomial]

  propertybox([$alpha$-value], [$ alpha(f) = sum_(p op("prime"))^(infinity) (1 / (p-1) - frac(p q_p, p^2-1)) log p $ where $q_p$ is the number of roots of $f$ modulo $p$.])

})
