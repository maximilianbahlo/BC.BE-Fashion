// [FEATURE]
codeunit 92069 "KOV - Kommissioniervorschlag"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure KOV___Kommissioniervorschlag()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;KOV - Kommissioniervorschlag Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure KOV_STD_0010_Kommissioniervorschlag_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kommissioniervorschlag mittels &;#39;Neu&;#39; errichten

        // 

        // Kopfaten ausfüllen

        // 

    end;

    // [Test]
    procedure KOV_STD_0020_Artikelvorauswahl_treffen_opt()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  &;#39;Artikelvorauswahl&;#39;

        // 

        // Auswahl des Artikels über Nummer

        // Artikelstammdaten werden geladen

    end;

    // [Test]
    procedure KOV_STD_0030_Filter_festlegen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  &;#39;Filter setzen&;#39;, Kriterien wählen

        //  &;#39;Filter setzen&;#39;, Kriterien wählen

    end;

    // [Test]
    procedure KOV_STD_0040_Zuteilung_vorschlagen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Funktion/Zuteilung vorschlagen&;#39;

        // Status = &;quot;Zugeteilt&;quot;

    end;

    // [Test]
    procedure KOV_STD_0050_Kommissioniervorschlag_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kommissioniervorschlag/Zuteilbar Detail&;#39; 

        // 

        // Spalte &;#39;Menge zugeteilt&;#39; bei Bedarf ändern

        // 

    end;

    // [Test]
    procedure KOV_STD_0060_Warenausgänge_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Zeilen markieren

        // 

        // Funktion/Warenausgang erstellen&;#39;

        // Haken &;#39;Warenausgang erstellt&;#39; wird gesetzt

    end;

    // [Test]
    procedure KOV_STD_0070_Kommissioniervorschlag_abschließen__()
    begin
        // [FEATURE]
        // [SCENARIO]
        // START/Abschließen&;#39;

        // geblockte Mengen werden wieder freigegeben

    end;


}
