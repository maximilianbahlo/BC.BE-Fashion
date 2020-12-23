// [FEATURE]
codeunit 92097 "MUL - Materialumlagerung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure MUL_0010_Kopfdaten_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg &;quot;Material Umlagerung&;quot; wird erzeugt. Zunächst sind die Kopfdaten zu füllen. Hier erfolgt unter anderem die Festlegung der Umlagerungsart.& ;

        // 

    end;

    // [Test]
    procedure MUL_0020_Zeilendaten_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // In den Zeilendaten können die umzulagernden Zutaten gepflegt werden sowie die zugehörigen Start- und Zielorte. Alternativ können die Zeilen durch Betätigen der Funktion &;quot;Freigegebene FA holen...&;quot; automatisch mit allen Umlagerungsbedarfen aus dem/den gewählten Einzel-Fertigungsauftrag/-aufträgen gefüllt werden.& ;

        // 

    end;

    // [Test]
    procedure MUL_0030_Zeilen_überarbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Wenn die Zeilenstruktur automatisch gefüllt wurde, können die Daten manuell angepasst werden.& ;

        // 

    end;

    // [Test]
    procedure MUL_0040_Materialumlagerung_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg Material Umlagerung wird gebucht. Dadurch erfolgt die Umbuchung vom Materiallager auf das Produktionslager.& ;

        // 

    end;


}
