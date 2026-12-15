#import "../../theme/touying/theme-crx.typ": slide
#import "../../theme/boxes.typ": questionbox, alertbox
#import "@preview/touying:0.7.4": utils


#slide(title: [L'approche par force brute], repeat: 7, self => {
  let uncover = utils.uncover.with(self: self)
  set text(size: 20pt)
  v(0.6em)

  questionbox([Quelle est la factorisation de 8051 ?])

  grid(
    columns:(auto, auto),
    gutter:9pt,
    uncover("2-")[Est-il divisible par 2 ?], uncover("2-", emoji.crossmark),
    uncover("3-")[Est-il divisible par 3 ?], uncover("3-", emoji.crossmark),
    uncover("4-")[Est-il divisible par 5 ?], uncover("4-", emoji.crossmark),
    uncover("5-")[Est-il divisible par 7 ?], uncover("5-", emoji.crossmark),
    uncover("6-", $dots.v$), uncover("6-", $dots.v$),
  )

  uncover("7-", alertbox([Complexité *exponentielle* en le nombre de chiffres (ou de bits)]))
})
