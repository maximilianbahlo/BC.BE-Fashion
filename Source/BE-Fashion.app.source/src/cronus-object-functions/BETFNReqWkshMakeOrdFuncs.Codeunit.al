/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138686 "BET FN Req Wksh Make Ord Funcs"
{
    // beterna KWE 15.07.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInInitPurchOrderLine(var PurchOrderLine_PT: Record "Purchase Line"; RequisitionLine_PT: Record "Requisition Line")
    begin
        // beterna KWE 15.07.2019
        // FN-Felder füllen in COD333 Req. Wksh.-Make Order InitPurchOrderLine().
        PurchOrderLine_PT.Validate("Variant Code", RequisitionLine_PT."Variant Code");
    end;
}

