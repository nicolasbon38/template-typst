#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox, alertbox


#slide(title: [Reduced Sieving], self => {

  propertybox([Algorithm], [
    #set align(left)
    We run the sieving algorithm on a subset of special-$q$ and measure:
    - The average yield per special-$q$,
    - The average sieving time per special-$q$
  ])

  v(2em)

  alertbox([
    *A simple proportionality gives the expected sieving time*
  ])

})
