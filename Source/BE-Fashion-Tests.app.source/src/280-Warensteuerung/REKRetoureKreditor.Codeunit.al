// [FEATURE]
codeunit 92117 "REK - Retoure Kreditor"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure REK_0010_Reklamationskopf_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Einkaufsreklamation wird erstellt und die Kopfdaten wie Kreditorennummer werden in den Beleg eingegeben. Weitere Daten ergeben sich aus dem am Kreditor hinterlegten Stammdaten. Zum Abgleich mit dem Lieferanten kann eine Kred.-Gutschriftsnr. bzw. Bearbeitungsnummer hinterlegt werden.& ;

        // 

    end;

    // [Test]
    procedure REK_0020_Reklamationszeilen_einfügen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Reklamationszeilen werden über die Funktion &;#39;zu stornierende gebuchte Belegzeilen abrufen&;#39; in die Reklamation geholt. Es werden dabei die Mengen und Preise aus dem Quellbeleg übernommen.& ;

        // 

        // Alternativ ist auch die manuelle Erfassung der zu reklamierenden Positionen unter Angabe der Artikelnr. und Variante möglich.& ;& ;

        // 

    end;

    // [Test]
    procedure REK_0030_Reklamation_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Reklamationsgrund kann für den gesamten Beleg oder pro Zeile erfasst werden

        // 

    end;

    // [Test]
    procedure REK_0040_Reklamation_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die erstellte Reklamation wird freigegeben, gebucht und der Lieferant wird durch eine Belastungsanzeige informiert.& ;& ;

        // 

        // Je nach Einrichtung der Logistik kann die Kommissionierung und der Versand der Ware über einen Warenausgang aus dem Lager getrennt von der Fakturierung erfolgen. Eine Gutschrift / Belastungsanzeige kann dann zu einem späteren Zeitpunkt nach Klärung mit dem Lieferanten erfolgen. Die Rücklieferzeilen würden dann in einem RAK-Prozess geholt und fakturiert werden.& ;

        // 

    end;


}
