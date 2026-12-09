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
    ([Forging of high-degree coefficients of $fgen$], [Average the output of the reduced polyselect run.], [Outputs $a_d, a_(d-1), a_(d-2)$]),
    ([Target root counts], [Map $alpha$ to a target count $q_p$ for each small prime $p$. ], [Outputs $(q_2, q_3, q_5, dots)$]),
    ([Low-degree coefficients], [
      Choose them modulo each $p$ to meet $q_p$ while respecting the high-degree coefficients modulo $p$.
    ], [Outputs $(a_0 mod p, a_1 mod p, a_2 mod p, dots)$ for each $p$]),
  ))
})

#slide(title: [], repeat: 3, self => {
  algorithm-steps(self, 4, (
    ([Reconstruct with CRT], [Combine the coefficients modulo the small primes using the Chinese remainder theorem.], [Outputs $(a_0 mod overline(P), a_1 mod overline(P), a_2 mod overline(P), dots)$ with $overline(P) = product_i p_i$]),
    ([Lift to the target lognorm], [
      Add multiples of $overline(P)$ and refine the skewness to reach $L$ while preserving $alpha$.
    ], [Outputs $fgen$]),
    ([Forge $ggen$], [
      Choose $ggen$ modulo each small $p$ so that $op("Res")(fgen, ggen)$ has no small prime divisor.
    ], [Outputs $ggen$]),
  ))
})
