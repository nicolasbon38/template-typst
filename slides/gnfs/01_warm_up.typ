#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox

#slide(title: [Warm-up], self => {
  questionbox("Factor 8051")

  $ 8051 &= 8100 - 49\
    &= 90^2 - 7^2\
    &= (90-7) times (90+7)\
    &= 83 times 97
  $

  propertybox("Fermat's trick", [A difference of squares *always* gives a factorization])
})
