// [FEATURE]
codeunit 92089 "MPD - Masspunkt-Definition"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure MPD___Maßpunkt_Definition()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;MPD - Maßpunkt-Definition Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;MPD - Maßpunkt-Definition Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure MPD_0010_Modell_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // In der Ansicht &;quot;Modelle&;quot; wird das Modell ausgewählt, für welches eine Maßtabelle angelegt bzw. bearbeitet werden soll.

        // 

    end;

    // [Test]
    procedure MPD_0020_Maßtabelle_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Für ein bestehendes Modell kann eine neue Maßtabelle angelegt werden. Maßtabellen erhalten auf Ebene der Größengänge eine eindeutige Kennzeichnung. Mehrere Maßtabellen zum gleichen Größengang werden über Versionsnummern voneinander abgegrenzt. Dies ist vor allem notwendig, wenn die Maßtabelle im Laufe der Zeit durch den Musterungsprozess aktualisiert wird, oder es sich um einen Repeatartikel handelt, der nun bei einem anderen Produzenten beschafft wird

        // 

    end;

    // [Test]
    procedure MPD_0030_Vorlage_zuordnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Im Maßtabellenkopf wird eine Vorlage ausgewählt. Mithilfe dieser Vorlage werden alle vom Design vordefinierten Sprungpunkte in die Maßtabellenzeilen des Modells übernommen.

        // 

    end;

    // [Test]
    procedure MPD_0040_Maßpunkte_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Maßpunkte aus der Vorlage können bearbeitet werden. Dazu werden zunächst eventuell zusätzliche Maßpunkte eingefügt bzw. Maßpunkte entfernt, die beim aktuellen Modell nicht relevant sind. Anschließend werden die Maße für die Referenzgröße eingetragen. Die entsprechenden erwarteten Messwerte für die weiteren Größen ergeben sich aus den Graduierungssprüngen. Je Messpunkt kann eine Toleranz für die Messung vorgegeben werden. Wird keine Toleranz vorgegeben, so ergibt sich die Toleranz bei Kontrollmessung aus der mittleren Abweichung zwischen den Messpunkten.

        // 

    end;

    // [Test]
    procedure MPD_0050_Maßtabelle_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Ist die Bearbeitung abgeschlossen, wird die Maßtabelle freigegeben. Nur freigegebene Maßtabellen können in den nachfolgenden Prozessen verwendet werden.

        // 

    end;


}
