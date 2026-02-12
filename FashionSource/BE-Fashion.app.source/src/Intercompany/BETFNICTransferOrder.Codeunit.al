/// <summary>
/// [intercomapny]
/// Modules: 
/// </summary>

codeunit 5079254 "BET FN IC Transfer Order"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Intercompany Setup" = r,
                      tabledata "IC Partner" = r,
                      tabledata "Inventory Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Sales Header" = rmi,
                      tabledata "Sales Line" = rmi,
                      tabledata "Sales Shipment Line" = r,
                      tabledata "Transfer Header" = rm,
                      tabledata "Transfer Shipment Line" = r;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        GotFashionSetup: Boolean;
        GotFashionICSetup: Boolean;

    /// <summary>
    /// Create and post a sales order from a IC Transfer Order.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="TransferShipmentHeader"></param>
    procedure PostICSalesOrderFromTransfer(TransferHeader: Record "Transfer Header"; TransferShipmentHeader: Record "Transfer Shipment Header")
    var
        TransferShipmentLine: Record "Transfer Shipment Line";
        ICPartner: Record "IC Partner";
        ICSetup: Record "BET FN Intercompany Setup";
        SalesHeader: Record "Sales Header";
        ItemLedgerEntry: Record "Item Ledger Entry";
        LineNo: Integer;
        InsufficientInventoryForTransferErr: Label 'There is not enough inventory (currently %1) to transfer the quantity %2 of item %3, colour %4 and size %5.', Comment = '%1 inventory, %2 transfer quantity, %3 item no., %4 colour description, %5 size';
        IsHandled: Boolean;
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        OnBeforePostICSalesOrderFromTransfer(TransferHeader, TransferShipmentHeader, IsHandled);
        if IsHandled then
            exit;

        if not IsIntercompanyTransfer(TransferHeader) then
            exit;

        TransferShipmentHeader.TestField("No.");
        TransferShipmentHeader.TestField("Transfer-from Code");
        TransferShipmentHeader.TestField("Transfer-to Code");
        TransferShipmentHeader.TestField("BET FN Transfer-from Company");
        TransferShipmentHeader.TestField("BET FN Transfer-to Company");

        GetICPartnerFromCompanyName(TransferShipmentHeader."BET FN Transfer-to Company", ICPartner);

        // Create Sales Header
        ICPartner.TestField("Customer No."); // Customer is IC Partner
        CreateSalesOrderHeaderFromTransferShipment(TransferShipmentHeader, ICPartner."Customer No.", SalesHeader);
        SalesHeader.TestField("No.");

        // Create Sales Lines
        TransferShipmentLine.Reset();
        TransferShipmentLine.SetCurrentKey("Document No.", Quantity);
        TransferShipmentLine.SetRange("Document No.", TransferShipmentHeader."No.");
        TransferShipmentLine.SetFilter(Quantity, '<>%1', 0);
        TransferShipmentLine.SetAutoCalcFields("BET FN Colour Description");
        TransferShipmentLine.FindSet(false);  // has to exist
        LineNo := 10000;

        repeat
            TransferShipmentLine.TestField("Item No.");
            TransferShipmentLine.TestField("Variant Code");
            TransferShipmentLine.TestField("Transfer-from Code");

            // not allowed to transfer without inventory
            ItemLedgerEntry.Reset();
            ItemLedgerEntry.SetCurrentKey("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
            ItemLedgerEntry.SetRange("Item No.", TransferShipmentLine."Item No.");
            ItemLedgerEntry.SetRange("Variant Code", TransferShipmentLine."Variant Code");
            ItemLedgerEntry.SetRange("Location Code", TransferShipmentLine."Transfer-from Code");
            ItemLedgerEntry.SetRange(Open, true);
            ItemLedgerEntry.CalcSums("Remaining Quantity");

            if ItemLedgerEntry."Remaining Quantity" < TransferShipmentLine.Quantity then
                Error(InsufficientInventoryForTransferErr, ItemLedgerEntry."Remaining Quantity", TransferShipmentLine.Quantity, TransferShipmentLine."Item No.", TransferShipmentLine."BET FN Colour Description", TransferShipmentLine."BET FN Size");

            CreateSalesOrderLineFromTransferShipment(SalesHeader, TransferShipmentHeader, TransferShipmentLine, LineNo);

            LineNo := LineNo + 10000;
        until TransferShipmentLine.Next() = 0;

        PostSalesOrder(SalesHeader);
    end;

    /// <summary>
    ///  Creates the Sales Header From a Transfer Shipment.
    /// </summary>
    /// <param name="TransferShipmentHeader"></param>
    /// <param name="CustomerNo"></param>
    /// <param name="SalesHeader"></param>
    local procedure CreateSalesOrderHeaderFromTransferShipment(TransferShipmentHeader: Record "Transfer Shipment Header"; CustomerNo: Code[20]; var SalesHeader: Record "Sales Header")
    var
        BETFNT36SalesHeadManualEH: Codeunit "BET FN T36 SalesHead Manual EH";
    begin
        GetFashionSetup();
        if BETFNFashionSetup."IC Order Nos." = '' then
            TestICFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("IC Order Nos."));
        if BETFNFashionSetup."IC Order Type (Sale)" = '' then
            TestICFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo("IC Order Type (Sale)"));

        BETFNT36SalesHeadManualEH.SetNoSeriesCode(BETFNFashionSetup."IC Order Nos."); // Use IC specify Nos for Sales Document

        BindSubscription(BETFNT36SalesHeadManualEH);

        Clear(SalesHeader);
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        OnBeforeInsertSalesHeader(SalesHeader, TransferShipmentHeader);
        SalesHeader.Insert(true);
        OnAfterInsertSalesHeader(SalesHeader, TransferShipmentHeader);

        SalesHeader.Validate("Sell-to Customer No.", CustomerNo);
        SalesHeader.TestField("Prices Including VAT", false);
        SalesHeader.Validate("Order Date", TransferShipmentHeader."Posting Date");
        SalesHeader.Validate("Document Date", TransferShipmentHeader."Posting Date");
        SalesHeader.Validate("Posting Date", TransferShipmentHeader."Posting Date");
        SalesHeader.Validate("Location Code", TransferShipmentHeader."Transfer-from Code");
        SalesHeader."External Document No." := TransferShipmentHeader."No.";
        SalesHeader."BET FN Source Type" := Database::"Transfer Shipment Header";
        SalesHeader."BET FN Source No" := TransferShipmentHeader."No.";
        SalesHeader."BET FN Intercompany Src Subt" := Enum::"Purchase Document Type"::Order.AsInteger();  // Destination Company gets same order nr and order type
        SalesHeader."BET FN Intercompany Source No" := SalesHeader."No.";
        SalesHeader."BET FN Intercompany Source Co" := TransferShipmentHeader."BET FN Transfer-to Company";
        SalesHeader.Validate("BET FN Order Type Variable", BETFNFashionSetup."IC Order Type (Sale)");
        OnBeforeModifySalesHeader(SalesHeader, TransferShipmentHeader);
        SalesHeader.Modify();
        OnAfterModifySalesHeader(SalesHeader, TransferShipmentHeader);

        UnbindSubscription(BETFNT36SalesHeadManualEH);
    end;

    /// <summary>
    /// Creates the Sales Line from a Transfer Shipment.
    /// </summary>
    /// <param name="SalesHeader"></param>
    /// <param name="TransferShipmentHeader"></param>
    /// <param name="TransferShipmentLine"></param>
    /// <param name="LineNo"></param>
    local procedure CreateSalesOrderLineFromTransferShipment(SalesHeader: Record "Sales Header"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferShipmentLine: Record "Transfer Shipment Line"; LineNo: Integer)
    var
        SalesLine: Record "Sales Line";
        ItemVariant: Record "Item Variant";
        Item: Record Item;
        BETFNPurchasePrCalcFuncs: Codeunit "BET FN Purchase Pr Calc Funcs";
        ICSalesPrice: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateSalesOrderLineFromTransferShipment(SalesHeader, SalesLine, TransferShipmentHeader, TransferShipmentLine, LineNo, IsHandled);
        if IsHandled then
            exit;

        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.TestField("No.");

        Clear(SalesLine);
        SalesLine.SetHideValidationDialog(true);
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        SalesLine."Line No." := LineNo;
        OnBeforeInsertSalesLine(SalesLine, TransferShipmentLine);
        SalesLine.Insert(true);
        OnAfterInsertSalesLine(SalesLine, TransferShipmentLine);

        ItemVariant.Get(TransferShipmentLine."Item No.", TransferShipmentLine."Variant Code"); // has to exist
        Item.Get(TransferShipmentLine."Item No.");

        OnBeforeSetICSalesPrice(SalesHeader, SalesLine, TransferShipmentHeader, TransferShipmentLine, LineNo, IsHandled);
        if not IsHandled then
            ICSalesPrice := BETFNPurchasePrCalcFuncs.GetPurchasePriceV16(Item."Vendor No.", Item."No.", ItemVariant.Code, SalesHeader."Currency Code", SalesHeader."Posting Date", '', '');

        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", TransferShipmentLine."Item No.");
        SalesLine.Validate("Variant Code", TransferShipmentLine."Variant Code");

        if TransferShipmentLine."Transfer-from Bin Code" <> '' then
            SalesLine.Validate("Bin Code", TransferShipmentLine."Transfer-from Bin Code");

        SalesLine.Validate(Quantity, TransferShipmentLine.Quantity);
        SalesLine.Validate("Qty. to Ship", SalesLine."Outstanding Quantity");
        SalesLine.Validate("Unit Price", ICSalesPrice);
        SalesLine."BET FN Source Type" := Database::"Transfer Shipment Line";
        SalesLine."BET FN Source No" := TransferShipmentLine."Document No.";
        SalesLine."BET FN Source Line No" := TransferShipmentLine."Line No.";
        SalesLine."BET FN Intercompany Source Co" := TransferShipmentHeader."BET FN Transfer-to Company";
        SalesLine."BET FN Intercompany Src Subt" := Enum::"Purchase Document Type"::Order.AsInteger(); // Destination Company gets same order nr an order type
        SalesLine."BET FN Intercompany Source No" := SalesLine."Document No.";
        SalesLine."BET FN Intercompany Src Ln No" := SalesLine."Line No.";
        OnBeforeModifySalesLine(SalesLine, TransferShipmentLine);
        SalesLine.Modify(true);
        OnAfterModifySalesLine(SalesLine, TransferShipmentLine);
    end;

    /// <summary>
    /// finalize an post the sales order created from a IC Transfer Order.
    /// </summary>
    /// <param name="SalesHeader"></param>
    local procedure PostSalesOrder(var SalesHeader: Record "Sales Header")
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
    begin
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.TestField("No.");

        Clear(ReleaseSalesDocument);

        // Attention! An IC transaction is not sent here!
        // This is intentional because the transaction of the shipment posting also creates the purchase order in the other client.
        ReleaseSalesDocument.Run(SalesHeader);

        SalesHeader.Ship := true;
        SalesHeader.Invoice := false;
        SalesHeader.Receive := false;

        Clear(BETFNSalesPostingFunctions);
        BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeader);

        SalesHeader.TestField("Last Shipping No.");

        Commit();   // mandatory because the post might create a job queue in a diffrent company which is already being processed.
                    // Thats the reason why the post is not allowed to rollback. 
                    // This is not critical, because the structure and posting of the sales invoice can be carried out manually at any time.

        GetFashionICSetup();
        if BETFNIntercompanySetup."Post Sales invoice" then
            // has to be a purchase invoice for the current company. Otherwise the Fashion-IC-Process will not work. 
            PostSalesInvoiceForShipment(SalesHeader, SalesHeader."Last Shipping No.");
    end;

    local procedure PostSalesInvoiceForShipment(SalesHeader: Record "Sales Header"; SalesShipmentNo: Code[20])
    var
        SalesShipmentLine: Record "Sales Shipment Line";
        SalesHeaderInvoice: Record "Sales Header";
        SalesGetShipment: Codeunit "Sales-Get Shipment";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
    begin
        SalesHeader.TestField("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.TestField("No.");

        SalesShipmentLine.Reset();
        SalesShipmentLine.SetCurrentKey("Document No.", Type, Quantity, "Qty. Shipped Not Invoiced");
        SalesShipmentLine.SetRange("Document No.", SalesShipmentNo);
        SalesShipmentLine.SetFilter(Type, '<>%1', SalesShipmentLine.Type::" ");
        SalesShipmentLine.SetFilter(Quantity, '<>%1', 0);
        SalesShipmentLine.SetFilter("Qty. Shipped Not Invoiced", '<>%1', 0);
        SalesShipmentLine.FindFirst();  // has to exist

        Clear(SalesHeaderInvoice);
        SalesHeaderInvoice.SetHideValidationDialog(true);
        SalesHeaderInvoice."Document Type" := SalesHeaderInvoice."Document Type"::Invoice;
        SalesHeaderInvoice.Insert(true);

        SalesHeaderInvoice.Validate("Sell-to Customer No.", SalesHeader."Bill-to Customer No.");
        SalesHeaderInvoice.TestField("Prices Including VAT", false);
        SalesHeaderInvoice.Validate("Order Date", SalesHeader."Order Date");
        SalesHeaderInvoice.Validate("Document Date", SalesHeader."Document Date");
        SalesHeaderInvoice.Validate("Posting Date", SalesHeader."Posting Date");
        SalesHeaderInvoice.Validate("Location Code", SalesHeader."Location Code");
        SalesHeaderInvoice."External Document No." := SalesHeader."External Document No.";
        SalesHeaderInvoice."BET FN Source Type" := SalesHeader."BET FN Source Type";
        SalesHeaderInvoice."BET FN Source No" := SalesHeader."BET FN Source No";
        SalesHeaderInvoice.Validate("BET FN Order Type Variable", SalesHeader."BET FN Order Type Variable");
        SalesHeaderInvoice.Modify();

        SalesGetShipment.SetSalesHeader(SalesHeaderInvoice);
        SalesGetShipment.CreateInvLines(SalesShipmentLine);

        ReleaseSalesDocument.Run(SalesHeaderInvoice);

        SalesHeaderInvoice.Ship := false;
        SalesHeaderInvoice.Invoice := true;
        SalesHeaderInvoice.Receive := false;

        Clear(BETFNSalesPostingFunctions);
        BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(SalesHeaderInvoice);
    end;

    #region helper funcs

    /// <summary>
    /// CheckForConsignmentItemOnTransferLine.
    /// </summary>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    /// <param name="xTransferLine">VAR Record "Transfer Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CheckForConsignmentItemOnTransferLine(var TransferLine: Record "Transfer Line"; var xTransferLine: Record "Transfer Line"; CurrFieldNo: Integer)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        TransferHeader: Record "Transfer Header";
        ConsiItemNotAllowedErr: Label 'It is not allowed to use a consignment item for an intercompany transfer order. The item %1 on transfer line %2 has the %3 "%4".', Comment = 'Item %1, TransferLine %2, FieldCaption %3, FieldValue %4';
        IsHandled: Boolean;
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        OnBeforeCheckForConsignmentItemOnTransferLine(TransferLine, xTransferLine, CurrFieldNo, IsHandled);
        if IsHandled then
            exit;

        if TransferHeader.Get(TransferLine."Document No.") then
            if IsIntercompanyTransfer(TransferHeader) then
                if CurrFieldNo = TransferLine.FieldNo(TransferLine."Item No.") then
                    if xTransferLine."Item No." <> TransferLine."Item No." then
                        if TransferLine."BET FN Retail Consignment Type" <> TransferLine."BET FN Retail Consignment Type"::" " then
                            Error(ConsiItemNotAllowedErr,
                                TransferLine."Item No.",
                                TransferLine."Line No.",
                                TransferLine.FieldCaption("BET FN Retail Consignment Type"),
                                TransferLine."BET FN Retail Consignment Type");
    end;

    procedure CheckDirectTransfer(TransferHeader: Record "Transfer Header")
    var
        DirectTransferIsMandatoryForICErr: Label 'Direct transfer is mandatory for intercompany transfers. Please use "direct transfer" or change a transfer location!';
    begin
        if (TransferHeader."Transfer-from Code" <> '')
        and (TransferHeader."Transfer-to Code" <> '')
        and not TransferHeader."Direct Transfer"
        and IsIntercompanyTransfer(TransferHeader) then
            Error(DirectTransferIsMandatoryForICErr);
    end;

    /// <summary>
    /// Want to disable the base app function VerifyNoInboundWhseHandlingOnLocation() for direct transfer. 
    /// with direct transfer there is never a warehouse receipt, because of the BE-Fashion Codeunit "BET FN TransfOrd Without Trans", even if the storage location is configured for this.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <returns></returns>
    procedure CheckTransitLocationsOnRelease(var TransferHeader: Record "Transfer Header"): Boolean
    var
        InventorySetup: Record "Inventory Setup";
    begin
        if not IsIntercompanyTransfer(TransferHeader) then
            exit(false);

        if not TransferHeader."Direct Transfer" then
            exit(false);

        InventorySetup.Get();

        if InventorySetup."Direct Transfer Posting" = InventorySetup."Direct Transfer Posting"::"Receipt and Shipment" then begin
            TransferHeader.VerifyNoOutboundWhseHandlingOnLocation(TransferHeader."Transfer-from Code");
            //TransferHeader.VerifyNoInboundWhseHandlingOnLocation(TransferHeader."Transfer-to Code");
            exit(true);
        end;

        exit(false);
    end;

    procedure CheckWarehouse(TransferLine: Record "Transfer Line"; Location: Record Location; Receive: Boolean; var IsHandled: Boolean)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        WhseValidateSourceLine: Codeunit "Whse. Validate Source Line";
        ShowDialog: Option " ",Message,Error;
        DialogText: Text;
        WarehouseRequiredLbl: Label 'Warehouse %1 is required for %2 = %3.', Comment = '%1 Dialog Text, %2 Transfer Line No Caption, %3 Transfer Line No';
        InformationMayBeDisregardedLbl: Label '\The entered information may be disregarded by warehouse operations.';
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        OnBeforeCheckWarehouse(TransferLine, Location, Receive, IsHandled);
        if IsHandled then
            exit;

        if not IsIntercompanyTransfer(TransferLine) then
            exit;

        if Location."Directed Put-away and Pick" then begin
            ShowDialog := ShowDialog::Error;

            if Receive then
                DialogText := Location.GetRequirementText(Location.FieldNo("Require Receive"))
            else
                DialogText := Location.GetRequirementText(Location.FieldNo("Require Shipment"));
        end else begin
            if Receive and (Location."Require Receive" or Location."Require Put-away") then begin
                if WhseValidateSourceLine.WhseLinesExist(Database::"Transfer Line", 1, TransferLine."Document No.", TransferLine."Line No.", 0, TransferLine.Quantity) then
                    ShowDialog := ShowDialog::Error
                else
                    if Location."Require Receive" then
                        ShowDialog := ShowDialog::Message;

                if Location."Require Receive" then
                    DialogText := Location.GetRequirementText(Location.FieldNo("Require Receive"))
                else
                    DialogText := Location.GetRequirementText(Location.FieldNo("Require Put-away"));

                // no message on direct transfer. Posting always without Warehouse Receipt
                if TransferLine."Direct Transfer" then
                    ShowDialog := ShowDialog::" ";
            end;

            if not Receive and (Location."Require Shipment" or Location."Require Pick") then begin
                if WhseValidateSourceLine.WhseLinesExist(Database::"Transfer Line", 0, TransferLine."Document No.", TransferLine."Line No.", 0, TransferLine.Quantity) then
                    ShowDialog := ShowDialog::Error
                else
                    if Location."Require Shipment" then
                        ShowDialog := ShowDialog::Message;

                if Location."Require Shipment" then
                    DialogText := Location.GetRequirementText(Location.FieldNo("Require Shipment"))
                else
                    DialogText := Location.GetRequirementText(Location.FieldNo("Require Pick"));
            end;
        end;

        case ShowDialog of
            ShowDialog::Message:
                Message(WarehouseRequiredLbl + InformationMayBeDisregardedLbl, DialogText, TransferLine.FieldCaption("Line No."), TransferLine."Line No.");
            ShowDialog::Error:
                Error(WarehouseRequiredLbl, DialogText, TransferLine.FieldCaption("Line No."), TransferLine."Line No.");
        end;

        IsHandled := true;
    end;

    /// <summary>
    /// Copy From BaseApp UpdateWithWarehouseShipReceive() and add "and not TransferLine."Direct Transfer" then"
    /// </summary>
    /// <param name="TransferLine"></param>
    /// <param name="IsHandled"></param>
    procedure UpdateWithWarehouseShipReceive(var TransferLine: Record "Transfer Line"; var IsHandled: Boolean)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        Location: Record Location;
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if not IsIntercompanyTransfer(TransferLine) then
            exit;

        if Location.RequireShipment(TransferLine."Transfer-from Code") then
            TransferLine.Validate("Qty. to Ship", 0)
        else
            TransferLine.Validate("Qty. to Ship", TransferLine."Outstanding Quantity");

        if Location.RequireReceive(TransferLine."Transfer-to Code") and not TransferLine."Direct Transfer" then
            TransferLine.Validate("Qty. to Receive", 0)
        else begin
            if TransferLine."In-Transit Code" <> '' then
                TransferLine.Validate("Qty. to Receive", TransferLine."Qty. in Transit");

            if (TransferLine."In-Transit Code" = '') and (TransferLine."Quantity Shipped" = TransferLine."Quantity Received") then
                TransferLine.Validate("Qty. to Receive", TransferLine."Qty. to Ship");
        end;

        IsHandled := true;
    end;

    /// <summary>
    /// Set the Company name attached to the location. 
    /// </summary>
    /// <param name="LocationCode"></param>
    /// <param name="CheckLocationIsCurrentCompany"> A flag to specify if you want to check if the LocationCode is attached to the current company.</param>
    /// <param name="CompanyName">The Varible to save the Company name in.</param>
    procedure SetCompanyNameOfLocation(LocationCode: Code[10]; CheckLocationIsCurrentCompany: Boolean; var CompanyName: Text[30])
    var
        ICSetup: Record "BET FN Intercompany Setup";
        Location: Record Location;
        TransferHeader: Record "Transfer Header";
        LocationCompanyIsNotCurrentCompanyErr: Label 'The location %1 must be attached to the current company %2 to use it as %3.', Comment = '%1 location code, %2 company name, %3 field caption of transfer-from code';
        InTransitIsNotAllowedErr: Label 'Location %1 is not allowed beacause it is a In-Transit Location! Please use another Location.', Comment = '%1 location code';
    begin
        Clear(CompanyName);

        if LocationCode = '' then
            exit;

        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        Location.Get(LocationCode);
        if Location."BET FN Attached To Company" = '' then
            exit; // then no IC Transfer
        if Location."Use As In-Transit" then
            Error(InTransitIsNotAllowedErr, Location.Code);

        if CheckLocationIsCurrentCompany and (Location."BET FN Attached To Company" <> CompanyName()) then
            Error(LocationCompanyIsNotCurrentCompanyErr, LocationCode, CompanyName(), TransferHeader.FieldCaption("Transfer-from Code"));

        CompanyName := Location."BET FN Attached To Company";
    end;

    /// <summary>
    /// Set direct transfer for a IC Transfer Order.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <param name="OnBeforeEvent"></param>
    procedure SetDirectTransfer(var TransferHeader: Record "Transfer Header"; OnBeforeEvent: Boolean)
    var
        ICSetup: Record "BET FN Intercompany Setup";
        NeedFashionCUErr: Label 'The Intercompany process is only allwoed with the Fashion Codeunit for direct transfer. Please enable the field %1 in the %2', Comment = '%1 Fieldcaption of "Post direct Transfer with FN", %2 Table Caption of Fashion setup';
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        if not IsIntercompanyTransfer(TransferHeader) then
            exit;

        if not OnBeforeEvent then begin

            GetFashionSetup();
            // IC Transfer only with FN-Codeunit
            if not BETFNFashionSetup."Post direct Transfer with FN" then
                Error(NeedFashionCUErr, BETFNFashionSetup.FieldCaption("Post direct Transfer with FN"), BETFNFashionSetup.TableCaption());

            TransferHeader.VerifyNoOutboundWhseHandlingOnLocation(TransferHeader."Transfer-from Code");
            TransferHeader."Direct Transfer" := true;
            TransferHeader.Validate("In-Transit Code", '');
            TransferHeader.Modify(true);
            TransferHeader.UpdateTransLines(TransferHeader, TransferHeader.FieldNo("Direct Transfer"));
            // not allowed for direct transfer:
            //TransferHeader.VerifyNoInboundWhseHandlingOnLocation(TransferHeader."Transfer-to Code");
        end else
            if OnBeforeEvent then
                TransferHeader.Validate("Direct Transfer", false);
    end;

    /// <summary>
    /// Checks if the current Transfer Order is a intercompany process.
    /// </summary>
    /// <param name="TransferShipmentHeader"></param>
    /// <returns></returns>
    procedure IsIntercompanyTransfer(TransferShipmentHeader: Record "Transfer Shipment Header"): Boolean
    begin
        exit(IsIntercompanyTransfer(TransferShipmentHeader."Transfer-from Code", TransferShipmentHeader."Transfer-to Code", TransferShipmentHeader."BET FN Transfer-from Company", TransferShipmentHeader."BET FN Transfer-to Company"))
    end;

    /// <summary>
    /// Checks if the current Transfer Order is a intercompany process.
    /// </summary>
    /// <param name="TransferHeader"></param>
    /// <returns></returns>
    procedure IsIntercompanyTransfer(TransferHeader: Record "Transfer Header"): Boolean
    begin
        exit(IsIntercompanyTransfer(TransferHeader."Transfer-from Code", TransferHeader."Transfer-to Code", TransferHeader."BET FN Transfer-from Company", TransferHeader."BET FN Transfer-to Company"))
    end;

    /// <summary>
    /// Checks if the current Transfer Order is a intercompany process.
    /// </summary>
    /// <param name="TransferLine"></param>
    /// <returns></returns>
    procedure IsIntercompanyTransfer(TransferLine: Record "Transfer Line"): Boolean
    var
        TransferHeader: Record "Transfer Header";
    begin
        if TransferHeader.Get(TransferLine."Document No.") then
            exit(IsIntercompanyTransfer(TransferHeader."Transfer-from Code", TransferHeader."Transfer-to Code", TransferHeader."BET FN Transfer-from Company", TransferHeader."BET FN Transfer-to Company"))
        else
            exit(false);
    end;

    local procedure IsIntercompanyTransfer(TransferFromCode: Code[10]; TransferToCode: Code[10]; TransferFromCompanyName: Text[30]; TransferToCompanyName: Text[30]): Boolean
    var
        BETFNICSetup: Record "BET FN Intercompany Setup";
        IsHandled, Result : Boolean;
    begin
        OnBeforeIsIntercompanyTransfer(IsHandled, Result);
        if IsHandled then
            exit(Result);

        if not BETFNICSetup.Get() then
            exit(false);

        if not BETFNICSetup."Use IC Transfer Order" then
            exit(false);

        if (TransferFromCode = '') or (TransferToCode = '') then
            exit(false);
        if (TransferFromCompanyName = '') or (TransferToCompanyName = '') then
            exit(false);

        exit(TransferFromCompanyName <> TransferToCompanyName);
    end;

    local procedure GetICPartnerFromCompanyName(ForCompanyName: Text[30]; var ICPartner: Record "IC Partner")
    begin
        Clear(ICPartner);

        if ForCompanyName = '' then
            exit;

        ICPartner.Reset();
        ICPartner.SetRange("Inbox Details", ForCompanyName);
        if ICPartner.FindFirst() then;
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            GotFashionSetup := true;
        end;
    end;

    local procedure GetFashionICSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionICSetup then begin
            BETFNHelpersSetup.GetFashionICSetup(BETFNIntercompanySetup);
            GotFashionICSetup := true;
        end;
    end;
    #endregion

    #region error handling
    procedure TestICFields(Type: Integer; FieldNo: Integer)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        ErrorInfo: ErrorInfo;
        FieldNotFilledErr: Label 'Field needs to be filled!';
        FieldNoValueErr: Label 'The Field "%1" on Table "%2" has no value. Please specify one.', Comment = '%1 Fieldcaption, %2 Tablecaption';
    begin
        case Type of
            Database::"BET FN Fashion Setup":
                begin
                    GetFashionSetup();
                    RecordRef.GetTable(BETFNFashionSetup);
                    FieldRef := RecordRef.Field(FieldNo);

                    ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
                    ErrorInfo.ErrorType := ErrorInfo.ErrorType::Client;
                    ErrorInfo.Title := FieldNotFilledErr;
                    ErrorInfo.Message := StrSubstNo(FieldNoValueErr, FieldRef.Caption(), RecordRef.Caption());
                    ErrorInfo.AddAction('Open Fashion Setup', Codeunit::"BET FN IC Transfer Order", 'OpenFashionSetup');
                    Error(ErrorInfo);
                end;
        end;
    end;

    procedure OpenFashionSetup(ReceivedErr: ErrorInfo)
    var
        BETFNFashionSetupPage: Page "BET FN Fashion Setup";
    begin
        BETFNFashionSetupPage.Run();
    end;
    #endregion

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesLine(var SalesLine: Record "Sales Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSalesLine(var SalesLine: Record "Sales Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySalesLine(var SalesLine: Record "Sales Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifySalesLine(var SalesLine: Record "Sales Line"; TransferShipmentLine: Record "Transfer Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesHeader(var SalesHeader: Record "Sales Header"; TransferShipmentHeader: Record "Transfer Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertSalesHeader(var SalesHeader: Record "Sales Header"; TransferShipmentHeader: Record "Transfer Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySalesHeader(var SalesHeader: Record "Sales Header"; TransferShipmentHeader: Record "Transfer Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifySalesHeader(var SalesHeader: Record "Sales Header"; TransferShipmentHeader: Record "Transfer Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostICSalesOrderFromTransfer(TransferHeader: Record "Transfer Header"; TransferShipmentHeader: Record "Transfer Shipment Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckForConsignmentItemOnTransferLine(var TransferLine: Record "Transfer Line"; var xTransferLine: Record "Transfer Line"; CurrFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetICSalesPrice(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferShipmentLine: Record "Transfer Shipment Line"; LineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrderLineFromTransferShipment(SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; TransferShipmentHeader: Record "Transfer Shipment Header"; TransferShipmentLine: Record "Transfer Shipment Line"; LineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWarehouse(TransferLine: Record "Transfer Line"; Location: Record Location; Receive: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsIntercompanyTransfer(var IsHandled: Boolean; var Result: Boolean)
    begin
    end;
}