#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox


#slide(title: [Estimation du coût de l’algèbre linéaire], self => {
  block(width: 86%)[
    #set text(size: 21pt)
    #v(0.85em)
    #align(left)[
      *Limites du modèle*

      #set list(spacing: 0.35em)
      - La matrice ne tient pas en mémoire vive. Ses blocs sont donc répartis sur les nœuds de calcul.
      - Il faut reconstituer les résultats à chaque itération.
      - Il faut modéliser les communications.
      - Il faut modéliser la variabilité des temps d’exécution.
    ]

    #v(0.65em)
    #alertbox([Une description détaillée de l’infrastructure de calcul est nécessaire.])
    #v(0.45em)

    #align(left)[Heureusement, l’algèbre linéaire ne représente que 10 % du temps d’exécution total.]
  ]
})
