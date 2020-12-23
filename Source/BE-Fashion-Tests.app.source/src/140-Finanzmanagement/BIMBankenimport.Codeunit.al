// [FEATURE]
codeunit 92046 "BIM - Bankenimport"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure BIM___Bankenimport()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;BIM - Bankenimport Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure BIM_STD_0010_Kontoauszüge_im_Verzeichnis_speichern()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure BIM_STD_0020_Bankdatei_importieren()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure BIM_STD_0030_Kontoauszugszeilen_ins_BuchBlatt_importieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die ausgewählten Kontoasuzüge werden pro Zeile in das Erw. Zahlungseingang Buch importiert.

        // (vorkontierte) Buchblattzeilen

    end;

    // [Test]
    procedure BIM_STD_0040_Zeilen_ausgleichen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure BIM_STD_0050_Zahlungen_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;


}
