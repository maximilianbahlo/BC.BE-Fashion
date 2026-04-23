codeunit 5079373 "BET FN ICDS Sales Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Intercompany Setup" = r,
                      tabledata "BET FN Picking Proposal Line" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = rm,
                      tabledata "Sales Comment Line" = rmid,
                      tabledata "Sales Header" = rm,
                      tabledata "Sales Line" = rm,
                      tabledata "Warehouse Receipt Line" = r,
                      tabledata "Warehouse Shipment Line" = r;

    procedure CallSetSalesHeaderFieldsFromSourceSalesHeader(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header")
    var
        ModifySalesHeader: Boolean;
    begin
        SetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader, PurchaseHeader, ModifySalesHeader);
    end;

    procedure SetSalesHeaderFieldsFromSourceSalesHeader(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header"; var ModifySalesHeader: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        SalesHeader2: Record "Sales Header";
        IsHandled: Boolean;
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) and PurchaseHeader."BET FN IC Drop Shipping" then begin
                OnBeforeSetLocation(SalesHeader, PurchaseHeader, IsHandled);
                if not IsHandled then begin
                    BETFNFashionSetup.Get();
                    BETFNFashionSetup.TestField("Central Warehouse Whole Sale");
                    if SalesHeader."Location Code" <> BETFNFashionSetup."Central Warehouse Whole Sale" then
                        SalesHeader.Validate("Location Code", BETFNFashionSetup."Central Warehouse Whole Sale");
                end;

                SalesHeader2.Reset();
                SalesHeader2.ChangeCompany(SalesHeader."BET FN Intercompany Source Co");
                SalesHeader2.Get(Enum::"Sales Document Type".FromInteger(PurchaseHeader."BET FN Source Subtype"), PurchaseHeader."BET FN Source No");

                SalesHeader."External Document No." := SalesHeader2."External Document No.";
                SalesHeader."Order Date" := SalesHeader2."Order Date";
                SalesHeader."Shipment Date" := SalesHeader2."Shipment Date";
                SalesHeader."BET FN Order Type Variable" := SalesHeader2."BET FN Order Type Variable";
                SalesHeader."Shipment Method Code" := SalesHeader2."Shipment Method Code";
                SalesHeader."Shipping Agent Code" := SalesHeader2."Shipping Agent Code";
                SalesHeader."Shipping Agent Service Code" := SalesHeader2."Shipping Agent Service Code";
                SalesHeader."Salesperson Code" := SalesHeader2."Salesperson Code";

                SalesHeader."Ship-to Name" := SalesHeader2."Ship-to Name";
                SalesHeader."Ship-to Name 2" := SalesHeader2."Ship-to Name 2";
                SalesHeader."Ship-to Address" := SalesHeader2."Ship-to Address";
                SalesHeader."Ship-to Address 2" := SalesHeader2."Ship-to Address 2";
                SalesHeader."Ship-to City" := SalesHeader2."Ship-to City";
                SalesHeader."Ship-to Contact" := SalesHeader2."Ship-to Contact";
                SalesHeader."Ship-to Post Code" := SalesHeader2."Ship-to Post Code";
                SalesHeader."Ship-to County" := SalesHeader2."Ship-to County";
                SalesHeader."Ship-to Country/Region Code" := SalesHeader2."Ship-to Country/Region Code";

                SalesHeader."BET FN IC Drop Shipping" := SalesHeader2."BET FN IC Drop Shipping";
                SalesHeader."BET FN ICDS Company Name" := SalesHeader."BET FN Intercompany Source Co";
                SalesHeader."BET FN ICDS Sales Doc. No." := SalesHeader2."No.";
                SalesHeader."BET FN Final Customer No." := SalesHeader2."Sell-to Customer No.";
                //[distribution]
                SalesHeader."BET FN Block Order" := SalesHeader2."BET FN Block Order";
                SalesHeader."BET FN Priority" := SalesHeader2."BET FN Priority";
                SalesHeader."BET FN Per Order One Whse Shpt" := SalesHeader2."BET FN Per Order One Whse Shpt";
                SalesHeader."BET FN Order Season" := SalesHeader2."BET FN Order Season";
                SalesHeader."BET FN Customer Block Rsn Code" := SalesHeader2."BET FN Customer Block Rsn Code";

                if SalesHeader2."BET FN ICDS Sales Doc. No." <> SalesHeader."No." then begin
                    SalesHeader2."BET FN ICDS Sales Doc. No." := SalesHeader."No.";
                    SalesHeader2."BET FN ICDS Company Name" := CopyStr(CompanyName(), 1, 30);
                    SalesHeader2.Modify();
                end;

                SyncSalesCommentLines(SalesHeader);
                ModifySalesHeader := true;

                OnCopySalesHeaderFields(SalesHeader, SalesHeader2);
            end;
    end;

    procedure CallSetSalesLineFieldsFromSourceSalesLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line")
    var
        ModifySalesLine: Boolean;
    begin
        SetSalesLineFieldsFromSourceSalesLine(SalesHeader, SalesLine, PurchaseLine, ModifySalesLine);
    end;

    procedure UpdateSetSalesLineFieldsFromSourceSalesLine(var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; var ModifySalesLine: Boolean)
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        SetSalesLineFieldsFromSourceSalesLine(SalesHeader, SalesLine, PurchaseLine, ModifySalesLine);
    end;

    local procedure SetSalesLineFieldsFromSourceSalesLine(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; var ModifySalesLine: Boolean)
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        SalesLine2: Record "Sales Line";
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" then
            if (SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"]) and SalesHeader."BET FN IC Drop Shipping" then begin
                SalesLine2.Reset();
                SalesLine2.ChangeCompany(SalesHeader."BET FN Intercompany Source Co");
                case SalesHeader."Document Type" of
                    SalesHeader."Document Type"::Order:
                        SalesLine2.Get(SalesHeader."Document Type", PurchaseLine."Sales Order No.", PurchaseLine."Sales Order Line No.");
                    SalesHeader."Document Type"::"Return Order":
                        SalesLine2.Get(SalesHeader."Document Type", PurchaseLine."BET FN Sales Return O. No.", PurchaseLine."BET FN Sales Return O. L. No.");
                end;

                SalesLine2."BET FN ICDS Company Name" := CopyStr(CompanyName(), 1, 30);
                SalesLine2."BET FN ICDS Sales Doc. No." := SalesLine."Document No.";
                SalesLine2."BET FN ICDS Sales Doc. L. No." := SalesLine."Line No.";
                OnSetSalesLineFieldsFromSourceSalesLineBeforeModifySalesLine2(SalesHeader, SalesLine, SalesLine2, PurchaseLine, ModifySalesLine);
                SalesLine2.Modify();

                SalesLine."BET FN ICDS Company Name" := SalesHeader."BET FN Intercompany Source Co";
                SalesLine."BET FN ICDS Sales Doc. No." := SalesLine2."Document No.";
                SalesLine."BET FN ICDS Sales Doc. L. No." := SalesLine2."Line No.";
                ModifySalesLine := true;
            end;
    end;

    local procedure SyncSalesCommentLines(SalesHeader: Record "Sales Header")
    var
        SalesCommentLine: Record "Sales Comment Line";
        SalesCommentLine2: Record "Sales Comment Line";
    begin
        SalesCommentLine2.Reset();
        SalesCommentLine2.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
        SalesCommentLine2.SetRange("Document Type", SalesHeader."Document Type");
        SalesCommentLine2.SetRange("No.", SalesHeader."BET FN ICDS Sales Doc. No.");

        if SalesCommentLine2.FindSet(false) then
            repeat
                if SalesCommentLine.Get(SalesCommentLine2."Document Type", SalesHeader."No.", SalesCommentLine2."Document Line No.", SalesCommentLine2."Line No.") then begin
                    if SalesCommentLine2.Comment <> SalesCommentLine.Comment then begin
                        SalesCommentLine.Comment := SalesCommentLine2.Comment;
                        SalesCommentLine.Modify();
                    end;
                end else begin
                    SalesCommentLine.Init();
                    SalesCommentLine := SalesCommentLine2;
                    SalesCommentLine."No." := SalesHeader."No.";
                    SalesCommentLine.Insert();
                end;
            until SalesCommentLine2.Next() = 0;

        SalesCommentLine.Reset();
        SalesCommentLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesCommentLine.SetRange("No.", SalesHeader."No.");
        if SalesCommentLine.FindSet(true) then
            repeat
                SalesCommentLine2.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                if not SalesCommentLine2.Get(SalesCommentLine."Document Type", SalesHeader."BET FN ICDS Sales Doc. No.", SalesCommentLine."Document Line No.", SalesCommentLine."Line No.") then
                    SalesCommentLine.Delete();
            until SalesCommentLine.Next() = 0;
    end;

    procedure CheckAllowSalesManualReOpen(SalesHeader: Record "Sales Header")
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        SalesReOpenErr: Label 'You can not modify this document because it belongs to an intercompany drop shipping process. Modifications are only possible in sales document %1 of company %2.', Comment = '%1 Sales Document No., %2 Company Name';
    begin
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"] then
            if SalesHeader."BET FN IC Drop Shipping" and (SalesHeader."BET FN ICDS Sales Doc. No." <> '') then
                if BETFNICDropShippingMgt.IsFNICDropShipping(SalesHeader."Location Code") then
                    CheckICSalesDocShippingStatus(SalesHeader)
                else
                    Error(SalesReOpenErr, SalesHeader."BET FN ICDS Sales Doc. No.", SalesHeader."BET FN ICDS Company Name");
    end;

    local procedure CheckICSalesDocShippingStatus(SalesHeader: Record "Sales Header")
    var
        BETFNPickingProposalLine: Record "BET FN Picking Proposal Line";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        ReceivingStatusErr: Label 'You can not process the sales return order because the items are in receive.';
        ShippingStatusErr: Label 'You can not process the sales order because the items are in shipment.';
    begin
        if SalesHeader."BET FN ICDS Sales Doc. No." <> '' then begin
            if SalesHeader."Document Type" = SalesHeader."Document Type"::Order then begin
                BETFNPickingProposalLine.Reset();
                BETFNPickingProposalLine.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                BETFNPickingProposalLine.SetCurrentKey("Source No.", "Source Line No.", "Source Type", "Source Subtype");
                BETFNPickingProposalLine.SetRange("Source No.", SalesHeader."BET FN ICDS Sales Doc. No.");
                BETFNPickingProposalLine.SetRange("Source Type", Database::"Sales Line");
                BETFNPickingProposalLine.SetRange("Source Subtype", SalesHeader."Document Type");
                BETFNPickingProposalLine.SetRange(Finished, false);
                if not BETFNPickingProposalLine.IsEmpty() then
                    Error(ShippingStatusErr);

                WarehouseShipmentLine.Reset();
                WarehouseShipmentLine.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
                WarehouseShipmentLine.SetRange("Source Subtype", SalesHeader."Document Type");
                WarehouseShipmentLine.SetRange("Source No.", SalesHeader."BET FN ICDS Sales Doc. No.");
                if not WarehouseShipmentLine.IsEmpty() then
                    Error(ShippingStatusErr);
            end;

            if SalesHeader."Document Type" = SalesHeader."Document Type"::"Return Order" then begin
                WarehouseReceiptLine.Reset();
                WarehouseReceiptLine.ChangeCompany(SalesHeader."BET FN ICDS Company Name");
                WarehouseReceiptLine.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                WarehouseReceiptLine.SetRange("Source Type", Database::"Sales Line");
                WarehouseReceiptLine.SetRange("Source Subtype", SalesHeader."Document Type");
                WarehouseReceiptLine.SetRange("Source No.", SalesHeader."BET FN ICDS Sales Doc. No.");
                if not WarehouseReceiptLine.IsEmpty() then
                    Error(ReceivingStatusErr);
            end;
        end;
    end;

    procedure CreateICTransToReOpenSalesDocument(SalesHeader: Record "Sales Header")
    var
        PurchaseHeader: Record "Purchase Header";
        SalesLine: Record "Sales Line";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"] then
            if BETFNICDropShippingMgt.IsFNICDropShipping(SalesHeader."Location Code") and SalesHeader."BET FN IC Drop Shipping" and (SalesHeader."BET FN ICDS Sales Doc. No." <> '') then begin
                SalesLine.Reset();
                SalesLine.SetRange("Document Type", SalesHeader."Document Type");
                SalesLine.SetRange("Document No.", SalesHeader."No.");
                SalesLine.SetRange(Type, SalesLine.Type::Item);
                if SalesHeader."Document Type" = SalesHeader."Document Type"::Order then
                    SalesLine.SetRange("Drop Shipment", true);
                if SalesLine.FindFirst() then
                    case SalesHeader."Document Type" of
                        SalesHeader."Document Type"::Order:
                            if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, SalesLine."Purchase Order No.") then begin
                                PurchaseHeader."BET FN Reopen Sales Document" := true;
                                BETFNIntercompanyPostMgt.SendICPurchOrder(PurchaseHeader, false);
                            end;
                        SalesHeader."Document Type"::"Return Order":
                            if PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", SalesLine."BET FN Purch. Return O. No.") then begin
                                PurchaseHeader."BET FN Reopen Sales Document" := true;
                                BETFNICDSFNICMgt.SendICPurchaseReturnOrder(PurchaseHeader, false);
                            end;
                    end;
            end;
    end;

    procedure IsOnlyReOpenForICDropShipping(SalesHeader: Record "Sales Header"; ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if SalesHeader."Document Type" in [SalesHeader."Document Type"::Order, SalesHeader."Document Type"::"Return Order"] then
            if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" and SalesHeader."BET FN IC Drop Shipping" and ICInboxTransaction."BET FN ReOpen Sales Document" then
                exit(true);
        exit(false);
    end;

    procedure CheckAllowRelease(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."IC Drop Shipping" and SalesHeader."BET FN IC Drop Shipping" then
            if SalesLine.IsEmpty() then begin
                SalesLine.SetRange(Quantity);
                if not SalesLine.IsEmpty() then
                    IsHandled := true;
                SalesLine.SetFilter(Quantity, '<>0');
            end;
    end;

    procedure UpdateAssocPurchaseReturnOrder(var SalesLine: Record "Sales Line")
    var
        PurchaseLine: Record "Purchase Line";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        if SalesLine."Document Type" = SalesLine."Document Type"::"Return Order" then
            if BETFNICDropShippingMgt.IsFNICDropShipping(SalesLine."Location Code") then
                if (SalesLine."BET FN Purch. Return O. L. No." <> 0) and (SalesLine."Ret. Qty. Rcd. Not Invd.(Base)" = 0) and
                   (SalesLine."Return Qty. Received (Base)" = SalesLine."Quantity (Base)")
                then
                    if PurchaseLine.Get(PurchaseLine."Document Type"::"Return Order", SalesLine."BET FN Purch. Return O. No.", SalesLine."BET FN Purch. Return O. L. No.") then begin
                        PurchaseLine."BET FN Sales Return O. No." := '';
                        PurchaseLine."BET FN Sales Return O. L. No." := 0;
                        PurchaseLine.Modify();
                        SalesLine."BET FN Purch. Return O. No." := '';
                        SalesLine."BET FN Purch. Return O. L. No." := 0;
                    end;
    end;

    procedure CheckAssocPurchaseReturnOrder(SalesLine: Record "Sales Line"; TheFieldCaption: Text[250])
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        ChangeErr: Label 'You cannot change %1 because the return order line is associated with purchase return order %2 line %3.', Comment = '%1 Changed Field, %2 Purch. Return Order No., %3 Purch. Return Order Line No.';
        DeletErr: Label 'You cannot delete the return order line because it is associated with purchase return order %1 line %2.', Comment = '%1 Purch. Return Order No., %2 Purch. Return Order Line No.';
    begin
        if SalesLine."Document Type" = SalesLine."Document Type"::"Return Order" then
            if BETFNICDropShippingMgt.IsFNICDropShipping(SalesLine."Location Code") then
                if TheFieldCaption = '' then begin // If sales line is being deleted
                    if SalesLine."BET FN Purch. Return O. L. No." <> 0 then
                        Error(DeletErr, SalesLine."BET FN Purch. Return O. No.", SalesLine."BET FN Purch. Return O. L. No.");
                end else
                    if SalesLine."BET FN Purch. Return O. L. No." <> 0 then
                        Error(ChangeErr, TheFieldCaption, SalesLine."BET FN Purch. Return O. No.", SalesLine."BET FN Purch. Return O. L. No.");
    end;

    procedure PostSalesReturnBeforePurchaseReturn(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        PostSalesReturnOrderDoc: Boolean;
    begin
        // Kind of a return drop shipment and the sales return document must be posted at first to avoid negative inventory
        if (PurchaseHeader."Document Type" = PurchaseHeader."Document Type"::"Return Order") and PurchaseHeader.Ship and (not PurchaseHeader.Invoice) then
            if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseHeader."Location Code") and PurchaseHeader."BET FN IC Drop Shipping" then begin
                Clear(PostSalesReturnOrderDoc);
                PurchaseLine.Reset();
                PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
                PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
                PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
                if PurchaseLine.FindSet(false) then
                    repeat
                        SalesLine.Get(SalesLine."Document Type"::"Return Order", PurchaseLine."BET FN Sales Return O. No.", PurchaseLine."BET FN Sales Return O. L. No.");
                        SalesLine.Validate("Return Qty. to Receive", PurchaseLine."Return Qty. to Ship");
                        SalesLine.Validate("Qty. to Invoice", 0);
                        SalesLine.Modify();
                        PostSalesReturnOrderDoc := true;
                    until PurchaseLine.Next() = 0;

                if PostSalesReturnOrderDoc then begin
                    SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
                    SalesHeader.Receive := true;
                    SalesHeader.Invoice := false;
                    Clear(BETFNSalesPostingFunctions);
                    BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader);
                end;
            end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetLocation(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopySalesHeaderFields(var SalesHeader: Record "Sales Header"; var SalesHeader2: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetSalesLineFieldsFromSourceSalesLineBeforeModifySalesLine2(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesLine2: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; var ModifySalesLine: Boolean)
    begin
    end;
}