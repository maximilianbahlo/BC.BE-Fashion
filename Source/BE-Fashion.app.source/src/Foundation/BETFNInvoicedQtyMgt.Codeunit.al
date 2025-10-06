/// <summary>
/// [invoiced-qty]
/// This codeunit handles functionality for the "quantity in invoice"/"quantity in cr.memo"-flags
/// </summary>
codeunit 5079234 "BET FN Invoiced Qty Mgt"
{
    Access = Public;

    Permissions = tabledata "Sales Shipment Line" = rm,
                  tabledata "Purch. Rcpt. Line" = rm,
                  tabledata "Return Receipt Line" = rm,
                  tabledata "Return Shipment Line" = rm;

    var
        MustBeNegativeErr: Label 'must be negative.';
        MustBePositiveErr: Label 'must be positive.';
        YouCannotChargeLessThanErr: Label 'You can''t charge less than %1 units.', Comment = '%1';
        YouCannotChargeMoreThanErr: Label 'You can''t charge more than %1 units.', Comment = '%1';

    /// <summary>
    /// Übernommen aus TAB6661 "Return Receipt Line" InsertInvLineFromRetRcptLine().
    /// </summary>
    /// <param name="ReturnReceiptLine_PT"></param>
    /// <param name="SalesLine_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure CalcQtyForInvoiceLince(var ReturnReceiptLine_PT: Record "Return Receipt Line"; var SalesLine_PT: Record "Sales Line"; var IsHandled_P: Boolean)
    begin
        if (Abs(ReturnReceiptLine_PT.Quantity) - Abs(ReturnReceiptLine_PT."BET FN Quantity In Cr Memo")) > 0 then begin
            SalesLine_PT.Validate(Quantity, ReturnReceiptLine_PT.Quantity - ReturnReceiptLine_PT."BET FN Quantity In Cr Memo");
            IsHandled_P := true;
        end;
    end;

    /// <summary>
    /// skip sales line insert if quantity is alreade in sales line.
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    /// <param name="SalesOrderLine_PT"></param>
    /// <param name="ReturnReceiptLine_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure CheckIfInvoiceLineShouldBeInserted(var SalesLine_PT: Record "Sales Line"; SalesOrderLine_PT: Record "Sales Line"; var ReturnReceiptLine_PT: Record "Return Receipt Line"; var IsHandled_P: Boolean)
    begin
        if (Abs(ReturnReceiptLine_PT.Quantity) - Abs(ReturnReceiptLine_PT."BET FN Quantity In Cr Memo")) > 0 then
            IsHandled_P := false
        else
            IsHandled_P := true;
    end;

    /// <summary>
    /// Bei direkter Fakturierung and Lieferung einer VK-Reklamation auch Quantity in Invoice füllen.
    /// </summary>
    /// <param name="ReturnRcptLine"></param>
    procedure SetQtyInCrMemoFieldsForShipAndInvoice(var ReturnRcptLine: Record "Return Receipt Line")
    begin
        ReturnRcptLine."BET FN Quantity In Cr Memo" := ReturnRcptLine."Quantity Invoiced";
        ReturnRcptLine."BET FN Complete In Cr Memo" := ReturnRcptLine."BET FN Quantity In Cr Memo" = ReturnRcptLine.Quantity;
    end;

    /// <summary>
    /// Bei direkter Verkaufsgutschriftsbuchung ohne Lieferbezug auch Quantity in Cr. Memo füllen.
    /// </summary>
    /// <param name="ReturnRcptLine"></param>
    /// <param name="SalesLine"></param>
    procedure SetQtyInCrMemoFields(var ReturnRcptLine: Record "Return Receipt Line"; SalesLine: Record "Sales Line")
    begin
        case SalesLine."Document Type" of
            SalesLine."Document Type"::"Credit Memo":
                begin
                    ReturnRcptLine."BET FN Quantity In Cr Memo" := ReturnRcptLine."Quantity Invoiced";
                    ReturnRcptLine."BET FN Complete In Cr Memo" := ReturnRcptLine."BET FN Quantity In Cr Memo" = ReturnRcptLine.Quantity;
                end;
        end;
    end;

    /// <summary>
    /// Bei direkter Rechnungsbuchung ohne Lieferbezug auch Quantity in Invoice füllen.
    /// </summary>
    /// <param name="SalesShipmentLine_PT"></param>
    /// <param name="SalesLine_PT"></param>
    procedure SetQtyInInvoiceFields(var SalesShipmentLine_PT: Record "Sales Shipment Line"; SalesLine_PT: Record "Sales Line")
    begin
        case SalesLine_PT."Document Type" of
            SalesLine_PT."Document Type"::Invoice:
                begin
                    SalesShipmentLine_PT."BET FN Quantity In Invoice" := SalesShipmentLine_PT."Quantity Invoiced";
                    SalesShipmentLine_PT."BET FN Complete In Invoice" := SalesShipmentLine_PT."BET FN Quantity In Invoice" = SalesShipmentLine_PT.Quantity;
                end;
        end;
    end;

    /// <summary>
    /// Bei direkter Fakturierung and Liefrung eines VK-Auftrages auch Quantity in Invoice füllen.
    /// </summary>
    /// <param name="SalesShptLine"></param>
    procedure SetQtyInInvoiceFieldsForShipAndInvoice(var SalesShptLine: Record "Sales Shipment Line")
    begin
        SalesShptLine."BET FN Quantity In Invoice" := SalesShptLine."Quantity Invoiced";
        SalesShptLine."BET FN Complete In Invoice" := SalesShptLine."BET FN Quantity In Invoice" = SalesShptLine.Quantity;
    end;

    /// <summary>
    /// Reset "Quantity in Invoice".
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    procedure ResetQuantityInInvoice(SalesLine_PT: Record "Sales Line")
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Invoice) and (SalesLine_PT."Shipment No." <> '') and (SalesLine_PT."Shipment Line No." <> 0) then begin
            SalesShipmentLine_LT.ReadIsolation := SalesShipmentLine_LT.ReadIsolation::UpdLock;

            if SalesShipmentLine_LT.Get(SalesLine_PT."Shipment No.", SalesLine_PT."Shipment Line No.") then begin
                SalesShipmentLine_LT.Validate("BET FN Quantity In Invoice", SalesShipmentLine_LT."BET FN Quantity In Invoice" - SalesLine_PT.Quantity);

                if SalesShipmentLine_LT."BET FN Quantity In Invoice" < 0 then
                    SalesShipmentLine_LT.Validate("BET FN Quantity In Invoice", 0);

                SalesShipmentLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Update "Quantity in Invoice".
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    /// <param name="xSalesLine_PT"></param>
    procedure UpdateQuantityInInvoice(SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
    begin
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Invoice) and (SalesLine_PT."Shipment No." <> '') and (SalesLine_PT."Shipment Line No." <> 0) then begin
            SalesShipmentLine_LT.ReadIsolation := SalesShipmentLine_LT.ReadIsolation::UpdLock;

            if SalesShipmentLine_LT.Get(SalesLine_PT."Shipment No.", SalesLine_PT."Shipment Line No.") then begin
                if SalesShipmentLine_LT.Quantity < 0 then begin
                    if SalesLine_PT.Quantity > 0 then
                        SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBeNegativeErr);

                    if (SalesShipmentLine_LT.Quantity + Abs(SalesShipmentLine_LT."BET FN Quantity In Invoice" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) > 0 then
                        Error(YouCannotChargeLessThanErr, SalesShipmentLine_LT.Quantity + Abs(SalesShipmentLine_LT."BET FN Quantity In Invoice" - xSalesLine_PT.Quantity));
                end else begin
                    if SalesLine_PT.Quantity < 0 then
                        SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBePositiveErr);

                    if (SalesShipmentLine_LT.Quantity - (SalesShipmentLine_LT."BET FN Quantity In Invoice" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) < 0 then
                        Error(YouCannotChargeMoreThanErr, SalesShipmentLine_LT.Quantity - (SalesShipmentLine_LT."BET FN Quantity In Invoice" - xSalesLine_PT.Quantity));
                end;

                SalesShipmentLine_LT.Validate("BET FN Quantity In Invoice", SalesShipmentLine_LT."BET FN Quantity In Invoice" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity);
                SalesShipmentLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Reset "Quantity in Cr. Memo"
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    procedure ResetQuantityInCrMemo(SalesLine_PT: Record "Sales Line")
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Credit Memo") and (SalesLine_PT."Return Receipt No." <> '') and (SalesLine_PT."Return Receipt Line No." <> 0) then begin
            ReturnReceiptLine_LT.ReadIsolation := ReturnReceiptLine_LT.ReadIsolation::UpdLock;

            if ReturnReceiptLine_LT.Get(SalesLine_PT."Return Receipt No.", SalesLine_PT."Return Receipt Line No.") then begin
                ReturnReceiptLine_LT.Validate("BET FN Quantity In Cr Memo", ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" - SalesLine_PT.Quantity);

                if ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" < 0 then
                    ReturnReceiptLine_LT.Validate("BET FN Quantity In Cr Memo", 0);

                ReturnReceiptLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Update "Quantity in Cr. Memo"
    /// </summary>
    /// <param name="SalesLine_PT"></param>
    /// <param name="xSalesLine_PT"></param>
    procedure UpdateQuantityInCrMemo(SalesLine_PT: Record "Sales Line"; xSalesLine_PT: Record "Sales Line")
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
    begin
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Credit Memo") and (SalesLine_PT."Return Receipt No." <> '') and (SalesLine_PT."Return Receipt Line No." <> 0) then begin
            ReturnReceiptLine_LT.ReadIsolation := ReturnReceiptLine_LT.ReadIsolation::UpdLock;

            if ReturnReceiptLine_LT.Get(SalesLine_PT."Return Receipt No.", SalesLine_PT."Return Receipt Line No.") then begin
                if ReturnReceiptLine_LT.Quantity < 0 then begin
                    if SalesLine_PT.Quantity > 0 then
                        SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBeNegativeErr);

                    if (ReturnReceiptLine_LT.Quantity + Abs(ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) > 0 then
                        Error(YouCannotChargeLessThanErr, ReturnReceiptLine_LT.Quantity + Abs(ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" - xSalesLine_PT.Quantity));
                end else begin
                    if SalesLine_PT.Quantity < 0 then
                        SalesLine_PT.FieldError(SalesLine_PT.Quantity, MustBePositiveErr);

                    if (ReturnReceiptLine_LT.Quantity - (ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity)) < 0 then
                        Error(YouCannotChargeMoreThanErr, ReturnReceiptLine_LT.Quantity - (ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" - xSalesLine_PT.Quantity));
                end;

                ReturnReceiptLine_LT.Validate("BET FN Quantity In Cr Memo", ReturnReceiptLine_LT."BET FN Quantity In Cr Memo" - xSalesLine_PT.Quantity + SalesLine_PT.Quantity);
                ReturnReceiptLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Reset "Quantity in Invoice" on purchase receipt line
    /// </summary>
    /// <param name="PurchaseLine_PT"></param>
    procedure ResetQuantityInInvoice(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseReceiptLine_LT: Record "Purch. Rcpt. Line";
    begin
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice) and (PurchaseLine_PT."Receipt No." <> '') and (PurchaseLine_PT."Receipt Line No." <> 0) then begin
            PurchaseReceiptLine_LT.ReadIsolation := PurchaseReceiptLine_LT.ReadIsolation::UpdLock;

            if PurchaseReceiptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.") then begin
                PurchaseReceiptLine_LT.Validate("BET FN Quantity In Invoice", PurchaseReceiptLine_LT."BET FN Quantity In Invoice" - PurchaseLine_PT.Quantity);

                if ((PurchaseReceiptLine_LT.Quantity > 0) and (PurchaseReceiptLine_LT."BET FN Quantity In Invoice" < 0)) or ((PurchaseReceiptLine_LT.Quantity < 0) and (PurchaseReceiptLine_LT."BET FN Quantity In Invoice" > 0)) then
                    PurchaseReceiptLine_LT.Validate("BET FN Quantity In Invoice", 0);

                PurchaseReceiptLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Update "Quantity in Invoice" on purchase receipt line
    /// </summary>
    /// <param name="PurchaseLine_PT"></param>
    /// <param name="xPurchaseLine_PT"></param>
    procedure UpdateQuantityInInvoice(PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseReceiptLine_LT: Record "Purch. Rcpt. Line";
        CannotChargeLessErr: Label 'You can''t charge less than %1 units.', Comment = '%1';
        CannotChargeMoreErr: Label 'You can''t charge more than %1 units.', Comment = '%1';
    begin
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::Invoice) and (PurchaseLine_PT."Receipt No." <> '') and (PurchaseLine_PT."Receipt Line No." <> 0) then begin
            PurchaseReceiptLine_LT.ReadIsolation := PurchaseReceiptLine_LT.ReadIsolation::UpdLock;

            if PurchaseReceiptLine_LT.Get(PurchaseLine_PT."Receipt No.", PurchaseLine_PT."Receipt Line No.") then begin
                if PurchaseReceiptLine_LT.Quantity < 0 then begin
                    if PurchaseLine_PT.Quantity > 0 then
                        PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBeNegativeErr);

                    if (PurchaseReceiptLine_LT.Quantity + Abs(PurchaseReceiptLine_LT."BET FN Quantity In Invoice" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) > 0 then
                        Error(CannotChargeLessErr, PurchaseReceiptLine_LT.Quantity + Abs(PurchaseReceiptLine_LT."BET FN Quantity In Invoice" - xPurchaseLine_PT.Quantity));
                end else begin
                    if PurchaseLine_PT.Quantity < 0 then
                        PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBePositiveErr);

                    if (PurchaseReceiptLine_LT.Quantity - (PurchaseReceiptLine_LT."BET FN Quantity In Invoice" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) < 0 then
                        Error(CannotChargeMoreErr, PurchaseReceiptLine_LT.Quantity - (PurchaseReceiptLine_LT."BET FN Quantity In Invoice" - xPurchaseLine_PT.Quantity));
                end;

                PurchaseReceiptLine_LT.Validate("BET FN Quantity In Invoice", PurchaseReceiptLine_LT."BET FN Quantity In Invoice" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity);
                PurchaseReceiptLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Reset "Quantity in Cr. Memo" on return shipment line
    /// </summary>
    /// <param name="PurchaseLine_PT"></param>
    procedure ResetQuantityInCrMemo(PurchaseLine_PT: Record "Purchase Line")
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
    begin
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::"Credit Memo") and (PurchaseLine_PT."Return Shipment No." <> '') and (PurchaseLine_PT."Return Shipment Line No." <> 0) then begin
            ReturnShipmentLine_LT.ReadIsolation := ReturnShipmentLine_LT.ReadIsolation::UpdLock;

            if ReturnShipmentLine_LT.Get(PurchaseLine_PT."Return Shipment No.", PurchaseLine_PT."Return Shipment Line No.") then begin
                ReturnShipmentLine_LT.Validate("BET FN Quantity In Cr Memo", ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" - PurchaseLine_PT.Quantity);

                if ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" < 0 then
                    ReturnShipmentLine_LT.Validate("BET FN Quantity In Cr Memo", 0);

                ReturnShipmentLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Update "Quantity in Cr. Memo" on return shipment line
    /// </summary>
    /// <param name="PurchaseLine_PT"></param>
    /// <param name="xPurchaseLine_PT"></param>
    procedure UpdateQuantityInCrMemo(PurchaseLine_PT: Record "Purchase Line"; xPurchaseLine_PT: Record "Purchase Line")
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
    begin
        if (PurchaseLine_PT."Document Type" = PurchaseLine_PT."Document Type"::"Credit Memo") and (PurchaseLine_PT."Return Shipment No." <> '') and (PurchaseLine_PT."Return Shipment Line No." <> 0) then begin
            ReturnShipmentLine_LT.ReadIsolation := ReturnShipmentLine_LT.ReadIsolation::UpdLock;

            if ReturnShipmentLine_LT.Get(PurchaseLine_PT."Return Shipment No.", PurchaseLine_PT."Return Shipment Line No.") then begin
                if ReturnShipmentLine_LT.Quantity < 0 then begin
                    if PurchaseLine_PT.Quantity > 0 then
                        PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBeNegativeErr);

                    if (ReturnShipmentLine_LT.Quantity + Abs(ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) > 0 then
                        Error(YouCannotChargeLessThanErr, ReturnShipmentLine_LT.Quantity + Abs(ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" - xPurchaseLine_PT.Quantity));
                end else begin
                    if PurchaseLine_PT.Quantity < 0 then
                        PurchaseLine_PT.FieldError(PurchaseLine_PT.Quantity, MustBePositiveErr);

                    if (ReturnShipmentLine_LT.Quantity - (ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity)) < 0 then
                        Error(YouCannotChargeMoreThanErr, ReturnShipmentLine_LT.Quantity - (ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" - xPurchaseLine_PT.Quantity));
                end;

                ReturnShipmentLine_LT.Validate("BET FN Quantity In Cr Memo", ReturnShipmentLine_LT."BET FN Quantity In Cr Memo" - xPurchaseLine_PT.Quantity + PurchaseLine_PT.Quantity);
                ReturnShipmentLine_LT.Modify();
            end;
        end;
    end;

    /// <summary>
    /// Only add quantity to invoice that is not already in another invoice
    /// </summary>
    /// <param name="SalesShipmentLine"></param>
    /// <param name="SalesLine"></param>
    /// <param name="IsHandled"></param>
    procedure SetQuantityOnSalesLine(SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
        IsHandled := true;
        if (Abs(SalesShipmentLine.Quantity) - Abs(SalesShipmentLine."BET FN Quantity In Invoice")) > 0 then
            SalesLine.Validate(Quantity, SalesShipmentLine.Quantity - SalesShipmentLine."BET FN Quantity In Invoice");
    end;

    /// <summary>
    /// Only add sales line if rem. quantity to invoice is enough  
    /// </summary>
    /// <param name="SalesShipmentLine"></param>
    /// <param name="SalesLine"></param>
    /// <param name="IsHandled"></param>
    procedure CheckIfInsertSalesLine(var SalesShipmentLine: Record "Sales Shipment Line"; var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin

        if (Abs(SalesShipmentLine.Quantity) - Abs(SalesShipmentLine."BET FN Quantity In Invoice")) > 0 then
            IsHandled := false
        else
            IsHandled := true; // skip line
    end;

    /// <summary>
    /// Übernommen aus TAB6651 "Return Shipment Line" InsertInvLineFromRetShptLine().
    /// </summary>
    /// <param name="ReturnShipmentLine_PT"></param>
    /// <param name="PurchaseLine_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure CalcQtyForInvoiceLince(var ReturnShipmentLine_PT: Record "Return Shipment Line"; var PurchaseLine_PT: Record "Purchase Line"; var IsHandled_P: Boolean)
    begin
        if (Abs(ReturnShipmentLine_PT.Quantity) - Abs(ReturnShipmentLine_PT."BET FN Quantity In Cr Memo")) > 0 then begin
            PurchaseLine_PT.Validate(Quantity, ReturnShipmentLine_PT.Quantity - ReturnShipmentLine_PT."BET FN Quantity In Cr Memo");
            IsHandled_P := true;
        end;
    end;

    /// <summary>
    /// Übernommen aus TAB6651 "Return Shipment Line" InsertInvLineFromRetShptLine().
    /// </summary>
    /// <param name="PurchLine_PT"></param>
    /// <param name="PurchOrderLine_PT"></param>
    /// <param name="ReturnShipmentLine_PT"></param>
    /// <param name="IsHandled_P"></param>
    procedure CheckIfInvoiceLineShouldBeInserted(var PurchLine_PT: Record "Purchase Line"; var PurchOrderLine_PT: Record "Purchase Line"; var ReturnShipmentLine_PT: Record "Return Shipment Line"; var IsHandled_P: Boolean)
    begin
        if (Abs(ReturnShipmentLine_PT.Quantity) - Abs(ReturnShipmentLine_PT."BET FN Quantity In Cr Memo")) > 0 then
            IsHandled_P := false
        else
            IsHandled_P := true // skip line
    end;

    /// <summary>
    /// Bei direkter Einkaufssgutschriftsbuchung ohne Lieferbezug auch Quantity in Cr. Memo füllen
    /// </summary>
    /// <param name="PurchRcptLine"></param>
    /// <param name="PurchaseLine"></param>
    procedure SetQtyInInvoice(var PurchRcptLine: Record "Purch. Rcpt. Line"; PurchaseLine: Record "Purchase Line")
    begin
        case PurchaseLine."Document Type" of
            PurchaseLine."Document Type"::"Credit Memo":
                begin
                    PurchRcptLine."BET FN Quantity In Invoice" := PurchRcptLine."Quantity Invoiced";
                    PurchRcptLine."BET FN Complete In Invoice" := PurchRcptLine."BET FN Quantity In Invoice" = PurchRcptLine.Quantity;
                end;
        end;
    end;

    /// <summary>
    /// Bei direkter Fakturierung und Lieferung einer EK-Reklamation auch Quantity in Cr. Memo füllen.
    /// </summary>
    /// <param name="PurchRcptLine"></param>
    procedure SetQtyInInvoiceForReceiveAndInvoice(var PurchRcptLine: Record "Purch. Rcpt. Line")
    begin
        PurchRcptLine."BET FN Quantity In Invoice" := PurchRcptLine."Quantity Invoiced";
        PurchRcptLine."BET FN Complete In Invoice" := PurchRcptLine."BET FN Quantity In Invoice" = PurchRcptLine.Quantity;
    end;

    /// <summary>
    /// Bei direkter Einkaufssgutschriftsbuchung ohne Lieferbezug auch Quantity in Cr. Memo füllen.
    /// </summary>
    /// <param name="ReturnShipmentLine"></param>
    /// <param name="PurchaseLine"></param>
    procedure SetQtyInCrMemoFields(var ReturnShipmentLine: Record "Return Shipment Line"; PurchaseLine: Record "Purchase Line")
    begin
        case PurchaseLine."Document Type" of
            PurchaseLine."Document Type"::"Credit Memo":
                begin
                    ReturnShipmentLine."BET FN Quantity In Cr Memo" := ReturnShipmentLine."Quantity Invoiced";
                    ReturnShipmentLine."BET FN Complete In Cr Memo" := ReturnShipmentLine."BET FN Quantity In Cr Memo" = ReturnShipmentLine.Quantity;
                end;
        end;
    end;

    /// <summary>
    /// Bei direkter Fakturierung und Lieferung einer EK-Reklamation auch Quantity in Cr. Memo füllen.
    /// </summary>
    /// <param name="ReturnShipmentLine"></param>
    procedure SetQtyInCrMemoFieldsForShipAndInvoice(var ReturnShipmentLine: Record "Return Shipment Line")
    begin
        ReturnShipmentLine."BET FN Quantity In Cr Memo" := ReturnShipmentLine."Quantity Invoiced";
        ReturnShipmentLine."BET FN Complete In Cr Memo" := ReturnShipmentLine."BET FN Quantity In Cr Memo" = ReturnShipmentLine.Quantity;
    end;

}
