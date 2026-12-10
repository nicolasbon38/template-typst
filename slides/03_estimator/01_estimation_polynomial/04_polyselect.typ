#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox
#import "@preview/touying:0.7.4": utils


#slide(title: [Étapes de la sélection polynomiale], repeat: 5, self => {
  let uncover = utils.uncover.with(self: self)
  set align(left)
  [Pour $N$, un degré $d$ et un intervalle de recherche $[a_d^{(min)}, a_d^{(max)}]$:]
  parbreak()
  uncover("2-")[
    / Génération des candidats : produire des polynômes candidats pour chaque valeur de $a_d$.
  ]
  uncover("3-")[
    / Optimisation de la taille : améliorer la lognorme de chaque candidat (*peu coûteuse*).
  ]
  uncover("4-")[
    / Optimisation des racines : améliorer les propriétés des candidats *les plus prometteurs* (*coûteuse*).
  ]

  set align(center)

  uncover("5-")[
    #propertybox([Stratégie d’estimation], [L’estimateur génère un *sous-ensemble* de polynômes optimisés en taille et utilise des méthodes statistiques pour prédire la meilleure lognorme et la meilleure valeur de $alpha$ qu’aurait données une exécution complète.])
  ]


})
