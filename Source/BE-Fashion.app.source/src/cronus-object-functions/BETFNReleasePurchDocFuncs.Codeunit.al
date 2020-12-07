/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079421 "BET FN Release Purch Doc Funcs"
{
    // beterna SKe 17.06.2019 - erstellt.
    // beterna CLI 09.08.2019 - setzen "Do not open Item Charge Page" in Fkt. CreateFreightChargeLine_FN


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnPurchLinesOnReopen_FN(PurchHeader_PT: Record "Purchase Header")
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 03.07.2019
        // Status auf Purchase Lines setzen (Reopen)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll("BET FN Status", PurchHeader_PT.Status);
    end;

    [Scope('OnPrem')]
    procedure SetStatusOnPurchLinesOnRelease_FN(PurchHeader_PT: Record "Purchase Header"; var LinesWereModified_P: Boolean)
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        // beterna SKe 03.07.2019
        // Status auf Purchase Lines setzen (Release)
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.ModifyAll("BET FN Status", PurchHeader_PT.Status);
        LinesWereModified_P := true;
    end;


}

