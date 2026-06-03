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
    logo: image("/assets/bilder/jgdsLogo.png",width: 3.5cm)
  ),
  
  // Überschreibung der Standartfarben
  config-colors(
    primary: primary-color,
    secondary: secondary-color,
    tertiary: rgb("#448C95"),
    neutral-lightest: rgb("#ffffff"),
    neutral-darkest: rgb("#000000"),
  ),
)

#set par(justify: true) // nur zum Testen




#my-title-slide()

//Ausreizen der Gesamten Folienfläche
#swt("Test", align: top+right)[
  #lorem(100)
]

#swt("Test1", align: top+right)[
  Auch Test1
]
#swt("Test2", align: top+right)[
  Auch Test
]

