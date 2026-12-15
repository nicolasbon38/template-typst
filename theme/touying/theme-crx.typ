#import "@preview/touying:0.7.4": slide, touying-slide-wrapper, touying-slide, touying-slides, components, utils, config-page, config-common, config-colors, config-store
#import "../colors.typ": primary, primary-light, primary-dark, primary-darkest, secondary, tertiary

#let slide-margin = 7mm


// Define a function slide() to call at each slide
#let slide-normal(title:auto, ..args) = touying-slide-wrapper( self => {
  let header(self) = {
    show: components.cell.with(inset: 1em)
    if title != auto {
      place(
        top + left,
        dx: slide-margin,
        dy: slide-margin,
        text(
          weight: "bold",
          size: 24pt,
          fill: self.colors.primary-dark,
          title,
        )
      )
        }
  }

  self = utils.merge-dicts(
    self,
    config-page(
      header: header
    )
  )


  touying-slide(self: self, ..args)

})


#let title-slide(..args) = touying-slide-wrapper( self => {
  let info = self.info + args.named()
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      numbering: none,
      footer: none,
      fill: self.colors.primary-darkest,
    ),
  )
  let body = {
    set text(font: "JetBrains Mono")

    let title-text = text(
      size: 34pt,
      weight: "bold",
      fill: self.colors.primary,
      info.title,
    )
    let subtitle-text = text(size: 19pt, fill: self.colors.primary, info.subtitle)
    let author-text = text(size: 17pt, fill: primary-light, info.author)
    let institution-text = text(size: 17pt, fill: primary-light, info.institution)

    // A format for extra info
    let detail-text(body) = text(size: 15pt, fill: primary-light, body)

    align(left + horizon)[
      #title-text
      #if info.subtitle != [] [
        #v(4mm)
        #subtitle-text
      ]
      #v(8mm)
      #author-text
      #v(8mm)
      #institution-text
    ]
    place(bottom + left)[#detail-text(info.extra.venue)]
    place(bottom + right)[#detail-text(info.date)]
  }


  touying-slide(self: self, body)
  }
)


#let outline-slide(
  title: context if text.lang == "fr" { [Plan] } else { [Outline] },
  depth: 1,
) = slide-normal(title: title, self => {
  block(
    width: 82%,
    align(left, components.custom-progressive-outline(
      level: none,
      depth: depth,
      numbered: (true,),
      short-heading: false,
      indent: (0em, 1em),
      vspace: (0.65em, 0.3em),
    )),
  )
})


#let divider-slide(level, label, body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      numbering: none,
      footer: none,
      fill: self.colors.primary-dark,
    ),
  )

  touying-slide(self: self, {
    set text(font: "JetBrains Mono")

    context {
      let current-heading = utils.current-heading(level: level)
      let suffix = if text.lang == "fr" { "\u{202f}:" } else { ":" }

      align(left + horizon)[
        #if level == 2 [
          #text(size: 15pt, fill: self.colors.primary-light,
            utils.display-current-heading(level: 1, numbered: false),
          )
          #v(4mm)
        ]

        #if current-heading != none and current-heading.numbering != none [
          #text(
            size: 34pt,
            weight: "bold",
            fill: self.colors.primary,
            [#label #utils.display-current-heading-number(level: level)#suffix],
          )

          #v(8mm)
        ]

        #text(size: 19pt, fill: self.colors.primary-light,
          utils.display-current-heading(level: level, numbered: false),
        )

        #v(5mm)

        #align(center)[
          #line(
            length: 70%,
            stroke: self.colors.primary + 5pt,
          )
        ]
      ]
    }

    body
  })
})




#let new-section-slide = divider-slide.with(
  1,
  context if text.lang == "fr" { "Partie" } else { "Part" },
)
#let new-subsection-slide = divider-slide.with(2, "Section")


// Registration of the theme with some defaults to be applied to all slides
#let crx-theme(
    lang: "en",
    ..args,
    body
) = {

  set text(lang: lang, font: "STIX Two Text", size: 23pt, fill: primary-dark)
  set align(center + horizon)
  // Touying hides the source headings, but Typst still needs a numbering
  // pattern for the heading counter to advance.
  set heading(numbering: "1.1")


  show: touying-slides.with(
    config-page(
      paper: "presentation-16-9",
      margin: slide-margin,
      fill: primary-light,
      footer: align(right)[
        #text(size: 11pt, fill: primary-dark)[
          #context utils.slide-counter.display() / #context utils.last-slide-number #h(10pt))
        ]
      ],
      foreground: {
        rect(
          width: 100%,
          height: 100%,
          fill: none,
          stroke: 10pt + primary,
        )
      }
    ),
    config-common(
      breakable:false,
      detect-overflow: true,
      slide-fn: slide-normal,
      new-section-slide-fn: new-section-slide,
      new-subsection-slide-fn: new-subsection-slide
    ),
    config-colors(
      primary: primary,
      primary-light: primary-light,
      primary-dark: primary-dark,
      primary-darkest: primary-darkest,
      secondary: secondary,
      tertiary: tertiary
    ),
    // To manage title
    config-store(
    ),
    ..args,
  )

  body
}
