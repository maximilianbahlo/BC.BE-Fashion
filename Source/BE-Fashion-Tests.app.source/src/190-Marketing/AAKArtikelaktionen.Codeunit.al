// [FEATURE]
codeunit 92079 "AAK - Artikelaktionen"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure AAK___Artikelaktionen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // &lt;DIV&gt;&lt;P&gt;AAK - Artikelaktionen Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

        // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure AAK_0010_Aktionskopf_definieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Zunächst werden mithilfe der Kopfdaten die wesentlichen Parameter der Artikelaktion hinterlegt. Die Angabe einer Beschreibung und eines Suchbegriffs dient als Erläuterung. Weiterhin wird das Start- und Enddatum der Artikelaktion bestimmt. Anschließend wird die Aktionspreisart festgelegt, dabei wird zwischen „Festpreis“ (= der neue Preis muss auf Zeilenebene vorgegeben werden) und „Rabattaktion“ (= eine Aktionsreduzierung wirkt sich als Vorgabe auf die Zeilen aus z.B. 20%-Aktion) unterschieden. Über die Steuerung „Eckpreise“ kann bei Rabattaktionen zusätzlich auf den nächstgelegenen Eckpreis gerundet werden.

        // 

        // Neben den termin- und preisrelevanten Angaben werden im Kopf zusätzlich Informationen zur Ausführung und Bewerbung der Aktion hinterlegt. Mit der Werbemittelart (u.a. Prospekt, Direktmailing, Promotion, Radiospot), Ausgabedatum, Auflagenhöhe und Werbekosten kann die Aktion noch weiter detailliert werden.

        // 

    end;

    // [Test]
    procedure AAK_0020_Aktionszeilen_hinzufügen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Belegzeilen werden angelegt, wodurch die hinterlegten Stammdaten herangezogen werden. Die Zeilen können manuell oder über eine Funktion „Hole Artikel“ hinzugefügt werden. Die Pflege ist auf Artikelebene und Artikelfarben (optional) möglich. Während des Hinzufügens der Artikel werden automatisch die Preise (Einstandspreis und aktueller VK-Preis) ermittelt. Zusätzlich wird bei noch anzuliefernden Artikeln ein Hinweis auf das erwartete Wareneingangsdatum gegeben.

        // 

    end;

    // [Test]
    procedure AAK_0030_Aktionspreis_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Festsetzung des Aktionspreises kann auf drei verschiedenen Wegen erfolgen. 1) Zum einen aus der Aktionsreduzierung im Kopf; 2) Zum anderen aus der modifizierten Reduzierung auf Zeilenebene oder 3) aus einer manuellen Vorgabe (Festpreis). In der Spalte „Aktionspreisspanne“ wird zudem das Ergebnis bzw. die Differenz von Einstandspreis (EP) zu Aktionspreis angezeigt.

        // 

    end;

    // [Test]
    procedure AAK_0040_Filialen_terminieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über die „Filialaktionsterminierung“ können die Filialen, die an der Aktion teilnehmen eingetragen werden. Diese können frei, über die Angabe des Bundeslandes oder aus einer Lagerortgruppe übernommen werden. Je Filiale besteht die Möglichkeit, abweichend zur Artikelaktion, ein eigenes Zeitfenster zu definieren.

        // 

    end;

    // [Test]
    procedure AAK_0050_VK_Preise_aktivieren()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Durch das Ausführen der Schaltfläche „VK-Preise aktivieren“ werden die Aktionspreise in die Preiszeilen der Artikel übertragen.

        // 

    end;

    // [Test]
    procedure AAK_0060_Aktionsbeleg_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Ist die Bearbeitung abgeschlossen, wird die Artikelaktion auf den Status &;#39;Freigeben&;#39; gesetzt. Der Beleg kann über einen Status in der Bearbeitung eingeschränkt werden. Freigegebene oder abgeschlossene Aktionen können nicht verändert werden.

        // 

    end;


}
