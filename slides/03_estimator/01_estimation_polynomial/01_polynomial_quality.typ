#import "../../../theme/touying/theme-crx.typ": slide
#import "../../../theme/boxes.typ": propertybox

#slide(title:[Qu’est-ce qu’une bonne paire de polynômes ?], self => {
  [Une bonne paire produit de nombreuses relations friables.]

  propertybox([Taille des normes], [Les bons polynômes $f$ donnent des normes petites.])

  propertybox([Propriété des racines], [Les bons polynômes $f$ ont de nombreuses racines modulo les petits premiers $p$.])
})




#slide(title:[Deux mesures à minimiser], self => {
  propertybox([Lognorme], [$ L(f) = min_(s in RR^+)(1/2 log(integral_(cal(A)) F^2(x sqrt(s), y / sqrt(s)) dif x dif y)) $])

  [On appelle $s$ le _rapport d’allongement_ du polynôme.]

  propertybox([Valeur de $alpha$], [$ alpha(f) = sum_(p op("premier"))^(infinity) (1 / (p-1) - frac(p q_p, p^2-1)) log p $ où $q_p$ est le nombre de racines de $f$ modulo $p$.])

})
