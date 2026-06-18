#import "@preview/touying:0.7.3": *
#import themes.university: *
#import "@preview/presio:0.1.0": media

//Custom Funktionen und Definitionen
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
      Wie auch schon in der Seminararbeit Beschrieben, verfolge ich schon 
      länger manche Entwicklungen im bereich Technologie.

      und im Alltag wird man mitlerweile oft mit der frage, ob sich 
      das eigentlich Lohnt konfrontiert.

      Daraus habe ich dann meine Leitfrage Foruliert.

      Relevant ist das vorallem da gerade scheibar sehr großer 
      Fortschritt bei der KI-Forschung gemacht werden 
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
      Die Leitfrage bildet erstmal den Ausgangspunkt der ganzen Arbeit.

      Wenn man sich die Frage genauer anschaut, fallen vor allem die Begriffe besser, 
      ungerechter und teurer auf.

      Das sind im Prinzip die drei Aspekte, anhand derer 
      ich die Auswirkungen von KI bewerten möchte.

      Dadurch geht es in der Arbeit nicht nur darum, was technisch möglich ist, sondern auch 
      darum, welche Auswirkungen diese Entwicklungen auf unseren Alltag und die Gesellschaft haben.
      Damit bietet die Arbeit auch die nötige Gesellschaftliche Relevant
      ]

      #only(3)[
      Besonders auffällig ist hier auch das Wort nur.

      Dadurch wird ein ziemlich klarer Gegensatz aufgebaut: entweder verbessert KI das L
      eben, oder sie macht es ungerechter und teurer.

      In der Realität ist das aber oft nicht so eindeutig, weil beide Seiten 
      gleichzeitig auftreten können.

      Genau deshalb lässt sich die Leitfrage mitunter auch nicht einfach mit einem Ja oder 
      Nein beantworten.
      ]
    ]
  ]
]

#swt("Semantische Betrachtung", align: left + horizon)[
   #text(size: 1em)[ 
    #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 2em,
    align: top,

      [
        #align(center)[*Besser*]
  
        - Komfort
        - Zeitersparnis
        - Produktivität
      ],
  
      [
        #align(center)[*Ungerechter*]
  
        - Für wen?
        - Welche Nachteile?
      ],
  
      [
        #align(center)[*Teurer*]
  
        - Für wen?
        - Welche Kosten?
      ],

    )
  ]


  #speaker-note[
    Bei der Semantik schaut man sich ja die Bedeutung von Wörtern im Kontext an.
    Auf der Letzten Folie habe ich ja die Aspekte Besser, ungerechter und Teurer Herausgearbeitet.
    Aber was das Genau Bedeutet geht daraus ja noch nicht hervor.

    Besser könnte beispielsweise mehr Komfort, Zeitersparnis 
    oder einen wirtschaftlichen Vorteil bedeuten.

    Je nachdem, ob man die Situation aus Sicht eines Nutzers, 
    eines Unternehmens oder der Gesellschaft betrachtet, 
    kann die Bewertung unterschiedlich ausfallen.
  ]
]

#swt("Problematik der Leitfrage",align: center+horizon)[
  #text(size: 1.3em)[
    Mehrdeutige Begriffe 

    ↓

    Unterschiedliche Perspektiven

    #rotate(90deg, sym.arrow.double)

    *Interpretationsspielraum*
  ]
  #speaker-note[
    Man hat also das Problem, das man sich Zusammenhänge dazuerfinden muss wenn es sie nicht gibt.
    Dadurch sind die Bewertungskriterien mehrdeutig und verschiedene Perspektiven 
    führen zu unterschiedlichen Bewertungen.

    Damit dieses Problem eingegrenz wird, kann zuerst ein Untersuchungsrahmen festgelegt werden.
      
    Dadurch versucht man den Interpretationsspielraum einzugrenzen
    ]
]

