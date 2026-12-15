#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox
#import "../../../macros.typ": *


#slide(title: [Objectif de la construction], self => {

  align(left)[On construit une paire $(fgen, ggen)$ dont la taille et la propriété de racines correspond à nos prédictions]

  v(1em)

  alertbox([Cette paire *ne peut pas servir à la factorisation*, car les polynômes n’ont pas de racine commune modulo $N$.
    #v(1em)
    Son rendement sera toutefois *proche* de celui d’une paire réelle obtenue par sélection polynomiale pour $N$.

  ])

})
