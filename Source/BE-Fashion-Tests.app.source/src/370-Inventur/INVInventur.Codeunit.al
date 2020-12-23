// [FEATURE]
codeunit 92132 "INV - Inventur"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure INV_0010_Inventurtermin_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über die Terminverwaltung kann die Inventur geplant und gesteuert werden (zeitlich und personell). Im Step 1 wird der Inventurtermin pro Lagerort definiert. Weiterhin kann über Artikel- und Markenfilter Einfluss auf die zu zählenden Artikel genommen werden.& ;

        // 

    end;

    // [Test]
    procedure INV_0020_Inventur_anlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es kann ein Inventurauftrag erstellt werden oder die Inventur wird über das Inventurbuchblatt vorbereitet. Weiterhin können über EDI Inventur-Daten eingelesen werden anhand der Nachrichtenart INVTRP.& ;

        // 

    end;

    // [Test]
    procedure INV_0030_Sollmengen_ermitteln()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Zum Stichtag werden weiterhin die erwarteten Sollmengen ermittelt und angezeigt. Bei einer großen Anzahl von Artikeln können diese auf mehrere Inventuraufträge / Inventurtermine aufgeteilt werden. (siehe Terminverwaltung, Artikel- und Markenfilter)& ;

        // 

    end;

    // [Test]
    procedure INV_0040_Inventur_prüfen_und_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Differenzen aus den gezählten und den erwarteten Mengen werden als Inventurdifferenzen dargestellt und können zusätzlich im Differenzbeleg gedruckt werden. Dabei werden Inventurdifferenzen nicht nur als Mengen, sondern auch als Werte (EK-Wert und VK-Wert) in Abhängigkeit von der Verkaufs- und Wareneingangsmenge dargestellt. Die Differenzen gilt es zu analysieren und weitestgehend zu beseitigen. Folgende Arten von Differenzen können auftreten: Umlagerungsbelege prüfen (Umlagerungseingang/-ausgang nicht gebucht worden); Wareneingang nicht gebucht; DESADV nicht verarbeitet; Diebstahl

        // 

    end;

    // [Test]
    procedure INV_0050_Inventurergebnis_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Ein beendeter Inventurauftrag oder die Erfassung im Inventurbuchblatt kann schließlich gebucht werden. Durch das Buchen werden die von der Anwendung verwalteten Mengen an die erfassten tatsächlichen Mengen angepasst. Dabei entstehen Inventur- und Artikelposten sowie optional Lagerplatzposten. Die Lagerregulierung sollte sich anschließen.& ;

        // 

    end;


}
