#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": propertybox

#slide(title: "Quadratic to Algebraic", self => {
  propertybox([Construction of a quadratic relation], [
    If $P$ is a square in $ZZ[theta]$ ($P = gamma^2$), then $phi(P) = P(m)$ is a square in $ZZ_N$ (say, $P(m) = v^2$):
    $
      phi(P) &= phi(gamma^2) = phi(gamma)^2 mod N
    $
    So, with $u = phi(gamma)$, $bold(u^2 equiv v^2 mod N)$
  ])
})
