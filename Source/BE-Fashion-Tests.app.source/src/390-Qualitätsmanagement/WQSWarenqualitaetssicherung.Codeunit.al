// [FEATURE]
codeunit 92138 "WQS - Warenqualitaetssicherung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure WQS_0010_QS_Kopf_anlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg bezieht sich eindeutig auf eine Bestellung, eine Wareneingangszeile und damit einen Artikel.&amp;nbsp;

        // 

    end;

    // [Test]
    procedure WQS_0020_QS_Zeilen_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // In den Belegzeilen können in Abhängigkeit zum Wareneingang Lots oder Einzelvarianten enthalten sein.&amp;nbsp; Eine Prüfung ist für beide Varianten möglich. Die Lotzeilen können über die Funktion &amp;#39;Lot auflösen&amp;#39; in Einzelvarianten-Zeilen überführt werden.&amp;nbsp;

        // 

    end;

    // [Test]
    procedure WQS_0030_QS_Beleg_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es werden verschiedene Prüfkriterien frei definiert und zu Prüfszenarien zusammengestellt. Dies ist pro Zeile möglich.&amp;nbsp;

        // 

    end;

    // [Test]
    procedure WQS_0040_QS_Prüfung_durchführen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Je nach gewähltem Prüf-Szenario stehen nun pro QS-Belegzeile unterschiedlichste Prüfungen an. Pro Zeile wird festgehalten, wer die Prüfung wann durchgeführt hat. Das Ergebnis kann als &amp;#39;in Ordnung&amp;#39;, &amp;#39;nicht in Ordnung&amp;#39; oder &amp;#39;mit Fehlern&amp;#39; festgehalten werden. Zur detaillierten Beschreibung steht ein Kommentarfeld zur Verfügung.&amp;nbsp; Zusätzlich kann eine notwendige Nachbereitung kenntlich gemacht werden. Alle Tätigkeiten werden dokumentiert und können um einen Überprüfungs- und Genehmigungsprozess erweitert werden.&amp;nbsp;

        // 

    end;

    // [Test]
    procedure WQS_0050_QS_Prüfung_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mit der Freigabe der QS-Prüfung wird der geprüfte Artikel umgelagert und damit für Folgeprozesse frei verfügbar. Dies entspricht einer Entsperrung der Ware.&amp;nbsp;

        // 

    end;


}
