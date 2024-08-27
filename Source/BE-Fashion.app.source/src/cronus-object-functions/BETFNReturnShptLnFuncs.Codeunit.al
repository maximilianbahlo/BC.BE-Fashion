/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232588 "BET FN Return Shpt Ln Funcs"
{

    /// <summary>
    /// SetVendorItemNoToUppercase.
    /// </summary>
    /// <param name="ReturnShipmentLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="xReturnShipmentLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    [Obsolete('#30470', '23.4')]
    procedure SetVendorItemNoToUppercase(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var xReturnShipmentLine_PT: Record "Return Shipment Line"; CurrFieldNo_P: Integer)
    begin
        // beterna 02.09.2019
        // Übernommen aus TAB6651 "Return Shipment Line" Vendor Item No. - OnValidate().
        ReturnShipmentLine_PT."Vendor Item No." := UpperCase(ReturnShipmentLine_PT."Vendor Item No.");
    end;

    /// <summary>
    /// FillFNFieldsFromReturnShipmentLine.
    /// </summary>
    /// <param name="ReturnShipmentLine_PT">VAR Record "Return Shipment Line".</param>
    /// <param name="PurchaseLine_PT">VAR Record "Purchase Line".</param>
    procedure FillFNFieldsFromReturnShipmentLine(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6651 "Return Shipment Line" InsertInvLineFromRetShptLine().
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        PurchaseLine_PT."BET FN Status" := PurchaseHeader_LT.Status;
        // Fashion BEDAV USC 26.01.15
        PurchaseLine_PT."Return Qty. Shipped" := ReturnShipmentLine_PT.Quantity - ReturnShipmentLine_PT."Quantity Invoiced";
        PurchaseLine_PT."Return Qty. Shipped (Base)" := ReturnShipmentLine_PT."Quantity (Base)" - ReturnShipmentLine_PT."Qty. Invoiced (Base)";

    end;
}

