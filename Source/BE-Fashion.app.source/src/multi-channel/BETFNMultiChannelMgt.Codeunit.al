/// <summary>
/// [multi-channel]
/// </summary>
codeunit 5079343 "BET FN Multi-Channel Mgt."
{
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
    /// Sends an e-mail to a customer to inform them that an order is ready for in-house collection.
    /// </summary>
    /// <param name="PostedWhseShipmentHeader">Posted Warehouse Shipment Header for which to send the e-mail.</param>
    /// <param name="ManualCall">Determines if the function is called manually, which triggers additional checks.</param>
    procedure SendMailInhouseCollection(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; ManualCall: Boolean)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        SalesHeader: Record "Sales Header";
        BETFNSalesChannel: Record "BET FN Sales Channel";
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        PackageClaimedErr: Label 'Posted Warehouse Shipment %1 was collected already.', Comment = '%1: Posted Warehouse Shipment ID';
        SendMailQst: Label 'Do you want to send an e-mail to the customer to inform them that their order is ready to be collected?';
        MailWasSentMsg: Label 'E-mail was sent.';
        EmailDocEntryNo: Integer;
    begin
        if not PostedWhseShipmentHeader."BET FN In-house Collection" then
            exit;

        if SalesHeader.Get(PostedWhseShipmentHeader."BET FN Source Subtype", PostedWhseShipmentHeader."BET FN Source No") then begin
            if (SalesHeader."BET FN Sales Channel Code" <> '') then
                BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");
        end;

        if not (BETFNSalesChannel."Send Mails from BC" or ManualCall) then
            exit;

        if ManualCall then begin
            if PostedWhseShipmentHeader."BET FN Collected" then
                Error(PackageClaimedErr, PostedWhseShipmentHeader."No.");

            if not Confirm(SendMailQst, false) then
                exit;
        end;

        EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntry(Database::"Posted Whse. Shipment Header", PostedWhseShipmentHeader.SystemId, true, "BET FN Email Doc. Entry Type"::"Inh.Coll.");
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
    /// <param name="ManualCall">Determines if the Item Request includes cancelled or unavailable lines. This parameter is not relevant for manual calls of the function.</param>
    /// <param name="ManualCall">Determines if the function is called manually, which triggers additional checks and the immediate sending of the e-mail.</param>
    procedure SendMailItemRequest(SalesHeader: Record "Sales Header"; FailedRequest: Boolean; ManualCall: Boolean)
    var
        BETFNEmailDocumentEntry: Record "BET FN Email Document Entry";
        BETFNSalesChannel: Record "BET FN Sales Channel";
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
        NoItemRequestErr: Label 'There is no Item Request for this order.';
        SendMailQst: Label 'Do you want to send an e-mail to the customer to inform them about existing Item Requests?';
        MailWasSentMsg: Label 'E-mail was sent.';
        EmailDocEntryNo: Integer;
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

            if not Confirm(SendMailQst, false) then
                exit;

            FailedRequest := CheckRequestFailed(BETFNItemRequestHeader);
        end;

        if FailedRequest then
            EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntry(Database::"Sales Header", SalesHeader.SystemId, true, "BET FN Email Doc. Entry Type"::"Req.Fail")
        else
            EmailDocEntryNo := BETFNEmailDocumentMgt.CreateEmailDocumentEntry(Database::"Sales Header", SalesHeader.SystemId, true, "BET FN Email Doc. Entry Type"::"Req.Start");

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
        if not BETFNItemRequestLine.IsEmpty then
            exit(true);

        BETFNItemRequestLine.SetRange(Canceled);
        BETFNItemRequestLine.SetRange("Transfer-from Code", '');
        if not BETFNItemRequestLine.IsEmpty then
            exit(true);

        exit(false);
    end;

    /// <summary>
    /// Get the customer no. and the e-mail address for a posted warehouse shipment header.
    /// </summary>
    /// <param name="BETFNPackageHeaderArchive">Record "Posted Whse. Shipment Header".</param>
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
        SalesInvoiceLine: Record "Sales Line";
        SalesInvoiceHeader: Record "Sales Header";
        BETFNSalesHeaderFunctions: Codeunit "BET FN Sales Header Functions";
        WithPrintQst: Label 'Print the invoice(s)?';
        WithPrint: Boolean;
        Confirmed: Boolean;
    begin
        BETFNPackageScanLineArch.Reset();
        BETFNPackageScanLineArch.SetRange("Document No.", BETFNPackageScanHdrArch."No.");
        BETFNPackageScanLineArch.SetRange("Document Type", BETFNPackageScanHdrArch."Document Type");
        if BETFNPackageScanLineArch.FindSet(false, false) then begin
            repeat
                PostedWhseShipmentHeader.SetRange("Whse. Shipment No.", BETFNPackageScanLineArch."Shipment No.");
                PostedWhseShipmentHeader.SetRange("BET FN In-house Collection", true);
                PostedWhseShipmentHeader.FindFirst();

                SalesInvoiceLine.Reset();
                SalesInvoiceLine.SetRange("Document Type", SalesInvoiceLine."Document Type"::Invoice);
                SalesInvoiceLine.SetRange("BET FN Posted Whse Shpt No", PostedWhseShipmentHeader."No.");
                if SalesInvoiceLine.FindFirst() then begin
                    if GuiAllowed() and not Confirmed then begin
                        WithPrint := Confirm(WithPrintQst, true);
                        Confirmed := true;
                    end;

                    SalesInvoiceHeader.Reset();
                    SalesInvoiceHeader.SetRange("Document Type", SalesInvoiceLine."Document Type");
                    SalesInvoiceHeader.SetRange("No.", SalesInvoiceLine."Document No.");

                    BETFNSalesHeaderFunctions.PostMarkedDocuments_FN(SalesInvoiceHeader, WithPrint, false);  //contains commits!
                end;
            until BETFNPackageScanLineArch.Next() = 0;
        end;
    end;

    /// <summary>
    /// Checks the availability quantity for a Sales Header. If something is not in stock, and there is no active Item Request, an Item Request is triggered.
    /// </summary>
    /// <param name="SalesHeader">VAR Record "Sales Header".</param>
    /// <param name="IsHandled">VAR Boolean, is set to TRUE if something is not in stock.</param>
    procedure CheckAvailabilityWithItemRequest(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNSalesChannel: Record "BET FN Sales Channel";
        ItemVariant: Record "Item Variant";
        SalesLine: Record "Sales Line";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
        BETFNItemRequestMgt: Codeunit "BET FN Item Request Mgt";
        BETFNReleaseItemRequest: Codeunit "BET FN Release Item Request";
        AvailableQty: Decimal;
        QuantityForRequest: Decimal;
        NotAvailable: Boolean;
        ItemRequestCreated: Boolean;
        RequestCreatedMsg: Label 'Due to insufficient availability, the order was not released. An Item Request has been created.';
    begin
        if IsHandled then
            exit;

        if (SalesHeader."Document Type" <> SalesHeader."Document Type"::Order) or (SalesHeader."BET FN Sales Channel Code" = '') then
            exit;

        BETFNSalesChannel.Get(SalesHeader."BET FN Sales Channel Code");
        IF NOT BETFNSalesChannel."Require Availability Check" then
            exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        if SalesLine.FindSet(true, false) then begin
            repeat
                if (SalesLine."Shipment Date" <> 0D) and (SalesLine."Outstanding Quantity" <> 0) then begin
                    ItemVariant.Get(SalesLine."No.", SalesLine."Variant Code");
                    AvailableQty := BETFNAvailabilityCalcMgt.GetVariantAvailabilityForSalesLine(SalesLine, ItemVariant, SalesLine."Shipment Date", SalesLine."Location Code");

                    if AvailableQty < SalesLine."Outstanding Quantity" then begin
                        NotAvailable := true;
                        QuantityForRequest := SalesLine."Outstanding Quantity" - AvailableQty;

                        if not BETFNItemRequestMgt.ItemRequestLineExists(Database::"Sales Line", SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.") then begin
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

                    if (BETFNItemRequestHeader.Status = BETFNItemRequestHeader.Status::Released) then begin
                        //Release worked
                        SendMailItemRequest(SalesHeader, false, false);
                    end else begin
                        //Release did not work (availability)
                        SendMailItemRequest(SalesHeader, true, false);
                        //TODO: Cancellation: Webshop Interaction, Sales Order and Item Request consequences
                    end;
                end;

                if GuiAllowed() then
                    Message(RequestCreatedMsg);

                IsHandled := true;
                exit;
            end;
        end;
    end;
}
