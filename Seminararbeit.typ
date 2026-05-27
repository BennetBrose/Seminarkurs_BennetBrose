// Hier werden alle Packages importiert, die man verwenden möchte
#import "@preview/bubble:0.2.2": *
#import "@preview/acrostiche:0.7.0": *
#import "acronyms.typ": acronyms
#init-acronyms(acronyms)

// Mit diesem Statement wird das durch ein Template das Aussehen des
// Gesamtdokuments festgelegt
#show: bubble.with(
  title: "Seminararbeit",
  // Hier dein Thema eintragen
  subtitle: "Macht KI das Leben besser oder nur ungerechter und teurer?",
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
  #it.supplement #context it.counter.display(it.numbering) - #it.body
]

// Selbstständigkeiterklärung
#align(center)[
  #text(size: 1.75em, weight: "black")[
    Erklärung der wissenschaftlichen Redlichkeit
  ]
]

#block(inset: (top: 1cm, right: 1.5cm, bottom: 2cm, left: 1.5cm))[
  Ich versichere hiermit, dass ich die vorgelegte Seminararbeit eigenständig und ohne fremde
  Hilfe#footnote[Das umfasst auch KI-Werkzeuge wie Chatbots] verfasst, keine anderen als die
  angegebenen Quellen verwendet und die den benutzten Quellen entnommenen Passagen als solche
  kenntlich gemacht habe.

  Diese Seminararbeit ist in dieser oder einer ähnlichen Form in keinem anderen Kurs und/oder
  Studiengang als Studien- oder Prüfungsleistung vorgelegt worden.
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
  ],
)

#pagebreak()

// Verzeichnisse
//selbst eingefügt um die Nummerierung nicht mit Römischen Zahlen zu gestalten
#set heading(numbering: "1.")
#outline(
  depth: 3,
)

#outline(
  title: [Abbildungsverzeichnis],
  target: figure.where(kind: image),
)

// #outline(
//   title: [Tabellenverzeichnis],
//   target: figure.where(kind: table),
// )
//#print-index()

#pagebreak()

// Ab hier beginnt der eigentliche Inhalt

= Einleitung
== Vorwort
#acr("KI") dringt immer weiter in unseren Alltag ein. All dieser technologische Fortschritt
erscheint vielen immer mehr wie eine „Black Mirror #footnote[@brookerBlackMirror2016]"-Episode. Dies
ist eine Serie, die bei Betrachtung des technologischen Fortschritts genauso auch heute spielen
könnte. Sie beleuchtet in fiktiven Szenarien eine Dystopie, in welcher der Mensch die Kontrolle über
sein eigenes Werk verliert und es sich gegen ihn wendet. #footnote[vgl. @BlackMirror, Abschnitt
  „Handlung"]

Aufgrund meines technologischen Interesses verfolge ich schon über einen längeren Zeitraum den
Fortschritt in der Tech-Branche. Eine Quelle, die ich in den letzten zwei Jahren vermehrt
angesteuert habe, ist der YouTube-Kanal #footnote[@LouisRossmann] des US-Amerikaners Louis Rossmann.
Hauptsächlich beschäftigt er sich mit dem "Right to Repair", aber angesichts der aktuellen
Entwicklungen in der KI-Branche zeigt dieses Thema auch vermehrt Präsenz. Seine Inhalte haben meine
Einstellung zu aktuellem Fortschreiten in eine Welt, in welcher viele Produkte hinter Abomodellen
versteckt sind, maßgeblich geprägt. Auch meine Meinung und Vorstellung von KI hat sich somit im
Laufe der letzten Monate verändert, was mich dann auch zu meiner Fragestellung inspiriert hat. Meine
Leitfrage lautet deshalb: „Macht KI das Leben besser oder nur ungerechter und teurer?“

// Im Alltag macht man sich oft wenig Gedanken darüber, welche Auswirkungen das eigene Konsumverhalten
// auf die Gesellschaft, oder eben auch seine eigene Zukunft hat. Deshalb möchte ich mich im Zuge
// dieser Arbeit auch persönlich mit den Auswirkungen meines Nutzungsverhaltens auseinandersetzen.
// Meine Leitfrage lautet deshalb: „Macht KI das Leben besser oder nur ungerechter und teurer?“

== Erläuterung der Fragestellung
Die Spannung, welche ich in meiner Arbeit untersuchen möchte, lässt sich an einem bekannten Beispiel
verdeutlichen. Hier habe ich die Firma OpenAI gewählt, die im Jahr 2015 als gemeinnützige
Organisation mit der Gründungsmission gegründet wurde: „Wir wollen sicherstellen, dass künstliche
allgemeine Intelligenz der gesamten Menschheit zugutekommt. Diese Mission steht hinter allem, was
wir tun." #footnote[@UnsereStruktur] Im weiteren Verlauf wurde das Unternehmen jedoch schrittweise
immer weiter kommerzialisiert. Daraus ergibt sich die Frage, ob es gerecht ist, dass ein solches
Unternehmen, dessen Gewinne maßgeblich von bereitgestellten oder ungeklärt verwendeten Daten
abhängen, Profit erwirtschaftet, während der normale Bürger davon nicht gleichwertig profitiert.

Auch in der Bibel finden wir eine Stelle, an der man Parallelen zu den gigantischen Tech-Konzernen
schlagen kann. Amos spricht über die fetten Kühe. Damit meint er die wohlhabende Schicht, welche auf
Kosten der Armen lebt. Dieses Verhalten wird durch Amos scharf kritisiert.
#footnote[vgl.@Luther1912Bibel1999, Amos 4, Verse 1–4] Auch aus diesem Aspekt heraus lässt sich die
Frage aus biblischer Sicht beleuchten.

== Methodisches Vorgehen
In der Seminararbeit soll es nicht um die konkrete Beantwortung der Frage gehen, da diese aufgrund
des enormen Ausbreitungsgrades des KI-Begriffs nicht in Schwarz-Weiß zu betrachten ist. Daher werde
ich schrittweise einzelne Aspekte abwägen, um ein breiteres Spektrum der Anwendungsfälle abbilden zu
können. Ich möchte durch das Verfolgen von Trends in der KI-Branche herausfinden, welche Aspekte des
bürgerlichen Lebens sich verbessern, wo Profit aus dem KI-Boom geschlagen werden kann und wo der
normale Bürger leidet, an Stellen, welche er tagtäglich zu spüren bekommt, oder auch scheinbar
verdeckte.

#pagebreak() // erstmal nur zur Übersicht

= Begriffseinordnungen
== Begriffsbestimmung: Welche KI wird betrachtet?

„*KI-System*“ ein maschinengestütztes System, das für einen in unterschiedlichem Grade autonomen
Betrieb ausgelegt ist und das nach seiner Betriebsaufnahme anpassungsfähig sein kann und das aus den
erhaltenen Eingaben für explizite oder implizite Ziele ableitet, wie Ausgaben wie etwa Vorhersagen,
Inhalte, Empfehlungen oder Entscheidungen erstellt werden, die physische oder virtuelle Umgebungen
beeinflussen können; #footnote[@RegulationEU20242024, Artikel 3, Absatz 1]

Dies ist die im Gesetzestext des #acr("EU AI Act") verwendete Definition, welche für die
Beantwortung der Ausgangsfrage noch eingegrenzt wird. Sie beschreibt, was ein KI-System ist, nicht
aber, wozu es eingesetzt wird. Um die ethische Komplexität zu minimieren, werden die
Anwendungsfelder der betrachteten KI-Systeme bezüglich deren Zielgruppe sortiert und gefiltert.
Hauptsächlich soll sich mit solchen beschäftigt werden, welche Anwendungsfelder bieten, die direkt
für den Alltag eine Rolle spielen und mit denen der allgemeine Nutzer ohne Spezialisierung umgehen
kann.

Beispiele für solche Systeme finden sich in unterschiedlichen Bereichen des Alltags. Weit verbreitet
sind textbasierte Systeme wie ChatGPT oder Claude, welche zur Informationssuche oder Texterstellung
genutzt werden. Auch Bildgeneratoren wie Midjourney erfüllen die geforderten Rahmenbedingungen.
Empfehlungsalgorithmen wie etwa auf Plattformen wie YouTube oder Spotify sowie Sprachassistenten wie
beispielsweise Alexa oder Google Assistant werden auch mit einbezogen.

Systeme, deren Nutzen zugeschnitten auf spezialisierte Felder wie beispielsweise autonome
Waffensysteme oder medizinische Diagnosesoftware ist, werden daher ausgeschlossen. Diese und weitere
weisen die Gemeinsamkeit auf, dass sie in geschlossenen, spezialisierten Umgebungen operieren und
keinen direkten Kontakt zum allgemeinen Nutzer haben. Die betrachteten Systeme hingegen zeichnen
sich durch eine offene Schnittstelle aus, die ohne technische Vorkenntnisse zugänglich ist.

#pagebreak() // erstmal nur zur Übersicht

== Weshalb technische Grundlagen

"Jeder beurteilt nur dasjenige richtig, was er kennt, und ist darin ein guter Richter"
#footnote[@NikomachischeEthikUbersetzt S. 3, Z. 13f]

Dieses Zitat von Aristoteles verdeutlicht, dass ein fundiertes Urteil nur auf Grundlage
ausreichenden Wissens möglich ist. Da im weiteren Verlauf dieser Arbeit eine Bewertung von #acr(
  "KI",
)-Systemen vorgenommen wird, ist es zunächst erforderlich, deren technische Grundlagen zu verstehen.

