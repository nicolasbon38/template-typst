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

#include "slides/intro/01_records_so_far.typ"

= From Fermat to Lenstra: the Number Field Sieve (NFS)

#include "slides/gnfs/01_warm_up.typ"
#include "slides/gnfs/02_modular_is_better.typ"
#include "slides/gnfs/03_enter_sieving.typ"
#include "slides/gnfs/04_smooth_numbers.typ"
#include "slides/gnfs/05_exponent_parity.typ"
#include "slides/gnfs/06_linear_algebra.typ"
#include "slides/gnfs/07_quadratic_to_algebraic.typ"
#include "slides/gnfs/08_quadratic_relation.typ"
#include "slides/gnfs/09_algebraic_hurdles.typ"
#include "slides/gnfs/10_gnfs_in_practice.typ"
#include "slides/gnfs/11_gnfs_cost_and_parallelism.typ"
#include "slides/gnfs/12_complexity.typ"



= RSA Estimator: a tool and a methodology to estimate the cost of factoring

// Ici le plan d'attaque
// - planifier le meilleur polynome
// - forger un polynome
// - crible (facile)
// - filtrage (w/ shrinking factor)

== Forge a good representative polynomial pair

#include "slides/estimator/01_polynoimal_quality.typ"


== Run a reduced GNFS


= Experimental Results
