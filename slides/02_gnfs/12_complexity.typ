#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox, alertbox



#slide(title: [], self => {

  propertybox([General formula for complexity], [
    $L_(N)[alpha, c] = exp(c dot (log N)^alpha dot (log log N)^(1-alpha))$
  ])

  alertbox([Breakthrough by AI (Google): upper bounds $alpha=1/3, c=40$])

  v(1em)

  [This bound is theoretical. In practice, the estimated nondeterministic running time of GNFS corresponds to $ alpha=1/3, c=root(3, 64/9) approx 1.923 $.]
})
