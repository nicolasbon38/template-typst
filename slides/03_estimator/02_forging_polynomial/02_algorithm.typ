#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../macros.typ": fgen, ggen
#import "@preview/touying:0.7.4": utils


#let algorithm-steps(self, first, steps) = {
  let uncover = utils.uncover.with(self: self)

  block(width: 82%, stack(
    spacing: 1.1em,
    ..steps.enumerate().map(((index, (heading, description, output))) =>
      uncover(str(index + 1) + "-", grid(
        columns: (1.7em, 1fr),
        column-gutter: 0.6em,
        align: left + top,
        text(size: 26pt, weight: "bold", fill: self.colors.primary-dark)[#(first + index).],
        stack(
          spacing: 0.35em,
          text(size: 24pt, weight: "bold", heading),
          text(size: 21pt, description),
          [#emoji.arrow.r.filled  #text(size: 21pt, output)],
        ),
      )),
    ),
  ))
}

#slide(title: [], repeat: 3, self => {
  algorithm-steps(self, 1, (
    ([Construction des coefficients de haut degré de $fgen$], [Moyenner les résultats d’une sélection polynomiale réduite.], [Résultat $a_d, a_(d-1), a_(d-2)$]),
    ([Nombres cibles de racines], [Associer à $alpha$ un nombre cible $q_p$ pour chaque petit premier $p$. ], [Résultat $(q_2, q_3, q_5, dots)$]),
    ([Coefficients de bas degré], [
      Les choisir modulo chaque $p$ pour obtenir $q_p$ racines, en respectant les coefficients de haut degré modulo $p$.
    ], [Résultat $(a_0 mod p, a_1 mod p, a_2 mod p, dots)$ pour chaque $p$]),
  ))
})

#slide(title: [], repeat: 3, self => {
  algorithm-steps(self, 4, (
    ([Reconstruction par le théorème chinois], [Combiner les coefficients modulo les petits premiers à l’aide du théorème chinois des restes.], [Résultat $(a_0 mod overline(P), a_1 mod overline(P), a_2 mod overline(P), dots)$ avec $overline(P) = product_i p_i$]),
    ([Relèvement à la lognorme cible], [
      Ajouter des multiples de $overline(P)$ et affiner l’allongement pour atteindre $L$ tout en préservant $alpha$.
    ], [Résultat $fgen$]),
    ([Construction de $ggen$], [
      Choisir $ggen$ modulo chaque petit premier $p$ de sorte que $op("Res")(fgen, ggen)$ n’ait aucun petit diviseur premier.
    ], [Résultat $ggen$]),
  ))
})
