/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138686 "BET FN Req Wksh Make Ord Funcs"
{


    /// <summary>
    /// FillFNFieldsInInitPurchOrderLine.
    /// </summary>
    /// <param name="PurchOrderLine_PT">VAR Record "Purchase Line".</param>
    /// <param name="RequisitionLine_PT">Record "Requisition Line".</param>
    procedure FillFNFieldsInInitPurchOrderLine(var PurchOrderLine_PT: Record "Purchase Line"; RequisitionLine_PT: Record "Requisition Line")
    begin
        // beterna KWE 15.07.2019
        //Fill fashion fields inCOD333 Req. Wksh.-Make Order InitPurchOrderLine().
        PurchOrderLine_PT.Validate("Variant Code", RequisitionLine_PT."Variant Code");
    end;
}

