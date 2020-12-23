// [FEATURE]
codeunit 92118 "SBV - Sollbestandsverwaltung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure SBV_BAM_0010_Bestandsanzeige_Matrix_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Artikel nach Farben und Größen&;#39; auswählen

        // 

    end;

    // [Test]
    procedure SBV_BAM_0020_Artikel_filtern_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Verschiedene Filter anwenden

        // 

        // Haken &;#39;Sollmengen&;#39; setzen

        // 

    end;

    // [Test]
    procedure SBV_BAM_0030_Bestandsmatrix_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Bestandsmatrix errichten&;#39; erstellt Bestandsmatrix für gefilterte Artikel

        // Lagerort-Größen-Matrix, Artikelstammdaten laden

    end;

    // [Test]
    procedure SBV_BAM_0040_Sollmengen_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // erstellte Sollmengen manuell bearbeiten

        // 

    end;

    // [Test]
    procedure SBV_BAM_0050_Sollmengen_speichern_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Sollmengen speichern&;#39; 

        // 

    end;


}
