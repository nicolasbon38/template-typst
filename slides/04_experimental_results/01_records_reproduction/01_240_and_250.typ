#import "../../../theme/touying/theme-crx.typ": slide
#import "record-comparison.typ": record-comparison

#slide(title: [Reproduction des factorisations de RSA-240 et RSA-250], self => {
  record-comparison(
    self,
    (240, ([6,01 G], [5,86 G]), ([282,3 M], [263,4 M]), ([951,6], [747])),
    (250, ([6,13 G], [6,42 G]), ([404,7 M], [374,7 M]), ([2 566], [2 304])),
  )
})
