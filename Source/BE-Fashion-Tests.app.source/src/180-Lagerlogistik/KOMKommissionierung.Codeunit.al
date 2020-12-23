// [FEATURE]
codeunit 92068 "KOM - Kommissionierung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure KOM___Kommissionierung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;KOM - Kommissionierung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure KOM_0010_Kommissionierung_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Kommissionierbeleg wird aus dem Warenausgangsbeleg heraus aufgerufen. Die Daten werden automatisch in den Kommissionierbeleg übertragen. Der Kommissionierbeleg wird dabei nach den Stellplätzen / Regalfächern sortiert und dem ausführenden Lagermitarbeiter zugeordnet.

        // 

    end;

    // [Test]
    procedure KOM_0020_Kommissionierung_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Kommissionierbelegkopf wird ausgewählt und einer Benutzer-ID zugewiesen.

        // 

    end;

    // [Test]
    procedure KOM_0030_physische_Warenbewegung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Lagermitarbeiter führt die physische Warenbewegung laut Kommissionierbeleg aus. Unter Verwendung eines mobilen Endgeräts können die abzusortierenden Mengen auf SKU-Ebene angezeigt werden.

        // 

    end;

    // [Test]
    procedure KOM_0040_Zeilendaten_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Bewegungsmengen werden im Kommissionierbeleg erfasst. Neue Zeilen können über die Funktion &;quot;Zeile aufteilen&;quot; eingefügt werden. Diese Funktion wird verwendet, wenn ein Artikel nicht vollständig laut Vorschlag entnommen oder eingelagert werden kann. Der Lagermitarbeiter kann eine Zeile mit der Aktionsart &;quot;Lagerentnahme&;quot; oder &;quot;Einlagerung&;quot; in mehrere Zeilen aufteilen.

        // 

    end;

    // [Test]
    procedure KOM_0050_Kommissionierung_registrieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mit Registrierung der Kommissionierung werden die kommissionierten Mengen in den Warenausgang übertragen.

        // 

    end;


}
