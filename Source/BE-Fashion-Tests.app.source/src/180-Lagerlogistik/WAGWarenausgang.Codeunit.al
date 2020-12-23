// [FEATURE]
codeunit 92075 "WAG - Warenausgang"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure WAG___Warenausgang()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;WAG - Warenausgang Drehbuch&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure WAG_0010_Kopfdaten_aufrufen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Pflichtfled: Zustellercode&lt;BR/&gt; &;#39;Herkungtsbelege holen&;#39;&lt;BR/&gt;

        // 

    end;

    // [Test]
    procedure WAG_0020_Zeilen_hinzufügen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Liste mit Belegen öffnen. Durch Filter/manuell gewünschten Beleg auswählen&lt;BR/&gt;evtl. Restmengen übernehmen&lt;BR/&gt;

        // 

    end;

    // [Test]
    procedure WAG_0030_Warenausgang_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure WAG_0040_Kommissionierung_starten_()
    begin
        // [FEATURE]
        // [SCENARIO]
    end;

    // [Test]
    procedure WAG_0050_Zeilendaten_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Kommissionierte Ware in Warenausgangsbelegzeilen erfassen&lt;BR/&gt;Mengen manuell, per Scan oder durch Funktion &;#39;Mengen für manuelles Paket vorschlagen&;#39; ausfüllen

        // 

    end;

    // [Test]
    procedure WAG_0060_Paket_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // 

        // Paket wird errichtet, Paketnummer wird generiert, Paketetikett wird erzeugt

    end;

    // [Test]
    procedure WAG_0070_Paket_prüfen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Gewicht kann hinterlegt oder errechnet werden&lt;BR/&gt;Paketstatistik zur mengenmäßigen Prüfung vor Versand

        // 

        // 

        // Druck der Paketinhaltsliste auf zugeordnetem Drucker

    end;

    // [Test]
    procedure WAG_0080_Versandlabel_erstellen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über externe Schnittstelle

        // erzeugtes Label als externes Dokument nutzbar. Evtl. Trackingnummer über Schnittstelle zurückmelden und Paket zuordnen

    end;

    // [Test]
    procedure WAG_0090_Warenausgang_buchen_()
    begin
        // [FEATURE]
        // [SCENARIO]
        // 

        // Warenausgang buchen...&;#39; erzeugt Warenbegleitpapiere

    end;


}
