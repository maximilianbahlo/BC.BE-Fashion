/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138674 "BET FN Purchase Get Rcpt Funcs"
{
    // beterna SKe 17.07.2019 - created.


    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Set filter on "Purch. Rcpt. Line" for field "Complete in Invoice".
    /// </summary>
    /// <param name="PurchRcptLine_PT"></param>
    /// <param name="Value_P"></param>
    [Obsolete('Pending removal - replaced by procedure SetCompleteinInvoice2', '23.0.')]
    procedure SetCompleteinInvoice(PurchRcptLine_PT: Record "Purch. Rcpt. Line"; Value_P: Boolean)
    begin
        PurchRcptLine_PT.SetRange("BET FN Complete In Invoice", Value_P);
    end;

    /// <summary>
    /// Set filter on "Purch. Rcpt. Line" for field "Complete in Invoice".
    /// </summary>
    /// <param name="PurchRcptLine"></param>
    /// <param name="FilterValue"></param>
    procedure SetCompleteInInvoice2(var PurchRcptLine: Record "Purch. Rcpt. Line"; FilterValue: Boolean)
    begin
        PurchRcptLine.SetRange("BET FN Complete In Invoice", FilterValue);
    end;
}

