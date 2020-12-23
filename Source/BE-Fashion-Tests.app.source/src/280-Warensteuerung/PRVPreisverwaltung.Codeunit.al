// [FEATURE]
codeunit 92116 "PRV - Preisverwaltung"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure PRV_0010_Beleg_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Der Beleg Preisverwaltung wird errichtet. Unter Angabe des Abschriftendatums und der bezugnehmenden Debitorenpreisgruppe wird der Belegkopf errichtet. Die Debitorenpreisgruppe wird dabei aus der zentralen Fashion Einrichtung vorbelegt und kann für spezielle Reduzierungsfälle geändert werden. Die zu betrachtenden Artikel können optional gescannt werden. Weitere Filter können zur Eingrenzung der zu betrachtenden Artikel gesetzt werden (u.a. Wochen nach WE, Abverkaufsquote bis, LUG bis). Zur Vereinfachung der Bearbeitung kann eine Vorgabereduzierung in Prozent angegeben werden. Diese dient der automatisierten Ermittlung des neuen Preises bei Beauftragung einer Preisänderung.& ;

        // 

    end;

    // [Test]
    procedure PRV_0020_Artikel_auswählen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Mittels der Funktion &;quot;Preisverwaltungszeilen errichten&;quot; werden die zu betrachtenden Artikel ermittelt und in die Belegzeilen übernommen. Beim Aufruf der Funktion können weiteren Filterkriterien ausgewählt werden.& ;

        // 

    end;

    // [Test]
    procedure PRV_0030_Vorschlag_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die erzeugte Artikelliste stellt einen Vorschlag dar. Dieser wird nun analysiert und bearbeitet. Artikel können aus den Zeilen gelöscht oder auch hinzugefügt werden. Die Preise werden entsprechend geändert. Durch Kennzeichnung einer Zeile mit „Zu reduzieren“ erfolgt die Ermittlung des erwarteten Preisänderungswertes.& ;

        // 

    end;

    // [Test]
    procedure PRV_0040_Beleg_abschließen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Bearbeitung des Belegs durch den Sachbearbeiter wird nach Prüfung abgeschlossen, wodurch der Beleg in den Status „Abgeschlossen“ wechselt.& ;

        // 

    end;

    // [Test]
    procedure PRV_0050_Beleg_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Durch den verantwortlichen Abteilungsleiter wird der Beleg nochmals geprüft und ggf. geändert (Status zurücksetzen). Im Anschluss erfolgt die Freigabe. Der Status des Belegs ist „Freigegeben“. Im System werden die Preiszeilen angelegt und der Beleg zur Buchung angewiesen. Nun werden entweder systemische Informationen in den Filialen erzeugt oder die betroffenen Filialen erhalten eine Information per Mail. Zusätzlich wird eine Preisänderungsinformation an die Kassen gegeben.& ;

        // 

    end;

    // [Test]
    procedure PRV_0060_Beleg_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Freigegebene Preisverwaltungen werden i.d.R. automatisch durch einen entsprechenden Scheduler verarbeitet und gebucht. Untertägig kann es im Einzelfall notwendig sein, eine Preisverwaltung sofort zu buchen. Dies ist möglich, in dem vor der Buchung das Kennzeichen „Sofortabschrift“ gesetzt wird.& ;

        // 

    end;


}
