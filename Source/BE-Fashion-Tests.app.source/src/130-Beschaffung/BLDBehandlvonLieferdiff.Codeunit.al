// [FEATURE]
codeunit 92040 "BLD - Behandl. von Lieferdiff."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure BLD_0010_Lieferdifferenzen_holen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Per Funktion werden die Lieferdifferenzen im System ermittelt. Eine Filterung nach Kreditor (Lieferant und/oder Rechnungssteller), Datum, Artikel und Bestellnr. ist möglich.& ;Durchführende OrgE/Rolle (1): Einkauf - Leiter &lt;BR/&gt;&lt;BR/&gt;Verantwortliche OrgE/Rolle: Einkauf - Leiter &lt;BR/&gt;&lt;BR/&gt;Eingehende Daten: Unter-/Überlieferung aus Bestellabwicklung und Wareneingang &lt;BR/&gt;&lt;BR/&gt;Ausgehende Daten: Lieferdifferenzen pro Bestellung &lt;BR/&gt;&lt;BR/&gt;Notwendige Funktionen: Hole Lieferdifferenzen 

        // 

    end;

    // [Test]
    procedure BLD_0020_Lieferdifferenzen_analysieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Lieferdifferenzzeilen zeigen die jeweiligen Bestellzeilen mit zugehöriger Über-/Unterliefermenge inkl. Saldo an. Diese können nun unter Hilfenahme der Filter bzw. der Suche analysiert werden.& ;Durchführende OrgE/Rolle (1): Einkauf - Leiter &lt;BR/&gt;&lt;BR/&gt;Verantwortliche OrgE/Rolle: Einkauf - Leiter &lt;BR/&gt;&lt;BR/&gt;Eingehende Daten: Auftrags-Nr.; Kreditoren-Nr.; Artikel-Nr.; Datum &lt;BR/&gt;&lt;BR/&gt;Ausgehende Daten: geprüfte Lieferdifferenzzeilen 

        // 

    end;

    // [Test]
    procedure BLD_0030_Aktionen_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Pro Lieferdifferenzenzeile kann der User Aktionen festlegen, bspw. &;#39;Errichte Gutschrift&;#39; oder auch &;#39;Abschließen&;#39; (Ignorieren beim nächsten DIF). Wird die Gutschrift später gebucht, wird der Betrag beim nächsten& ;Zahllauf& ;vom Zahlbetrag abgezogen. Wird die Gutschrift nicht gebucht, gilt sie als Hilfsmittel für die nächsten Vertragsverhandlungen. Abgeschlossene Lieferdifferenzzeilen werden bei erneutem Aufruf von &;#39;Hole Lieferdifferenzen&;#39; ignoriert.& ;

        // 

    end;

    // [Test]
    procedure BLD_0040_Aktion_ausführen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Aktionen aus dem vorherigen Schritt werden per Funktion im& ;Menüband& ;ausgeführt. Es entstehen neue Belege, bspw. EK-Gutschriften.& ;Durchführende OrgE/Rolle (1): Einkauf - Leiter &lt;BR/&gt;&lt;BR/&gt;Verantwortliche OrgE/Rolle: Einkauf - Leiter &lt;BR/&gt;&lt;BR/&gt;Notwendige Funktionen: Erstelle EK-Gutschrift aus Lieferdifferenzzeile 

        // neue Belege werden errichtet (bspw. EK-Gutschrift)

    end;


}
