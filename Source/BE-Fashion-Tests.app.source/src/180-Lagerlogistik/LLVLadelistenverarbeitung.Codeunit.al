// [FEATURE]
codeunit 92072 "LLV - Ladelistenverarbeitung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure LLV___Ladelistenverarbeitung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;LLV - Ladelistenverarbeitung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure LLV_0010_Beleg_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Je Sendung und Zusteller ein neuen Beleg errichten

        // 

        // Pflichtfelder: &;#39;Zustellercode&;#39;, &;#39;Warenausgangsdatufilter&;#39;

        // 

    end;

    // [Test]
    procedure LLV_0020_Herkunftsbelege_holen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  &;#39;Herkunftsbelege holen&;#39;; entsprechende Belege auswählen 

        // Warenausgangsbelege wird geladen, Paketbelege wird geladen

        // Mittels Scanfunktion können einzelne Pakete/Warenausgänge ergänzt werden

        // 

    end;

    // [Test]
    procedure LLV_0030_Beleg_freigeben_Freigeben_wählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Überprüfung auf Vollzähligkeit

        // 

        // Überprüfen ob alle Belege enthalten

        // 

    end;

    // [Test]
    procedure LLV_0040_Beleg_registrieren_()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  &;#39;Registrieren&;#39; wählen

        // Beleg wird gebucht

        // Protokollierung des Versandes

        // 

        // Archivierung des Ladelistenbelegs

        // 

    end;

    // [Test]
    procedure LLV_0050_Beleg_übergeben_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Ladeliste drucken und Zusteller mit Ware übergeben

        // 

    end;


}
