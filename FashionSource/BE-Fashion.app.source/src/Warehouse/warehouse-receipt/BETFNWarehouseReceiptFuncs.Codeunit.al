/// <summary>
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5138690 "BET FN Warehouse Receipt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Warehouse Rcpt Ln Mtx" = rd,
                      tabledata "Warehouse Request" = r,
                      tabledata "Warehouse Receipt Header" = r;

    /// <summary>
    /// GetOrderLines_FN.
    /// </summary>
    /// <param name="WhseReceiptHeader_PT">Record "Warehouse Receipt Header".</param>
    procedure GetOrderLines_FN(WhseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        PurchLinSel_LP: Page "BET FN Purchase Lines Selctn";
    begin
        Clear(PurchLinSel_LP);
        PurchLinSel_LP.SetValuesFromWhseReceipt(WhseReceiptHeader_PT);
        PurchLinSel_LP.LookupMode(true);
        PurchLinSel_LP.RunModal();
    end;

    /// <summary>
    /// LookUpPurchOrder_FN.
    /// </summary>
    /// <param name="WarehouseReceiptHeader_PT">VAR Record "Warehouse Receipt Header".</param>
    /// <param name="PurchOrder_P">VAR Code[20].</param>
    procedure LookUpPurchOrder_FN(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var PurchOrder_P: Code[20])
    var
        WarehouseRequest_LT: Record "Warehouse Request";
    begin
        // Lookup purchase order or advice no. from open warehouse requests
        WarehouseReceiptHeader_PT.TestField("BET FN Vendor No");
        WarehouseReceiptHeader_PT.TestField("Location Code");

        WarehouseRequest_LT.Reset();
        WarehouseRequest_LT.FilterGroup(2);
        WarehouseRequest_LT.SetRange(Type, WarehouseRequest_LT.Type::Inbound);
        WarehouseRequest_LT.SetRange("Document Status", WarehouseRequest_LT."Document Status"::Released);
        WarehouseRequest_LT.SetRange("Destination Type", WarehouseRequest_LT."Destination Type"::Vendor);
        WarehouseRequest_LT.SetRange("Destination No.", WarehouseReceiptHeader_PT."BET FN Vendor No");
        WarehouseRequest_LT.SetRange("Location Code", WarehouseReceiptHeader_PT."Location Code");
        WarehouseRequest_LT.SetRange("BET FN Currency Code", WarehouseReceiptHeader_PT."BET FN Currency Code");
        WarehouseRequest_LT.SetRange("Completely Handled", false);
        WarehouseRequest_LT.FilterGroup(0);
        if Page.RunModal(0, WarehouseRequest_LT) = Action::LookupOK then
            PurchOrder_P := WarehouseRequest_LT."Source No.";
    end;

    /// <summary>
    /// ValidatePurchOrderNo.
    /// </summary>
    /// <param name="WarehouseReceiptHeader_PT">VAR Record "Warehouse Receipt Header".</param>
    /// <param name="WarehouseRequest_PT">VAR Record "Warehouse Request".</param>
    /// <param name="PurchOrder_P">VAR Code[20].</param>
    procedure ValidatePurchOrderNo(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var WarehouseRequest_PT: Record "Warehouse Request"; var PurchOrder_P: Code[20])
    var
        IsHandled: Boolean;
        RequestErr: Label 'No warehouse request was found.';
    begin
        OnBeforeValidatePurchOrderNo(WarehouseReceiptHeader_PT, WarehouseRequest_PT, PurchOrder_P, IsHandled);
        if IsHandled then
            exit;

        // Check if Purchase Order or Advice exists for entered Document No.
        Clear(WarehouseRequest_PT);
        if PurchOrder_P <> '' then begin
            // check warehouse receipt
            WarehouseRequest_PT.Reset();
            WarehouseRequest_PT.SetRange(Type, WarehouseRequest_PT.Type::Inbound);
            WarehouseRequest_PT.SetRange("Source No.", PurchOrder_P);
            WarehouseRequest_PT.SetRange("Document Status", WarehouseRequest_PT."Document Status"::Released);
            WarehouseRequest_PT.SetRange("Destination Type", WarehouseRequest_PT."Destination Type"::Vendor);
            WarehouseRequest_PT.SetRange("Destination No.", WarehouseReceiptHeader_PT."BET FN Vendor No");
            WarehouseRequest_PT.SetRange("Location Code", WarehouseReceiptHeader_PT."Location Code");
            WarehouseRequest_PT.SetRange("BET FN Currency Code", WarehouseReceiptHeader_PT."BET FN Currency Code");
            WarehouseRequest_PT.SetRange("Completely Handled", false);
            if not WarehouseRequest_PT.FindFirst() then
                Error(RequestErr);
        end;
    end;

    /// <summary>
    /// GetSourceDocument_FN.
    /// </summary>
    /// <param name="WarehouseReceiptHeader_PT">VAR Record "Warehouse Receipt Header".</param>
    /// <param name="PurchOrder_P">VAR Code[20].</param>
    procedure GetSourceDocument_FN(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var PurchOrder_P: Code[20])
    var
        WarehouseRequest_LT: Record "Warehouse Request";
        GetSourceAdvices_LR: Report "BET FN Get Source Advices";
        GetSourceDocuments_LR: Report "Get Source Documents";
        ConfirmManagement: Codeunit "Confirm Management";
        Notification_LN: Notification;
        GetPurchaseOrderToWarehouseReceiptQst: Label 'Would you like to get the purchase order or advice %1 to the warehouse receipt?', Comment = '%1';
        NoLinesFoundMsg: Label 'No lines where found for %1.', Comment = '%1';
        PurchaseOrderNoMustContainValueErr: Label 'Purch. Order No./Advice No. must contain a value.';
    begin
        if PurchOrder_P = '' then begin
            Notification_LN.Message(PurchaseOrderNoMustContainValueErr);
            Notification_LN.Send();
            exit;
        end;

        if not ConfirmManagement.GetResponse(StrSubstNo(GetPurchaseOrderToWarehouseReceiptQst, PurchOrder_P), false) then
            exit;

        // Find warehouse request for PurchOrder_P
        ValidatePurchOrderNo(WarehouseReceiptHeader_PT, WarehouseRequest_LT, PurchOrder_P);

        if WarehouseRequest_LT."Source No." <> '' then begin
            if WarehouseRequest_LT."Source Document" = WarehouseRequest_LT."Source Document"::"BET FN Advice" then begin
                // warehouse request from advice
                GetSourceAdvices_LR.UseRequestPage(false);
                GetSourceAdvices_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_PT);
                GetSourceAdvices_LR.SetTableView(WarehouseRequest_LT);
                GetSourceAdvices_LR.SetHideDialog(true);
                GetSourceAdvices_LR.RunModal();
                PurchOrder_P := '';
            end else begin
                // warehouse request from purchase order
                GetSourceDocuments_LR.SetSuppressCommit(true);
                GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_PT);
                GetSourceDocuments_LR.UseRequestPage(false);
                GetSourceDocuments_LR.SetTableView(WarehouseRequest_LT);
                GetSourceDocuments_LR.RunModal();
                WarehouseReceiptHeader_PT.Get(WarehouseReceiptHeader_PT."No.");
                WarehouseReceiptHeader_PT."BET FN Source Type" := Database::"Purchase Line";
                PurchOrder_P := '';
            end;
        end else
            Message(NoLinesFoundMsg, PurchOrder_P);

        OnAfterGetSourceDocument_FN(WarehouseReceiptHeader_PT, PurchOrder_P);
    end;

    /// <summary>
    /// ShowAvailability_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure ShowAvailability_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        Matrix_LT: Record "BET FN Warehouse Rcpt Ln Mtx";
        Matrix_LP: Page "BET FN Warehouse Rcpt Ln Mtx";
    begin
        WarehouseReceiptLine_PT.TestField("Item No.");
        WarehouseReceiptLine_PT.TestField("BET FN Colour");
        WarehouseReceiptLine_PT.TestField("BET FN Size Run");

        Matrix_LT.Reset();
        Matrix_LT.SetRange("Warehouse Receipt No.", WarehouseReceiptLine_PT."No.");
        Matrix_LT.DeleteAll();
        Commit(); // persist the deletion before opening the page
        Clear(Matrix_LP);
        Matrix_LP.SetRecord(WarehouseReceiptLine_PT);
        Matrix_LP.RunModal();
    end;

    /// <summary>
    /// CallEnterMatrix_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure CallEnterMatrix_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    begin
        WarehouseReceiptLine_PT.TestField("Location Code");
        WarehouseReceiptLine_PT.TestField("BET FN Vendor No");
        ShowAvailability_FN(WarehouseReceiptLine_PT);
    end;

    /// <summary>
    /// GetOrderLinesFromReceiptLine_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure GetOrderLinesFromReceiptLine_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        PurchLinSel_LP: Page "BET FN Purchase Lines Selctn";
    begin
        Clear(PurchLinSel_LP);
        PurchLinSel_LP.SetValuesFromWhseReceiptLine(WarehouseReceiptLine_PT);
        PurchLinSel_LP.LookupMode(true);
        PurchLinSel_LP.RunModal();
    end;

    /// <summary>
    /// CallEnterNewSize_FN.
    /// </summary>
    /// <param name="WarehouseReceiptLine_PT">VAR Record "Warehouse Receipt Line".</param>
    procedure CallEnterNewSize_FN(var WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        WhsRecInsNotOrderedPos_LR: Report "BET FN Whse Rcpt Not Ordrd Pos";
    begin
        WarehouseReceiptLine_PT.TestField("Item No.");
        Clear(WhsRecInsNotOrderedPos_LR);
        WhsRecInsNotOrderedPos_LR.GetWhsReceiptLine(WarehouseReceiptLine_PT);
        WhsRecInsNotOrderedPos_LR.RunModal();
    end;

    procedure SetCreateAdviceAllowed(Location_P: Code[10]; IsSourceAdvice: Boolean; var CreateAdviceAllowed: Boolean)
    var
        Location_LT: Record Location;
    begin
        if Location_LT.Get(Location_P) then
            CreateAdviceAllowed := (not IsSourceAdvice and (Location_LT."BET FN Advice Def Target Loc" <> '') and Location_LT."BET FN Advice Location")
        else
            CreateAdviceAllowed := false;
    end;

    procedure IsBinMandatory(Location_P: Code[10]; var IsBinMandantory: Boolean)
    var
        Location_LT: Record Location;
    begin
        IsBinMandantory := (Location_P <> '') and
                             Location_LT.Get(Location_P) and
                             Location_LT."Bin Mandatory";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidatePurchOrderNo(var WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var WarehouseRequest_PT: Record "Warehouse Request"; var PurchOrder_P: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetSourceDocument_FN(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var PurchOrderNo: Code[20])
    begin
    end;
}

