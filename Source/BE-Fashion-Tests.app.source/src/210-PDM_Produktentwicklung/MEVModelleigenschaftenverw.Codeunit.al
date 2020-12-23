// [FEATURE]
codeunit 92088 "MEV - Modelleigenschaftenverw."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure MEV___Modelleigenschaftenverwaltung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;DIV&gt;&lt;P&gt;MEV - Modelleigenschaftenverwaltung Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;MEV - Modelleigenschaftenverwaltung Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure MEV_0010_Modelle_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Das Modell wird aus der Ansicht „Modelle“ ausgewählt. Die Erfassung der Eigenschaften ist aus der Übersicht und über die Modellkarte möglich.

        // 

    end;

    // [Test]
    procedure MEV_0020_Eigenschaften_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es werden die Eigenschaftsgruppe angegeben. Diese bilden die Gliederung der Modellbeschreibung und beziehen sich auf die Hauptbestandteile wie Stylebeschreibung, Labelling, Care Instructions oder Sample Instructions. Anschließend wird die Art (Material, Accessoire, Text, Zahl, technische Feature) definiert. Diese verweist auf die entsprechende Stammtabelle mit den Eigenschaftswerten. Die Eigenschaft (z.B. Care Label, Mustertext, Care Instruction, Oberstoff, Futter, …) wird vorgegeben. Eine weitere Unterteilung der Eigenschaften in Klassen (z.B. Unterteilung Acessoires in Label, Knöpfe und Zipper) wird vorgenommen. Über die s.g. Farb-Position erfolgt die Vorgabe eines Bezugspunktes. Die Farb-Positionen werden separat am Modell definiert und können sich je Modell unterschiedlich u.a. auf Ärmel, Kragen, Kapuze, Applikationen, Futter oder Oberstoff beziehen.

        // 

    end;

    // [Test]
    procedure MEV_0030_Eigenschaft_zuordnen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Auf Basis der zuvor getroffenen Klassifizierungen der Modelleigenschaft kann als Wert ein entsprechend gefilterter Datensatz aus dem Material-, Accessoire- oder Textstamm übernommen werden. Texte können z.B. für die Musterbeschreibung oder Instruktionen als s.g. Eigenschaft Texte vorgegeben werden. Je nach Ausprägung der Beschreibung in den Stammdaten werden weitere Modelleigenschaftenzeilen mit dem Beschreibungstext zum Material, Accessoire oder Text angehangen. Handelt es sich um eine lose Beschreibung ohne Bezug zu bereits erfassten Stammdaten so kann in der Beschreibung auch ein Freitext erfasst werden.

        // 

    end;

    // [Test]
    procedure MEV_0040_Eigenschaften_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die übernommenen Texte werden bearbeitet oder erweitert.

        // 

    end;


}
