// [FEATURE]
codeunit 92129 "SDV - Stammdatenverwaltung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure SDV_0010_Anforderung_entgegennehmen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Anforderung für die Neuanlage, Ergänzung oder Änderung eines Stammdatensatzes wird gestellt.& ;

        // 

    end;

    // [Test]
    procedure SDV_0020_Anforderung_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird geprüft, ob der Stammdatensatz bereits vorhanden ist oder ob ein bestehender Stammdatensatz erweitert/ ergänzt werden soll. Filterung nach vorgegebener Anforderung (bspw. Artikelnummer, Kreditor,...).& ;

        // 

    end;

    // [Test]
    procedure SDV_0030_Stammdaten_erfassen_modifizieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Neuer Stammdatensatz wird im System erfasst oder bestehender Stammdatensatz wird ergänzt/ verändert. Pflichtfelder müssen gefüllt sein.& ;

        // 

    end;

    // [Test]
    procedure SDV_0040_Stammdaten_prüfen_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die angelegten Stammdaten werden geprüft und freigegeben.& ;

        // 

    end;

    // [Test]
    procedure SDV_0050_über_Änderungen_informieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die betroffenen Stellen werden über den neuen Stammdatensatz oder die Änderungen/ Ergänzungen informiert.& ;

        // 

    end;


}