#swt("Methodisches Vorgehen",)[
  #speaker-note[
    Es stellt sich die Frage: Aus wessen Sicht soll überhaupt bewertet werden?
  
    Diese Eingrenzung hat in meiner Arbeit vor allem in der Einleitung stattgefunden.
    Da habe ich bereits festgelegt, dass der Fokus auf den Auswirkungen für 
    Einzelpersonen innerhalb der Gesellschaft liegt.
  
    Damit ist zwar klar, aus welcher Perspektive die Leitfrage betrachtet werden soll, 
    allerdings bleibt noch offen, worüber eigentlich gesprochen wird.
  
    Das Subjekt in der Frage ist erstmal KI. Da das aber zu allgemein ist, habe ich 
    die Definition davon auf die Arbeit weiter eingeschrenkt.
  
    Diese Einordnung habe ich über die Begriffsdefinition von KI gelößt.
  ]

  #text(size: 0.8em)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 2em,
      align: top,
  
      [
        #text(size: 1.3em)[
          *Bestimmung der Perspektive*
          #v(0.5em)
          #pause
          - Fokus auf Einzelpersonen in der Gesellschaft  
          - Bewertung aus Nutzersicht  
          - Eingrenzung der Betrachtung
          #pause
        ]
      ],
  
      [
        #text(size: 1.3em)[
          *Subjekt der Fragestellung*
          #v(0.5em)
          #pause
          - KI als Ausgangspunkt der Leitfrage  
          - Begriff ist sehr allgemein  
          - daher weitere Eingrenzung notwendig  
          - erfolgt über Begriffsdefinition
        ]
      ]
    )
  ]
]

#swt("Mediale Umsetzung",)[
  #only(2)[#link("/home/bennet/Syncthing/Bennet Verzeichnis/01_Schule/TGI-J1/Seminarkurs/Seminarkurs_PC_X1/04_mediale_umsetzung/mediale_umsetzung.mp4")[▶ Play]]
  #speaker-note[
    Zusätzlich sehe ich die Frage auch Grundlegend für die Arbeit.
    Deshalb habe ich genau dazu meine Mediale Umsetzung Gestaltet. 
    Die würde ich jetzt gerne einschieben.

    _Switch zur Medialen Umsetzung_
  ]
]


#swt("Betrachteter Rahmen", align: center+horizon)[
  #text(size: 1.3em)[
    *Zusätzliche Einschränkung*
    
    Systeme die _Alltagsrelevant_ sind
  ]

  #speaker-note[
    In der Medialen Umsetzung habe ich versucht eine Definition die man 
    oft antrifft zu verdeutlichen:

    _
    Künstliche Intelligenz bezeichnet Systeme, die Aufgaben ausführen, die typischerweise 
    menschliche Intelligenz erfordern.
    _

    Im Zuge der Seminararbeit habe ich aber noch auf _Alltagsrelevante_ Systeme eingeschränkt 

    Damit ist der Rahmen für die Beantwortung der Leitfrage gegeben.
  ]
]

#swt("Analyse des Hauptteils",align: center+horizon)[
  #text(size: 2em)[
    *Der Weg zur Antwort*
  ]

  #v(1em)

  #text(size: 1em)[
    Wie die Struktur der Arbeit entstanden ist
  ]

  #speaker-note[
    Für die Beantwortung möchte ich jetzt nicht die gesamte Arbeit nacherzählen sondern eher, 
    wie ich zur gewählten Struktur gekommen bin. Die Reihenfolge wie der Hauptteil aufgebaut 
    ist, finde ich fast genau so wichtig wie der Inhalt.

    Deshalb möchte ich im Folgenden vor allem den Gedankengang hinter den einzelnen
    Kapiteln erläutern.
  ]
]

#swt("Begriffseinordnung",align: center+horizon)[
  #only(1)[
    #text(size: 1.3em)[
      *Ziel*

      Grundwissen schaffen durch\
      Didaktische Reduktion

      Verweise im weiteren Verlauf
    ]
  ]

  #only(2)[
    #text(size: 1.3em)[
      *Didaktische Entscheidungen*

      // Auswahl einer Stellvertretenden Technologie
    ]

    #v(0.5em)

    #text(size: 1em)[ 
      #grid(
      align: top,
      columns: (1fr, 1fr, 1fr),
      gutter: 2em,
        [
          *Exemplarisches Lernen*

          Künstliche neuronale Netze als Stellvertretende Technologie
        ],

        [
          *Strukturierung*

          Gemeinsame Grafik

          als Bezugspunkt für spätere Kapitel
        ],

        [
          *Quantitative Reduktion*

          Fokus auf notwendiges bezüglich der Arbeit
        ],


      )
    ]
  ]
  #speaker-note[
    #only(1)[
      Nach der Frage _"Was ist eigentlich KI"_ habe ich im Kapitel Begriffseinordnungen 
      auch noch die Erklährung wie viele Systeme überhaupt funktionieren angehängt.
      
      Damit wollte ich beim Leser ein Grundwissen vermitteln, auf dem die Arbeit aufbauen kann.
      
      Zusätzlich Konnte ich im Laufe der Arbeit bei Technischen Hintergründen immer wieder
      auf diese Vereinfachte Darstellung verweisen anstatt technische Zusammenhänge 
      mehrfach neu zu erklären.
    ]

    #only(2)[
      Beispielhaft habe ich hier die Funktion von Künstlichen neuronalen Netzen erklährt.
      Ich habe mich für dieses Beispiel entschieden, da es gut zur veranschaulichung der
      Analyseaspekten dient. 
      Außerdem ist die Funktion im Grunde genommen recht einfach.
      Dabei war ich mir natürlich bewust, dass nicht alle KI-Systeme auf
      diesen Netzen basieren.

      Damit war die Begriffseinordnung abgeschlossen und ich konnte mit den einzelnen 
      Analyseaspekten weiter machen.
    ]
  ]
]

