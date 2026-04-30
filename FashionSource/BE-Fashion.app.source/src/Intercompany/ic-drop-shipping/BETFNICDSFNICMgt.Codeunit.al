codeunit 5079380 "BET FN ICDS FN IC Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r,
                              tabledata "BET FN Purchase Cancel Entry" = r,
                              tabledata "BET FN Sales Cancel Entry" = rid,
                              tabledata "Customer" = r,
                              tabledata "General Ledger Setup" = rm,
                              tabledata "IC Inbox Transaction" = rm,
                              tabledata "IC Outbox Transaction" = rmi,
                              tabledata "IC Partner" = r,
                              tabledata "IC Setup" = r,
                              tabledata "Location" = r,
                              tabledata "Purchase Header" = rm,
                              tabledata "Purchase Line" = rm,
                              tabledata "Return Receipt Header" = r,
                              tabledata "Return Receipt Line" = rm,
                              tabledata "Sales Header" = rmid,
                              tabledata "Sales Invoice Header" = ri,
                              tabledata "Sales Invoice Line" = r,
                              tabledata "Sales Line" = rmid,
                              tabledata "Sales Shipment Header" = ri,
                              tabledata "Sales Shipment Line" = r;

    procedure SendICPurchaseReturnOrder(PurchaseHeader: Record "Purchase Header"; IsDelete: Boolean)
    var
        ICOutboxTransaction: Record "IC Outbox Transaction";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        BETFNICOutbxExptFuncs: Codeunit "BET FN IC Outbx Expt Funcs";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::"Return Order") or (PurchaseHeader."Buy-from IC Partner Code" = '') then
            exit;

        if BETFNICDropShippingMgt.IsFNICDropShipping(PurchaseHeader."Location Code") then begin
            BETFNIntercompanyPostMgt.CheckPurchHeaderLocationCode(PurchaseHeader);
            BETFNIntercompanyPostMgt.CheckForInbTransBeforeCreatePu(PurchaseHeader);
            BETFNIntercompanyPostMgt.SendPurchDoc_FN(PurchaseHeader, false, IsDelete, ICOutboxTransaction);
            ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";
            if IsDelete then
                ICOutboxTransaction."BET FN Delete S. Return O. No." := PurchaseHeader."BET FN Intercompany Dest No";
            ICOutboxTransaction.Modify();

            ICOutboxTransaction.SetRecFilter();
            BETFNICOutbxExptFuncs.CallSendToInternalPartner_FN(ICOutboxTransaction);
        end;
    end;

    procedure CheckIfInboxTransIsSalesReturnOrder(var ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::"Return Order") and
            (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Sales Document") and
            (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    procedure UpdateSalesReturnOrderFromSourceDoc(ICInboxTransaction: Record "IC Inbox Transaction")
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        GeneralLedgerSetup2: Record "General Ledger Setup";
        ICPartner: Record "IC Partner";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        BETFNPurchaseCancelEntry: Record "BET FN Purchase Cancel Entry";
        BETFNSalesCancelEntry: Record "BET FN Sales Cancel Entry";
        BETFNICDSSalesMgt: Codeunit "BET FN ICDS Sales Mgt.";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        BETFNSalesLineFunctions: Codeunit "BET FN Sales Line Functions";
        ModifySalesHeader: Boolean;
        ModifySalesLine: Boolean;
    begin
        if ICInboxTransaction."BET FN Delete S. Return O. No." <> '' then begin
            SalesHeader.Get(SalesHeader."Document Type"::"Return Order", ICInboxTransaction."BET FN Delete S. Return O. No.");
            SalesHeader.Delete(true);
            exit;
        end;

        BETFNIntercompanyPostMgt.GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);

        PurchaseHeader.Reset();
        PurchaseHeader.ChangeCompany(ICPartner."Inbox Details");
        PurchaseHeader.Get(PurchaseHeader."Document Type"::"Return Order", ICInboxTransaction."Document No.");
        if PurchaseHeader."BET FN Intercompany Dest Co" <> '' then begin
            SalesHeader.Get(Enum::"Sales Document Type".FromInteger(PurchaseHeader."BET FN Intercompany Dest Subt"), PurchaseHeader."BET FN Intercompany Dest No");
            SalesHeader.TestField("BET FN Intercompany Source No", PurchaseHeader."No.");
            ReleaseSalesDocument.Reopen(SalesHeader);
            if BETFNICDSSalesMgt.IsOnlyReOpenForICDropShipping(SalesHeader, ICInboxTransaction) then
                exit;

            Clear(ModifySalesHeader);
            BETFNICDSSalesMgt.SetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader, PurchaseHeader, ModifySalesHeader);
