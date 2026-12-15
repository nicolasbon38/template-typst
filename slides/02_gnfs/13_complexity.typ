#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox, alertbox



#slide(title: [], self => {

  propertybox([Formule générale de la complexité], [
    $L_(N)[alpha, c] = exp(c dot (log N)^alpha dot (log log N)^(1-alpha))$
  ])

  alertbox([Avancée obtenue avec l’IA (Google) : bornes supérieures $alpha=1/3, c=40$])

  v(1em)

  [Cette borne est théorique. En pratique, le temps d’exécution non déterministe estimé du GNFS correspond à $ alpha=1/3, c=root(3, 64/9) approx 1.923 $.]
})
