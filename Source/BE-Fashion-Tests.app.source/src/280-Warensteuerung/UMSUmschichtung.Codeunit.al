// [FEATURE]
codeunit 92120 "UMS - Umschichtung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure UMS_0010_Beleg_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg der Artikelumschichtungsauswahl wird errichtet. Je Umschichtungsvorgang wird ein neuer Beleg errichtet. Vorgabewerte werden bei Anlage aus einer zentralen Einrichtung übernommen.& ;

        // 

    end;

    // [Test]
    procedure UMS_0020_Artikel_filtern()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die zu analysierenden Artikel werden über Filtereinstellungen eingegrenzt. Kriterien können sein Betrachtungszeitraum, Wichtung, Abverkaufsquote, LUG, Mindestmengen usw. Weitere Filter sind z.B. Warengruppe, Lagerorte, letzter Wareneingang der Filiale, Reduzierungsstufe etc. Die zu betrachtenden Artikel werden in die Zeilen der Artikelumschichtung übernommen. Je nach Umschichtungsebene wird eine Zeile je Artikel oder Artikel-Farbe angelegt. Auf Ebene der Zeilen werden erste Kennzahlen für die betrachtete Ebene angezeigt. Diese hilft dem Bearbeiter bei der Entscheidung zur Durchführung von Umschichtungen. Angezeigt werden u.a. Abverkaufsquote, LUG, Wochen nach letztem WE, Datum letzte Umschichtung und Bestände.& ;

        // 

    end;

    // [Test]
    procedure UMS_0030_Vorschlag_berechnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Auf Basis der Positionen kann vom System ein Umschichtungsvorschlag errichtet werden. Anhand eines Algorithmus wird je betrachteter Umschichtungsebene die optimale Umverteilung der Ware unter den Filialen berechnet. Das Ergebnis kann dabei je nach Berechnungsbasis (Abverkaufsquote oder Abverkaufsmenge) variieren. Die Ermittlung erfolgt dabei anhand der Abverkaufskennzahlen der Filialen. Die Einstufung in gute und schlechte Filialen erfolgt dabei dynamisch durch die Bildung einer mittleren Abverkaufskennzahl. Filialen mit Abweichungen oberhalb der mittleren Abverkaufskennzahl werden als gut verkaufende Filialen eingestuft. Filialen mit negativer Abweichung werden als schlecht verkaufende Filialen klassifiziert. Vom System wird i.d.R. eine 1:1 Umschichtung angestrebt, d.h. je Abgabefiliale wird genau eine Empfangsfiliale gesucht. Ist dies nicht möglich, erfolgt die Betrachtung erneut unter Einbezug von Toleranzen. Zusätzlich wird zur Verringerung von Transportkosten nach Möglichkeit eine nachgelagerte Empfangsfiliale innerhalb der eigenen Tour der Abgabefiliale gesucht. Ist der Bestand einer Filiale zu groß für die direkte Zuweisung auf eine andere Filiale, so teilt das System den Empfang automatisch auf zwei oder mehrere Filialen auf. Der Empfang und auch die Abgabe werden gegen Schwellwerte geprüft, sodass Filialen mit einem Bestand von z.B. noch einem Teil keine Umschichtungsanforderung erhalten. Dieses Teil könnte bereits abverkauft oder Inventurdifferenz sein. Es handelt sich dabei um die Umschichtungsabgabeuntergrenze. Soll vom System kein Vorschlag erstellt werden, erfolgt die Bearbeitung manuell im Unterbeleg „Artikelumschichtung“.& ;

        // 

    end;

    // [Test]
    procedure UMS_0040_Vorschlag_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Je erzeugtem Vorschlag kann auf Positionsebene im Umschichtungsauswahlbeleg ein Unterbeleg geöffnet werden. Dieser enthält den Umschichtungsvorschlag mit direkter Ansprache der Abgabe- und Empfangsfilialen. Eine Bearbeitung ist auf Ebene der Filialen möglich.& ;

        // 

    end;

    // [Test]
    procedure UMS_0050_Beleg_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Damit die Maßnahme wirksam wird, werden die Filialen über die Umschichtungsanweisung (Abgabe und Empfang) benachrichtigt. Die Übermittlung an die Filialen erfolgt als Intraneteintrag oder Information per Mail (Umschichtungsanweisung Abgabefilialen, Umschichtungsbenachrichtigung Empfangsfilialen).& ;

        // 

    end;


}