#pragma warning disable AL0432
            OnBeforeModifySalesHeader(SalesHeader, PurchaseHeader, ICPartner."Inbox Details", ModifySalesHeader);
#pragma warning restore AL0432
            OnBeforeSalesHeaderModify(SalesHeader, PurchaseHeader, ICPartner."Inbox Details", ModifySalesHeader);
            if ModifySalesHeader then
                SalesHeader.Modify();
        end else begin
            SalesHeader.SetHideValidationDialog(true);
            SalesHeader.Init();
            SalesHeader."Document Type" := SalesHeader."Document Type"::"Return Order";
            SalesHeader."No." := '';
            SalesHeader.Insert(true);

            if SalesHeader."Posting Date" <> PurchaseHeader."Posting Date" then
                SalesHeader.Validate("Posting Date", PurchaseHeader."Posting Date");
            if SalesHeader."Document Date" <> PurchaseHeader."Document Date" then
                SalesHeader.Validate("Document Date", PurchaseHeader."Document Date");
            SalesHeader.Validate("IC Direction", SalesHeader."IC Direction"::Outgoing);
            SalesHeader.Validate("Sell-to Customer No.", ICPartner."Customer No.");
            SalesHeader.TestField("Location Code");

            GeneralLedgerSetup.Get();
            GeneralLedgerSetup2.ChangeCompany(ICPartner."Inbox Details");
            GeneralLedgerSetup2.Get();

            if (PurchaseHeader."Currency Code" = '') then begin
                if (GeneralLedgerSetup2."LCY Code" <> GeneralLedgerSetup."LCY Code") then
                    SalesHeader.Validate("Currency Code", GeneralLedgerSetup2."LCY Code")
                else
                    SalesHeader.Validate("Currency Code", '');
            end else
                if PurchaseHeader."Currency Code" <> GeneralLedgerSetup."LCY Code" then
                    SalesHeader.Validate("Currency Code", PurchaseHeader."Currency Code")
                else
                    SalesHeader.Validate("Currency Code", '');

            if PurchaseHeader."Expected Receipt Date" <> 0D then
                SalesHeader.Validate("Shipment Date", PurchaseHeader."Expected Receipt Date");

            SalesHeader."BET FN Order Season" := PurchaseHeader."BET FN Order Season";
            SalesHeader."BET FN Intercompany Source Co" := CopyStr(ICPartner."Inbox Details", 1, 30);
            SalesHeader."BET FN Intercompany Src Subt" := PurchaseHeader."Document Type".AsInteger();
            SalesHeader."BET FN Intercompany Source No" := PurchaseHeader."No.";
            BETFNICDSSalesMgt.CallSetSalesHeaderFieldsFromSourceSalesHeader(SalesHeader, PurchaseHeader);
#pragma warning disable AL0432
            OnBeforeModifyCreatedSalesHeader(SalesHeader, PurchaseHeader, ICInboxTransaction);
