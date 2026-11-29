#import "template.typ": vortrag, author, notiz
#import "@preview/polylux:0.4.0": slide, later, uncover, only, toolbox
#import "@preview/glossarium:0.5.6": gls
#import "glossary-entries.typ": entry-list

#show: vortrag.with(
  title: "Titel des Vortrags",
  authors: ("Max Mustermann (m100001)", "Erika Musterfrau (m100002)"),
  subtitle: [Untertitel: Konzeption und Implementierung],
  semester: "Wintersemester 26/27",
  module: "Web-Services",
  glossary: entry-list,
  bibliography: bibliography("quellen.bib"),
)

#slide[
  = Einleitung
  #author("Max Mustermann", "Erika Musterfrau")

  - Jede Folie ist ein `#slide[…]`, die Überschrift `= …` landet im Inhalt
  - `#author("Name")` unter der Überschrift trägt die Folie in die Tabelle „Arbeitsteilung“ ein
  - Der Name muss wie in `authors` (ohne Matrikelnummer) geschrieben sein
]

#slide[
  = Glossar und Quellen
  #author("Max Mustermann")

  - Abkürzungen mit `#gls("key")`: erst #gls("kiss"), dann #gls("kiss")
  - Vor jeder Frage gilt #gls("rtfm")
  - Zitate mit `@key`: Docker Compose @docker_compose_2025, Git @git_documentation_2025
]

#slide[
  = Schrittweise einblenden
  #author("Erika Musterfrau")

  Polylux erzeugt für jeden Schritt eine eigene Seite:

  - immer sichtbar
  #uncover("2-")[- erscheint im zweiten Schritt]
  #uncover("3-")[- erscheint im dritten Schritt]

  #notiz("Notizen für den Vortrag, sichtbar in pdfpc.")
]

#slide[
  = Tabelle und Code
  #author("Erika Musterfrau")

  #toolbox.side-by-side(columns: (1fr, 1fr))[
    #figure(
      table(
        columns: (auto, 1fr),
        table.header[*Spalte*][*Inhalt*],
        [A], [Beschriftung oben],
        [B], [`auto` und `1fr`],
      ),
      caption: [Beispieltabelle],
    ) <tab-beispiel>
  ][
    #figure(
      ```yaml
      services:
        web:
          image: docker.io/library/nginx:1.27
      ```,
      caption: [Beispielcode],
    ) <lst-beispiel>
  ]
]

#slide[
  = Abbildung
  #author("Max Mustermann")

  #figure(
    image("images/hs-harz-logo.png", width: 30%),
    caption: [Beispielabbildung],
  ) <fig-beispiel>

  Verweise: @tab-beispiel, @lst-beispiel, @fig-beispiel.
]

#slide[
  = Fazit
  #author("Max Mustermann", "Erika Musterfrau")

  #v(1fr)
  #align(center, text(size: 48pt, weight: "bold")[Danke!])
  #v(1fr)
]
