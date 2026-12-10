#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox


#slide(title: [Filtering], self => {
  block(width: 86%)[
    #align(left)[
      We run the entire filtering pipeline to generate the matrix.

      We stop as soon as we hit the target density $delta$.
    ]

    #v(1em)
    #alertbox([*This gives the expected size of the matrix.*])
  ]
})
