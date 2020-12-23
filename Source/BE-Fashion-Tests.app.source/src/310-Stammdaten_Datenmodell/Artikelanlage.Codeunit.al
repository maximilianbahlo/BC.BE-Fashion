// [FEATURE]
codeunit 92128 "Artikelanlage"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure SDV_ART_0010()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Navigieren Sie mittels der Schaltfläche &;quot;Stammdaten Artikel&;quot; zu den &;quot;Modellen&;quot;. 

        // Es öffnet sich eine Listenübersicht aller im System angelegten Artikel/Modelle

    end;

    // [Test]
    procedure SDV_ART_0020()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nutzen Sie die Schaltfläche &;quot;Neu&;quot; oder die Tastenkombination &;quot;Strg+N&;quot; um einen neuen Artikel anzulegen.

        // Die neue, leere Modellkarte öffnet sich in einem seperaten Fenster

    end;

    // [Test]
    procedure SDV_ART_0030()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Klicken Sie in das Feld &;quot;Nr.:&;quot; und drücken sie Enter

        // Das System errichtet eine neue Nummer und weist sie als Artikelnummer Ihrem neu angelegten Artikel zu.

    end;

    // [Test]
    procedure SDV_ART_0040()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Füllen Sie die Felder  &;quot;Beschreibung&;quot;, &;quot;Artikelkategoriecode&;quot;,&;quot;Saisoncode&;quot; mit den Ihrem Artikel entsprechenden Werten.

        // Das Feld Suchbegriff wird automatisch nach Bestätigung der Beschreibung ausgefüllt und beinhaltet den Beschreibungstext in Großbuchstaben.&lt;BR/&gt;Nach Eingabe der &;quot;Artikelkategorie&;quot; wird der &;quot;Abteilungscode&;quot; und &;quot;Hauptwarengruppencode&;quot; automatisch ausgefüllt. 

    end;

    // [Test]
    procedure SDV_ART_0050()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Füllen Sie die Felder &;quot;Kreditorennr.:&;quot;,und &;quot;Marke&;quot;

        // Die &;quot;Kreditorennr.&;quot; und &;quot;Kred.-Artikelnr.:&;quot; wird im Abschnitt Beschaffung übernommen.

    end;

    // [Test]
    procedure SDV_ART_0060()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der &;quot;Basiseinheitencode&;quot; ist gefüllt.

        // Wert ergibt sich aus der Warengruppe

    end;

    // [Test]
    procedure SDV_ART_0070()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Navigieren Sie über &;quot;NAVIGATE/Artikel Details/Farben&;quot; zu den Artikelfarben und wählen Sie die zu Ihrem Artikel gehörenden Farben aus. 

        // Es öffnet sich ein neues Fenster in dem Sie die Farben ihres Artikels festlegen können.

        // 

        // Nach Wahl des &;quot;Farbcode&;quot; wird die &;quot;Farbbeschreibung&;quot; und die &;quot;Statistikfarbe&;quot; automatisch geladen.

    end;

    // [Test]
    procedure SDV_ART_0080()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Beenden Sie die Farbansicht durch Klicken auf die Schaltfläche &;quot;OK&;quot;

        // 

    end;

    // [Test]
    procedure SDV_ART_0090()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Navigieren Sie über &;quot;NAVIGATE/Artikel Details/Größengänge&;quot; zu den Größengängen und wählen Sie in der Spalte &;quot;Größengangcodes&;quot; den entsprechenden Größengang aus. Schließen Sie die Ansicht anschließend über &;quot;OK&;quot;.

        // Es öffnet sich die Ansicht &;quot;Größengänge zugeordnet&;quot;. Nach Auswahl des Größengangcodes werden die restlichen Zellen automatisch mit den zum gewählten Größengang gehörenden Werten gefüllt.

    end;

    // [Test]
    procedure SDV_ART_00100()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Navigieren Sie zu der Aktionsschaltfläche &;quot;AKTIONEN/Errichte Varianten&;quot; und wählen Sie in der Ansicht die entsprechenden Größen pro Farbe. Nach ihrer Auswahl bestätigen Sie die Funktion &;quot;START/Varianten aktualisieren&;quot; und bestätigen Sie den Dialog. Schließen Sie die Ansicht über &;quot;OK&;quot;

        // Es öffnet sich die Ansicht &;quot;Errichte Varianten&;quot;. Pro Farbvariante wird eine Zeile dargestellt. Über die Funktion &;quot;START/Varianten aktualisieren&;quot; werden die gesetzten Varianten im System erstellt. Auf der Artikelkarte sehen Sie in der Factbox &;quot;Fashion Artikeldetails&;quot; im Feld &;quot;Größenlauf&;quot; die erstellten Größen und im Feld &;quot;Anzahl Varianten&;quot; die Summe der Farb-Größen-Kombinationen.

    end;

    // [Test]
    procedure SDV_ART_00110()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Wählen Sie die Funktion &;quot;AKTIONEN/Errichte EAN Nummer&;quot; 

        // Unter &;quot;NAVIGATE/EAN&;quot; können Sie die eben erstellten EAN Nummern einsehen.

    end;

    // [Test]
    procedure SDV_ART_00120()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nutzen Sie die Funktion &;quot;NAVIGATE/Preise&;quot; im Bereich &;quot;Verkauf&;quot; um die Verkaufspreise zu erstellen. Wählen Sie in der Spalte &;quot;Verkaufsart&;quot; die Kategorie für die Sie den Verkaufspreis erstellen wollen und bei &;quot;Verkaufscode&;quot; eine Spezifikation dieser. Wählen Sie anschließend den &;quot;VK-Preis&;quot; . Schließen Sie abschließend die Ansicht mit &;quot;OK&;quot;

        // Es öffnet sich die Ansicht &;quot;Verkaufspreise&;quot;. Nach Auswahl des &;quot;Verkaufscode&;quot; wird das Feld MwSt.-Geschäftsbuchungsgruppe automatisch gefüllt.

    end;

    // [Test]
    procedure SDV_ART_00130()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nutzen Sie die Funktion &;quot;NAVIGATE/Preise&;quot; im Bereich &;quot;Einkauf&;quot; um die Einkaufspreise einzustellen. Wählen Sie die &;quot;Kreditrennr.&;quot;, sowie mindestens den &;quot;EK-Preis&;quot;. Schließen Sie nach ihrer Eingabe die Ansicht mit &;quot;OK&;quot;

        // Es öffnet sich die Ansicht &;quot; Einkaufspreise&;quot;.

    end;

    // [Test]
    procedure SDV_ART_00140()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Erfassen Sie das &;quot;Nettogewicht (g)&;quot;, &;quot;Bruttogewicht (g)&;quot; und &;quot;Produktionsgewicht (g)&;quot; im Reiter &;quot;Außenhandel&;quot;

        // Mit der Eingabe der Gewichte erscheint ein Dialog, wird dieser bestätigt, wird das erfasste Gewicht an die Artikelvarianten des Artikels übernommen

    end;

    // [Test]
    procedure SDV_ART_00150()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über &;quot;Navigate/Übersetzungen&;quot; können div. Text in unterschiedlichen Sprachen am Artikel hinterlegt werden.

        // Es öffnet sich die Maske &;quot;Artikel Übersetzungen&;quot;. In dieser können Sprachcodes mit einem entsprechenden Text erfasst werden

    end;

    // [Test]
    procedure SDV_ART_00160()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Klicken Sie auf &;quot;START/Externe Dokumente&;quot;. Wählen Sie in dem neuen Fenster die Funktion &;quot;Start/Datei importieren&;quot; und wählen Sie das entsprechende Artikelbild. Setzen Sie den Haken &;quot;Auf Karte anzeigen&;quot;. Dadurch wird das Bild auf der Model- und Artikelkarte angezeigt.

        // Durch die Funktion &;quot;Datei Improtieren…&;quot; wird ein Windows-Explorer Fenster geöffnet. Nach der Bildauswahl ist das gewählte Bild in der Factbox &;quot;Vorschau&;quot; zu sehen.

    end;

    // [Test]
    procedure SDV_ART_00170()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Errichten Sie Lots für den Artikel. Wählen Sie dafür die Funktion &;quot;AKTIONEN/Errichte Lots&;quot; und bestätigen Sie den Dialog.

        // Nach der Bestätigung des Dialoges wird die Ansicht &;quot;Lot Karte&;quot; geöffnet.

    end;

    // [Test]
    procedure SDV_ART_00180()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Geben Sie die Mengen je Größe und Farbe ein, die in Ihrem Lot enthalten sein sollen. Nutzen Sie die Funktion &;quot;START/Generiere EAN&;quot; um Ihrem erstellten Lot eine neue EAN zuzuweisen. Schließen Sie anschließend die Ansicht mit &;quot;OK&;quot;.

        // Es ist nur eine Auswahl der zuvor erstellten Varianten möglich. Die &;quot;Gesamtmenge&;quot; passt sich automatisch an. Die generierte EAN ist im Feld &;quot;EAN-Code&;quot; dargestellt.

    end;

    // [Test]
    procedure SDV_ART_00190()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Um den Artikel zu kopieren wählen sie die Funktion &;quot;START/Artikel kopieren&;quot;. Tragen Sie eine &;quot;Zielartikelnr.&;quot; ein und wählen Sie über die Haken aus welche Informationen von ihrme Ursprungsartikel übernommen werden sollen. Betätigen Sie zum anschließend mittels &;quot;OK&;quot;

        // Es öffnet sich die Ansicht &;quot; Artikel kopieren&;quot;. Nach der drücken der &;quot;OK-Taste&;quot; wird die Ansicht geschlossen und ein Dialogfenster mit einer Übersicht über die Kopierten Daten angezeigt. Anschließend wird Ihnen angeboten den neuen Artikel zu bearbeiten.

    end;


}