Im folgenden Kapitel werden daher die zentralen Funktionsweisen von #acr("KI")-Systemen erläutert,
um darauf aufbauend eine differenzierte Bewertung ihrer Auswirkungen vornehmen zu können.

== Was sind LLMs <was_sind_llms>

#v(0.5em)
#figure(
  image("grafiken/ki_hierarchie.drawio.png", width: 95%),
  caption: [Hierarchie der KI-Teilbereiche],
) <hierarchie_teilbereiche>
#v(-0.5em)

#text(size: 0.9em)[Eigene Darstellung, angelehnt an #footnote[vgl. @DeepLearningVs Absazt Was ist-
    Deeplearning, Machinelearning]]

#acrpl("LLM") wie jene von OpenAI basieren auf sogenannten neuronalen Netzen und der
Transformer-Architektur. Wie gut in der stark vereinfachten @hierarchie_teilbereiche zu erkennen,
besteht der Wissenschaftsbereich der KI aus vielen untergeordneten Technologien, darunter auch das
*#acr("ML")*. Dieser Zweig der KI erfordert einen großen Datensatz an strukturierten Daten, um
effektiv Vorhersagen oder Entscheidungen treffen zu können. #footnote[vgl. @DeepLearningVs]

Diesem Zweig der Forschung entspringt auch das *#acr("DL")*. Verwendet werden hier, wie man am Namen
ableiten kann, *tiefe*, mehrschichtige neuronale Netze, welche darauf trainiert werden, in sehr
großen unstrukturierten Datensätzen effektiv Muster zu erkennen. #footnote[vgl. @bildungWasIstKI2024
  Absatz "Deep Learning"]

== Künstliche neuronale Netze <knn>
#v(0.5em)
#figure(
  image("grafiken/künstliches_neuron.drawio.png", width: 88%),
  caption: [Künstliches Neuron],
) <kuenstliches_neuron>
#v(-0.5em)
#text(size: 0.9em)[Eigene Bearbeitung der Originaldarstellung. #footnote[vgl.
    @ArtificialNeuronModelDeutschpng CC BY-SA 3.0]
]

In @was_sind_llms wurden mehrmals #acrpl("KNN") als fundamentale Technologie für KI erwähnt.
Aufgebaut sind diese Netze aus vielen einzelnen #acrpl("KN"), in @kuenstliches_neuron vereinfacht
dargestellt. Sie sind im Grunde genommen mathematische Funktionen, die vom Prinzip biologischer
Neuronen des menschlichen Gehirns inspiriert sind, daher auch deren Name. #footnote[vgl.
  @BrockhausNeuronaleNetze Abschnitt: Neuronale Netze (Informatik)]

Das #acr("KN") in @kuenstliches_neuron agiert nach dem #acr("EVA")-Prinzip und lässt sich in
Abschnitte einteilen. Der erste ist die *Eingabeschicht*, diese kann beliebig viele Eingabewerte
$x_1$ bis $x_n$ entgegennehmen, beispielsweise Pixel eines Bildes oder Wörter eines Textes. Jeder
Eingabewert wird danach mit festgelegten *Gewichtungen* in seinem Einfluss auf den Ausgabewert
vermindert oder verstärkt. #footnote[vgl. @kinnebrockNeuronaleNetzeGrundlagen2018 S. 16, 1.2.1 Das
  Neuron] Aus mathematischer Sicht werden $x_n$ mit $w_n$ multipliziert. In der
*Übertragungsfunktion* werden schließlich die Ergebnisse aller Multiplikationen des vorherigen
Abschnittes summiert, mathematisch dargestellt als $sum_(i=1)^(n) x_i dot w_i$ Diese Summe wird zum
Schluss in die *Aktivierungsfunktion* $f$ eingesetzt, um den *Ausgangswert* $y$ zu erhalten. Diese
werden in ihrem Wertebereich durch die Art der Funktion begrenzt. #footnote[vgl.
  @onlineKuenstlicheNeuronaleNetze2025; @jornfischerGrundlagenNeuronaleNetze S. 23, Die
  Transferfunktionen] Die Ausgänge mehrerer einzelner #acrpl("KN") können an Eingänge weiterer KNs
geschaltet werden, um so große Netze zu bilden.



== Trainieren von künstlichen neuronalen Netzen <trainieren>

Die #acrpl("KNN") haben jetzt sehr viele Gewichtungen, welche vor dem Training mit zufälligen Werten
festgelegt werden. #footnote[vgl. @loockNeuralNetworksBasis2025]

Die Frage ist jetzt: Warum muss das Netz trainiert werden? Das lässt sich an einem Beispiel
verdeutlichen. Angenommen, man gibt an die Eingänge des Netzes die Pixelwerte eines Hundebildes. Am
Ausgang erwartet man eine Eins für *Hund*. Mit den zufällig generierten Gewichtungen erhält man aber
einen zufälligen Wert und nicht die erwartete *Eins*. Deshalb muss das Netz trainiert werden.

Dafür benötigt man einen Datensatz von vielen Eingangsdatensätzen mit den dazugehörigen Ausgaben.
Nach dem Anlegen eines Datensatzes wird vereinfacht gesagt über eine sogenannte Fehlerfunktion
berechnet, ob die Gewichtungen zu groß oder zu klein sind. Schließlich werden sie angepasst und der
Durchlauf beginnt von neuem. #footnote[vgl. @bildungWasIstKI2024;
  @jornfischerGrundlagenNeuronaleNetze S. 35, Fehlerrückführung]

Nach dem Training sollte es möglich sein, ein beliebiges Hundebild am Eingang anzulegen und mehr
oder weniger genau an die *Eins* für Hund am Ausgang zu gelangen.

In mehrschichtigen Netzen ist es ohne Weiteres schwierig, herauszufinden, wo die Quelle des
resultierenden Fehlers ist. Dafür nutzt man Rückpropagierung (engl. Backpropagation), um
mathematisch die Fehlerquelle zu bestimmen und die Gewichtungen anzupassen. #footnote[vgl.
  @jornfischerGrundlagenNeuronaleNetze S. 38, Gewichtsänderung versteckte Schicht] Dies benötigt
allerdings, je komplexer das Netz ist, immer mehr Durchläufe.

Dieses Prinzip des Trainings wird überwachtes Lernen genannt. Hier sind der Eingabe- und der
Ausgabewert bekannt, nur der Weg dahin muss gefunden werden. #footnote[vgl.
  @Kriesel2007NeuralNetworks S. 55, Abschnitt 4.1.3] Dies ist nur eine von mehreren Arten des
Lernens. Die andern basieren aber genauso auf dem Prinzip, der Teilung zwischen Lern- und
Abfrage-Modus. #footnote[vgl.
  @BrockhausNeuronaleNetze] Überwachtes Lernen als Beispiel zeigt gut, das Trainieren von immer
größeren Systemen auf Grund von zyklischer Optimierung des Systems sehr viele Rechenressourcen und
somit Energie benötigt.


#pagebreak() // erstmal nur zur Übersicht
= Das "bessere“ Leben durch KI

Auch wenn die technische Umsetzung reibungslos funktioniert, bedeutet dies nicht, dass daraus auch
ein Mehrwert generiert werden kann. Deshalb sollen in diesem Kapitel die Vorteile der #acr(
  "KI",
)-Systeme dargelegt werden. Dafür werden übergeordnete Fähigkeiten, aber auch konkrete Anwendungen
analysiert.

== Fähigkeiten aktueller KI-Systeme <fähigkeiten>

Anhand der technischen Umsetzung wie in @trainieren dargestellt lassen sich durch unterschiedliche
Trainingsverfahren Modelle entwickeln, welche je nach Ausrichtung spezifische Stärken in
unterschiedlichen Disziplinen aufweisen.


*Mustererkennung:* Durch diese Fähigkeit ist es Modellen möglich, Strukturen und Regelmäßigkeiten in
zuvor unbekannten Datensätzen zu identifizieren. Dazu erkennen sie statistische Zusammenhänge und
können so Aussagen über neue Datensätze machen.

*Vorhersage:* Die KI-Systeme sind auf Grund ihres Trainings in der Lage, statistische Vorhersagen
über zuvor unbekannte Situationen zu treffen. Voraussetzung dafür ist, dass es Muster in ähnlichen
Situationen identifizieren kann und diese auf neue Fälle übertragen, um daraus eine entsprechende
Vorhersage zu treffen.

*Generierung:* KI-Systeme, welche die Fertigkeit des Generierens beherrschen, sind in der Lage, auf
Grundlage erlernter Muster neue Inhalte zu erzeugen, welche in ihrer Struktur den Trainingsdaten
entsprechen.

*Interaktion:* Diese Fähigkeit ermöglicht es KI-Systemen, durch die Verarbeitung eines
Kommunikationsmediums mit Menschen oder anderen Systemen zu kommunizieren und so wechselseitig
aufeinander zu reagieren.

An der Auflistung wird deutlich, dass die Fähigkeiten aufeinander aufbauen und teilweise miteinander
kaskadiert sind. Dadurch können sie kombiniert werden, um komplexere Systeme und Funktionalitäten zu
ermöglichen. Empfehlungsalgorithmen beispielsweise kombinieren Mustererkennung und Vorhersage.
Zuerst werden Daten über das Nutzerverhalten auf wiederkehrende Strukturen analysiert. Auf dieser
Grundlage wird eine statistische Prognose über Interessen oder zukünftiges Verhalten erstellt.
#footnote[vgl. @hirtRecommenderSystems2021 S. 69-70 "Herausforderungen für Empfehlungssysteme"]

