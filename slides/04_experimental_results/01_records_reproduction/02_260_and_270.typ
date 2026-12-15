#import "../../../theme/touying/theme-crx.typ": slide
#import "record-comparison.typ": record-comparison

#slide(title: [Reproduction des factorisations de RSA-260 et RSA-270], self => {
  record-comparison(
    self,
    (260, ([8,3 G], [8,24 G]), ([656,2 M], [544,7 M]), ([?], [5 802])),
    (270, ([29,05 G], [27,73 G]), ([1,5 G], [1,3 G]), ([?], [11 152])),
  )
})
