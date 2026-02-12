/// <summary>
/// Codeunit creates the transfer orders for an item request document.
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079298 "BET FN Item Request Process"
{
    TableNo = "BET FN Item Request Header";
    Access = Public;
    Permissions = tabledata "BET FN Item Request Header" = rm,
                      tabledata "BET FN Item Request Line" = rm,
                      tabledata "BET FN Item Request Setup" = r,
                      tabledata "Location" = r,
                      tabledata "Transfer Header" = rmi,
                      tabledata "Transfer Line" = ri,
                      tabledata "Transfer Route" = r;

    trigger OnRun()
    begin
        Code(Rec);
    end;

    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        GotItemRequestSetup: Boolean;

    /// <summary>
    /// Cancel the outstanding quantity of one item request line or disable the cancellation again.
    /// </summary>
    /// <param name="BETFNItemRequestLine">The selected item request line.</param>
    /// <param name="IsCancel"> if true then Cancel the outstanding quantity of the line, if false then disable the Cancellation</param>
    procedure CancelSelectedLines(BETFNItemRequestLine: Record "BET FN Item Request Line"; IsCancel: Boolean)
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        TransferLine: Record "Transfer Line";
        QutstQtyCantCanceledErr: Label 'Transfer order lines exist %1 %2. The outstanding quantities can only be cancelled after the transfer order has been completed', Comment = '%1 = TransferLine."BET FN Source No", %2 = TransferLine."BET FN Source Line No';
    begin
        BETFNItemRequestHeader.Get(BETFNItemRequestLine."Document No.");
        BETFNItemRequestHeader.TestField(Status, BETFNItemRequestHeader.Status::Open);

        if IsCancel then begin
            // Cancel Outst. Quantities
            TransferLine.Reset();
            TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
            TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
            TransferLine.SetRange("BET FN Source Line No", BETFNItemRequestLine."Line No.");
            if not TransferLine.IsEmpty() then begin
                TransferLine.FindFirst();
                Error(QutstQtyCantCanceledErr, TransferLine."Document No.", TransferLine."Line No.");
            end;

            BETFNItemRequestLine."Canceled Quantity" += BETFNItemRequestLine."Outstanding Quantity";
            BETFNItemRequestLine."Outstanding Quantity" := 0;
            BETFNItemRequestLine.Validate(Canceled, true);
            BETFNItemRequestLine.Modify();
        end else begin
            // Disable Cancellation
            BETFNItemRequestLine."Outstanding Quantity" += BETFNItemRequestLine."Canceled Quantity";
            BETFNItemRequestLine."Canceled Quantity" := 0;
            BETFNItemRequestLine.Validate(Canceled, false);
            BETFNItemRequestLine.Modify();
        end;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="BETFNItemRequestHeader"></param>
    /// <param name="BETFNItemRequestLine"></param>
    /// <param name="IsForwarding">true, if transfer order will be created from an existing but forwarded transfer order. outstanding qty will be used as qty in the new transfer order</param>
    procedure CreateTransferOrder(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var BETFNItemRequestLine: Record "BET FN Item Request Line"; IsForwarding: Boolean)
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
    begin
        if BETFNItemRequestLine.FindSet(true) then begin
            CreateTransferHeader(TransferHeader, BETFNItemRequestHeader."Location Code", BETFNItemRequestLine."Transfer-from Code", BETFNItemRequestHeader."No.");
            repeat
                CreateTransferLine(TransferHeader, TransferLine, BETFNItemRequestLine, IsForwarding);
            until BETFNItemRequestLine.Next() = 0;

            if CheckReleaseTransferOrder() then
                ReleaseTransferOrder(TransferHeader);
        end;
    end;

    /// <summary>
    /// Update "quantity received" on item request line
    /// </summary>
    /// <param name="TransferLine"></param>
    procedure UpdateItemRequestOnTransferReceipt(var TransferLine: Record "Transfer Line")
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferHeader: Record "Transfer Header";
        IsHandled: Boolean;
    begin
        OnBeforeUpdateItemRequestOnTransferReceipt(TransferLine, IsHandled);
        if IsHandled then
            exit;

        if TransferLine."BET FN Source Type" <> Database::"BET FN Item Request Line" then
            exit;

        BETFNItemRequestLine.ReadIsolation := BETFNItemRequestLine.ReadIsolation::UpdLock;

        if BETFNItemRequestLine.Get(TransferLine."BET FN Source No", TransferLine."BET FN Source Line No") then begin
            BETFNItemRequestLine.Validate("Quantity Received", BETFNItemRequestLine."Quantity Received" + TransferLine."Quantity Received");
            BETFNItemRequestLine.Modify();

            TransferHeader.Get(TransferLine."Document No.");

            BETFNItemRequestHeader.ReadIsolation := BETFNItemRequestHeader.ReadIsolation::UpdLock;
            BETFNItemRequestHeader.Get(TransferLine."BET FN Source No");
            BETFNItemRequestHeader."Last Receipt Date" := TransferHeader."Posting Date";
            BETFNItemRequestHeader.Modify();
        end;
    end;

    /// <summary>
    /// Update "quantity shipped" and "Outstanding Quantity" on item request line
    /// </summary>
    /// <param name="TransferLine"></param>
    procedure UpdateItemRequestOnTransferShipment(var TransferLine: Record "Transfer Line")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        IsHandled: Boolean;
    begin
        OnBeforeUpdateItemRequestOnTransferShipment(TransferLine, IsHandled);
        if IsHandled then
            exit;

        if TransferLine."BET FN Source Type" <> Database::"BET FN Item Request Line" then
            exit;

        BETFNItemRequestLine.ReadIsolation := BETFNItemRequestLine.ReadIsolation::UpdLock;

        if BETFNItemRequestLine.Get(TransferLine."BET FN Source No", TransferLine."BET FN Source Line No") then begin
            BETFNItemRequestLine."Quantity Shipped" := BETFNItemRequestLine."Quantity Shipped" + TransferLine."Quantity Shipped";
            BETFNItemRequestLine."Outstanding Quantity" := BETFNItemRequestLine."Outstanding Quantity" - TransferLine."Quantity Shipped";
            BETFNItemRequestLine.Modify();
        end;
    end;

    local procedure CheckOutstandingQuantities(BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        NoOutstQtyErr: Label 'Item request %1 has no outstanding quantity.', Comment = '%1: Item request';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.SetFilter("Outstanding Quantity", '>0');
        if BETFNItemRequestLine.IsEmpty() then
            Error(NoOutstQtyErr, BETFNItemRequestHeader."No.")
    end;

    local procedure CheckQuantitiesInTransferOrders(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        NoOutstQtyErr: Label 'Item request %1 has no outstanding quantity that is not covered by one transfer order.', Comment = '%1: Item request';
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet() then
            repeat
                BETFNItemRequestLine.CalcFields("Quantity In Transfer Orders");
                if BETFNItemRequestLine."Outstanding Quantity" - (BETFNItemRequestLine."Quantity In Transfer Orders" - GetShippedQty(BETFNItemRequestLine)) > 0 then
                    exit;
            until BETFNItemRequestLine.Next() = 0;
        Error(NoOutstQtyErr, BETFNItemRequestHeader."No.")
    end;

    local procedure CheckReleaseTransferOrder(): Boolean
    begin
        GetItemRequestSetup();
        if BETFNItemRequestSetup."Release Transfer Orders" then
            exit(true)
        else
            exit(false);
    end;

    local procedure Code(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
        NotReleasedErr: Label 'The document status must be open or released.';
    begin
        if BETFNItemRequestHeader.Status = BETFNItemRequestHeader.Status::Open then
            BETFNReleaseItemRequest.PerformManualCheckAndRelease(BETFNItemRequestHeader);
        if BETFNItemRequestHeader.Status <> BETFNItemRequestHeader.Status::Released then
            Error(NotReleasedErr);

        CheckReleaseTransferOrder();
        CheckOutstandingQuantities(BETFNItemRequestHeader);
        CheckQuantitiesInTransferOrders(BETFNItemRequestHeader);
        CreateTransferOrder(BETFNItemRequestHeader);
    end;

    local procedure CreateTransferHeader(var TransferHeader: Record "Transfer Header"; TransferToCode: Code[10]; TransferFromCode: Code[10]; DocumentNo: Code[20])
    var
        TransferRoute: Record "Transfer Route";
        InTransitCode: Code[10];
        ShippingAgentCode: Code[10];
        ShippingAgentServiceCode: Code[10];
    begin
        TransferHeader.Reset();
        TransferHeader.Init();
        TransferHeader."No." := '';
        TransferHeader.Insert(true);
        TransferHeader.Validate("Transfer-from Code", TransferFromCode);
        TransferHeader.Validate("Transfer-to Code", TransferToCode);
        TransferHeader."Shipment Date" := WorkDate();

        TransferRoute.GetTransferRoute(TransferFromCode, TransferToCode, InTransitCode, ShippingAgentCode, ShippingAgentServiceCode);
        TransferHeader.Validate("In-Transit Code", InTransitCode);
        TransferHeader.Validate("Shipping Agent Code", ShippingAgentCode);
        TransferHeader.Validate("Shipping Agent Service Code", ShippingAgentServiceCode);
        TransferHeader.Validate("BET FN Source Type", Database::"BET FN Item Request Header");
        TransferHeader.Validate("BET FN Source Type2", "BET FN Trans Order Source Type"::"Item Request");
        TransferHeader.Validate("BET FN Source No", DocumentNo);
        TransferHeader.Modify();
    end;

    local procedure CreateTransferLine(var TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line"; var BETFNItemRequestLine: Record "BET FN Item Request Line"; IsForwarding: Boolean)
    begin
        TransferLine.Init();
        TransferLine.Validate("Document No.", TransferHeader."No.");
        TransferLine."Line No." := BETFNItemRequestLine."Line No.";

        TransferLine."Transfer-from Code" := TransferHeader."Transfer-from Code";
        TransferLine."Transfer-to Code" := TransferHeader."Transfer-to Code";

        TransferLine.Validate("Item No.", BETFNItemRequestLine."Item No.");
        TransferLine.Validate("BET FN Colour", BETFNItemRequestLine.Colour);
        TransferLine.Validate("BET FN Size Run", BETFNItemRequestLine."Size Run");
        TransferLine.Validate("BET FN Size", BETFNItemRequestLine.Size);
        TransferLine.Validate("Variant Code", BETFNItemRequestLine."Variant Code");
        TransferLine.Validate("BET FN GTIN Code", BETFNItemRequestLine."GTIN Code");

        if IsForwarding then
            // based on existing but forwarded transfer order
            TransferLine.Validate(Quantity, BETFNItemRequestLine.Quantity)
        else
            // new transfer order that is crated from a item request line and not from a forwarding process.
            if BETFNItemRequestLine."Canceled Quantity" = 0 then
                TransferLine.Validate(Quantity, BETFNItemRequestLine.Quantity)
            // new transfer order must contain the outstanding qty but not the qty that is already contained in existing transfer orders.
            else
                TransferLine.Validate(Quantity, BETFNItemRequestLine."Canceled Quantity");

        TransferLine.Validate("BET FN Source Type", Database::"BET FN Item Request Line");
        TransferLine.Validate("BET FN Source No", BETFNItemRequestLine."Document No.");
        TransferLine.Validate("BET FN Source Line No", BETFNItemRequestLine."Line No.");

        OnBeforeInsertTransferLine(TransferHeader, TransferLine, BETFNItemRequestLine, IsForwarding);
        TransferLine.Insert();

        BETFNItemRequestLine."Target Type" := Database::"Transfer Header";
        BETFNItemRequestLine."Target No." := TransferLine."Document No.";
        BETFNItemRequestLine."Target Line No." := TransferLine."Line No.";
        BETFNItemRequestLine.Validate("Expected Receipt Date", TransferLine."Receipt Date");
        BETFNItemRequestLine.Modify();
    end;

    local procedure CreateTransferOrder(var BETFNItemRequestHeader: Record "BET FN Item Request Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TempLocationBuffer: Record Location temporary;
        Counter: Integer;
        TransferOrderCreatedMsg: Label '%1 Transfer orders created.', Comment = '%1: No. of transfer orders';
        IsHandled: Boolean;
    begin
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        if BETFNItemRequestLine.FindSet(true) then
            repeat
                if not TempLocationBuffer.Get(BETFNItemRequestLine."Transfer-from Code") then begin
                    TempLocationBuffer.Init();
                    TempLocationBuffer.Code := BETFNItemRequestLine."Transfer-from Code";
                    TempLocationBuffer.Insert();
                end;
            until BETFNItemRequestLine.Next() = 0;

        Counter := 0;
        TempLocationBuffer.Reset();
        if TempLocationBuffer.FindSet() then
            repeat
                IsHandled := false;
                OnBeforeCreateTransferOder(TempLocationBuffer, BETFNItemRequestHeader, Counter, IsHandled);
                if not IsHandled then begin
                    BETFNItemRequestLine.Reset();
                    BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
                    BETFNItemRequestLine.SetRange("Transfer-from Code", TempLocationBuffer.Code);
                    BETFNItemRequestLine.SetRange(Canceled, false);
                    BETFNItemRequestLine.CalcFields("Quantity In Transfer Orders");
                    BETFNItemRequestLine.SetFilter("Quantity In Transfer Orders", '<>%1', BETFNItemRequestLine.Quantity);
                    BETFNItemRequestLine.SetFilter("Outstanding Quantity", '>0');
                    CreateTransferOrder(BETFNItemRequestHeader, BETFNItemRequestLine, false);
                    Counter := Counter + 1;
                end;
            until TempLocationBuffer.Next() = 0;

        ShowNotification(StrSubstNo(TransferOrderCreatedMsg, Counter));
    end;

    local procedure ReleaseTransferOrder(TransferHeader: Record "Transfer Header")
    var
        ReleaseTransferDocument: Codeunit "Release Transfer Document";
    begin
        ReleaseTransferDocument.Run(TransferHeader);
    end;

    local procedure ShowNotification(Message: Text)
    var
        MyNotification: Notification;
    begin
        MyNotification.Message := Message;
        MyNotification.Scope := NotificationScope::LocalScope;
        MyNotification.Send();
    end;

    local procedure GetShippedQty(BETFNItemRequestLine: Record "BET FN Item Request Line"): Decimal
    var
        TransferLine: Record "Transfer Line";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("BET FN Source Type", Database::"BET FN Item Request Line");
        TransferLine.SetRange("BET FN Source No", BETFNItemRequestLine."Document No.");
        TransferLine.SetRange("Line No.", BETFNItemRequestLine."Line No.");
        TransferLine.CalcSums("Quantity Shipped");
        exit(TransferLine."Quantity Shipped")
    end;

    local procedure GetItemRequestSetup()
    begin
        if not GotItemRequestSetup then
            BETFNItemRequestSetup.Get();
        GotItemRequestSetup := true;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateItemRequestOnTransferShipment(var TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateItemRequestOnTransferReceipt(var TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateTransferOder(var Location: Record Location; var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var Counter: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferLine(var TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line"; var BETFNItemRequestLine: Record "BET FN Item Request Line"; IsForwarding: Boolean)
    begin
    end;
}