Bildgenerierende Systeme nutzen nicht nur Kombinationen von mehreren Fähigkeiten, sondern auch eine
Kaskadierung von Prozessen. Zuerst wird ein Prompt durch ein Sprachmodell verarbeitet, welches die
gewünschte Bildbeschreibung möglichst präzise ausformuliert. Anschließend kann diese Beschreibung an
ein Diffusionsmodell übergeben werden, welches die beschriebenen Elemente aus einem zufälligen
Rauschen konstruiert. #footnote[vgl. @noecker-priorBildgenerierungMitKuenstlicher S. 1,
  "Text-Bild-Modell"] Es werden also Mustererkennung, Vorhersage und Generierung genutzt.

#acrpl("LLM") stellen eine komplexe Form der KI dar, da sie sehr viele der grundlegenden Fähigkeiten
vereinen. Sie verbinden Mustererkennung, Vorhersage, Generierung sowie Interaktion, um Prompts
entgegenzunehmen, Kontextzusammenhänge zu erfassen und basierend auf dem gegebenen Kontext passende
Antworten vorherzusagen, so wie neue Inhalte zu erzeugen. Wie die Bezeichnung "Language" (Sprache)
schon andeutet, sind die Modelle primär auf Sprachverarbeitung optimiert. Dies wird zum Problem,
wenn der Prompt Fähigkeiten erfordert, die über Sprachverarbeitung hinausgehen. Um diese Grenzen zu
überwinden, nutzen manche KI-Systeme Sprachmodelle zusammen mit anderen Modellen wie beispielsweise
Bildgeneratoren. Fordert ein Prompt die Generierung eines Bildes, wird diese Aufgabe automatisch an
das passende Modell weitergegeben. #footnote[vgl. @naveedComprehensiveOverviewLarge2024 S. 32,
  "Applications"]

All diese Beispiele zeigen auf, dass durch viele #acr("KN"), welche recht simpel aufgebaut sind,
scheinbar sehr intelligente Systeme konstruiert werden können. Diese scheinbare Intelligenz stößt
aber bei bestimmten Aufgaben, die über statistische Mustererkennung hinausgehen, an ihre Grenzen.

== Grenzen aktueller KI-Systeme <grenzen>

Aktuelle KI-Systeme werden in der Forschung als sogenannte (schwache) "weak" KI bezeichnet. Sie
grenzen sich vom Menschen ab, da sie ein begrenztes Aufgabenspektrum abdecken. So können sie zwar
manche Aufgaben verrichten, andere aber gar nicht. Dieses gewünschte Verhalten wird als #acr("AGI"),
zu Deutsch künstliche allgemeine Intelligenz, bezeichnet. Dieses theoretische Konzept soll die
menschliche Intelligenz in allen Aspekten nachahmen oder sogar übertreffen und sich so nicht von ihr
unterscheiden lassen. Durch die Bedingungen der schwachen KI und der technischen Limitierungen
müssen manche Aspekte mit Vorsicht genossen werden.

In @fähigkeiten wurde die Fähigkeit, Inhalte zu erstellen, eingeführt. Wenn durch einen Prompt
menschliche Emotionen ins Spiel kommen, muss die Art und Weise betrachtet werden, wie die
generierten Antworten entstehen. Zuerst müssen Trainingsdaten auf Muster analysiert werden. So sind
die Systeme in der Lage, festzustellen, wie Menschen auf Emotionen reagieren. Auf diesen Grundlagen
kann nun durch statistische Wahrscheinlichkeitsrechnungen vorhergesagt werden, wie ein Mensch in der
gegebenen Situation antworten würde. Die Systeme können Emotionen also nur nachahmen bzw.
simulieren, da sie über keine subjektiven Erfahrungen verfügen. Folglich besitzen sie keine
emotionale Intelligenz.

Dies ist auf das mangelnde Selbstbewusstsein der KI-Systeme zurückzuführen. Kurzgefasst bedeutet
dies im philosophischen Sinn, dass die Systeme ihre eigene Existenz nicht verstehen. Dies ist jedoch
ein Kernkonzept des Selbstbewusstseins, ohne welches auch Empfinden, Wahrnehmen und eigenständiges
Denken nicht möglich sind. #footnote[vgl. @Newen_Selbst_und_Selbstbewusstsein_2000 S. 21,
  "Leitfrage, Ausgangspunkt und Ziel"] KI-Systeme können zwar auf Grund der Trainingsdaten und
statistischen Wahrscheinlichkeiten sagen, dass sie existieren, aber das Verstehen, welches
beispielsweise der Mensch über seine Existenz hat, können sie nur vortäuschen.

Eine weitere Grenze lässt sich an den #acrpl("GPT") gut darstellen. Die Natur dieser Architektur
bestimmt, dass die Modelle vortrainiert wurden und somit der Informationsstand nicht aktuell ist. So
kann es vorkommen, dass Problemstellungen nicht beantwortet werden können, da die benötigten
Informationen in den Trainingsdaten noch nicht vorhanden waren. Oft versuchen die KI-Systeme
trotzdem, eine Antwort zu formulieren, ohne dass die benötigte Information vorhanden ist. Dies kann
zu sogenanntem Halluzinieren führen. #footnote[vgl. @siebertHalluzinationenGenerativerKI2024]
Darunter versteht man, dass die generierten Antworten möglicherweise überzeugend aussehen, aber in
der Realität entweder teilweise oder vollkommen falsch sind und frei erfunden wurden. Eine Ursache,
auf die dieses Verhalten zurückgeführt werden kann, ist das Reinforcement Learning, bei dem die
Systeme dafür belohnt wurden, in erster Linie eine sprachlich verständliche Antwort zu verfassen.
Dabei kann in Einzelfällen die inhaltliche Genauigkeit beeinträchtigt werden. #footnote[vgl.
  @onlineKIUndHalluzinationen2025]

Dies zeigt auch, dass die Qualität der Antwort abhängig von der Qualität der Trainingsdaten ist. Im
genannten Beispiel waren die benötigten Grundlagen aufgrund ihrer Aktualität nicht in den
Trainingsdaten vorhanden. Gleiches gilt aber auch für Informationen, welche aus anderen Gründen
nicht oder nur sporadisch vertreten sind. All diese Faktoren beeinträchtigen das Ergebnis. Ist ein
Themenbereich öfter vertreten, kann eine Vielzahl an Positionen analysiert werden, was die
statistische Vorhersage für vielfältigere Positionen ermöglicht.


// #pagebreak() // erstmal nur zur Übersicht
== Auswirkungen auf das Leben <vorteile>
Durch ihre Fähigkeiten bieten KI-Systeme in vielen Bereichen des Alltags konkrete Vorteile, welche
zu spürbaren Verbesserungen beitragen können. Große Verbesserungen können vor allem dann erzielt
werden, wenn die Anwendungsfälle die Fähigkeiten der Modelle vollumfänglich zunutze machen.

So sind die KI-Systeme zur Bewältigung von repetitiven Aufgaben ein klares Beispiel für
Verbesserung. Die Klassifizierung von E-Mails oder die Einordnung in Labels zeigt die Stärke der KI.
Anhand festgelegter Parameter kann sie mit wenig Zeitaufwand E-Mails priorisieren, als Spam
einstufen oder sogar mögliche Phishing-Attacken unterbinden. #footnote[vgl.
  @schweigerEntwicklungUndEvaluierung2026] Für den Nutzer bietet dies eine klare Erleichterung, da
repetitive Aufgaben oft zeitraubend sind. Zusätzlich wird der Aspekt der Sicherheit stark
verbessert, indem der Nutzer erst gar nicht damit konfrontiert wird.

Auch durch Bilderkennung ist es möglich, verschiedene Prozesse des Alltags zu optimieren. Durch den
Einsatz von Hinderniserkennung in selbstnavigierenden Robotern wie Rasenmähern oder Staubsaugern ist
es möglich, Arbeitsschritte, welche zuvor menschliches Eingreifen erforderten, zu automatisieren.
Dabei wird durch Bilderkennung in einem Kamera-Feed die Navigation ermöglicht. Dadurch können
körperliche Entlastung und freie Zeitressourcen folgen.

Prognosemodelle können genutzt werden, um Lade- und Entladvorgänge bei #acr("PV")-Batteriespeichern
zu verbessern. Anhand von Wetterbericht, Stromverbrauch und vielen anderen Parametern können diese
Systeme für die bestmögliche Nutzung der Batteriekapazität sorgen. Daraus resultieren für den
Benutzer mehr Eigenverbrauch und folglich weniger Stromkosten. Dies könnte zwar auch manuell von
einem Menschen gesteuert werden, wäre aber aufgrund des hohen Arbeitsaufwands nicht alltagstauglich.
Limitiert in ihrem Nutzen sind Prognosemodelle jedoch von der Qualität der Eingabedaten. Liegt
beispielsweise der Wetterbericht mit seiner Vorhersage falsch, hat dies direkt Auswirkungen auf die
Effektivität der Ladeprognose. #footnote[vgl. @michaelkainSicherheitstechnischeAspekteSpeichern2018
  S. 14, "Prognosebasiertes Laden"]

