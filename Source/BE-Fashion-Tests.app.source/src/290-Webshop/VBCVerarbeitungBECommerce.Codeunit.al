// [FEATURE]
codeunit 92125 "VBC - Verarbeitung BE-Commerce"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure VBC_0010_E_Commerce_Beleg_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der E-Commerce Beleg wird geprüft und Fehler werden tabellarisch vom System aufgelistet.& ;

        // 

    end;

    // [Test]
    procedure VBC_0020_Nachrichtenstatus_festlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Dem E-Commerce Beleg wird ein Status zugeordnet, je nach dem ob die Prüfung fehlerfrei war oder nicht.& ;

        // 

    end;

    // [Test]
    procedure VBC_0030_Daten_überarbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Sind Fehler bei dem Freigeben des E-Commerce Beleg aufgetreten, werden sie in diesem Schritt manuell im System nachkorrigiert.& ;

        // 

    end;

    // [Test]
    procedure VBC_0040_Daten_prüfen_und_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der E-Commerce Beleg wird vom System verarbeitet und es werden entsprechende Systembelege erstellt.& ;

        // 

    end;


}
