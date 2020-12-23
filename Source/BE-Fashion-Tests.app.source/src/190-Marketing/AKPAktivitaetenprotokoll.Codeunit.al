// [FEATURE]
codeunit 92080 "AKP - Aktivitaetenprotokoll."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure AKP___Aktivitätenprotokollierung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;AKP - Aktivitätenprotokollierung Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure AKP_0010_Kontakt_öffnen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // 

        // Kontakt für Interaktion wird geöffnet

    end;

    // [Test]
    procedure AKP_0020_Aktivität_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Auf Kontaktkarte &;#39;Aktivität erstellen&;#39; wählen

        // 

        // Mittels &;#39;Aktivitätenvorlagencodes&;#39; wird Aktivität ausgewählt

        // 

        // Pflichtfelder: &;#39;Aktivitätenvorlagencode&;#39;/&;#39;Beschreibung&;#39;

        // Stammdaten laden

    end;

    // [Test]
    procedure AKP_0030_Aktivitätsdetails_erfassen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Details zur Aktivität hinterlegen

        // 

        // Bewertung&;#39;

        // 

        // Aktivität Kampagne zuordnen

        // 

        // Verkaufschancen&;#39; über &;#39;NAVIGATE/Verkaufschancen&;#39; anlegen/bearbeiten

        // 

    end;

    // [Test]
    procedure AKP_0040_Aktivität_abschließen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Aktivitäten über &;#39;Aktivitätenprotokollposten&;#39; auffindbar

        // Aktivitätenprotokollposten schreiben

    end;


}