Empfehlungsalgorithmen sind die am weitesten verbreiteten KI-Systeme. Eine Studie zeigt, dass nur
etwa 4 Prozent der Befragten keine algorithmischen Empfehlungssysteme genutzt haben. Vor allem in
Mediatheken und auf Musikplattformen werden diese oft genutzt und von etwa der Hälfte der Befragten
als (sehr) nützlich eingestuft. Auf die Frage, ob Empfehlungsalgorithmen Zeit sparen, konnte jedoch
nur von rund einem Viertel mit voller Zustimmung bestätigt werden. In bestimmten Anwendungsfällen
können Empfehlungsalgorithmen also durchaus Orientierung geben und Zeit sparen, indem gezielt manche
Produkte oder Services aus einem größeren Angebot bevorzugt vorgeschlagen werden. #footnote[vgl.
  @kieslichAlgorithmischeEmpfehlungssystemeWas2022 "Nutzung vor allem bei Konsumentscheidungen"]


KI-Systeme, welche auf #acrpl("LLM") basieren, bieten viele Möglichkeiten, vor allem beim Arbeiten
mit Texten. Sie sind in der Lage, nach Bedarf des Anwenders verschiedenste Texte in ihrem Umfang,
ihrer Komplexität, ihrem Detailreichtum und vielen weiteren Aspekten zu transformieren. So lassen
sich Texte beispielsweise zusammenfassen und werden damit für den Nutzer leichter zu begreifen, da
nur die wesentlichen Punkte herausgefiltert werden. Vor allem wenn ein schneller Überblick über
komplexe Zusammenhänge gebildet werden soll, bietet dies eine effektive Option.

Die große Bandbreite an Sprachen in Trainingsdaten ermöglicht es den Modellen, mit Texten in einem
breiten Sprachspektrum zu arbeiten. So können sie dem Benutzer auch als Übersetzer dienen, was den
Alltag in einer globalisierten Welt erleichtert und Sprachbarrieren abbaut.


//hier villeicht etwas erweitern für mehr Material bei der Gerechtigkeitsbestimmung
Die Fähigkeit, neue Inhalte zu generieren, näher beschrieben in @fähigkeiten, ermöglicht es, Texte
zu fast jedem Thema erstellen zu lassen. Erleichtert wird dies bei Texten, welche klaren Formen wie
einem Brief oder Lebenslauf folgen. Es gibt aber auch einen Bereich, bei dem die besonders
hervorsticht. Die natürliche Sprache ist aufgebaut aus syntaktischen #footnote[vgl.
  @BrockhausSyntaxSprachwissenschaft] und semantischen #footnote[vgl.
  @BrockhausSemantikBedeutungslehrea] Elementen. Gleiches gilt für eine andere Art der Sprachen, die
Programmiersprachen.

Die Syntax sagt beispielsweise aus, wie einzelne Code-Teile aufgebaut, ausgeschrieben und
aneinandergereiht werden müssen. #footnote[vgl. @BrockhausSyntaxInformatik] Die Semantik legt die
Bedeutung syntaktisch korrekter Anweisungen fest. #footnote[vgl. @BrockhausSemantikInformatik]
Werden diese nicht befolgt, kann die gewünschte Funktionsweise nicht realisiert werden. Die Syntax
in der Programmierung kennt im Gegensatz zur Syntax in der natürlichen Sprache nur richtig oder
falsch, was es ermöglicht, den Code zu testen und daraus zu schließen, ob er funktioniert, wie er
soll, oder nicht.

Da ein substanzieller Teil der Trainingsdaten aus Programmcode und Dokumentation aus einer großen
Vielfalt an Programmiersprachen besteht, können #acrpl("LLM") auch die Strukturen dieser Sprachen
erkennen und so immer komplexer werdende Probleme bearbeiten. Dies ermöglicht es auch Personen ohne
Programmiererfahrung, von den Vorteilen, wie zum Beispiel durch flexible Automationen, zu
profitieren.

Diese Liste könnte um viele weitere Punkte ergänzt werden. #footnote[vgl.
  @seemannKuenstlicheIntelligenzLarge S. 26-28, "Unstrittige Fähigkeiten und Unzulänglichkeiten von
  Large Language Models"] Sie zeigt aber jetzt schon, wie umfangreich der Begriff #acr(
  "KI",
)-Systeme ist und das große Potenzial, das durch sie entsteht. Da dieses Kapitel nur die Vorteile
beleuchtet und eine vollständige Bewertung die Betrachtung aus mehreren Perspektiven fordert, werden
diese anhand der geforderten Ressourcen und der Gerechtigkeit in @Ressourcen bis
@kapitelGerechtigkeit beleuchtet.



// - Bilderkennung
//   - Überwachungssysteme
//   - Hinderniserkennung z.b. Saug/Mähroboter #sym.checkmark.light

// - Effizienzsteigerung
//   - Prognosebasiertes Laden bei PV Systemen #sym.checkmark.light
//   - Automatische Klassifizierung und Labelung von z.b. Emails #sym.checkmark.light
//   - Arbeit mit Texten (Stiländerung; Umfangsänderung; Zusammenfassung) 30% #sym.checkmark.light

// - Empfehlungsalgorithmen #sym.checkmark.light
//   - steigerung der Nutzerzufriedenheit #sym.checkmark.light
//   - zeitersparnis durch geziehlte Vorauswahl #sym.checkmark.light


#pagebreak() // erstmal nur zur Übersicht
= Ressourcen <Ressourcen>

Die Definition, was Ressourcen sind, wie sie gewonnen werden und wie ihr Preis zustande kommt,
spielt für den nächsten Abschnitt eine bedeutende Rolle, weshalb hier einige Begriffsbestimmungen
und Grundlagen dargelegt werden.

== Arten von Ressourcen <ArtenRessourcen>
// Ressourcen im klassischen Sinn

Im weiteren Sinne bezeichnen Ressourcen alle Produktionsfaktoren (Arbeit, Boden, Kapital) und im
engeren Sinne Rohstoffe (natürliche Ressourcen). #footnote[@RessourcenAllgemein] Auf den relevanten
Arbeitsbereich reduziert, sind dies konkret die benötigten Ressourcen wie Strom und dessen
Erzeugung, welche benötigt werden, um Rechenzentren betreiben zu können. Als weiteres Beispiel
können Wasser, das zur Kühlung verwendet wird, und die Immobilie, in der das Rechenzentrum steht,
aufgeführt werden.

Diesen Begriff kann man mit dem Bezug auf die notwendige System-Hardware sowie Software ergänzen.
Diese Dimension kann als Systemressource betitelt werden. #footnote[vgl. @RessourcenInformatik] Dies
können konkret beispielsweise die #acrpl("GPU") in Rechenzentren sein.

Für die Arbeit sind folgende Merkmale dieses Ressourcentypen wichtig. Zum einen ist sein Verbrauch
meist quantisierbar und kann somit mit einem wirtschaftlichen Preis bewertet werden.

// Daran kann auch bemessen werden, wie groß der Schaden ist, sollten er ausgebeutet werden.
// #footnote[vgl. @AusbeutungRessourcen]

// Abstrakte Ressourcen

"Erst der Bezug auf den Kontext, d. h. auf die konkrete Situation und Aufgabenkonstellation, auf die
Wahrnehmung, Motive und Zielsetzung der Person macht es möglich, Potenziale als Ressource zu
bestimmen." #footnote[@RessourcenMerkmaleTheorien S. 5, Subjektive und „objektive“ Ressourcen]

Diese Definition ermöglicht es, das Spektrum, welches festlegt, was als Ressource betitelt wird, zu
erweitern. Sie legt fest, dass Ressourcen keine festen Gegebenheiten sind, sondern rein vom Kontext
abhängig sind. Erst durch das Nutzen in einer konkreten Situation kann es zum Erreichen eines Ziels
beitragen und erhält so einen Wert. Mit eingeschlossen werden kann jetzt beispielsweise Wissen, das
in einer spezifischen Situation von Nutzen ist, welches sonst wertlos wäre. Ebenso können Zeit oder
soziale Kontakte zum Erreichen eines Ziels dienen und somit als Ressource definiert werden.

== Eigenschaften von Ressourcen <EigenschaftenRessourcen>

Aufbauend auf die Kategorisierung in @ArtenRessourcen kann man diese weiter differenzieren, indem
man ihre Eigenschaften betrachtet. Folgende Eigenschaften sind im Kontext der Arbeit relevant. Dabei
sind Kombinationen dieser Eigenschaften möglich und der Regelfall. #footnote[vgl.
  @mildnerKonkurrenzUmKnappe S. 4-5, Eigenschaften von Ressourcen ; @BrockhausRohstoffe]

*Erschöpfbarkeit:* Diese Eigenschaft sagt über eine Ressource aus, dass sie sich im menschlichen
Zeithorizont nicht ausreichend erneuert. Die Erneuerung dieser Ressourcen erfolgt über geologische
Zeiträume. Mit dem vorhandenen Bestand kann zum Ist-Zeitpunkt gehandelt und gearbeitet werden.
Dieser Bestand ist jedoch durch seine Ausgangsmenge begrenzt und kann nicht nachgeschafft werden.

*Recycelbarkeit:* Ressourcen, welche diese Eigenschaft aufweisen, können nach ihrer Nutzung durch
unterschiedlichste Verfahren wieder in einen verwendbaren Zustand versetzt werden. So lassen sich
auch manche erschöpfbare Ressourcen theoretisch unbegrenzt oft wiederverwenden. Ressourcen ohne
diese Eigenschaft werden durch die Nutzung zerstört.

*Erneuerbarkeit:* Gibt an, ob die Ressource reproduzierbar ist. Dabei ist eine Unterscheidung
zwischen natürlicher und aktiver Erneuerung vorzunehmen. Natürliche Erneuerung bezeichnet die
Fähigkeit einer Ressource, den Erneuerungszyklus ohne Intervention des Menschen durchzuführen.
Aktive Regeneration hingegen ermöglicht es, durch gezieltes Handeln eine Ressource zu
vervielfältigen.

