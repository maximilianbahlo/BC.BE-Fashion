// [FEATURE]
codeunit 92098 "PAW - Produktionsabwicklung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure PAW_0010_Fremdarbeitenbestellung_anlegen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Im Fall einer Fremdfertigung einzelner Fertigungsstufen wird das Orderformular für die Fremdfertigung erstellt.& ;

        // 

    end;

    // [Test]
    procedure PAW_0020_Produktionsdokumente_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Alle erforderlichen Dokumente werden gedruckt und bereitgestellt.& ;

        // 

    end;

    // [Test]
    procedure PAW_0030_Material_bereitstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Materialausgabe erfolgt. Die Zutaten werden zu den entsprechenden Produktionsstätten gebracht. Beigestellte Zutaten vom Auftraggeber werden an die entsprechenden Produktionsstandorte verlagert.& ;

        // 

    end;

    // [Test]
    procedure PAW_0040_Produktionsbereich_starten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Produktionssektion startet und die Startzeiten werden festgehalten.& ;

        // 

    end;

    // [Test]
    procedure PAW_0050_Produktion_durchführen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Hier erfolgt die eigentliche Produktion im Unternehmen.& ;

        // 

    end;

    // [Test]
    procedure PAW_0060_Arbeitsschritte_rückmelden()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Rückmeldung beendeter Arbeitsschritte einer Fertigungsstufe dient als Grundlage für die Lohnabrechnung.& ;

        // 

    end;

    // [Test]
    procedure PAW_0070_Fertigungsstufe_rückmelden()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Als Rückmeldung der Fertigungsstufe dient das Buchen des Buchungsbeleges zum Fertigungsauftrag.& ;& ;

        // 

    end;

    // [Test]
    procedure PAW_0080_Produktionsauftrag_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Produktionsauftrag wird abgeschlossen.& ;

        // 

    end;


}
