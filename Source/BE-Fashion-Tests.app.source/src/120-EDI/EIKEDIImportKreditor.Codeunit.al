// [FEATURE]
codeunit 92033 "EIK - EDI-Import Kreditor"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure EIK_0010_Nachrichtenversand_durch_Lieferant()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Lieferant schickt die elektronische Nachricht im EDI-Format, welche vom Converter ins Inhouse-Format umgewandelt und im EDI-Datei Browser abgelegt wird.

         // 

    end;

    // [Test]
    procedure EIK_0020_EDI_Datei_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die Datei (worin die EDI-Nachrichten enthalten sind) wird zuerst allgemein geprüft, ob GLN vom Empfänger und Absender vorhanden sowie der Nachrichtentyp wird analysiert.&lt;BR/&gt;Durchführende OrgE/Rolle (1): IT - Mitarbeiter&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Eingehende Daten: DESADV, INVOIC, ORDRSP, PRICAT&lt;BR/&gt;Notwendige Funktionen: Prüfergebnis in Journal schreiben

         // 

    end;

    // [Test]
    procedure EIK_0030_Fehler_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Bei unbekannter Nachrichtenart und fehlender GLN muss ein neuer Datensatz beim Lieferant angefordert werden oder ggf. die fehlenden Informationen in den Stammdaten angelegt werden.&lt;BR/&gt;Durchführende OrgE/Rolle (1): IT - Mitarbeiter&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Notwendige Funktionen: Prüfergebnis in Journal schreiben

         // 

    end;

    // [Test]
    procedure EIK_0040_EDI_Beleg_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die EDI-Datei wird in Container-Tabellen importiert und dann archiviert (Journaleintrag). Aus den Nachrichten werden EDI-Belege in Kopf-Zeilen-Struktur erstellt.&lt;BR/&gt;Verantwortliche OrgE/Rolle: IT - Leiter&lt;BR/&gt;Ausgehende Daten: DESADV, INVOIC, ORDRSP, PRICAT

         // 

    end;


}
