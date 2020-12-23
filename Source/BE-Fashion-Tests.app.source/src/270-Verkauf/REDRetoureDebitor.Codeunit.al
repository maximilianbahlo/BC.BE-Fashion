// [FEATURE]
codeunit 92107 "RED - Retoure Debitor"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure RED_0010_Verkaufsreklamation_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // allgemeine Debitorinformationen eingeben

        // 

        // Pflichtfeld: &;#39;Debitorenname&;#39;

        // Debitorenstammdaten laden

    end;

    // [Test]
    procedure RED_0020_Reklamationszeilen_einfügen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Zu stornierende gebuchte Belegzeilen abrufen…&;#39; holt gebuchte Belege 

        // 

        // Oder mittels &;#39;Matrixerfassung&;#39; Farb-Größen-Kombination auswählen 

        // 

        // OderReklamationszeilen mauell erfassen

        // Artikelstammdaten laden

    end;

    // [Test]
    procedure RED_0030_Reklamation_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Reklamationsgrundcode&;#39; für jede Zeile auswählen

        // 

        // Menge&;#39; der fehlgelieferten Artikel ändern

        // 

        // Menge akt. Rücksendung&;#39; entsprechend eintragen

        // wird in Lieferschein übernommen

    end;

    // [Test]
    procedure RED_0040_Verkaufsreklamation_buchen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Freigeben&;#39;, anschließend &;#39;Buchen…&;#39;

        // Buchungsvorgang erstellt reklamationsbezogene Belege (Nachbestellung, EK-Reklamation beim Lieferanten, Ersatzauftrag, Gutschrift)

    end;


}
