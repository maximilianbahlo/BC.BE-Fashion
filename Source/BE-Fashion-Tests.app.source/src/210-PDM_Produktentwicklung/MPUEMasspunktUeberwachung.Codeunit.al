// [FEATURE]
codeunit 92090 "MPUE - Masspunkt-Ueberwachung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure MPÜ___Maßpunkt_Überwachung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;MPÜ - Maßpunkt-Überwachung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure MPÜ_0010_Modell_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // In der Ansicht &;quot;Modelle&;quot; wird das Modell ausgewählt, für dessen Musterteil eine Kontrollmessung angelegt bzw. durchgeführt werden soll.

        // 

    end;

    // [Test]
    procedure MPÜ_0020_Maßtabelle_Produktüberwachung_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die „Produktüberwachung Maßtabelle“ wird vom Modell über eine Funktion errichtet bzw. geöffnet. Die Basis ist dabei analog zur Maßtabelle die Artikel-Größengang-Ebene. Ist eine freigegebene Maßtabelle vorhanden, so wird diese automatisch in Bezug gesetzt und in der Überwachung hinterlegt.

        // 

    end;

    // [Test]
    procedure MPÜ_0030_Kopfdaten_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Erfolgt die Kontrolle auf Basis einer bestimmten Maßtabelle (alte/historische Version), so kann nach Errichtung einer neuen Produktüberwachung diese Maßtabelle ausgewählt werden. Durch Angabe der Referenzgröße kann die Auswertungsbetrachtung auf Zeilenebene umgeschaltet werden.

        // 

    end;

    // [Test]
    procedure MPÜ_0040_Neue_Erfassung_starten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über die Funktion &;quot;Neue Erfassung&;quot; öffnet sich ein neuer Beleg zur Erfassung der Kontrolldaten. Im Belegkopf muss die gesendete Musterart ausgewählt werden.

        // 

    end;

    // [Test]
    procedure MPÜ_0050_Kontrollmessung_durchführen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Je Messpunkt wird die Kontrollmessung in der jeweiligen Größe eingetragen. Dabei berechnet das System automatisch die Abweichung zur vorgegebenen Maßtabelle und stellt diese in einer Differenz dar. Die Referenzmengen können dabei ein- oder ausgeblendet werden. Die Hervorhebung der Differenzen ist abhängig von der in der Maßtabelle definierten Toleranz. Ist keine explizite Toleranz angegeben so ermittelt das System selbstständig eine Toleranz aus der mittleren Abweichung des Messpunktes zwischen den Messgrößen.

        // 

    end;

    // [Test]
    procedure MPÜ_0060_Ergebnisse_überwachen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Differenzen können in der Maßtabelle Produktentwicklung überwacht werden. Durch Änderung der Graduierung Referenzgröße im Kopf der Überwachung werden die entsprechenden Messergebnisse in den Zeilen dargestellt.

        // 

    end;

    // [Test]
    procedure MPÜ_0070_Maßtabelle_Produktüberwachung_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nach Beendigung der Kontrollmessungen wird die Produktüberwachung Maßtabelle freigegeben.

        // 

    end;


}
