/// <summary>
/// This codeunit replaces Code unit 5763 "Whse.-Post Shipment" from Cronus. Adjustments in the Cronus functions are marked with 'BE-terna Fashion'.
/// [warehouse-shipment] [transfer-customer]
/// Modules: 
/// </summary>
codeunit 5138662 "BET FN Warehouse Post Shpt"
{
    Access = Public;
    Permissions = tabledata "Assemble-to-Order Link" = r,
                              tabledata "Assembly Header" = rm,
                              tabledata "BET FN Fashion Setup" = r,
                              tabledata "Location" = r,
                              tabledata "Posted Whse. Shipment Header" = r,
                              tabledata "Purch. Cr. Memo Hdr." = r,
                              tabledata "Purchase Header" = rm,
                              tabledata "Purchase Line" = rm,
                              tabledata "Reservation Entry" = r,
                              tabledata "Return Shipment Header" = r,
                              tabledata "Sales Header" = rmi,
                              tabledata "Sales Invoice Header" = rid,
                              tabledata "Sales Line" = rm,
                              tabledata "Sales Shipment Header" = r,
                              tabledata "Sales Shipment Line" = r,
                              tabledata "Service Header" = rm,
                              tabledata "Service Invoice Header" = r,
                              tabledata "Service Line" = rm,
                              tabledata "Service Shipment Header" = r,
                              tabledata "Transfer Header" = rm,
                              tabledata "Transfer Line" = rm,
                              tabledata "Transfer Shipment Header" = r,
                              tabledata "Warehouse Journal Line" = r,
                              tabledata "Warehouse Request" = r,
                              tabledata "Warehouse Setup" = r,
                              tabledata "Warehouse Shipment Header" = rm,
                              tabledata "Warehouse Shipment Line" = r,
                              tabledata "Whse. Item Tracking Line" = r;
    TableNo = "Warehouse Shipment Line";

    trigger OnRun()
    begin
        OnBeforeRun(Rec);
        BETFNOnBeforeRun(Rec); // done -> OnBeforeRun()

        WarehouseShipmentLineGlobal.Copy(Rec);

        Code();
        Rec := WarehouseShipmentLineGlobal;

        OnAfterRun(Rec);
    end;

    var
        Location: Record Location;
        TempPostWhsShipHeader_GTT: Record "Posted Whse. Shipment Header" temporary;
        PurchCrMemHeader: Record "Purch. Cr. Memo Hdr.";
        PurchHeader: Record "Purchase Header";
        ReturnShptHeader: Record "Return Shipment Header";
        SalesHeader: Record "Sales Header";
        TempSalesInvoicesToPost_GTT: Record "Sales Header" temporary;
        SalesInvHeader: Record "Sales Invoice Header";
        TempSalesInvoiceHeader_GTT: Record "Sales Invoice Header" temporary;
        ServiceHeader: Record "Service Header";
        ServiceInvHeader: Record "Service Invoice Header";
        ServiceShptHeader: Record "Service Shipment Header";
        TransHeader: Record "Transfer Header";
        TransShptHeader: Record "Transfer Shipment Header";
        WhseRqst: Record "Warehouse Request";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        WarehouseShipmentLineGlobal: Record "Warehouse Shipment Line";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        NoSeries: Codeunit "No. Series";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        WMSMgt: Codeunit "WMS Management";
        CreateInvoice_G: Boolean;
        Invoice: Boolean;
        InvoiceService: Boolean;
        PreviewMode: Boolean;
        Print: Boolean;
        SuppressCommit: Boolean;
        HideValidationDialog: Boolean;
        CounterSourceDocOK: Integer;
        CounterSourceDocTotal: Integer;
        FullATONotPostedErr: Label 'Warehouse shipment %1, Line No. %2 cannot be posted, because the full assemble-to-order quantity on the source document line must be shipped first.', Comment = '%1 %2';
        NoOfSourceDocsPostedMsg: Label 'Number of source documents posted: %1 out of a total of %2.', Comment = '%1 %2', MaxLength = 250;
        NothingToPostErr: Label 'There is nothing to post.';
        NotWithinRangeErr: Label 'is not within your range of allowed posting dates';
        ShipLinesPostedMsg: Label 'Ship lines have been posted.';
        ShipLinesRemainMsg: Label 'Some ship lines remain.';
        SourceDocNotReleasedErr: Label 'The source document %1 %2 is not released.', Comment = '%1 %2';
        YouCannotShipMoreThanPickedErr: Label '%1, %2 %3: you cannot ship more than have been picked for the item tracking lines.', Comment = '%1 %2 %3';

    local procedure "Code"()
    var
        GenJnlPostPreview: Codeunit "Gen. Jnl.-Post Preview";
    begin
        // Warehouse Journal Bin Posting
        BETFNClearWhseJnlBuffer(); // done -> OnBeforeRun()

        WarehouseShipmentLineGlobal.SetCurrentKey(WarehouseShipmentLineGlobal."No.");
        WarehouseShipmentLineGlobal.SetRange(WarehouseShipmentLineGlobal."No.", WarehouseShipmentLineGlobal."No.");
        OnBeforeCheckWhseShptLines(WarehouseShipmentLineGlobal, WarehouseShipmentHeader, Invoice, SuppressCommit);
        WarehouseShipmentLineGlobal.SetFilter(WarehouseShipmentLineGlobal."Qty. to Ship", '>0');
        if WarehouseShipmentLineGlobal.Find('-') then
            repeat
                WarehouseShipmentLineGlobal.TestField(WarehouseShipmentLineGlobal."Unit of Measure Code");
                CheckShippingAdviceComplete();
                WhseRqst.Get(
                  WhseRqst.Type::Outbound, WarehouseShipmentLineGlobal."Location Code", WarehouseShipmentLineGlobal."Source Type", WarehouseShipmentLineGlobal."Source Subtype", WarehouseShipmentLineGlobal."Source No.");
                CheckDocumentStatus();
                GetLocation(WarehouseShipmentLineGlobal."Location Code");
                if Location."Require Pick" and (WarehouseShipmentLineGlobal."Shipping Advice" = WarehouseShipmentLineGlobal."Shipping Advice"::Complete) then
                    CheckItemTrkgPicked(WarehouseShipmentLineGlobal);
                if Location."Bin Mandatory" then
                    WarehouseShipmentLineGlobal.TestField(WarehouseShipmentLineGlobal."Bin Code");
                if not WarehouseShipmentLineGlobal."Assemble to Order" then
                    if not WarehouseShipmentLineGlobal.FullATOPosted() then
                        Error(FullATONotPostedErr, WarehouseShipmentLineGlobal."No.", WarehouseShipmentLineGlobal."Line No.");

                OnAfterCheckWhseShptLine(WarehouseShipmentLineGlobal);
            until WarehouseShipmentLineGlobal.Next() = 0
        else
            Error(NothingToPostErr);

        CounterSourceDocOK := 0;
        CounterSourceDocTotal := 0;

        GetLocation(WarehouseShipmentLineGlobal."Location Code");
        WarehouseShipmentHeader.Get(WarehouseShipmentLineGlobal."No.");
        OnCodeOnAfterGetWhseShptHeader(WarehouseShipmentHeader);
        WarehouseShipmentHeader.TestField("Posting Date");
        OnAfterCheckWhseShptLines(WarehouseShipmentHeader, WarehouseShipmentLineGlobal, Invoice, SuppressCommit);
        if WarehouseShipmentHeader."Shipping No." = '' then begin
            WarehouseShipmentHeader.TestField("Shipping No. Series");
            WarehouseShipmentHeader."Shipping No." :=
              NoSeries.GetNextNo(
                WarehouseShipmentHeader."Shipping No. Series", WarehouseShipmentHeader."Posting Date", true);
        end;
        // commented out:
        // if not SuppressCommit then
        //     Commit();

        WarehouseShipmentHeader."Create Posted Header" := true;
        WarehouseShipmentHeader.Modify();
        OnCodeOnAfterWhseShptHeaderModify(WarehouseShipmentHeader, Print);
        // commented out:
        // ClearRecordsToPrint(); not needed, we use our own logic for printing

        WarehouseShipmentLineGlobal.SetCurrentKey(WarehouseShipmentLineGlobal."No.", WarehouseShipmentLineGlobal."Source Type", WarehouseShipmentLineGlobal."Source Subtype", WarehouseShipmentLineGlobal."Source No.", WarehouseShipmentLineGlobal."Source Line No.");
        OnAfterSetCurrentKeyForWhseShptLine(WarehouseShipmentLineGlobal);
        WarehouseShipmentLineGlobal.FindSet(true);
        // Collect Headers to print
        BETFNDeleteGlobalBuffers(); // done

        repeat
            WarehouseShipmentLineGlobal.SetSourceFilter(WarehouseShipmentLineGlobal."Source Type", WarehouseShipmentLineGlobal."Source Subtype", WarehouseShipmentLineGlobal."Source No.", -1, false);
            OnAfterSetSourceFilterForWhseShptLine(WarehouseShipmentLineGlobal);
            GetSourceDocument();
            MakePreliminaryChecks();
            // instead of (Change of locking order):
            // InitSourceDocumentLines(WhseShptLine); // done (change of order not neccessary anymore)
            // InitSourceDocumentHeader;
            // if not SuppressCommit then // done
            //     Commit();
            InitSourceDocumentHeader();
            InitSourceDocumentLines(WarehouseShipmentLineGlobal);

            CounterSourceDocTotal := CounterSourceDocTotal + 1;

            OnBeforePostSourceDocument(WarehouseShipmentLineGlobal, PurchHeader, SalesHeader, TransHeader, ServiceHeader);
            PostSourceDocument(WarehouseShipmentLineGlobal);

            WarehouseShipmentLineGlobal.ReadIsolation := WarehouseShipmentLineGlobal.ReadIsolation::UpdLock;

            if WarehouseShipmentLineGlobal.FindLast() then; // TODO - refactor // WTF
            WarehouseShipmentLineGlobal.SetRange("Source Type");
            WarehouseShipmentLineGlobal.SetRange("Source Subtype");
            WarehouseShipmentLineGlobal.SetRange("Source No.");
            OnAfterReleaseSourceForFilterWhseShptLine(WarehouseShipmentLineGlobal);
        until WarehouseShipmentLineGlobal.Next() = 0;

        if PreviewMode then
            GenJnlPostPreview.ThrowError();
        BETFNCreatePostedWhseAdditionalCosts(WarehouseShipmentHeader); // done -> OnAfterPostWhseShipment
        BETFNCreateAndPostSalesInvoice(WarehouseShipmentHeader."Shipping No."); // done -> OnAfterPostWhseShipment

        OnAfterPostWhseShipment(WarehouseShipmentHeader);
        // commented out:
        // Commit();
        // PrintDocuments(); // done -> IsHandled
        BETFNOnAfterPostWhseShipment(WarehouseShipmentHeader); // done -> OnAfterPostWhseShipment
        // Warehouse Journal Bin Posting
        BETFNRegisterWhseJnlLines(); // done -> OnAfterPostWhseShipment
        // Print Posted Warehouse Shipment
        BETFNPrintDocuments(WarehouseShipmentHeader."Shipping No."); // done -> OnAfterPostWhseShipment()
        // Post Sales Invoice
        BETFNPostSalesInvoice(TempSalesInvoicesToPost_GTT); // done -> OnAfterPostWhseShipment()

        Clear(WMSMgt);
        Clear(WhseJnlRegisterLine);

        WarehouseShipmentLineGlobal.Reset();
    end;

    local procedure CheckDocumentStatus()
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckDocumentStatus(WarehouseShipmentLineGlobal, IsHandled);
        if IsHandled then
            exit;

        if WhseRqst."Document Status" <> WhseRqst."Document Status"::Released then
            Error(SourceDocNotReleasedErr, WarehouseShipmentLineGlobal."Source Document", WarehouseShipmentLineGlobal."Source No.");
    end;

    local procedure GetSourceDocument()
    var
        SourceHeader: Variant;
    begin
        case WarehouseShipmentLineGlobal."Source Type" of
            Database::"Sales Line":
                begin
                    SalesHeader.ReadIsolation := SalesHeader.ReadIsolation::UpdLock;
                    SalesHeader.Get(WarehouseShipmentLineGlobal."Source Subtype", WarehouseShipmentLineGlobal."Source No.");
                    SourceHeader := SalesHeader;
                end;
            Database::"Purchase Line":
                begin
                    // Return Order
                    PurchHeader.ReadIsolation := PurchHeader.ReadIsolation::UpdLock;
                    PurchHeader.Get(WarehouseShipmentLineGlobal."Source Subtype", WarehouseShipmentLineGlobal."Source No.");
                    SourceHeader := PurchHeader;
                end;
            Database::"Transfer Line":
                begin
                    TransHeader.ReadIsolation := TransHeader.ReadIsolation::UpdLock;
                    TransHeader.Get(WarehouseShipmentLineGlobal."Source No.");
                    SourceHeader := TransHeader;
                end;
            Database::"Service Line":
                begin
                    ServiceHeader.ReadIsolation := ServiceHeader.ReadIsolation();
                    ServiceHeader.Get(WarehouseShipmentLineGlobal."Source Subtype", WarehouseShipmentLineGlobal."Source No.");
                    SourceHeader := ServiceHeader;
                end;
            else
                OnGetSourceDocumentOnElseCase(SourceHeader);
        end;
        OnAfterGetSourceDocument(SourceHeader);
    end;

    local procedure MakePreliminaryChecks()
    var
        GenJnlCheckLine: Codeunit "Gen. Jnl.-Check Line";
    begin
        if GenJnlCheckLine.DateNotAllowed(WarehouseShipmentHeader."Posting Date") then
            WarehouseShipmentHeader.FieldError(WarehouseShipmentHeader."Posting Date", NotWithinRangeErr);
    end;

    local procedure InitSourceDocumentHeader()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchRelease: Codeunit "Release Purchase Document";
        SalesRelease: Codeunit "Release Sales Document";
        ReleaseServiceDocument: Codeunit "Release Service Document";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
        ModifyHeader: Boolean;
        ReRelease_L: Boolean;
        ValidatePostingDate: Boolean;
    begin
        OnBeforeInitSourceDocumentHeader(WarehouseShipmentLineGlobal);

        // with WhseShptLine do
        case WarehouseShipmentLineGlobal."Source Type" of
            Database::"Sales Line":
                begin
                    IsHandled := false;
                    OnInitSourceDocumentHeaderOnBeforeValidatePostingDate(SalesHeader, WarehouseShipmentLineGlobal, ValidatePostingDate, IsHandled, ModifyHeader);
                    if not IsHandled then
                        if (SalesHeader."Posting Date" = 0D) or
                        (SalesHeader."Posting Date" <> WarehouseShipmentHeader."Posting Date") or ValidatePostingDate
                        then begin
                            OnInitSourceDocumentHeaderOnBeforeReopenSalesHeader(SalesHeader, Invoice);
                            SalesRelease.SetSkipWhseRequestOperations(true);
                            SalesRelease.Reopen(SalesHeader);
                            SalesRelease.SetSkipCheckReleaseRestrictions();
                            SalesHeader.SetHideValidationDialog(true);
                            SalesHeader.SetCalledFromWhseDoc(true);
                            SalesHeader.Validate("Posting Date", WarehouseShipmentHeader."Posting Date");
                            OnInitSourceDocumentHeaderOnBeforeReleaseSalesHeader(SalesHeader, WarehouseShipmentHeader, WarehouseShipmentLineGlobal);
                            // instead of: 
                            // SalesRelease.Run(SalesHeader);
                            ReRelease_L := true;
                            ModifyHeader := true;
                        end;
                    // commented out: not needed anymore
                    // if (WhseShptHeader."Shipment Date" <> 0D) and
                    //    (WhseShptHeader."Shipment Date" <> SalesHeader."Shipment Date")
                    // then begin
                    //     SalesHeader."Shipment Date" := WhseShptHeader."Shipment Date";
                    //     ModifyHeader := true;
                    // end;
                    BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                    if BETFNFashionSetup."Overwrite ExtDocNo on SlsHdr" then
                        if (WarehouseShipmentHeader."External Document No." <> '') and
                            (WarehouseShipmentHeader."External Document No." <> SalesHeader."External Document No.")
                        then begin
                            SalesHeader."External Document No." := WarehouseShipmentHeader."External Document No.";
                            ModifyHeader := true;
                        end;
                    if (WarehouseShipmentHeader."Shipping Agent Code" <> '') and
                        (WarehouseShipmentHeader."Shipping Agent Code" <> SalesHeader."Shipping Agent Code")
                    then begin
                        SalesHeader."Shipping Agent Code" := WarehouseShipmentHeader."Shipping Agent Code";
                        SalesHeader."Shipping Agent Service Code" := WarehouseShipmentHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipping Agent Service Code" <> '') and
                        (WarehouseShipmentHeader."Shipping Agent Service Code" <>
                        SalesHeader."Shipping Agent Service Code")
                    then begin
                        SalesHeader."Shipping Agent Service Code" :=
                            WarehouseShipmentHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipment Method Code" <> '') and
                        (WarehouseShipmentHeader."Shipment Method Code" <> SalesHeader."Shipment Method Code")
                    then begin
                        SalesHeader."Shipment Method Code" := WarehouseShipmentHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforeSalesHeaderModify(SalesHeader, WarehouseShipmentHeader, ModifyHeader, Invoice, WarehouseShipmentLineGlobal);
                    if ModifyHeader then begin
                        SalesHeader.Modify();
                        if ReRelease_L then
                            SalesRelease.Run(SalesHeader);
                    end;
                end;
            Database::"Purchase Line": // Return Order
                begin
                    IsHandled := false;
                    OnInitSourceDocumentHeaderOnBeforePurchaseHeaderUpdatePostingDate(PurchHeader, WarehouseShipmentHeader, WarehouseShipmentLineGlobal, ValidatePostingDate, ModifyHeader, IsHandled);
                    if not IsHandled then
                        if (PurchHeader."Posting Date" = 0D) or
                            (PurchHeader."Posting Date" <> WarehouseShipmentHeader."Posting Date")
                        then begin
                            OnInitSourceDocumentHeaderOnBeforeReopenPurchHeader(WarehouseShipmentLineGlobal, PurchHeader);
                            PurchRelease.Reopen(PurchHeader);
                            PurchRelease.SetSkipCheckReleaseRestrictions();
                            PurchHeader.SetHideValidationDialog(true);
                            PurchHeader.SetCalledFromWhseDoc(true);
                            PurchHeader.Validate("Posting Date", WarehouseShipmentHeader."Posting Date");
                            PurchRelease.Run(PurchHeader);
                            ModifyHeader := true;
                        end;
                    if (WarehouseShipmentHeader."Shipment Date" <> 0D) and
                        (WarehouseShipmentHeader."Shipment Date" <> PurchHeader."Expected Receipt Date")
                    then begin
                        PurchHeader."Expected Receipt Date" := WarehouseShipmentHeader."Shipment Date";
                        ModifyHeader := true;
                    end;
                    if WarehouseShipmentHeader."External Document No." <> '' then begin
                        PurchHeader."Vendor Authorization No." := WarehouseShipmentHeader."External Document No.";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipment Method Code" <> '') and
                        (WarehouseShipmentHeader."Shipment Method Code" <> PurchHeader."Shipment Method Code")
                    then begin
                        PurchHeader."Shipment Method Code" := WarehouseShipmentHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforePurchHeaderModify(PurchHeader, WarehouseShipmentHeader, ModifyHeader);
                    if ModifyHeader then
                        PurchHeader.Modify();
                end;
            Database::"Transfer Line":
                begin
                    IsHandled := false;
                    OnInitSourceDocumentHeaderOnBeforeTransferHeaderUpdatePostingDate(TransHeader, WarehouseShipmentHeader, WarehouseShipmentLineGlobal, ValidatePostingDate, ModifyHeader, IsHandled);
                    if not IsHandled then
                        if (TransHeader."Posting Date" = 0D) or
                            (TransHeader."Posting Date" <> WarehouseShipmentHeader."Posting Date")
                        then begin
                            TransHeader.CalledFromWarehouse(true);
                            TransHeader.Validate("Posting Date", WarehouseShipmentHeader."Posting Date");
                            ModifyHeader := true;
                        end;
                    if (WarehouseShipmentHeader."Shipment Date" <> 0D) and
                        (TransHeader."Shipment Date" <> WarehouseShipmentHeader."Shipment Date")
                    then begin
                        TransHeader."Shipment Date" := WarehouseShipmentHeader."Shipment Date";
                        ModifyHeader := true;
                    end;
                    if WarehouseShipmentHeader."External Document No." <> '' then begin
                        TransHeader."External Document No." := WarehouseShipmentHeader."External Document No.";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipping Agent Code" <> '') and
                        (WarehouseShipmentHeader."Shipping Agent Code" <> TransHeader."Shipping Agent Code")
                    then begin
                        TransHeader."Shipping Agent Code" := WarehouseShipmentHeader."Shipping Agent Code";
                        TransHeader."Shipping Agent Service Code" := WarehouseShipmentHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipping Agent Service Code" <> '') and
                        (WarehouseShipmentHeader."Shipping Agent Service Code" <>
                        TransHeader."Shipping Agent Service Code")
                    then begin
                        TransHeader."Shipping Agent Service Code" :=
                            WarehouseShipmentHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipment Method Code" <> '') and
                        (WarehouseShipmentHeader."Shipment Method Code" <> TransHeader."Shipment Method Code")
                    then begin
                        TransHeader."Shipment Method Code" := WarehouseShipmentHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforeTransHeaderModify(TransHeader, WarehouseShipmentHeader, ModifyHeader);
                    if ModifyHeader then
                        TransHeader.Modify();
                end;
            Database::"Service Line":
                begin
                    IsHandled := false;
                    OnInitSourceDocumentHeaderOnBeforeServiceHeaderUpdatePostingDate(ServiceHeader, WarehouseShipmentHeader, WarehouseShipmentLineGlobal, ValidatePostingDate, ModifyHeader, IsHandled);
                    if not IsHandled then
                        if (ServiceHeader."Posting Date" = 0D) or (ServiceHeader."Posting Date" <> WarehouseShipmentHeader."Posting Date") then begin
                            ReleaseServiceDocument.Reopen(ServiceHeader);
                            ServiceHeader.SetHideValidationDialog(true);
                            ServiceHeader.Validate("Posting Date", WarehouseShipmentHeader."Posting Date");
                            ReleaseServiceDocument.Run(ServiceHeader);
                            ServiceHeader.Modify();
                        end;
                    if (WarehouseShipmentHeader."Shipping Agent Code" <> '') and
                        (WarehouseShipmentHeader."Shipping Agent Code" <> ServiceHeader."Shipping Agent Code")
                    then begin
                        ServiceHeader."Shipping Agent Code" := WarehouseShipmentHeader."Shipping Agent Code";
                        ServiceHeader."Shipping Agent Service Code" := WarehouseShipmentHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipping Agent Service Code" <> '') and
                        (WarehouseShipmentHeader."Shipping Agent Service Code" <> ServiceHeader."Shipping Agent Service Code")
                    then begin
                        ServiceHeader."Shipping Agent Service Code" := WarehouseShipmentHeader."Shipping Agent Service Code";
                        ModifyHeader := true;
                    end;
                    if (WarehouseShipmentHeader."Shipment Method Code" <> '') and
                        (WarehouseShipmentHeader."Shipment Method Code" <> ServiceHeader."Shipment Method Code")
                    then begin
                        ServiceHeader."Shipment Method Code" := WarehouseShipmentHeader."Shipment Method Code";
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforeServiceHeaderModify(ServiceHeader, WarehouseShipmentHeader, ModifyHeader);
                    if ModifyHeader then
                        ServiceHeader.Modify();
                end;
            else
                OnInitSourceDocumentHeader(WarehouseShipmentHeader, WarehouseShipmentLineGlobal);
        end;

        OnAfterInitSourceDocumentHeader(WarehouseShipmentLineGlobal);
    end;

    local procedure InitSourceDocumentLines(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WarehouseShipmentLine2: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine2.Copy(WarehouseShipmentLine);
        case WarehouseShipmentLine2."Source Type" of
            Database::"Sales Line":
                HandleSalesLine(WarehouseShipmentLine2);
            Database::"Purchase Line": // Return Order
                HandlePurchaseLine(WarehouseShipmentLine2);
            Database::"Transfer Line":
                HandleTransferLine(WarehouseShipmentLine2);
            Database::"Service Line":
                HandleServiceLine(WarehouseShipmentLine2);
            else
                OnAfterInitSourceDocumentLines(WarehouseShipmentLine2);
        end;
        WarehouseShipmentLine2.SetRange("Source Line No.");
    end;

    local procedure PostSourceDocument(WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhseSetup: Record "Warehouse Setup";
        WhseShptHeader: Record "Warehouse Shipment Header";
        BETFNTransfOrdWithoutTrans: Codeunit "BET FN TransfOrd Without Trans";
        PurchPost: Codeunit "Purch.-Post";
        SalesPost: Codeunit "Sales-Post";
        ServicePost: Codeunit "Service-Post";
        TransferPostShipment: Codeunit "TransferOrder-Post Shipment";
        IsHandled: Boolean;
    begin
        WhseSetup.Get();
        WhseShptHeader.Get(WarehouseShipmentLine."No.");
        OnPostSourceDocumentAfterGetWhseShptHeader(WarehouseShipmentLine, WhseShptHeader);
        case WarehouseShipmentLine."Source Type" of
            Database::"Sales Line":
                begin
                    if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Sales Order" then
                        SalesHeader.Ship := true
                    else
                        SalesHeader.Receive := true;
                    SalesHeader.Invoice := Invoice;

                    SalesPost.SetWhseShptHeader(WhseShptHeader);
                    SalesPost.SetPreviewMode(PreviewMode);
                    SalesPost.SetSuppressCommit(SuppressCommit);
                    SalesPost.SetCalledBy(Codeunit::"BET FN Warehouse Post Shpt");
                    IsHandled := false;
                    OnPostSourceDocumentOnBeforePostSalesHeader(SalesPost, SalesHeader, WhseShptHeader);
                    if not IsHandled then
                        if PreviewMode then
                            PostSourceSalesDocument(SalesPost)
                        else
                            case WhseSetup."Shipment Posting Policy" of
                                WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                                    TryPostSourceSalesDocument(SalesPost);
                                WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                                    PostSourceSalesDocument(SalesPost);
                            end;

                    OnPostSourceDocumentOnBeforePrintSalesDocuments(SalesHeader."Last Shipping No.");

                    if Print then
                        if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Sales Order" then begin
                            // instead of: --> can be replaced by OnPostSourceDocumentOnBeforePrintSalesShipment, OnPostSourceDocumentOnBeforePrintSalesInvoice and single instance codeunit
                            // if "Source Document" = "Source Document"::"Sales Order" then begin
                            //     IsHandled := false;
                            //     OnPostSourceDocumentOnBeforePrintSalesShipment(SalesHeader, IsHandled, SalesShptHeader, WhseShptHeader);
                            //     if not IsHandled then begin
                            //         SalesShptHeader.Get(SalesHeader."Last Shipping No.");
                            //         SalesShptHeader.Mark(true);
                            //     end;
                            //     if Invoice then begin
                            //         IsHandled := false;
                            //         OnPostSourceDocumentOnBeforePrintSalesInvoice(SalesHeader, IsHandled);
                            //         if not IsHandled then begin
                            //             SalesInvHeader.Get(SalesHeader."Last Posting No.");
                            //             SalesInvHeader.Mark(true);
                            //         end;
                            //     end;
                            // end;                            
                            if not TempPostWhsShipHeader_GTT.Get(WhseShptHeader."Shipping No.") then begin
                                TempPostWhsShipHeader_GTT."No." := WhseShptHeader."Shipping No.";
                                TempPostWhsShipHeader_GTT.Insert();
                            end;
                            if Invoice then
                                if not TempSalesInvoiceHeader_GTT.Get(SalesHeader."Last Posting No.") then begin
                                    TempSalesInvoiceHeader_GTT."No." := SalesHeader."Last Posting No.";
                                    TempSalesInvoiceHeader_GTT.Insert();
                                end;
                        end;

                    OnAfterSalesPost(WarehouseShipmentLine, SalesHeader, Invoice);
                    Clear(SalesPost);
                end;
            Database::"Purchase Line": // Return Order
                begin
                    if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Purchase Order" then
                        PurchHeader.Receive := true
                    else
                        PurchHeader.Ship := true;
                    PurchHeader.Invoice := Invoice;

                    PurchPost.SetWhseShptHeader(WhseShptHeader);
                    PurchPost.SetPreviewMode(PreviewMode);
                    PurchPost.SetSuppressCommit(SuppressCommit);

                    IsHandled := false;
                    OnPostSourceDocumentOnBeforePostPurchHeader(PurchPost, PurchHeader, WhseShptHeader, CounterSourceDocOK, IsHandled, SuppressCommit);
                    if not IsHandled then
                        if PreviewMode then
                            PostSourcePurchDocument(PurchPost)
                        else
                            case WhseSetup."Shipment Posting Policy" of
                                WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                                    TryPostSourcePurchDocument(PurchPost);
                                WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                                    PostSourcePurchDocument(PurchPost);
                            end;

                    if Print then
                        if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Purchase Return Order" then begin
                            IsHandled := false;
                            OnPostSourceDocumentOnBeforePrintPurchReturnShipment(PurchHeader, IsHandled);
                            if not IsHandled then begin
                                ReturnShptHeader.Get(PurchHeader."Last Return Shipment No.");
                                ReturnShptHeader.Mark(true);
                            end;
                            if Invoice then begin
                                IsHandled := false;
                                OnPostSourceDocumentOnBeforePrintPurchCreditMemo(PurchHeader, IsHandled);
                                if not IsHandled then begin
                                    PurchCrMemHeader.Get(PurchHeader."Last Posting No.");
                                    PurchCrMemHeader.Mark(true);
                                end;
                            end;
                        end;

                    OnAfterPurchPost(WarehouseShipmentLine, PurchHeader, Invoice, WhseShptHeader);
                    Clear(PurchPost);
                end;
            Database::"Transfer Line":
                begin
                    // Transfer order without transfer location (direct transfer)
                    // OnPostSourceDocumentOnBeforeCaseTransferLine () -> save WhseShptHeader in single instance
                    // PostSourceTransferDocument use ishandled to set whse ship header and call fn posting codeunit
                    TransferPostShipment.SetSuppressCommit(SuppressCommit);

                    if TransHeader."In-Transit Code" = '' then begin
                        BETFNTransfOrdWithoutTrans.SetWhseShptHeader(WhseShptHeader);
                        BETFNTransfOrdWithoutTrans.SetHideValidationDialog(HideValidationDialog);

                        case WhseSetup."Shipment Posting Policy" of
                            WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                                begin
                                    BETFNTransfOrdWithoutTrans.Run(TransHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                            WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                                begin
                                    BETFNTransfOrdWithoutTrans.Run(TransHeader);
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                                end;
                        end;

                    end else begin
                        OnPostSourceDocumentOnBeforeCaseTransferLine(TransHeader, WarehouseShipmentLine);
                        TransferPostShipment.SetWhseShptHeader(WhseShptHeader);
                        case WhseSetup."Shipment Posting Policy" of
                            WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                                TryPostSourceTransferDocument(TransferPostShipment);

                            WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                                PostSourceTransferDocument(TransferPostShipment);
                        end;

                    end;
                    if Print then begin
                        IsHandled := false;
                        OnPostSourceDocumentOnBeforePrintTransferShipment(TransShptHeader, IsHandled, TransHeader);
                        if not IsHandled then begin
                            TransShptHeader.Get(TransHeader."Last Shipment No.");
                            TransShptHeader.Mark(true);
                        end;
                    end;

                    OnAfterTransferPostShipment(WarehouseShipmentLine, TransHeader);
                    Clear(TransferPostShipment);
                    Clear(BETFNTransfOrdWithoutTrans); // move to single instance, if really neccessary (probably not since not global). use var to pass codeunit and clear
                end;
            Database::"Service Line":
                begin
                    ServicePost.SetPostingOptions(true, false, InvoiceService);
                    ServicePost.SetSuppressCommit(SuppressCommit);
                    case WhseSetup."Shipment Posting Policy" of
                        WhseSetup."Shipment Posting Policy"::"Posting errors are not processed":
                            begin
                                BETFNShowErrorForWhseSetup(); // remove, dont think it's neccessary anymore
                                if ServicePost.Run(ServiceHeader) then
                                    CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                        WhseSetup."Shipment Posting Policy"::"Stop and show the first posting error":
                            begin
                                ServicePost.Run(ServiceHeader);
                                CounterSourceDocOK := CounterSourceDocOK + 1;
                            end;
                    end;
                    if Print then
                        if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Service Order" then begin
                            IsHandled := false;
                            OnPostSourceDocumentOnBeforePrintServiceShipment(ServiceHeader, IsHandled);
                            if not IsHandled then begin
                                ServiceShptHeader.Get(ServiceHeader."Last Shipping No.");
                                ServiceShptHeader.Mark(true);
                            end;
                            if Invoice then begin
                                IsHandled := false;
                                OnPostSourceDocumentOnBeforePrintServiceInvoice(ServiceHeader, IsHandled);
                                if not IsHandled then begin
                                    ServiceInvHeader.Get(ServiceHeader."Last Posting No.");
                                    ServiceInvHeader.Mark(true);
                                end;
                            end;
                        end;
                    OnAfterServicePost(WarehouseShipmentLine, ServiceHeader, Invoice);
                    Clear(ServicePost);
                end;
            else
                OnPostSourceDocument(WhseShptHeader, WarehouseShipmentLine, CounterSourceDocOK);
        end;
        OnAfterPostSourceDocument(WarehouseShipmentLine, Print);
    end;

    local procedure TryPostSourceSalesDocument(var SalesPost: Codeunit "Sales-Post")
    var
        IsHandled: Boolean;
        Result: Boolean;
    begin
        IsHandled := false;
        OnPostSourceDocumentOnBeforeSalesPost(CounterSourceDocOK, SalesPost, SalesHeader, IsHandled);
        if IsHandled then
            exit;
        BETFNShowErrorForWhseSetup();

        if SalesPost.Run(SalesHeader) then begin
            CounterSourceDocOK := CounterSourceDocOK + 1;
            Result := true;
        end;
        OnPostSourceDocumentOnAfterSalesPost(CounterSourceDocOK, SalesPost, SalesHeader, Result);
    end;

    local procedure PostSourceSalesDocument(var SalesPost: Codeunit "Sales-Post")
    begin
        OnBeforePostSourceSalesDocument(SalesPost);

        SalesPost.Run(SalesHeader);
        CounterSourceDocOK := CounterSourceDocOK + 1;

        OnAfterPostSourceSalesDocument(CounterSourceDocOK, SalesPost, SalesHeader);
    end;

    local procedure TryPostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post")
    var
        Result: Boolean;
    begin
        OnBeforeTryPostSourcePurchDocument(PurchPost, PurchHeader);
        BETFNShowErrorForWhseSetup();

        if PurchPost.Run(PurchHeader) then begin
            CounterSourceDocOK := CounterSourceDocOK + 1;
            Result := true;
        end;

        OnAfterTryPostSourcePurchDocument(CounterSourceDocOK, PurchPost, PurchHeader, Result);
    end;

    local procedure PostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post")
    begin
        OnBeforePostSourcePurchDocument(PurchPost, PurchHeader);

        PurchPost.Run(PurchHeader);
        CounterSourceDocOK := CounterSourceDocOK + 1;

        OnAfterPostSourcePurchDocument(CounterSourceDocOK, PurchPost, PurchHeader);
    end;

    local procedure TryPostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment")
    var
        Result: Boolean;
    begin
        OnBeforeTryPostSourceTransferDocument(TransferPostShipment, TransHeader);

        TransferPostShipment.SetHideValidationDialog(HideValidationDialog);
        if TransferPostShipment.Run(TransHeader) then begin
            CounterSourceDocOK := CounterSourceDocOK + 1;
            Result := true;
        end;

        OnAfterTryPostSourceTransferDocument(CounterSourceDocOK, TransferPostShipment, TransHeader, Result);
    end;

    local procedure PostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment")
    begin
        OnBeforePostSourceTransferDocument(TransferPostShipment, TransHeader);

        TransferPostShipment.SetHideValidationDialog(HideValidationDialog);
        TransferPostShipment.Run(TransHeader);
        CounterSourceDocOK := CounterSourceDocOK + 1;

        OnAfterPostSourceTransferDocument(CounterSourceDocOK, TransferPostShipment, TransHeader);
    end;

    /// <summary>
    /// SetPrint.
    /// </summary>
    /// <param name="Print2">Boolean.</param>
    procedure SetPrint(Print2: Boolean)
    begin
        Print := Print2;

        OnAfterSetPrint(Print);
    end;

    internal procedure SetPreviewMode(NewPreviewMode: Boolean)
    begin
        PreviewMode := NewPreviewMode;
    end;

    /// <summary>
    /// GetResultMessage.
    /// </summary>
    procedure GetResultMessage()
    var
        IsHandled: Boolean;
        MessageText: Text[250];
    begin
        MessageText := NoOfSourceDocsPostedMsg;
        if CounterSourceDocOK > 0 then
            MessageText := CopyStr(MessageText + '\\' + ShipLinesPostedMsg, 1, MaxStrLen(MessageText));
        if CounterSourceDocOK < CounterSourceDocTotal then
            MessageText := CopyStr(MessageText + '\\' + ShipLinesRemainMsg, 1, MaxStrLen(MessageText));
        IsHandled := false;
        OnGetResultMessageOnBeforeShowMessage(CounterSourceDocOK, CounterSourceDocTotal, IsHandled);
        if not IsHandled then
            Message(MessageText, CounterSourceDocOK, CounterSourceDocTotal);
    end;

    /// <summary>
    /// SetPostingSettings.
    /// </summary>
    /// <param name="PostInvoice">Boolean.</param>
    procedure SetPostingSettings(PostInvoice: Boolean)
    begin
        Invoice := PostInvoice;
        InvoiceService := PostInvoice;
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' then
            Location.Init()
        else
            if LocationCode <> Location.Code then
                Location.Get(LocationCode);
    end;

    local procedure CheckItemTrkgPicked(WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        ReservationEntry: Record "Reservation Entry";
        WhseItemTrkgLine: Record "Whse. Item Tracking Line";
        IsHandled: Boolean;
        QtyPickedBase: Decimal;
    begin
        if WarehouseShipmentLine."Assemble to Order" then
            exit;

        IsHandled := false;
        OnCheckItemTrkgPickedOnBeforeGetWhseItemTrkgSetup(WarehouseShipmentLine, IsHandled);
        if IsHandled then
            exit;

        if not ItemTrackingMgt.GetWhseItemTrkgSetup(WarehouseShipmentLine."Item No.") then
            exit;

        ReservationEntry.SetSourceFilter(
          WarehouseShipmentLine."Source Type", WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No.", WarehouseShipmentLine."Source Line No.", true);
        if ReservationEntry.Find('-') then
            repeat
                if ReservationEntry.TrackingExists() then begin
                    QtyPickedBase := 0;
                    WhseItemTrkgLine.SetCurrentKey("Serial No.", "Lot No.");
                    WhseItemTrkgLine.SetTrackingFilterFromReservEntry(ReservationEntry);
                    WhseItemTrkgLine.SetSourceFilter(Database::"Warehouse Shipment Line", -1, WarehouseShipmentLine."No.", WarehouseShipmentLine."Line No.", false);
                    if WhseItemTrkgLine.Find('-') then
                        repeat
                            QtyPickedBase := QtyPickedBase + WhseItemTrkgLine."Qty. Registered (Base)";
                        until WhseItemTrkgLine.Next() = 0;
                    if QtyPickedBase < Abs(ReservationEntry."Qty. to Handle (Base)") then
                        Error(YouCannotShipMoreThanPickedErr,
                          WarehouseShipmentLine."No.", WarehouseShipmentLine.FieldCaption("Line No."), WarehouseShipmentLine."Line No.");
                end;
            until ReservationEntry.Next() = 0;
    end;

    local procedure CheckShippingAdviceComplete()
    var
        IsHandled: Boolean;
    begin
        // shipping advice check is performed when posting a source document
        IsHandled := false;
        OnBeforeCheckShippingAdviceComplete(WarehouseShipmentLineGlobal, IsHandled);
        if IsHandled then
            exit;
    end;

    local procedure HandleSalesLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        ATOLink: Record "Assemble-to-Order Link";
        AsmHeader: Record "Assembly Header";
        SalesLine: Record "Sales Line";
        ATOWhseShptLine: Record "Warehouse Shipment Line";
        NonATOWhseShptLine: Record "Warehouse Shipment Line";
        ATOLineFound: Boolean;
        IsHandled: Boolean;
        ModifyLine: Boolean;
        NonATOLineFound: Boolean;
        ShouldModifyShipmentDate: Boolean;
        SumOfQtyToShip: Decimal;
        SumOfQtyToShipBase: Decimal;
        MoreThanOneXForOneYFoundErr: Label 'More than one %1 for one %2 found.', Comment = '%1 %2';
    begin
        // replace whole function by using OnBeforeHandleSalesLine
        IsHandled := false;
        OnBeforeHandleSalesLine(WarehouseShipmentLine, SalesLine, SalesHeader, WarehouseShipmentHeader, ModifyLine, IsHandled);
        if IsHandled then
            exit;

        // with WhseShptLine do begin
        SalesLine.SetRange("Document Type", WarehouseShipmentLine."Source Subtype");
        SalesLine.SetRange("Document No.", WarehouseShipmentLine."Source No.");
        OnHandleSalesLineOnBeforeSalesLineFind(SalesLine);

        if SalesLine.FindSet(true) then
            repeat
                WarehouseShipmentLine.SetRange("Source Line No.", SalesLine."Line No.");
                if WarehouseShipmentLine.FindFirst() and (WarehouseShipmentLine.Next() = 1) then
                    Error(MoreThanOneXForOneYFoundErr, WarehouseShipmentLine.TableCaption(), SalesLine.TableCaption());

                if WarehouseShipmentLine.Find('-') then begin
                    OnAfterFindWhseShptLineForSalesLine(WarehouseShipmentLine, SalesLine);
                    if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Sales Order" then begin
                        SumOfQtyToShip := 0;
                        SumOfQtyToShipBase := 0;
                        WarehouseShipmentLine.GetATOAndNonATOLines(ATOWhseShptLine, NonATOWhseShptLine, ATOLineFound, NonATOLineFound);
                        if ATOLineFound then begin
                            SumOfQtyToShip += ATOWhseShptLine."Qty. to Ship";
                            SumOfQtyToShipBase += ATOWhseShptLine."Qty. to Ship (Base)";
                        end;
                        if NonATOLineFound then begin
                            SumOfQtyToShip += NonATOWhseShptLine."Qty. to Ship";
                            SumOfQtyToShipBase += NonATOWhseShptLine."Qty. to Ship (Base)";
                        end;

                        OnHandleSalesLineOnSourceDocumentSalesOrderOnBeforeModifyLine(SalesLine, WarehouseShipmentLine, Invoice);
                        // instead of: 
                        // ModifyLine := SalesLine."Qty. to Ship" <> SumOfQtyToShip; // no idea why?
                        ModifyLine := (SalesLine."Qty. to Ship" <> SumOfQtyToShip) or ModifyLine;
                        if ModifyLine then begin
                            UpdateSaleslineQtyToShip(SalesLine, WarehouseShipmentLine, ATOWhseShptLine, NonATOWhseShptLine, ATOLineFound, NonATOLineFound, SumOfQtyToShip, SumOfQtyToShipBase);
                            if ATOLineFound then
                                ATOLink.UpdateQtyToAsmFromWhseShptLine(ATOWhseShptLine);
                            if Invoice then
                                SalesLine.Validate(
                                    "Qty. to Invoice",
                                    SalesLine."Qty. to Ship" + SalesLine."Quantity Shipped" - SalesLine."Quantity Invoiced");
                        end;
                    end else begin
                        ModifyLine := SalesLine."Return Qty. to Receive" <> -WarehouseShipmentLine."Qty. to Ship";
                        if ModifyLine then begin
                            SalesLine.Validate("Return Qty. to Receive", -WarehouseShipmentLine."Qty. to Ship");
                            OnHandleSalesLineOnAfterValidateRetQtytoReceive(SalesLine, WarehouseShipmentLine);
                            if Invoice then
                                SalesLine.Validate(
                                    "Qty. to Invoice",
                                    -WarehouseShipmentLine."Qty. to Ship" + SalesLine."Return Qty. Received" - SalesLine."Quantity Invoiced");
                        end;
                    end;
                    ShouldModifyShipmentDate := (WarehouseShipmentHeader."Shipment Date" <> 0D) and (SalesLine."Shipment Date" <> WarehouseShipmentHeader."Shipment Date") and (WarehouseShipmentLine."Qty. to Ship" = WarehouseShipmentLine."Qty. Outstanding");
                    OnHandleSalesLineOnAfterCalcShouldModifyShipmentDate(WarehouseShipmentHeader, WarehouseShipmentLine, SalesLine, ShouldModifyShipmentDate);
                    if ShouldModifyShipmentDate then begin
                        SalesLine."Shipment Date" := WarehouseShipmentHeader."Shipment Date";
                        ModifyLine := true;
                        if ATOLineFound then
                            if AsmHeader.Get(ATOLink."Assembly Document Type", ATOLink."Assembly Document No.") then begin
                                AsmHeader."Due Date" := WarehouseShipmentHeader."Shipment Date";
                                AsmHeader.Modify(true);
                            end;
                    end;
                    if SalesLine."Bin Code" <> WarehouseShipmentLine."Bin Code" then begin
                        SalesLine."Bin Code" := WarehouseShipmentLine."Bin Code";
                        ModifyLine := true;
                        if ATOLineFound then
                            ATOLink.UpdateAsmBinCodeFromWhseShptLine(ATOWhseShptLine);
                    end;
                end else
                    if SalesLine.Type = SalesLine.Type::Item then begin
                        ModifyLine :=
                            ((SalesHeader."Shipping Advice" = SalesHeader."Shipping Advice"::Partial) or
                            (SalesLine.Type = SalesLine.Type::Item)) and
                            ((SalesLine."Qty. to Ship" <> 0) or
                            (SalesLine."Return Qty. to Receive" <> 0) or
                            (SalesLine."Qty. to Invoice" <> 0));
                        OnHandleSalesLineOnNonWhseLineOnAfterCalcModifyLine(SalesLine, ModifyLine, WarehouseShipmentLine);

                        if ModifyLine then begin
                            if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Sales Order" then
                                SalesLine.Validate("Qty. to Ship", 0)
                            else
                                SalesLine.Validate("Return Qty. to Receive", 0);
                            SalesLine.Validate("Qty. to Invoice", 0);
                        end;
                    end;
                OnBeforeSalesLineModify(SalesLine, WarehouseShipmentLine, ModifyLine, Invoice);
                if ModifyLine then
                    SalesLine.Modify();
                OnHandleSalesLineOnAfterSalesLineModify(SalesLine, ModifyLine);
            until SalesLine.Next() = 0;
        // end;

        OnAfterHandleSalesLine(WarehouseShipmentLine, SalesHeader, Invoice);
    end;

    local procedure UpdateSaleslineQtyToShip(var SalesLine: Record "Sales Line"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ATOWhseShptLine: Record "Warehouse Shipment Line"; var NonATOWhseShptLine: Record "Warehouse Shipment Line"; var ATOLineFound: Boolean; var NonATOLineFound: Boolean; SumOfQtyToShip: Decimal; SumOfQtyToShipBase: Decimal)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateSaleslineQtyToShip(SalesLine, WarehouseShipmentLine, ATOWhseShptLine, NonATOWhseShptLine, ATOLineFound, NonATOLineFound, SumOfQtyToShip, SumOfQtyToShipBase, IsHandled);
        if IsHandled then
            exit;

        SalesLine.Validate("Qty. to Ship", SumOfQtyToShip);
        SalesLine."Qty. to Ship (Base)" := SumOfQtyToShipBase;
    end;

    local procedure HandlePurchaseLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        PurchLine: Record "Purchase Line";
        IsHandled: Boolean;
        ModifyLine: Boolean;
    begin
        IsHandled := false;
        OnBeforeHandlePurchaseLine(WarehouseShipmentLine, PurchLine, WarehouseShipmentHeader, ModifyLine, IsHandled);
        if IsHandled then
            exit;

        PurchLine.SetRange("Document Type", WarehouseShipmentLine."Source Subtype");
        PurchLine.SetRange("Document No.", WarehouseShipmentLine."Source No.");

        if PurchLine.FindSet(true) then
            repeat
                WarehouseShipmentLine.SetRange(WarehouseShipmentLine."Source Line No.", PurchLine."Line No.");
                if WarehouseShipmentLine.Find('-') then begin
                    OnAfterFindWhseShptLineForPurchLine(WarehouseShipmentLine, PurchLine);
                    if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Purchase Order" then begin
                        ModifyLine := PurchLine."Qty. to Receive" <> -WarehouseShipmentLine."Qty. to Ship";
                        if ModifyLine then begin
                            PurchLine.Validate("Qty. to Receive", -WarehouseShipmentLine."Qty. to Ship");
                            OnHandlePurchaseLineOnAfterValidateQtytoReceive(PurchLine, WarehouseShipmentLine);
                            if Invoice then
                                PurchLine.Validate(
                                  "Qty. to Invoice",
                                  -WarehouseShipmentLine."Qty. to Ship" + PurchLine."Quantity Received" - PurchLine."Quantity Invoiced");
                        end;
                    end else begin
                        ModifyLine := PurchLine."Return Qty. to Ship" <> WarehouseShipmentLine."Qty. to Ship";
                        if ModifyLine then begin
                            PurchLine.Validate("Return Qty. to Ship", WarehouseShipmentLine."Qty. to Ship");
                            OnHandlePurchaseLineOnAfterValidateRetQtytoShip(PurchLine, WarehouseShipmentLine);
                            if Invoice then
                                PurchLine.Validate(
                                  "Qty. to Invoice",
                                  WarehouseShipmentLine."Qty. to Ship" + PurchLine."Return Qty. Shipped" - PurchLine."Quantity Invoiced");
                        end;
                    end;
                    if (WarehouseShipmentHeader."Shipment Date" <> 0D) and
                       (PurchLine."Expected Receipt Date" <> WarehouseShipmentHeader."Shipment Date") and
                       (WarehouseShipmentLine."Qty. to Ship" = WarehouseShipmentLine."Qty. Outstanding")
                    then begin
                        PurchLine."Expected Receipt Date" := WarehouseShipmentHeader."Shipment Date";
                        ModifyLine := true;
                    end;
                    if PurchLine."Bin Code" <> WarehouseShipmentLine."Bin Code" then begin
                        PurchLine."Bin Code" := WarehouseShipmentLine."Bin Code";
                        ModifyLine := true;
                    end;
                end else begin
                    ModifyLine :=
                      (PurchLine."Qty. to Receive" <> 0) or
                      (PurchLine."Return Qty. to Ship" <> 0) or
                      (PurchLine."Qty. to Invoice" <> 0);
                    OnHandlePurchLineOnNonWhseLineOnAfterCalcModifyLine(PurchLine, ModifyLine);
                    if ModifyLine then begin
                        if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Purchase Order" then
                            PurchLine.Validate("Qty. to Receive", 0)
                        else
                            PurchLine.Validate("Return Qty. to Ship", 0);
                        PurchLine.Validate("Qty. to Invoice", 0);
                    end;
                end;
                OnBeforePurchLineModify(PurchLine, WarehouseShipmentLine, ModifyLine, Invoice);
                if ModifyLine then
                    PurchLine.Modify();
            until PurchLine.Next() = 0;

        OnAfterHandlePurchaseLine(WarehouseShipmentLine, PurchHeader);
    end;

    local procedure HandleTransferLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        TransLine: Record "Transfer Line";
        IsHandled: Boolean;
        ModifyLine: Boolean;
    begin
        IsHandled := false;
        OnBeforeHandleTransferLine(WarehouseShipmentLine, TransLine, WarehouseShipmentHeader, ModifyLine, IsHandled);
        if IsHandled then
            exit;

        TransLine.SetRange("Document No.", WarehouseShipmentLine."Source No.");
        TransLine.SetRange("Derived From Line No.", 0);

        if TransLine.FindSet(true) then
            repeat
                WarehouseShipmentLine.SetRange(WarehouseShipmentLine."Source Line No.", TransLine."Line No.");
                if WarehouseShipmentLine.Find('-') then begin
                    OnAfterFindWhseShptLineForTransLine(WarehouseShipmentLine, TransLine);
                    ModifyLine := TransLine."Qty. to Ship" <> WarehouseShipmentLine."Qty. to Ship";
                    if ModifyLine then
                        ValidateTransferLineQtyToShip(TransLine, WarehouseShipmentLine);
                    if (WarehouseShipmentHeader."Shipment Date" <> 0D) and
                       (TransLine."Shipment Date" <> WarehouseShipmentHeader."Shipment Date") and
                       (WarehouseShipmentLine."Qty. to Ship" = WarehouseShipmentLine."Qty. Outstanding")
                    then begin
                        TransLine."Shipment Date" := WarehouseShipmentHeader."Shipment Date";
                        ModifyLine := true;
                    end;
                    if TransLine."Transfer-from Bin Code" <> WarehouseShipmentLine."Bin Code" then begin
                        TransLine."Transfer-from Bin Code" := WarehouseShipmentLine."Bin Code";
                        ModifyLine := true;
                    end;
                end else begin
                    ModifyLine := TransLine."Qty. to Ship" <> 0;
                    if ModifyLine then begin
                        TransLine.Validate("Qty. to Ship", 0);
                        TransLine.Validate("Qty. to Receive", 0);
                    end;
                end;
                OnBeforeTransLineModify(TransLine, WarehouseShipmentLine, ModifyLine);
                if ModifyLine then
                    TransLine.Modify();
            until TransLine.Next() = 0;
    end;

    local procedure ValidateTransferLineQtyToShip(var TransferLine: Record "Transfer Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateTransferLineQtyToShip(TransferLine, WarehouseShipmentLine, IsHandled);
        if IsHandled then
            exit;

        TransferLine.Validate("Qty. to Ship", WarehouseShipmentLine."Qty. to Ship");
    end;

    local procedure HandleServiceLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        ServLine: Record "Service Line";
        ModifyLine: Boolean;
    begin
        ServLine.SetRange("Document Type", WarehouseShipmentLine."Source Subtype");
        ServLine.SetRange("Document No.", WarehouseShipmentLine."Source No.");

        if ServLine.FindSet(true) then
            repeat
                WarehouseShipmentLine.SetRange(WarehouseShipmentLine."Source Line No.", ServLine."Line No.");
                // Whse Shipment Line
                if WarehouseShipmentLine.Find('-') then begin
                    // Whse Shipment Line
                    if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Service Order" then begin
                        ModifyLine := ServLine."Qty. to Ship" <> WarehouseShipmentLine."Qty. to Ship";
                        if ModifyLine then begin
                            ServLine.Validate("Qty. to Ship", WarehouseShipmentLine."Qty. to Ship");
                            ServLine."Qty. to Ship (Base)" := WarehouseShipmentLine."Qty. to Ship (Base)";
                            if InvoiceService then begin
                                ServLine.Validate("Qty. to Consume", 0);
                                ServLine.Validate(
                                  "Qty. to Invoice",
                                  WarehouseShipmentLine."Qty. to Ship" + ServLine."Quantity Shipped" - ServLine."Quantity Invoiced" -
                                  ServLine."Quantity Consumed");
                            end;
                        end;
                    end;
                    if ServLine."Bin Code" <> WarehouseShipmentLine."Bin Code" then begin
                        ServLine."Bin Code" := WarehouseShipmentLine."Bin Code";
                        ModifyLine := true;
                    end;
                end else begin
                    ModifyLine :=
                      ((ServiceHeader."Shipping Advice" <> ServiceHeader."Shipping Advice"::Complete) or
                       (ServLine.Type = ServLine.Type::Item)) and
                      ((ServLine."Qty. to Ship" <> 0) or
                       (ServLine."Qty. to Consume" <> 0) or
                       (ServLine."Qty. to Invoice" <> 0));

                    if ModifyLine then begin
                        if WarehouseShipmentLine."Source Document" = WarehouseShipmentLine."Source Document"::"Service Order" then
                            ServLine.Validate("Qty. to Ship", 0);
                        ServLine.Validate("Qty. to Invoice", 0);
                        ServLine.Validate("Qty. to Consume", 0);
                    end;
                end;
                if ModifyLine then
                    ServLine.Modify();
            until ServLine.Next() = 0;
    end;

    /// <summary>
    /// SetWhseJnlRegisterCU.
    /// </summary>
    /// <param name="NewWhseJnlRegisterLine">VAR Codeunit "Whse. Jnl.-Register Line".</param>
    procedure SetWhseJnlRegisterCU(var NewWhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line")
    begin
        WhseJnlRegisterLine := NewWhseJnlRegisterLine;
    end;

    /// <summary>
    /// SetSuppressCommit.
    /// </summary>
    /// <param name="NewSuppressCommit">Boolean.</param>
    procedure SetSuppressCommit(NewSuppressCommit: Boolean)
    begin
        SuppressCommit := NewSuppressCommit;
    end;

    /// <summary>
    /// Set hide Dialog to hide update dialogs during the transfer posting.
    /// </summary>
    /// <param name="NewHideValidationDialog">Boolean.</param>
    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    var
    begin
        HideValidationDialog := NewHideValidationDialog;
    end;

    /// <summary>
    /// GetCounterSourceDocTotal.
    /// </summary>
    /// <returns>Return value of type Integer.</returns>
    procedure GetCounterSourceDocTotal(): Integer
    begin
        exit(CounterSourceDocTotal);
    end;

    /// <summary>
    /// GetCounterSourceDocOK.
    /// </summary>
    /// <returns>Return value of type Integer.</returns>
    procedure GetCounterSourceDocOK(): Integer;
    begin
        exit(CounterSourceDocOK);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRun(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRun(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseShptLines(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line"; Invoice: Boolean; var SuppressCommit: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseShptLineForSalesLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseShptLineForPurchLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseShptLineForTransLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitSourceDocumentHeader(var WhseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchLineModify(var PurchaseLine: Record "Purchase Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyLine: Boolean; Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransLineModify(var TransferLine: Record "Transfer Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeader(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocument(var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line"; var CounterDocOK: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitSourceDocumentHeader(var WhseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckDocumentStatus(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhseShptLines(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; Invoice: Boolean; var SuppressCommit: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceDocument(var WhseShptLine: Record "Warehouse Shipment Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header"; var ServiceHeader: Record "Service Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetCurrentKeyForWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetSourceFilterForWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleaseSourceForFilterWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetSourceDocument(SourceHeader: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeValidatePostingDate(var SalesHeader: Record "Sales Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ValidatePostingDate: Boolean; var IsHandled: Boolean; var ModifyHeader: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterWhseShptHeaderModify(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; Print: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeReopenSalesHeader(var SalesHeader: Record "Sales Header"; Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeReleaseSalesHeader(var SalesHeader: Record "Sales Header"; var WhseShptHeader: Record "Warehouse Shipment Header"; var WhseShptLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeSalesHeaderModify(var SalesHeader: Record "Sales Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var ModifyHeader: Boolean; Invoice: Boolean; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeReopenPurchHeader(var WhseShptLine: Record "Warehouse Shipment Line"; var PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforePurchHeaderModify(var PurchaseHeader: Record "Purchase Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeTransHeaderModify(var TransferHeader: Record "Transfer Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeServiceHeaderModify(var ServiceHeader: Record "Service Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePostSalesHeader(var SalesPost: Codeunit "Sales-Post"; SalesHeader: Record "Sales Header"; WhseShptHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintSalesDocuments(LastShippingNo: Code[20])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSalesPost(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; SalesHeader: Record "Sales Header"; Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintPurchReturnShipment(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintPurchCreditMemo(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPurchPost(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; PurchaseHeader: Record "Purchase Header"; Invoice: Boolean; WhseShptHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintTransferShipment(var Transfer: Record "Transfer Shipment Header"; var IsHandled: Boolean; var TransHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTransferPostShipment(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckShippingAdviceComplete(var WhseShptLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintServiceShipment(var ServiceHeader: Record "Service Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintServiceInvoice(var ServiceHeader: Record "Service Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterServicePost(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; ServiceHeader: Record "Service Header"; Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetResultMessageOnBeforeShowMessage(var CounterSourceDocOK: Integer; var CounterSourceDocTotal: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetSourceDocumentOnElseCase(var SourceHeader: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleSalesLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; WhseShptHeader: Record "Warehouse Shipment Header"; var ModifyLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandleSalesLineOnBeforeSalesLineFind(var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandleSalesLineOnSourceDocumentSalesOrderOnBeforeModifyLine(var SalesLine: Record "Sales Line"; WhseShptLine: Record "Warehouse Shipment Line"; Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandleSalesLineOnAfterValidateRetQtytoReceive(var SalesLine: Record "Sales Line"; var WhseShptLine: Record "Warehouse Shipment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineModify(var SalesLine: Record "Sales Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyLine: Boolean; Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateSaleslineQtyToShip(var SalesLine: Record "Sales Line"; var WhseShptLine: Record "Warehouse Shipment Line"; var ATOWhseShptLine: Record "Warehouse Shipment Line"; var NonATOWhseShptLine: Record "Warehouse Shipment Line"; var ATOLineFound: Boolean; var NonATOLineFound: Boolean; SumOfQtyToShip: Decimal; SumOfQtyToShipBase: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandlePurchaseLineOnAfterValidateQtytoReceive(var PurchLine: Record "Purchase Line"; var WhseShptLine: Record "Warehouse Shipment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandlePurchaseLineOnAfterValidateRetQtytoShip(var PurchLine: Record "Purchase Line"; var WhseShptLine: Record "Warehouse Shipment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandlePurchaseLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var PurchLine: Record "Purchase Line"; WhseShptHeader: Record "Warehouse Shipment Header"; var ModifyLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleTransferLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var TransLine: Record "Transfer Line"; WhseShptHeader: Record "Warehouse Shipment Header"; var ModifyLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeTransferHeaderUpdatePostingDate(var TransferHeader: Record "Transfer Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyHeader: Boolean; var ValidatePostingDate: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitSourceDocumentLines(var WhseShptLine2: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentAfterGetWhseShptHeader(WhseShptLine: Record "Warehouse Shipment Line"; var WhseShptHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforeSalesPost(var CounterSourceDocOK: Integer; var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnAfterSalesPost(var CounterSourceDocOK: Integer; var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceSalesDocument(var SalesPost: Codeunit "Sales-Post")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostSourceSalesDocument(var CounterSourceDocOK: Integer; var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTryPostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTryPostSourcePurchDocument(var CounterSourceDocOK: Integer; var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header"; Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostSourcePurchDocument(var CounterSourceDocOK: Integer; var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTryPostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTryPostSourceTransferDocument(var CounterSourceDocOK: Integer; var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header"; Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforeCaseTransferLine(TransferHeader: Record "Transfer Header"; WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostSourceTransferDocument(var CounterSourceDocOK: Integer; var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostSourceDocument(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var Print: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandleSalesLineOnNonWhseLineOnAfterCalcModifyLine(var SalesLine: Record "Sales Line"; var ModifyLine: Boolean; WhseShptLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandleSalesLineOnAfterSalesLineModify(var SalesLine: Record "Sales Line"; ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterHandleSalesLine(var WhseShipmentLine: Record "Warehouse Shipment Line"; SalesHeader: Record "Sales Header"; var Invoice: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateTransferLineQtyToShip(var TransferLine: Record "Transfer Line"; WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandlePurchLineOnNonWhseLineOnAfterCalcModifyLine(var PurchLine: Record "Purchase Line"; var ModifyLine: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterHandlePurchaseLine(var WhseShipmentLine: Record "Warehouse Shipment Line"; PurchHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterGetWhseShptHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforePurchaseHeaderUpdatePostingDate(var PurchaseHeader: Record "Purchase Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyHeader: Boolean; var ValidatePostingDate: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeServiceHeaderUpdatePostingDate(var ServiceHeader: Record "Service Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ModifyHeader: Boolean; var ValidatePostingDate: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnBeforePostPurchHeader(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header"; WhseShptHeader: Record "Warehouse Shipment Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean; SuppressCommit: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPrint(var Print: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckItemTrkgPickedOnBeforeGetWhseItemTrkgSetup(WarehouseShipmentLine: Record "Warehouse Shipment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnHandleSalesLineOnAfterCalcShouldModifyShipmentDate(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var SalesLine: Record "Sales Line"; var ShouldModifyShipmentDate: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBETFNPrintDocuments(ShippingNo_P: Code[20]; Print: Boolean; var TempSalesInvoiceHeader: Record "Sales Invoice Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBETFNPostSalesInvoice(var SalesInvoicesToPost_PTT: Record "Sales Header" temporary; var IsHandled: Boolean)
    begin
    end;

    local procedure BETFNOnBeforeRun(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        WhsePostShipmentFunctions_LC: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [cronus-object-functions] Fashion checks before warehouse shipment posting.
        WhsePostShipmentFunctions_LC.CheckBeforePosting(WarehouseShipmentLine); // called in OnBeforeRun_FN()

        // [cronus-object-functions] initialize qty. to ship, calculate freight costs.
        WhsePostShipmentFunctions_LC.PreparePosting_FN(WarehouseShipmentLine);         //called in OnBeforeRun_FN()
    end;

    local procedure BETFNOnAfterPostWhseShipment(var WarehouseShipmentHeader_P: Record "Warehouse Shipment Header")
    var
        WhsePostShipmentFunctions_LC: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [cronus-object-functions] fashion functionality after warehouse shipment posting.
        WhsePostShipmentFunctions_LC.AfterPostWhseShipment_FN(WarehouseShipmentHeader_P);
    end;

    local procedure BETFNCreatePostedWhseAdditionalCosts(var WarehouseShipmentHeader_P: Record "Warehouse Shipment Header")
    var
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeBETFNCreatePostedWhseAdditionalCosts_v2(WarehouseShipmentHeader_P, IsHandled);
        if IsHandled then
            exit;
        // [freight-costs] posted warehouse shipment handle additional costs.
        WhseFreightCostMgt_LC.CreatePostedWhseAdditionalCosts(WarehouseShipmentHeader_P."No.", WarehouseShipmentHeader_P."Shipping No.");
    end;

    #region BE-terna Fashion

    /// <summary>
    /// BETFNSetCreateInvoice.
    /// </summary>
    /// <param name="CreateInvoice_P">Boolean.</param>
    procedure BETFNSetCreateInvoice(CreateInvoice_P: Boolean)
    begin
        CreateInvoice_G := CreateInvoice_P;
    end;

    /// <summary>
    /// BETFNCreateInvoiceFromPstdWhseSh.
    /// </summary>
    /// <param name="PostedWhseShpmtHeader_PT">Record "Posted Whse. Shipment Header".</param>
    procedure BETFNCreateInvoiceFromPstdWhseSh(PostedWhseShpmtHeader_PT: Record "Posted Whse. Shipment Header")
    var
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeaderCreated_LTT: Record "Sales Header" temporary;
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        SalesGetShipmentFunctions_LC: Codeunit "BET FN Sales Get Shpt Funcs";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
        GetPostedSourceDocument_LQ: Query "BET FN Get Posted Source Doc";
        HeaderInserted_L: Boolean;
    begin
        // Change function for creating sales invoices so that this is consistent with codeunit 64 for collective invoices
        Clear(GetPostedSourceDocument_LQ);
        GetPostedSourceDocument_LQ.SetRange(NoFilter, PostedWhseShpmtHeader_PT."No.");
        GetPostedSourceDocument_LQ.SetRange(Destination_TypeFilter, Enum::"Warehouse Destination Type"::Customer);
        GetPostedSourceDocument_LQ.SetRange(Posted_Source_DocumentFilter, Enum::"Warehouse Shipment Posted Source Document"::"Posted Shipment");
        if GetPostedSourceDocument_LQ.Open() then
            while GetPostedSourceDocument_LQ.Read() do begin
                SalesShipmentHeader_LT.Get(GetPostedSourceDocument_LQ.Posted_Source_No);
                Clear(SalesGetShipmentFunctions_LC);
                if not SalesGetShipmentFunctions_LC.CheckSalesHeaderInFieldsWithSalesShpHeader_FN(0,
                                                                                      SalesHeader_LT,  //wird für Typ 0 nicht verwendet
                                                                                      SalesShipmentHeader_LT,
                                                                                      TempSalesHeaderCreated_LTT)
                then begin
                    Clear(SalesHeader_LT);
                    SalesHeader_LT.Init();
                    SalesHeader_LT."Document Type" := SalesHeader_LT."Document Type"::Invoice;
                    SalesHeader_LT.Insert(true);

                    SalesHeader_LT."Document Date" := WorkDate();
                    SalesHeader_LT."Posting Date" := WorkDate();

                    OnSalesHdrBeforeValidateCustomerNo(PostedWhseShpmtHeader_PT, SalesHeader_LT, SalesShipmentHeader_LT);  // use this to prevent the confirmation dialog by using "SetHideValidationDialog" on the Sales Header
                    SalesHeader_LT.Validate("Sell-to Customer No.", SalesShipmentHeader_LT."Sell-to Customer No.");

                    if SalesHeader_LT."Bill-to Customer No." <> SalesShipmentHeader_LT."Bill-to Customer No." then
                        SalesHeader_LT.Validate("Bill-to Customer No.", SalesShipmentHeader_LT."Bill-to Customer No.");

                    OnBeforeModifySalesInvoice(SalesHeader_LT, SalesShipmentHeader_LT);

                    SalesHeader_LT.Modify();
                    SalesGetShipmentFunctions_LC.FillSalesHeaderInvFieldsFromSaleShpHeader_FN(SalesHeader_LT, SalesShipmentHeader_LT);

                    HeaderInserted_L := true;
                    TempSalesHeaderCreated_LTT.Init();
                    TempSalesHeaderCreated_LTT.TransferFields(SalesHeader_LT);
                    TempSalesHeaderCreated_LTT.Insert();

                    OnAfterInsertTempSalesInvoice(SalesHeader_LT, TempSalesHeaderCreated_LTT, HeaderInserted_L);
                end else
                    SalesHeader_LT.Get(TempSalesHeaderCreated_LTT."Document Type", TempSalesHeaderCreated_LTT."No.");

                SalesShpmtLine_LT.Reset();
                SalesShpmtLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
                SalesShpmtLine_LT.SetRange("Bill-to Customer No.", SalesHeader_LT."Bill-to Customer No.");
                SalesShpmtLine_LT.SetRange("BET FN Complete In Invoice", false);
                SalesShpmtLine_LT.SetRange("Currency Code", SalesHeader_LT."Currency Code");
                if SalesShpmtLine_LT.FindFirst() then begin
                    if not HeaderInserted_L then begin
                        SalesHeader_LT.Insert(true);
                        SalesHeader_LT.Validate("Document Date");
                        SalesHeader_LT.Modify();
                        HeaderInserted_L := true;
                    end;
                    SalesGetShipment_LC.SetSalesHeader(SalesHeader_LT);
                    SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);
                end;
            end;

        if HeaderInserted_L then
            SetPostSalesInvoice_FN(TempSalesHeaderCreated_LTT, TempSalesInvoicesToPost_GTT);
    end;

    local procedure SetPostSalesInvoice_FN(var TempSalesHeaderCreated: Record "Sales Header" temporary; var TempSalesHeaderInvoice: Record "Sales Header" temporary)
    var
        BETFNDocumentDeliveryMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        // If the invoice is in the package, then post the invoice immediately
        TempSalesHeaderCreated.Reset();
        if TempSalesHeaderCreated.FindSet() then
            repeat
                if BETFNDocumentDeliveryMgt.CheckDocumentInPackage(TempSalesHeaderCreated."Bill-to Customer No.", Enum::"BET FN Document Delivery Types"::"Sales Invoice") then begin
                    TempSalesHeaderInvoice.Init();
                    TempSalesHeaderInvoice.TransferFields(TempSalesHeaderCreated);
                    TempSalesHeaderInvoice.Insert();
                end;
            until TempSalesHeaderCreated.Next() = 0;
    end;

    local procedure BETFNPostSalesInvoice(var SalesInvoicesToPost_PTT: Record "Sales Header" temporary)
    var
        SalesHeader_LT: Record "Sales Header";
        SalesHeaderToPost_LT: Record "Sales Header";
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        IsHandled: Boolean;
    begin
        OnBeforeBETFNPostSalesInvoice(SalesInvoicesToPost_PTT, IsHandled);
        if IsHandled then
            exit;
        // Posting sales invoice
        SalesInvoicesToPost_PTT.Reset();
        if SalesInvoicesToPost_PTT.FindSet() then begin
            Commit();  // Commit is necessary before posting the invoice, as the delivery note (sales shipment) has already been printed (delivery note should also be printed beforehand!)
            repeat
                SalesHeader_LT.Get(SalesInvoicesToPost_PTT."Document Type", SalesInvoicesToPost_PTT."No.");
                if not SalesHeader_LT."BET FN Need Freight Cost Check" then begin  // If freight costs need to be checked, then don't post!

                    Clear(SalesHeaderToPost_LT);
                    SalesHeaderToPost_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
                    SalesHeaderToPost_LT.SetRange("No.", SalesHeader_LT."No.");

                    SalesHeaderFunctions_LC.PostMarkedDocuments_FN(SalesHeaderToPost_LT,
                                                                true,                   //Print
                                                                false                  //askConfirm
                                                                );
                end;
            until SalesInvoicesToPost_PTT.Next() = 0;
        end;
    end;

    /// <summary>
    /// Warehouse Journal Bin Posting: Clear buffer before whse shipment posting.
    /// </summary>
    local procedure BETFNClearWhseJnlBuffer()
    var
        WarehouseJournalLineBuffer_LC: Codeunit "BET FN Warehouse Jnl Ln Buf";
    begin
        WarehouseJournalLineBuffer_LC.ClearBuffer();
    end;

    /// <summary>
    /// Warehouse Journal Bin Posting: register Whse Jnl Line.
    /// </summary>
    local procedure BETFNRegisterWhseJnlLines()
    var
        TempWarehouseJournalLine_LTT: Record "Warehouse Journal Line" temporary;
        WarehouseJournalLineBuffer_LC: Codeunit "BET FN Warehouse Jnl Ln Buf";
        WhseJnlRegisterLine_LC: Codeunit "Whse. Jnl.-Register Line";
    begin
        WarehouseJournalLineBuffer_LC.GetWhseJnlLinesFromBuffer_FN(TempWarehouseJournalLine_LTT);
        TempWarehouseJournalLine_LTT.Reset();
        if TempWarehouseJournalLine_LTT.FindSet() then begin
            repeat
                Clear(WhseJnlRegisterLine_LC);
                WhseJnlRegisterLine_LC.RegisterWhseJnlLine(TempWarehouseJournalLine_LTT);
            until TempWarehouseJournalLine_LTT.Next() = 0;
            WarehouseJournalLineBuffer_LC.ClearBuffer();
        end;
    end;

    /// <summary>
    /// Delete global buffers.
    /// </summary>
    local procedure BETFNDeleteGlobalBuffers()
    begin
        TempPostWhsShipHeader_GTT.DeleteAll();
        TempSalesInvoiceHeader_GTT.DeleteAll();
    end;

    /// <summary>
    /// Create and post sales invoices.
    /// </summary>
    /// <param name="ShippingNo_P"></param>
    local procedure BETFNCreateAndPostSalesInvoice(ShippingNo_P: Code[20])
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
        IsHandled: Boolean;
    begin
        OnBeforeBETFNCreateAndPostSalesInvoice(ShippingNo_P, TempPostWhsShipHeader_GTT, CreateInvoice_G, SalesHeader, IsHandled);
        if IsHandled then
            exit;
        // [transfer-customer] A sales invoice from whse shipment is never created for transfer customers.
        if CreateInvoice_G and (not SalesHeader."BET FN Transfer Customer") then begin
            PostedWhseShpmtHeader_LT.Get(ShippingNo_P);
            BETFNCreateInvoiceFromPstdWhseSh(PostedWhseShpmtHeader_LT);
        end;
    end;

    /// <summary>
    /// Print posted whse shipment and posted sales invoice.
    /// </summary>
    /// <param name="ShippingNo_P"></param>
    local procedure BETFNPrintDocuments(ShippingNo_P: Code[20])
    var
        PostedWhseShpmtHeader_LT: Record "Posted Whse. Shipment Header";
        BETFNWarehousePstdShptFN: Report "BET FN Warehouse Pstd Shpt FN";
        IsHandled: Boolean;
    begin
        OnBeforeBETFNPrintDocuments(ShippingNo_P, Print, TempSalesInvoiceHeader_GTT, IsHandled);
        if IsHandled then
            exit;

        if Print then begin
            Commit(); // persist the posted warehouse shipment before printing the posted document
            if PostedWhseShpmtHeader_LT.Get(ShippingNo_P) then begin
                PostedWhseShpmtHeader_LT.SetRecFilter();

                BETFNWarehousePstdShptFN.SetTableView(PostedWhseShpmtHeader_LT);
                BETFNWarehousePstdShptFN.UseRequestPage(false);
                BETFNWarehousePstdShptFN.RunModal();
                //Report.Run(Report::"BET FN Warehouse Pstd Shpt FN", false, false, PostedWhseShpmtHeader_LT);
            end;

            if TempSalesInvoiceHeader_GTT.Find('-') then
                repeat
                    SalesInvHeader."No." := TempSalesInvoiceHeader_GTT."No.";
                    SalesInvHeader.SetRecFilter();
                    SalesInvHeader.PrintRecords(false);
                until TempSalesInvoiceHeader_GTT.Next() = 0;
        end;
    end;

    local procedure BETFNShowErrorForWhseSetup()
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        BETFNWhsePostShptFuncs.BETFNShowErrorForWhseSetup();
    end;


    #endregion BE-terna Fashion

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBETFNCreateAndPostSalesInvoice(ShippingNo: Code[20]; var TempPostedWhseShipmentHeader: Record "Posted Whse. Shipment Header" temporary; CreateInvoice: Boolean; SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeBETFNCreatePostedWhseAdditionalCosts_v2(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    begin

    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySalesInvoice(var SalesHeader: Record "Sales Header"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertTempSalesInvoice(var SalesHeader: Record "Sales Header"; var TempSalesHeaderCreated: Record "Sales Header" temporary; var HeaderInserted_L: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSalesHdrBeforeValidateCustomerNo(PostedWhseShpmtHeader: Record "Posted Whse. Shipment Header"; var SalesHeader: Record "Sales Header"; SalesShipmentHeader: Record "Sales Shipment Header")
    begin
    end;
}

