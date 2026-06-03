#import "@preview/touying:0.7.3": *
#import themes.university: *


//Costom Funktionen und Definitionen
#import "touying_university_extentions.typ": *


//Dokumentweite Schriftart
#set text(font: "Source Sans 3")


#show: university-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Macht KI das Leben besser oder nur ungerechter und teurer?],
    subtitle: [Kurzvortrag Ergebnis Seminararbeit],
    author: [Bennet Brose],
    institution: [Johann Georg Doertenbach Schule],
    logo: image("/assets/bilder/jgdsLogo.png", width: 3.5cm),
  ),

  // Überschreibung der Standartfarben
  config-colors(
    primary: primary-color,
    secondary: secondary-color,
    tertiary: rgb("#448C95"),
    neutral-lightest: rgb("#ffffff"),
    neutral-darkest: rgb("#000000"),
  ),

    config-common(
    show-notes-on-second-screen: right,
  ),
)

// #set par(justify: true) // nur zum Testen




#my-title-slide()

//Ausreizen der Gesamten Folienfläche
// #swt("Test", align: top + right)[
//   #lorem(100)
// ]

// #swt("Test1", align: top + right)[
//   Auch Test1
// ]
// #swt("Test2", align: top + left)[
//   Auch Test
// ]
// #swt("Test2", align: horizon + center)[
//   Auch Test
// ]


#swt("Die Leitfrage", align: center + horizon)[
  #text(size: 1.6em)[
    „Macht KI das Leben
    #only("1, 3")[besser] #only(2)[#cl(c1, [besser])] oder
    #only("1, 2")[nur] #only(3)[#cl(c2, [nur])]
    #only("1, 3")[ungerechter] #only(2)[#cl(c3, [ungerechter])] und
    #only("1, 3")[teurer] #only(2)[#cl(c4, [teurer])]?"

    #speaker-note[
      - Leitfrage als Ausgangspunkt der Analyse

      - drei Bewertungsdimensionen:
        *Nutzen, Gerechtigkeit, Kosten*

      - Das *nur* kann nur erfüllt werden wenn nichts besser wird
    ]
  ]
]

#swt("Was ist KI", align: left+top)[
  #text(size: 1.3em)[
    #only("2")[
      Betrachter Ramen:
      - Systeme die im _Allatgsrelevant_ sind
      - Empfehlungssysteme
      - Bild- und Spracherkennungssysteme
      - Large Language Models (LLMs)
    ]

      #speaker-note[
        Künstliche Intelligenz bezeichnet Systeme, die Aufgaben ausführen, die typischerweise 
        menschliche Intelligenz erfordern

        Zusätzliche Beschränkung auf Systeme die Alltagsrelevant sind

        - Warum die Pauschale Bewertung schwer ist, hängt vom Betrachteten KI-Begriff ab
        - KI ist kein einzelnes System, sondern ein Spektrum unterschiedlicher Technologien.
      ]
  ]
]

#swt("Warum Differenzierung nötig ist", align: left+top)[
  #text(size: 1.3em)[
    Unterscheide:
    - Größe des Modells
    - Anwendungsbereich 
    - Ressourcenverbrauch
    - Datenbedarf und Trainingsumfang
  

    #speaker-note[
    - Modelle unterscheiden sich stark in ihrer Größe und Komplexität.
    - Je größer das Modell, desto mehr Rechenleistung und Energie wird normalerweise benötigt.
    - Der Anwendungsbereich bestimmt, welche Art von Daten und Architektur genutzt wird.
    - Auch der Trainingsaufwand und die benötigte Datenmenge variieren stark zwischen Systemen.
    ]
  ]
]

#swt("Was daraus Resultiert", align: left+top)[
  #text(size: 1.3em)[
    Für eine allgemeine Bewertung von KI müsste man

    - viele verschiedene Systeme betrachten
    - Nutzen und Kosten vergleichen
    - Auswirkungen auf Gerechtigkeit vergleichen

    #speaker-note[
      Um die Leitfrage wirklich vollständig zu beantworten, müsste man
      eigentlich jedes relevante KI-System einzeln untersuchen.
    
      Das ist natürlich nicht möglich.
    
      Deshalb habe ich in der Arbeit exemplarisch verschiedene Arten von
      KI-Systemen betrachtet und miteinander verglichen.
    
      So lassen sich typische Unterschiede bei Nutzen, Kosten und
      Gerechtigkeit erkennen.
    ]
  ]
]

