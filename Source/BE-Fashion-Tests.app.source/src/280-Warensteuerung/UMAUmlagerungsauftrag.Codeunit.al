// [FEATURE]
codeunit 92119 "UMA - Umlagerungsauftrag"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure UMA_MAN_0010_Umlagerungsauftrag_errichten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // K+opfdaten ausfüllen 

        // 

        // falls nötig Transitlager angeben

        // 

    end;

    // [Test]
    procedure UMA_MAN_0020_Zeilen_erfassen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Artikel in Zeilen eintragen, Varianten mittels &;#39;Matrix erstellen&;#39; (anschließend &;#39;Matrix auflösen&;#39;) erstellen

        // 

    end;

    // [Test]
    procedure UMA_MAN_0030_Umlagerungsauftrag_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mengen überprüfen und ggf. ändern/löschen

        // 

    end;

    // [Test]
    procedure UMA_MAN_0040_Umlagerungsauftrag_freigeben_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Wird über &;#39;Freigeben&;#39; freigegeben

        // Umlagerungsbelege werden errichtet

    end;


}
