/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079421 "BET FN Release Purch Doc Funcs"
{
    Access = Public;
    Permissions = tabledata "Purchase Line" = rm;

    /// <summary>
    /// SetStatusOnPurchLinesOnReopen_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    procedure SetStatusOnPurchLinesOnReopen_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // Status auf Purchase Lines setzen (Reopen)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll("BET FN Status", PurchHeader_PT.Status);
    end;

    /// <summary>
    /// SetStatusOnPurchLinesOnRelease_FN.
    /// </summary>
    /// <param name="PurchHeader_PT">Record "Purchase Header".</param>
    /// <param name="LinesWereModified_P">VAR Boolean.</param>
    procedure SetStatusOnPurchLinesOnRelease_FN(PurchHeader_PT: Record "Purchase Header"; var LinesWereModified_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // Status auf Purchase Lines setzen (Release)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll("BET FN Status", PurchHeader_PT.Status);
        LinesWereModified_P := true;
    end;


}

