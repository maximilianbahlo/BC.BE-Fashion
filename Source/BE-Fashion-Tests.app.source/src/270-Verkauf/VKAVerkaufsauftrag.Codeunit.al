// [FEATURE]
codeunit 92111 "VKA - Verkaufsauftrag"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure VKA_MAN_0010_Auftragskopf_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Belegkopf ausfüllen

        // Debitorenstammdaten werden automatisch ergänzt

    end;

    // [Test]
    procedure VKA_MAN_0020_Auftragszeilen_hinzufügen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Artikel über das Feld Artikelnummer auswählen

        // Artikelstammdaten werden automatisch ergänzt

    end;

    // [Test]
    procedure VKA_MAN_0030_Größen_und_Farben_definieren_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Größen/Farb Kombinationen über Matrixerfassung auswählen &;#39;Funktionen/Matrixerfassung&;#39;

        // Zeilen stimmen mit in Matrix eingegebenen Daten überein 

    end;

    // [Test]
    procedure VKA_MAN_0040_Verkaufsauftrag_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Preise und Rabatte können manuell angepasst werden

        // Gesamtpreis wird automatisch angepasst

    end;

    // [Test]
    procedure VKA_MAN_0050_Verkaufsauftrag_freigeben_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // START/Freigeben&;#39;

        // 

    end;

    // [Test]
    procedure VKA_MAN_0060_Status_überwachen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Neu angelegter Verkaufsauftrag wird in Auftragsübersicht angezeigt

        // 

    end;


}
