// [FEATURE]
codeunit 92035 "EVK - EDI-Verarbeitung Kred"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure EVK_0010_EDI_Beleg_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird das Format des EDI-Belegs geprüft sowie die Pflichtfelder der Kopf- und Positionsinhalte in den Import-Belegen.&lt;BR/&gt;Durchführende OrgE/Rolle (1): IT - Mitarbeiter&lt;BR/&gt;Durchführende OrgE/Rolle (2): Verkauf - Mitarbeiter&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Eingehende Daten: DESADV, INVOIC, ORDRSP, PRICAT&lt;BR/&gt;Notwendige Funktionen: Prüfe Nachrichtenart

        // 

    end;

    // [Test]
    procedure EVK_0020_Nachrichtenstatus_festlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die festgestellten technischen Fehler werden in Arbeitsstapeln angezeigt. Fehlerfreie Dateien werden weiterverarbeitet. Falls ein inhaltlicher Fehler auftritt, wird dieser ins Fehlerprotokoll mit einer Fehlerbeschreibung geschrieben.&lt;BR/&gt;Durchführende OrgE/Rolle (1): IT - Mitarbeiter&lt;BR/&gt;Durchführende OrgE/Rolle (2): Verkauf - Mitarbeiter&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Ausgehende Daten: Fehlerprotokoll

        // 

    end;

    // [Test]
    procedure EVK_0030_Daten_überarbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Entweder werden die Daten überarbeitet bzw. Einrichtungen müssen vorgenommen werden. Oder die Datei wird neu beim Kunden angefordert.&lt;BR/&gt;Durchführende OrgE/Rolle (1): IT - Mitarbeiter&lt;BR/&gt;Durchführende OrgE/Rolle (2): Verkauf - Mitarbeiter&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Notwendige Funktionen: Beleg manuell archivieren, Setze Ignoriere Zeile, Entferne Ignoriere Zeile

        // 

    end;

    // [Test]
    procedure EVK_0040_Daten_prüfen_und_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Daten werden erneut geprüft und wenn sie fehlerfrei sind freigegeben. Es werden die EDI-Belege in NAV-Belege umgewandelt.&lt;BR/&gt;Durchführende OrgE/Rolle (1): IT - Mitarbeiter&lt;BR/&gt;Durchführende OrgE/Rolle (2): Verkauf - Mitarbeiter&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Ausgehende Daten: Lieferavis, Wareneingang, Einkaufsrechnung, Artikelstammdaten, Verkaufsauftrag&lt;BR/&gt;Notwendige Funktionen: Prüfe Nachrichtenart, Verarbeite Nachrichtenart

        // 

    end;


}
