#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: "Du quadratique à l’algébrique", self => {
  propertybox([Construction d’une relation quadratique], [
    Si $P$ est un carré dans $ZZ[theta]$ ($P = gamma^2$), alors $phi(P) = P(m)$ est un carré dans $ZZ_N$. Posons $P(m) = v^2$.
    $
      phi(P) &= phi(gamma^2) = phi(gamma)^2 mod N
    $
    On obtient donc, pour $u = phi(gamma)$, $bold(u^2 equiv v^2 mod N)$
  ])
})
