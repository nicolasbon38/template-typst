#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox


#slide(title: [Filtrage], self => {
  block(width: 86%)[
    #align(left)[
      On exécute toutes les étapes du filtrage pour générer la matrice.

      On s’arrête dès que la densité cible $delta$ est atteinte.
    ]

    #v(1em)
    #alertbox([*On obtient ainsi la taille attendue de la matrice.*])
  ]
})
