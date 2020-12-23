// [FEATURE]
codeunit 92137 "WML - WE Maengelliste"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure WML_0010_Mängelliste_errichten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Mängelliste wird aus dem Wareneingangsbuch heraus über die Funktion &;quot;Mängelliste errichten&;quot; erzeugt. Dabei werden die relevanten Informationen der Sendung wie Bestellung und Lieferant in den Kopf der Mängelliste übernommen. Aus dem Kreditor wird die hinterlegte Mängellistenvorlage gezogen und die Prüfkriterien in die Positionen eingefügt.& ;

        // 

    end;

    // [Test]
    procedure WML_0020_Mängelliste_bearbeiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Die Prüfkriterien der Mängelliste werden in Form einer Checkliste abgearbeitet. Einige Kriterien können durch einfaches Abhaken als zutreffend gekennzeichnet werden (z.B. &;quot;Dokumente fehlen&;quot;). Andere Kriterien müssen zusätzlich mit einer Menge versehen werden. Es handelt sich dabei z.B. um Kriterien wie &;quot;Kartons beschädigt&;quot; --&;gt; es ist die Anzahl der Kartons anzugeben. Jedes Prüfkriterium ist mit einem Sanktionsbetrag versehen, der in Abhängigkeit von der Häufigkeit des Fehlerfalls multipliziert wird.& ;

        // 

    end;

    // [Test]
    procedure WML_0030_Mängelliste_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nach Abschluss der Prüfungen erfolgt die Freigabe der Mängelliste. Es wird darüber signalisiert, dass die Bearbeitung durch den Lagermitarbeiter abgeschlossen ist und weitere Prozesse gestartet werden können. Nur freigegebene Mängellisten können weiterverarbeitet werden.& ;

        // 

    end;

    // [Test]
    procedure WML_0040_Mängelliste_buchen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Beim Buchen der Mängelliste handelt es sich um den Abschluss des Vorgangs. Je nach Höhe der ermittelten Belastungen wird vom verantwortlichen Mitarbeiter entschieden, ob die Belastung an den Lieferanten weitergereicht (Gutschrift errichten) oder als Nichtigkeit bezeichnet werden kann (Abschließen).& ;

        // 

    end;


}
