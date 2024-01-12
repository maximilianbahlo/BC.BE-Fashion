/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079302 "BET FN Rej. Transfer Order Mgt"
{
    TableNo = "Transfer Header";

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
        InTransitQtyExitsErr: Label 'Transfer Order %1 cannot be cancelled because there are quantites in transit!', Comment = '%1: Transfer order no';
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
    /// Will Reject an released and not posted Transfer Order created from the Item Request. Rejects the lines and quantity that are specified in the item request document but not foundable in the transfer order. If there is no diffrence, the whole transfer order will be rejected.
    /// </summary>
    /// <param name="TransferHeader"></param>
    local procedure RejectItemRequest(var TransferHeader: Record "Transfer Header"; isCompleteReject: Boolean)
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TransferLine: Record "Transfer Line";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleaseTransferDocument: Codeunit "Release Transfer Document";
        QtyTooHighErr: Label 'The quantity (%1) of the Transfer Line %2 is higher than the quantity (%3) on the Item Request Line %4. That is not allowed!', Comment = '%1; %2; %3; %4';
        RejectTransferOrderCompletelyQst: Label 'Are you sure you want to reject the transfer %1 order completely?', Comment = '%1';
        RejectTransferOrderMsg: Label 'Rejection of the transfer order is in process.';
        RejectTransferOrderPartlyQst: Label 'Are you sure you want to reject the transfer order %1 partly?', Comment = '%1';
    begin


        if GuiAllowed() then begin
            if isCompleteReject then
                if not ConfirmManagement.GetResponse(StrSubstNo(RejectTransferOrderCompletelyQst, TransferHeader."No."), false) then
                    exit;
            if not isCompleteReject then
                if not ConfirmManagement.GetResponse(StrSubstNo(RejectTransferOrderPartlyQst, TransferHeader."No."), false) then
                    exit;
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
        BETFNItemRequestLine.LockTable();
        if BETFNItemRequestLine.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(BETFNItemRequestLine.Count, RejectTransferOrderMsg);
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

        // forwarding canceld qty if specified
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
            BETFNDialogMgt.OpenDialog(BETFNItemRequestLine.Count, ForwardingProcessMsg);
            repeat
                BETFNDialogMgt.UpdateDialog(0);
                CreateTransferOrderRejectionLine(TransferHeader, BETFNItemRequestLine);
                NewTransferFromLocationCode := BETFNReleaseItemRequest.CalcTransferFromLocation(BETFNItemRequestLine);

                if NewTransferFromLocationCode = '' then begin
                    if not ConfirmManagement.GetResponse(StrSubstNo(DeleteTransferOrderAndRejectItemRequestQst, BETFNItemRequestLine."Item No.", BETFNItemRequestLine.Colour, BETFNItemRequestLine."Size Run", BETFNItemRequestLine.Size), false) then
                        Error('');

                    NewTransferFromLocationCode := BETFNItemRequestLine."Transfer-from Code";
                end;

                // buffer modified item request lines to create new transfer order(s) and forward the canceled qties
                if BETFNItemRequestLine.Quantity = BETFNItemRequestLine."Canceled Quantity" then begin
                    BETFNItemRequestLine.LockTable();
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

                // Set Modfied Target-Fields from Buffer in real table
                BETFNItemRequestLineNew.Get(TempBETFNItemRequestLineBuffer."Document No.", TempBETFNItemRequestLineBuffer."Line No.");
                BETFNItemRequestLineNew."Target Type" := TempBETFNItemRequestLineBuffer."Target Type";
                BETFNItemRequestLineNew."Target No." := TempBETFNItemRequestLineBuffer."Target No.";
                BETFNItemRequestLineNew."Target Line No." := TempBETFNItemRequestLineBuffer."Target Line No.";
                BETFNItemRequestLineNew.Modify();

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

    /// <summary>
    /// Delete the Transfer Order if there is no Transit Qty and Cancel the Item Request Lines depending on it. 
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="IsForwarding">Specifies if the transfer order is deleted because it was forwarded or definitely rejected.</param>
    // local procedure DeleteTransferOrderWithoutInTransitInventory(var TransferHeader: Record "Transfer Header"; IsForwarding: Boolean)
    // var
    //     BETFNItemRequestHeader: Record "BET FN Item Request Header";
    //     BETFNItemRequestLine: Record "BET FN Item Request Line";
    //     TransferLine: Record "Transfer Line";
    // begin
    //     if not IsForwarding then begin
    //         // transfer order is deleted as a result of a rejection process
    //         // rejection: qties must be cancelled
    //         // forwarding: qties must not be cancelled because they are contained in a new transfer order
    //         // Cancel remaining quantities on item request line
    //         TransferLine.Reset();
    //         TransferLine.SetRange("Document No.", TransferHeader."No.");
    //         TransferLine.SetRange("Derived From Line No.", 0);
    //         TransferLine.SetRange("Qty. in Transit", 0);
    //         if TransferLine.FindSet() then
    //             repeat
    //                 CancelRemQtyOnSingleItemRequLine(TransferLine);
    //             until TransferLine.Next() = 0;
    //     end else begin
    //         // Reset "Transfer-from-Code"
    //         BETFNItemRequestLine.Reset();
    //         BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
    //         BETFNItemRequestLine.SetRange("Transfer-from Code", TransferHeader."Transfer-from Code");
    //         BETFNItemRequestLine.LockTable();
    //         BETFNItemRequestLine.ModifyAll("Transfer-from Code", '');
    //     end;
    //     TransferHeader.Delete(true);
    // end;

    // local procedure CancelRemainingQtiesOnShippedLinesAndDelAllOtherLines(var TransferHeader: Record "Transfer Header"; CancelQtyOnSourceLine: Boolean)
    // var
    //     TransferLine: Record "Transfer Line";
    //     TransferLine2: Record "Transfer Line";
    // begin
    //     // Reduce quantity for all transfer lines currently in transit
    //     TransferLine.Reset();
    //     TransferLine.SetRange("Document No.", TransferHeader."No.");
    //     TransferLine.SetRange("Derived From Line No.", 0);
    //     TransferLine.SetFilter("Qty. in Transit", '>0');
    //     if TransferLine.FindSet() then
    //         repeat
    //             TransferLine2.LockTable();
    //             TransferLine2.Get(TransferLine."Document No.", TransferLine."Line No.");
    //             if CancelQtyOnSourceLine then
    //                 CancelRemQtyOnSingleItemRequLine(TransferLine2);
    //             TransferLine2.Validate("Qty. to Ship", 0);
    //             TransferLine2.Validate(Quantity, TransferLine2."Quantity Shipped");
    //             TransferLine2.Modify();
    //         until TransferLine.Next() = 0;


    //     if TransferLine.FindSet() then
    //         repeat
    //             CancelRemQtyOnSingleItemRequLine(TransferLine);
    //         until TransferLine.Next() = 0;

    //     // Delete all transfer lines with no qty in transit
    //     TransferLine.Reset();
    //     TransferLine.SetRange("Document No.", TransferHeader."No.");
    //     TransferLine.SetRange("Derived From Line No.", 0);
    //     TransferLine.SetRange("Qty. in Transit", 0);
    //     if TransferLine.FindSet() then
    //         repeat
    //             CancelRemQtyOnSingleItemRequLine(TransferLine);
    //         until TransferLine.Next() = 0;
    //     TransferLine.LockTable();
    //     if not TransferLine.IsEmpty() then
    //         TransferLine.DeleteAll(true);
    // end;

    // local procedure CancelRemQtyOnSingleItemRequLine(TransferLine: Record "Transfer Line")
    // var
    //     BETFNItemRequestLine: Record "BET FN Item Request Line";
    // begin
    //     BETFNItemRequestLine.LockTable();
    //     if BETFNItemRequestLine.Get(TransferLine."BET FN Source No", TransferLine."BET FN Source Line No") then
    //         if BETFNItemRequestLine."Outstanding Quantity" > 0 then begin
    //             BETFNItemRequestLine."Canceled Quantity" := BETFNItemRequestLine."Canceled Quantity" + TransferLine."Outstanding Quantity";
    //             BETFNItemRequestLine."Outstanding Quantity" := BETFNItemRequestLine."Outstanding Quantity" - BETFNItemRequestLine."Canceled Quantity";
    //             BETFNItemRequestLine."Cancel Reason Code" := TransferLine."BET FN Cancel Reason Code";
    //             BETFNItemRequestLine."Transfer-from Code" := '';
    //             BETFNItemRequestLine.Validate(Canceled, true);
    //             BETFNItemRequestLine.Modify();

    //             SetCanceledOnItemRequestHeader(BETFNItemRequestLine."Document No.");
    //         end;
    // end;

    // local procedure SetCanceledOnItemRequestHeader(DocumentNo: Code[20])
    // var
    //     BETFNItemRequestHeader: record "BET FN Item Request Header";
    // begin
    //     if ItemRequestHeaderRead then
    //         exit;
    //     BETFNItemRequestHeader.LockTable();
    //     BETFNItemRequestHeader.Get(DocumentNo);
    //     BETFNItemRequestHeader.Canceled := true;
    //     BETFNItemRequestHeader.Modify();
    //     ItemRequestHeaderRead := true;
    // end;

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
        ErrorTitelLbl: Label 'Rejection required!';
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
                                ErrorInfo.Title := ErrorTitelLbl;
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
        TransferHeader.GetBySystemId(ErrorInfo.SystemId);
        "Code"(TransferHeader);
    end;

    /// <summary>
    /// Checks the shipped and outstanding quantity on the Transfer Order Line.
    /// </summary>
    /// <param name="TransferHeader">The selected Transfer Order</param>
    local procedure CheckTransferOrderInTransitQtyExists(TransferHeader: Record "Transfer Header"):
                                Boolean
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

        // Check Outst. Qty
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("Outstanding Quantity", '>0');
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.LockTable();
        if TransferLine.IsEmpty() then
            Error(NoRejectionMsg, TransferHeader."No.");

        exit(false)
    end;

    /// <summary>
    /// Checks the Cancel Reason on the Transfer Order Line.
    /// </summary>
    /// <param name="TransferHeader">The selected Transfer Order</param>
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


    [Obsolete('#27363 Pending removal - procedure will be removed in future updates', '22.5')]
    procedure SetCancelTransferOrderDefinitively(CancelTransferOrderDefinitively_P: Boolean)
    begin
        // CancelTransferOrderDefinitively := CancelTransferOrderDefinitively_P;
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

                    if not BETFNItemRequestLine.FindSet(true) then
                        exit;
                    repeat
                        if TransferLine.Get(BETFNItemRequestLine."Target No.", BETFNItemRequestLine."Target Line No.") then
                            if BETFNItemRequestLine.Quantity - BETFNItemRequestLine."Canceled Quantity" <> TransferLine.Quantity then
                                RejectItemRequest(TransferHeader, false);
                    until BETFNItemRequestLine.Next() = 0;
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