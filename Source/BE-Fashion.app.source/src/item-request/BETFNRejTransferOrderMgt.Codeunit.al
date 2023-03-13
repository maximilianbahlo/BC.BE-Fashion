/// <summary>
/// [item-request]
/// Modules: 
/// </summary>
codeunit 5079302 "BET FN Rej. Transfer Order Mgt"
{
    TableNo = "Transfer Header";

    trigger OnRun()
    begin
        ItemRequestHeaderRead := false;
        Code(Rec);
    end;

    var
        ShowDialog: Boolean;
        InTransitInventoryExists: Boolean;
        CancelTransferOrderDefinitively: Boolean;
        ItemRequestHeaderRead: Boolean;

    local procedure "Code"(var TransferHeader: Record "Transfer Header")
    var
        NotRejectedMsg: Label 'Transfer Order Type %1 can not be cancelled.', Comment = '%1: Transfer order type';
    begin
        case TransferHeader."BET FN Source Type2" of
            TransferHeader."BET FN Source Type2"::"Item Request":
                RejectItemRequest(TransferHeader);
            else
                Error(NotRejectedMsg, Format(TransferHeader."BET FN Source Type2"));
        end;
    end;

    local procedure RejectItemRequest(var TransferHeader: Record "Transfer Header")
    var
        TempLocationBuffer: Record Location temporary;
        TransferLine: Record "Transfer Line";
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        TempBETFNItemRequestLineBuffer: Record "BET FN Item Request Line" temporary;
        BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
        BETFNItemRequestProcess: Codeunit "BET FN Item Request Process";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        ReleaseTransferDocument: Codeunit "Release Transfer Document";
        NewTransferFromLocationCode: Code[10];
        CancelItemRequestAndDeleteTransferOrder: Boolean;
        CalculateNewShopMsg: Label 'Calculate new providing location';
        RejectTransferOrderQst: Label 'Reject transfer order and forward to the next location?';
        RejectTransferOrderWithoutNewLocQst: Label 'Are you sure to reject the transfer order definitively?';
        CantRejectErr: Label 'Transfer order cannot be rejected.';
        DeleteTransferOrderAndRejectItemRequestQst: Label 'No new location found for item %1, colour %2, size run %3, size %4. Delete transfer order and reject item request?', Comment = '%1, %2, %3, %4';
    begin
        if GuiAllowed then begin
            ShowDialog := true;
        end else begin
            ShowDialog := false;
        end;

        if ShowDialog then
            if CancelTransferOrderDefinitively then begin
                if not Confirm(RejectTransferOrderWithoutNewLocQst, false) then
                    exit;
            end else
                if not Confirm(RejectTransferOrderQst, false) then
                    exit;

        if ShowDialog then
            if not CheckCancelReasonCode(TransferHeader) then
                exit;

        // Check for underdelivery (transfer order has already been posted outbound, remaining quantity is forwarded to next location)
        CheckIfInTransitIntenvoryExists(TransferHeader);

        if TransferHeader.Status = TransferHeader.Status::Released then
            ReleaseTransferDocument.Reopen(TransferHeader);

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);

        if InTransitInventoryExists then
            TransferLine.SetFilter("Outstanding Quantity", '>0');

        if TransferLine.FindSet(true, false) then begin
            DialogMgt.OpenDialog(TransferLine.Count, CalculateNewShopMsg);
            repeat
                DialogMgt.UpdateDialog(0);
                BETFNItemRequestLine.LockTable();
                if BETFNItemRequestLine.Get(TransferLine."BET FN Source No", TransferLine."BET FN Source Line No") then begin
                    if CancelTransferOrderDefinitively then begin
                        BETFNItemRequestLine."Transfer-from Code" := '';
                        BETFNItemRequestLine.Modify();
                    end else begin
                        NewTransferFromLocationCode := BETFNReleaseItemRequest.CalcTransferFromLocation(BETFNItemRequestLine);
                        BETFNItemRequestLine."Transfer-from Code" := NewTransferFromLocationCode;
                        BETFNItemRequestLine.Modify();
                    end;

                    // No new transfer-from location can be determined
                    // Cancel item request definitely handling
                    if BETFNItemRequestLine."Transfer-from Code" = '' then begin
                        if not ShowDialog then begin
                            CancelItemRequestAndDeleteTransferOrder := true;
                        end else begin
                            if CancelTransferOrderDefinitively then begin
                                CancelItemRequestAndDeleteTransferOrder := true;
                            end else begin
                                if Confirm(DeleteTransferOrderAndRejectItemRequestQst, false, BETFNItemRequestLine."Item No.", BETFNItemRequestLine.Colour, BETFNItemRequestLine."Size Run", BETFNItemRequestLine.Size) then begin
                                    CancelItemRequestAndDeleteTransferOrder := true;
                                end else begin
                                    Error(CantRejectErr);
                                end;
                            end;
                        end;

                        if CancelItemRequestAndDeleteTransferOrder then begin
                            // Create transfer order rejection lines for all lines that have not been fully shipped
                            CreateTransferOrderRejectionLines(TransferHeader);

                            if InTransitInventoryExists then begin
                                // cancel remaining qties on already shipped lines
                                // delete all other lines
                                CancelRemainingQtiesOnShippedLinesAndDelAllOtherLines(TransferHeader, true);
                            end else begin
                                // Delete the transfer order because nothing is in transit
                                DeleteTransferOrderWithoutInTransitInventory(TransferHeader, BETFNItemRequestLine, false);
                            end;

                            DialogMgt.CloseDialog();
                            exit;
                        end;
                    end;

                    // Create new transfer order(s) (forwarding)
                    // modified item request lines buffern (new Transfer-From-Code)
                    TempBETFNItemRequestLineBuffer.Init();
                    TempBETFNItemRequestLineBuffer.TransferFields(BETFNItemRequestLine);
                    // The new transfer Order will be created with rest of the outstanding quantity
                    TempBETFNItemRequestLineBuffer.Quantity := TransferLine."Outstanding Quantity";
                    // Buffer Source-Fields to transferred to a new transfer order
                    TempBETFNItemRequestLineBuffer."Target Type" := TransferLine."BET FN Source Type";
                    TempBETFNItemRequestLineBuffer."Target Subtype" := TransferLine."BET FN Source Subtype";
                    TempBETFNItemRequestLineBuffer."Target No." := TransferLine."BET FN Source No";
                    TempBETFNItemRequestLineBuffer."Target Line No." := TransferLine."BET FN Source Line No";
                    TempBETFNItemRequestLineBuffer.Insert();

                    // Create transfer order rejection line
                    CreateTransferOrderRejectionLine(TransferHeader, TransferLine);
                end;
            until TransferLine.Next() = 0;
        end;

        // Create new transfer orders for the modified item request lines - separated according to location
        BETFNItemRequestHeader.Get(TempBETFNItemRequestLineBuffer."Document No.");
        TempBETFNItemRequestLineBuffer.Reset();
        if TempBETFNItemRequestLineBuffer.FindSet() then begin
            repeat
                if not TempLocationBuffer.Get(TempBETFNItemRequestLineBuffer."Transfer-from Code") then begin
                    TempLocationBuffer.Init();
                    TempLocationBuffer.Code := TempBETFNItemRequestLineBuffer."Transfer-from Code";
                    TempLocationBuffer.Insert();
                end;
            until TempBETFNItemRequestLineBuffer.Next() = 0;
        end;
        TempLocationBuffer.Reset();
        if TempLocationBuffer.FindSet() then begin
            repeat
                TempBETFNItemRequestLineBuffer.Reset();
                TempBETFNItemRequestLineBuffer.SetRange("Transfer-from Code", TempLocationBuffer.Code);
                BETFNItemRequestProcess.CreateTransferOrder(BETFNItemRequestHeader, TempBETFNItemRequestLineBuffer, true);
            until TempLocationBuffer.Next() = 0;
        end;

        // Delete source transfer header
        if InTransitInventoryExists then begin
            // Cancel remaining quantities on already shipped lines, delete all other lines
            CancelRemainingQtiesOnShippedLinesAndDelAllOtherLines(TransferHeader, false);
        end else begin
            // Delete the transfer order because nothing is in transit
            DeleteTransferOrderWithoutInTransitInventory(TransferHeader, BETFNItemRequestLine, true);
        end;

        DialogMgt.CloseDialog();
    end;

    /// <summary>
    /// Checks on the Transfer Order Line the Cancel Reason.
    /// </summary>
    /// <param name="TransferHeader">The selected Transfer Order</param>
    /// <returns>true if every line has a Cancel Reason</returns>
    local procedure CheckCancelReasonCode(var TransferHeader: Record "Transfer Header"): Boolean
    var
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        TransferLine: Record "Transfer Line";
        ContinueWithoutReasonQst: Label 'Lines without %1 existing. Continue?', Comment = '%1: Cancel reason code';
    begin
        BETFNItemRequestSetup.Get();

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("BET FN Cancel Reason Code", '%1', '');
        TransferLine.SetRange("Derived From Line No.", 0);
        if not TransferLine.IsEmpty() then begin
            if BETFNItemRequestSetup."Cancel Reason necessary" then
                if not Confirm(ContinueWithoutReasonQst, false, TransferLine.FieldCaption("BET FN Cancel Reason Code")) then begin
                    exit(false);
                end;
        end;
        exit(true);
    end;


    /// <summary>
    /// Checks the shipped and outstanding quantity on the Transfer Order Line.
    /// </summary>
    /// <param name="TransferHeader">The selected Transfer Order</param>
    local procedure CheckIfInTransitIntenvoryExists(var TransferHeader: Record "Transfer Header")
    var
        TransferLine: Record "Transfer Line";
        NoRejectionMsg: Label 'Transfer order %1 has no outstanding quantity and cannot be rejected. The quantity has already bin shipped.', Comment = '%1: Transfer order';
    begin
        // beterna ZN SKe 29.09.2017 - Prüfung auf Unterlieferung (UA wurde schon ausgehend gebucht, Restmenge wird weitergeleitet an nächste Filiale)

        InTransitInventoryExists := false;

        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetFilter("Qty. in Transit", '>0');
        if not TransferLine.IsEmpty() then
            InTransitInventoryExists := true;

        // Prüfung auf Restmenge - sonst kann nicht abgelehnt werden
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetFilter("Outstanding Quantity", '>0');
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.LockTable();
        if TransferLine.IsEmpty then
            Error(NoRejectionMsg, TransferHeader."No.");
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="BETFNItemRequestLine"></param>
    /// <param name="IsForwarding">Specifies if the transfer order is deleted because it was forwarded or definitely rejected.</param>
    local procedure DeleteTransferOrderWithoutInTransitInventory(var TransferHeader: Record "Transfer Header"; var BETFNItemRequestLine: Record "BET FN Item Request Line"; IsForwarding: Boolean)
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        ItemRequestLine2: Record "BET FN Item Request Line";
        TransferLine: Record "Transfer Line";
    begin
        if not IsForwarding then begin
            // transfer order is deleted as a result of a rejection process
            // rejection: qties must be cancelled
            // forwarding: qties must not be cancelled because they are contained in a new transfer order
            // Cancel remaining quantities on item request line
            TransferLine.Reset();
            TransferLine.SetRange("Document No.", TransferHeader."No.");
            TransferLine.SetRange("Derived From Line No.", 0);
            TransferLine.SetRange("Qty. in Transit", 0);
            if TransferLine.FindSet(true, false) then begin
                repeat
                    CancelRemQtyOnSingleItemRequLine(TransferLine);
                until TransferLine.Next() = 0;
            end;
        end else begin
            // Reset "Transfer-from-Code"
            ItemRequestLine2.Reset();
            ItemRequestLine2.SetRange("Document No.", BETFNItemRequestHeader."No.");
            ItemRequestLine2.SetRange("Transfer-from Code", TransferHeader."Transfer-from Code");
            ItemRequestLine2.LockTable();
            ItemRequestLine2.ModifyAll("Transfer-from Code", '');
        end;

        // Delete logistic documents
        // DeleteInternalPickRequest(TransferHeader);
        // ReleaseTransferDocument.SetSkipWhseActivityCheck(true);
        TransferHeader.Delete(true);


    end;

    local procedure CancelRemainingQtiesOnShippedLinesAndDelAllOtherLines(var TransferHeader: Record "Transfer Header"; CancelQtyOnSourceLine: Boolean)
    var
        TransferLine: Record "Transfer Line";
        TransferLine2: Record "Transfer Line";
        TransferHeader2: Record "Transfer Header";
        BETFNItemRequestSetup: Record "BET FN Item Request Setup";
        IsRelease: Boolean;
        FullyShippedAndReceived: Boolean;
        OriginalQuantity: Decimal;
    begin
        // Delete all transfer lines with qty in transit
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("Qty. in Transit", 0);
        TransferLine.LockTable();
        if not TransferLine.IsEmpty() then
            TransferLine.DeleteAll(true);

        // Reduce quantity for all transfer lines currently in transit
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetFilter("Qty. in Transit", '>0');
        if TransferLine.FindSet(true, false) then begin
            repeat
                TransferLine2.Get(TransferLine."Document No.", TransferLine."Line No.");
                if CancelQtyOnSourceLine then
                    CancelRemQtyOnSingleItemRequLine(TransferLine2);
                TransferLine2.Validate("Qty. to Ship", 0);
                OriginalQuantity := TransferLine2.Quantity;
                TransferLine2.Validate(Quantity, TransferLine2."Quantity Shipped");
                TransferLine2.Modify();
            until TransferLine.Next() = 0;
        end;
    end;

    procedure ShowRejectTransferRequest(var TransferHeader: Record "Transfer Header"; var RejectRequestVisible: Boolean)
    begin
        if TransferHeader."BET FN Source Type2" in [TransferHeader."BET FN Source Type2"::"Item Request"/*, TransferHeader."BET FN Source Type2"::Webshop, TransferHeader."BET FN Source Type2"::"Pull Back"*/] then begin
            RejectRequestVisible := true;
        end else begin
            RejectRequestVisible := false;
        end;
    end;

    procedure SetCancelTransferOrderDefinitively(CancelTransferOrderDefinitively_P: Boolean)
    begin
        CancelTransferOrderDefinitively := CancelTransferOrderDefinitively_P;
    end;

    local procedure CreateTransferOrderRejectionLines(var TransferHeader: Record "Transfer Header")
    var
        TransferLine: Record "Transfer Line";
    begin
        TransferLine.Reset();
        TransferLine.SetRange("Document No.", TransferHeader."No.");
        TransferLine.SetRange("Derived From Line No.", 0);
        TransferLine.SetRange("Completely Shipped", false);
        if TransferLine.FindSet() then begin
            repeat
                CreateTransferOrderRejectionLine(TransferHeader, TransferLine);
            until TransferLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Locations that have declined are no longer considered in the selection.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="TransferLine"></param>
    local procedure CreateTransferOrderRejectionLine(var TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line")
    var
        TransferOrderRejections: Record "BET FN Trans Order Rejection";
    begin
        TransferOrderRejections.Init();
        TransferOrderRejections."Document No." := TransferHeader."No.";
        TransferOrderRejections."Location Code" := TransferHeader."Transfer-from Code";
        TransferOrderRejections."Item No." := TransferLine."Item No.";
        TransferOrderRejections."Variant Code" := TransferLine."Variant Code";
        TransferOrderRejections.Quantity := TransferLine.Quantity - TransferLine."Quantity Shipped";
        TransferOrderRejections."Cancel Reason Code" := TransferLine."BET FN Cancel Reason Code";
        TransferOrderRejections."Source Document Type" := TransferHeader."BET FN Source Type2";
        TransferOrderRejections."Source No." := TransferHeader."BET FN Source No";
        TransferOrderRejections.Insert();
    end;

    local procedure CancelRemQtyOnSingleItemRequLine(TransferLine: Record "Transfer Line")
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestLine.LockTable();
        if BETFNItemRequestLine.Get(TransferLine."BET FN Source No", TransferLine."BET FN Source Line No") then begin
            if BETFNItemRequestLine."Outstanding Quantity" > 0 then begin
                BETFNItemRequestLine.Canceled := true;
                BETFNItemRequestLine."Canceled Quantity" := BETFNItemRequestLine."Canceled Quantity" + TransferLine."Outstanding Quantity";
                BETFNItemRequestLine."Outstanding Quantity" := BETFNItemRequestLine."Outstanding Quantity" - BETFNItemRequestLine."Canceled Quantity";
                BETFNItemRequestLine."Cancel Reason Code" := TransferLine."BET FN Cancel Reason Code";
                BETFNItemRequestLine.Modify();

                SetCanceledOnItemRequestHeader(BETFNItemRequestLine."Document No.");
            end;
        end;
    end;

    local procedure SetCanceledOnItemRequestHeader(DocumentNo: Code[20])
    var
        BETFNItemRequestHeader: record "BET FN Item Request Header";
    begin
        if ItemRequestHeaderRead then
            exit;
        BETFNItemRequestHeader.LockTable();
        BETFNItemRequestHeader.Get(DocumentNo);
        BETFNItemRequestHeader.Canceled := true;
        BETFNItemRequestHeader.Modify();
        ItemRequestHeaderRead := true;
    end;
}