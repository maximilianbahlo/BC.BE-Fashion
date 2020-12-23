/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079434 "BET FN General Jnl Ln Funcs"
{
    // beterna CLI 03.04.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD13 ausgelagert
    // beterna CLI 15.05.19 Fkt. "OnBeforeCopyFromGenJnlAllocation_FN" aufgrund Umstellung auf Standard-Event in "OnPostAllocationsOnBeforeCopyFromGenJnlAlloc_FN" umbenannt
    // beterna KWE 19.07.2019 - Fkt. "SetCommit_FN" angelegt
    // beterna KWE 05.08.2019 - Fkt. "OnAfterCopyGenJnlLineFromPurchHeader", "OnAfterCopyGenJnlLineFromSalesHeader" angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillExtDocNo(var GenJnlLine_PT: Record "Gen. Journal Line"; var AllocateGenJnlLine_PT: Record "Gen. Journal Line")
    begin
        GenJnlLine_PT."External Document No." := AllocateGenJnlLine_PT."External Document No.";
    end;

    [Scope('OnPrem')]
    procedure SetCommit_FN()
    begin
        // beterna KWE 19.07.2019
        // Commit nach Buchung setzen
        // Ursprünglich aus COD232 "Gen. Jnl.-Post+Print" Code()
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559
    end;

    [Scope('OnPrem')]
    procedure CopyFNFieldsFromPurchHeader(PurchaseHeader_PT: Record "Purchase Header"; var GenJournalLine_PT: Record "Gen. Journal Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB81
        GenJournalLine_PT."BET FN Intercompany Transac No" := PurchaseHeader_PT."BET FN Intercompany Transac No";  // [intercompany]
    end;

    [Scope('OnPrem')]
    procedure CopyFNFieldsFromSalesHeader(SalesHeader_PT: Record "Sales Header"; var GenJournalLine_PT: Record "Gen. Journal Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB81
        GenJournalLine_PT."BET FN Intercompany Transac No" := SalesHeader_PT."BET FN Intercompany Transac No";  // [intercompany]
    end;
}

