// [FEATURE]
codeunit 92133 "INZ - Inventurzaehlung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure INZ_0010_Ursprungsbeleg_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der erstellte Ursprungsbeleg wird ausgewählt und ein neuer Inventurerfassungsbeleg erstellt. Der Ursprungsbeleg entstand aus einer Inventurterminplanung oder EDI-Import.& ;

        // 

    end;

    // [Test]
    procedure INZ_0020_Artikel_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die gezählten Artikel werden in den Erfassungsbeleg hinein erfasst. Die Erfassung kann dabei über externe MDEs (Offline – nicht Standard), durch mobile Datenerfassung, per Handscanner im Beleg oder durch manuelle Eingabe erfolgen.& ;

        // 

    end;

    // [Test]
    procedure INZ_0030_Inventurmenge_ermitteln()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Zählmenge wird eingegeben. Bei Scan erfolgt dies automatisch. Die Inventurmengen werden für eine SKU saldiert, d.h. es sind mehrere Zeilen mit der gleichen SKU möglich. Das Zählergebnis ergibt sich aus der Addition der Positionen. Ebenfalls sind negative Mengen möglich, da ggf. Korrekturscannungen durchgeführt wurden. In Summe muss das Zählergebnis &;gt;= 0 sein.& ;

        // 

    end;

    // [Test]
    procedure INZ_0040_Inventur_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Mengen werden ins NAV hochgeladen und dort geprüft und bestätigt. Zählungen für einen Inventurauftrag können durch eine oder mehrere Erfassungen realisiert werden. Nachdem eine Inventurerfassung vollständig durchgeführt worden ist und durch den Erfasser abgeschlossen wurde, führt diese den Status &;#39;Beendet&;#39;.& ;

        // 

    end;


}
