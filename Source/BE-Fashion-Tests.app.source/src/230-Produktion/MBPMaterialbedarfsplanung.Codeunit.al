// [FEATURE]
codeunit 92096 "MBP - Materialbedarfsplanung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure MBP_0010_Beleg_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg &;quot;Mat.-Bedarf aus Fertigung&;quot; wird erzeugt. In der Kopfdatenstruktur können verschiedene Filter eingestellt werden (Artikelkategorie, Kreditor, Produktgruppe). Es erfolgt die Auswahl gegebener Parameter (z.B. &;quot;Nur Artikel aus FA anzeigen&;quot;).& ;

        // 

    end;

    // [Test]
    procedure MBP_0020_Beleg_berechnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg &;quot;Mat.-Bedarf aus Fertigung&;quot; wird berechnet. Die Berechnung erfolgt im Fall der Wochendarstellung immer als theoretischer Bestand für mehrere Wochen in die Zukunft. In der absoluten Darstellung wird ein Bedarfssaldo pro Material errechnet und daraus eine entsprechende Bestellmenge durch das System vorgeschlagen. In die Rechnung können auch Mengen aus einer Materialbeistellung durch den Auftraggeber mit einfließen.& ;

        // 

    end;

    // [Test]
    procedure MBP_0030_Beleg_überarbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die vorgeschlagenen Bestellmengen können in der absoluten Darstellung (nicht in der Wochenansicht) manuell angepasst werden. In der Wochenansicht kann erst in dem erzeugten Bestellbeleg die Menge angepasst werden.& ;

        // 

    end;

    // [Test]
    procedure MBP_0040_Beleg_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Durch das Erstellen einer Bestellung wird der Beleg freigegeben.& ;

        // 

    end;


}
