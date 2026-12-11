#import "@preview/touying:0.7.4": *
#import "theme/touying/theme-crx.typ": crx-theme, slide, title-slide
#import "theme/boxes.typ": alertbox

#show: crx-theme.with(
  lang: "fr",
  config-info(
      title: [RSA Estimator],
      subtitle: [Combien coûte la factorisation en pratique ?],
      author: [Sonia Belaïd, Nicolas Bon, Matthieu Rivain, Emmanuel Thomé],
      date: [16 décembre 2026],
      institution: [*CryptoExperts*],
      extra: (venue: [Groupement Cartes Bancaires],)
  )
)

#title-slide()

#include "slides/01_intro/01_records_so_far.typ"
#include "slides/01_intro/02_cado-nfs.typ"

= De Fermat à Lenstra : le crible algébrique (NFS)

#include "slides/02_gnfs/01_warm_up.typ"
#include "slides/02_gnfs/02_modular_is_better.typ"
#include "slides/02_gnfs/03_enter_sieving.typ"
#include "slides/02_gnfs/04_smooth_numbers.typ"
#include "slides/02_gnfs/05_exponent_parity.typ"
#include "slides/02_gnfs/06_linear_algebra.typ"
#include "slides/02_gnfs/07_quadratic_to_algebraic.typ"
#include "slides/02_gnfs/08_quadratic_relation.typ"
#include "slides/02_gnfs/09_algebraic_hurdles.typ"
#include "slides/02_gnfs/10_gnfs_in_practice.typ"
#include "slides/02_gnfs/11_gnfs_cost_and_parallelism.typ"
#include "slides/02_gnfs/12_complexity.typ"



= RSA Estimator : un outil et une méthode pour estimer le coût de la factorisation

#include "slides/03_estimator/00_workflow.typ"

== Estimation des propriétés d’une bonne paire de polynômes
#include "slides/03_estimator/01_estimation_polynomial/01_polynomial_quality.typ"
#include "slides/03_estimator/01_estimation_polynomial/02_skewness.typ"
// #include "slides/03_estimator/01_estimation_polynomial/03_skewness_and_lognorm.typ"
#include "slides/03_estimator/01_estimation_polynomial/04_polyselect.typ"
#include "slides/03_estimator/01_estimation_polynomial/05_evt.typ"
#include "slides/03_estimator/01_estimation_polynomial/06_estimation_alpha.typ"

== Construction d’une paire de polynômes

#include "slides/03_estimator/02_forging_polynomial/01_outline.typ"
// #include "slides/03_estimator/02_forging_polynomial/02_algorithm.typ"


== Criblage réduit sur la paire artificielle

#include "slides/03_estimator/03_sieving/01_latice_sieving.typ"
#include "slides/03_estimator/03_sieving/02_reduced_sieving.typ"

== Relations artificielles et coût de l’algèbre linéaire

#include "slides/03_estimator/04_filtering/01_fake_rels.typ"
#include "slides/03_estimator/04_filtering/02_filtering_and_matrix.typ"
#include "slides/03_estimator/04_filtering/03_overview_linear_algebra.typ"
#include "slides/03_estimator/04_filtering/04_bench_linalg.typ"
= Résultats expérimentaux
