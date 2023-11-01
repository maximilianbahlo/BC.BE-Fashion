codeunit 5079374 "BET FN ICDS Shipment Mgt."
{
    procedure TestStatusReleasedForICDS(SalesLine: Record "Sales Line")
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if SalesLine."Document Type" = SalesLine."Document Type"::Order then
            if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
                if (SalesLine."BET FN ICDS Sales Doc. No." <> '') and not BETFNICDropShippingMgt.IsFNICDropShipping(SalesLine."Location Code") then
                    SalesLine.TestField("BET FN Status", SalesLine."BET FN Status"::Released);
    end;

    procedure SetFinalCustomerForICDSSalesOrder(var BETFNPickgPrpslPreselDtl: Record "BET FN Pickg Prpsl Presel Dtl"; SalesLine: Record "Sales Line"; var DecBuffer: Decimal)
    var
        SalesHeader: Record "Sales Header";
        SalesLine2: Record "Sales Line";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.") and SalesHeader."BET FN IC Drop Shipping" and (SalesHeader."BET FN Final Customer No." <> '') then begin
                SalesLine2.Reset();
                SalesLine2.ChangeCompany(SalesLine."BET FN ICDS Company Name");
                SalesLine2.Get(SalesLine2."Document Type"::Order, SalesLine."BET FN ICDS Sales Doc. No.", SalesLine."BET FN ICDS Sales Doc. L. No.");
                BETFNPickgPrpslPreselDtl."Sell-to Customer No." := SalesHeader."BET FN Final Customer No.";
                DecBuffer := Round(SalesLine2."BET FN Amount LCY" / SalesLine.Quantity);
            end;
    end;

    procedure SetFinalCustomerInPstdWhseShptPrint(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var DestinationNo: Code[20]): Boolean
    var
        SalesHeader: Record "Sales Header";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if SalesHeader.Get(PostedWhseShipmentHeader."BET FN Source Subtype", PostedWhseShipmentHeader."BET FN Source No") and SalesHeader."BET FN IC Drop Shipping" and
               (SalesHeader."BET FN Final Customer No." <> '')
            then begin
                DestinationNo := SalesHeader."BET FN Final Customer No.";
                exit(true);
            end;
        exit(false);
    end;

    procedure SetFinalCustomerNoInPackageLabel(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var CustomerNo: Code[20]; var CustomerName: Text[50])
    var
        Customer: Record Customer;
        SalesHeader: Record "Sales Header";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if WarehouseShipmentHeader."BET FN Destination Type" = WarehouseShipmentHeader."BET FN Destination Type"::Customer then
            if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
                if SalesHeader.Get(WarehouseShipmentHeader."BET FN Source Subtype", WarehouseShipmentHeader."BET FN Source No") and SalesHeader."BET FN IC Drop Shipping" and
                   (SalesHeader."BET FN Final Customer No." <> '')
                then begin
                    Customer.Reset();
                    Customer.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                    Customer.Get(SalesHeader."BET FN Final Customer No.");
                    CustomerNo := Customer."No.";
                    CustomerName := CopyStr(Customer.Name, 1, 50);
                end;
    end;
}