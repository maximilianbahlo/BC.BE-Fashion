// [FEATURE]
codeunit 92074 "RET - Retourenabwicklung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure RET___Retourenabwicklung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;RET - Retourenabwicklung Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure RET_STD_0010_Reklamation_anlegen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Pflichtfelder: Debitorennr.:&;#39;/&;#39;Debitorenname&;#39; ausfüllen&lt;BR/&gt;Über Funktion &;quot;Zu stornierende gebuchte Belegzeilen abrufen&;quot; gebuchte Rechnung markieren und in Verkaufsreklamation übernehmen

        // 

    end;

    // [Test]
    procedure RET_STD_0020_Reklamation_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Überprüfen ob Daten im NAV mit der Tatsächlichen Lieferung übereinstimmen

        // 

    end;

    // [Test]
    procedure RET_STD_0030_Artikel_erfassen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  fehlende Artikel hinzufügen&lt;BR/&gt;Matrixerfassung

        // Die Matrix öffnet sich in einem extra Fenster. Nach dem Klick auf &;quot;Übertrage Matrix&;quot; wird für jede Farb-Größen-Kombination eine neue Artikelzeile erstellt.

    end;

    // [Test]
    procedure RET_STD_0040_Reklamation_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Reklamationsgrundcode eingeben

        // 

        // Menge akt. Rücksendung ausfüllen

        // 

    end;

    // [Test]
    procedure RET_STD_0050_Reklamation_abschließen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Freigeben

        // Der Status ändert sich von &;quot;Offen&;quot; zu &;quot;Freigegeben&;quot;

        // Buchen

        // Nach der Buchung werden die Belege erstellt.

    end;


}
