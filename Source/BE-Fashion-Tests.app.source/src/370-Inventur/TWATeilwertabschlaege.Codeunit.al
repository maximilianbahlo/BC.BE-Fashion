// [FEATURE]
codeunit 92134 "TWA - Teilwertabschlaege"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure TWA_0010_Inventur_Abschreibung_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Auf Basis von Saison- oder Altersgruppe können in BE-Fashion Abschriften in Prozent definiert werden. Diese Definition wird in den Inventur-Abschreibungsbeleg übernommen und auf alle Ebenen der Warenhierarchie vererbt. Im Belegkopf werden das Bezugsdatum und die Berechnungsgrundlage, sowie der Abschreibungstyp ausgewählt. Die unterste Ebene bilden die Artikel. Auf dieser kann zusätzlich über den Prozentsatz „Modisches Risiko %“ eine manuelle artikelbezogene Korrektur (Marktbeobachung) vorgenommen werden.& ;

        // 

    end;

    // [Test]
    procedure TWA_0020_Bewertung_vorbereiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mittels der Funktion „Bewertung vorbereiten“ werden die entsprechenden Filter für die Abschreibung eingegeben wie z.B. Abteilungsfilter, Artikelkategoriefilter, Saisonfilter und Altersgruppenfilter. Die Bewertungsebenen der Warenhierarchie werden gefüllt. Der Status wechselt in Vorbereitet.& ;

        // 

    end;

    // [Test]
    procedure TWA_0030_Werte_berechnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über die Funktion „Werte berechnen“ wird das vom System vorgeschlagene Ergebnis der Abschreibung erzeugt. Der Wert vor und nach der Abschreibung sowie der Abschreibungsbetrag stehen zur Verfügung. Der Status wechselt in Bearbeitet. Innerhalb der Ebenen der Warenhierarchie können pro Bewertungsbeleg individuelle Abwertungsprozentsätze eingetragen werden. Diese Änderungen werden auf die darunter liegenden Ebenen übertragen. Ihre Auswirkungen sind für die Warenhierarchieebenen sowie den gesamten Beleg sofort ersichtlich. Eine Simulation der erwarteten Bestandsveränderung ist damit möglich.& ;

        // 

    end;

    // [Test]
    procedure TWA_0040_Bewertungsbasis_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg stellt über alle Ebenen hinweg die Abschriften dar. Die berechneten Abschriften werden überprüft und ggf. angepasst.& ;

        // 

    end;

    // [Test]
    procedure TWA_0050_Bewertung_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Bewertung wird nach Prüfung abgeschlossen. Die Buchung des Lagerwertes erfolgt separat in der Finanzbuchhaltung. Oder die Abschriften werden manuell als Lagerneubewertung gebucht.& ;

        // 

    end;


}
