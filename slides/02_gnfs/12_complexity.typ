#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox, alertbox



#slide(title: [A word on Complexity], self => {

  propertybox([General formula for complexity], [
    $L_(N)[alpha, c] = exp(c dot (log N)^alpha dot (log log N)^(1-alpha))$
  ])

  alertbox([Breakthrough by AI (Google): upper bounds $alpha=1/3, c=40$])

  v(1em)

  [However, this is very theoretical. In practice, GNFS is estimated to run in time $alpha=1/3, c=root(3, 64/9) approx 1.923$ (but not deterministically).]
})
