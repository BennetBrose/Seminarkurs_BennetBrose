// Hier werden alle Packages importiert, die man verwenden möchte
#import "@preview/bubble:0.2.2": *

// Mit diesem Statement wird das durch ein Template das Aussehen des
// Gesamtdokuments festgelegt
#show: bubble.with(
  title: "Seminararbeit",
  // Hier dein Thema eintragen
  subtitle: "Macht KI das Leben besser oder nur ungerechter und Teurer?",
  // Hier deinen vollständigen Namen angeben
  author: "Bennet Brose",
  affiliation: "Johann Georg Doertenbach Schule",
  date: datetime.today().display(),
  year: "2025/2026",
  class: "TG-J1",
  logo: image("bilder/jgdsLogo.png"),
  main-color: "#004893",
) 

// Hier werden weiter globale Einstellungen vorgenommen
#set text(lang: "de", region: "DE")
#set figure.caption(position: bottom)
#show figure.caption: it => [
  #set text(size: 0.75em)
  #it.supplement #it.numbering - #it.body
]

// Selbstständigkeiterklärung
#align(center)[
  #text(size: 1.75em, weight: "black")[
    Erklärung der wissenschaftlichen Redlichkeit
  ]
]

#block(inset: (top: 1cm, right: 1.5cm, bottom: 2cm, left: 1.5cm))[
  Ich versichere hiermit, dass ich die vorgelegte Seminararbeit eigenständig 
  und ohne fremde Hilfe#footnote[Das umfasst auch KI-Werkzeuge wie Chatbots]
  verfasst, keine anderen als die angegebenen Quellen  verwendet und die den
  benutzten Quellen entnommenen Passagen als solche  kenntlich gemacht habe.

  Diese Seminararbeit ist in dieser oder einer ähnlichen Form in keinem anderen
  Kurs und/oder Studiengang als Studien- oder Prüfungsleistung vorgelegt worden. 
]

#grid(
  columns: (1fr, 1fr),
  gutter: 0.5cm,
  [
    #text(size: 0.75em, weight: "bold")[
      Datum / Ort
    ]
    #v(0.5cm)
    #line(length: 100%)
  ],
  [
    #text(size: 0.75em, weight: "bold")[
      Unterschrift
    ]
    #v(0.5cm)
    #line(length: 100%)
  ]
)

#pagebreak()

// Verzeichnisse

#outline()

#outline(
  title: [Abbildungsverzeichnis],
  target: figure.where(kind: image),
)

#outline(
  title: [Tabellenverzeichnis],
  target: figure.where(kind: table),
)

#pagebreak()

// Ab hier beginnt der eigentliche Inhalt
= Erstes Kapitel

// Eine wilde These die mit noch wilderen Begründungen untermauert wird. :-)
These: Wie wir alle wissen, dient KI dazu uns Menschen einfach immer weiter zu verdummen.

In @abb_1 sieht man eine für uns Menschen denkende KI, daraus ist ganz klar ersichtlich, das
der Mensch geistig immer mehr degeneriert, weil

  + Total schlüssige Begründung
  + Noch so eine Begründung

#figure(
  image("bilder/kiSinnbild.webp"),
  caption: "Eine denkende KI..."
)<abb_1>

#lorem(50)#footnote[vgl. @kecher_uml_2021, S. 342-345]

#figure(
  table(
    columns: (1fr, 1fr, 1fr),
    table.header(
      [*Spalte 1*], [*Spalte 2*], [*Spalte 3*],
    ),
    [], [], [],
  ),
  caption: "Eine schicke Tabelle..."
)<tbl_1>

= Zweites Kapitel

#lorem(250)

= Drittes Kapitel

#lorem(250)



// Einfügen und konfigurieren des Literaturverzeichnisses
#bibliography("literatur/meineLiteratur.bib", style: "chicago-author-date", title: "Literaturverzeichnis")
