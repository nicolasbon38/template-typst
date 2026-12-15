#import "@preview/touying:0.7.4": *
#import "theme/touying/theme-crx.typ": crx-theme, slide, title-slide, outline-slide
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
#outline-slide(depth:1)

#include "slides/01_intro/01_factoring_is_breaking.typ"
#include "slides/01_intro/02_records_so_far.typ"
#include "slides/01_intro/03_cpu_years.typ"
#include "slides/01_intro/04_cado-nfs.typ"

= Comment factoriser un nombre ?

#include "slides/02_gnfs/01_approche_force_brute.typ"
#include "slides/02_gnfs/02_warm_up.typ"
#include "slides/02_gnfs/04_enter_sieving.typ"
#include "slides/02_gnfs/05_smooth_numbers.typ"
#include "slides/02_gnfs/06_exponent_parity.typ"
#include "slides/02_gnfs/07_linear_algebra.typ"
#include "slides/02_gnfs/08_quadratic_to_algebraic.typ"
#include "slides/02_gnfs/11_gnfs_in_practice.typ"
#include "slides/02_gnfs/12_gnfs_cost_and_parallelism.typ"
#include "slides/02_gnfs/13_complexity.typ"

= RSA Estimator : une méthode et un outil pour estimer le coût de la factorisation

#include "slides/03_estimator/01_estimation_polynomial/01_polynomial_quality.typ"
#include "slides/03_estimator/01_estimation_polynomial/04_polyselect.typ"
#include "slides/03_estimator/01_estimation_polynomial/05_evt.typ"
#include "slides/03_estimator/02_forging_polynomial/01_outline.typ"
#include "slides/03_estimator/03_sieving/02_reduced_sieving.typ"
#include "slides/03_estimator/04_filtering/01_fake_rels.typ"
#include "slides/03_estimator/04_filtering/02_filtering_and_matrix.typ"
#include "slides/03_estimator/04_filtering/03_overview_linear_algebra.typ"
#include "slides/03_estimator/04_filtering/04_bench_linalg.typ"

= Résultats expérimentaux

#include "slides/04_experimental_results/01_records_reproduction/01_240_and_250.typ"
#include "slides/04_experimental_results/01_records_reproduction/02_260_and_270.typ"
#include "slides/04_experimental_results/02_prospective/prospective.typ"

= Conclusion
#include "slides/conclusion.typ"
