#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(self=> {

  propertybox([*Observation*], [Dans la décomposition en facteurs premiers de $x^2$, tous les exposants sont *pairs* : $ x^2 = product_i p_i^(bold(2)e_i) $])

  let primes = (2, 3, 5, 7)

  grid(
    columns: 6,
    inset: 0.5em,
    ..range(1, 6).map(x => grid.vline(x: x, stroke: 0.5pt)),
    grid.hline(y: 1, stroke: 0.5pt),
    [], ..primes.map(p => $#p$), $dots$,
    ..range(1, 4).map(i => (
      $Q(x_#i)$, ..primes.map(p => $e_(#i, #p)$), $dots$,
    )).flatten(),
    [], ..range(4).map(i => emoji.arrow.b.filled), [],
    $"produit" -> "somme"$, ..range(4).map(i => $0 mod 2$), [$dots$],
  )
})
