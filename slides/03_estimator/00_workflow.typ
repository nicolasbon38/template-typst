#import "../../theme/touying/theme-crx.typ": slide
#import "../../macros.typ": fgen, ggen
#import "@preview/cetz:0.5.3"

#slide(title: [Vue d’ensemble de RSA Estimator], self => {
  set text(size: 12pt, fill: rgb("#222222"))

  cetz.canvas(length: 0.48pt, {
    import cetz.draw: content, line, rect

    let ink = rgb("#303030")
    let input-color = rgb("#28598a")
    let wire = 0.75pt + ink
    let position(point) = (point.at(0), -point.at(1))

    let label(point, body, fill: ink, angle: 0deg) = content(
      position(point),
      align(center, text(fill: fill, body)),
      angle: angle,
    )

    let frame(left, top, right, bottom, heading, title-x: auto) = {
      rect(
        position((left, top)), position((right, bottom)),
        radius: 11,
        stroke: (paint: gray, thickness: 0.85pt, dash: "dashed"),
      )
      let x = if title-x == auto { (left + right) / 2 } else { title-x }
      label((x, top - 22), text(size: 13pt, weight: "bold", heading))
    }

    let box-node(left, top, right, bottom, body, fill: rgb("#eeedfc"), stroke: wire) = {
      rect(
        position((left, top)), position((right, bottom)),
        radius: 12, stroke: stroke, fill: fill,
      )
      label(((left + right) / 2, (top + bottom) / 2), text(size: 11pt, body))
    }

    let arrow(..points) = line(..points.pos().map(position), stroke: wire, mark: (end: ">"))

    frame(100, 70, 672, 314, [Étape 1], title-x: 557)
    frame(740, 121, 950, 255, [Étape 2])
    frame(1018, 124, 1220, 253, [Étape 3])
    frame(1296, 106, 1526, 535, [Étape 4])

    // Polynomial selection, estimation, and generation.
    arrow((255, 413), (255, 222))
    arrow((379, 167), (501, 146))
    arrow((379, 212), (501, 236))
    arrow((571, 169), (571, 215))
    arrow((641, 148), (772, 174))
    arrow((641, 234), (772, 204))
    arrow((286, 222), (286, 344), (845, 344), (845, 224))
    arrow((919, 188), (1050, 188))

    // Sieving, filtering, and timing.
    arrow((1190, 188), (1327, 188))
    arrow((1411, 240), (1411, 301))
    arrow((1411, 399), (1411, 437))
    arrow((1411, 504), (1411, 566))
    arrow((1119, 222), (1119, 473), (1341, 473))
    arrow((963, 425), (1139, 370))
    arrow((951, 460), (1061, 504))
    arrow((1265, 349), (1341, 349))
    arrow((1234, 514), (1341, 487))

    box-node(132, 154, 379, 222, [Sélection polynomiale\ réduite])
    box-node(501, 101, 641, 169, [Estimation de\ la lognorme])
    box-node(501, 215, 641, 283, [Estimation\ de $alpha$])
    box-node(771, 152, 919, 224, [Génération\ de polynômes])
    box-node(1050, 154, 1190, 222, [Estimation\ du criblage])
    box-node(1327, 137, 1495, 240, [Générer et filtrer\ les relations\ artificielles])
    box-node(1341, 301, 1481, 399, [Coût estimé\ de l’algèbre\ linéaire])
    box-node(1341, 437, 1481, 504, [Estimation\ du temps])
    box-node(1333, 566, 1489, 637, [*Temps\ estimé*], fill: rgb("#e7fae6"), stroke: none)

    label((438, 136), $cal(S)_"exp"$)
    label((438, 242), $cal(S)_"exp"$)
    label((563, 363), $cal(S)_"exp"$)
    label((589, 194), $hat(L)$)
    label((706, 144), $hat(L)$)
    label((706, 236), $hat(alpha)$)
    label((1006, 101), $(fgen, ggen)$, angle: 47deg)
    label((1259, 172), $cal(R)$)
    label((1439, 272), $hat(mu), hat(delta)$)
    label((1073, 349), $hat(t)_"criblage"$)

    label((255, 459), [
      Taille en bits $n$ du module RSA cible\
      Paramètres de `Cado-NFS` $cal(P)_"cado"$\
      Paramètres de `RSA-estimator` $cal(P)_"est"$
    ], fill: input-color)
    label((908, 443), [Matériel], fill: input-color)
    label((1201, 349), [Répartition\ des threads], fill: input-color)
    label((1142, 536), [Modèle de coût\ des communications], fill: input-color)
  })
})
