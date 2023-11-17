/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079434 "BET FN General Jnl Ln Funcs"
{


    procedure FillExtDocNo(var GenJnlLine_PT: Record "Gen. Journal Line"; var AllocateGenJnlLine_PT: Record "Gen. Journal Line")
    begin
        GenJnlLine_PT."External Document No." := AllocateGenJnlLine_PT."External Document No.";
    end;

    procedure SetCommit_FN()
    begin
        // beterna KWE 19.07.2019
        // Commit nach Buchung setzen
        // Ursprünglich aus COD232 "Gen. Jnl.-Post+Print" Code()
        Commit();  // Fashion BEDAV TK 16.10.2016 Ticket 559
    end;

    procedure CopyFNFieldsFromPurchHeader(PurchaseHeader_PT: Record "Purchase Header"; var GenJournalLine_PT: Record "Gen. Journal Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB81
        GenJournalLine_PT."BET FN Intercompany Transac No" := PurchaseHeader_PT."BET FN Intercompany Transac No";  // [intercompany]
    end;

    procedure CopyFNFieldsFromSalesHeader(SalesHeader_PT: Record "Sales Header"; var GenJournalLine_PT: Record "Gen. Journal Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB81
        GenJournalLine_PT."BET FN Intercompany Transac No" := SalesHeader_PT."BET FN Intercompany Transac No";  // [intercompany]
    end;
}

