namespace BeTerna.Fashion.WAIRConnector;

using Microsoft.Inventory.Transfer;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using Wair.Connector.Api.Purchase;
using Wair.Connector.Api.Stock;

codeunit 5241084 "Export Operational Data" implements "IExport Operational Data Handler"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Advice Header" = r,
        tabledata "BET FN Advice Line" = r,
        tabledata "BET FN Restacking Inbound" = r,
        tabledata "BET FN Restacking Scan Request" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "Purchase Order WRG" = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Line" = r,
        tabledata "Stock WRG" = ri,
        tabledata "Transfer Header" = r,
        tabledata "Transfer Line" = r,
        tabledata "Transfer Line WRG" = i,
        tabledata "Transfer WRG" = ri;

    #region Transfer
    /// <summary>
    /// Exports transfer orders, consignments, shadow orders, and restackings to the WAIR integration.
    /// </summary>
    /// <remarks>
    /// This procedure exports operational transfer data including:
    /// - Transfer orders with outstanding quantities
    /// - Sales order consignments
    /// - Shadow orders
    /// - Restacking requests
    /// It supports both full export and the export of only records that have not yet been synchronized.
    /// </remarks>
    /// 
    /// <param name="FullLoad">Indicates whether to perform a full export or only export records that have not been previously exported.</param>
    procedure ExportTransfers(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempTransferWRG: Record "Transfer WRG";
        TempTransferLineWRG: Record "Transfer Line WRG";
        SalesHeader: Record "Sales Header";
        TransferApiHandlerWRG: Codeunit "Transfer Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsSuccessful: Boolean;
        IsHandled: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Transfer export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Operational Data", WAIRDataType::Transfers, WAIRTransactionType::"Add Data");

        OnBeforeExportTransfers(IsHandled, FullLoad, TempTransferWRG, TempTransferLineWRG);
        if not IsHandled then begin
            CreateTransfersWRGFromTransferHeaders(TempTransferWRG, TempTransferLineWRG, BETFNDialogMgt);
            CreateTransfersWRGFromSalesHeaderTransCust(TempTransferWRG, TempTransferLineWRG, SalesHeader, BETFNDialogMgt);
            CreateTransfersWRGFromSalesHeaderShadowCust(TempTransferWRG, TempTransferLineWRG, SalesHeader, BETFNDialogMgt);
            CreateTransfersWRGFromRestackingRequests(TempTransferWRG, TempTransferLineWRG, BETFNDialogMgt);
        end;

        TotalRecords := TempTransferWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := TransferApiHandlerWRG.Send(TempTransferWRG, TempTransferLineWRG, FullLoad);
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);
        if not IsSuccessful then
            Message(FailedSendErr);
    end;

    local procedure CreateTransferBuffer(TransferHeader: Record "Transfer Header"; var TransferWRG: Record "Transfer WRG")
    begin
        TransferWRG.Init();
        TransferWRG.Validate("Transfer Id", TransferHeader.SystemId);
        TransferWRG.Validate(Code, TransferHeader."No.");
        TransferWRG.Validate("From Location Id", WAIRManagement.GetLocationSystemId(TransferHeader."Transfer-from Code"));
        TransferWRG.Validate("To Location Id", WAIRManagement.GetLocationSystemId(TransferHeader."Transfer-to Code"));
        case TransferHeader."BET FN Source Type" of
            Database::"BET FN Restacking Scan Request":
                TransferWRG.Validate(Type, TransferWRG.Type::Redistribution);
            Database::"BET FN Replenishment Header":
                TransferWRG.Validate(Type, TransferWRG.Type::Replenishment);
            else
                TransferWRG.Validate(Type, TransferWRG.Type::Unknown);
        end;
        TransferWRG.Validate("Creation Date", TransferHeader.SystemCreatedAt);
        TransferWRG.Validate(Open, not TransferHeader."BET FN Completed");
        OnCreateTransferBufferFromTransferHeaderOnBeforeInsert(TransferWRG, TransferHeader);
        TransferWRG.Insert(true);
    end;

    local procedure CreateTransferBuffer(SalesHeader: Record "Sales Header"; var TransferWRG: Record "Transfer WRG" temporary)
    begin
        TransferWRG.Init();
        TransferWRG.Validate("Transfer Id", SalesHeader.SystemId);
        TransferWRG.Validate(Code, SalesHeader."No.");
        TransferWRG.Validate("From Location Id", WAIRManagement.GetLocationSystemId(SalesHeader."Location Code"));
        if SalesHeader."BET FN Shadow Loc Customer" then
            TransferWRG.Validate("To Location Id", WAIRManagement.GetLocationSystemId(SalesHeader."BET FN Shadow Location Code"));
        if SalesHeader."BET FN Transfer Customer" then
            TransferWRG.Validate("To Location Id", WAIRManagement.GetLocationSystemId(SalesHeader."BET FN Transfer Cust Loc Code"));
        case SalesHeader."BET FN Source Type" of
            Database::"BET FN Replenishment Header":
                TransferWRG.Validate(Type, TransferWRG.Type::Replenishment);
            else
                TransferWRG.Validate(Type, TransferWRG.Type::Unknown);
        end;
        TransferWRG.Validate("Creation Date", SalesHeader.SystemCreatedAt);
        TransferWRG.Validate(Open, not SalesHeader."Completely Shipped");
        OnBeforeInsertTransfer(TransferWRG, SalesHeader);
        TransferWRG.Insert(true);
    end;

    local procedure CreateTransferBuffer(BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; var TransferWRG: Record "Transfer WRG")
    begin
        TransferWRG.Init();
        TransferWRG.Validate("Transfer Id", BETFNRestackingScanRequest.SystemId);
        TransferWRG.Validate(Code, BETFNRestackingScanRequest."Document No.");
        TransferWRG.Validate("From Location Id", WAIRManagement.GetLocationSystemId(BETFNRestackingScanRequest."From Location Code"));
        TransferWRG.Validate("To Location Id", WAIRManagement.GetLocationSystemId(BETFNRestackingScanRequest."To Location Code"));
        TransferWRG.Validate(Type, TransferWRG.Type::Redistribution);
        TransferWRG.Validate("Creation Date", BETFNRestackingScanRequest.SystemCreatedAt);
        TransferWRG.Validate(Open, true); // Restackings are always open until scanning started
        OnCreateTransferBufferFromRestackingOnBeforeInsert(TransferWRG, BETFNRestackingScanRequest);
        TransferWRG.Insert(true);
    end;

    local procedure CreateTransferLineBuffer(TransferHeader: Record "Transfer Header"; var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG")
    var
        TransferLine: Record "Transfer Line";
    begin
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("Item No.", '<>%1', '');
        TransferLine.SetFilter("Variant Code", '<>%1', '');
        TransferLine.SetFilter("Outstanding Quantity", '>%1', 0);
        TransferLine.SetRange("Derived From Line No.", 0);
        OnCreateTransferLineBufferFromTransferOrderOnBeforeFindTransferLine(TransferLine, TransferHeader);
        if TransferLine.FindSet() then begin
            CreateTransferBuffer(TransferHeader, TransferWRG);
            repeat
                TransferLineWRG.Init();
                TransferLineWRG.Validate("Transfer Id", TransferHeader.SystemId);
                TransferLineWRG.Validate("Transfer Line Id", TransferLine.SystemId);
                TransferLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(TransferLine."Item No.", TransferLine."Variant Code"));
                TransferLineWRG.Validate(Quantity, TransferLine.Quantity);
                TransferLineWRG.Validate("Quantity Shipped", TransferLine."Quantity Shipped");
                TransferLineWRG.Validate("Quantity Received", TransferLine."Quantity Received");
                OnCreateTransferLineBufferFromTransferOrderOnBeforeInsert(TransferLineWRG, TransferLine);
                TransferLineWRG.Insert(true);
            until TransferLine.Next() = 0;
        end;
    end;

    local procedure CreateTransferLineBuffer(SalesHeader: Record "Sales Header"; var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG" temporary)
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter("No.", '<>%1', '');
        SalesLine.SetFilter("Variant Code", '<>%1', '');
        SalesLine.SetFilter("Outstanding Qty. (Base)", '>%1', 0);
        OnCreateTransferLineBufferFromSalesOrderOnBeforeFindSalesLine(SalesLine, SalesHeader);
        if SalesLine.FindSet() then begin
            CreateTransferBuffer(SalesHeader, TransferWRG);
            repeat
                TransferLineWRG.Init();
                TransferLineWRG.Validate("Transfer Id", SalesHeader.SystemId);
                TransferLineWRG.Validate("Transfer Line Id", SalesLine.SystemId);
                TransferLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(SalesLine."No.", SalesLine."Variant Code"));
                TransferLineWRG.Validate(Quantity, SalesLine.Quantity);
                TransferLineWRG.Validate("Quantity Shipped", SalesLine."Quantity Shipped");
                TransferLineWRG.Validate("Quantity Received", SalesLine."Quantity Shipped");
                OnCreateTransferLineBufferFromSalesOrderOnBeforeInsert(TransferLineWRG, SalesLine);
                TransferLineWRG.Insert(true);
            until SalesLine.Next() = 0;
        end;
    end;

    local procedure CreateTransferLineBuffer(BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG")
    var
        BETFNRestackingInbound: Record "BET FN Restacking Inbound";
    begin
        BETFNRestackingInbound.SetRange("Document No.", BETFNRestackingScanRequest."Document No.");
        BETFNRestackingInbound.SetFilter("Variant Code", '<>%1', ''); // Only consider lines with variant code, as those without are not relevant for WAIR
        BETFNRestackingInbound.SetFilter(Quantity, '>%1', 0);
        OnCreateTransferLineBufferFromRestackingOnBeforeFindRestackingInbound(BETFNRestackingInbound, BETFNRestackingScanRequest);
        if BETFNRestackingInbound.FindSet() then begin
            CreateTransferBuffer(BETFNRestackingScanRequest, TransferWRG);

            repeat
                TransferLineWRG.Init();
                TransferLineWRG.Validate("Transfer Id", BETFNRestackingScanRequest.SystemId);
                TransferLineWRG.Validate("Transfer Line Id", BETFNRestackingInbound.SystemId);
                TransferLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(BETFNRestackingInbound."Item No.", BETFNRestackingInbound."Variant Code"));
                TransferLineWRG.Validate(Quantity, BETFNRestackingInbound.Quantity);
                TransferLineWRG.Validate("Quantity Shipped", 0);
                TransferLineWRG.Validate("Quantity Received", 0);
                OnCreateTransferLineBufferFromRestackingOnBeforeInsert(TransferLineWRG, BETFNRestackingInbound);
                TransferLineWRG.Insert(true);
            until BETFNRestackingInbound.Next() = 0;
        end;
    end;

    local procedure CreateTransfersWRGFromTransferHeaders(var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        TransferHeader: Record "Transfer Header";
        ExportTransferLbl: Label 'Exporting Transfers...';
    begin
        TransferHeader.Reset();
        TransferHeader.SetAutoCalcFields("BET FN Outstanding Quantity");
        OnExportTransfersOnBeforeFindTransferOrders(TransferHeader);
        if TransferHeader.FindSet() then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(TransferHeader.Count(), ExportTransferLbl);
            repeat
                CreateTransferWRGFromTransferHeader(TransferHeader, TransferWRG, TransferLineWRG);

                BETFNDialogMgt.UpdateDialog(0);
            until TransferHeader.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateTransferWRGFromTransferHeader(var TransferHeader: Record "Transfer Header"; var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG")
    begin
        if TransferHeader."BET FN Outstanding Quantity" > 0 then
            CreateTransferLineBuffer(TransferHeader, TransferWRG, TransferLineWRG);
    end;

    local procedure CreateTransfersWRGFromSalesHeaderTransCust(var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG"; var SalesHeader: Record "Sales Header"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        ExportConsignmentLbl: Label 'Exporting Consignments...';
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Transfer Customer", true);
        SalesHeader.SetAutoCalcFields("BET FN Outstanding Order Qty");
        OnExportTransfersOnBeforeFindSalesOrderConsignments(SalesHeader);
        if SalesHeader.FindSet() then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(SalesHeader.Count(), ExportConsignmentLbl);
            repeat
                CreateTransferWRGFromSalesHeader(TransferWRG, TransferLineWRG, SalesHeader);

                BETFNDialogMgt.UpdateDialog(0);
            until SalesHeader.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateTransfersWRGFromSalesHeaderShadowCust(var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG"; var SalesHeader: Record "Sales Header"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        ExportShadowLbl: Label 'Exporting Shadow Orders...';
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("BET FN Shadow Loc Customer", true);
        SalesHeader.SetAutoCalcFields("BET FN Outstanding Order Qty");
        OnExportTransfersOnBeforeFindSalesOrderShadows(SalesHeader);
        if SalesHeader.FindSet() then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(SalesHeader.Count(), ExportShadowLbl);
            repeat
                CreateTransferWRGFromSalesHeader(TransferWRG, TransferLineWRG, SalesHeader);

                BETFNDialogMgt.UpdateDialog(0);
            until SalesHeader.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreateTransferWRGFromSalesHeader(var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG"; var SalesHeader: Record "Sales Header")
    begin
        if SalesHeader."BET FN Outstanding Order Qty" > 0 then
            CreateTransferLineBuffer(SalesHeader, TransferWRG, TransferLineWRG);
    end;

    local procedure CreateTransfersWRGFromRestackingRequests(var TransferWRG: Record "Transfer WRG"; var TransferLineWRG: Record "Transfer Line WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request";
        ExportRestackingLbl: Label 'Exporting Restackings...';
    begin
        BETFNRestackingScanRequest.Reset();
        BETFNRestackingScanRequest.SetRange("Scan started", false);
        OnExportTransfersOnBeforeFindRestackings(BETFNRestackingScanRequest);
        if BETFNRestackingScanRequest.FindSet() then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNRestackingScanRequest.Count(), ExportRestackingLbl);
            repeat
                CreateTransferLineBuffer(BETFNRestackingScanRequest, TransferWRG, TransferLineWRG);

                BETFNDialogMgt.UpdateDialog(0);
            until BETFNRestackingScanRequest.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;
    #endregion Transfer

    #region Purchase 
    /// <summary>
    ///  Exports purchase orders and advices to the WAIR integration.
    /// </summary>
    /// <remarks>
    ///This procedure exports operational purchase data including:
    /// - Purchase orders with outstanding quantities
    /// - Advice headers with outstanding quantities
    /// It supports both full export and the export of only records that have not yet been synchronized.
    /// </remarks>
    /// <param name="FullLoad">Indicates whether to perform a full export or only export records that have not been previously exported.</param>
    procedure ExportPurchase(FullLoad: Boolean)
    var
        WAIREventLog: Record "WAIR Event Log";
        TempPurchaseOrderWRG: Record "Purchase Order WRG";
        TempPurchaseOrderLineWRG: Record "Purchase Order Line WRG";
        PurchaseOrderApiHandlerWRG: Codeunit "Purchase Order Api Handler WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        IsSuccessful: Boolean;
        IsHandled: Boolean;
        TotalRecords: Integer;
        FailedSendErr: Label 'Purchase export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Operational Data", WAIRDataType::Purchases, WAIRTransactionType::"Add Data");

        OnBeforeExportPurchaseOrders(IsHandled, FullLoad, TempPurchaseOrderWRG, TempPurchaseOrderLineWRG);
        if not IsHandled then begin
            CreatePurchaseOrderWRGFromPurchOrder(TempPurchaseOrderWRG, TempPurchaseOrderLineWRG, BETFNDialogMgt);
            CreatePurchaseOrderWRGFromAdvice(TempPurchaseOrderWRG, TempPurchaseOrderLineWRG, BETFNDialogMgt);
        end;

        TotalRecords := TempPurchaseOrderWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := PurchaseOrderApiHandlerWRG.Send(TempPurchaseOrderWRG, TempPurchaseOrderLineWRG, FullLoad);
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);
        if not IsSuccessful then
            Message(FailedSendErr);
    end;

    local procedure CreatePurchaseOrderBuffer(PurchaseHeader: Record "Purchase Header"; var PurchaseOrderWRG: Record "Purchase Order WRG" temporary)
    begin
        PurchaseOrderWRG.Init();
        PurchaseOrderWRG.Validate("Purchase Order Id", PurchaseHeader.SystemId);
        PurchaseOrderWRG.Validate(Code, PurchaseHeader."No.");
        PurchaseOrderWRG.Validate("Season Id", WAIRManagement.GetCollectionSystemId(PurchaseHeader."BET FN Order Season"));
        PurchaseOrderWRG.Validate("Vendor Id", WAIRManagement.GetVendorSystemId(PurchaseHeader."Buy-from Vendor No."));
        PurchaseOrderWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(PurchaseHeader."Location Code"));
        PurchaseOrderWRG.Validate("Currency Code", CurrencyLblTok); //will be deprecated
        PurchaseOrderWRG.Validate("Completely Received", PurchaseHeader."Completely Received");
        if PurchaseHeader."Order Date" <> 0D then
            PurchaseOrderWRG.Validate("Order Date", CreateDateTime(PurchaseHeader."Order Date", 120000T));
        if PurchaseHeader."Expected Receipt Date" <> 0D then
            PurchaseOrderWRG.Validate("Order Due Date", CreateDateTime(PurchaseHeader."Expected Receipt Date", 120000T));
        OnCreatePurchaseOrderBufferFromPurchaseOrderOnBeforeInsert(PurchaseOrderWRG, PurchaseHeader);
        PurchaseOrderWRG.Insert(true);
    end;

    local procedure CreatePurchaseOrderBuffer(var BETFNAdviceHeader: Record "BET FN Advice Header"; var PurchaseOrderWRG: Record "Purchase Order WRG" temporary)
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, BETFNAdviceHeader."First Order No.") then begin
            PurchaseOrderWRG.Init();
            PurchaseOrderWRG.Validate("Purchase Order Id", BETFNAdviceHeader.SystemId);
            PurchaseOrderWRG.Validate(Code, BETFNAdviceHeader."No.");
            PurchaseOrderWRG.Validate("Season Id", WAIRManagement.GetSeasonSystemId(PurchaseHeader."BET FN Order Season"));
            PurchaseOrderWRG.Validate("Vendor Id", WAIRManagement.GetVendorSystemId(BETFNAdviceHeader."Buy-from Vendor No."));
            PurchaseOrderWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(BETFNAdviceHeader."Location Code"));
            PurchaseOrderWRG.Validate("Currency Code", CurrencyLblTok); //will be deprecated
            PurchaseOrderWRG.Validate("Completely Received", BETFNAdviceHeader."Qty. Outstanding" = 0);
            if PurchaseHeader."Order Date" <> 0D then
                PurchaseOrderWRG.Validate("Order Date", CreateDateTime(PurchaseHeader."Order Date", 120000T));
            if BETFNAdviceHeader."Expected Receipt Date" <> 0D then
                PurchaseOrderWRG.Validate("Order Due Date", CreateDateTime(BETFNAdviceHeader."Expected Receipt Date", 120000T));
            OnCreatePurchaseOrderBufferFromAdviceOnBeforeInsert(PurchaseOrderWRG, BETFNAdviceHeader, PurchaseHeader);
            PurchaseOrderWRG.Insert(true);
        end;
    end;

    local procedure CreatePurchaseOrderLineBuffer(PurchaseHeader: Record "Purchase Header"; var PurchaseOrderLineWRG: Record "Purchase Order Line WRG" temporary)
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter("Outstanding Qty. (Base)", '>%1', 0);
        if PurchaseLine.FindSet() then
            repeat
                PurchaseOrderLineWRG.Init();
                PurchaseOrderLineWRG.Validate("Purchase Order Id", PurchaseHeader.SystemId);
                PurchaseOrderLineWRG.Validate("Purchase Order Line Id", PurchaseLine.SystemId);
                PurchaseOrderLineWRG.Validate("Line Number", PurchaseLine."Line No.");
                PurchaseOrderLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(PurchaseLine."No.", PurchaseLine."Variant Code"));
                PurchaseOrderLineWRG.Validate(Quantity, PurchaseLine.Quantity);
                PurchaseOrderLineWRG.Validate("Quantity Outstanding", PurchaseLine."Outstanding Quantity");
                PurchaseOrderLineWRG.Validate("Quantity To Receive", PurchaseLine."Outstanding Quantity"); //will be deprecated, for now- same as outstanding qty
                PurchaseOrderLineWRG.Validate("Unit Cost (LCY)", PurchaseLine."Unit Cost (LCY)");
                if PurchaseLine."Expected Receipt Date" <> 0D then
                    PurchaseOrderLineWRG.Validate("Planned Receipt DateTime", CreateDateTime(PurchaseLine."Expected Receipt Date", 120000T));
                PurchaseOrderLineWRG.Validate("Vat Percentage", PurchaseLine."VAT %");
                OnCreatePurchaseOrderLineBufferFromPurchOrderOnBeforeInsert(PurchaseOrderLineWRG, PurchaseLine);
                PurchaseOrderLineWRG.Insert(true);
            until PurchaseLine.Next() = 0;
    end;

    local procedure CreatePurchaseOrderLineBuffer(BETFNAdviceHeader: Record "BET FN Advice Header"; var PurchaseOrderLineWRG: Record "Purchase Order Line WRG" temporary)
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        PurchaseLine: Record "Purchase Line";
    begin
        BETFNAdviceLine.SetRange("Document No.", BETFNAdviceHeader."No.");
        BETFNAdviceLine.SetFilter("Outstanding Quantity (Base)", '>%1', 0);
        if BETFNAdviceLine.FindSet() then
            repeat
                if PurchaseLine.Get(PurchaseLine."Document Type"::Order, BETFNAdviceLine."Source No.", BETFNAdviceLine."Source Line No.") then begin
                    PurchaseOrderLineWRG.Init();
                    PurchaseOrderLineWRG.Validate("Purchase Order Id", BETFNAdviceHeader.SystemId);
                    PurchaseOrderLineWRG.Validate("Purchase Order Line Id", BETFNAdviceLine.SystemId);
                    PurchaseOrderLineWRG.Validate("Line Number", BETFNAdviceLine."Line No.");
                    PurchaseOrderLineWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(BETFNAdviceLine."Item No.", BETFNAdviceLine."Variant Code"));
                    PurchaseOrderLineWRG.Validate(Quantity, BETFNAdviceLine.Quantity);
                    PurchaseOrderLineWRG.Validate("Quantity Outstanding", BETFNAdviceLine."Outstanding Quantity");
                    PurchaseOrderLineWRG.Validate("Quantity To Receive", BETFNAdviceLine."Outstanding Quantity"); //will be deprecated, for now- same as outstanding qty
                    PurchaseOrderLineWRG.Validate("Unit Cost (LCY)", PurchaseLine."Unit Cost (LCY)");
                    if BETFNAdviceLine."Expected Receipt Date" <> 0D then
                        PurchaseOrderLineWRG.Validate("Planned Receipt DateTime", CreateDateTime(BETFNAdviceLine."Expected Receipt Date", 120000T));
                    PurchaseOrderLineWRG.Validate("Vat Percentage", PurchaseLine."VAT %");
                    OnCreatePurchaseOrderLineBufferFromAdviceOnBeforeInsert(PurchaseOrderLineWRG, BETFNAdviceLine, PurchaseLine);
                    PurchaseOrderLineWRG.Insert(true);
                end;
            until BETFNAdviceLine.Next() = 0;
    end;

    local procedure CreatePurchaseOrderWRGFromPurchOrder(var PurchaseOrderWRG: Record "Purchase Order WRG"; var PurchaseOrderLineWRG: Record "Purchase Order Line WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        PurchaseHeader: Record "Purchase Header";
        ExportPurchaseOrderLbl: Label 'Exporting Purchase Orders...';
    begin
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.SetAutoCalcFields("BET FN Total Outstd Qty Items");
        OnExportPurchasesOnBeforeFindPurchaseOrders(PurchaseHeader);
        if PurchaseHeader.FindSet() then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(PurchaseHeader.Count(), ExportPurchaseOrderLbl);
            repeat
                if PurchaseHeader."BET FN Total Outstd Qty Items" > 0 then begin
                    CreatePurchaseOrderBuffer(PurchaseHeader, PurchaseOrderWRG);
                    CreatePurchaseOrderLineBuffer(PurchaseHeader, PurchaseOrderLineWRG);
                end;

                BETFNDialogMgt.UpdateDialog(0);
            until PurchaseHeader.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    local procedure CreatePurchaseOrderWRGFromAdvice(var PurchaseOrderWRG: Record "Purchase Order WRG"; var PurchaseOrderLineWRG: Record "Purchase Order Line WRG"; var BETFNDialogMgt: Codeunit "BET FN Dialog Mgt")
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        ExportAdviceLbl: Label 'Exporting Advices...';
    begin
        BETFNAdviceHeader.Reset();
        BETFNAdviceHeader.SetAutoCalcFields("Qty. Outstanding");
        OnExportPurchasesOnBeforeFindAdvices(BETFNAdviceHeader);
        if BETFNAdviceHeader.FindSet() then begin
            Clear(BETFNDialogMgt);
            BETFNDialogMgt.OpenDialog(BETFNAdviceHeader.Count(), ExportAdviceLbl);
            repeat
                if BETFNAdviceHeader."Qty. Outstanding" > 0 then begin
                    CreatePurchaseOrderBuffer(BETFNAdviceHeader, PurchaseOrderWRG);
                    CreatePurchaseOrderLineBuffer(BETFNAdviceHeader, PurchaseOrderLineWRG);
                end;

                BETFNDialogMgt.UpdateDialog(0);
            until BETFNAdviceHeader.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;
    #endregion Purchase

    #region Stock
    /// <summary>
    /// Exports stock levels for all items and locations to the WAIR integration.
    /// </summary>
    /// <remarks>
    /// This procedure exports current stock quantities by SKU and location. 
    /// Each stock record includes the stock keeping unit, location, quantity, and a timestamp 
    /// used internally for mutation tracking in WAIR.
    /// </remarks>
    procedure ExportStocks()
    var
        WAIREventLog: Record "WAIR Event Log";
        TempStockWRG: Record "Stock WRG";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        StockApiHandlerWRG: Codeunit "Stock Api Handler WRG";
        ItemStockPrSKUandLoc: Query "Item Stock Pr SKU and Loc";
        IsHandled: Boolean;
        IsSuccessful: Boolean;
        TotalRecords: Integer;
        StockDateTime: DateTime;
        ExportStockLbl: Label 'Exporting Stock...';
        FailedSendErr: Label 'Stock export failed.';
    begin
        WAIRManagement.InitEventLog(WAIREventLog, WAIRInterfaceType::Outbound, WAIREventType::"Operational Data", WAIRDataType::Stock, WAIRTransactionType::"Add Data");

        OnBeforeExportStocks(TempStockWRG, IsHandled);
        if not IsHandled then begin
            StockDateTime := CurrentDateTime();
            ItemStockPrSKUandLoc.Open();

            BETFNDialogMgt.OpenQueryDialog(ExportStockLbl);
            while ItemStockPrSKUandLoc.Read() do begin
                TempStockWRG.Init();
                TempStockWRG.Validate("Location Id", WAIRManagement.GetLocationSystemId(ItemStockPrSKUandLoc.Location_Code));
                TempStockWRG.Validate("Stock Keeping Unit Id", WAIRManagement.GetItemVariantSystemId(ItemStockPrSKUandLoc.Item_No_, ItemStockPrSKUandLoc.Variant_Code));
                TempStockWRG.Validate("Stock DateTime", StockDateTime); //From WAIR: The stockDateTime field is only used to determine the datetime for the mutation we create on our end.
                TempStockWRG.Validate(Quantity, ItemStockPrSKUandLoc.OnHandQuantity);
                OnExportStocksOnBeforeInsertStockWRG(TempStockWRG, ItemStockPrSKUandLoc);
                TempStockWRG.Insert(true);
                BETFNDialogMgt.UpdateQueryDialogAsDonut(100);
            end;
            ItemStockPrSKUandLoc.Close();
            BETFNDialogMgt.CloseDialog();
        end;

        TotalRecords := TempStockWRG.Count();
        IsSuccessful := TotalRecords = 0;
        if TotalRecords > 0 then
            IsSuccessful := StockApiHandlerWRG.Send(TempStockWRG);
        WAIRManagement.FinishEventLog(WAIREventLog, IsSuccessful ? WAIRResult::Success : WAIRResult::Fail, TotalRecords);
        if not IsSuccessful then
            Message(FailedSendErr);
    end;
    #endregion Stock

    var
        WAIRManagement: Codeunit "WAIR Management";
        WAIRInterfaceType: Enum "WAIR Interface Type";
        WAIRTransactionType: Enum "WAIR Transaction Type";
        WAIREventType: Enum "WAIR Event Type";
        WAIRDataType: Enum "WAIR Data Type";
        WAIRResult: Enum "WAIR Result";
        CurrencyLblTok: Label 'local', Locked = true;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportTransfers(var IsHandled: Boolean; FullLoad: Boolean; var TransferWRG: Record "Transfer WRG" temporary; var TransferLineWRG: Record "Transfer Line WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportPurchaseOrders(var IsHandled: Boolean; FullLoad: Boolean; var PurchaseOrderWRG: Record "Purchase Order WRG" temporary; var PurchaseOrderLineWRG: Record "Purchase Order Line WRG" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransfer(var TransferWRG: Record "Transfer WRG" temporary; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExportStocks(var StockWRG: Record "Stock WRG" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportTransfersOnBeforeFindTransferOrders(var TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportTransfersOnBeforeFindSalesOrderConsignments(var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportTransfersOnBeforeFindSalesOrderShadows(var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportTransfersOnBeforeFindRestackings(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportPurchasesOnBeforeFindPurchaseOrders(var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportPurchasesOnBeforeFindAdvices(var BETFNAdviceHeader: Record "BET FN Advice Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferBufferFromTransferHeaderOnBeforeInsert(var TransferWRG: Record "Transfer WRG" temporary; TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferBufferFromRestackingOnBeforeInsert(var TransferWRG: Record "Transfer WRG" temporary; BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnExportStocksOnBeforeInsertStockWRG(var StockWRG: Record "Stock WRG" temporary; ItemStockPrSKUandLoc: Query BeTerna.Fashion.WAIRConnector."Item Stock Pr SKU and Loc")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseOrderLineBufferFromAdviceOnBeforeInsert(var PurchaseOrderLineWRG: Record "Purchase Order Line WRG" temporary; BETFNAdviceLine: Record "BET FN Advice Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseOrderLineBufferFromPurchOrderOnBeforeInsert(var PurchaseOrderLineWRG: Record "Purchase Order Line WRG" temporary; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseOrderBufferFromAdviceOnBeforeInsert(var PurchaseOrderWRG: Record "Purchase Order WRG" temporary; BETFNAdviceHeader: Record "BET FN Advice Header"; PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseOrderBufferFromPurchaseOrderOnBeforeInsert(var PurchaseOrderWRG: Record "Purchase Order WRG" temporary; PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferLineBufferFromRestackingOnBeforeInsert(var TransferLineWRG: Record "Transfer Line WRG" temporary; BETFNRestackingInbound: Record "BET FN Restacking Inbound")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferLineBufferFromSalesOrderOnBeforeInsert(var TransferLineWRG: Record "Transfer Line WRG" temporary; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferLineBufferFromTransferOrderOnBeforeInsert(var TransferLineWRG: Record "Transfer Line WRG" temporary; TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferLineBufferFromTransferOrderOnBeforeFindTransferLine(var TransferLine: Record "Transfer Line"; TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferLineBufferFromSalesOrderOnBeforeFindSalesLine(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateTransferLineBufferFromRestackingOnBeforeFindRestackingInbound(var BETFNRestackingInbound: Record "BET FN Restacking Inbound"; BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request")
    begin
    end;
}