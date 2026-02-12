/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232588 "BET FN Return Shpt Ln Funcs"
{
    Access = Public;
    Permissions = tabledata "Purchase Header" = r;

    /// <summary>
    /// FillFNFieldsFromReturnShipmentLine.
    /// </summary>
    /// <param name="ReturnShipmentLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure FillFNFieldsFromReturnShipmentLine(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        // Übernommen aus TAB6651 "Return Shipment Line" InsertInvLineFromRetShptLine().
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        PurchaseLine_PT."BET FN Status" := PurchaseHeader_LT.Status;
        PurchaseLine_PT."Return Qty. Shipped" := ReturnShipmentLine_PT.Quantity - ReturnShipmentLine_PT."Quantity Invoiced";
        PurchaseLine_PT."Return Qty. Shipped (Base)" := ReturnShipmentLine_PT."Quantity (Base)" - ReturnShipmentLine_PT."Qty. Invoiced (Base)";

        OnAfterFillFNFieldsFromReturnShipmentLine(ReturnShipmentLine_PT, PurchaseLine_PT);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillFNFieldsFromReturnShipmentLine(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var PurchaseLine_PT: Record "Purchase Line")
    begin
    end;
}

