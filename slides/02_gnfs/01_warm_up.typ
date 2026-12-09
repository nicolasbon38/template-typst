#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, propertybox
#import "@preview/touying:0.7.4": uncover


#slide(title: [Warm-up], self => {


  questionbox([What are the prime factors of 8051?])

  uncover("2-")[$ 8051 &= 8100 - 49\
    &= 90^2 - 7^2\
    &= (90-7) times (90+7)\
    &= 83 times 97
  $]

  uncover("2-")[#propertybox("Fermat's trick", [A difference of squares *always* gives a factorization])]
})