#pragma warning restore AL0432
            OnBeforeCreatedSalesHeaderModify(SalesHeader, PurchaseHeader, ICInboxTransaction);
            SalesHeader.Modify();

            PurchaseHeader."BET FN Intercompany Dest Co" := CopyStr(CompanyName(), 1, 30);
            PurchaseHeader."BET FN Intercompany Dest Subt" := SalesHeader."Document Type".AsInteger();
            PurchaseHeader."BET FN Intercompany Dest No" := SalesHeader."No.";
            PurchaseHeader.Modify();
        end;

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(true) then
            repeat
                PurchaseLine.Reset();
                PurchaseLine.ChangeCompany(ICPartner."Inbox Details");
                if not PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(SalesLine."BET FN Intercompany Src Subt"), SalesLine."BET FN Intercompany Source No", SalesLine."BET FN Intercompany Src Ln No") then begin
                    SalesLine2.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                    SalesLine2.Delete(true);
                end;
            until SalesLine.Next() = 0;

        PurchaseLine.Reset();
        PurchaseLine.ChangeCompany(ICPartner."Inbox Details");
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet(true) then
            repeat
                if PurchaseLine."BET FN Intercompany Dest Co" <> '' then begin
                    SalesLine.Get(Enum::"Sales Document Type".FromInteger(PurchaseLine."BET FN Intercompany Dest Subt"), PurchaseLine."BET FN Intercompany Dest No", PurchaseLine."BET FN Intercompany Dest Ln No");
                    Clear(ModifySalesLine);
                    if SalesLine."No." <> PurchaseLine."No." then begin
                        SalesLine.Validate("No.", PurchaseLine."No.");
                        SalesLine.Validate("Variant Code", PurchaseLine."Variant Code");
                        ModifySalesLine := true;
                    end;

                    if SalesLine."Variant Code" <> PurchaseLine."Variant Code" then begin
                        SalesLine.Validate("Variant Code", PurchaseLine."Variant Code");
                        ModifySalesLine := true;
                    end;

                    if SalesLine.Quantity <> PurchaseLine.Quantity then begin
                        SalesLine.Validate(Quantity, PurchaseLine.Quantity);
                        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                            SalesLine."BET FN Canceled" := PurchaseLine."BET FN Canceled";
                            SalesLine."BET FN Cancel Date" := PurchaseLine."BET FN Cancel Date";
                            SalesLine."BET FN Canceled Quantity" := PurchaseLine."BET FN Canceled Quantity";
                            SalesLine."BET FN Cancel Reason Code" := PurchaseLine."BET FN Cancel Reason Code";
                        end else begin
                            SalesLine."BET FN Quantity Canceled" := PurchaseLine."BET FN Quantity Canceled";

                            BETFNPurchaseCancelEntry.Reset();
                            BETFNPurchaseCancelEntry.SetCurrentKey("Document Type", "Document No.", "Document Line No.");
                            BETFNPurchaseCancelEntry.SetRange("Document Type", PurchaseLine."Document Type");
                            BETFNPurchaseCancelEntry.SetRange("Document No.", PurchaseLine."Document No.");
                            BETFNPurchaseCancelEntry.SetRange("Document Line No.", PurchaseLine."Line No.");
                            if BETFNPurchaseCancelEntry.Find('-') then begin
                                BETFNSalesCancelEntry.Reset();
                                BETFNSalesCancelEntry.SetRange("Document Type", SalesLine."Document Type");
                                BETFNSalesCancelEntry.SetRange("Document No.", SalesLine."Document No.");
                                BETFNSalesCancelEntry.SetRange("Document Line No.", SalesLine."Line No.");
                                if not BETFNSalesCancelEntry.IsEmpty() then
                                    BETFNSalesCancelEntry.DeleteAll();

                                repeat
                                    BETFNSalesCancelEntry.Init();
#pragma warning disable PC0020
                                    BETFNSalesCancelEntry.TransferFields(BETFNPurchaseCancelEntry);
