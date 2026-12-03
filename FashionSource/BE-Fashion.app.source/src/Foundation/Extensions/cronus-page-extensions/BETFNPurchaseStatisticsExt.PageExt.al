/// <summary>
/// [cronus-page-extensions]
/// Modules: [edi]
/// </summary>
pageextension 5407553 "BET FN Purchase Statistics Ext" extends "Purchase Statistics"
{
    trigger OnClosePage()
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNDocTotalCheckMgt: Codeunit "BET FN Doc. Total Check Mgt";
    begin
        if not PurchaseHeader.Get(Rec."Document Type", Rec."No.") then
            exit;
        if not (PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Invoice, PurchaseHeader."Document Type"::"Credit Memo"]) then
            exit;
        if PurchaseHeader.Status <> PurchaseHeader.Status::Released then
            exit;

        BETFNDocTotalCheckMgt.CalcDocTotalDifferences(PurchaseHeader);
        PurchaseHeader.Modify(false);
    end;
}
