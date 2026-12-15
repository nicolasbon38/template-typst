#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox
#import "@preview/touying:0.7.4": utils


#slide(title: [Étapes de la sélection polynomiale], repeat: 5, self => {
  let uncover = utils.uncover.with(self: self)
  set align(left)
  uncover("2-")[
    / Génération des candidats : produire énormément de polynômes candidats.
  ]
  uncover("3-")[
    / Optimisation de la taille : améliorer la taille de chaque candidat (*peu coûteux*).
  ]
  uncover("4-")[
    / Optimisation des racines : améliorer les propriétés de racines des candidats *les plus prometteurs* (*coûteux*).
  ]

  set align(center)

  uncover("5-")[
    #propertybox([Stratégie d’estimation], [L’estimateur génère un petit nombre de polynômes optimisés en taille et utilise des méthodes statistiques pour prédire les propriétés qu’aurait données une exécution complète.])
  ]


})