#pragma warning restore PC0020
                                    BETFNSalesCancelEntry."Entry No." := 0;
                                    BETFNSalesCancelEntry."Document Type" := SalesLine."Document Type";
                                    BETFNSalesCancelEntry."Document No." := SalesLine."Document No.";
                                    BETFNSalesCancelEntry."Document Line No." := SalesLine."Line No.";
                                    BETFNSalesCancelEntry.Insert();
                                until BETFNPurchaseCancelEntry.Next() = 0;

                                BETFNSalesLineFunctions.UpdateCanceledAmounts(SalesLine);
                            end;
                        end;

                        ModifySalesLine := true;
                    end;

                    if SalesLine."Unit Price" <> PurchaseLine."Direct Unit Cost" then begin
                        SalesLine.Validate("Unit Price", PurchaseLine."Direct Unit Cost");
                        ModifySalesLine := true;
                    end;
                    if SalesLine."Line Discount %" <> PurchaseLine."Line Discount %" then begin
                        SalesLine.Validate("Line Discount %", PurchaseLine."Line Discount %");
                        ModifySalesLine := true;
                    end;

                    if SalesLine."Inv. Discount Amount" <> PurchaseLine."Inv. Discount Amount" then begin
                        SalesLine.Validate("Inv. Discount Amount", PurchaseLine."Inv. Discount Amount");
                        ModifySalesLine := true;
                    end;
                    if SalesLine."Shipment Date" <> PurchaseLine."Expected Receipt Date" then begin
                        SalesLine.Validate("Shipment Date", PurchaseLine."Expected Receipt Date");
                        ModifySalesLine := true;
                    end;

                    if SalesLine."Return Reason Code" <> PurchaseLine."Return Reason Code" then begin
                        SalesLine.Validate("Return Reason Code", PurchaseLine."Return Reason Code");
                        ModifySalesLine := true;
                    end;

                    BETFNICDSSalesMgt.UpdateSetSalesLineFieldsFromSourceSalesLine(SalesLine, PurchaseLine, ModifySalesLine);
                    if ModifySalesLine then
                        SalesLine.Modify();
                end else begin
                    if SalesLine.Get(SalesHeader."Document Type", SalesHeader."No.", PurchaseLine."Line No.") then begin
                        SalesLine2.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                        SalesLine2.Delete(true);
                    end;

                    SalesLine.SetHideValidationDialog(true);
                    SalesLine.Init();
                    SalesLine."Document Type" := SalesHeader."Document Type";
                    SalesLine."Document No." := SalesHeader."No.";
                    SalesLine."Line No." := PurchaseLine."Line No.";
                    SalesLine.Insert(true);

                    SalesLine.Validate(Type, PurchaseLine.Type);
                    SalesLine.Validate("No.", PurchaseLine."No.");
                    SalesLine.Validate("Variant Code", PurchaseLine."Variant Code");
                    SalesLine.Validate(Quantity, PurchaseLine.Quantity);
                    SalesLine.Validate("Unit Price", PurchaseLine."Direct Unit Cost");
                    SalesLine.Validate("Line Discount %", PurchaseLine."Line Discount %");
                    SalesLine.Validate("Return Reason Code", PurchaseLine."Return Reason Code");
                    if SalesLine.Quantity <> 0 then
                        SalesLine.Validate("Inv. Discount Amount", PurchaseLine."Inv. Discount Amount");

                    SalesLine.Validate("Shipment Date", PurchaseLine."Expected Receipt Date");
                    SalesLine."BET FN Intercompany Source Co" := CopyStr(ICPartner."Inbox Details", 1, 30);
                    SalesLine."BET FN Intercompany Src Subt" := PurchaseLine."Document Type".AsInteger();
                    SalesLine."BET FN Intercompany Source No" := PurchaseLine."Document No.";
                    SalesLine."BET FN Intercompany Src Ln No" := PurchaseLine."Line No.";
                    BETFNICDSSalesMgt.CallSetSalesLineFieldsFromSourceSalesLine(SalesHeader, SalesLine, PurchaseLine);
#pragma warning disable AL0432
                    OnBeforeModifySalesLine(SalesLine, PurchaseLine, ICInboxTransaction);
