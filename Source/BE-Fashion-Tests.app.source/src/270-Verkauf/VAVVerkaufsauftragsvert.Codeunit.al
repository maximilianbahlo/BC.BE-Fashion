// [FEATURE]
codeunit 92109 "VAV - Verkaufsauftragsvert."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure VAV_0010_Belegkopf_anlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // An einem errichteten Block-Verkaufsauftrag kann ein Verteiler für Abrufaufträge hinterlegt werden. Die Kopfdaten und Artikelzeilen werden automatisch aus dem Blockauftrag übernommen. Durch die Funktion &;#39;Verteiler Liefertermine“ wird eine Artikelverteilung Übersicht aufgerufen, wo pro Artikel anhand des Farbcodes die Größen-Filialen Kombination als einzelne Zeilen aufgezeigt werden. Je Artikelfarbcode können mehrere Verteiler mit unterschiedlichen Warenausgangsdaten errichtet werden.& ;& ;

        // 

        // Größen und Farben werden aus dem Blockauftrag und den zugewiesenen Mengen im Auftragsverteiler an den Abrufauftrag vererbt. Die Mengen des Abrufauftrags verringern die Mengen des Blockauftrags.& ;

        // 

    end;

    // [Test]
    procedure VAV_0020_Verteiler_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Funktion „Verteiler Liefertermine“ ist pro Artikelfarbcode auszuführen und ein Warenausgangsdatum festzulegen. Je Größe/Filiale ist die Abrufmenge anzugeben, die den Filialen zugeordnet werden soll. Dies ist möglich solange die Restmenge größer gleich 0 ist.& ;

        // 

    end;

    // [Test]
    procedure VAV_0030_Verteilung_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Verteilung kann je Filiale und Größe geändert werden.& ;

        // 

    end;

    // [Test]
    procedure VAV_0040_Auftrag_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Wenn die Verteilung pro Artikelfarbe und Filiale abgeschlossen ist, können über die Funktion „Aufträge errichten“ Abrufaufträge erstellt werden. Dabei ist zu prüfen, dass jede Auftragsposition einen Preis, Vertreter und Warenausgangsdatum hat. Bei Hinterlegung von Vorauszahlungssätzen muss zuvor eine Vorauszahlungsrechnung errichtet werden. Nach Ausgleich des OPs kann der Verkaufsauftrag freigegeben werden. Mit Freigabe wird der Verkaufsauftrag für nachfolgende Prozesse sichtbar.& ;& ;

        // 

    end;


}
