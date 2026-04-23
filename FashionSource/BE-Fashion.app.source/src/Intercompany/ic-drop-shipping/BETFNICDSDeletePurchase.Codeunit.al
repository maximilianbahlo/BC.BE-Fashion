codeunit 5079375 "BET FN ICDS Delete Purchase"
{
    Access = Public;
    SingleInstance = true;
    Permissions = tabledata "Purchase Header" = rid,
                      tabledata "Sales Line" = r,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Warehouse Shipment Line" = r;

    procedure SetPurchaseDocsToDelete(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"] then
            if BETFNICDropShippingMgt.IsFNICDropShipping(SalesHeader."Location Code") and SalesHeader."BET FN IC Drop Shipping" then begin
                CheckICSalesDocCanBeDeleted(SalesHeader);
                TempPurchaseHeader.Reset();
                TempPurchaseHeader.DeleteAll(false);

                SalesLine.Reset();
                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader."No.");
                if SalesLine.FindSet(false) then
                    repeat
                        if SalesLine."Purchase Order No." <> '' then
                            if not TempPurchaseHeader.Get(TempPurchaseHeader."Document Type"::Order, SalesLine."Purchase Order No.") then begin
                                TempPurchaseHeader.Init();
                                TempPurchaseHeader."Document Type" := TempPurchaseHeader."Document Type"::Order;
                                TempPurchaseHeader."No." := SalesLine."Purchase Order No.";
                                TempPurchaseHeader.Insert();
                            end;

                        if SalesLine."BET FN Purch. Return O. No." <> '' then
                            if not TempPurchaseHeader.Get(TempPurchaseHeader."Document Type"::"Return Order", SalesLine."BET FN Purch. Return O. No.") then begin
                                TempPurchaseHeader.Init();
                                TempPurchaseHeader."Document Type" := TempPurchaseHeader."Document Type"::"Return Order";
                                TempPurchaseHeader."No." := SalesLine."BET FN Purch. Return O. No.";
                                TempPurchaseHeader.Insert();
                            end;
                    until SalesLine.Next() = 0;
            end;

    end;

    local procedure CheckICSalesDocCanBeDeleted(SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        ShippedNotInvoicedErr: Label 'You can not delete sales document %1. The corresponding sales document %2 in company %3 is not fully invoiced.', Comment = '%1 Sales Doc. No., %2 IC Sales Doc. No., %3 Company Name';
        WhseReceiptExistsErr: Label 'You can not delete sales return order %1. The receiving process in company %2 is in progress.', Comment = '%1 Sales Return Order No., %2 Company Name';
        WhseShipmentExistsErr: Label 'You can not delete sales order %1. The shipping process in company %2 is in progress.', Comment = '%1 Sales Order No., %2 Company Name';
    begin
        SalesLine.Reset();
        SalesLine.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."BET FN ICDS Sales Doc. No.");
        if SalesLine.FindSet(false) then
            repeat
                case SalesHeader."Document Type" of
                    SalesHeader."Document Type"::Order:
                        if SalesLine."Qty. Shipped Not Invoiced" > 0 then
                            Error(ShippedNotInvoicedErr, SalesHeader."No.", SalesHeader."BET FN ICDS Sales Doc. No.", SalesHeader."BET FN ICDS Company Name");
                    SalesHeader."Document Type"::"Return Order":
                        if SalesLine."Return Qty. Rcd. Not Invd." > 0 then
                            Error(ShippedNotInvoicedErr, SalesHeader."No.", SalesHeader."BET FN ICDS Sales Doc. No.", SalesHeader."BET FN ICDS Company Name");
                end;
            until SalesLine.Next() = 0;

        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                begin
                    WarehouseShipmentLine.Reset();
                    WarehouseShipmentLine.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                    WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
                    WarehouseShipmentLine.SetRange("Source Subtype", SalesHeader."Document Type");
                    WarehouseShipmentLine.SetRange("Source No.", SalesHeader."BET FN ICDS Sales Doc. No.");
                    if not WarehouseShipmentLine.IsEmpty() then
                        Error(WhseShipmentExistsErr, SalesHeader."No.", SalesHeader."BET FN ICDS Company Name");
                end;
            SalesHeader."Document Type"::"Return Order":
                begin
                    WarehouseReceiptLine.Reset();
                    WarehouseReceiptLine.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                    WarehouseReceiptLine.SetRange("Source Type", Database::"Sales Line");
                    WarehouseReceiptLine.SetRange("Source Subtype", SalesHeader."Document Type");
                    WarehouseReceiptLine.SetRange("Source No.", SalesHeader."BET FN ICDS Sales Doc. No.");
                    if not WarehouseReceiptLine.IsEmpty() then
                        Error(WhseReceiptExistsErr, SalesHeader."No.", SalesHeader."BET FN ICDS Company Name");
                end;
        end;
    end;

    procedure DeletePurchaseDocuments(SalesHeader: Record "Sales Header")
    var
        PurchaseHeader: Record "Purchase Header";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"] then
            if BETFNICDropShippingMgt.IsFNICDropShipping(SalesHeader."Location Code") and SalesHeader."BET FN IC Drop Shipping" then begin
                TempPurchaseHeader.Reset();
                if TempPurchaseHeader.FindSet(false) then
                    repeat
                        PurchaseHeader.Get(TempPurchaseHeader."Document Type", TempPurchaseHeader."No.");
                        PurchaseHeader.Delete(true);
                    until TempPurchaseHeader.Next() = 0;
            end;
    end;

    var
        TempPurchaseHeader: Record "Purchase Header" temporary;
}