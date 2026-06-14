#import "@preview/touying:0.7.3": *
#import themes.university: *


//Costom Funktionen und Definitionen
#import "touying_university_extentions.typ": *


//Dokumentweite Schriftart
#set text(font: "Source Sans 3")


// Konfiguration des Templates
#show: university-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: ("Macht KI das Leben besser \noder nur ungerechter und teurer?"),
    subtitle: [Präsentation der Seminararbeit],
    author: [Bennet Brose],
    institution: [Johann Georg Doertenbach Schule],
    logo: image("../assets/bilder/jgdsLogo.png", width: 3.5cm),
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

// Titelfolie
#my-title-slide()


// eigentlicher Inhalt

#swt("Motivation", align: left+horizon)[
    #text(size: 1.1em)[
      - KI verändert zunehmend den Alltag

      - Entwicklungen wirken rasant und teilweise schwer greifbar

      - daraus ergibt sich die Leitfrage
    ]

    #speaker-note[
      Wie auch schon in der Seminararbeit Beschrieben, verfolge ich schon länger manche Entwicklungen im bereich Technologie.

      und im Alltag wird man mitlerweile oft mit der frage, ob sich das eigentlich Lohnt konfrontiert.

      Daraus habe ich dann meine Leitfrage Foruliert.

      Relevant ist das vorallem da gerade scheibar sehr großer Fortschritt bei der KI-Forschung gemacht werden 
    ]
]




#swt("Leitfrage", align: center + horizon)[
  #text(size: 1.6em)[
    „Macht KI das Leben
    #only("1, 3")[besser] #only(2)[#cl(c1, [besser])] oder
    #only("1, 2")[nur] #only(3)[#cl(c2, [nur])]
    #only("1, 3")[ungerechter] #only(2)[#cl(c3, [ungerechter])] und
    #only("1, 3")[teurer] #only(2)[#cl(c4, [teurer])]?"

    #speaker-note[
      #only("1, 2")[
      - Die Leitfrage bildet den Ausgangspunkt der gesamten Arbeit.

      - Mit *besser*, *ungerechter* und *teurer* werden drei unterschiedliche Bewertungsdimensionen betrachtet.

      - Es geht also nicht nur um technische Möglichkeiten, sondern auch um gesellschaftliche Auswirkungen.
      ]

      #only(3)[
      - Besonders auffällig ist das Wort *nur*.

      - Dadurch entsteht ein starker Gegensatz zwischen positiven und negativen Auswirkungen.

      - In der Realität können jedoch beide Seiten gleichzeitig auftreten.

      - Genau deshalb lässt sich die Leitfrage nicht mit einem einfachen Ja oder Nein beantworten.
      ]
    ]
  ]
]

#swt("Semantische Betrachtung",)[

  #speaker-note[
      Bei der Semantik schaut man sich ja die Bedeutung von Wörtern im Kontext an.
      Auf der Letzten Folie habe ich ja die Aspekte Besser, ungerechter und Teurer Herausgearbeitet.
      Aber was das Genau Bedeutet geht daraus ja noch nicht hervor.

      Der vollständige Kontext fehlt. Besser könnte also heißen, der Benutzer zahl 
      weniger für einen Dienst oder Das Unternehmen dahinter macht mehr Gewinn.

      Damit dieses Problem eingegrenz wir, musste zuerst ein Untersuchungsramen festgelegt werden.
    ]
]

#swt("Problematik der Leitfrage",)[]

#swt("Methodisches Vorgehen",)[]



#swt("Was ist KI", align: left+top)[
  #text(size: 1.3em)[
    #only("2, 3")[
      Betrachter Ramen:
      - Systeme die _Allatgsrelevant_ sind
    ]
      #only(3)[
      - Empfehlungssysteme
      - Bild- und Spracherkennungssysteme
      - Large Language Models (LLMs)
      ]

      #speaker-note[
        Die Frage, Was KI ist habe ich in meiner Medialen Umsetzung durch ein Video 
        mit Script und Visualisierung beantwortet. 
        Deswegen würde ich es jetzt gerne einschieben.

        _Swich zur Medialen Umsetzung_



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

#swt("Beantwortung der Teilaspekte", align: left + top)[
  #text(size: 1em)[
  *Macht KI das Leben besser?* \
  Besonders bei klaren und wiederkehrenden Aufgaben kann KI einen deutlichen Mehrwert schaffen.


  *Macht KI das Leben teurer?* \
  Je nach System entstehen finanzielle, ökologische und gesellschaftliche Kosten.


  *Macht KI das Leben ungerechter?* \
  Bestehende Ungerechtigkeiten können verstärkt werden.


    #speaker-note()[
      #text(size: 0.9em)[
        - KI kann einen klaren Nutzen schaffen, insbesondere bei gut
          definierbaren und wiederkehrenden Aufgaben.
    
        - Die Kosten fallen je nach System sehr unterschiedlich aus.
          Neben Geld spielen auch Energieverbrauch und gesellschaftliche
          Auswirkungen eine Rolle.
    
        - KI führt nicht automatisch zu mehr Ungerechtigkeit.
          Sie kann bestehende Ungleichheiten verstärken, wenn keine
          wirksamen Gegenmaßnahmen existieren.

        - Gegenmaßnamen sind zum Beispiel funktionieren korrektive 
          Instrumente wie das Klagen gegen Uhrheberrechtsverstöße

        - Die Antwort auf die Leitfrage hängt deshalb stark vom
          betrachteten KI-System ab.
      ]
    ]
  ]
]

#swt("Fazit", align: left + top)[
  #text(size: 0.9em)[
    Die Leitfrage lässt sich nicht pauschal beantworten.

    KI kann das Leben

    - besser machen,
    - Kosten verursachen und
    - bestehende Ungleichheiten verstärken.

    Entscheidend ist, welches System betrachtet wird
    und wie dessen Einsatz gestaltet wird.
  ]

  #speaker-note[
    #text(size: 0.8em)[
      Die Arbeit zeigt, dass es nicht sinnvoll ist, von „der KI“ zu sprechen.

      Unterschiedliche Systeme haben unterschiedliche Auswirkungen 
      auf Nutzen, Kosten und Gerechtigkeit.

      Kleine und spezialisierte Systeme können einen hohen Nutzen 
      bei vergleichsweise geringen Kosten bieten.

      Große Systeme bieten oft mehr Möglichkeiten, verursachen aber 
      auch höhere Kosten und werfen häufiger Fragen der Gerechtigkeit auf.

      Deshalb lautet die Antwort auf die Leitfrage:

      Dass die Auswirkungen vom jeweiligen System und 
      dessen gesellschaftlicher Einbettung ababhängen.
    ]
  ]
]