// [FEATURE]
codeunit 92115 "NOS - Nachsortierung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure NOS_STD_0010_Nachsortierung_anlegen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nachsortierug errichten

        // 

        // Art der Nachsortierung festlegen (&;#39;aus Lager&;#39;)

        // 

        // Umsatzzeitraumsformel (Abverkauf) festlegen

        // 

        // evtl. weitere Filter

        // Umlagerungsbelege werden erstellt (Umlagerung aus eigenem Zentrallager)

    end;

    // [Test]
    procedure NOS_STD_0020_Vorschlag_berechnen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Vorschlag berechnen&;#39; errichtet Nachsortiervorschlag auf Basis der Kopfdaten

        // Bestandsstammdaten werden geladen (Auskunft über Bestandssituation des Artikels)

    end;

    // [Test]
    procedure NOS_STD_0030_Vorschlag_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mengen können gelöscht/hinzugefügt werden

        // 

    end;

    // [Test]
    procedure NOS_STD_0040_Beleg_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Belege errichten&;#39;: Belege für nachzusortierenden Artikel werden erzeugt

        // Umlagerungsaufträge werden erzeugt

    end;


}
