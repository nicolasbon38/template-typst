#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../cetz/lattice.typ": lattice
#import "@preview/cetz:0.5.3"

#slide(title: [Skewness], self => {
  let spacing = 17pt
  let accent = self.colors.primary-dark

  let sieve-region(n-a, n-b) = cetz.canvas({
    import cetz.draw: content, line, rect

    rect(
      (0, 0), (n-a * spacing, n-b * spacing),
      fill: self.colors.primary.transparentize(70%),
      stroke: 1pt + accent,
    )
    lattice(n-a, n-b, spacing, 2pt, fill: accent, stroke: none)

    line((0, 0), (13 * spacing, 0), stroke: 0.8pt + accent, mark: (end: ">"))
    line((0, 0), (0, 7 * spacing), stroke: 0.8pt + accent, mark: (end: ">"))
    content((13.5 * spacing, 0), $a$)
    content((0, 7.5 * spacing), $b$)
  })

  block(width: 86%)[
    #set text(size: 20pt)
    #v(0.7em)
    Skewness $s$ is the *width-to-height ratio* of the sieving region.

    #v(0.7em)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 1em,
      row-gutter: 0.4em,
      align: center,
      [*Square* $s = 1$],
      [*Skewed* $s = 4$],
      sieve-region(6, 6),
      sieve-region(12, 3),
      [$6 times 6 = 36$ candidate pairs],
      [$12 times 3 = 36$ candidate pairs],
    )
    #v(0.7em)

    If high powers of $b$ dominate (from the low-degree coefficients of $f$), a narrower $b$ range can keep
    $abs(F(a,b))$ smaller. Widening the $a$ range keeps the area fixed.
  ]
})
