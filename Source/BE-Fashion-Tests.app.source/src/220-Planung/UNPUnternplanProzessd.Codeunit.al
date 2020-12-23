// [FEATURE]
codeunit 92094 "UNP - Untern.-plan. Prozessd."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure UNP___Unternehmensplanung_Prozessdokumentation()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;UNP - Unternehmensplanung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure UNP_0010_Planungsbeleg_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Für die Unternehmensplanung wird ein Planungsbeleg erstellt. Neben einen Vergleichszeitraum, können auch Planungsebenen und Kontrollbelege zur besseren Planung definiert werden.

        // 

    end;

    // [Test]
    procedure UNP_0020_Zeilen_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Zeilen werden generiert anhand von den Layouts. Folgende Werte können geplant werden: VK Umsatz, VK Rabatt, VK Bestand, VK Abschrift, EK Umsatz, EK Rabatt, EK Bestand, LUG, (jeweils wertmäßig und prozentual). Die Werte können auf den verschiedenen Ebenen betrachtet werden.

        // 

    end;

    // [Test]
    procedure UNP_0030_Vergleichszahlen_einspielen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Vergleichszahlen der ausgewählten Werte werden in die Zeilen eingespielt, anhand derer sich die Planung orientiert.

        // 

    end;

    // [Test]
    procedure UNP_0040_Planzahlen_verteilen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es erfolgt die Detailplanung der einzelnen Ebenen.

        // 

    end;

    // [Test]
    procedure UNP_0050_Planzahlen_prüfenfreigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Planmengen werden überarbeitet und hinsichtlich Plausibilität und weiteren Einflussfaktoren geprüft. Die Planzahlen werden dann freigegeben. Bei der Freigabe des Planungsbelegs werden die Planzahlen exportiert.

        // 

    end;


}
