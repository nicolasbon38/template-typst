#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox
#import "../../../macros.typ": *


#slide(title: [Goal of the forging process], self => {

  [We forge a pair $(fgen, ggen)$ that matches our prediction for $L$ and $alpha$.]

  v(2em)

  alertbox([This pair *cannot be used for factorization* because the pair will not share a common root modulo $N$.
    #v(1em)
    However, it will have *the same yield* than a genuine pair produced by polyselect for $N$.

  ])

})
