// [FEATURE]
codeunit 92041 "KBS - Komponentenbeistellung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure KBS_0010_Bestellung_Modell_anpassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird über einen oder mehrere Modelle eine Bestellung angelegt. Mit dem Erstellen der Modellzeilen, werden anhand der am Modell hinterlegten& ;Stücklisten& ;Komponentenzeilen pro Bestellzeile geschrieben.& ;Es werden dabei nur& ;die Komponenten der Stücklisten berücksichtigt, welche dem Lieferanten zu stellen sind.& ;Mengen in den Modellzeilen können jederzeit geändert& ;werden. Die Komponentenzeilen können anschließend& ;hinzugefügt, gelöscht& ;oder geändert werden. Es ist möglich eine Komponente auf alle SKUs des Modells zu kopieren.& ;In den Komponentenzeilen& ;ist& ;je Komponente& ;die Mengen der jeweiligen Stückliste angegeben.& ;

        // 

    end;

    // [Test]
    procedure KBS_0020_Komponenten_bedarf_ermitteln()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird für die in einer Bestellung erfassten Modelle ein Bedarf je Komponente berechnet. Dies geschieht über den Beleg „Order Vorschlag“& ;mit der „Art der Berechnung“ Komponenten. Der Ordervorschlag berechnet die zu bestellenden Mengen, je Komponente, welche anschließend dem Produzenten beigestellt werden müssen, damit dieser die entsprechenden Modelle fertigen kann.& ;Es wird zwischen Basiseinheit und Beschaffungseinheit& ;am Artikel& ;unterschieden. Diese Einheiten& ;werden im Ordervorschlag vom System umgerechnet.& ;

        // 

    end;

    // [Test]
    procedure KBS_0030_Komponenten_beistellung_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über die Komponentenbeistellung können dem Lieferanten ausgewählt Komponenten beigestellt werden.& ;Für& ;die Lieferanten wird jeweils ein eigener Lagerort angelegt,& ;auf welchen die Komponenten umgelagert werden.& ;Aus dem Bedarf und dem verfügbaren Bestand des Produzenten ergeben sich die umzulagernden und die beizustellenden Mengen. Das Umlagern erhöht den Bestand des Produzenten. Das Beistellen reserviert dabei die entsprechende Menge für einen bestimmten Produktionsauftrag. Umzulagernde Mengen können manuell erhöht werden.

        // 

    end;

    // [Test]
    procedure KBS_0040_Komponenten_beistellung_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Komponentenbeistellung wird registriert. Sind Umlagerungen durchzuführen, so wird automatisch eine entsprechende Umlagerung& ;angelegt.& ;Für diese kann ein Warenausgang erstellt werden, welcher anschließend für die Kommissionierung verwendet werden kann.& ;Die Komponentenzeilen auf der Bestellung werden mit der beigestellten Menge aktualisiert.& ;Es wird dabei zwischen Basiseinheit und dem Beistellungseinheit unterschieden, sodass dem Lieferanten abweichende Mengeneinheiten beigestellt werden können (Bsp.: 10er Packs bei Knöpfen)& ;

        // 

    end;

    // [Test]
    procedure KBS_0050_Wareneingang_Modell_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird zu dem bestellten Modell ein Wareneingang erstellt. Dieser entspricht dem Standards WEG - Wareneingangs Prozess. Im Hintergrund findet die Abbuchung der Komponenten& ;vom Lieferantenlagerort& ;statt (auf Basis der Wareneingangsmenge) mit der& ;aus der KBS-Einrichtung zugeordneten& ;Geschäftsbuchungsgruppe.& ;Die Mengenfelder in den Bestellkomponentenzeilen werden entsprechend aktualisiert.& ;

        // 

    end;


}
