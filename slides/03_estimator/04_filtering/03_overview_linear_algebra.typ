#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox

#slide(title: [Overview of Linear Algebra], self => {
  block(width: 86%)[
    #align(left)[
      *Goal:* Find a left-kernel element of the matrix $M$.

      The classical algorithm for this task, *Block Wiedemann*, performs a long sequence of matrix–vector products.
    ]

    #v(0.65em)
    #propertybox([Estimator for the number of products], [
      #set text(size: 24pt)
      $ \#_(op("products")) = (1 + n / m + 64 / n) dot mu/64 $
    ])
    #v(0.45em)

    #align(left)[
      #set text(size: 20pt)
      $mu$ is the number of rows of $M$. The variables $m$ and $n$ are parameters of the algorithm.
    ]
  ]
})
