#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": alertbox, propertybox
#import "@preview/touying:0.7.4": utils
#import "@preview/cetz:0.5.3"

#slide(title: [], repeat: 5, self => {
  let uncover = utils.uncover.with(self: self)

  [La sécurité du cryptosystème RSA repose sur la difficulté du problème de *factorisation*]



  v(1em)
  uncover("2-", cetz.canvas({
    import cetz.draw: content, line

    let multiplication = self.colors.tertiary
    let factorisation = rgb("#a32732")
    let arrow(from, to, color) = line(from, to, stroke: 1.8pt + color, mark: (end: ">"))

    content((0, 0), $p times q$)
    content((8.4, 0), $N$)

    let reverse-label = text(fill: factorisation)[Factorisation]
    if self.subslide >= 3 {
      arrow((7.35, 0.25), (1.65, 0.25), factorisation)
    }
    content((4.5, 0.95), if self.subslide >= 3 { reverse-label } else { hide(reverse-label) })
    arrow((1.65, -0.25), (7.35, -0.25), multiplication)
    content((4.5, -0.95), text(fill: multiplication)[Multiplication])
  }))



  uncover("4-")[#alertbox([La communauté scientifique *ne sait pas* si un algorithme rapide existe.])]
  uncover("5-")[#alertbox([La factorisation est *facile* pour un ordinateur quantique, d'où la nécessité d'une migration vers des systèmes *post-quantiques*])]

})
