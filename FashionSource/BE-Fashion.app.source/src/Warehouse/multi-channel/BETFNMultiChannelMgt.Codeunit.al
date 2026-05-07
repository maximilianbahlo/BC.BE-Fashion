/// <summary>
/// [multi-channel]
/// </summary>
codeunit 5079343 "BET FN Multi-Channel Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Email Document Entry" = r,
                      tabledata "BET FN Item Request Header" = r,
                      tabledata "BET FN Item Request Line" = r,
                      tabledata "BET FN Package Scan Line Arch" = r,
                      tabledata "BET FN Sales Channel" = r,
                      tabledata "Customer" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Sales Header" = rm,
                      tabledata "Sales Line" = rm,
                      tabledata "Sales Shipment Line" = ri,
                      tabledata "Ship-to Address" = r,
                      tabledata "Warehouse Receipt Header" = rm,
                      tabledata "Warehouse Receipt Line" = r;

    /// <summary>
    /// Triggers the creation of a Warehouse Shipment for a Sales Header, if the conditions for it are met.
    /// </summary>
    /// <param name="SalesHeader">The Sales Header to be checked.</param>
    procedure CheckCreateWhseShipmentForSalesOrder(var SalesHeader: Record "Sales Header")
    var
        GetSourceDocOutbound: Codeunit "Get Source Doc. Outbound";
    begin
        if not SalesHeader."BET FN Create WS on Release" then
            exit;

        GetSourceDocOutbound.CreateFromSalesOrder(SalesHeader);

        SalesHeader."BET FN Create WS on Release" := false;
        SalesHeader.Modify();
    end;

    /// <summary>
    /// Get posted Whse. Shipment lines to reverse for a Sales Return Order.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="PostedWhseShipmentNo">Posted warehouse shipment number to reverse from.</param>
    /// <param name="EANCode">EAN code used to limit the lines to reverse.</param>
    /// <param name="ShowRevLinesOnly">Specifies whether only reversible lines should be shown.</param>
    /// <returns>True when shipment lines to reverse were found.</returns>
    procedure GetSalesShipmentLinesToReverse(var SalesHeader: Record "Sales Header"; PostedWhseShipmentNo: Code[20]; EANCode: Code[20]; ShowRevLinesOnly: Boolean): Boolean
    var
        SalesShipmentLine: Record "Sales Shipment Line";
        TempSalesShipmentLine: Record "Sales Shipment Line" temporary;
        CopyDocumentMgt: Codeunit "Copy Document Mgt.";
        BETFNSShptLnstoReverse: Page "BET FN S. Shpt Lns to Reverse";
        MissingExCostRevLink: Boolean;
        LineCount: Integer;
        LinesNotCopied: Integer;
        CustomerNecessaryErr: Label '%1 cannot be empty.', Comment = '%1: Customer No.';
        NoLinesFoundErr: Label 'No posted lines were found for Customer %1 (Posted Whse. Shipment "%2", EAN "%3").', Comment = '%1: Customer No., %2: Posted Whse. Shipment No., %3: EAN Code';
    begin
        if SalesHeader."Sell-to Customer No." = '' then
            Error(CustomerNecessaryErr, SalesHeader.FieldCaption("Sell-to Customer No."));

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");
        SalesShipmentLine.SetRange(Type, SalesShipmentLine.Type::Item);

        if PostedWhseShipmentNo <> '' then
            SalesShipmentLine.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentNo)
        else
            SalesShipmentLine.SetFilter("BET FN Posted Whse Shpt No", '<>%1', '');

        if EANCode <> '' then
            SalesShipmentLine.SetRange("BET FN GTIN Code", EANCode);

        if SalesShipmentLine.FindSet(false) then begin
            repeat
                TempSalesShipmentLine.Init();
                TempSalesShipmentLine := SalesShipmentLine;
                TempSalesShipmentLine.CalcShippedSaleNotReturned(TempSalesShipmentLine."BET FN Quantity To Package", TempSalesShipmentLine."Unit Cost (LCY)", true);
                TempSalesShipmentLine.Insert(false);
            until SalesShipmentLine.Next() = 0;

            if ShowRevLinesOnly then
                TempSalesShipmentLine.SetFilter("BET FN Quantity To Package", '<>%1', 0);
        end;

        LineCount := TempSalesShipmentLine.Count();

        if (LineCount = 0) then
            Error(NoLinesFoundErr, SalesHeader."Sell-to Customer No.", PostedWhseShipmentNo, EANCode)
        else begin
            if (LineCount > 1) then begin
                BETFNSShptLnstoReverse.SetSourceRec(TempSalesShipmentLine);
                BETFNSShptLnstoReverse.LookupMode(true);
                if BETFNSShptLnstoReverse.RunModal() = Action::LookupOK then
                    BETFNSShptLnstoReverse.SetSelectionFilter(TempSalesShipmentLine)
                else
                    exit(false);    //instead of Error('')
            end;

            CopyDocumentMgt.SetProperties(false, false, false, false, true, true, false);
            CopyDocumentMgt.CopySalesShptLinesToDoc(SalesHeader, TempSalesShipmentLine, LinesNotCopied, MissingExCostRevLink);

            exit(true);
        end;
    end;

    /// <summary>
    /// Modify a Sales Return Order for store returns after having gotten the posted document lines to reverse.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="ReturnReasonCode">Return reason code to assign to the generated return lines.</param>
    procedure ModifyStoreReturnAfterGettingLinesToReverse(var SalesHeader: Record "Sales Header"; ReturnReasonCode: Code[10])
    var
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        OriginalSalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        if (SalesHeader."Location Code" = '') and (ReturnReasonCode = '') then
            exit;

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document Type", "Document No.", Type);
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet(true) then begin
            PostedWhseShipmentHeader.Get(SalesLine."BET FN Posted Whse Shpt No");
            if OriginalSalesHeader.Get("Sales Document Type".FromInteger(PostedWhseShipmentHeader."BET FN Source Subtype"), PostedWhseShipmentHeader."BET FN Source No") and
              (OriginalSalesHeader."BET FN Sales Channel Code" <> '')
            then begin
                SalesHeader.Validate("Payment Method Code", OriginalSalesHeader."Payment Method Code");
                SalesHeader."External Document No." := OriginalSalesHeader."External Document No.";
                SalesHeader.Modify();
            end;

            repeat
                if ReturnReasonCode <> '' then
                    SalesLine."Return Reason Code" := ReturnReasonCode;

                if SalesHeader."Location Code" <> '' then
                    SalesLine.Validate("Location Code", SalesHeader."Location Code");

                SalesLine.Modify();
            until SalesLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Finish a store return. Release and Post the document, optionally print the Credit Memo at the end.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <returns>Return value of type Boolean. True if the return could be completed.</returns>
    procedure FinishStoreReturn(var SalesHeader: Record "Sales Header"): Boolean
    var
        Location: Record Location;
        SalesHeader_CrMemo: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        ConfirmManagement: Codeunit "Confirm Management";
        GetSourceDocInbound: Codeunit "Get Source Doc. Inbound";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        SalesPostPrint: Codeunit "Sales-Post + Print";
        ConfirmFinishQst: Label 'Finish the return process and post the sales credit memo?';
        NoLinesErr: Label 'There are no lines to process.';
        WithPrintQst: Label 'Print the Credit Memo?';
    begin
        if SalesHeader."Document Type" <> SalesHeader."Document Type"::"Return Order" then
            exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetFilter(Quantity, '<>%1', 0);
        if not SalesLine.FindFirst() then
            Error(NoLinesErr);

        if not ConfirmManagement.GetResponse(ConfirmFinishQst, false) then
            exit;

        Location.Get(SalesHeader."Location Code");

        if SalesHeader.Status <> SalesHeader.Status::Released then
            ReleaseSalesDocument.PerformManualRelease(SalesHeader);

        if Location."Require Receive" then begin
            Commit(); // persist the posted changes before printing the document
            if GetSourceDocInbound.CreateFromSalesReturnOrderHideDialog(SalesHeader) then begin //contains Commit by default
                PostWhseReceiptForFinishStoreReturn(SalesHeader);

                FindAndPostSalesCrMemoForFinishStoreReturn(SalesHeader, SalesLine, SalesHeader_CrMemo);
                Commit(); // persist the posted changes before printing the document
                if ConfirmManagement.GetResponse(WithPrintQst, true) then
                    SalesPostPrint.PrintCrMemo(SalesHeader_CrMemo);
            end;
        end else begin
            Commit(); // persist the store return changes before posting the sales document
            SalesHeader.Receive := true;
            SalesHeader.Invoice := true;

            Clear(BETFNSalesPostingFunctions);
            BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader);
            Commit(); // persist the posted changes before printing the document
            if ConfirmManagement.GetResponse(WithPrintQst, true) then
                SalesPostPrint.PrintCrMemo(SalesHeader);
        end;

        exit(true);
    end;

    /// <summary>
    /// Post the latest existing Whse. Receipt for a Sales Return Order, inclusing the creation of an (unposted) Sales Cr. Memo.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    local procedure PostWhseReceiptForFinishStoreReturn(var SalesHeader: Record "Sales Header")
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
        BETFNWarehousePostRcptEx: Codeunit "BET FN Warehouse Post Rcpt Ex";
    begin
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetCurrentKey("BET FN Source Type", "BET FN Source Subtype", "BET FN Source No");
        WarehouseReceiptHeader.SetRange("BET FN Source Type", Database::"Sales Line");
        WarehouseReceiptHeader.SetRange("BET FN Source Subtype", SalesHeader."Document Type");
        WarehouseReceiptHeader.SetRange("BET FN Source No", SalesHeader."No.");
        WarehouseReceiptHeader.FindLast();

        WarehouseReceiptHeader.Validate("BET FN Expected Receipt Date", WorkDate());
        WarehouseReceiptHeader.Modify();

        WarehouseReceiptLine.Reset();
        WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
        WarehouseReceiptLine.FindFirst();

        BETFNWarehousePostRcptEx.SetCreateInvoice_FN(true);
        BETFNWarehousePostRcptEx.Run(WarehouseReceiptLine);
    end;

    /// <summary>
    /// Find and Post the latest existing Sales Header of type "Credit Memo" for a Sales Return Order.
    /// /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="SalesHeader_CrMemo">Found (unposted) Sales Cr. Memo.</param>
    local procedure FindAndPostSalesCrMemoForFinishStoreReturn(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var SalesHeader_CrMemo: Record "Sales Header")
    var
        SalesLine_CrMemo: Record "Sales Line";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        SalesLine_CrMemo.Reset();
        SalesLine_CrMemo.SetCurrentKey("BET FN Posted Whse Shpt No", "BET FN Posted Whse Shpt Ln No");
        SalesLine_CrMemo.SetRange("Document Type", SalesLine_CrMemo."Document Type"::"Credit Memo");
        SalesLine_CrMemo.SetRange("BET FN Posted Whse Shpt No", SalesLine."BET FN Posted Whse Shpt No");
        SalesLine_CrMemo.SetRange("BET FN Posted Whse Shpt Ln No", SalesLine."BET FN Posted Whse Shpt Ln No");
        SalesLine_CrMemo.FindLast();

        SalesHeader_CrMemo.Get(SalesLine_CrMemo."Document Type", SalesLine_CrMemo."Document No.");
        SalesHeader_CrMemo.Validate("Payment Method Code", SalesHeader."Payment Method Code");
        SalesHeader_CrMemo.Modify();

        Clear(BETFNSalesPostingFunctions);
        BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader_CrMemo);
    end;

    /// <summary>
    /// Sends an e-mail to a customer to inform them that an order is ready for in-house collection.
    /// </summary>
    /// <param name="PostedWhseShipmentHeader">Posted Warehouse Shipment Header for which to send the e-mail.</param>
    /// <param name="ManualCall">Determines if the function is called manually, which triggers additional checks.</param>
    procedure SendMailInhouseCollection(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; ManualCall: Boolean)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNSalesChannel: Record "BET FN Sales Channel";
        SalesHeader: Record "Sales Header";
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        EmailDocEntryNo: Integer;
        MailWasSentMsg: Label 'E-mail was sent.';
        PackageClaimedErr: Label 'Posted Warehouse Shipment %1 was collected already.', Comment = '%1: Posted Warehouse Shipment ID';
        SendMailQst: Label 'Do you want to send an e-mail to the customer to inform them that their order is ready to be collected?';
    begin
        if not PostedWhseShipmentHeader."BET FN In-house Collection" then
            exit;

        if SalesHeader.Get("Sales Document Type".FromInteger(PostedWhseShipmentHeader."BET FN Source Subtype"), PostedWhseShipmentHeader."BET FN Source No") then
            if (SalesHeader."BET FN Sales Channel Code" <> '') then
                BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");

        if not (BETFNSalesChannel."Send Mails from BC" or ManualCall) then
            exit;

        if ManualCall then begin
            if PostedWhseShipmentHeader."BET FN Collected" then
                Error(PackageClaimedErr, PostedWhseShipmentHeader."No.");

            if not ConfirmManagement.GetResponse(SendMailQst, false) then
                exit;
        end;

        EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(PostedWhseShipmentHeader."No.", Database::"Posted Whse. Shipment Header", PostedWhseShipmentHeader.SystemId, true, "BET FN Email Doc. Entry Type"::"Inh.Coll.");
        if (EmailDocEntryNo <> 0) and ManualCall then begin
            //Send e-mail immediately
            BETFNEmailDocumentEntry.SetRange("Entry No.", EmailDocEntryNo);
            BETFNEmailDocumentMgt.SendEmailDocumentEntryBatch(BETFNEmailDocumentEntry, false);

            Message(MailWasSentMsg);
        end;
    end;

    /// <summary>
    /// Sends an e-mail to a customer to inform them about the status of any existing Item Requests.
    /// </summary>
    /// <param name="SalesHeader">Sales Header for which to send the e-mail.</param>
    /// <param name="FailedRequest">Determines if the Item Request includes cancelled or unavailable lines. This parameter is not relevant for manual calls of the function.</param>
    /// <param name="ManualCall">Determines if the function is called manually, which triggers additional checks and the immediate sending of the e-mail.</param>
    procedure SendMailItemRequest(SalesHeader: Record "Sales Header"; FailedRequest: Boolean; ManualCall: Boolean)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNSalesChannel: Record "BET FN Sales Channel";
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        EmailDocEntryNo: Integer;
        MailWasSentMsg: Label 'E-mail was sent.';
        NoItemRequestErr: Label 'There is no Item Request for this order.';
        SendMailQst: Label 'Do you want to send an e-mail to the customer to inform them about existing Item Requests?';
    begin
        if not SalesHeader."BET FN In-house Collection" then
            exit;

        if (SalesHeader."BET FN Sales Channel Code" <> '') then
            BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");

        if not (BETFNSalesChannel."Send Mails from BC" or ManualCall) then
            exit;

        if ManualCall then begin
            BETFNItemRequestHeader.Reset();
            BETFNItemRequestHeader.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
            BETFNItemRequestHeader.SetRange("Source Type", Database::"Sales Line");
            BETFNItemRequestHeader.SetRange("Source Subtype", SalesHeader."Document Type");
            BETFNItemRequestHeader.SetRange("Source No.", SalesHeader."No.");
            if not BETFNItemRequestHeader.FindFirst() then
                Error(NoItemRequestErr);

            if not ConfirmManagement.GetResponse(SendMailQst, false) then
                exit;

            FailedRequest := CheckRequestFailed(BETFNItemRequestHeader);
        end;

        if FailedRequest then
            EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(SalesHeader."No.", Database::"Sales Header", SalesHeader.SystemId, true, "BET FN Email Doc. Entry Type"::"Req.Fail")
        else
            EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntryWithSourceNo(SalesHeader."No.", Database::"Sales Header", SalesHeader.SystemId, true, "BET FN Email Doc. Entry Type"::"Req.Start");

        if (EmailDocEntryNo <> 0) and ManualCall then begin
            //Send e-mail immediately
            BETFNEmailDocumentEntry.SetRange("Entry No.", EmailDocEntryNo);
            BETFNEmailDocumentMgt.SendEmailDocumentEntryBatch(BETFNEmailDocumentEntry, false);

            Message(MailWasSentMsg);
        end;
    end;

    /// <summary>
    /// Checks if an Item Request is failed/cancelled.
    /// </summary>
    /// <param name="BETFNItemRequestHeader">Record "BET FN Item Request Header".</param>
    /// <returns>Return value of type Boolean. True if failed.</returns>
    procedure CheckRequestFailed(BETFNItemRequestHeader: Record "BET FN Item Request Header"): Boolean
    var
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        if BETFNItemRequestHeader.Canceled then
            exit(true);

        BETFNItemRequestLine.Reset();
        BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
        BETFNItemRequestLine.SetRange(Canceled, true);
        if not BETFNItemRequestLine.IsEmpty() then
            exit(true);

        BETFNItemRequestLine.SetRange(Canceled);
        BETFNItemRequestLine.SetRange("Transfer-from Code", '');
        if not BETFNItemRequestLine.IsEmpty() then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Get the customer no. and the e-mail address for a posted warehouse shipment header.
    /// </summary>
    /// <param name="PostedWhseShipmentHeader">Record "Posted Whse. Shipment Header".</param>
    /// <param name="CustomerNo">VAR Code[20].</param>
    /// <param name="SendToAddress">VAR Text.</param>
    procedure GetCustomerAndSendToAddress(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var CustomerNo: Code[20]; var SendToAddress: Text)
    var
        Customer: Record Customer;
        ShiptoAddress: Record "Ship-to Address";
    begin
        Clear(CustomerNo);
        Clear(SendToAddress);

        case PostedWhseShipmentHeader."BET FN Destination Type" of
            PostedWhseShipmentHeader."BET FN Destination Type"::Customer:
                begin
                    Customer.Get(PostedWhseShipmentHeader."BET FN Destination No");
                    CustomerNo := Customer."No.";

                    if (PostedWhseShipmentHeader."BET FN Ship To Code" <> '') then begin
                        ShiptoAddress.Get(CustomerNo, PostedWhseShipmentHeader."BET FN Ship To Code");
                        SendToAddress := ShiptoAddress."E-Mail";
                    end else
                        SendToAddress := Customer."E-Mail";
                end;
        end;
    end;

    /// <summary>
    /// Get the customer no. and the e-mail address for a sales order.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="CustomerNo">VAR Code[20].</param>
    /// <param name="SendToAddress">VAR Text.</param>
    procedure GetSendToAddressForSalesOrder(SalesHeader: Record "Sales Header"; var CustomerNo: Code[20]; var SendToAddress: Text)
    var
        Customer: Record Customer;
        ShiptoAddress: Record "Ship-to Address";
    begin
        Clear(CustomerNo);
        Clear(SendToAddress);

        Customer.Get(SalesHeader."Sell-to Customer No.");
        CustomerNo := Customer."No.";

        if (SalesHeader."Ship-to Code" <> '') then begin
            ShiptoAddress.Get(CustomerNo, SalesHeader."Ship-to Code");
            SendToAddress := ShiptoAddress."E-Mail";
        end else
            SendToAddress := Customer."E-Mail";
    end;

    /// <summary>
    /// Posts the sales invoice(s) when finishing an in-house collection.
    /// </summary>
    /// <param name="BETFNPackageScanHdrArch">Record "BET FN Package Scan Hdr Arch".</param>
    procedure PostProcessInHouseCollection(BETFNPackageScanHdrArch: Record "BET FN Package Scan Hdr Arch")
    var
        BETFNPackageScanLineArch: Record "BET FN Package Scan Line Arch";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        ConfirmManagement: Codeunit "Confirm Management";
        Confirmed: Boolean;
        WithPrint: Boolean;
        WithPrintQst: Label 'Print the invoice(s)?';
    begin
        BETFNPackageScanLineArch.Reset();
        BETFNPackageScanLineArch.SetRange("Document No.", BETFNPackageScanHdrArch."No.");
        BETFNPackageScanLineArch.SetRange("Document Type", BETFNPackageScanHdrArch."Document Type");
        if BETFNPackageScanLineArch.FindSet(false) then
            repeat
                PostedWhseShipmentHeader.SetRange("Whse. Shipment No.", BETFNPackageScanLineArch."Shipment No.");
                PostedWhseShipmentHeader.SetRange("BET FN In-house Collection", true);
                PostedWhseShipmentHeader.FindFirst();

                SalesLine.Reset();
                SalesLine.SetRange("Document Type", SalesLine."Document Type"::Invoice);
                SalesLine.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentHeader."No.");
                if SalesLine.FindFirst() then begin
                    if GuiAllowed() and not Confirmed then begin
                        WithPrint := ConfirmManagement.GetResponse(WithPrintQst, true);
                        Confirmed := true;
                    end;

                    SalesHeader.Reset();
                    SalesHeader.SetRange("Document Type", SalesLine."Document Type");
                    SalesHeader.SetRange("No.", SalesLine."Document No.");

                    BETFNSalesHeaderFunctions.PostMarkedDocuments_FN(SalesHeader, WithPrint, false);  //contains commits!
                end;
            until BETFNPackageScanLineArch.Next() = 0;
    end;

    /// <summary>
    /// Checks the availability quantity for a Sales Header. If something is not in stock, and there is no active Item Request, an Item Request is triggered.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="IsHandled">VAR Boolean, is set to true if something is not in stock.</param>
    procedure CheckAvailabilityWithItemRequest(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNSalesChannel: Record "BET FN Sales Channel";
        ItemVariant: Record "Item Variant";
        SalesLine: Record "Sales Line";
        BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
        ItemRequestCreated: Boolean;
        NotAvailable: Boolean;
        AvailableQty: Decimal;
        QuantityForRequest: Decimal;
        RequestCreatedMsg: Label 'Due to insufficient availability, the order was not released. An Item Request has been created.';
    begin
        if IsHandled then
            exit;

        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or (SalesHeader."BET FN Sales Channel Code" = '') then
            exit;

        BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");
        if not BETFNSalesChannel."Require Availability Check" then
            exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet(true) then begin
            repeat
                if (SalesLine."Shipment Date" <> 0D) and (SalesLine."Outstanding Quantity" <> 0) then begin
                    ItemVariant.Get(SalesLine."No.", SalesLine."Variant Code");
                    AvailableQty := BETFNAvailabilityCalcMgt.GetVariantAvailabilityForSalesLine(SalesLine, ItemVariant, SalesLine."Shipment Date", SalesLine."Location Code");

                    if AvailableQty < SalesLine."Outstanding Quantity" then begin
                        NotAvailable := true;
                        QuantityForRequest := SalesLine."Outstanding Quantity" - AvailableQty;

                        if not BETFNItemRequestMgt.ItemRequestLineExists(Database::"Sales Line", SalesLine."Document Type".AsInteger(), SalesLine."Document No.", SalesLine."Line No.") then begin
                            BETFNItemRequestMgt.CreateItemRequestLineFromSalesLine(SalesHeader, SalesLine, QuantityForRequest, BETFNItemRequestLine);

                            SalesLine."BET FN Quantity in Request" := QuantityForRequest;
                            SalesLine.Modify();

                            ItemRequestCreated := true;
                        end;
                    end;
                end;
            until SalesLine.Next() = 0;

            if NotAvailable then begin
                if ItemRequestCreated then begin
                    BETFNItemRequestHeader.Get(BETFNItemRequestLine."Document No.");

                    BETFNReleaseItemRequest.SetTryFromLocation(true);
                    BETFNReleaseItemRequest.Run(BETFNItemRequestHeader);

                    if (BETFNItemRequestHeader.Status = BETFNItemRequestHeader.Status::Released) then
                        //Release worked
                        SendMailItemRequest(SalesHeader, false, false)
                    else
                        //Release did not work (availability)
                        SendMailItemRequest(SalesHeader, true, false);
                end;

                if GuiAllowed() then
                    Message(RequestCreatedMsg);

                IsHandled := true;
                exit;
            end;
        end;
    end;
}
