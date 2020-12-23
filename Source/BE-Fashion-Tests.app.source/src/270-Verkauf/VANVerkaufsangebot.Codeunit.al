// [FEATURE]
codeunit 92108 "VAN - Verkaufsangebot"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure VAN_MAN_0010_Angebotskopf_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kopfdaten erfassen

        // 

        // Pflichtfeld: &;#39;Debitorenname&;#39;

        // 

        // Kampagnenzuordnung möglich

        // Debitorenstammdaten laden

    end;

    // [Test]
    procedure VAN_MAN_0020_Angebotszeilen_hinzufügen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Positionen umfassen Artikel, oder Warengruppen

        // 

        // Artikel über &;#39;Nr.&;#39; auswählen, Varianten über &;#39;Matrixerfassung&;#39; erstellen (&;#39;Übertrage Matrix&;#39;)

        // Artikelstammdaten und Debitorenstammdaten laden

    end;

    // [Test]
    procedure VAN_MAN_0030_Angebot_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Positionen können überarbeitet werden (Rabatte, VK-Preise,..)

        // 

        // können gedruckt oder per &;#39;E-Mail senden&;#39; versendet werden

        // 

    end;

    // [Test]
    procedure VAN_MAN_0040_Verfügbarkeiten_prüfen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Bei &;#39;Sofortauftrag&;#39; wird Verfügbarkeit im Bestand überprüft

        // Bestandsstammdaten laden

    end;

    // [Test]
    procedure VAN_MAN_0050_Auftrag_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nach Kundenbestätigung wird Angebot in Auftrag umgewandelt

        // 

        // Angebotskonditionen werden mit übernommen

        // Auftragsbeleg erstellen

    end;


}
