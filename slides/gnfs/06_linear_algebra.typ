#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: "Linear Algebra", self=> {

  $
    (1, 1, 0, 1) dot mat(
      0, 1, 0, 1;
      1, 1, 1, 0;
      1, 0, 1, 0;
      1, 0, 1, 1
    ) = (0, 0, 0, 0)
  $

  v(2em)

  propertybox([Translation to linear algebra], [The problem reduces to *finding a left-kernel element* of the matrix in $FF_2$])
})
