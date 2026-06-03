#import "@preview/touying:0.7.3": *
#import themes.university: *

//Farben von der Seminarkurs Vorlage
#let primary-color = rgb("#004893")
#let secondary-color = color.mix(color.rgb(100%, 100%, 100%, 60%), primary-color, space: rgb)


#let c1 = rgb("#2e7d32")
#let c2 = rgb("#8a32b3")
#let c3 = rgb("#c62828")
#let c4 = rgb("#ef6c00")

//
#let cl(color, body) = {
  text(
    fill: color,
    weight: "bold",
    body,
  )
}



//Vereinfachung der eigentlichen Funktion und Anpassung auf eigenen Zewck
#let swt(title, ..args) = {

  slide(
    config: utils.merge-dicts(
      config-store(
        footer-b: self => [],
      ),
      config-page(
        header: self => {
          set std.align(top)
          grid(
            rows: (auto, auto),
            row-gutter: 3mm,
            // Progress Bar
            components.progress-bar(
              height: 10pt,                 // Höhe Progresbar verändern
              self.colors.primary,
              self.colors.tertiary,
            ),

            // Header-Zeile
            grid(
              columns: (auto, 1fr, auto),
              column-gutter: .5em,
              inset: (x: .5em),
              // Links: Titel
              
              std.align(center+horizon, 
                move(
                  dx: .5em,                 //title verschieben
                  dy: 0em,                  //title verschieben
                  text(
                    fill: self.colors.primary,
                    weight: "bold",
                    size: 1.2em,
                    title,
                  )  
                )
              ),
              // Mitte: frei
              [],
              // Rechts: Logo
              std.align(center+horizon, move(
                dx: 0em,                  // Logo verschieben
                dy: 0em,                  // Logo verschieben
                self.info.logo,
              )),
            ),
          )
        },

        margin: (top: 4em, bottom: 4em, x: 2em), // Inhalt der Slides verschieben

      ),
    ),
    ..args
  )
}



//Anpassung auf eigenen Zewcke und Ergänzungen
#let my-title-slide() = touying-slide-wrapper(self => {
  
  let body = {
    // Dekorative Kreise aus Seminarkursvorlage übernommen und modifiziert 
    place(top + left, dx: -20%, dy: -65%, circle(radius: 140pt, fill: primary-color))
    place(top + left, dx: -15%, dy: -10%, circle(radius: 60pt, fill: secondary-color))
    place(bottom + right, dx: 20%, dy: 55%, circle(radius: 150pt, fill: secondary-color))
    
    // Logo oben rechts Mit möglichkeit zum Verschieben
    place(top + right, 
      pad(top: -1em, right: -1em, self.info.logo)
    )

    // Originalinhalt
    std.align(center + horizon, {
      block(
        inset: 0em,
        breakable: false,
        {
          text(size: 2em, fill: primary-color, strong(self.info.title))
          if self.info.subtitle != none {
            parbreak()
            text(size: 1.2em, fill: primary-color, self.info.subtitle)
          }
        },
      )
      v(1em)
      text(size: .8em, fill: self.colors.neutral-darkest, self.info.author)
      if self.info.institution != none {
        parbreak()
        text(size: .9em, self.info.institution)
      }
    })
  }
  
  touying-slide(self: self, config: config-common(freeze-slide-counter: true), body)
})

