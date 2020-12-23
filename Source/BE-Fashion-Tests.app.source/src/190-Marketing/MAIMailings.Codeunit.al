// [FEATURE]
codeunit 92082 "MAI - Mailings"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure MAI___Mailings()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;MAI - Mailings Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure MAI_0010_Segment_öffnen__()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Angelegtes Segment mit relevanten Kontakten für Mailing wird geöffnet

        // Segment wird geladen

    end;

    // [Test]
    procedure MAI_0020_Aktivität_auswählen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Aktivitätenvorlagencode&;#39; für das Mailing auswählen

        // 

        // Dialog bestätigen

        // Daten aus Vorlage übernommen

    end;

    // [Test]
    procedure MAI_0030_Betreffzeile_definieren___Dialog_bestätigen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // ggf. &;#39;Sprachcode (Standard)&;#39; ändern

        // 

        // Betreffzeile der Mail in &;#39;Betreff (Standard)&;#39; definieren

        // 

    end;

    // [Test]
    procedure MAI_0040_Dateianhang_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Dateianhang&;#39;/&;#39;Öffnen&;#39; öffnet Serienbrief in Word. Kann dort bearbeitet werden

        // 

        // Haken &;#39;Word-Dokumente als Anh. senden&;#39; setzen

        // Serienbrief aus Aktivitätenvorlage laden

    end;

    // [Test]
    procedure MAI_0050_Kampagne_auswählen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kampagnennr.:&;#39;  entsprechende auswählen

        // 

    end;

    // [Test]
    procedure MAI_0060_Protokollieren_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // es erfolgt E-Mail Versand und Aktivitätenprotokollposten werden geschrieben

        // E-Mails werden über verknüpftes Outlook Konto an Kontakte versendet

    end;


}
