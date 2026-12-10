#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../cetz/lattice.typ": lattice
#import "@preview/cetz:0.5.3"
#import "../../../theme/boxes.typ": alertbox

#slide(title: [Criblage par réseaux avec un $q$ spécial], self => {
  let spacing = 14pt
  let width = 12
  let height = 8
  let ink = self.colors.primary-dark

  let sieve-region(special-q: none, root: none, color: ink) = cetz.canvas({
    import cetz.draw: circle, content, line, rect

    rect((0, 0), (width * spacing, height * spacing), stroke: 0.6pt + ink)
    let dots = if special-q == none { ink } else { ink.transparentize(75%) }
    lattice(width, height, spacing, 1.6pt, fill: dots, stroke: none)

    if special-q != none {
      for a in range(width) {
        for b in range(1, height + 1) {
          if calc.rem(a - root * b, special-q) == 0 {
            circle(
              ((a + 0.5) * spacing, (b - 0.5) * spacing),
              radius: 3pt,
              fill: color,
              stroke: none,
            )
          }
        }
      }
    }

    line((0, 0), ((width + 0.55) * spacing, 0), stroke: 0.6pt + ink, mark: (end: ">"))
    line((0, 0), (0, (height + 0.55) * spacing), stroke: 0.6pt + ink, mark: (end: ">"))
    content(((width + 1) * spacing, 0), $a$)
    content((0, (height + 1.1) * spacing), $b$)
  })

  block(width: 92%)[
    #set text(size: 20pt)
    Chaque choix de $q$ et d’une racine $r$ modulo $q$ définit une tâche de criblage distincte.

    #grid(
      columns: (1fr, 1fr, 1fr),
      column-gutter: 0.7em,
      row-gutter: 0.35em,
      align: center,
      [*Zone de criblage complète*],
      [*Tâche A* $q = 5$, $r = 2$],
      [*Tâche B* $q = 7$, $r = 3$],
      sieve-region(),
      sieve-region(special-q: 5, root: 2, color: self.colors.primary),
      sieve-region(special-q: 7, root: 3, color: self.colors.tertiary),
      [Tous les couples candidats $(a,b)$],
      [$a equiv 2b quad (mod 5)$],
      [$a equiv 3b quad (mod 7)$],
    )


    #set align(left)
    - Chaque tâche parcourt uniquement le sous-réseau mis en évidence.
    - La divisibilité de $F(a, b)$ par $q$ est garantie. Un grand $q$ augmente ses chances d’être friable.
  ]
})
