// [FEATURE]
codeunit 92084 "SEG - Segmentierung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure SEG___Segmentierung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;DIV&gt;&lt;P&gt;SEG - Segmentierung Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;SEG - Segmentierung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure SEG_0010_Neues_Segment_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // neues Segment in Segmentübersicht oder in Kampagne erstellen

        // 

    end;

    // [Test]
    procedure SEG_0020_Kopfdaten_ausfüllen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kopfdaten ausfüllen

        // 

    end;

    // [Test]
    procedure SEG_0030_Kontakte_hinzufügen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Manuell in Zeilen

        // 

        // Schaltfläche &;#39;Kontakte hinzufügen…&;#39; nutzen

        // 

        // Kontakte werden über Filter hinzugefügt

        // 

        // Schritt Rückgängig: &;#39;AKTIONEN/Segment/Ein Kriterium zurück&;#39;

        // 

    end;

    // [Test]
    procedure SEG_0040_Aktivitäten_definieren_()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  &;#39;Aktivitätenvorlagencode&;#39; wählen (in Zeilen)

        // 

        // Dateianhänge definieren (AKTIONEN/Dateianhang)

        // 

        // evtl. Segment einer Kampagne zuordnen (in Abschnitt &;#39;Kampagne&;#39;)

        // 

    end;


}
