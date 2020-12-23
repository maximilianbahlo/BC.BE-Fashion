// [FEATURE]
codeunit 92112 "VRS - Verkauf Rechn.-sammell."
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    // [Test]
    procedure VRS_0010_Belegkopf_erstellen()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Es wird im System eine eindeutige Belegnummer vergeben, welche aus einer Nummernserie gezogen wird. Nach der Angabe des Belegdatums können verschiedene Filter definiert werden (Datumsfilter, Verbandsnummer und Debitorenfilter), um die zu betrachtenden Rechnungen und Gutschriften zu übernehmen.& ;

        // 

    end;

    // [Test]
    procedure VRS_0020_Zeilen_vorbereiten()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Über die Funktion &;quot;Berechne&;quot; werden gemäß der im Kopf angegebenen Filter die gebuchten Verkaufsrechnungen und Gutschriften vom System ermittelt. Anschließend können Zeilen, die nicht für die Übermittlung in der Rechnungsliste vorgesehen sind, gelöscht werden.

        // 

    end;

    // [Test]
    procedure VRS_0030_Beleg_freigeben()
    begin
        // [FEATURE]
        // [SCENARIO]
        // Nach Abschluss der Erfassung wird der Status des Belegs auf &;quot;Freigegeben&;quot; geändert. Damit wird sichergestellt, dass keine nachträglichen Änderungen am erfassten Beleg vorgenommen werden.& ;

        // 

    end;


}
