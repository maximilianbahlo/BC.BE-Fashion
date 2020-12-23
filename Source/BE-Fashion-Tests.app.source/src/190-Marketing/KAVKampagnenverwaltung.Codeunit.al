// [FEATURE]
codeunit 92081 "KAV - Kampagnenverwaltung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure KAV___Kampagnenverwaltung()
    begin
        // [FEATURE]
        // [SCENARIO]
         // &lt;DIV&gt;&lt;P&gt;KAV - Kampagnenverwaltung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure KAV_0010_Segment_zuordnen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Der Kampagne wird ein Segment zur Definition der Zielgruppe zugeordnet. Segmente stellen Kontaktgruppen dar, die über eine Filterfunktion für alle Kontaktfelder, Profilantworten, Verteiler, Aktivitätenprotokollposten, Verantwortlichkeiten, Branche, Geschäftsbeziehungen, Wertposten festgelegt werden können. Je Segment werden Aktivitäten über die Vorgabe von Aktivitätenvorlagen sowie Dateianhänge definiert.

         // 

    end;

    // [Test]
    procedure KAV_0020_Segment_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Es können Kontakte anhand verschiedener Filterkriterien hinzugefügt und entfernt sowie Aktivitäten, wie Telefonanruf oder Geschäftsbrief segmentbezogen festgelegt werden.

         // 

    end;

    // [Test]
    procedure KAV_0030_Kampagnenpreise_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Für ausgewählte Artikel werden Kampagnenpreise hinterlegt.

         // 

    end;

    // [Test]
    procedure KAV_0040_Kampagnenpreise_aktivieren()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Um die Aktionspreise für die Preisfindung zum angelegten Start- und Enddatum zu aktivieren, wird die Funktion VK-Preise aktivieren verwendet.

         // 

    end;

    // [Test]
    procedure KAV_0050_Kampagne_nachverfolgen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Der Mitarbeiter hinterlegt Aufgaben zur Kampagne und zur Nachverfolgung. Dabei ist eine Synchronisierung mit MS Outlook möglich. Mit angegebenem Enddatum endet die Artikelaktion bzw. Kampagne automatisch. Sollte dies nicht der Fall sein, muss das Enddatum eingetragen werden.

         // 

    end;


}
