// [FEATURE]
codeunit 92030 "EED - EDI-Export Debitor"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure EED___EDI_Export_Debitor()
    begin
        // [FEATURE]
        // [SCENARIO]
         // &lt;DIV&gt;&lt;DIV&gt;&lt;P&gt;Testen nach Drehbuch&lt;/P&gt;&lt;/DIV&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;/P&gt;&lt;/DIV&gt;

         // 

    end;

    // [Test]
    procedure EED_0010_Verkaufsangebot_anlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure EED_0020_Kopfdaten_befüllen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure EED_0030_Artikelzeilen_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure EED_0040_Errichte_PRICAT_Katalog()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Häkchen Errichte OUT PRICAT

         // 

         // Artikelkategorie wählen

         // 

         // mit OK bestätigen

         // Katalog wird berechnet und in die Artikelzeilen übertragen

    end;

    // [Test]
    procedure EED_0050_OUT_ORICAT_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Im Register AKTIONEN Klick auf „Errichte Out PRICAT“

         // 

         // Klick auf „OUT PRICAT“ um die PRICAT anzuzeigen

         // 

    end;

    // [Test]
    procedure EED_0060_Exportbeleg_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure EED_0070_Datei_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // 

         // Errichtet aus dem Exportbeleg eine Datei

    end;

    // [Test]
    procedure EED_0080_Prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Aufruf EDI Historie dort Beleg prüfen

         // 

    end;


}
