codeunit 5138674 "Purch.-Get Receipt Functions"
{
    // beterna SKe 17.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetCompleteinInvoice(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; Value_P: Boolean)
    begin
        // beterna SKe 17.07.2019
        PurchRcptLine_PT.SetRange("Complete in Invoice", Value_P);
    end;
}

