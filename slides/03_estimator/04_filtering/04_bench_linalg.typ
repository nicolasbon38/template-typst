#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": alertbox


#slide(title: [Estimating the cost of linear algebra], self => {
  block(width: 86%)[
    #set text(size: 21pt)
    #v(0.85em)
    #align(left)[
      *Limits of this model:*

      #set list(spacing: 0.35em)
      - The matrix does not fit in RAM, so its blocks are distributed across the compute nodes.
      - The results should be reconstructed at every iteration.
      - A communication model is needed.
      - A "jitter" model is needed.
    ]

    #v(0.65em)
    #alertbox([A detailed layout of the computing infrastructure is necessary.])
    #v(0.45em)

    #align(left)[Thankfully, linear algebra accounts for only 10% of the total running time.]
  ]
})
