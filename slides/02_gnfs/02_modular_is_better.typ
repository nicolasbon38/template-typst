#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: [Apport de l’arithmétique modulaire], self => {
  [Supposons que l’on trouve $(a, b)$ tel que]

  $ a^2 - b^2 equiv 0 mod N $

  [Alors $gcd(N, a-b)$ donne un diviseur de $N$ avec une probabilité de $frac(1, 2)$.]

  v(1em)
  propertybox("Algorithme naturel", [Pour $Q(x) = x^2 - N$, tirer des valeurs de $x$ au hasard jusqu’à ce que $Q(x) mod N$ soit un carré.])
})
