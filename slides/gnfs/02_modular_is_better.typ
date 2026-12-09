#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: [Improvement using modular arithmetic], self => {
  [If you find $(a, b)$ such that:]

  $ a^2 - b^2 equiv 0 mod N $

  [Then with probability $frac(1, 2)$, $gcd(n, a-b)$ outputs a divisor of $N$.]

  v(1em)
  propertybox("Natural algorithm", [for $Q(x) = x^2 - N$, sample random $x$ until $Q(x) mod N$ is a square.])
})
