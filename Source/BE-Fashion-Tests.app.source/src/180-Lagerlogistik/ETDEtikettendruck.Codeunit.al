// [FEATURE]
codeunit 92067 "ETD - Etikettendruck"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure ETD___Etikettendruck()
    begin
        // [FEATURE]
        // [SCENARIO]
         // &lt;DIV&gt;&lt;P&gt;ETD - Etikettendruck Prozessdokumentation&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

         // &lt;DIV&gt;&lt;P&gt;&lt;BR/&gt;&lt;/P&gt;&lt;/DIV&gt;

    end;

    // [Test]
    procedure ETD_0010_Druckauftrag_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Druckaufträge selbst können manuell oder per Funktion aus dem entsprechenden Herkunftsbeleg heraus errichtet werden. Der Etikettendruckauftrag kann entweder sofort bearbeitet oder nachträglich aus der Etikettendruckauftragsliste geöffnet und bearbeitet werden. Vom jeweiligen Herkunftsbeleg aus kann man ebenfalls zu den Druckaufträgen des Belegs gelangen. Je nach Einrichtung des jeweiligen Lagerorts wird beim Buchen des Wareneingangs geprüft, ob bereits ein Druckauftrag angelegt ist.

         // 

    end;

    // [Test]
    procedure ETD_0020_Druckauftragskopf_anpassen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Der Etikettendruckauftrag enthält die Druckinformationen, die automatisch erstellt wurden. Es ist möglich einige Druckinformationen zu modifizieren. An dieser Stelle kann über den s.g. Etikettentyp bspw. ausgewählt werden, ob es sich um Klebe- oder Hängeetiketten handelt. Des Weiteren kann der Drucker für die Ausgabe gewählt werden. Über weitere Parameter wie etwa das Preisdatum kann die Preisfindung entsprechend beeinflusst werden (z.B. bei Druck von Preisen, die erst ab der kommenden Woche gelten). Über Verkaufscode, Verkaufsart und Währung kann die Preisfindung weiter detailliert werden.

         // 

    end;

    // [Test]
    procedure ETD_0030_Druckauftragszeilen_erfassen()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Zum Etikettendruckauftrag werden Zeilen erfasst. Diese beinhalten alle Artikel, die für den Druckauftrag vorgesehen sind und geben Aufschluss über den Status des Druckauftrags. Im Falle der automatischen Errichtung des Druckauftrags wurden die Zeilen bereits erstellt. Im Falle einer manuellen Druckauftragsanlage können Zeilen per Funktion hinzugefügt werden. D.h. Artikel aus bspw. Bestellung werden in die Zeilen des Druckauftrags übernommen.

         // 

    end;

    // [Test]
    procedure ETD_0040_Etiketten_drucken()
    begin
        // [FEATURE]
        // [SCENARIO]
         // Über die Funktion „Drucken“ wird der Etikettendruck ausgeführt. Das System generiert dabei anhand des gewählten Etikettentyps das Drucklayout und sendet es an den Etikettendrucker.

         // 

    end;


}
