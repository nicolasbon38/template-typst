#import "../../../theme/touying/theme-crx.typ": slide
#import "../01_records_reproduction/record-comparison.typ": record-comparison

#slide(title: [Estimation de RSA-960 et RSA-1024], self => {
  record-comparison(
    self,
    (960, ([46,6 G],), ([3,7 G],), ([127 832],)),
    (1024, ([93,2 G],), ([7,8 G],), ([492 859],)),
    unit: "bits",
    headers: ([*Estimation*],),
  )
})
