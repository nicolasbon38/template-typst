#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox
#import "../../../macros.typ": *


#slide(title: [Goal of the forging process], self => {

  [We forge a pair $(fgen, ggen)$ that matches our predictions for $L$ and $alpha$.]

  v(2em)

  alertbox([This pair *cannot be used for factorization* because the polynomials do not share a root modulo $N$.
    #v(1em)
    However, its yield will be *close* to that of a genuine pair produced by polyselect for $N$.

  ])

})
