// [FEATURE]
codeunit 92085 "VKC - Verkaufschancenbearb."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure VKC___Verkaufschancenbearbeitung()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;VKC - Verkaufschancenbearbeitung&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;/P&gt;&lt;/DIV&gt;

        // 

    end;

    // [Test]
    procedure VKC_0010_VK_Chancenkopf_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Neue Verkaufschancenkarte anlegen

        // 

        // Kopfdaten ausfüllen

        // Kontaktstammdaten laden

        // Verkaufsprozesscode auswählen

        // 

    end;

    // [Test]
    procedure VKC_0020_VK_Prozess_Stufen_aktivieren_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Verkaufsprozess-Stufen aktivieren

        // 

        // Erste Stufe aktivieren&;#39; schreibt ersten Zeileneintrag für erste Stufe

        // vordefinierte Verkaufsprozess-Stufen laden

    end;

    // [Test]
    procedure VKC_0030_VK_Chance_bearbeiten_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Aktualisieren&;#39; öffnet Dialog zur Auswahl von &;#39;Erwarteter Verkaufswert (MW)&;#39;, &;#39;Erfolgschancen %&;#39; und &;#39;Erwartetes Abschlussdatum&;#39;. Je Stufe Wiederholen

        // 

    end;

    // [Test]
    procedure VKC_0040_VK_Angebot_zuweisen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &;#39;Verkaufsangebot zuweisen&;#39; öffnet Verkaufsangebot mit vorausgefüllten Kopfdaten, Zeilen werden eingetragen und Verkaufsangebot normal abgearbeitet

        // System erstellt Mail mit Verkaufsangebot als Dateianhang

    end;

    // [Test]
    procedure VKC_0050_VK_Chance_überwachen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        //  &;#39;Verkaufschancenstatus&;#39; als &;#39;Gewonnen&;#39; oder &;#39;Verloren&;#39; setzen

        // 

    end;


}
