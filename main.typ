#import "@preview/touying:0.7.4": *
#import "theme/touying/theme-crx.typ": crx-theme, slide, title-slide



#show: crx-theme.with(
  lang:"en",
  config-info(
      title: [Title],
      subtitle: [],
      author: [Author],
      date: [Date],
      institution: [*Institution*],
      extra: (venue: [extra stuff like venue],)
  )
)

#title-slide()

= Introduction

== First Idea

#slide(title:"coucou", include "slides/01_intro_demo/01_01_coucou.typ")

= Demo of boxes

#slide(title:"Here' a question:", include "slides/02_test_boxes/02_01_question.typ")
#slide(include "slides/02_test_boxes/02_02_remark.typ")

= Demo of cetz

#slide(include "slides/03_test_cetz/03_01_torus.typ")
