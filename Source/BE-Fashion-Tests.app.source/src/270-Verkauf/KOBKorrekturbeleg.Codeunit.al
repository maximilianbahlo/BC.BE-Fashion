// [FEATURE]
codeunit 92105 "KOB - Korrekturbeleg"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure KOB_ART_0010_Korrekturbelegkopf_anlegen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kopfdaten ausfüllen

        // 

        // Art = &;#39;Austauschen&;#39;

        // 

    end;

    // [Test]
    procedure KOB_ART_0020_Varianten_holen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // korrigierende Artikel (als Varianten) in Artikelzeilen angeben

        // 

        //  &;#39;Funktionen/Alle Varianten holen&;#39; um alle Artikelvarianten in Artikelzeilen zu übernehmen

        // Betroffene Kunden&;#39; zeigt alle Aufträge die von dem Korrekturbeleg nach dessen Buchung beeinflusst werden&lt;BR/&gt; &;#39;Betroffene Kunden/Aufträge&;#39;  holt alle Kunden/Aufträge die mit den Filtern im Korrekturbelegkopf übereinstimmen

    end;

    // [Test]
    procedure KOB_ART_0030_Korrekturbeleg_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // ermittelte Datensätze überprüfen und ggf. modifizieren (Filter in Kopfdaten nutzen; überflüssige Artikelzeilen löschen)

        // 

        // Ersatz Artikelnr.&;#39;, &;#39;Ersatz Farbcode&;#39;,.. in Zeilen auswählen (Angaben zu Ersatzartikel)

        // 

    end;

    // [Test]
    procedure KOB_ART_0040_Korrekturbeleg_buchen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Freigeben&;#39; und &;#39;Buchen&;#39; um Korrekturbeleg im System zu buchen

        // Korrekturbeleg gespeichert&lt;BR/&gt;Auswirkungen in Verkaufsauftrag sichtbar

    end;


}