#pragma warning restore AL0432
                    OnBeforeSalesLineModify(SalesLine, PurchaseLine, ICInboxTransaction);
                    SalesLine.Modify(true);

                    PurchaseLine."BET FN Intercompany Dest Co" := CopyStr(CompanyName(), 1, 30);
                    PurchaseLine."BET FN Intercompany Dest Subt" := SalesLine."Document Type".AsInteger();
                    PurchaseLine."BET FN Intercompany Dest No" := SalesLine."Document No.";
                    PurchaseLine."BET FN Intercompany Dest Ln No" := SalesLine."Line No.";
                    PurchaseLine.Modify();
                end;

                SalesLine.TestField("VAT Calculation Type", PurchaseLine."VAT Calculation Type");
                if SalesLine."VAT Calculation Type" <> SalesLine."VAT Calculation Type"::"Reverse Charge VAT" then
                    SalesLine.TestField("VAT %", PurchaseLine."VAT %");
            until PurchaseLine.Next() = 0;

        ReleaseSalesDocument.Run(SalesHeader);
    end;

    procedure SendICPurchaseReturnOrderOnPurchaseHeaderDelete(PurchaseHeader: Record "Purchase Header")
    var
        ICInboxTransaction: Record "IC Inbox Transaction";
    begin
        if (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::"Return Order") or (PurchaseHeader."Buy-from IC Partner Code" = '') then
            exit;

        if (PurchaseHeader."BET FN Intercompany Dest Co" <> '') then begin
            // Do not send the ic purchase order deletion again if it comes from ic transaction themselves
            ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::"Return Order");
            ICInboxTransaction.SetRange("BET FN Delete Purchase Ord No", PurchaseHeader."No.");

            if ICInboxTransaction.IsEmpty() then
                SendICPurchaseReturnOrder(PurchaseHeader, true);
        end;

    end;

    procedure CreateICOutboxTransactionFromReturnReceipt(ReturnReceiptHeaderNo: Code[20])
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        Customer: Record Customer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        ICOutboxTransaction: Record "IC Outbox Transaction";
        ReturnReceiptHeader: Record "Return Receipt Header";
        BETFNICOutbxExptFuncs: Codeunit "BET FN IC Outbx Expt Funcs";
        NextTransactionNo: Integer;
    begin
        if BETFNIntercompanySetup.Get() and BETFNIntercompanySetup."Use Fashion IC" and BETFNIntercompanySetup."IC Drop Shipping" then
            if ReturnReceiptHeader.Get(ReturnReceiptHeaderNo) and ReturnReceiptHeader."BET FN IC Drop Shipping" and (ReturnReceiptHeader."BET FN Intercompany Source Co" <> '') then begin
                GeneralLedgerSetup.ReadIsolation := GeneralLedgerSetup.ReadIsolation::UpdLock;
                GeneralLedgerSetup.Get();
                NextTransactionNo := GeneralLedgerSetup."Last IC Transaction No." + 1;
                GeneralLedgerSetup."Last IC Transaction No." := NextTransactionNo;
                GeneralLedgerSetup.Modify();
                Customer.Get(ReturnReceiptHeader."Sell-to Customer No.");

                ICOutboxTransaction.Init();
                ICOutboxTransaction."Transaction No." := NextTransactionNo;
                ICOutboxTransaction."IC Partner Code" := Customer."IC Partner Code";
#pragma warning disable AL0432
                ICOutboxTransaction."Source Type" := ICOutboxTransaction."Source Type"::"Sales Document";
