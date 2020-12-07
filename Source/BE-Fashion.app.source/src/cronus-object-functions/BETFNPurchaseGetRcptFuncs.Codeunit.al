/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138674 "BET FN Purchase Get Rcpt Funcs"
{
    // beterna SKe 17.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Set filter on "Purch. Rcpt. Line" for field "Complete in Invoice".
    /// </summary>
    /// <param name="PurchRcptLine_PT"></param>
    /// <param name="Value_P"></param>
    [Scope('OnPrem')]
    procedure SetCompleteinInvoice(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; Value_P: Boolean)
    begin
        PurchRcptLine_PT.SetRange("BET FN Complete In Invoice", Value_P);
    end;
}

