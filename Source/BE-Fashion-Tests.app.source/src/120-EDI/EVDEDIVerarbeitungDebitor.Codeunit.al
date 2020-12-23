// [FEATURE]
codeunit 92034 "EVD - EDI-Verarbeitung Debitor"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure EVD___EDI_Verarbeitung_Debitor()
    begin
        // [FEATURE]
        // [SCENARIO]
         // &lt;DIV&gt;&lt;P&gt;EVD - EDI-Verarbeitung Debitor Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure EVD_0010_EDI_Beleg_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Es wird das Format des EDI-Belegs geprüft sowie die Pflichtfelder der Kopf- und Positionsinhalte in den Import-Belegen.&lt;BR/&gt;Eingehende Daten: INVRPT,  ORDERS, SLSRPT&lt;BR/&gt;Notwendige Funktionen: Prüfe Nachrichtenart

         // 

    end;

    // [Test]
    procedure EVD_0020_Nachrichtenstatus_festlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die festgestellten technischen Fehler werden in Arbeitsstapeln angezeigt. Fehlerfreie Dateien werden weiterverarbeitet. Falls ein inhaltlicher Fehler auftritt, wird dieser ins Fehlerprotokoll mit einer Fehlerbeschreibung geschrieben.&lt;BR/&gt;Ausgehende Daten: Fehlerprotokoll

         // 

    end;

    // [Test]
    procedure EVD_0030_Daten_überarbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Entweder werden die Daten überarbeitet bzw. Einrichtungen müssen vorgenommen werden oder die Datei wird neu beim Kunden angefordert.&lt;BR/&gt;Offensichtliche Fehler werden im System korrigiert und eine erneute Prüfungen ausgeführt bis alle Fehler korrigiert sind. Zu ignorierende Zeilen werden entsprechend gekennzeichnet.&lt;BR/&gt;Notwendige Funktionen: Beleg manuell archivieren, Setze Ignoriere Zeile, Entferne Ignoriere Zeile

         // 

    end;

    // [Test]
    procedure EVD_0040_Daten_prüfen_und_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die Daten werden erneut geprüft und wenn sie fehlerfrei sind freigegeben. Es werden die EDI-Belege in NAV-Belege umgewandelt.&lt;BR/&gt;Notwendige Funktionen: Prüfe Nachrichtenart, Verarbeite Nachrichtenart; Bestandsabgleich; Schattenbestand

         // Ausgehende Daten: Bestände, Umsätze, Bestellungen

    end;


}
