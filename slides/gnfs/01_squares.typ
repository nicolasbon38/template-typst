#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox

#slide(title: [Warm-up], self => {
  questionbox("Factor 8051")

  $ 8051 &= 8100 - 49\
    &= 90^2 - 7^2\
    &= (90-7) times (90+7)\
    &= 83 times 97
  $

  propertybox("Fermat's trick", "A difference of squares *always* gives a factorization")
})


#slide(title: [Modular is better], self => {
  [If you find $(a, b)$ such that:]

  $ a^2 - b^2 equiv 0 mod N $

  [Then with probability $frac(1, 2)$, $gcd(n, a-b)$ outputs a divisor of $N$.]

  v(1em)
  propertybox("Natural algorithm", [for $Q(x) = x^2 - N$, sample random $x$ until $Q(x) mod N$ is a square.])
})

#slide(title: [Enter sieving], self=> {
  propertybox([Congruences can be *combined*], [If $Q(x_1)Q(x_2) mod N equiv v^2$, then with $u=x_1x_2$, we have $ u^2 equiv v^2 mod N $])

  v(2em)

  questionbox([If we collect a large set $\{Q(x_i)\}$, how do we find a subset $cal(S)$ such that $product_(x_i in cal(S)) Q(x_i) mod n$ is a square?])
})


#slide(title: "Smooth numbers", {

  [A number $x$ is *B-smooth* if all its prime factors are smaller than $B$.]

  v(2em)

  [*We are only interested in $x_i$ such that $Q(x_i)$ is smooth*]

})



#slide(self=> {

  propertybox([*Observation*], [In the prime decomposition of $x^2$, all the exponents are *even*: $ x^2 = product_i p_i^(bold(2)e_i) $])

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
    $product -> sum$, ..range(4).map(i => $0 mod 2$), [$dots$],
  )
})



#slide(title: "Linear Algebra", self=> {

  $
    (1, 1, 0, 1) dot mat(
      0, 1, 0, 1;
      1, 1, 1, 0;
      1, 0, 1, 0;
      1, 0, 1, 1
    ) = (0, 0, 0, 0)
  $

  v(2em)

  propertybox([Translation to linear algebra], [The problem reduces to *finding a left-kernel element* of the matrix in $FF_2$])
})




#slide(title: "Quadratic to Algebraic", self=> {
  set math.frac(style:"horizontal")

  [Let $f in ZZ[X]$ a polynomial of degree $d$, of algebraic root $theta$.]

  $
    ZZ[theta] tilde.equiv ZZ[X]/f
  $

  [Using $m$ a root of $f$ mod $N$, there exists a ring homomorphism:]

  $
    phi &: ZZ[theta] -> ZZ_N\
    & P(theta) mapsto P(m)
  $
})


#slide(title: "Quadratic to Algebraic", self => {
  propertybox([Construction of a quadratic relation], [
    If $P$ is a square in $ZZ[theta]$ ($P = gamma^2$), then $phi(P) = P(m)$ is a square in $ZZ_N$ (say, $P(m) = v^2$):
    $
      phi(P) &= phi(gamma^2) = phi(gamma)^2 mod N
    $
    So, with $u = phi(gamma)$, $bold(u^2 equiv v^2 mod N)$
  ])
})


#slide(title: [Algebraic Hurdles], self => {
  set align(left)
  [
   - Unique factorization may not exist in $ZZ[theta]$ #emoji.arrow.r.filled but it exists for *ideals*
   - Smoothness does not have any sense for the ideals #emoji.arrow.r.filled we map to the *norm* of the ideal.
   - In practice we use a *second* polynomial $g$ of degree one for the right side of the equation.
  ]
})



#slide(title: [GNFS in practice], self =>{
  set align(left)
  set math.frac(style:"horizontal")
  [Works in five steps:]
  v(1em)
  [
    / Polynomial selection: Choose the polynomials $f$ and $g$.
    / Sieving: Collect as many pairs (a, b) such that
      - $a - b theta_f$ is smooth in $ZZ[X]/f$ #emoji.arrow.r.filled $b^d F(a / b)$ is smooth in $ZZ$ *AND*
      - $a - b theta_g$ is smooth in $ZZ[X]/g$ #emoji.arrow.r.filled $b G(a / b)$ is smooth in $ZZ$.
    / Filtering: Remove useless pairs: duplicates, singletons, ...
    / Linear algebra: Find a subset of relations that produces a quadratic relation.
    / Square root: Compute the prime factors.
  ]
})


#slide(title: [What exactly is hard in this?], self => {

  table(
    columns:(auto, auto, auto),
    inset:10pt,
    align: horizon,
    table.header(
      [], [*Cost*], [*Parallelizability*]
    ),
    [*Polyselect*],
    emoji.face.concern,
    emoji.face.beam,
    [*Sieving*],
    emoji.face.shock,
    emoji.face.beam,
    [*Filtering*],
    emoji.face.smile,
    emoji.beach.umbrella,
    [*Linear Algebra*],
    emoji.face.concern,
    emoji.face.shock,
    [*Square Root*],
    emoji.face.beam,
    emoji.beach.umbrella,
  )

})
