#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: [Improvement using modular arithmetic], self => {
  [If you find $(a, b)$ such that:]

  $ a^2 - b^2 equiv 0 mod N $

  [Then $gcd(N, a-b)$ gives a divisor of $N$ with probability $frac(1, 2)$.]

  v(1em)
  propertybox("Natural algorithm", [For $Q(x) = x^2 - N$, sample random values of $x$ until $Q(x) mod N$ is a square.])
})