#pragma warning restore AL0432
                ICOutboxTransaction."IC Source Type" := ICOutboxTransaction."IC Source Type"::"Sales Document";
                ICOutboxTransaction."Document Type" := ICOutboxTransaction."Document Type"::"BET FN ICDS Return Receipt";
                ICOutboxTransaction."Document No." := ReturnReceiptHeader."No.";
                ICOutboxTransaction."Posting Date" := ReturnReceiptHeader."Posting Date";
                ICOutboxTransaction."Document Date" := ReturnReceiptHeader."Document Date";
                ICOutboxTransaction."Transaction Source" := ICOutboxTransaction."Transaction Source"::"Created by Current Company";
                ICOutboxTransaction."Line Action" := ICOutboxTransaction."Line Action"::"Send to IC Partner";
                ICOutboxTransaction.Insert();

                BETFNICOutbxExptFuncs.CallSendToInternalPartner_FN(ICOutboxTransaction);
            end;

    end;

    procedure CheckIfInboxTransIsReturnReceipt(var ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    begin
        exit((ICInboxTransaction."Document Type" = ICInboxTransaction."Document Type"::"BET FN ICDS Return Receipt") and
            (ICInboxTransaction."IC Source Type" = ICInboxTransaction."IC Source Type"::"Purchase Document") and
            (ICInboxTransaction."Line Action" = ICInboxTransaction."Line Action"::Accept));
    end;

    procedure PostPurchaseReturnOrder(ICInboxTransaction: Record "IC Inbox Transaction")
    var
        ICPartner: Record "IC Partner";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        ReturnReceiptLine: Record "Return Receipt Line";
        SalesLine: Record "Sales Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        PostPurchaseReturnOrderDoc: Boolean;
        PurchaseLineQtyReset: Boolean;
    begin
        BETFNIntercompanyPostMgt.GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);
        Clear(PurchaseLineQtyReset);
        Clear(PostPurchaseReturnOrderDoc);

        ReturnReceiptLine.Reset();
        ReturnReceiptLine.ChangeCompany(ICPartner."Inbox Details");
        ReturnReceiptLine.SetRange("Document No.", ICInboxTransaction."Document No.");
        if ReturnReceiptLine.FindSet(false) then
            repeat
                SalesLine.Reset();
                SalesLine.ChangeCompany(ICPartner."Inbox Details");
                SalesLine.Get(SalesLine."Document Type"::"Return Order", ReturnReceiptLine."Return Order No.", ReturnReceiptLine."Return Order Line No.");
                if not PurchaseLineQtyReset then begin
                    ResetPurchaseLineQty(SalesLine."BET FN Intercompany Src Subt", SalesLine."BET FN Intercompany Source No");
                    PurchaseLineQtyReset := true;
                end;
                PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(SalesLine."BET FN Intercompany Src Subt"), SalesLine."BET FN Intercompany Source No", SalesLine."BET FN Intercompany Src Ln No");

                PurchaseLine.Validate("Return Qty. to Ship", ReturnReceiptLine.Quantity);
                PurchaseLine.Validate("Qty. to Invoice", 0);
                PurchaseLine.Modify();

                PostPurchaseReturnOrderDoc := true;
            until ReturnReceiptLine.Next() = 0;

        if PostPurchaseReturnOrderDoc then begin
            PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
            PurchaseHeader.Ship := true;
            PurchaseHeader.Invoice := false;
            Clear(BETFNPurchasePostingFuncs);
            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);

            ReturnReceiptLine.Reset();
            ReturnReceiptLine.ChangeCompany(ICPartner."Inbox Details");
            ReturnReceiptLine.SetRange("Document No.", ICInboxTransaction."Document No.");
            if ReturnReceiptLine.FindSet(false) then
                repeat
                    ReturnReceiptLine."BET FN Intercompany Source No" := PurchaseHeader."Last Return Shipment No.";
                    ReturnReceiptLine."BET FN Intercompany Src Ln No" := ReturnReceiptLine."Line No.";
                    ReturnReceiptLine.Modify();
                until ReturnReceiptLine.Next() = 0;
        end;
    end;

    local procedure ResetPurchaseLineQty(PurchaseDocType: Integer; PurchaseDocNo: Code[20])
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseDocType);
        PurchaseLine.SetRange("Document No.", PurchaseDocNo);
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        if PurchaseLine.FindSet(true) then
            repeat
                PurchaseLine.Validate("Qty. to Receive", 0);
                PurchaseLine.Validate("Return Qty. to Ship", 0);
                PurchaseLine.Validate("Qty. to Invoice", 0);
                PurchaseLine.Modify();
            until PurchaseLine.Next() = 0;
    end;

    procedure IsICDropShippingPurchaseReceipt(ICInboxTransaction: Record "IC Inbox Transaction"): Boolean
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        ICPartner: Record "IC Partner";
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesShipmentLine: Record "Sales Shipment Line";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        PostPurchaseOrderDoc: Boolean;
        PurchaseLineQtyReset: Boolean;
        IsHandled: Boolean;
    begin
        if (not BETFNIntercompanySetup.Get()) or (not BETFNIntercompanySetup."IC Drop Shipping") then
            exit(false);

        BETFNIntercompanyPostMgt.GetICPartner(ICInboxTransaction."IC Partner Code", ICPartner);
        SalesShipmentHeader.ChangeCompany(ICPartner."Inbox Details");
        if (not SalesShipmentHeader.Get(ICInboxTransaction."Document No.")) or (not SalesShipmentHeader."BET FN IC Drop Shipping") then
            exit(false);

        Clear(PurchaseLineQtyReset);
        Clear(PostPurchaseOrderDoc);

        PurchaseHeader.Get(Enum::"Purchase Document Type".FromInteger(SalesShipmentHeader."BET FN Intercompany Src Subt"), SalesShipmentHeader."BET FN Intercompany Source No");
        Location.Get(PurchaseHeader."Location Code");
        Location.TestField("BET FN IC Drop Shipping");
        BETFNICDropShippingMgt.CheckWarehouseSetupForLocation(Location);

        OnBeforePostICDropPurchase(ICInboxTransaction, SalesShipmentHeader, PurchaseHeader, Location, ICPartner, IsHandled);
        if IsHandled then
            exit(true);

        SalesShipmentLine.Reset();
        SalesShipmentLine.ChangeCompany(ICPartner."Inbox Details");
        SalesShipmentLine.SetRange("Document No.", SalesShipmentHeader."No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);
        SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
        if SalesShipmentLine.FindSet(false) then
            repeat
                if not PurchaseLineQtyReset then begin
                    ResetPurchaseLineQty(SalesShipmentLine."BET FN Intercompany Src Subt", SalesShipmentLine."BET FN Intercompany Source No");
                    PurchaseLineQtyReset := true;
                end;

                PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(SalesShipmentLine."BET FN Intercompany Src Subt"), SalesShipmentLine."BET FN Intercompany Source No", SalesShipmentLine."BET FN Intercompany Src Ln No");
                PurchaseLine.Validate("Qty. to Receive", SalesShipmentLine.Quantity);
                PurchaseLine.Validate("Qty. to Invoice", 0);
                PurchaseLine."BET FN Shipment No" := SalesShipmentLine."Document No.";
                PurchaseLine."BET FN Shipment Line No" := SalesShipmentLine."Line No.";
                PurchaseLine.Modify();

                PostPurchaseOrderDoc := true;
            until SalesShipmentLine.Next() = 0;

        if PostPurchaseOrderDoc then begin
            PurchaseHeader.Receive := true;
            PurchaseHeader.Invoice := false;
            PurchaseHeader."Posting Date" := SalesShipmentHeader."Posting Date";
            Clear(BETFNPurchasePostingFuncs);
            BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PurchaseHeader);
            CheckInvoicesToUnpark(PurchaseHeader, SalesShipmentHeader, ICInboxTransaction."Transaction No.");
        end;

        exit(true);
    end;

    local procedure CheckInvoicesToUnpark(PurchaseHeader: Record "Purchase Header"; SalesShipmentHeader: Record "Sales Shipment Header"; ICTransactionNo: Integer)
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        ICPartner: Record "IC Partner";
        TempSalesInvoiceHeaderT: Record "Sales Invoice Header" temporary;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        ICInboxTransaction: Record "IC Inbox Transaction";
        ICInboxTransaction2: Record "IC Inbox Transaction";
    begin
        ICPartner.Get(PurchaseHeader."Buy-from IC Partner Code");

        SalesInvoiceLine.Reset();
        SalesInvoiceLine.ChangeCompany(ICPartner."Inbox Details");
        SalesInvoiceLine.SetCurrentKey("Shipment No.", "Shipment Line No.");
        SalesInvoiceLine.SetRange("Shipment No.", SalesShipmentHeader."No.");
        if SalesInvoiceLine.Find('-') then
            repeat
                if not TempSalesInvoiceHeaderT.Get(SalesInvoiceLine."Document No.") then begin
                    SalesInvoiceHeader.ChangeCompany(ICPartner."Inbox Details");
                    SalesInvoiceHeader.Get(SalesInvoiceLine."Document No.");

                    TempSalesInvoiceHeaderT.Init();
                    TempSalesInvoiceHeaderT.TransferFields(SalesInvoiceHeader);
                    TempSalesInvoiceHeaderT.Insert();
                end;
            until SalesInvoiceLine.Next() = 0;

        TempSalesInvoiceHeaderT.Reset();
        if TempSalesInvoiceHeaderT.Find('-') then
            repeat
                if CheckIfAllICShpmtsPosted(TempSalesInvoiceHeaderT, CopyStr(ICPartner."Inbox Details", 1, 30), ICTransactionNo) then begin
                    ICInboxTransaction.Reset();
                    ICInboxTransaction.SetRange("IC Partner Code", ICPartner.Code);
                    ICInboxTransaction.SetRange("Transaction Source", ICInboxTransaction."Transaction Source"::"Created by Partner");
                    ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::Invoice);
                    ICInboxTransaction.SetRange("IC Source Type", ICInboxTransaction."IC Source Type"::"Purchase Document");
                    ICInboxTransaction.SetRange("Document No.", TempSalesInvoiceHeaderT."No.");
                    ICInboxTransaction.SetRange("BET FN Park", true);
                    if ICInboxTransaction.FindSet(true) then
                        repeat
                            ICInboxTransaction2 := ICInboxTransaction;
                            ICInboxTransaction2."BET FN Park" := false;
                            ICInboxTransaction2.Modify();
                        until ICInboxTransaction.Next() = 0;
                end;
            until TempSalesInvoiceHeaderT.Next() = 0;
    end;

    local procedure CheckIfAllICShpmtsPosted(SalesInvoiceHeader: Record "Sales Invoice Header"; CompanyName: Text[30]; ICTransactionNo: Integer): Boolean
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        TempSalesShipmentHeaderT: Record "Sales Shipment Header" temporary;
        Customer: Record Customer;
        ICPartner: Record "IC Partner";
        ICInboxTransaction: Record "IC Inbox Transaction";
        SalesShipmentHeader: Record "Sales Shipment Header";
        ICSetup: Record "IC Setup";
    begin
        SalesInvoiceLine.Reset();

        if CompanyName <> '' then
            SalesInvoiceLine.ChangeCompany(CompanyName);

        SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
        SalesInvoiceLine.SetFilter("Shipment No.", '<>%1', '');

        if SalesInvoiceLine.FindSet(true) then
            repeat
                if not TempSalesShipmentHeaderT.Get(SalesInvoiceLine."Shipment No.") then begin

                    Clear(SalesShipmentHeader);
                    if CompanyName <> '' then
                        SalesShipmentHeader.ChangeCompany(CompanyName);
                    SalesShipmentHeader.Get(SalesInvoiceLine."Shipment No.");
                    if SalesShipmentHeader."Order No." <> '' then begin
                        TempSalesShipmentHeaderT.Init();
                        TempSalesShipmentHeaderT."No." := SalesInvoiceLine."Shipment No.";
                        TempSalesShipmentHeaderT.Insert();
                    end;
                end;
            until SalesInvoiceLine.Next() = 0;

        if CompanyName = '' then begin
            Customer.Get(SalesInvoiceHeader."Sell-to Customer No.");
            ICPartner.Get(Customer."IC Partner Code")
        end;

        if CompanyName <> '' then
            ICSetup.ChangeCompany(CompanyName);

        ICSetup.Get();

        TempSalesShipmentHeaderT.Reset();
        if TempSalesShipmentHeaderT.Find('-') then
            repeat
                ICInboxTransaction.Reset();
                ICInboxTransaction.SetCurrentKey("Document No.", "Document Type", "IC Partner Code");

                if CompanyName = '' then
                    ICInboxTransaction.ChangeCompany(ICPartner."Inbox Details");

                ICInboxTransaction.SetRange("IC Partner Code", ICSetup."IC Partner Code");
                ICInboxTransaction.SetRange("Transaction Source", ICInboxTransaction."Transaction Source"::"Created by Partner");
                ICInboxTransaction.SetRange("Document Type", ICInboxTransaction."Document Type"::"BET FN Posted Shipment/Receipt");
                ICInboxTransaction.SetRange("IC Source Type", ICInboxTransaction."IC Source Type"::"Purchase Document");
                ICInboxTransaction.SetRange("Document No.", TempSalesShipmentHeaderT."No.");
                ICInboxTransaction.SetFilter("Transaction No.", '<>%1', ICTransactionNo);

                if not ICInboxTransaction.IsEmpty() then
                    exit(false);

            until TempSalesShipmentHeaderT.Next() = 0;
        exit(true);
    end;

    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifySalesHeader(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header"; InBoxDetails: Text[250]; ModifySalesHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesHeaderModify(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header"; InBoxDetails: Text[250]; ModifySalesHeader: Boolean)
    begin
    end;

    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifyCreatedSalesHeader(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatedSalesHeaderModify(var SalesHeader: Record "Sales Header"; PurchaseHeader: Record "Purchase Header"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnBeforeModifySalesLine(var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineModify(var SalesLine: Record "Sales Line"; PurchaseLine: Record "Purchase Line"; ICInboxTransaction: Record "IC Inbox Transaction")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostICDropPurchase(ICInboxTransaction: Record "IC Inbox Transaction"; SalesShipmentHeader: Record "Sales Shipment Header"; PurchaseHeader: Record "Purchase Header"; Location: Record Location; ICPartner: Record "IC Partner"; var IsHandled: Boolean)
    begin
    end;
}