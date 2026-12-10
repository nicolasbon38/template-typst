#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox, alertbox


#slide(title: [Reduced Sieving], self => {

  propertybox([Algorithm], [
    #set align(left)
    We run the sieving algorithm on a subset of special-$q$ values and measure the following.
    - Average yield per special-$q$
    - Average sieving time per special-$q$
  ])

  v(2em)

  alertbox([
    *Scaling proportionally gives the expected sieving time.*
  ])

})
