#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: "Algèbre linéaire", self=> {

  $
    (1, 1, 0, 1) dot mat(
      0, 1, 0, 1;
      1, 1, 1, 0;
      1, 0, 1, 0;
      1, 0, 1, 1
    ) = (0, 0, 0, 0)
  $

  v(2em)

  propertybox([Reformulation en algèbre linéaire], [Le problème revient à *trouver un élément du noyau à gauche* de la matrice sur $FF_2$])
})
