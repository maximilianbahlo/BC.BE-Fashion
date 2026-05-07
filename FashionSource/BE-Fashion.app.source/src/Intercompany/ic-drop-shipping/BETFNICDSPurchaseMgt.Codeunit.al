codeunit 5079371 "BET FN ICDS Purchase Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r,
                      tabledata "BET FN Purchase Cancel Entry" = rid,
                      tabledata "BET FN Sales Cancel Entry" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = rmi,
                      tabledata "Purchase Line" = rmi,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = rm;

    procedure SynchICDropShippingPurchase(SalesHeader: Record "Sales Header")
    var
        PurchaseHeader: Record "Purchase Header";
        SalesLine: Record "Sales Line";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        PurchGetDropShpt: Codeunit "Purch.-Get Drop Shpt.";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        ModifyLine: Boolean;
        RunDropShipment: Boolean;
        IsHandled: Boolean;
    begin
        OnBeforeSynchICDropShippingPurchase(SalesHeader, IsHandled);
        if IsHandled then
            exit;

        if not (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) then
            exit;

        if BETFNICDropShippingMgt.IsFNICDropShipping(SalesHeader."Location Code") and SalesHeader."BET FN IC Drop Shipping" then begin
            SalesLine.Reset();
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            case SalesHeader."Document Type" of
                SalesHeader."Document Type"::Order:
                    begin
                        SalesLine.SetRange("Drop Shipment", true);
                        SalesLine.SetFilter("Purchase Order No.", '<>%1', '');
                    end;
                SalesHeader."Document Type"::"Return Order":
                    SalesLine.SetFilter("BET FN Purch. Return O. No.", '<>%1', '');
            end;
            if SalesLine.FindFirst() then
                case SalesHeader."Document Type" of
                    SalesHeader."Document Type"::Order:
                        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, SalesLine."Purchase Order No.");
                    SalesHeader."Document Type"::"Return Order":
                        PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", SalesLine."BET FN Purch. Return O. No.");
                end
            else
                CreatePurchaseHeaderForICDropShipping(PurchaseHeader, SalesHeader);

            CheckModifiedDataInSalesOrder(SalesHeader, RunDropShipment, ModifyLine);

            if RunDropShipment or ModifyLine then begin
                if PurchaseHeader.Status <> PurchaseHeader.Status::Open then begin
                    PurchaseHeader."BET FN Reopen Sales Document" := true;
                    ReleasePurchaseDocument.PerformManualReopen(PurchaseHeader);  // Manual to check for IC Transactions
                end;

                if RunDropShipment then
                    case SalesHeader."Document Type" of
                        SalesHeader."Document Type"::Order:
                            begin
                                Clear(PurchGetDropShpt);
                                PurchGetDropShpt.Run(PurchaseHeader);
                            end;
                        SalesHeader."Document Type"::"Return Order":
                            CreatePurchReturnOrderLineFromSalesReturnOrderLine(PurchaseHeader, SalesHeader);
                    end;

                if ModifyLine then
                    ModifyPurchLineFromSalesLine(PurchaseHeader);
            end;

            Clear(ReleasePurchaseDocument);
            ReleasePurchaseDocument.PerformManualRelease(PurchaseHeader);  // Manual to create IC Transactions
        end;
    end;

    local procedure CreatePurchaseHeaderForICDropShipping(var PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header")
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        VendorNo: Code[20];
        OrderTypeVariable: Code[10];
        IsHandled: Boolean;
    begin
        BETFNIntercompanySetup.Get();

        VendorNo := GetVendorNo(BETFNIntercompanySetup, SalesHeader);
        OrderTypeVariable := GetOrderTypeVariable(BETFNIntercompanySetup, SalesHeader);

        PurchaseHeader.Init();
        case SalesHeader."Document Type" of
            SalesHeader."Document Type"::Order:
                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::Order;
            SalesHeader."Document Type"::"Return Order":
                PurchaseHeader."Document Type" := PurchaseHeader."Document Type"::"Return Order";
        end;

        PurchaseHeader."No." := '';
        PurchaseHeader.Insert(true);

        OnCreatePurchaseHeader(PurchaseHeader, SalesHeader, IsHandled);
        if not IsHandled then begin
            PurchaseHeader.Validate("Buy-from Vendor No.", VendorNo);
            PurchaseHeader.Validate("BET FN Order Type Variable", OrderTypeVariable);
            PurchaseHeader.Validate("Location Code", SalesHeader."Location Code");
            if SalesHeader."Document Type" = SalesHeader."Document Type"::Order then begin
                PurchaseHeader.Validate("Expected Receipt Date", SalesHeader."Shipment Date");
                PurchaseHeader.Validate("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
                PurchaseHeader.Validate("Ship-to Code", SalesHeader."Ship-to Code");
            end;
        end;

        PurchaseHeader."BET FN Source Type" := Database::"Sales Header";
        PurchaseHeader."BET FN Source Subtype" := SalesHeader."Document Type".AsInteger();
        PurchaseHeader."BET FN Source No" := SalesHeader."No.";
        PurchaseHeader."BET FN IC Drop Shipping" := true;
        OnBeforeModifyNewPurchaseHeader(PurchaseHeader, SalesHeader);
        PurchaseHeader.Modify(true);
    end;


    /// <summary>
    /// Retrieves the vendor number from the Intercompany Setup for IC Drop Shipping purchase orders.
    /// </summary>
    /// <param name="BETFNIntercompanySetup">The Intercompany Setup record containing the vendor configuration.</param>
    /// <param name="SalesHeader">Sales header used as context for vendor selection.</param>
    /// <returns>The vendor number configured for IC Drop Shipping. Raises an error if not configured.</returns>
    /// <remarks>
    /// This procedure provides an extension point through the OnBeforeGetVendorNo event, allowing customization
    /// of vendor selection logic. If no custom logic is provided via the event, the procedure validates that
    /// the Vendor No field is populated in the setup and returns its value.
    /// </remarks>
    local procedure GetVendorNo(BETFNIntercompanySetup: Record "BET FN Intercompany Setup"; SalesHeader: Record "Sales Header"): Code[20]
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        VendorNo: Code[20];
        IsHandled: Boolean;
    begin

        OnBeforeGetVendorNo(BETFNIntercompanySetup, SalesHeader, VendorNo, IsHandled);
        if IsHandled then
            exit(VendorNo);

        if BETFNIntercompanySetup."Vendor No" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Intercompany Setup", BETFNIntercompanySetup.FieldNo("Vendor No"));

        exit(BETFNIntercompanySetup."Vendor No");
    end;

    /// <summary>
    /// Retrieves the purchase order type variable from the Intercompany Setup for IC Drop Shipping purchase orders.
    /// </summary>
    /// <param name="BETFNIntercompanySetup">The Intercompany Setup record containing the purchase order type configuration.</param>
    /// <param name="SalesHeader">Sales header used as context for order type selection.</param>
    /// <returns>The purchase order type variable configured for IC Drop Shipping. Raises an error if not configured.</returns>
    /// <remarks>
    /// This procedure provides an extension point through the OnBeforeGetOrderTypeVariable event, allowing
    /// customization of order type selection logic. If no custom logic is provided via the event, the procedure
    /// validates that the Purchase Order Type Var field is populated in the setup and returns its value.
    /// </remarks>
    local procedure GetOrderTypeVariable(BETFNIntercompanySetup: Record "BET FN Intercompany Setup"; SalesHeader: Record "Sales Header"): Code[10]
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        OrderTypeVariable: Code[10];
        IsHandled: Boolean;
    begin

#pragma warning disable AL0432
#pragma warning disable AA0248
#pragma warning disable AA0139
        OnBeforeGetOrderTypeVariable(BETFNIntercompanySetup, SalesHeader, OrderTypeVariable, IsHandled);
#pragma warning restore AA0139
#pragma warning restore AA0248
#pragma warning restore AL0432
        OnBeforeGetPurchaseOrderTypeVariable(BETFNIntercompanySetup, SalesHeader, OrderTypeVariable, IsHandled);
        if IsHandled then
            exit(OrderTypeVariable);

        if BETFNIntercompanySetup."Purchase Order Type Var" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Intercompany Setup", BETFNIntercompanySetup.FieldNo("Purchase Order Type Var"));

        exit(BETFNIntercompanySetup."Purchase Order Type Var");
    end;

    local procedure CheckModifiedDataInSalesOrder(SalesHeader: Record "Sales Header"; var RunDropShipment: Boolean; var ModifyLine: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
    begin
        Clear(RunDropShipment);
        Clear(ModifyLine);

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesHeader."Document Type" = SalesHeader."Document Type"::Order then
            SalesLine.SetRange("Drop Shipment", true);
        if SalesLine.FindSet(false) then
            repeat
                if ((SalesLine."Document Type" = SalesLine."Document Type"::Order) and (SalesLine."Purchase Order No." = '')) or
                    ((SalesLine."Document Type" = SalesLine."Document Type"::"Return Order") and (SalesLine."BET FN Purch. Return O. No." = ''))
                then
                    RunDropShipment := true
                else
                    case SalesHeader."Document Type" of
                        SalesHeader."Document Type"::Order:
                            begin
                                PurchaseLine.Get(PurchaseLine."Document Type"::Order, SalesLine."Purchase Order No.", SalesLine."Purch. Order Line No.");
                                if (SalesLine.Quantity <> PurchaseLine.Quantity) or
                                   (SalesLine."Shipment Date" <> PurchaseLine."Expected Receipt Date")
                                then
                                    ModifyLine := true;
                            end;
                        SalesHeader."Document Type"::"Return Order":
                            begin
                                PurchaseLine.Get(PurchaseLine."Document Type"::"Return Order", SalesLine."BET FN Purch. Return O. No.", SalesLine."BET FN Purch. Return O. L. No.");
                                if (SalesLine.Quantity <> PurchaseLine.Quantity) or
                                   (SalesLine."Return Reason Code" <> PurchaseLine."Return Reason Code")
                                then
                                    ModifyLine := true;
                            end;
                    end;
            until SalesLine.Next() = 0;

        OnAfterCheckModifySalesOrder(SalesHeader, RunDropShipment, ModifyLine);
    end;

    local procedure ModifyPurchLineFromSalesLine(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet(true) then
            repeat
                case PurchaseHeader."Document Type" of
                    PurchaseHeader."Document Type"::Order:
                        begin
                            SalesLine.Get(SalesLine."Document Type"::Order, PurchaseLine."Sales Order No.", PurchaseLine."Sales Order Line No.");
                            if PurchaseLine.Quantity <> SalesLine.Quantity then begin
                                PurchaseLine.Validate(Quantity, SalesLine.Quantity);
                                if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                                    PurchaseLine."BET FN Canceled" := SalesLine."BET FN Canceled";
                                    PurchaseLine."BET FN Cancel Date" := SalesLine."BET FN Cancel Date";
                                    PurchaseLine."BET FN Canceled Quantity" := SalesLine."BET FN Canceled Quantity";
                                    PurchaseLine."BET FN Cancel Reason Code" := SalesLine."BET FN Cancel Reason Code";
                                end else begin
                                    PurchaseLine."BET FN Quantity Canceled" := SalesLine."BET FN Quantity Canceled";

                                    BETFNSalesCancelEntry.Reset();
                                    BETFNSalesCancelEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.");
                                    BETFNSalesCancelEntry.SetRange("Document Type", SalesLine."Document Type");
                                    BETFNSalesCancelEntry.SetRange("Document No.", SalesLine."Document No.");
                                    BETFNSalesCancelEntry.SetRange("Document Line No.", SalesLine."Line No.");
                                    if BETFNSalesCancelEntry.Find('-') then begin
                                        BETFNPurchaseCancelEntry.Reset();
                                        BETFNPurchaseCancelEntry.SetRange("Document Type", PurchaseLine."Document Type");
                                        BETFNPurchaseCancelEntry.SetRange("Document No.", PurchaseLine."Document No.");
                                        BETFNPurchaseCancelEntry.SetRange("Document Line No.", PurchaseLine."Line No.");
                                        if not BETFNPurchaseCancelEntry.IsEmpty() then
                                            BETFNPurchaseCancelEntry.DeleteAll();

                                        repeat
                                            BETFNPurchaseCancelEntry.Init();
#pragma warning disable PC0020
                                            BETFNPurchaseCancelEntry.TransferFields(BETFNSalesCancelEntry);
#pragma warning restore PC0020
                                            BETFNPurchaseCancelEntry."Entry No." := 0;
                                            BETFNPurchaseCancelEntry."Document Type" := PurchaseLine."Document Type";
                                            BETFNPurchaseCancelEntry."Document No." := PurchaseLine."Document No.";
                                            BETFNPurchaseCancelEntry."Document Line No." := PurchaseLine."Line No.";
                                            BETFNPurchaseCancelEntry.Insert();
                                        until BETFNSalesCancelEntry.Next() = 0;

                                        BETFNPurchaseLineFunctions.UpdateCanceledAmounts(PurchaseLine);
                                    end;
                                end;

                            end;

                            if PurchaseLine."Expected Receipt Date" <> SalesLine."Shipment Date" then
                                PurchaseLine.Validate("Expected Receipt Date", SalesLine."Shipment Date");
                        end;
                    PurchaseHeader."Document Type"::"Return Order":
                        begin
                            SalesLine.Get(SalesLine."Document Type"::"Return Order", PurchaseLine."BET FN Sales Return O. No.", PurchaseLine."BET FN Sales Return O. L. No.");
                            if PurchaseLine.Quantity <> SalesLine.Quantity then
                                PurchaseLine.Validate(Quantity, SalesLine.Quantity);

                            if PurchaseLine."Return Reason Code" <> SalesLine."Return Reason Code" then
                                PurchaseLine.Validate("Return Reason Code", SalesLine."Return Reason Code");
                        end;
                end;

                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;
    end;

    procedure SetSalesHeaderForDropShipmentSelection(var
                                                         PurchaseHeader: Record "Purchase Header";

    var
        SalesHeader: Record "Sales Header";

    var
        IsHandled: Boolean)
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        Location: Record Location;
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if Location.Get(PurchaseHeader."Location Code") and Location."BET FN IC Drop Shipping" then
                if SalesHeader.Get(Enum::"Sales Document Type".FromInteger(PurchaseHeader."BET FN Source Subtype"), PurchaseHeader."BET FN Source No") then
                    IsHandled := true;
    end;

    procedure CheckSalesLineForICDropShippingException(var SalesLine: Record "Sales Line"; var IsHandled: Boolean; xSalesLine: Record "Sales Line")
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if BETFNICDropShippingMgt.IsFNICDropShipping(SalesLine."Location Code") then
            if (SalesLine."Purch. Order Line No." <> 0) and (SalesLine.Quantity <> xSalesLine.Quantity) then
                IsHandled := true;
    end;

    procedure CheckPurchaseLineForICDropShippingException(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseLine."Location Code") then
            if PurchaseLine."Drop Shipment" and (PurchaseLine.Quantity <> xPurchaseLine.Quantity) then
                IsHandled := true;
    end;

    procedure CheckAllowPurchaseManualReOpen(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
        PurchaseReOpenErr: Label 'You can not modify this document because it belongs to an intercompany drop shipping process. Modifications are only possible in sales document %1.', Comment = '%1 Sales Document No.';
    begin
        if PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Order, PurchaseHeader."Document Type"::"Return Order"] then
            if PurchaseHeader."BET FN IC Drop Shipping" then
                if not PurchaseHeader."BET FN Reopen Sales Document" then begin
                    PurchaseLine.Reset();
                    PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                    PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                    PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                    if PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::Order then
                        PurchaseLine.SetRange("Drop Shipment", true);
                    PurchaseLine.FindFirst();
                    Error(PurchaseReOpenErr, PurchaseLine."Sales Order No.");
                end else
                    PurchaseHeader."BET FN Reopen Sales Document" := false;
    end;

    procedure CheckAllowRelease(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseHeader."Location Code") then
            if PurchaseLine.IsEmpty() then begin
                PurchaseLine.SetRange(Quantity);
                if not PurchaseLine.IsEmpty() then
                    IsHandled := true;
                PurchaseLine.SetFilter(Quantity, '<>0');
            end;
    end;

    procedure CheckCalcPurchDisc(PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        PurchaseLine: Record "Purchase Line";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if PurchaseHeader."Document Type" in [PurchaseHeader."Document Type"::Order, PurchaseHeader."Document Type"::"Return Order"] then
            if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseHeader."Location Code") then begin
                PurchaseLine.Reset();
                PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                PurchaseLine.SetFilter(Type, '>%1', 0);
                PurchaseLine.SetFilter(Quantity, '<>%1', 0);
                if PurchaseLine.IsEmpty() then
                    IsHandled := true;
            end;
    end;

    procedure CheckPriceCalcOptionsForICDropShipping(var PurchaseLine: Record "Purchase Line"; SalesLine: Record "Sales Line")
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseLine."Location Code") then begin
            BETFNIntercompanySetup.Get();
            case BETFNIntercompanySetup."Price Calc. Options" of
                BETFNIntercompanySetup."Price Calc. Options"::Default:
                    exit;
                BETFNIntercompanySetup."Price Calc. Options"::Reduction:
                    CalcPriceByReduction(PurchaseLine, SalesLine, BETFNIntercompanySetup);
                BETFNIntercompanySetup."Price Calc. Options"::Others:
                    OnPriceCalcOptionOthers(PurchaseLine, SalesLine);
            end;
        end;
    end;

    local procedure CalcPriceByReduction(var PurchaseLine: Record "Purchase Line"; SalesLine: Record "Sales Line"; BETFNIntercompanySetup: Record "BET FN Intercompany Setup")
    var
        DirectUnitCost: Decimal;
        TargetSalesPrice: Decimal;
    begin
        BETFNIntercompanySetup.TestField(Reduction);

        if SalesLine.Quantity <> 0 then
            TargetSalesPrice := SalesLine."Line Amount" / Abs(SalesLine.Quantity)
        else
            TargetSalesPrice := 0;

        DirectUnitCost := Round(TargetSalesPrice - (TargetSalesPrice / 100 * BETFNIntercompanySetup.Reduction), 0.01);
        PurchaseLine.Validate("Direct Unit Cost", DirectUnitCost);
    end;

    local procedure CreatePurchReturnOrderLineFromSalesReturnOrderLine(PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header")
    var
        PurchaseLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        CopyDocumentMgt: Codeunit "Copy Document Mgt.";
        ItemTrackingManagement: Codeunit "Item Tracking Management";
        PurchGetDropShpt: Codeunit "Purch.-Get Drop Shpt.";
        NextLineNo: Integer;
    begin
        Clear(NextLineNo);
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindLast() then
            NextLineNo := 10000;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter("Outstanding Quantity", '<>0');
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("No.", '<>%1', '');
        SalesLine.SetRange("BET FN Purch. Return O. L. No.", 0);
        if SalesLine.FindSet(true) then
            repeat
                PurchaseLine.Reset();
                PurchaseLine.Init();
                PurchaseLine."Document Type" := PurchaseLine."Document Type"::"Return Order";
                PurchaseLine."Document No." := PurchaseHeader."No.";
                NextLineNo += 10000;
                PurchaseLine."Line No." := NextLineNo;
                CopyDocumentMgt.TransfldsFromSalesToPurchLine(SalesLine, PurchaseLine);
                PurchGetDropShpt.GetDescription(PurchaseLine, SalesLine);
                PurchaseLine."BET FN Sales Return O. No." := SalesLine."Document No.";
                PurchaseLine."BET FN Sales Return O. L. No." := SalesLine."Line No.";
                PurchaseLine."Purchasing Code" := SalesLine."Purchasing Code";
                PurchaseLine.Validate("Unit Cost (LCY)", SalesLine."Unit Cost (LCY)");
                CheckPriceCalcOptionsForICDropShipping(PurchaseLine, SalesLine);
                PurchaseLine.Insert();

                SalesLine2.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                SalesLine2."BET FN Purch. Return O. No." := PurchaseLine."Document No.";
                SalesLine2."BET FN Purch. Return O. L. No." := PurchaseLine."Line No.";
                SalesLine2.Modify();

                ItemTrackingManagement.CopyItemTracking(SalesLine.RowID1(), PurchaseLine.RowID1(), true);
            until SalesLine.Next() = 0
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckModifySalesOrder(SalesHeader: Record "Sales Header"; var RunDropShipment: Boolean; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPriceCalcOptionOthers(var PurchaseLine: Record "Purchase Line"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyNewPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseHeader(var PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSynchICDropShippingPurchase(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetVendorNo(BETFNIntercompanySetup: Record "BET FN Intercompany Setup"; SalesHeader: Record "Sales Header"; var VendorNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#48425 Pending removal - Length parameter needs to be adjusted (29.5)', '27.5')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetOrderTypeVariable(BETFNIntercompanySetup: Record "BET FN Intercompany Setup"; SalesHeader: Record "Sales Header"; var OrderTypeVariable: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchaseOrderTypeVariable(BETFNIntercompanySetup: Record "BET FN Intercompany Setup"; SalesHeader: Record "Sales Header"; var OrderTypeVariable: Code[10]; var IsHandled: Boolean)
    begin
    end;
}