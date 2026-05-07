/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079302 "BET FN Rej. Transfer Order Mgt"
{
    TableNo = "Transfer Header";
    Access = Public;
    Permissions = tabledata "BET FN Item Request Header" = rm,
                      tabledata "BET FN Item Request Line" = rmi,
                      tabledata "BET FN Item Request Setup" = r,
                      tabledata "BET FN Trans Order Rejection" = ri,
                      tabledata "Location" = r,
                      tabledata "Transfer Header" = rd,
                      tabledata "Transfer Line" = r;

    trigger OnRun()
    begin
        Code(Rec);
    end;

    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        // ItemRequestHeaderRead: Boolean;
        GotItemRequestSetup: Boolean;

    local procedure "Code"(var TransferHeader: Record "Transfer Header")
    var
        InTransitQtyExitsErr: Label 'Transfer Order %1 cannot be cancelled because there are quantities in transit!', Comment = '%1: Transfer order no';
        NotRejectedErr: Label 'Transfer Order Type %1 cannot be cancelled.', Comment = '%1: Transfer order type';
    begin
        if CheckTransferOrderInTransitQtyExists(TransferHeader) then
            Error(InTransitQtyExitsErr, TransferHeader."No.");

        case TransferHeader."BET FN Source Type2" of
            TransferHeader."BET FN Source Type2"::"Item Request":
                if CheckCompleteReject(TransferHeader) then begin
                    RejectItemRequest(TransferHeader, true);
                    TransferHeader.Delete(true);
                end else
                    RejectItemRequest(TransferHeader, false);
            else
                Error(NotRejectedErr, Format(TransferHeader."BET FN Source Type2"));
        end;
    end;

    /// <summary>
    /// Will Reject an released and not posted Transfer Order created from the Item Request. Rejects the lines and quantity that are specified in the item request document but not findable in the transfer order. If there is no difference, the whole transfer order will be rejected.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="isCompleteReject">Specifies whether the transfer order should be rejected completely.</param>
    local procedure RejectItemRequest(var TransferHeader: Record "Transfer Header"; isCompleteReject: Boolean)
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferLine: Record "Transfer Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleaseTransferDocument: Codeunit "Release Transfer Document";
        QtyTooHighErr: Label 'The quantity (%1) of the Transfer Line %2 is higher than the quantity (%3) on the Item Request Line %4. That is not allowed!', Comment = '%1; %2; %3; %4';
        RejectTransferOrderCompletelyQst: Label 'Are you sure you want to reject the transfer %1 order completely?', Comment = '%1 = transfer order no';
        RejectTransferOrderMsg: Label 'Rejection of the transfer order is in process.';
        RejectTransferOrderPartlyQst: Label 'Are you sure you want to reject the transfer order %1 partly?', Comment = '%1 = transfer order no';
    begin
        if GuiAllowed() then begin
            if isCompleteReject then
                if not ConfirmManagement.GetResponse(StrSubstNo(RejectTransferOrderCompletelyQst, TransferHeader."No."), false) then
                    Error('');
            if not isCompleteReject then
                if not ConfirmManagement.GetResponse(StrSubstNo(RejectTransferOrderPartlyQst, TransferHeader."No."), false) then
                    Error('');
        end;

        if not CheckCancelReasonCode(TransferHeader, GuiAllowed()) then
            exit;

        if TransferHeader.Status = TransferHeader.Status::Released then
            ReleaseTransferDocument.Reopen(TransferHeader);

        BETFNItemRequestHeader.Get(TransferHeader."BET FN Source No");
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.SetRange("Target No.", TransferHeader."No.");

        // Set cancel qty on item request lines        
        if BETFNItemRequestLine.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNItemRequestLine.Count(), RejectTransferOrderMsg);
            repeat
                BETFNDialogMgt.UpdateDialog(0);

                if isCompleteReject then begin
                    BETFNItemRequestLine."Canceled Quantity" := BETFNItemRequestLine.Quantity;
                    BETFNItemRequestLine."Outstanding Quantity" := 0;
                    BETFNItemRequestLine."Canceled By Location" := BETFNItemRequestLine."Transfer-from Code";
                    BETFNItemRequestLine."Transfer-from Code" := '';
                    BETFNItemRequestLine.Canceled := true;
                    BETFNItemRequestLine.Modify();
                end else
                    if TransferLine.Get(BETFNItemRequestLine."Target No.", BETFNItemRequestLine."Target Line No.") then begin
                        if (BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity" > TransferLine."Outstanding Quantity") then begin
                            BETFNItemRequestLine."Cancel Reason Code" := TransferLine."BET FN Cancel Reason Code";
                            BETFNItemRequestLine."Canceled Quantity" := BETFNItemRequestLine.Quantity - TransferLine."Outstanding Quantity";
                            BETFNItemRequestLine."Outstanding Quantity" := BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity";
                            BETFNItemRequestLine."Canceled By Location" := BETFNItemRequestLine."Transfer-from Code";
                            BETFNItemRequestLine.Canceled := true;
                            BETFNItemRequestLine.Modify();
                        end else
                            if BETFNItemRequestLine.Quantity < TransferLine."Outstanding Quantity" then
                                Error(QtyTooHighErr, TransferLine."Outstanding Quantity", TransferLine."Line No.", BETFNItemRequestLine.Quantity, BETFNItemRequestLine."Line No.");
                    end else begin // no transfer line found for item request line
                        BETFNItemRequestLine."Canceled Quantity" := BETFNItemRequestLine.Quantity;
                        BETFNItemRequestLine."Outstanding Quantity" := 0;
                        BETFNItemRequestLine."Canceled By Location" := BETFNItemRequestLine."Transfer-from Code";
                        BETFNItemRequestLine."Transfer-from Code" := '';
                        BETFNItemRequestLine.Canceled := true;
                        BETFNItemRequestLine.Modify();
                    end;
            until BETFNItemRequestLine.Next() = 0;
        end;
        BETFNDialogMgt.CloseDialog();

        // forwarding canceled qty if specified
        if CheckForwardingIsActiv() then
            ForwardingCanceledItemRequestQty(BETFNItemRequestHeader, TransferHeader);

        if not isCompleteReject then
            CreateRejectionSuccessfulNotification(TransferHeader)
    end;

    /// <summary>
    /// Forwards a canceled Transfer Order created by an item request to another transfer order with a new transfer-from location. Calculation of this new transfer-from location is specified by the interface "BET FN Item Request Location".
    /// </summary>
    /// <param name="BETFNItemRequestHeader"></param>
    /// <param name="TransferHeader"></param>
    local procedure ForwardingCanceledItemRequestQty(var BETFNItemRequestHeader: Record "BET FN Item Request Header"; var TransferHeader: Record "Transfer Header")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNItemRequestLineNew: Record "BET FN Item Request Line";
        TempBETFNItemRequestLineBuffer: Record "BET FN Item Request Line" temporary;
        TempLocationBuffer: Record Location temporary;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
        BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
        ConfirmManagement: Codeunit "Confirm Management";
        NewTransferFromLocationCode: Code[10];
        NextLineNo: Integer;
        DeleteTransferOrderAndRejectItemRequestQst: Label 'No new location found for item %1, colour %2, size run %3, size %4. Reject transfer order anyway?', Comment = '%1, %2, %3, %4';
        ForwardingProcessMsg: Label 'Forwarding canceled item request qty';
    begin
        BETFNItemRequestHeader.Get(TransferHeader."BET FN Source No");
        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.SetRange("Target No.", TransferHeader."No.");
        BETFNItemRequestLine.SetRange(Canceled, true);

        if BETFNItemRequestLine.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNItemRequestLine.Count(), ForwardingProcessMsg);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                CreateTransferOrderRejectionLine(TransferHeader, BETFNItemRequestLine);
                NewTransferFromLocationCode := BETFNReleaseItemRequest.CalcTransferFromLocation(BETFNItemRequestLine);

                if NewTransferFromLocationCode = '' then begin
                    if not ConfirmManagement.GetResponse(StrSubstNo(DeleteTransferOrderAndRejectItemRequestQst, BETFNItemRequestLine."Item No.", BETFNItemRequestLine.Colour, BETFNItemRequestLine."Size Run", BETFNItemRequestLine.Size), false) then
                        Error('');

                    NewTransferFromLocationCode := BETFNItemRequestLine."Transfer-from Code";
                end;

                // buffer modified item request lines to create new transfer order(s) and forward the canceled quantities
                if BETFNItemRequestLine.Quantity = BETFNItemRequestLine."Canceled Quantity" then begin
                    BETFNItemRequestLine.ReadIsolation := BETFNItemRequestLine.ReadIsolation::UpdLock;

                    BETFNItemRequestLine."Transfer-from Code" := NewTransferFromLocationCode;
                    BETFNItemRequestLine."Cancel Reason Code" := '';
                    BETFNItemRequestLine."Canceled Quantity" := 0;
                    BETFNItemRequestLine.Canceled := false;
                    BETFNItemRequestLine.Modify();

                    TempBETFNItemRequestLineBuffer.Init();
                    TempBETFNItemRequestLineBuffer.TransferFields(BETFNItemRequestLine);
                    TempBETFNItemRequestLineBuffer.Insert();
                end else begin // Create new Item Request Line 
                    BETFNItemRequestLineNew.Reset();
                    BETFNItemRequestLineNew.SetRange("Document No.", BETFNItemRequestLine."Document No.");
                    if BETFNItemRequestLineNew.FindLast() then
                        NextLineNo := BETFNItemRequestLineNew."Line No." + 10000
                    else
                        NextLineNo := 10000;

                    BETFNItemRequestHeader.Validate(Status, BETFNItemRequestHeader.Status::Open);
                    BETFNItemRequestHeader.Modify();

                    BETFNItemRequestLineNew.Init();
                    BETFNItemRequestLineNew.TransferFields(BETFNItemRequestLine);
                    BETFNItemRequestLineNew.Validate("Source No.", BETFNItemRequestLine."Document No.");
                    BETFNItemRequestLineNew.Validate("Source Line No.", BETFNItemRequestLine."Line No.");
                    BETFNItemRequestLineNew.Validate("Source Type", Database::"BET FN Item Request Line");
                    BETFNItemRequestLineNew.Validate("Source Subtype", 0);

                    BETFNItemRequestLineNew."Line No." := NextLineNo;
                    BETFNItemRequestLineNew.Validate(Quantity, BETFNItemRequestLine."Canceled Quantity");
                    BETFNItemRequestLineNew.Validate("Outstanding Quantity", BETFNItemRequestLine."Canceled Quantity");
                    BETFNItemRequestLineNew."Transfer-from Code" := NewTransferFromLocationCode;
                    BETFNItemRequestLineNew.Insert();

                    BETFNItemRequestLineNew."Cancel Reason Code" := '';
                    BETFNItemRequestLineNew."Canceled Quantity" := 0;
                    BETFNItemRequestLineNew.Canceled := false;
                    BETFNItemRequestLineNew.Modify();

                    // Update old Line and reset Cancel Status
                    BETFNItemRequestLine.Validate(Quantity, BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity");
                    BETFNItemRequestLine.Validate("Outstanding Quantity", BETFNItemRequestLine.Quantity);
                    BETFNItemRequestLine."Cancel Reason Code" := '';
                    BETFNItemRequestLine."Canceled Quantity" := 0;
                    BETFNItemRequestLine.Canceled := false;
                    BETFNItemRequestLine.Modify();

                    TempBETFNItemRequestLineBuffer.Init();
                    TempBETFNItemRequestLineBuffer.TransferFields(BETFNItemRequestLineNew);
                    TempBETFNItemRequestLineBuffer.Insert();
                end;
            until BETFNItemRequestLine.Next() = 0;
        end;
        BETFNDialogMgt.CloseDialog();

        // Create new transfer orders for the modified item request lines - separated according to location
        BETFNItemRequestHeader.Get(TempBETFNItemRequestLineBuffer."Document No.");
        TempBETFNItemRequestLineBuffer.Reset();
        if TempBETFNItemRequestLineBuffer.FindSet() then
            repeat
                if not TempLocationBuffer.Get(TempBETFNItemRequestLineBuffer."Transfer-from Code") then begin
                    TempLocationBuffer.Init();
                    TempLocationBuffer.Code := TempBETFNItemRequestLineBuffer."Transfer-from Code";
                    TempLocationBuffer.Insert();
                end;
            until TempBETFNItemRequestLineBuffer.Next() = 0;

        TempLocationBuffer.Reset();
        if TempLocationBuffer.FindSet() then
            repeat
                TempBETFNItemRequestLineBuffer.Reset();
                TempBETFNItemRequestLineBuffer.SetRange("Transfer-from Code", TempLocationBuffer.Code);
                BETFNItemRequestProcess.CreateTransferOrder(BETFNItemRequestHeader, TempBETFNItemRequestLineBuffer, true);

                // Set modified Target-Fields from Buffer in real table for any line
                TempBETFNItemRequestLineBuffer.Reset();
                TempBETFNItemRequestLineBuffer.SetRange("Document No.", TempBETFNItemRequestLineBuffer."Document No.");
                if TempBETFNItemRequestLineBuffer.FindSet() then
                    repeat
                        BETFNItemRequestLineNew.Get(TempBETFNItemRequestLineBuffer."Document No.", TempBETFNItemRequestLineBuffer."Line No.");
                        BETFNItemRequestLineNew."Outstanding Quantity" := BETFNItemRequestLineNew.Quantity
                                                                        - BETFNItemRequestLineNew."Quantity Shipped"
                                                                        - BETFNItemRequestLineNew."Quantity Received";
                        BETFNItemRequestLineNew."Target Type" := TempBETFNItemRequestLineBuffer."Target Type";
                        BETFNItemRequestLineNew."Target No." := TempBETFNItemRequestLineBuffer."Target No.";
                        BETFNItemRequestLineNew."Target Line No." := TempBETFNItemRequestLineBuffer."Target Line No.";
                        BETFNItemRequestLineNew.Modify();
                    until TempBETFNItemRequestLineBuffer.Next() = 0;
            until TempLocationBuffer.Next() = 0;
    end;

    /// <summary>
    /// Locations that have declined are no longer considered in the selection.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="BETFNItemRequestLine"></param>
    local procedure CreateTransferOrderRejectionLine(TransferHeader: Record "Transfer Header"; BETFNItemRequestLine: Record "BET FN Item Request Line")
    var
        BETFNTransOrderRejection: Record "BET FN Trans Order Rejection";
    begin
        BETFNTransOrderRejection.Init();
        BETFNTransOrderRejection."Document No." := TransferHeader."No.";
        BETFNTransOrderRejection."Location Code" := TransferHeader."Transfer-from Code";
        BETFNTransOrderRejection."Item No." := BETFNItemRequestLine."Item No.";
        BETFNTransOrderRejection."Variant Code" := BETFNItemRequestLine."Variant Code";
        BETFNTransOrderRejection.Quantity := BETFNItemRequestLine."Canceled Quantity";
        BETFNTransOrderRejection."Cancel Reason Code" := BETFNItemRequestLine."Cancel Reason Code";
        BETFNTransOrderRejection."Source Document Type" := TransferHeader."BET FN Source Type2";
        BETFNTransOrderRejection."Source No." := TransferHeader."BET FN Source No";
        BETFNTransOrderRejection.Insert();
    end;

    #region Checks
    local procedure CheckForwardingIsActiv(): Boolean
    begin
        GetItemRequestSetup();

        if BETFNItemRequestSetup."Forward Cancel Transfer Order" then
            exit(true)
        else
            exit(false);
    end;

    local procedure CheckCompleteReject(TransferHeader: Record "Transfer Header"): Boolean
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferLine: Record "Transfer Line";
    begin
        if BETFNItemRequestHeader.Get(TransferHeader."BET FN Source No") then begin
            BETFNItemRequestLine.Reset();
            BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
            BETFNItemRequestLine.SetRange("Target No.", TransferHeader."No.");

            if not BETFNItemRequestLine.FindSet(true) then
                exit(false);

            repeat
                if TransferLine.Get(BETFNItemRequestLine."Target No.", BETFNItemRequestLine."Target Line No.") then begin
                    if BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity" <> TransferLine.Quantity then
                        exit(false) // Qty differs
                end else
                    exit(false) // no transfer line found for item request
            until BETFNItemRequestLine.Next() = 0;
            exit(true); // every TO line has the same qty as in IR Line
        end else
            exit(false)
    end;

    procedure CheckRejectOnBeforeTransferOrderPost(var TransferHeader: Record "Transfer Header")
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferLine: Record "Transfer Line";
        ErrorInfo: ErrorInfo;
        ErrorTitleLbl: Label 'Rejection required!';
        RejectLbl: Label 'Reject';
        ItemRequestErrorMsg: Label 'The Quantity on Transfer Lines differs from the quantity on Item Request Lines.\\Please Reject the Quantity first or modify the lines again.';
    begin
        case TransferHeader."BET FN Source Type2" of
            TransferHeader."BET FN Source Type2"::"Item Request":
                begin
                    BETFNItemRequestHeader.Get(TransferHeader."BET FN Source No");
                    BETFNItemRequestLine.Reset();
                    BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
                    BETFNItemRequestLine.SetRange("Target No.", TransferHeader."No.");

                    if not BETFNItemRequestLine.FindSet(true) then
                        exit;
                    repeat
                        if TransferLine.Get(BETFNItemRequestLine."Target No.", BETFNItemRequestLine."Target Line No.") then
                            if BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity" <> TransferLine.Quantity then begin
                                ErrorInfo.Title := ErrorTitleLbl;
                                ErrorInfo.Message := StrSubstNo(ItemRequestErrorMsg);
                                ErrorInfo.SystemId := TransferHeader.SystemId;
                                ErrorInfo.AddAction(RejectLbl, Codeunit::"BET FN Rej. Transfer Order Mgt", 'RejectTransferOrderFromErrorHandling');
                                Error(ErrorInfo);
                            end
                    until BETFNItemRequestLine.Next() = 0;
                    CheckCompleteReject(TransferHeader)
                end;
        end;
    end;

    procedure RejectTransferOrderFromErrorHandling(ErrorInfo: ErrorInfo)
    var
        TransferHeader: Record "Transfer Header";
    begin
        TransferHeader.GetBySystemId(ErrorInfo.SystemId());
        "Code"(TransferHeader);
    end;

    /// <summary>
    /// Checks the shipped and outstanding quantity on the Transfer Order Line.
    /// </summary>
    /// <param name="TransferHeader">The selected Transfer Order</param>
    /// <returns>True when quantities are still in transit; otherwise false.</returns>
    local procedure CheckTransferOrderInTransitQtyExists(TransferHeader: Record "Transfer Header"): Boolean
    var
        TransferLine: Record "Transfer Line";
        NoRejectionMsg:
                Label 'Transfer order %1 has no outstanding quantity and cannot be rejected. The quantity has already bin shipped.', Comment = '%1: Transfer order';
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetFilter("Qty. in Transit", '>0');
        if not TransferLine.IsEmpty() then
            exit(true);

        // Check Outstanding Qty
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("Outstanding Quantity", '>0');
        TransferLine.SetRange("Derived From Line No.", 0);

        if TransferLine.IsEmpty() then
            Error(NoRejectionMsg, TransferHeader."No.");

        exit(false)
    end;

    /// <summary>
    /// Checks the Cancel Reason on the Transfer Order Line.
    /// </summary>
    /// <param name="TransferHeader">The selected Transfer Order</param>
    /// <param name="ShowDialog">Specifies whether the user confirmation dialog should be shown.</param>
    /// <returns>true if every line has a Cancel Reason</returns>
    local procedure CheckCancelReasonCode(TransferHeader: Record "Transfer Header"; ShowDialog: Boolean): Boolean
    var
        TransferLine: Record "Transfer Line";
        ConfirmManagement: Codeunit "Confirm Management";
        ContinueWithoutReasonQst: Label 'Lines without %1 existing. Continue?', Comment = '%1: Cancel reason code';
    begin
        if not ShowDialog then
            exit(true);

        GetItemRequestSetup();

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("BET FN Cancel Reason Code", '%1', '');
        TransferLine.SetRange("Derived From Line No.", 0);

        if not TransferLine.IsEmpty() then
            if BETFNItemRequestSetup."Cancel Reason necessary" then
                if not ConfirmManagement.GetResponse(StrSubstNo(ContinueWithoutReasonQst, TransferLine.FieldCaption("BET FN Cancel Reason Code")), false) then
                    exit(false);
        exit(true);
    end;

    #endregion Checks

    local procedure GetItemRequestSetup()
    begin
        if not GotItemRequestSetup then
            BETFNItemRequestSetup.Get();
        GotItemRequestSetup := true;
    end;

    local procedure CreateRejectionSuccessfulNotification(var TransferHeader: Record "Transfer Header")
    var
        Notification: Notification;
        RejectWasSuccessMsg: Label 'The Rejection of the Transfer Order %1 was successful.', Comment = '%1';
    begin
        Notification.Message := StrSubstNo(RejectWasSuccessMsg, TransferHeader."No.");
        Notification.Scope := NotificationScope::LocalScope;
        Notification.Send();
    end;

    procedure RejectItemRequestOnDeleteTransferHeader(var TransferHeader: Record "Transfer Header")
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferLine: Record "Transfer Line";
    begin
        case TransferHeader."BET FN Source Type2" of
            TransferHeader."BET FN Source Type2"::"Item Request":
                begin
                    BETFNItemRequestHeader.Get(TransferHeader."BET FN Source No");
                    BETFNItemRequestLine.Reset();
                    BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
                    BETFNItemRequestLine.SetRange("Target No.", TransferHeader."No.");
                    if BETFNItemRequestLine.IsEmpty() then
                        exit;

                    BETFNItemRequestLine.CalcSums(Quantity);
                    BETFNItemRequestLine.CalcSums("Canceled Quantity");
                    BETFNItemRequestLine.CalcSums("Outstanding Quantity");

                    TransferLine.Reset();
                    TransferLine.SetRange("Derived From Line No.", 0);
                    TransferLine.SetRange("Document No.", TransferHeader."No.");
                    TransferLine.CalcSums(Quantity);
                    TransferLine.CalcSums("Quantity Shipped");

                    if BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity" <> TransferLine.Quantity then
                        RejectItemRequest(TransferHeader, false)
                    else
                        if TransferLine."Quantity Shipped" = 0 then
                            RejectItemRequest(TransferHeader, true);
                end;
        end;
    end;

    procedure ShowRejectTransferRequest(var TransferHeader: Record "Transfer Header"; var RejectRequestVisible: Boolean)
    begin
        if TransferHeader."BET FN Source Type2" in [TransferHeader."BET FN Source Type2"::"Item Request"] then
            RejectRequestVisible := true
        else
            RejectRequestVisible := false;
    end;
}