#swt("Das „bessere” Leben", align: center+top)[
  #text(size: 1.3em)[
    *Dialektische Struktur*
  ]

  #v(0.5em)

  #text(size: 1em)[ 
    #grid(
    align: top,
    columns: (1fr, 1fr, 1fr),
    gutter: 2em,

      [
        #uncover("1-")[
          *These*

          KI macht das Leben _besser_
        ]
      ],

      [
        #uncover("2-")[
          *Antithese*
  
          KI hat _Grenzen_
        ]
      ],
      
      [
        #uncover("3-")[
          *Synthese*

          Differenzierte Bewertung des Aspekts _besser_
        ]
      ],


    )
  ]


  #speaker-note[
    #only(1)[
      Der Erste Aspekt davon ist der Aspekt _besser_. Hier habe ich mit der Annahme angefangen, 
      dass KI das Leben besser macht. Ich habe also eine These aufgestellt. Diese These habe ich 
      dann durch konkrete fähigkeiten untermauert welche den Nutzen von KI darstellen sollen.

      Hier habe ich mit voller Absicht nur die eine Seite betrachtet.
    ]

    #only(2)[
      im nächsten Schritt wude die Gegenposition durch die Antithese ergänzz. Die behauptet,
      dass KI Grenzen hat.
      Dadurch hat man zwei unabhängige Perspektiven die wichtige Erkenntnisse Liefern.

    ]

    #only(3)[
      im letzten Schritt konnte dann eine Synthese aus den Positionen gebildet werden. 
      Die hat jetzt die Eigenschaft, das sie weder nur Positiv noch nur Negativ ausfällt, 
      weil beide Seiten in die Bewertung mit eingeflossen sind.

      Nach der Synthese war der erste Analysepunkt dann auch schon abgeschlossen und es ging mit 
      _teurer_ weiter.
    ]
    //Potential zum Erweitern.
  ]
]


#swt("Herleitung des Aspekts „teurer“",align: top+center)[
  #text(size: 0.98em)[
  *„teurer“*\
  #uncover("1-")[
    ↓\
    Zu allgemeiner Begriff
  ]\
  #uncover("2-")[
    ↓\
    Ressourcen\
    ↓\
    Kosten
  ]\
  #uncover("3")[
    ↓\
    Kosten von KI
  ]
  ]


  #speaker-note[
    #only(1)[
      Diesen Aspekt fand ich deutlich schwerer greifbar als den Punkt besser.

      Während man sich unter einem besseren Leben relativ schnell etwas vorstellen kann,
      ist teurer erstmal ein sehr allgemeiner Begriff.

      Deshalb bin ich hier schrittweise vorgegangen und habe versucht,
      den Begriff immer weiter einzugrenzen.
    ]

    #only(2)[
      Die erste Frage war für mich: Was wird überhaupt teurer?

      Dabei bin ich auf Ressourcen gestoßen. Denn letztendlich entstehen Kosten
      dadurch, dass Ressourcen benötigt und verbraucht werden.

      Das Ressourcen-Kapitel dient deshalb vor allem dazu, die Grundlage für die spätere 
      Analyse zu schaffen.

      Ich habe also zunächst einen allgemeinen Zusammenhang betrachtet, bevor ich auf KI 
      eingegangen bin. Wegen dieser Algemeinen Betrachtung habe ich dem Thema auch ein gesamtes 
      Kapitel gewidmet
    ]

    #only(3)[
      Im nächsten Schritt konnte ich diese allgemeinen Überlegungen dann auf KI-Systeme übertragen.

      Dafür gab es das Kapitel Kosten von KI.

      Dort habe ich die zuvor erarbeiteten Ressourcen-Aspekte mit den technischen Grundlagen 
      aus der Begriffseinordnung verknüpft und auf das konkrete Beispiel KI angewendet.

      ich habe also aus einer Kette an zusammenhängen von einer algemeingültigen information hier 
      aufs konkrete geschlossen
    ]
  ]
]


