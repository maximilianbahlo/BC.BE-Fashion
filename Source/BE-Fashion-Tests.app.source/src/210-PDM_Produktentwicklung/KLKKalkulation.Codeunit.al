// [FEATURE]
codeunit 92087 "KLK - Kalkulation"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure KLK___Kalkulation()
    begin
        // [FEATURE]
        // [SCENARIO]
         // &lt;DIV&gt;&lt;P&gt;KLK - Kalkulation Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;KLK - Kalkulation Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure KLK_0010_Kalkulation_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Um eine Kalkulation zu erstellen, müssen zuerst die Parameter eingestellt werden. Es wird die zu kalkulierende Saison und der Artikel eingegeben. Weiterhin wird die entsprechende Kalkulationsvorlage ausgewählt.

         // 

    end;

    // [Test]
    procedure KLK_0020_Kalkulationsstückliste_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Je nach Kalkulationstyp werden die zu vergleichenden Kriterien erfasst.

         // 

    end;

    // [Test]
    procedure KLK_0030_Informationen_einholen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die Informationen zu den Kriterien, die verglichen werden sollen, werden eingeholt.

         // 

    end;

    // [Test]
    procedure KLK_0040_Zuschläge_eintragen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die eingeholten Informationen werden je Alternative eingetragen. Das System errechnet daraus einen Vergleichswert.

         // 

    end;

    // [Test]
    procedure KLK_0050_Kalkulation_speichern()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Die Ergebnisse der Kalkulation werden gespeichert. Eine Kalkulation kann in Vorbereitung sein, aktiv oder abgeschlossen.

         // 

    end;


}
