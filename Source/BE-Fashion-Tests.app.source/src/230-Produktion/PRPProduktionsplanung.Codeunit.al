// [FEATURE]
codeunit 92100 "PRP - Produktionsplanung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure PRP_0010_Planungsbeleg_erzeugen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Planungsbeleg wird aufgerufen. Die Auswahl erfolgt aus der Übersicht der Beschaffungspläne. Für jede Artikel-Farb-Kombination gibt es einen Beschaffungsplan. Für die Berechnung der Bedarfe können in der Kopfstruktur verschiedene Parameter gepflegt werden. Möglich ist die Auswahl &;quot;Berechne Sicherheitsbestand&;quot;. Zusätzlich müssen Zeiträume für die Rückbetrachtung der Verkaufsmengen und die Durchschnittsverbrauchsbetrachtung angegeben werden.& ;& ;

        // 

    end;

    // [Test]
    procedure PRP_0020_Planungsbeleg_berechnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Planbeleg erzeugt pro Monat die Bedarfe an Fertigprodukten (Bedarfsmenge). Unter Berücksichtigung der Wiederbeschaffungszeit berechnet das System die Planmenge. Der Beschaffungsplan wird rollierend, automatisch neu berechnet.& ;

        // 

    end;

    // [Test]
    procedure PRP_0030_Zeilenstruktur_überarbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die berechneten Planwerte können manuell angepasst werden

        // 

    end;

    // [Test]
    procedure PRP_0040_Fertigungs_Beschaffungsstrategie_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Auf Grundlage des berechneten Planungsbeleges kann die entsprechende Fertigungsstrategie ausgewählt werden. Hier kann sich im Fall eines Engpasses für eine (teilweise) Fremdfertigung oder einen Vollzukauf entschieden werden. Außerdem muss entweder eine Montage oder eine klassische Fertigung mit Arbeitsschrittrückmeldung ausgewählt werden.& ;

        // 

    end;

    // [Test]
    procedure PRP_0050_Planungsbeleg_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Planungsbeleg wird zur Umsetzung freigegeben. Dies erfolgt durch die Erzeugung einer Bestellung, eines Montage- oder Fertigungsauftrages. Die Belege können entweder über ein Reichweitendispo oder aus der Sicht eines Größenratios erstellt werden. Im Größenratio werden die Mengen anhand einer wählbaren prozentualen Gewichtung pro Größe ausgegeben, das Reichweitendispo überwacht die Einhaltung bestimmter Sollbestände. Im Anschluss an die Planung werden die abgeschlossenen Perioden im Planbeleg fixiert. Dies ist notwendig, um Monate abzuschließen.& ;& ;

        // 

    end;


}