#swt("Gerechtigkeit", align: center+horizon)[
  #text(size: 1.2em)[
    *Gerechtigkeit ist nicht eindeutig definiert*
  ]

  #v(1em)

  #uncover(2)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 2em,
    align: top,

    [
      *Distributive*
      
      Wer bekommt was?
    ],

    [
      *Korrektive*
      
      Ausgleich von Schäden
    ],

    [
      *Biblische*
      
      Verantwortung
      und Nächstenliebe
    ],
  )
  ]

  #speaker-note[

    #only(1)[
      Zum Schluss habe ich dann noch den letzten Begriff aus der Leitfrage betrachtet.

      Im Vergleich zu den anderen beiden Aspekten fand ich diesen Teil deutlich schwieriger zu 
      bearbeiten. Bei besser konnte man relativ schnell nach Vorteilen und Nachteilen suchen und 
      bei teurer konnte man über Kosten und Ressourcen argumentieren.

      Bei ungerechter stellt sich aber zuerst die Frage, Was überhaupt gerecht ist?
      Weil ob etwas ungerechter wird, kann man nur beurteilen, wenn man vorher einen Maßstab hat, 
      an dem man das festmacht.
    ]
    
    #only(2)[
      Deswegen habe ich nicht direkt mit KI angefangen, sondern mir zunächst verschiedene 
      Vorstellungen von Gerechtigkeit angeschaut.

      Dabei habe ich mich für die distributive Gerechtigkeit, die korrektive 
      Gerechtigkeit und den biblischen Gerechtigkeitsbegriff entschieden.

      Diese Begriffe bilden dann die Grundlage für die Bewertung der Auswirkungen von KI.
      Die Bewertung habe ich für jeden Begriff einzeln gemacht.
    ]  
  ]
]

#swt("Zusammenführung der Analyse",align: horizon+center)[
  #grid(
    columns: (1fr, auto, 1fr, auto, 1fr),
    align: center,

    [besser],
    [+],
    [teurer],
    [+],
    [ungerechter],
  )

  #v(1em)

  #rotate(90deg, sym.arrow.double)

  #v(1em)

  *Beantwortung der Leitfrage*

  #speaker-note[
    Damit waren die drei Begriffe aus der Leitfrage unabhängig voneinander untersucht.
    Dadurch habe ich schon wichtige Erkänntnisse gewinnen können.

    Die Leitfrage stellt die Begriffe ja aber in einen direkten Zusammenhang.
    Deshalb mussten die einzelnen Ergebnisse am Ende wieder zusammengeführt werden.

    Erst dadurch konnte die Leitfrage als Ganzes beantwortet werden.

    Im Fazit habe ich die Aspekte dann in die Frage _wieder eingesetzt_

    Genau darauf möchte ich jetzt noch einmal zurückkommen und die Ergebnisse vorstellen, 
    die dabei herausgekommen sind.
  ]
]


#swt("Warum Differenzierung nötig ist", align: left+top)[
  #text(size: 1.3em)[
    KI ist nicht gleich KI

    - Größe des Modells
    - Anwendungsbereich 
    - Ressourcenverbrauch
    - Datenbedarf und Trainingsumfang
  ]
  #speaker-note[
    Bei der Zusammenführung der Ergebnisse ist noch ein weiteres Problem aufgefallen.

    Die betrachteten KI-Systeme unterscheiden sich teilweise sehr stark voneinander.
    ein Empfehlungssystem hat beispielsweise ganz andere Anforderungen als ein Sprachmodell.

    Dadurch unterscheiden sich auch die benötigten Ressourcen, die Einsatzgebiete und letztendlich 
    die Auswirkungen auf die einzelnen Analyseaspekte.

    Für die Bewertung der Leitfrage bedeutet des, dass man die Ergebnisse nicht einfach 
    auf alle KI-Systeme übertragen kann.
  ]
]

