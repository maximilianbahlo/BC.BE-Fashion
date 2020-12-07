/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232588 "BET FN Return Shpt Ln Funcs"
{
    // beterna KWE 02.09.2019 - angelegt
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetVendorItemNoToUppercase(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var xReturnShipmentLine_PT: Record "Return Shipment Line"; CurrFieldNo_P: Integer)
    begin
        // beterna 02.09.2019
        // Übernommen aus TAB6651 "Return Shipment Line" Vendor Item No. - OnValidate().
        ReturnShipmentLine_PT."Vendor Item No." := UpperCase(ReturnShipmentLine_PT."Vendor Item No.");
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
    procedure CalcQtyForInvoiceLince(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var PurchaseLine_PT: Record "Purchase Line"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6651 "Return Shipment Line" InsertInvLineFromRetShptLine().
        if (Abs(ReturnShipmentLine_PT.Quantity) - Abs(ReturnShipmentLine_PT."BET FN Quantity In Cr Memo")) > 0 then begin
            PurchaseLine_PT.Validate(Quantity, ReturnShipmentLine_PT.Quantity - ReturnShipmentLine_PT."BET FN Quantity In Cr Memo");
            IsHandled_P := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfInvoiceLineShouldBeInserted(var PurchLine_PT: Record "Purchase Line"; var PurchOrderLine_PT: Record "Purchase Line"; var ReturnShipmentLine_PT: Record "Return Shipment Line"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 02.09.2019
        // Übernommen aus TAB6651 "Return Shipment Line" InsertInvLineFromRetShptLine().
        if (Abs(ReturnShipmentLine_PT.Quantity) - Abs(ReturnShipmentLine_PT."BET FN Quantity In Cr Memo")) > 0 then
            IsHandled_P := false
        else
            IsHandled_P := true // skip line
    end;
}

