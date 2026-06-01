#import "@preview/touying:0.7.3": *
#import themes.university: *

// #import "@preview/numbly:0.1.0": numbly

#set text(font: "Source Sans 3")

#show: university-theme.with(
  aspect-ratio: "16-9",
  config-info(
    subtitle: [Kurzvortrag Ergebnis Seminararbeit],
    date: datetime.today(),
    institution: [Johann Georg Doertenbach Schule],
    logo: image("/assets/bilder/jgdsLogo.png", width: 3.5cm),

  ),
)

//#set heading(numbering: numbly("{1}.", default: "1.1"))


#title-slide()

#outline()


#slide[

]