// [FEATURE]
codeunit 92071 "LKO - Lagerkorrektur"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure LKO___Lagerkorrektur()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;LKO - Lagerkorrektur Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure LKO_0010_Belegkopf_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kopfdaten ausfüllen

        // Artikelstammdaten werden geladen und ausgefüllt&lt;BR/&gt;Kreditoren/Debitorenstammdaten werden geladen und ausgefüllt

        // Lagerort&;#39; angeben

        // 

        // Festlegung Zu- oder Abgang

        // 

    end;

    // [Test]
    procedure LKO_0020_Belegzeilen_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Artikel nach Art und Menge erfassen

        // 

        // evtl. &;#39;SCAN&;#39; Funktion zur Artikelerfassung nutzen

        // Artikelstammdaten werden geladen

    end;

    // [Test]
    procedure LKO_0030_Lagerkorrekturbeleg_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Eingegebene Daten überprüfen

        // 

    end;

    // [Test]
    procedure LKO_0040_Lagerkorrekturbeleg_buchen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Buchen&;#39; bucht den Lagerkorrekturbeleg

        // Die entsprechenden Posten werden gebucht

    end;


}
