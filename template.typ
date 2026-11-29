// Vortrag layout, Hochschule Harz. Usage: #show: vortrag.with(title: …, …), then one #slide[…] per slide.
#import "@preview/polylux:0.4.0": slide
#import "@preview/codly:1.3.0": codly, codly-init
#import "@preview/codly-languages:0.1.1": codly-languages
#import "@preview/glossarium:0.5.6": make-glossary, register-glossary, print-glossary

// First installed family wins. Helvetica Neue is licensed and not shipped: see fonts/README.md.
#let fonts = ("Helvetica Neue", "TeX Gyre Heros", "Liberation Sans", "Arial")
#let accent = rgb("#96BEB4")

// Marks who presents a slide. Place directly after the slide heading: #author("Name A", "Name B")
#let author(..names) = [#metadata(names.pos()) <author>]

// Speaker note for pdfpc, as a string or raw block. Replaces polylux toolbox.pdfpc.speaker-note,
// which panics on Typst 0.14+ (it compares types with strings).
#let notiz(note) = {
  let note = if type(note) == str { note } else { note.text.trim() }
  [#metadata((t: "Note", v: note)) <pdfpc>]
}

// Table "slide × author" from all #author marks. Names must match the part of `authors` before "(".
// Headings repeated on polylux overlay pages are not outlined and therefore skipped.
#let arbeitsteilung(authors) = context {
  let team = authors.map(a => a.split("(").at(0).trim())
  let elems = query(selector(heading).or(<author>))
  let rows = ()
  for (i, e) in elems.enumerate() {
    if e.func() != heading or not e.outlined { continue }
    if i + 1 >= elems.len() or elems.at(i + 1).func() != metadata { continue }
    rows.push((level: e.level, label: e.body, names: elems.at(i + 1).value))
  }
  if rows.len() > 0 {
    slide[
      = Arbeitsteilung
      #figure(
        table(
          columns: (1fr,) + (auto,) * team.len(),
          align: (left,) + (center,) * team.len(),
          table.header([*Folie*], ..team.map(n => [*#n*])),
          ..rows.map(r => (pad(left: (r.level - 1) * 1.2em, r.label), ..team.map(n => if n in r.names [x]))).flatten(),
        ),
        caption: [Arbeitsteilung],
      )
    ]
  }
}

// One closing slide per non-empty list of figures of the given kind.
#let verzeichnis(title, kind) = context {
  if query(figure.where(kind: kind)).len() > 0 {
    slide[
      #heading(title)
      #outline(target: figure.where(kind: kind), title: none)
    ]
  }
}

#let vortrag(
  title: "",
  authors: (),
  subtitle: "",
  semester: "",
  faculty: "FB Automatisierung und Informatik",
  module: "",
  logo: "images/hs-harz-logo.png",
  glossary: (),
  bibliography: none,
  body,
) = {
  set document(title: title)
  set text(lang: "de", font: fonts, size: 20pt)

  show: codly-init
  codly(languages: codly-languages, zebra-fill: none, number-format: none)
  show: make-glossary
  register-glossary(glossary)

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: raw): set figure(supplement: [Code])
  set table(align: left, inset: (x: 6pt, y: 5pt), stroke: 0.5pt)
  show table: set text(size: 15pt)
  show raw: set text(size: 1.25em)
  show raw.where(block: false): box.with(fill: luma(240), inset: (x: 2pt), outset: (y: 2pt), radius: 2pt)
  show raw.where(block: true): set text(size: 14pt)
  show outline: set text(size: 17pt)
  // hide() keeps list markers visible; polylux overlays (later, uncover, item-by-item) rely on hide.
  show hide: set list(marker: hide[•])
  show hide: set enum(numbering: n => hide(numbering("1.", n)))

  let logo-image(height) = image(logo, alt: "Hochschule Harz", height: height)
  let info = {
    set text(size: 10pt)
    [#semester: #title]
    parbreak()
    if authors.len() > 0 { authors.join(", "); parbreak() }
    faculty
    if module != "" [ · Modul #module]
  }

  set page(paper: "presentation-16-9")

  // Title page
  page(fill: accent, margin: (x: 2.5cm, y: 2.5cm), footer-descent: 10%, footer: stack(dir: ltr, spacing: 4%,
    logo-image(40%),
    line(angle: 90deg, length: 100%),
    info,
  ))[
    #logo-image(11%)

    #text(size: 38pt, weight: "bold", title)

    #text(size: 28pt, subtitle)
  ]

  set page(
    margin: (x: 2.5cm, y: 2.5cm),
    footer-descent: 5%,
    footer: grid(columns: (auto, 1fr, auto), column-gutter: 1em, align: (left, left, right),
      logo-image(40%),
      box(fill: accent, inset: (x: 1em, y: 0.6em), width: 100%, info),
      {
        set text(size: 10pt)
        v(0.3cm)
        [Seite #context counter(page).display()]
      },
    ),
  )
  counter(page).update(1)

  slide[
    #outline(title: [Inhalt])
  ]

  body

  set heading(numbering: none)
  if authors.len() > 0 { arbeitsteilung(authors) }
  if bibliography != none {
    set std.bibliography(title: none, full: true, style: "institute-of-electrical-and-electronics-engineers")
    slide[
      = Quellen
      #set text(size: 14pt)
      #bibliography
    ]
  }

  verzeichnis([Abbildungsverzeichnis], image)
  verzeichnis([Tabellenverzeichnis], table)
  verzeichnis([Codeverzeichnis], raw)
  if glossary.len() > 0 {
    slide[
      = Glossar
      #set text(size: 14pt)
      #print-glossary(glossary, disable-back-references: true)
    ]
  }
}