#swt("Konsequenzen für die Bewertung",align:center+horizon)[

  #text(size: 1.1em)[
    Eine vollständige Bewertung aller KI-Systeme wäre nicht möglich

    ↓

    exemplarische Betrachtung statt Vollständigkeit
  ]

  #speaker-note[
    Aus dieser Unterschiedlichkeit der Systeme ergeben sich für die Leitfrage ein paar wichtige 
    Konsequenzen.
    Wenn man das wirklich vollständig machen wollte, müsste man sehr viele KI-Systeme einzeln 
    untersuchen und jeweils ihren Nutzen, ihre Kosten und die Auswirkungen auf Gerechtigkeit 
    bewerten. Das ist im Rahmen der Arbeit aber nicht umsetzbar.

    Deshalb habe ich mir stattdessen typische Beispiele rausgenommen und daran gezeigt, wie sich 
    die Unterschiede grundsätzlich auswirken.

    Dadurch bekommt man kein vollständiges Bild, aber eine brauchbare Struktur, um die Leitfrage 
    trotzdem sinnvoll zu bearbeiten.
  ]
]

#swt("Ergebnis der Analyse", align: center+horizon)[

  #text(size: 1.2em)[
    #grid(
      columns: (1fr, auto),
      align: top+left,

    [
    KI kann das Leben
    ],

    [
    - *besser machen*
    - *Kosten verursachen*
    - *Ungerechtigkeiten verstärken*
    ]
    )
    
    ↓

    *abhängig vom jeweiligen System*
  ]

  #speaker-note[
    Am Ende zeigt sich, dass KI durchaus einen klaren Nutzen haben kann, vor allem bei gut 
    passenden Anwendungen.

    Gleichzeitig entstehen aber je nach System auch Kosten, zum Beispiel durch Energieverbrauch 
    oder Aufwand im Training.

    Und in manchen Fällen kann KI auch bestehende Ungleichheiten verstärken.
    Entscheidend ist deshalb nicht nur die Technologie an sich, sondern immer das konkrete 
    System und sein Einsatzbereich und vorallem die Regulierung.
  ]
]

// #swt("Beantwortung der Teilaspekte", align: left + top)[
//   #text(size: 1em)[
//   *Macht KI das Leben besser?* \
//   Besonders bei klaren und wiederkehrenden Aufgaben kann KI einen deutlichen Mehrwert schaffen.


//   *Macht KI das Leben teurer?* \
//   Je nach System entstehen finanzielle, ökologische und gesellschaftliche Kosten.


//   *Macht KI das Leben ungerechter?* \
//   Bestehende Ungerechtigkeiten können verstärkt werden.


//     #speaker-note()[
//       #text(size: 0.9em)[
//         - KI kann einen klaren Nutzen schaffen, insbesondere bei gut
//           definierbaren und wiederkehrenden Aufgaben.
    
//         - Die Kosten fallen je nach System sehr unterschiedlich aus.
//           Neben Geld spielen auch Energieverbrauch und gesellschaftliche
//           Auswirkungen eine Rolle.
    
//         - KI führt nicht automatisch zu mehr Ungerechtigkeit.
//           Sie kann bestehende Ungleichheiten verstärken, wenn keine
//           wirksamen Gegenmaßnahmen existieren.

//         - Gegenmaßnamen sind zum Beispiel funktionieren korrektive 
//           Instrumente wie das Klagen gegen Uhrheberrechtsverstöße

//         - Die Antwort auf die Leitfrage hängt deshalb stark vom
//           betrachteten KI-System ab.
//       ]
//     ]
//   ]
// ]

// #swt("Fazit", align: left + top)[
//   #text(size: 0.9em)[
//     Die Leitfrage lässt sich nicht pauschal beantworten.

//     KI kann das Leben

//     - besser machen,
//     - Kosten verursachen und
//     - bestehende Ungleichheiten verstärken.

//     Entscheidend ist, welches System betrachtet wird
//     und wie dessen Einsatz gestaltet wird.
//   ]

//   #speaker-note[
//     #text(size: 0.8em)[
//       Die Arbeit zeigt, dass es nicht sinnvoll ist, von „der KI“ zu sprechen.

//       Unterschiedliche Systeme haben unterschiedliche Auswirkungen 
//       auf Nutzen, Kosten und Gerechtigkeit.

//       Kleine und spezialisierte Systeme können einen hohen Nutzen 
//       bei vergleichsweise geringen Kosten bieten.

//       Große Systeme bieten oft mehr Möglichkeiten, verursachen aber 
//       auch höhere Kosten und werfen häufiger Fragen der Gerechtigkeit auf.

//       Deshalb lautet die Antwort auf die Leitfrage:

//       Dass die Auswirkungen vom jeweiligen System und 
//       dessen gesellschaftlicher Einbettung ababhängen.
//     ]
//   ]
// ]