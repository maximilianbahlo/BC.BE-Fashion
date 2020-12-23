// [FEATURE]
codeunit 92032 "EID - EDI-Import Debitor"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure EID___EDI_Import_Debitor_Drehbuch()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;EID - EDI-Import Debitor Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure EID_0010_Nachrichtenversand_durch_Kunde()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Kunde schickt die elektronische Nachricht im EDI-Format, welche vom Converter ins Inhouse-Format umgewandelt und im EDI-Datei Browser abgelegt wird.& ;&lt;BR/&gt;Eingehende Daten: ORDERS; INVRPT; SLSRPT& ;

        // 

    end;

    // [Test]
    procedure EID_0020_EDI_Datei_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Datei (worin die EDI-Nachrichten enthalten sind) wird zuerst allgemein geprüft, ob GLN vom Empfänger und Absender vorhanden ist sowie der Nachrichtentyp wird analysiert.& ;&lt;BR/&gt;Eingehende Daten: ORDERS, INVRPT, SLSRPT& ;

        // 

    end;

    // [Test]
    procedure EID_0030_Fehler_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Bei unbekannter Nachrichtenart und/oder fehlender GLN muss ein neuer Datensatz beim Kunden angefordert werden oder ggf. die fehlenden Informationen in den Stammdaten angepasst werden.& ;&lt;BR/&gt;Notwendige Funktionen: Prüfergebnis in Journal schreiben& ;

        // 

    end;

    // [Test]
    procedure EID_0040_EDI_Beleg_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die EDI-Datei wird in Container-Tabellen importiert und dann archiviert (Journaleintrag). Aus den Nachrichten werden EDI-Belege in Kopf-Zeilen-Struktur erstellt.& ;

        // Ausgehende Daten: ORDERS, INVRPT, SLSRPT& ;

    end;


}
