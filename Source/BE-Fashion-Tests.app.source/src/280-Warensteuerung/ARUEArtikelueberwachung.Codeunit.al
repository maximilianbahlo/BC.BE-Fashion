// [FEATURE]
codeunit 92114 "ARUE - Artikelueberwachung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure ARÜ_0010_Selektieren_der_Kriterien()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Für eine Artikelüberwachung werden die entsprechenden Filterkriterien eingegeben und die Betrachtungsebenen festgelegt (Artikel bzw. Artikel-Farbe).& ;

        // 

    end;

    // [Test]
    procedure ARÜ_0020_Artikelvorschläge_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mittels der Funktion „Berechnen“ werden die entsprechenden Artikel mit ihren Kennzahlen und ihrer Historie angezeigt. Je nach Betrachtungswinkel (Artikelverfolgung oder ArtBeo) wird die vollständige Historie des Artikels nach Kalenderwochen dargestellt (Artikelverfolgung) bzw. eine Summenzeile mit Anzeige der Abverkaufsbewegung der letzten vier Kalenderwochen angezeigt (ArtBeo). Die Basisinformation sind in beiden Blickwinkeln die gleichen. Die Artikelverfolgung erlaubt auf Wochenebene eine noch genauere Betrachtung von LUG und AVQ.& ;

        // 

    end;

    // [Test]
    procedure ARÜ_0030_Artikelvorschläge_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Das Ergebnis kann manuell bearbeitet werden. Anhand der Kennzahlen werden Entscheidungen über die Umschichtung oder Reduzierung der Ware getroffen. Nach Möglichkeit wird zu Beginn immer erst versucht die Ware mittels Umschichtungsanweisungen auf besser verkaufende Filialen zu konzentrieren. Stellt sich damit kein Erfolg ein oder ist der Lebenszyklus des Artikels entsprechend vorangeschritten, besteht die Möglichkeit den Artikel unter Angabe eines neuen VK-Preises entsprechend zur Reduzierung vorzuschlagen. Eine Reduzierung wird über die Artikelbeobachtung erfasst.& ;

        // 

    end;

    // [Test]
    procedure ARÜ_0040_Artikelvorschlag_übergeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Ist der Artikelvorschlag bearbeitet, wird dieser in die unterschiedlichen Warensteuerungsarten anhand der Funktionen (Umschichtung errichten, Preisverwaltung errichten) übergeben. Die weitere Bearbeitung erfolgt in den Sammelbelegen der Umschichtung und Preisverwaltung.& ;

        // 

    end;

    // [Test]
    procedure ARÜ_0050_Warensteuerung_monitoren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Im Nachgang erfolgt eine erneute Abfrage der Artikel zur Erfolgskontrolle der Maßnahmen.& ;

        // 

    end;


}
