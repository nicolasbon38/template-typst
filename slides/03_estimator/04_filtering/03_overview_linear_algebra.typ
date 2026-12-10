#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox

#slide(title: [Principe de l’algèbre linéaire], self => {
  block(width: 86%)[
    #align(left)[
      *Objectif* : trouver un élément du noyau à gauche de la matrice $M$.

      L’algorithme classique de *Wiedemann par blocs* effectue une longue suite de produits matrice-vecteur.
    ]

    #v(0.65em)
    #propertybox([Estimation du nombre de produits], [
      #set text(size: 24pt)
      $ \#_(op("produits")) = (1 + n / m + 64 / n) dot mu/64 $
    ])
    #v(0.45em)

    #align(left)[
      #set text(size: 20pt)
      $mu$ est le nombre de lignes de $M$. Les variables $m$ et $n$ sont des paramètres de l’algorithme.
    ]
  ]
})
