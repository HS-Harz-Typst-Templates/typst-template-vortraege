# HS-Harz-Vorlage für Vorträge (Typst)

Folien für Vorträge der Hochschule Harz, gebaut mit [polylux](https://typst.app/universe/package/polylux):
Titelfolie, Fußzeile mit Logo, Inhalt, Arbeitsteilung, Quellen-, Abbildungs-, Tabellen- und
Codeverzeichnis, Glossar. Gegenstück zu
[typst-template-hausarbeiten](https://github.com/HS-Harz-Typst-Templates/typst-template-hausarbeiten).

```
template.typ           # Layout: Funktionen vortrag(…), author(…), notiz(…)
main.typ               # Beispielvortrag mit Glossar, Zitaten, Overlays, Tabelle, Code, Abbildung
glossary-entries.typ   # Glossareinträge (Beispiel)
quellen.bib            # Quellen (Beispiel)
images/hs-harz-logo.png
fonts/README.md        # wohin die Helvetica-Neue-Dateien gehören
```

Beispiel bauen: `typst compile --font-path fonts main.typ`

## Verwendung

```typst
#import "template.typ": vortrag, author, notiz
#import "@preview/polylux:0.4.0": slide, later, uncover, only, toolbox
#import "@preview/glossarium:0.5.6": gls
#import "glossary-entries.typ": entry-list

#show: vortrag.with(
  title: "Titel",
  authors: ("Max Mustermann (m100001)", "Erika Musterfrau (m100002)"),
  subtitle: [Untertitel],
  semester: "Wintersemester 26/27",
  module: "Web-Services",
  glossary: entry-list,
  bibliography: bibliography("quellen.bib"),
)

#slide[
  = Einleitung
  #author("Max Mustermann")

  - Punkt eins
  #uncover("2-")[- erscheint im zweiten Schritt]

  #notiz("Sprechernotiz für pdfpc")
]
```

- **Eine Folie** ist ein `#slide[…]`. Die Überschrift `= …` erscheint im Inhalt.
- **`#author("Name")`** direkt unter der Überschrift trägt die Folie in die Tabelle „Arbeitsteilung“ ein.
  Der Name muss wie in `authors` (ohne Matrikelnummer) geschrieben sein.
- **Schrittweise einblenden** mit polylux: `#uncover("2-")[…]`, `#only(2)[…]`, `#show: later`.
  Jeder Schritt wird eine eigene PDF-Seite.
- **Sprechernotizen** mit `#notiz("…")` für [pdfpc](https://pdfpc.github.io/).
- **Zwei Spalten** mit `#toolbox.side-by-side[…][…]`.

Am Ende hängt die Vorlage automatisch an: Arbeitsteilung, Quellen und Glossar sowie Abbildungs-,
Tabellen- und Codeverzeichnis, jeweils nur, wenn es Einträge gibt.

## Hinweise

- `toolbox.pdfpc.speaker-note` aus polylux 0.4.0 bricht mit Typst ≥ 0.14 ab; `notiz(…)` schreibt
  dieselben pdfpc-Daten.
- Typsts `hide` lässt Aufzählungszeichen stehen. Die Vorlage blendet sie mit aus, darum
  einzelne Punkte mit `#uncover("2-")[- …]` statt `#item-by-item` aufdecken.
- Abbildungen auf Folien mit mehreren Schritten erscheinen in den Verzeichnissen einmal pro Schritt.

Pakete (`polylux`, `codly`, `codly-languages`, `glossarium`) lädt Typst beim ersten Kompilieren aus
der Typst-Registry.
