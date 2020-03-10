codeunit 5138686 "Req. Wksh.-Make Order Fcts."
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
        with RequisitionLine_PT do
            PurchOrderLine_PT.Validate("Variant Code", "Variant Code");
    end;
}

