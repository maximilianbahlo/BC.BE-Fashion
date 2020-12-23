// [FEATURE]
codeunit 92106 "PAV - Provisionsabr. Vertreter"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure PAV_0010_Provisionsbeleg_anlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Provisionsabrechnung wird mittels Funktion errichtet. Die Belegnummer wird aus einer hinterlegten Nummernserie vom System gezogen. Entsprechend dem abzurechnenden Vertreter wird dieser im Kopf ausgewählt. Dadurch werden alle dazugehörigen Stammdaten gezogen.& ;

        // 

    end;

    // [Test]
    procedure PAV_0020_Provision_berechnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die zu berechnenden Zeilen aus den Verkaufsrechnungen werden über die Funktion &;#39;Provision ermitteln&;#39; erzeugt. Hier sind alle Provisionsposten enthalten, wo die Verkaufsrechnung bereits bezahlt wurde. Das System berechnet anhand der hinterlegten Provisionssätze und der Rechnungen/Gutschriften des jeweiligen Vertreters die Provision.& ;

        // 

    end;

    // [Test]
    procedure PAV_0030_Beleg_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg kann bearbeitet werden und wird über die Funktion &;#39;Abschließen&;#39; beendet.& ;

        // 

    end;

    // [Test]
    procedure PAV_0040_Abrechnungsbeleg_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Um die Provisionsrechnung zu erstellen, wird die Funktion &;#39;Errichte Abrechnungsbeleg&;#39; verwendet und es wird eine Provisionsabrechnung in Form einer Verkaufsgutschrift oder eine Einkaufrechnung erzeugt. (Dies ist abhängig davon, ob der Vertreter als Debitor oder als Kreditor angelegt wurde. Zumeist wird der Vertreter als Debitor angelegt und daher eine Verkaufsgutschrift erzeugt.)& ;

        // 

    end;


}
