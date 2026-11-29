// Report template adapted from the internship report (INSAT / University of Carthage)
#import "@preview/cetz:0.4.2"

#let brand = rgb(42, 52, 120)
#let accent = rgb("#e07b00")
#let good = rgb("#2e7d32")
#let bad = rgb("#c62828")
#let muted = rgb("#5f6680")
#let soft = rgb("#f4f6fb")
#let rule-c = luma(205)

// Lucide icon recoloured for print
#let ico(name, c: brand, s: 1em) = box(baseline: 14%, image(
  bytes(read("assets/icons/" + name + ".svg").replace("currentColor", c.to-hex())),
  format: "svg", height: s,
))

// Booktabs style table
#let btable(columns: auto, align: left, header, ..cells) = table(
  columns: columns,
  align: align,
  stroke: (x, y) => if y > 1 { (top: 0.25pt + rule-c) },
  table.hline(stroke: 0.8pt),
  ..header.map(h => text(weight: "bold", h)),
  table.hline(stroke: 0.5pt),
  ..cells,
  table.hline(stroke: 0.8pt),
)
#let tab(caption, body) = figure(body, caption: caption, kind: table)

// Canvas cell with icon header
#let cell(title, icon, body, c: brand, h: auto) = block(
  breakable: false, width: 100%, height: h, stroke: 0.6pt + c, radius: 2pt, clip: true, inset: 0pt,
)[
  #set align(left)
  #block(width: 100%, fill: c.lighten(90%), inset: (x: 7pt, y: 5pt), below: 0pt, stroke: (bottom: 0.6pt + c))[
    #ico(icon, c: c) #std.h(4pt) #text(9.5pt, weight: "bold", fill: c.darken(15%), title)
  ]
  #block(inset: 7pt, above: 0pt, width: 100%, {
    set align(left)
    set text(9pt)
    set par(justify: false, leading: 0.55em)
    body
  })
]

// "Apport au projet" box required by the grading grid
#let apport(body) = block(
  width: 100%, inset: (left: 10pt, rest: 8pt), above: 1.2em, below: 1.2em,
  stroke: (left: 2pt + brand), fill: soft,
)[
  #set text(10pt)
  #set par(leading: 0.6em)
  #ico("lightbulb", c: brand) #h(3pt) #text(weight: "bold", fill: brand)[Apport au projet.] #body
]

#let keybox(title, body, c: brand) = block(breakable: false, width: 100%, stroke: 0.8pt + c, radius: 2pt, inset: 10pt, above: 1em, below: 1em)[
  #text(weight: "bold", fill: c, title) \
  #body
]

#let unnumbered(title) = heading(numbering: none, outlined: false, title)

#let _institution-block() = grid(
  columns: (3.6cm, 1fr, 3.6cm),
  align: center + horizon,
  image("assets/insat.png", height: 3.6cm),
  {
    set par(leading: 0.55em, justify: false)
    text(size: 14pt, weight: "bold")[RÉPUBLIQUE TUNISIENNE]
    v(0.2cm)
    [Ministère de l'Enseignement Supérieur \ et de la Recherche Scientifique]
    v(0.4cm)
    text(size: 14pt, weight: "bold")[Université de Carthage]
    v(0.2cm)
    [Institut National des Sciences Appliquées \ et de Technologie]
  },
  image("assets/carthage.png", height: 3.6cm),
)

#let _cover(kind, title, subtitle, members, supervisor, group, subject, year) = page(header: none, footer: none)[
  #set align(center)
  #_institution-block()
  #v(0.9cm)
  #text(size: 16pt)[#kind]
  #v(0.7cm)
  #line(length: 100%, stroke: 1pt)
  #v(0.4cm)
  #image("assets/logo/tawa-wordmark.png", height: 1.5cm)
  #v(0.1cm)
  #block(text(size: 24pt, weight: "bold", title))
  #v(0.1cm)
  #block(text(size: 13pt, subtitle))
  #v(0.2cm)
  #line(length: 100%, stroke: 1pt)
  #v(0.8cm)
  #text(size: 12pt, weight: "bold")[Réalisé par :]
  #v(0.15cm)
  #grid(columns: (1fr, 1fr), row-gutter: 0.45em, align: center,
    ..members.map(m => text(size: 12pt, m)))
  #v(0.8cm)
  #grid(columns: (1fr, 1fr), align: center, gutter: 1cm,
    [#text(weight: "bold")[Encadrante :] \ #supervisor],
    [#text(weight: "bold")[Groupe :] \ #group],
  )
  #v(0.6cm)
  #text(size: 11pt)[#subject]
  #v(1fr)
  #text(size: 12pt)[*Année universitaire :* #year]
  #v(1.5cm)
]

#let report(
  title: "", subtitle: "", kind: "", members: (), supervisor: [], group: "", subject: [],
  year: "", date: "", body,
) = {
  set document(title: title, author: members)
  set text(font: "New Computer Modern", size: 11.5pt, lang: "fr")
  set par(justify: true, leading: 0.8em, spacing: 1.15em, first-line-indent: 0pt)
  set page(
    paper: "a4",
    margin: 2cm,
    header: context {
      set text(size: 10pt)
      block(width: 100%, stroke: (bottom: 0.4pt), inset: (bottom: 5pt),
        title)
    },
    header-ascent: 25%,
    footer: context align(center, counter(page).display()),
  )
  set heading(numbering: "1.1.1")
  show heading: set text(weight: "bold", hyphenate: false)
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    set text(size: 20pt)
    v(0.4em)
    block(below: 1.1em, if it.numbering != none [#counter(heading).display() #h(0.9em) #it.body] else [#it.body])
    v(0.4em)
  }
  show heading.where(level: 2): it => {
    set text(size: 14.5pt)
    block(above: 1.5em, below: 0.9em, if it.numbering != none [#counter(heading).display() #h(0.8em) #it.body] else [#it.body])
  }
  show heading.where(level: 3): it => {
    set text(size: 12.5pt)
    block(above: 1.3em, below: 0.8em, if it.numbering != none [#counter(heading).display() #h(0.7em) #it.body] else [#it.body])
  }
  set figure(gap: 0.9em)
  set figure.caption(separator: [ : ])
  show figure: set block(above: 1.5em, below: 1.5em)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: false)
  show table: set text(size: 9.8pt)
  show table: set par(leading: 0.55em, justify: false)
  set table(inset: (x: 5pt, y: 4.5pt))
  set list(indent: 1.2em, body-indent: 0.6em, spacing: 0.8em)
  set enum(indent: 1.2em, body-indent: 0.6em, spacing: 0.8em)
  show link: it => if type(it.dest) == str { text(size: 9.5pt, fill: brand, it) } else { it }

  show outline.entry.where(level: 1): it => {
    if it.element.func() == heading {
      v(1.2em, weak: true)
      strong(link(it.element.location(), it.indented(it.prefix(), [#it.body() #h(1fr) #it.page()])))
    } else { it }
  }

  _cover(kind, title, subtitle, members, supervisor, group, subject, year)
  counter(page).update(1)
  { show outline: set par(leading: 0.55em, spacing: 0.9em); outline(title: [Table des matières], indent: auto, depth: 2) }
  pagebreak()
  outline(title: [Liste des figures], target: figure.where(kind: image))
  v(1cm)
  outline(title: [Liste des tableaux], target: figure.where(kind: table))
  body
}