*Vorratsminderung:* Man unterscheidet außerdem zwischen erneuerbaren Ressourcen mit und ohne
Vorratsminderung. Erneuerbare Ressourcen ohne Vorratsminderung können abgegriffen werden, ohne dass
dies Auswirkungen auf den Gesamtbestand hat. Bei erneuerbaren Ressourcen mit Vorratsminderung
hingegen kann bei übermäßigem Nutzen der Gesamtbestand über einen Zeitraum nicht mehr vollständig
regeneriert werden. Dies liegt daran, dass der Verbrauch größer ist als die Menge, welche sich
erneuert. Somit nimmt der Gesamtbestand stetig ab.


== Kosten von Ressourcen

Normalerweise wird im Handel zwischen Angebot und Nachfrage eine Gegenleistung für Ressourcen
ausgehandelt. Anhand der Eigenschaften in @EigenschaftenRessourcen kann das Verhalten des Angebots
schrittweise erläutert werden.

Soll ein Preis für erschöpfbare, nicht recycelbare Ressourcen gefunden werden, wird dieser Preis bei
konstanter Nachfrage vermutlich über einen Zeitraum steigen. Dies ist darauf zurückzuführen, dass
der Bestand und somit das Angebot nur sinken kann. Dieses Prinzip wird als Verkäufermarkt
bezeichnet. #footnote[vgl. @BrockhausVerkaufermarkt] Der Verkäufer gibt dabei maßgeblich den Preis
an und der Käufer muss die verfügbaren Bedingungen weitgehend akzeptieren.

Dieses Verhalten wird verändert, wenn erschöpfbare, aber recycelbare Ressourcen betrachtet werden.
Da diese bei ihrer Nutzung nicht zerstört werden, können sie recycelt werden. Dies hat zur Folge,
dass die Verfügbarkeit stabilisiert werden kann, wodurch Preissteigerungen üblicherweise durch die
Recyclingkosten verursacht werden. Trotzdem hat das Prinzip Nachfrage und Angebot eine Auswirkung
auf den Preis.

Ein anderes Prinzip kann bei vielen erneuerbaren Ressourcen beobachtet werden. Durch das potentiell
hohe Angebot kann es zu einem Angebotsüberhang kommen. Die Gegebenheiten sind gegensätzlich zum
Verkäufermarkt, weshalb hier von einem Käufermarkt gesprochen wird. #footnote[vgl.
  @BrockhausKaufermarkt] Hier kann der Käufer aus dem Überangebot auswählen, was in der Regel zu
sinkenden Preisen führt. Maßgeblich für den Ressourcenpreis sind dabei oft nicht der Materialwert,
sondern die Kosten, welche für die Bereitstellung der Ressource anfallen.


#pagebreak()
= Die Kosten der Künstlichen Intelligenz <kosten>

//noch zu ergänzen

== Warum die Kosten von KI-Systemen schwer vergleichbar sind <vergleich>

In @vorteile wurde ein großes Spektrum an KI-Systemen angesprochen. Darunter fallen #acrpl("LLM")
sowie Empfehlungsalgorithmen. Die Kosten des jeweiligen Systems lassen sich ohne Vereinheitlichung
der Charakteristiken nur schwer vergleichen.

In @trainieren wurde bereits erläutert, dass beim Trainieren von #acr("KI")-Systemen Parameter
(variable Gewichtungen) angepasst werden. Dazu werden unterschiedliche Trainingsverfahren
angewendet. Die Modelle lassen sich in ihrer Größe durch die Anzahl an Parametern innerhalb eines
#acr("KNN") kategorisieren. Hierbei sind auch die zu erzielenden Fähigkeiten wie in @fähigkeiten
erwähnt relevant.

Größere Modelle sind im Vergleich zu kleineren Modellen mit ähnlichen angestrebten Fähigkeiten
häufig in der Lage, komplexere sprachliche oder logische Zusammenhänge zu erkennen. Dadurch nimmt
man aber auch in Kauf, dass Trainieren und das Betreiben dieser größeren Modelle oft
ressourcenintensiver ist. Dabei sind vor allem die Systemressourcen wie Speicherplatz,
Rechenleistung und Energieversorgung von großer Relevanz.

Entstehende Kosten unterscheiden sich nach der Art des Systems oft deutlich. Kleinere Modelle kommen
oft ohne spezialisierte Hardware aus und können so auch lokal ohne großen Mehraufwand nach Wünschen
des Benutzers trainiert und genutzt werden. Bei großen #acrpl("LLM") wäre dies zwar auch möglich,
aber wegen der oft mehreren Milliarden Parameter der Modelle nicht praktikabel.


Diese Faktoren erschweren einen direkten Vergleich unterschiedlicher #acr("KI")-Systeme.


== Kosten des Trainings <kostenTraining>
Da viele Organisationen ihre Entwicklungskosten nicht vollständig offenlegen, sind genaue
wirtschaftliche Angaben häufig nur bedingt möglich. Trotzdem kann an verschiedenen Faktoren eine
Größenordnung der Kosten festgelegt werden. Beim Training von Modellen kommt es in mehreren
Schritten zu Kosten.

Zuerst muss ein Trainingsdatensatz von qualitativ hochwertigen Daten aus einer größeren Datenmenge
gefiltert werden, da deren Qualität oft nicht genügt. Soll ein breites Spektrum an Wissen wie
beispielsweise in #acrpl("LLM") abgebildet werden, fällt dieser Schritt umso mehr ins Gewicht. Im
Gegensatz dazu ist bei spezialisierten Anwendungen wie in der Robotik nur ein Teilbereich dieses
Spektrums gefordert, was zu weniger Kosten in diesem Schritt führt.

Gleiches gilt auch für den Schritt des eigentlichen Trainings. In @vergleich wurde erläutert, dass
das Trainieren von großen Modellen auf nicht spezialisierter Hardware nicht praktikabel sei. Aus
diesem Grund, werden diese ressourcenintensiven Berechnungen großen Verbänden von dedizierter
Hardware (Clustern) #footnote[vgl. @BrockhausClusterInformatik Definition 2], welche mit hohen
Anschaffungskosten verbunden sind, überlassen. Trotz der parallelen Verarbeitung kann das Training
oft mehrere Wochen dauern.
#footnote[vgl. @jorgbienertKIInfrastrukturFurTraining2025 S. 2, Kapitel 1]

Während die Anschaffung der Hardware meist Fixkosten sind, entstehen durch deren Betreibung und
Stromversorgung zusätzliche variable Kosten. Werden die Modelle über längere Zeiträume trainiert,
steigen dadurch auch die Kosten. #footnote[vgl. @jorgbienertKIInfrastrukturFurTraining2025 S. 2,
  Kapitel 1]

Leistungsstarke #acr("KI")-Systeme tragen dadurch zu einer steigenden Nachfrage nach Energie bei.
Wie bereits in @Ressourcen beschrieben wurde, kann durch eine steigende Nachfrage langfristig
Einfluss auf Verfügbarkeit und den wirtschaftlichen Wert bestimmter Ressourcen genommen werden.

In Bezug auf die Ausgangsfrage kann man dadurch ableiten, dass ressourcenintensive #acr(
  "KI",
)-Systeme indirekt zu steigenden Energiekosten beitragen können. Dadurch entstehen wirtschaftliche
Belastungen, welche nicht nur die entwickelnden Unternehmen selbst betreffen, sondern sich auch auf
gesellschaftliche Bereiche und alltägliche Kosten auswirken.


== Herstellung der technischen Infrastruktur

Für das Training und die Nutzung der Modelle wird technische Infrastruktur benötigt. Ein wichtiger
Gesichtspunkt ist auch hier die Preissteigerung durch Nachfrage bestimmter Ressourcen. Der Ressource
Systemleistung liegen mehrere Komponenten zugrunde. Zum einen die öfters erwähnten #acrpl("GPU"),
welche hauptsächlich für die Rechenleistung verantwortlich sind. Auf diesen #acrpl(
  "GPU",
) sind der #acr("GPU")-Chip, welcher die in @knn angeführten Berechnungen durchführt, sowie #acr(
  "DRAM",
), der benötigt wird, da alle Parameter während des Trainings und der Nutzung für schnellen Zugriff
vorgehalten werden müssen.

Bei steigender Parameteranzahl wächst auch der #acr("DRAM")-Bedarf. Technische Limitierungen sind
oft der Grund, weshalb sehr große Modelle auf Clustering von Hardware angewiesen sind. Eine einzelne
#acr(
  "GPU",
) hat schlicht nicht genügend #acr("DRAM"), um alle Parameter zu fassen.


Die Herstellung dieser Komponenten basiert auf technologisch fortgeschrittenen Prozessen, welche
teilweise der limitierende Faktor für die Produktionskapazität sind. Der drastische Anstieg an
Nachfrage nach Komponenten, welche fürs Training und den Betrieb großer #acr("KI")-Systeme relevant
sind, belastet diese Situation umso mehr.

So entsteht ein begrenztes Angebot und somit ein Verkäufermarkt, wie in @Ressourcen erläutert. Die
daraus folgende Preissteigerung, welche vor allem bei dem benannten #acr("DRAM") angesprochen wurde,
belastet aber nicht nur die #acr(
  "KI",
)-Industrie, sondern weitet sich auch großräumig auf den Massenmarkt aus. So müssen Endnutzer oft
mit Preissteigerungen von Alltags-Elektronik wie Smartphones rechnen. #footnote[vgl.
  @alexanderwulfersChipkriseIstZuruck2026 S. 5]


