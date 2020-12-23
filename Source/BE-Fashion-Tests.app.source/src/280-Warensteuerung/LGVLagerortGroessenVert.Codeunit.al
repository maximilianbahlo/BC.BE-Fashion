// [FEATURE]
codeunit 92121 "LGV - Lagerort-Groessen-Vert."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure LGV_BAW_0010_Belegkopf_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // aus errichteter Bestellung &;#39;Filialverteiler&;#39; wählen

        // 

        // Je Artikel ein Verteiler möglich (Mittels &;#39;Bearbeiten&;#39;)

        // 

        // Verteiloption auswählen

        // 

    end;

    // [Test]
    procedure LGV_BAW_0020_Verteiler_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Errichte neuen Verteiler&;#39; ausführen 

        // Zeilen des Verteilers werden angelegt

    end;

    // [Test]
    procedure LGV_BAW_0030_Verteilung_modifizieren_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Verteiler entsprechend Verteiloption modifizieren

        // 

        // Verteile Reste&;#39; verteilt Restmengen

        // 

        // Direkt beliefern&;#39; Auswahl ob Filiale direkt beliefert werden soll

        // 

    end;

    // [Test]
    procedure LGV_BAW_0040_Verteiler_speichern_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Verteiler durch &;#39;Speichern&;#39; des Beleges abschließen

        // 

    end;

    // [Test]
    procedure LGV_BAW_0050_Auftrag_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Wenn &;#39;Direkt beliefern&;#39; gesetzt: Direktauftrag beim Lieferanten erzeugen

        // 

        // Verteilerliste drucken&;#39; stellt Verteilerliste zur Verfügung

        // 

    end;


}
