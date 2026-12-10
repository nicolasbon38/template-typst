#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox, alertbox


#slide(title: [Criblage réduit], self => {

  propertybox([Algorithme], [
    #set align(left)
    On lance le criblage sur un sous-ensemble des $q$ spéciaux et on mesure deux quantités.
    - Rendement moyen par $q$ spécial
    - Temps moyen de criblage par $q$ spécial
  ])

  v(2em)

  alertbox([
    *On obtient le temps de criblage attendu par extrapolation proportionnelle.*
  ])

})