Abgesehen von der Rechenleistung benötigen die Rechenzentren eine adäquate Kühllösung. Ein
verbreiteter Ansatz sind Kühltürme, in denen mit Wasser ein Phasenübergang von flüssig zu gasförmig
ermöglicht wird. So verdampft das Wasser, welchem zuvor die thermische Energie, die durch das
Rechenzentrum entsteht, zugeführt wurde. Bei diesem Vorgang wird der Umgebung des Rechenzentrums oft
das Trinkwasser entzogen. Da das verdunstete Wasser erst den regionalen Wasserkreislauf durchlaufen
muss, bevor es wieder zur Verfügung steht, kann dies zu einer temporären lokalen Wasserknappheit für
die umliegende Bevölkerung führen. #footnote[vgl. @liMakingAILess2025 S. 4]

== Kosten während der Nutzung

Obwohl ein erheblicher Teil der im Lebenszyklus eines Modells benötigten Energie bereits während des
Trainings verbraucht wird, spielt diese auch während der Nutzung eine Rolle. Nachdem das Training
abgeschlossen wurde, können Eingaben der Benutzer verarbeitet und daraus Antworten erzeugt werden.
Dazu sind erneut Berechnungen innerhalb des #acr("KNN") durchzuführen.

Im Gegensatz zum Training, bei dem Parameter wiederholt angepasst werden mussten, wird das bereits
trainierte Modell genutzt, um neue Eingaben zu verarbeiten. Dabei ist der Ressourcenbedarf
#footnote[Damit sind die für den Betrieb der technischen Infrastruktur benötigten Ressourcen wie
  Strom, Kühlung oder Rechenleistung gemeint.] von der Komplexität und der Eingabegröße abhängig.
Zusätzlich wächst der Gesamtbedarf der Ressourcen bei steigender Nutzung. Auch wenn der Bedarf einer
einzelnen Anfrage unbedenklich erscheint, summieren diese sich bei intensiver Nutzung von mehreren
Benutzern zu größeren Gesamtkosten.

So entstehen für die betreibenden Unternehmen fortlaufende Betriebskosten, welche bei vielen
Anwendungen direkt oder indirekt von den Nutzern finanziert werden. Dies wird oft durch Abo-Modelle
oder werbefinanzierte Dienste realisiert. Bei manchen spezialisierten Modellen mit geringen
Ressourcenbedarfen können die Betriebskosten dagegen deutlich niedriger ausfallen, was es
ermöglicht, diese ohne Mehrkosten für den Endbenutzer in bestehende Produkte zu integrieren.
Beispiele, bei welchen dies oft sichtbar wird, sind Spam-Filter oder Empfehlungsalgorithmen.

== Daten als wirtschaftliche Ressource <Daten>

Die Notwendigkeit der Daten für das Training wurde schon in mehreren Abschnitten wie @trainieren
oder @grenzen belegt. Dabei ist aber zu beachten, wie diese zustande kommen. Bevor #acr(
  "KI",
)-Systeme in der Gesellschaft zur Debatte standen, wurde die Wissensbasis, also Texte, Bilder oder
auch Programmcode, von Menschen erstellt. Dementsprechend konnten erste Modelle nur auf
menschengemachte Inhalte trainiert werden, welche teilweise aus Nutzerinteraktionen stammen oder
öffentlich verfügbar waren.

Eine verbreitete Methode zur Gewinnung vieler Datenpunkte in kurzer Zeit ist das Web-Scraping. Dabei
wird ein automatisches Programm eingesetzt, um öffentlich zugängliche Inhalte aus Webseiten zu
erfassen und zu sammeln. #footnote[vgl. @brownWebScrapingResearch2024 S. 3, Kapitel 2]

Die rechtliche Beurteilung solcher Methoden ist teilweise umstritten. So entschied das Landgericht
Hamburg als erstes Gericht in der #acr("EU"), dass bestimmte Formen des Web-Scrapings manche
Schranken des Text- und Data-Minings passieren können. Daraus folgt, dass die Nutzung öffentlich
zugänglicher Inhalte unter bestimmten Voraussetzungen urheberrechtlich zulässig sei.
#footnote[vgl.
  @LGHamburg270920242024]

Das Urteil zeigt auch direkt die Spannung zwischen den technischen Möglichkeiten zur Datennutzung
und den Interessen des Urhebers. Obwohl die Inhalte von vielen einzelnen Personen erstellt wurden,
werden sie oft nicht dafür entlohnt, dass ihre Werke beim Trainieren moderner #acr("KI")-Systeme
benutzt werden.

Spannungen gibt es aber nicht nur bei einzelnen Werken, sondern auch bei Daten, welche durch
Unternehmen von Nutzern erfasst werden. Das Oberlandesgericht Stuttgart urteilte über Unternehmen,
welche Produkte anbieten, die sie möglicherweise durch Nutzerdaten finanzieren. Diese dürfen ihr
Produkt trotzdem weiterhin rechtlich als kostenlos einordnen. Dem liegt zugrunde, dass Daten
rechtlich nicht mit einem Preis versehen werden. Dazu steht der sichtbare wirtschaftliche Wert
entgegen, welchen die Unternehmen daraus ziehen können. #footnote[vgl. @OLGStuttgartUrteil]

Dass ein wirtschaftlicher Wert vorhanden ist, kann mit der in @ArtenRessourcen gegebenen Definition
gezeigt werden. Eine Ressource benötigt einen Kontext als Nachfrage, um wertvoll zu werden. Im Fall
von Daten wird klar, dass #acr("KI") sehr viele davon benötigt. Sie ermöglichen den Aufstieg der
milliardenschweren Geschäftsmodelle.

Mit diesem Kapitel wurden die notwendigen Perspektiven dargestellt, um die wirtschaftlichen und
gesellschaftlichen Auswirkungen der #acr("KI")-Systeme besser einordnen zu können. Damit sind die
Grundlagen geschaffen, um im folgenden Kapitel die Frage nach der Gerechtigkeit näher zu betrachten
und anschließend ein abschließendes Fazit zur Ausgangsfrage zu ermöglichen.


#pagebreak() // erstmal nur zur Übersicht
= Gerechtigkeit <kapitelGerechtigkeit>

"Gerechtigkeit, Bezeichnung für einen nicht abschließend definierten Grundbegriff der Ethik, der
Rechts- und Sozialphilosophie sowie des politischen, sozialen, religiösen und juristischen Lebens."
#footnote[@Gerechtigkeit Definition]

Aufgrund dieser offenen Definition existieren verschiedene Auffassungen davon, was unter
Gerechtigkeit zu verstehen ist. Je nach Kontext können unterschiedliche Maßstäbe angelegt werden,
nach denen beurteilt wird, ob eine Situation als gerecht oder ungerecht gilt.

Unterschiedliche Gerechtigkeitsvorstellungen wurden beispielsweise schon im Werk "Nikomachische
Ethik" #footnote[@NikomachischeEthikAristoteles] von Aristoteles aufgeführt. #footnote[vgl.
  @Gerechtigkeit Arten der Gerechtigkeit] Für diese Arbeit sind mehrere Dimensionen besonders
wichtig: die distributive Gerechtigkeit und die korrektive Gerechtigkeit.

Zur Beantwortung der Leitfrage soll die jeweilige Definition auf #acr("KI")-Systeme angewendet
werden.
/*
  Idee Für die Mediale Umsetzung zu folgenden Unterpunkten:
    Darstellung der Prinzipien der Distributiven Gerechtigkeit
    Darstellung der Prinzipien der Korrektiven Gerechtigkeit
*/
== Distributive Gerechtigkeit <distributiveGerechtigkeit>
Die distributive, verteilende oder austeilende Gerechtigkeit beschreibt die gerechte Verteilung von
Rechten, Pflichten, Gütern und Lasten innerhalb einer Gesellschaft. Damit beschreibt sie einen
konkreten Ansatz, wie die übergeordnete soziale Gerechtigkeit erreicht werden soll. Diese strebt
eine allgemein faire Gesellschaft an, indem sie sowohl Verteilungsfragen als auch weitere soziale
Strukturen berücksichtigt. #footnote[vgl. @Gerechtigkeit iustitia distributiva]

// Potenziell anstelle der Lasten später auf Kapitel Kosten von KI verweisen

Durch die angemessene Verteilung der in @Ressourcen angesprochenen Ressourcen und Lasten sollen
Benachteiligungen systematisch ausgeschlossen werden, sodass potentielle Schäden präventiv
verhindert werden können.

Dieser Gerechtigkeitsansatz eignet sich gut für die Beantwortung der Leitfrage, da gleich mehrere
Aspekte berücksichtigt werden. Wird die distributive Gerechtigkeit auf #acr("KI") angewendet, geht
es um den Nutzen, welchen die Gesellschaft gewinnt, aber auch um die Kosten, welche dadurch
entstehen.

Anhand von Beispielen wurden in @vorteile verschiedene Nutzen verdeutlicht. Dadurch wurde aber auch
aufgezeigt, dass die Qualität der Modelle auf guten Trainingsdaten beruht. Wie schon in @Daten
angeschnitten, wurden die meisten Daten vor der Zunahme des #acr(
  "LLM",
)-Aufkommens auf menschengemachten Werken trainiert.

