# Schriften

Die Vorlage der Hochschule Harz verwendet **Helvetica Neue**. Die Schriftdateien sind lizenzpflichtig und
deshalb nicht im Repository enthalten (`.gitignore`).

Für das Original-Schriftbild die Helvetica-Neue-Dateien (z. B. aus der Vorlage „Webservices Hausarbeit“,
Ordner `fonts/`) hier ablegen:

```
fonts/LTe50259.ttf
fonts/LTe50261.ttf
fonts/LTe50265.ttf
```

und mit `typst compile --font-path fonts main.typ` bauen.

Ohne diese Dateien nimmt Typst die erste installierte Ersatzschrift aus `template.typ`:
TeX Gyre Heros (freier Helvetica-Nachbau), dann Liberation Sans, dann Arial. Warnungen
`unknown font family` für fehlende Schriften der Liste sind normal.
