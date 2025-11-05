# Seminararbeit

In diesem typst Projekt (git repository) wird die Ausarbeitung für die Semiararbeit erstellt, die im Rahmen des Seminarkurses in der Jahrgangstufe 1 des
technischen Gymnasiums anzufertigen ist.

# Tools

Auf dem Computer mit dem an der Seminararbeit gearbeitet werden soll muss folgende Software installiert sein:

- git
- gnupg oder openssh
- Zotero
- VS Code mit dem tinymist Plugin

# Verwendung mit VS Code

Um mit diesem Projekt zu arbeiten, öffnet man es in VS Code. Hier kann es zwei Situationen geben: Der Projektordner befindet sich schon auf dem eigenen
Rechner oder eben nicht.

Im Fall, dass sich der Projektordner noch nicht auf dem eigenen Rechner befindet, muss man auf den blauen <>Code Button weiter oben
in der gitea Oberfläche klicken. Aus dem sich öffnenden Untermenü ist der Menüpunkt Mit VS Code öffnen auszuwählen. Es öffnet sich
VS Code und man wird aufgefordert, den Projektordner an einer geeigneten Stelle im Dateisystem abzulegen.

Ist der Projektordner bereits im Dateisystem des eigenen Computers vorhanden, dann kann dieser einfach über den Dateibrowser (z.B. Windows Explorer) mittels
Kontextmenü und dortiger Auswahl von Mit Code öffnen geöffnet werden.

In beiden Fällen kann jetzt mit der Bearbeitung begonnen werden.

# Verwendung von git

Mit dem Werkzeug git können Änderungen an der Seminararbeit protokolliert werden. Dazu bietet VS Code über den Button _Source Control_ in der Activitybar
eine einfach zu bedienende Oberfläche an.

In diese kann man

    1. erkennen welche **aktuellen** Änderungen es aktuell an den Datei im Projekt gibt.
    2. Änderungen zur Protokollierung auswählen (stagen).
    3. Änderungen mit einer passenden Bemerkung (commit message) protokollieren.
    4. Änderungen auf gitea übertragen (pushen).

Bei der Verwendung von git zur Änderungsverfolgung (Protokollierung) gilt die folgende Faustformel: Immer wenn man einen **in sich geschlossenen**
Gedankengang umgesetzt hat **muss** dieser protokolliert werden. Beim Schreiben von Text ist das immer dann der Fall, wenn man einen Sachverhalt
ausformuliert und mit weiteren Informationen wie Bildern oder Tabellen versehen hat.

Sinn und Zweck dieses Vorgehens ist es, dass man selber und andere (in diesem Fall der Lehrer) den "Werdegang" des Gesamtdokuments nachvollziehen kann.
Desweiteren wird man vor allem nie das Problem haben, dass man sich etwas kaputt macht. Denn bei einem sauber mit git protokollierten Projekt kann man
immer in die Vergangenheit "zurückgehen", denn alle Änderungen die man gemacht hat, sind als einzelne "Objekte" vorhanden. Man kann also jederzeit quasi
in die Vergangenheit reisen.

# Richtiges Zitieren

Wenn du fremdes Gedankengut verwendest, musst du dies kennzeichnen. Das bedeutet, dass du zu allen Informationen, die von Anderen stammen, die jeweilige
Quelle angibst.

Nur so können die Lesenden deine Gedanken nachverfolgen und die verwendeten Quellen selbst ausfindig machen. Gibst du die Quellenangabe nicht oder unvollständig
an, begehst du ein **Plagiat**.

Es gibt zwei grundsätzliche Zitatarten. Das direkte und das indirekte Zitat. Beim direkten Zitat wird ein Text eins zu eins übernommen (sogar mit Rechtschreibfehlern).
Dazu wird es in Anführungsstriche gesetzt und etwas eingerückt.

Beim indirekten Zitat gibt man das was jemand anderes erdacht und verfasst hat mit seinen eigenen Worten wieder. Das macht man

**Merke**: Auch ein umformulierter Text, den man "kopiert" hat muss also kenntlich gemacht werden!

## Verweis in der Fußnote

Zitate müssen wie oben bereits gesagt mit einer Quellenangabe versehen werden. Bei der deutschen Zitierweise werden die Quellen mithilfe von Fußnoten auf derselben
Seite gekennzeichnet. Dazu musst du

    1. Am Ende eines Zitat eine Fußnote einfügen. Das geht mit Hilfe der typst Funktion footnote
        ```
            Ein zitierter Text #footnote[Fußnotentext]
        ```
    2. Im Fussnotentext muss du die Quelle in abhängigkeit von der Zitatart wie folgt angeben:
        - direktes Zitat: (Autor, Jahr), S. a-b
        - indirektes Zitat: vgl. (Autor, Jahr), S. a-b

        Die Angaben in Klammern kann man von typst aus der Literaturdatenbank (mit bibliography eingefügt) mit Hilfe einer Referenz einfügen lassen.
        Ein Beipiel zeigt das folgende Codesnippet
        ```
           vgl. @kecher_uml_2021, S. 342-345
        ```
        Das sorgt dafür, dass die Quelle aus der Literaturdatenbank ins Literaturverzeichnis aufgenommen wird. In diesem Verzeichnis stehen also immer nur
        die Einträge, die man auch tatsächlich verwendet. Löscht man eine Referenz dann verschwindet auch automatisch der Eintrag.
