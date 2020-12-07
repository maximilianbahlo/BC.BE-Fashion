/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079408 "BET FN Resource Jnl Ln Funcs"
{
    // beterna USC 02.02.2018 - Objekt angelegt
    //                        - Quellcode aus C212 ausgelagert in Fkt. CopyFromResJnlLineToResLedgerEntry_PT_FN
    // beterna CLI 18.03.2019 - Code-Isolierung: Code aus COD212 ausgelagert
    // beterna KWE 19.07.2019 - Fkt. "SetCommit_FN" angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCommit_FN()
    begin
        // beterna KWE 19.07.2019
        // Commit nach Buchung setzen
        // Ursprünglich aus COD272 "Res. Jnl.-Post+Print" Code()
        // Ursprünglich aus COD274 "Res. Jnl.-B.Post+Print" Code()
        Commit(); //BEDAV TK 16.10.2016 Ticket 559
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInResLedgEntryFromResJnlLine(var ResLedgerEntry_PT: Record "Res. Ledger Entry"; ResJournalLine_PT: Record "Res. Journal Line")
    begin
        // beterna USC 02.02.2018 
        // aus C212
        ResLedgerEntry_PT."BET FN Location Code" := ResJournalLine_PT."BET FN Location Code";
        ResLedgerEntry_PT."BET FN Total Price Gross" := ResJournalLine_PT."BET FN Total Price Gross";
        ResLedgerEntry_PT."BET FN Salesperson Purchr Code" := ResJournalLine_PT."BET FN Salesperson Purchr Code";
        ResLedgerEntry_PT."BET FN Sale Time" := ResJournalLine_PT."BET FN Sale Time";
        ResLedgerEntry_PT."BET FN Cash Register No" := ResJournalLine_PT."BET FN Cash Register No";
    end;

    [Scope('OnPrem')]
    procedure CopyFromResLedgerEntryToResLedgerEntry_FN(var ResLedgEntry_PT: Record "Res. Ledger Entry")
    begin
        // beterna CLI 18.03.2019
        if ResLedgEntry_PT."Entry Type" = ResLedgEntry_PT."Entry Type"::Sale then
            ResLedgEntry_PT."BET FN Total Price Gross" := -ResLedgEntry_PT."BET FN Total Price Gross";
    end;
}