Daten sind dementsprechend oft eine unvergütete Ressource, vor allem den Urhebern gegenüber. Es
entsteht also ein Ungleichgewicht in der direkten Kompensation für Arbeit und somit eine
Ungerechtigkeit nach der distributiven Gerechtigkeit. Der Urheber hat aktiv zur Wertschöpfung
beigetragen, profitiert aber oft nicht unmittelbar von dem wirtschaftlichen Erfolg. Da vor allem
große Konzerne die Möglichkeit haben, ihr Produkt zu monetarisieren, fällt dies besonders ins
Gewicht.

An dem prominenten Beispiel des US-amerikanischen #acr("KI")-Forschungs- und
Entwicklungsunternehmens OpenAI können die Ansätze des Kritikpunkts weiterverfolgt werden. Gegründet
wurde dieses im Jahr 2015 mit der Mission, sicherzustellen, "dass künstliche allgemeine Intelligenz
der gesamten Menschheit zugutekommt". #footnote[@UnsereStruktur] Auch zu beachten ist, dass sich die
Unternehmensstruktur von anfangs einer #acr("NPO") zu aktuell einem komplexen Verband aus unter
anderem einer #acr("PBC") gewandelt hat. Diese US-amerikanische Rechtsform sieht neben
wirtschaftlichen Interessen auch einen positiven Einfluss auf Gesellschaft und Umwelt vor.
#footnote[@woelkeProfitPurposeGesellschaften2023]

Durch diesen Wandel konnte sich ein erheblicher Teil der direkten Gewinne auf vergleichsweise wenige
Anteilseigner konzentrieren. Aus Sicht der distributiven Gerechtigkeit ist dies kritisch zu
betrachten, da die Grundlagen vieler Modelle auf Inhalten und Daten beruhen, die in großem Umfang
von der Gesellschaft bereitgestellt wurden. Trotz dieses Beitrags fallen die direkten Gewinne für
einzelne Personen der Gesellschaft nicht in vergleichbarem Maßstab an.

Eine endgültige Bewertung dieses Aspekts ist jedoch schwer möglich, da OpenAI mit ihrem Produkt
ChatGPT zurzeit noch nicht profitabel ist. Investoren gehen dementsprechend eine "Wette auf die
Zukunft" ein. #footnote[@pascallagoOpenAIIst5002025]

Dass #acr("KI")-Unternehmen vor allem im Bereich generative KI oft unrentabel sind, ist oft auf die
Penetration-Pricing-Strategie zurückzuführen, bei der das Produkt oder die Dienstleistung zu Beginn
des Produktlebenszyklus zu einem Preis angeboten wird, der oft die Kosten nicht deckt. So soll
anfangs eine Nutzergruppe aufgebaut werden. Im späteren Verlauf müssen die Preise aber angehoben
werden, um das Produkt rentabel zu machen. Die Kunden sollen angelockt und an das Produkt gebunden
werden, wodurch sie mit einer höheren Wahrscheinlichkeit auch diese Preise zahlen werden.
#footnote[vgl. @BrockhausPenetrationMarketing]

In @kostenTraining wurden die hohen Kosten für das Training moderner #acr("KI")-Modelle betrachtet.
Diese finanziellen und technischen Anforderungen können häufig nur von großen Unternehmen getragen
werden. Dadurch entsteht eine Konzentration technologischer Entwicklung und wirtschaftlicher
Kontrolle auf wenige Akteure. Da #acr("KI")-Systeme zunehmend zur Informationsbeschaffung und
-verarbeitung genutzt werden, kann dies zugleich Einfluss auf digitale Informationsstrukturen und
den Zugang zu Wissen nehmen.

Viele der beschriebenen Entwicklungen beziehen sich auf große #acr("KI")-Modelle wie #acrpl("LLM").
In @vorteile wurden aber viele Systeme beschrieben, welche ebenfalls unter den Begriff #acr("KI")
fallen, aber oft deutlich spezialisierter, kleiner und somit weniger ressourcenintensiv sind.
Dadurch können die Kosten und somit auch die Eintrittsbarriere sinken.

In bestimmten Anwendungsbereichen ermöglicht dies einen Betrieb durch kleinere Unternehmen,
Forschungseinrichtungen oder auch private Nutzer. Einfache Gesichts- bzw. Objekterkennung kann
beispielsweise in Überwachungssystemen oder bei der Kategorisierung von Bildern genutzt und dabei
oft lokal gehostet werden. Die genannten Entwicklungen wie Konzentration von Einfluss fallen in
diesen Bereichen dadurch oft geringer aus.

Ob Ungerechtigkeit entsteht, hängt also auch hier oft von der Art, Größe und dem Einsatzbereich des
jeweiligen Systems ab. Genauso wie bei den Kosten in @vergleich angesprochen verdeutlicht dies, wie
groß die Vielfalt unter dem Begriff #acr("KI") ist.

== Korrektive Gerechtigkeit <korrektiveGerechtigkeit>
In der Realität ist die Gesellschaft weit davon entfernt, keine Schäden durch ungerechte Verteilung
zu erleiden. Hier greift die korrektive, ausgleichende Gerechtigkeit ein, um entstandene Schäden
kurativ, nachdem sie entstanden sind, auszugleichen.

Grundlage dieses Verständnisses ist eine funktionierende Rechtsprechung (Judikative), welche über
die Ausgleichung von Schäden richtet. Diese basiert wiederum auf wirksamen Regulierungen durch die
gesetzgebende Gewalt, welche festlegt, wie mit entstandenen Schäden und Ungleichgewichten umzugehen
ist.

Aufgrund der großen Unterschiede zwischen #acr("KI")-Systemen existieren verschiedene Ansätze, um
die Grundlage für deren Regulierung und rechtliche Einordnung zu schaffen. Ein weit verbreiteter
Ansatz ist die risikobasierte Regulierung, wie sie beispielsweise von der #acr("EU") mit dem #acr(
  "EU AI Act",
) verfolgt wird. Dadurch werden Systeme aufgrund ihres gesellschaftlichen Risikos unterschiedlich
bewertet.

Diese und weitere Regelwerke wie beispielsweise die #acr("DSGVO") bilden einen rechtlichen Rahmen,
in dem Betroffene bei ungerechtfertigten Eingriffen oder Schäden Ansprüche geltend machen können.

Wurden beispielsweise beim Trainieren von #acr("KI")-Modellen Werke ohne Zustimmung des
Rechteinhabers genutzt, sieht der rechtliche Rahmen eine nachträgliche Bewertung und gegebenenfalls
einen Ausgleich vor. #footnote[vgl. @KuenstlicheIntelligenzUnda] Somit wird nachträglich zu einem
gerechten Zustand geführt.

Alleinstehend kann sie aber dazu führen, dass die Problemstellung, beispielsweise einer ungleichen
Verteilung, missachtet wird und nur der entstandene Schaden beglichen wird, nicht aber dessen
Ursprung. Um ein gesundes Verhältnis herzustellen, ist eine Wechselwirkung zwischen Judikative und
Legislative notwendig. Wird ein Schaden durch die Judikative kompensiert, sollte durch die
Legislative nach seinem Ursprung gesucht und dieser, wenn möglich, auch mit Gesetzen eingegrenzt
werden.
#footnote[vgl. @Gerechtigkeit iustitia commutativa]

In Bezug auf die Leitfrage ist korrektive Gerechtigkeit nicht in der Lage, Ungerechtigkeiten
auszuschließen. Trotz dieser Grenze bietet sie Mechanismen, die es nachträglich ermöglichen, den
Schaden zu begrenzen und teilweise auszugleichen.

Diese Gerechtigkeitsvorstellungen haben ihren Ursprung in der Philosophie, der Lehre vom kritischen
Nachdenken über grundlegende Fragen des Seins, Erkennens und Handelns. Basis dieser Position ist die
menschliche Logik, welche als wichtiges Werkzeug dient. #footnote[vgl. @Philosophie Abschnitt
  "Disziplinen der Philosophie"] Diese ist jedoch nicht die einzige Perspektive, von der die
Gerechtigkeit betrachtet werden kann. Betrachtet man Positionen, welche nicht ausschließlich auf
rein rationalen Grundlagen beruhen, stößt man unter anderem auf den biblischen
Gerechtigkeitsbegriff.

== Der biblische Gerechtigkeitsbegriff <biblischeGerechtigkeit>
"Gerechtigkeit ist bei Gott mehr als eine ausgewogene Rechtsprechung."
#footnote[@GerechtigkeitBasiswissenGlauben]

Im biblisch-theologischen Verständnis, wie es etwa von der #acr("EKD") dargestellt wird, können
durch mehrere der Bibel zu entnehmende Beispiele Perspektiven eröffnet werden. Grundlegend stellt
das Gleichnis von den Arbeitern im Weinberg #footnote[vgl. @Luther1912Bibel1999 Matthäus 20,1–16]
dar, dass Gerechtigkeit vor Gott nicht von der Leistung des Einzelnen abhängig ist. Dies bietet
einen Kontrast zu den philosophischen Ansätzen, die in @distributiveGerechtigkeit und
@korrektiveGerechtigkeit angesprochen wurden. Im Zustand der vollkommen gerechten Ordnung erhält
jeder so viel, wie er benötigt, unabhängig von erbrachten Leistungen.

