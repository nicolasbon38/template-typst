#import "@preview/cetz:0.5.3"
#import cetz.draw: circle


#let lattice(n_x, n_y, spacing, radius, ..style) = {
  for i in range(n_x) {
    for j in range(n_y) {
      circle(((i + 0.5) * spacing, (j + 0.5) * spacing), radius: radius, ..style)
    }
  }
}
