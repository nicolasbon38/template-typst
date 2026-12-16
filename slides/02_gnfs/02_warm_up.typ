#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox
#import "@preview/touying:0.7.4": utils


#slide(title: [L'astuce des carrés], repeat: 3, self => {
  let (uncover, alternatives) = utils.methods(self)

  set align(top + center)
  v(2cm)
  questionbox([Quelle est la factorisation de 8051 ?])

  uncover("2-")[$ 8051 &= 8100 - 49\
    &= 90^2 - 7^2\
    &= (90-7) times (90+7)\
    &= 83 times 97
  $]

  alternatives(position: center + top)[
  ][
    #propertybox("Astuce de Fermat", [Une différence de carrés donne *toujours* une factorisation])
  ][
    #propertybox("Algorithme naturel", [Pour $Q(x) = x^2 - N$, tirer des valeurs de $x$ au hasard jusqu’à ce que $Q(x)$ soit un carré.])
  ]
})