Neben diesem Verständnis von Gerechtigkeit legen andere Bibeltexte ihren Fokus auf soziale
Ungerechtigkeiten und kritisieren diese. Verdeutlicht wird das am Buch des Propheten Amos. Besonders
in Amos 4, 1-4 kann die Kritik an der Ausbeutung sozial schwächerer Gruppen durch wohlhabende
Schichten erkannt werden. Der genutzte Wortlaut "ihr fetten Kühe auf dem Berge Samarias"
#footnote[@BibelNachMartin2016 Amos 4, 1] verdeutlicht die Verachtung Amos gegenüber der
ausbeutenden Schicht. In drastischen Bildern wird die kommende Strafe für diese Ausbeutung
geschildert. Dadurch kann ein Verständnis von Gerechtigkeit formuliert werden, welches vor allem den
Erwerb von Reichtum auf Kosten Benachteiligter in den Mittelpunkt stellt und kritisch hinterfragt.
#footnote[vgl. @BibelNachMartin2016 Amos 4, 1–4]

Auch dieser Gerechtigkeitsbegriff lässt sich auf #acr("KI") anwenden. Dabei liegt der Fokus
besonders auf dem Umgang mit gesellschaftlichen Ungleichgewichten und sozial schwächeren Gruppen.
Vorallem Entwicklungen, bei denen Gewinne auf Kosten anderer entstehen oder Verantwortung
vernachlässigt wird, werden kritisiert.

Damit werden die philosophisch-ethischen Betrachtungen durch die biblische Perspektive um eine
stärker moralisch geprägte Sichtweise ergänzt.

Die Anwendung der verschiedenen Gerechtigkeitsbegriffe auf #acr("KI") zeigt, dass nicht
pauschalisiert werden kann, ob sie das Leben ungerechter macht. Zusätzlich hängt die Bewertung stark
vom jeweiligen Betrachtungswinkel ab. Trotzdem kann in den meisten Perspektiven ein ähnliches
Verständnis eines gerechten Zustands erkannt werden. Der Weg, wie dieser erreicht werden soll,
unterscheidet sich aber.


#pagebreak()
= Mediale Umsetzung

== Ziel der medialen Umsetzung

Durch die Mediale Umsetzung soll die schriftliche Ausarbeitung unterstützt werden. Dabei sollen
keine neuen Argumente eingeführt oder zusätzliche Bewertungen vorgenommen werden. Stattdessen soll
sie die in der Arbeit erarbeiteten Inhalte in verdichteter und abstrahierter Form zugänglich machen.

Dabei steht die Leitfrage weiterhin im Mittelpunkt, wird jedoch in einer anschaulichen und
reduzierten Form aufbereitet, um Zentrale Zusammenhänge schneller erfassbar zu machen. Die mediale
Umsetzung übernimmt damit insbesondere eine vermittelnde Funktion zwischen komplexer Analyse und
verständlicher Darstellung.

Ziel ist es, die zentralen Erkenntnisse der Arbeit so aufzubereiten, das Zusammenhänge zwischen
technischen Grundlagen, gesellschaftlichen Auswirkungen und Fragen der Gerechtigkeit leichter
verständlich werden, ohne deren inhaltliche Komplexität vollständig zu verlieren.

Die Zielgruppe besteht aus Personen mit grundlegendem technischem Verständnis, ohne das detaillierte
Fachkenntnisse vorausgesetzt werden.

== Auswahl und Begründung des Mediums

Das Medium _Erklärvideo_ ist aufgrund mehrerer Aspekte sinnvoll.

Es eignet sich besonders, da die Zielgruppe mit dieser Art der Wissensvermittlung vertraut ist.
Zudem verbindet es auditive Vermittlung mit passenden visuellen Reizen, wodurch Inhalte nicht nur
gehört, sondern gleichzeitig bildlich unterstützt werden können.

Komplexe Zusammenhänge, die rein über die Tonspur schwer verständlich wären, können so einfacher
visualisiert und nachvollziehbar dargestellt werden.

== Inwiefern ist das Medium zielführend?

Das Erklärvideo ist zielführend, da es die in der Arbeit behandelten Inhalte in stark verdichteter
und anschaulicher Form darstellen kann. Insbesondere komplexe Zusammenhänge zwischen technischen
Grundlagen, gesellschaftlichen Auswirkungen und Fragen der Gerechtigkeit lassen sich dadurch
verständlich aufbereiten.

Das Medium legt einen besonderen Wert auf veranschaulichung. Dieser Aspekt mangelt bei der
Textuellen Ausarbeitung und kann so passend ergänzt werden.

== Wie die Umsetzung entstehen soll

Zuerst soll aus der Arbeit eine Sinnvolle Gliederung herausgearbeitet werden, welche als Grundlage
für ein Skript dient. Dieses Skript bildet die basis für die spätere Vertonung.

Aufbauend darauf soll der visuelle Teil erstellt werden, bei dem Schritt für Schritt passende
Grafiken und Bilder ergänzt werden. Diese sollen die auditiven Inhalte unterstützen und
veranschaulichen.

#pagebreak()
= Fazit
Im Verlauf dieser Arbeit wurden viele notwendigen Grundlagen geschaffen und Perspektiven eröffnet.
So stehen zur Beantwortung der Leitfrage technische, wirtschaftliche, gesellschaftliche und
schlussendlich ethische Aspekte und Sichtweisen zur Verfügung. Dadurch konnten sowohl Chancen als
auch mögliche Probleme und Spannungsverhältnisse herausgearbeitet werden. Diese Erkenntnisse dienen
nun der zusammenfassenden Betrachtung der Leitfrage.


== Zusammenführung der Erkenntnisse
Die Teilaspekte _besser_, _ungerechter_ und _teurer_ welche der Leitfrage zu entnehmen sind, wurden
in jeweils eigenen Kapiteln analysiert.

Für diese Betrachtung waren die technologischen Hintergründe in @knn essenziell, um daraus zu
schließen, dass #acr("KI")-Systeme auf großen Mengen an Daten, Rechenleistung und komplexen
mathematischen Modellen beruhen. Daraus wurden Fähigkeiten, welche das Leben verbessern, aber auch
Grenzen abgeleitet.

Gleichzeitig wurde deutlich, dass damit auch Kosten und somit Spannungsverhältnisse für die
Gesellschaft entstehen. Dabei stechen insbesondere die menschengemachten Trainingsdaten und die
Ressourcenintensität hervor. Außerdem wurde deutlich, dass #acr("KI") zu wirtschaftlichen und
gesellschaftlichen Ungleichgewichten führen kann.

Abschließend haben die Gerechtigkeitsbegriffe gezeigt, dass Gerechtigkeit unterschiedlich definiert
werden kann und dabei unterschiedliche Aspekte in den Vordergrund rücken. Daraus konnte abgeleitet
werden, dass verschiedene Anwendungen der #acr("KI") sehr individuelle Auswirkungen auf Einzelne und
die Gesellschaft haben können. Während einige zu persönlichen Erleichterungen führen, entstehen
durch andere, neue Ungleichheiten. Gleichzeitig wurde aufgezeigt, dass der breit definierte Begriff
#acr("KI") eine Schwarz-Weiß-Bewertung erschwert.


== Beantwortung der Leitfrage

Die pauschale Beantwortung der Leitfrage, ob #acr("KI") das Leben besser oder nur ungerechter und
teurer mache, wurde im Laufe der Arbeit immer schwerer. Die einzelnen Kapitel haben aufgezeigt,
warum die Auswirkungen stark von der Art des jeweiligen Systems und dessen Einsatzbereich abhängen.

Bei vielen Anwendungen hat sich ein positiver Einfluss durch Vereinfachung des Alltags, eine
schnellere Verarbeitung von Informationen und andere Aspekte gezeigt. Vorallem bei spezialisierten
Systemen kann durch vergleichsweise geringen Ressourcenbedarf ein verhältnismäßig großer Mehrwert
geschaffen werden.

Auf der anderen Seite wurde deutlich, dass die analysierten Merkmale vorallem bei großen,
ressourcenintensiven Modellen zu wirtschaftlichen und gesellschaftlichen Spannungen führen können.
Zu diesen Aspekten zählen außerdem auch die Konzentration von Einfluss, hohe Energie- und
Infrastrukturkosten und die Nutzung von menschlich erzeugten Daten.

Dadurch wurde deutlich, dass #acr("KI") weder ausschließlich zu einer Verbesserung noch
ausschließlich zu einer Verschlechterung gesellschaftlicher Lebensverhältnisse führt.

== Bedingungen für einen gesellschaftlich positiven Einsatz von KI
Ob der bereits heute erkennbare Nutzen langfristig die entstehenden Kosten und Ungleichgewichte
überwiegt, hängt maßgeblich von einem verantwortungsvollen und regulierten technologischen
Fortschritt ab.

Der in der #acr("EU") am 1. August 2024 in Kraft getretene #acr("EU AI Act") stellt zum Beispiel
einen maßgeblichen regulatorischen Rahmen dafür dar, welche Anwendungen im Bereich #acr("KI")
erlaubt sind und welche ausdrücklich untersagt werden. Teile der Regelungen werden bereits
angewendet, während andere aufgrund von Übergangsfristen erst schrittweise in Kraft treten. Dieses
und weitere Regelwerke werden maßgeblichen Einfluss auf die zukünftige Entwicklung und den
gesellschaftlichen Umgang mit #acr("KI") haben.

Dadurch sollen Risiken und gesellschaftliche Schäden begrenzt werden, ohne gleichzeitig die
technologische Entwicklung vollständig einzuschränken.







#pagebreak() // erstmal nur zur Übersicht

// Einfügen und konfigurieren des Literaturverzeichnisses
#bibliography(
  "literatur/meineLiteratur.bib",
  style: "literatur/chicago-author-date.csl",
  title: "Literaturverzeichnis",
)
