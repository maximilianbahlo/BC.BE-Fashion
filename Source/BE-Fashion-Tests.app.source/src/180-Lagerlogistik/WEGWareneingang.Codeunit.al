// [FEATURE]
codeunit 92077 "WEG - Wareneingang"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure WEG___Wareneingang()
    begin
        // [FEATURE]
        // [SCENARIO]
         // &lt;DIV&gt;&lt;P&gt;WEG - Wareneingang Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure WEG_MAN_0010_Wareneingangsbeleg_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Beleg anlegen

         // 

         // Kopfdaten ausfüllen

         // 

    end;

    // [Test]
    procedure WEG_MAN_0020_Herkunftsbeleg_holen_()
    begin
        // [FEATURE]
        // [SCENARIO]
         // offene Mengen in Wareneingang übernehmen

         // 

         // Herkunftsbelege holen

         // 

    end;

    // [Test]
    procedure WEG_MAN_0030_Zeilendaten_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure WEG_MAN_0040_Summenprüfung_durchführen__()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure WEG_MAN_0050_Wareneingang_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // 

         // Artikelposten, Wertposten und gebuchte Belege werden erzeugt

    end;


}
