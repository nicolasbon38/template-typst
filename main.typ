#import "@preview/touying:0.7.4": *
#import "theme/touying/theme-crx.typ": crx-theme, slide, title-slide



#show: crx-theme.with(
  config-info(
      title: [RSA Estimator],
      subtitle: [How much does factoring cost in practice?],
      author: [Sonia Belaïd, Nicolas Bon, Matthieu Rivain, Emmanuel Thomé],
      date: [16 December 2026],
      institution: [*CryptoExperts*],
      extra: (venue: [Knowledge Sharing],)
  )
)

#title-slide()


= From Fermat to Lenstra: the number field sieve

#include "slides/gnfs/01_squares.typ"
