#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox, alertbox


#slide(title: [Criblage réduit], self => {

  propertybox([Algorithme], [
    #set align(left)
    On lance le criblage sur un sous-ensemble de l'espace de crible et on mesure deux quantités.
    - Rendement (pourcentage de friabilité)
    - Temps de criblage par spécial-$q$
  ])

  v(1em)

  alertbox([
    *On obtient le temps de criblage attendu par extrapolation proportionnelle.*
  ])

})
