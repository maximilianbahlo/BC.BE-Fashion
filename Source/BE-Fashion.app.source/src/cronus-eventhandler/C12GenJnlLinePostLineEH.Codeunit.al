codeunit 5407795 C_12_GenJnlLinePostLine_EH
{
    // beterna CLI 05.03.19 Objekt erstellt, Code-Isolierung: FN-Code ausgelagert (COD12 -> COD5079426)


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnAfterInsertDtldCustLedgEntry', '', false, false)]
    local procedure OnAfterInsertDtldCustLedgEntry(var DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; Offset: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna CLI 05.03.19
        WhseShpmtHeaderFunctions_LC.FindAndSetWhsShipFromCustLedgerEntry(DtldCustLedgEntry);
    end;
}

