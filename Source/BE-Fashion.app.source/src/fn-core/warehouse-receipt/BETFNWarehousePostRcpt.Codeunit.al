/// <summary>
/// Diese Codeunit ersetzt Codeunit 5760 "Whse.-Post Receipt" aus Cronus. Anpassungen in den Cronusfunktionen sind mit 'BE-terna Fashion' gekennzeichnet.
/// [warehouse-receipt]
/// Modules: 
/// </summary>
codeunit 5138666 "BET FN Warehouse Post Rcpt"
{
    Permissions = tabledata "Whse. Item Entry Relation" = i,
                  tabledata "Posted Whse. Receipt Header" = i,
                  tabledata "Posted Whse. Receipt Line" = i;
    TableNo = "Warehouse Receipt Line";
    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by C5079318 and base app implementation C5760';
    ObsoleteTag = '21.0';

    trigger OnRun()
    begin
        OnBeforeRun(Rec);

        WhseRcptLine.Copy(Rec);
        Code();
        Rec := WhseRcptLine;

        OnAfterRun(Rec);
    end;

    var
        AdviceHeader_GT: Record "BET FN Advice Header";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        Location: Record Location;
        PurchHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        TransHeader: Record "Transfer Header";
        WhseRcptHeader: Record "Warehouse Receipt Header";
        WhseRcptLine: Record "Warehouse Receipt Line";
        WhseRqst: Record "Warehouse Request";
        TempWhseItemEntryRelation: Record "Whse. Item Entry Relation" temporary;
        CreatePutAway: Codeunit "Create Put-away";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        WMSMgt: Codeunit "WMS Management";
        CreateInvoice_G: Boolean;
        HideValidationDialog: Boolean;
        ItemEntryRelationCreated: Boolean;
        PutAwayRequired: Boolean;
        SuppressCommit: Boolean;
        CounterPutAways: Integer;
        CounterSourceDocOK: Integer;
        CounterSourceDocTotal: Integer;
        IsNotWithinRangeErr: Label 'is not within your range of allowed posting dates';
        NoOfPutAwayActCreatedMsg: Label 'Number of put-away activities created: %3.', Comment = '%1 %2 %3';
        NoOfSourceDocsPostedMsg: Label 'Number of source documents posted: %1 out of a total of %2.', Comment = '%1 %2';
        NothingToPostErr: Label 'There is nothing to post.';
        SourceDocumentNotReleasedErr: Label 'The source document %1 %2 is not released.', Comment = '%1 %2';

    local procedure "Code"()
    var
        WhseManagement: Codeunit "Whse. Management";
        IsHandled: Boolean;
        ShouldCreatePutAway: Boolean;
    begin
        // BE-terna Fashion ...
        // Nachgelagerte Lagerplatzpostenbuchung
        BETFNClearWhseJnlBuffer();
        // ... BE-terna Fashion
        WhseRcptLine.SetCurrentKey(WhseRcptLine."No.");
        WhseRcptLine.SetRange(WhseRcptLine."No.", WhseRcptLine."No.");
        WhseRcptLine.SetFilter(WhseRcptLine."Qty. to Receive", '>0');
        OnAfterWhseRcptLineSetFilters(WhseRcptLine);
        if WhseRcptLine.Find('-') then
            repeat
                CheckUnitOfMeasureCode(WhseRcptLine);
                WhseRqst.Get(
                  WhseRqst.Type::Inbound, WhseRcptLine."Location Code", WhseRcptLine."Source Type", WhseRcptLine."Source Subtype", WhseRcptLine."Source No.");
                CheckWhseRqstDocumentStatus();
                OnAfterCheckWhseRcptLine(WhseRcptLine);
            until WhseRcptLine.Next() = 0
        else
            Error(NothingToPostErr);

        CounterSourceDocOK := 0;
        CounterSourceDocTotal := 0;
        CounterPutAways := 0;
        Clear(CreatePutAway);

        WhseRcptHeader.Get(WhseRcptLine."No.");
        OnCodeOnAfterGetWhseRcptHeader(WhseRcptHeader);
        WhseRcptHeader.TestField("Posting Date");
        // BE-terna Fashion ...
        BETFNFashionChecks();
        // ... BE-terna Fashion
        OnAfterCheckWhseRcptLines(WhseRcptHeader, WhseRcptLine);
        if WhseRcptHeader."Receiving No." = '' then begin
            WhseRcptHeader.TestField("Receiving No. Series");
            WhseRcptHeader."Receiving No." :=
              NoSeriesMgt.GetNextNo(
                WhseRcptHeader."Receiving No. Series", WhseRcptHeader."Posting Date", true);
        end;
        WhseRcptHeader."Create Posted Header" := true;
        OnCodeOnBeforeWhseRcptHeaderModify(WhseRcptHeader, WhseRcptLine);
        WhseRcptHeader.Modify();
        // BE-terna Fashion ...
        // auskommentiert:
        // if not SuppressCommit then
        // Commit();
        // ... BE-terna Fashion

        OnCodeOnAfterWhseRcptHeaderModify(WhseRcptHeader);
        WhseRcptLine.SetCurrentKey(WhseRcptLine."No.", WhseRcptLine."Source Type", WhseRcptLine."Source Subtype", WhseRcptLine."Source No.", WhseRcptLine."Source Line No.");
        WhseRcptLine.FindSet(true);
        repeat
            WhseManagement.SetSourceFilterForWhseRcptLine(WhseRcptLine, WhseRcptLine."Source Type", WhseRcptLine."Source Subtype", WhseRcptLine."Source No.", -1, false);
            GetSourceDocument();
            MakePreliminaryChecks();
            // BE-terna Fashion ...
            // statt (Sperrreihenfolge):
            // InitSourceDocumentLines(WhseRcptLine);
            // InitSourceDocumentHeader;
            InitSourceDocumentHeader();
            InitSourceDocumentLines(WhseRcptLine);
            // ... BE-terna Fashion

            // BE-terna Fashion ...
            // auskommentiert:
            // if not SuppressCommit then
            // Commit();
            // ... BE-terna Fashion
            CounterSourceDocTotal := CounterSourceDocTotal + 1;

            IsHandled := false;
            OnBeforePostSourceDocument(
                WhseRcptLine, PurchHeader, SalesHeader, TransHeader, CounterSourceDocOK, HideValidationDialog, IsHandled);
            if not IsHandled then
                PostSourceDocument(WhseRcptLine);

            if WhseRcptLine.FindLast() then;
            WhseRcptLine.SetRange(WhseRcptLine."Source Type");
            WhseRcptLine.SetRange(WhseRcptLine."Source Subtype");
            WhseRcptLine.SetRange(WhseRcptLine."Source No.");
        until WhseRcptLine.Next() = 0;

        OnCodeOnAfterPostSourceDocuments(WhseRcptHeader, WhseRcptLine);

        GetLocation(WhseRcptLine."Location Code");
        PutAwayRequired := Location.RequirePutaway(WhseRcptLine."Location Code");
        OnCodeOnAfterSetPutAwayRequired(WhseRcptHeader, PutAwayRequired);
        ShouldCreatePutAway := PutAwayRequired and not Location."Use Put-away Worksheet";
        OnCodeOnAfterCalcShouldCreatePutAway(WhseRcptHeader, Location, PutAwayRequired, SuppressCommit, HideValidationDialog, ShouldCreatePutAway, CounterPutAways);
        if ShouldCreatePutAway then
            CreatePutAwayDoc(WhseRcptHeader);
        // BE-terna Fashion ...
        // auskommentiert:
        // if not SuppressCommit then
        // Commit();
        // ... BE-terna Fashion

        Clear(WMSMgt);
        Clear(WhseJnlRegisterLine);

        OnAfterCode(WhseRcptHeader);

        // BE-terna Fashion ...
        BETFNProcessAfterPosting();
        // ... BE-terna Fashion
    end;

    local procedure CheckUnitOfMeasureCode(WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckUnitOfMeasureCode(WarehouseReceiptLine, IsHandled);
        if IsHandled then
            exit;

        WarehouseReceiptLine.TestField("Unit of Measure Code");
    end;

    local procedure CheckWhseRqstDocumentStatus()
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckWhseRqstDocumentStatus(WhseRqst, WhseRcptLine, SalesHeader, PurchHeader, IsHandled);
        if IsHandled then
            exit;

        if WhseRqst."Document Status" <> WhseRqst."Document Status"::Released then
            Error(SourceDocumentNotReleasedErr, WhseRcptLine."Source Document", WhseRcptLine."Source No.");
    end;


    local procedure GetSourceDocument()
    var
        SourceHeader: Variant;
    begin
        case WhseRcptLine."Source Type" of
            Database::"Purchase Line":
                begin
                    // BE-terna Fashion ...
                    PurchHeader.LockTable();
                    // ... BE-terna Fashion
                    PurchHeader.Get(WhseRcptLine."Source Subtype", WhseRcptLine."Source No.");
                    SourceHeader := PurchHeader;
                end;
            Database::"Sales Line":
                begin
                    // Return Order
                    // BE-terna Fashion ...
                    SalesHeader.LockTable();
                    // ... BE-terna Fashion
                    SalesHeader.Get(WhseRcptLine."Source Subtype", WhseRcptLine."Source No.");
                    SourceHeader := SalesHeader;
                end;
            Database::"Transfer Line":
                begin
                    // BE-terna Fashion ...
                    TransHeader.LockTable();
                    // ... BE-terna Fashion
                    TransHeader.Get(WhseRcptLine."Source No.");
                    SourceHeader := TransHeader;
                end;
            // BE-terna Fashion ...    
            Database::"BET FN Advice Line":
                begin
                    AdviceHeader_GT.LockTable();
                    AdviceHeader_GT.Get(WhseRcptLine."Source No.");
                end;
            // ... BE-terna Fashion
            else
                OnGetSourceDocumentOnElseCase(SourceHeader);
        end;
        OnAfterGetSourceDocument(SourceHeader);
    end;

    local procedure MakePreliminaryChecks()
    var
        GenJnlCheckLine: Codeunit "Gen. Jnl.-Check Line";
    begin
        if GenJnlCheckLine.DateNotAllowed(WhseRcptHeader."Posting Date") then
            WhseRcptHeader.FieldError(WhseRcptHeader."Posting Date", IsNotWithinRangeErr);
    end;

    local procedure InitSourceDocumentHeader()
    var
        PurchRelease: Codeunit "Release Purchase Document";
        SalesRelease: Codeunit "Release Sales Document";
        ModifyHeader: Boolean;
        // BE-terna Fashion ...  
        ReRelease_L: Boolean;
    // ... BE-terna Fashion
    begin
        case WhseRcptLine."Source Type" of
            Database::"Purchase Line":
                begin
                    OnInitSourceDocumentOnBeforePurchHeaderInit(PurchHeader, WhseRcptHeader, WhseRcptLine, ModifyHeader);
                    if (PurchHeader."Posting Date" = 0D) or
                       (PurchHeader."Posting Date" <> WhseRcptHeader."Posting Date")
                    then begin
                        OnInitSourceDocumentHeaderOnBeforePurchHeaderReopen(PurchHeader, WhseRcptHeader);
                        PurchRelease.Reopen(PurchHeader);
                        PurchRelease.SetSkipCheckReleaseRestrictions();
                        PurchHeader.SetHideValidationDialog(true);
                        PurchHeader.SetCalledFromWhseDoc(true);
                        PurchHeader.Validate("Posting Date", WhseRcptHeader."Posting Date");
                        // BE-terna Fashion ... 
                        // statt: 
                        // PurchRelease.Run(PurchHeader);
                        ReRelease_L := true;
                        // ... BE-terna Fashion
                        ModifyHeader := true;
                    end;
                    if WhseRcptHeader."Vendor Shipment No." <> '' then begin
                        PurchHeader."Vendor Shipment No." := WhseRcptHeader."Vendor Shipment No.";
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforePurchHeaderModify(PurchHeader, WhseRcptHeader, ModifyHeader);
                    if ModifyHeader then begin
                        PurchHeader.Modify();
                        // BE-terna Fashion ... 
                        if ReRelease_L then
                            PurchRelease.Run(PurchHeader);
                        // ... BE-terna Fashion
                    end;
                    OnInitSourceDocumentHeaderOnAfterPurchHeaderModify(PurchHeader, WhseRcptLine, ModifyHeader);
                end;
            Database::"Sales Line":
                // Return Order
                begin
                    OnInitSourceDocumentOnBeforeSalesHeaderInit(SalesHeader, WhseRcptHeader, WhseRcptLine, ModifyHeader);
                    if (SalesHeader."Posting Date" = 0D) or
                       (SalesHeader."Posting Date" <> WhseRcptHeader."Posting Date")
                    then begin
                        SalesRelease.Reopen(SalesHeader);
                        SalesRelease.SetSkipCheckReleaseRestrictions();
                        SalesHeader.SetHideValidationDialog(true);
                        SalesHeader.SetCalledFromWhseDoc(true);
                        SalesHeader.Validate("Posting Date", WhseRcptHeader."Posting Date");
                        SalesRelease.Run(SalesHeader);
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforeSalesHeaderModify(SalesHeader, WhseRcptHeader, ModifyHeader);
                    if ModifyHeader then
                        SalesHeader.Modify();
                    OnInitSourceDocumentHeaderOnAfterSalesHeaderModify(SalesHeader, WhseRcptLine, ModifyHeader);
                end;
            Database::"Transfer Line":
                begin
                    OnInitSourceDocumentOnBeforeTransferHeaderInit(TransHeader, WhseRcptHeader, WhseRcptLine, ModifyHeader);
                    if (TransHeader."Posting Date" = 0D) or
                       (TransHeader."Posting Date" <> WhseRcptHeader."Posting Date")
                    then begin
                        TransHeader.CalledFromWarehouse(true);
                        TransHeader.Validate("Posting Date", WhseRcptHeader."Posting Date");
                        ModifyHeader := true;
                    end;
                    if WhseRcptHeader."Vendor Shipment No." <> '' then begin
                        TransHeader."External Document No." := WhseRcptHeader."Vendor Shipment No.";
                        ModifyHeader := true;
                    end;
                    OnInitSourceDocumentHeaderOnBeforeTransHeaderModify(TransHeader, WhseRcptHeader, ModifyHeader);
                    if ModifyHeader then
                        TransHeader.Modify();
                    OnInitSourceDocumentHeaderOnAfterTransHeaderModify(TransHeader, WhseRcptLine, ModifyHeader);
                end;
            else
                OnInitSourceDocumentHeader(WhseRcptHeader, WhseRcptLine);
        end;
    end;

    local procedure InitSourceDocumentLines(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        AdviceLine_LT: Record "BET FN Advice Line";
        PurchLine: Record "Purchase Line";
        SalesLine: Record "Sales Line";
        TransLine: Record "Transfer Line";
        WhseRcptLine2: Record "Warehouse Receipt Line";
        IsHandled: Boolean;
        ModifyLine: Boolean;
        MoreThanOneXForOneYFoundErr: Label 'More than one %1 for one %2 found.', Comment = '%1 %2';
    begin
        IsHandled := false;
        OnBeforeInitSourceDocumentLines(WarehouseReceiptLine, IsHandled);
        if IsHandled then
            exit;

        WhseRcptLine2.Copy(WarehouseReceiptLine);
        case WhseRcptLine2."Source Type" of
            Database::"Purchase Line":
                begin
                    PurchLine.SetRange("Document Type", WhseRcptLine2."Source Subtype");
                    PurchLine.SetRange("Document No.", WhseRcptLine2."Source No.");
                    // BE-terna Fashion ...
                    PurchLine.LockTable();
                    // ... BE-terna Fashion
                    if PurchLine.Find('-') then
                        repeat
                            WhseRcptLine2.SetRange(WhseRcptLine2."Source Line No.", PurchLine."Line No.");

                            // BE-terna Fashion ...
                            if WhseRcptLine2.Find('-') and (WhseRcptLine2.Next() = 1) then
                                Error(MoreThanOneXForOneYFoundErr, WarehouseReceiptLine.TableCaption(), PurchLine.TableCaption());
                            // ... BE-terna Fashion

                            if WhseRcptLine2.FindFirst() then begin
                                OnAfterFindWhseRcptLineForPurchLine(WhseRcptLine2, PurchLine);
                                if WhseRcptLine2."Source Document" = WhseRcptLine2."Source Document"::"Purchase Order" then begin
                                    ModifyLine := PurchLine."Qty. to Receive" <> WhseRcptLine2."Qty. to Receive";
                                    if ModifyLine then
                                        ValidateQtyToReceiveOnPurchaseLine(PurchLine, WhseRcptLine2)
                                end else begin
                                    ModifyLine := PurchLine."Return Qty. to Ship" <> -WhseRcptLine2."Qty. to Receive";
                                    if ModifyLine then
                                        PurchLine.Validate("Return Qty. to Ship", -WhseRcptLine2."Qty. to Receive");
                                end;
                                if PurchLine."Bin Code" <> WhseRcptLine2."Bin Code" then begin
                                    PurchLine."Bin Code" := WhseRcptLine2."Bin Code";
                                    ModifyLine := true;
                                end;
                                OnInitSourceDocumentLinesOnAfterSourcePurchLineFound(PurchLine, WhseRcptLine2, ModifyLine, WhseRcptHeader);
                            end else
                                ClearPurchLineQtyToShipReceive(PurchLine, WhseRcptLine2, ModifyLine);
                            OnBeforePurchLineModify(PurchLine, WhseRcptLine2, ModifyLine);
                            if ModifyLine then
                                PurchLine.Modify();
                            OnInitSourceDocumentLinesOnAfterPurchLineModify(PurchLine, ModifyLine);
                        until PurchLine.Next() = 0;
                    OnInitSourceDocumentLinesOnAfterModifyPurchLines(PurchHeader);
                end;
            Database::"Sales Line":
                // Return Order
                begin
                    SalesLine.SetRange("Document Type", WhseRcptLine2."Source Subtype");
                    SalesLine.SetRange("Document No.", WhseRcptLine2."Source No.");
                    // BE-terna Fashion ...
                    SalesLine.LockTable();
                    // ... BE-terna Fashion
                    if SalesLine.Find('-') then
                        repeat
                            WhseRcptLine2.SetRange(WhseRcptLine2."Source Line No.", SalesLine."Line No.");
                            if WhseRcptLine2.FindFirst() then begin
                                OnAfterFindWhseRcptLineForSalesLine(WhseRcptLine2, SalesLine);
                                if WhseRcptLine2."Source Document" = WhseRcptLine2."Source Document"::"Sales Order" then begin
                                    ModifyLine := SalesLine."Qty. to Ship" <> -WhseRcptLine2."Qty. to Receive";
                                    if ModifyLine then
                                        SalesLine.Validate("Qty. to Ship", -WhseRcptLine2."Qty. to Receive");
                                end else begin
                                    ModifyLine := SalesLine."Return Qty. to Receive" <> WhseRcptLine2."Qty. to Receive";
                                    if ModifyLine then
                                        ValidateReturnQtyToReceiveOnSalesLine(SalesLine, WhseRcptLine2);
                                end;
                                CheckUpdateSalesLineBinCode(SalesLine, WhseRcptLine2, ModifyLine);
                                OnInitSourceDocumentLinesOnAfterSourceSalesLineFound(SalesLine, WhseRcptLine2, ModifyLine, WhseRcptHeader, WarehouseReceiptLine);
                            end else
                                ClearSalesLineQtyToShipReceive(SalesLine, WhseRcptLine2, ModifyLine);
                            OnBeforeSalesLineModify(SalesLine, WhseRcptLine2, ModifyLine);
                            if ModifyLine then
                                SalesLine.Modify();
                            OnInitSourceDocumentLinesOnAfterSalesLineModify(SalesLine, ModifyLine);
                        until SalesLine.Next() = 0;
                    OnInitSourceDocumentLinesOnAfterModifySalesLines(SalesHeader);
                end;
            Database::"Transfer Line":
                begin
                    TransLine.SetRange("Document No.", WhseRcptLine2."Source No.");
                    TransLine.SetRange("Derived From Line No.", 0);
                    // BE-terna Fashion ...
                    TransLine.LockTable();
                    // ... BE-terna Fashion
                    if TransLine.Find('-') then
                        repeat
                            WhseRcptLine2.SetRange(WhseRcptLine2."Source Line No.", TransLine."Line No.");
                            if WhseRcptLine2.FindFirst() then begin
                                OnAfterFindWhseRcptLineForTransLine(WhseRcptLine2, TransLine);
                                ModifyLine := TransLine."Qty. to Receive" <> WhseRcptLine2."Qty. to Receive";
                                if ModifyLine then
                                    ValidateQtyToReceiveOnTransferLine(TransLine, WhseRcptLine2);
                                if TransLine."Transfer-To Bin Code" <> WhseRcptLine2."Bin Code" then begin
                                    TransLine."Transfer-To Bin Code" := WhseRcptLine2."Bin Code";
                                    ModifyLine := true;
                                end;
                                OnInitSourceDocumentLinesOnAfterSourceTransLineFound(TransLine, WhseRcptLine2, ModifyLine);
                            end else begin
                                ModifyLine := TransLine."Qty. to Receive" <> 0;
                                if ModifyLine then
                                    TransLine.Validate("Qty. to Receive", 0);
                                OnInitSourceDocumentLinesOnAfterClearTransLineQtyToReceive(TransLine, WhseRcptLine2, ModifyLine);
                            end;
                            OnBeforeTransLineModify(TransLine, WhseRcptLine2, ModifyLine);
                            if ModifyLine then
                                TransLine.Modify();
                        until TransLine.Next() = 0;
                end;
            // BE-terna Fashion ...    
            Database::"BET FN Advice Line":
                begin
                    AdviceLine_LT.SetRange("Document No.", WhseRcptLine2."Source No.");
                    AdviceLine_LT.LockTable();
                    if AdviceLine_LT.Find('-') then
                        repeat
                            WhseRcptLine2.SetRange(WhseRcptLine2."Source Line No.", AdviceLine_LT."Line No.");
                            if WhseRcptLine2.FindFirst() then begin
                                if AdviceLine_LT."Qty. to Receive Total" <> WhseRcptLine2."Qty. to Receive" then begin
                                    AdviceLine_LT.Validate("Qty. to Receive Total", WhseRcptLine2."Qty. to Receive");
                                    ModifyLine := true;
                                end;
                                if AdviceLine_LT."Qty.to Receive Part QM" <> WhseRcptLine2."BET FN Quantity To Rc Part QM" then begin
                                    AdviceLine_LT.Validate("Qty.to Receive Part QM", WhseRcptLine2."BET FN Quantity To Rc Part QM");
                                    ModifyLine := true;
                                end;
                            end else begin
                                if AdviceLine_LT."Qty. to Receive Total" <> 0 then begin
                                    AdviceLine_LT.Validate("Qty. to Receive Total", 0);
                                    ModifyLine := true;
                                end;
                                if AdviceLine_LT."Qty.to Receive Part QM" <> 0 then begin
                                    AdviceLine_LT.Validate("Qty.to Receive Part QM", 0);
                                    ModifyLine := true;
                                end;
                            end;
                            if ModifyLine then
                                AdviceLine_LT.Modify();
                        until AdviceLine_LT.Next() = 0;
                end;
            // ... BE-terna Fashion
            else
                OnInitSourceDocumentLines(WhseRcptLine2);
        end;
        WhseRcptLine2.SetRange(WhseRcptLine2."Source Line No.");

        OnAfterInitSourceDocumentLines(WhseRcptLine2);
    end;

    local procedure ValidateQtyToReceiveOnPurchaseLine(var PurchaseLine: Record "Purchase Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateQtyToReceiveOnPurchaseLine(PurchaseLine, WarehouseReceiptLine, IsHandled);
        if IsHandled then
            exit;

        PurchaseLine.Validate("Qty. to Receive", WarehouseReceiptLine."Qty. to Receive")
    end;

    local procedure ValidateQtyToReceiveOnTransferLine(var TransferLine: Record "Transfer Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateQtyToReceiveOnTransferLine(TransferLine, WarehouseReceiptLine, IsHandled);
        if IsHandled then
            exit;

        TransferLine.Validate("Qty. to Receive", WarehouseReceiptLine."Qty. to Receive")
    end;

    local procedure ValidateReturnQtyToReceiveOnSalesLine(var SalesLine: Record "Sales Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeValidateReturnQtyToReceiveOnSalesLine(SalesLine, WarehouseReceiptLine, IsHandled);
        if IsHandled then
            exit;

        SalesLine.Validate("Return Qty. to Receive", WarehouseReceiptLine."Qty. to Receive");

    end;

    local procedure ClearSalesLineQtyToShipReceive(var SalesLine: Record "Sales Line"; WhseRcptLine2: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeClearSalesLineQtyToShipReceive(SalesLine, WhseRcptLine2, ModifyLine, IsHandled);
        if IsHandled then
            exit;

        if WhseRcptLine2."Source Document" = WhseRcptLine2."Source Document"::"Sales Order" then begin
            ModifyLine := SalesLine."Qty. to Ship" <> 0;
            if ModifyLine then
                SalesLine.Validate("Qty. to Ship", 0);
        end else begin
            ModifyLine := SalesLine."Return Qty. to Receive" <> 0;
            if ModifyLine then
                SalesLine.Validate("Return Qty. to Receive", 0);
        end;
    end;

    local procedure ClearPurchLineQtyToShipReceive(var PurchLine: Record "Purchase Line"; WhseRcptLine2: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeClearPurchLineQtyToShipReceive(PurchLine, WhseRcptLine2, ModifyLine, IsHandled);
        if IsHandled then
            exit;

        if WhseRcptLine2."Source Document" = WhseRcptLine2."Source Document"::"Purchase Order" then begin
            ModifyLine := PurchLine."Qty. to Receive" <> 0;
            if ModifyLine then
                PurchLine.Validate("Qty. to Receive", 0);
        end else begin
            ModifyLine := PurchLine."Return Qty. to Ship" <> 0;
            if ModifyLine then
                PurchLine.Validate("Return Qty. to Ship", 0);
        end;
    end;

    local procedure CheckUpdateSalesLineBinCode(var SalesLine: Record "Sales Line"; WhseRcptLine2: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckUpdateSalesLineBinCode(SalesLine, WhseRcptLine2, ModifyLine, IsHandled);
        if IsHandled then
            exit;

        if SalesLine."Bin Code" <> WhseRcptLine2."Bin Code" then begin
            SalesLine."Bin Code" := WhseRcptLine2."Bin Code";
            ModifyLine := true;
        end;
    end;

    local procedure PostSourceDocument(WarehouseReceiptLine: Record "Warehouse Receipt Line")
    var
        WhseSetup: Record "Warehouse Setup";
        // BE-terna Fashion ...
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        PurchPost: Codeunit "Purch.-Post";
        SalesPost: Codeunit "Sales-Post";
        TransferPostReceipt: Codeunit "TransferOrder-Post Receipt";
    // ... BE-terna Fashion 
    begin
        WhseSetup.Get();
        WhseRcptHeader.Get(WarehouseReceiptLine."No.");
        case WarehouseReceiptLine."Source Type" of
            Database::"Purchase Line":
                begin
                    if WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"Purchase Order" then
                        PurchHeader.Receive := true
                    else
                        PurchHeader.Ship := true;
                    PurchHeader.Invoice := false;

                    PurchPost.SetWhseRcptHeader(WhseRcptHeader);
                    case WhseSetup."Receipt Posting Policy" of
                        WhseSetup."Receipt Posting Policy"::"Posting errors are not processed":
                            PostPurchErrorsNotProcessed(PurchPost);
                        WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error":
                            PostSourcePurchDocument(PurchPost);
                    end;
                    OnPostSourceDocumentOnAfterPostPurchaseHeader(PurchHeader);
                    Clear(PurchPost);
                end;
            Database::"Sales Line":
                // Return Order
                begin
                    if WarehouseReceiptLine."Source Document" = WarehouseReceiptLine."Source Document"::"Sales Order" then
                        SalesHeader.Ship := true
                    else
                        SalesHeader.Receive := true;
                    SalesHeader.Invoice := false;

                    SalesPost.SetWhseRcptHeader(WhseRcptHeader);
                    case WhseSetup."Receipt Posting Policy" of
                        WhseSetup."Receipt Posting Policy"::"Posting errors are not processed":
                            PostSalesErrorsNotProcessed(SalesPost);
                        WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error":
                            PostSourceSalesDocument(SalesPost);
                    end;
                    OnPostSourceDocumentOnAfterPostSalesHeader(SalesHeader);
                    Clear(SalesPost);
                end;
            Database::"Transfer Line":
                begin
                    if HideValidationDialog then
                        TransferPostReceipt.SetHideValidationDialog(HideValidationDialog);
                    TransferPostReceipt.SetWhseRcptHeader(WhseRcptHeader);
                    case WhseSetup."Receipt Posting Policy" of
                        WhseSetup."Receipt Posting Policy"::"Posting errors are not processed":
                            PostTransferErrorsNotProcessed(TransferPostReceipt);
                        WhseSetup."Receipt Posting Policy"::"Stop and show the first posting error":
                            PostSourceTransferDocument(TransferPostReceipt);
                    end;
                    Clear(TransferPostReceipt);
                end;
            // BE-terna Fashion ...
            Database::"BET FN Advice Line":
                begin
                    AdviceMgt_LC.SetWhseReceiptHeader(WhseRcptHeader);
                    AdviceMgt_LC.PostReceiveTransfer(AdviceHeader_GT."No.");
                    if WhseRcptHeader."BET FN Finish Advice" then begin
                        AdviceHeader_GT.LockTable();
                        if AdviceHeader_GT.Get(AdviceHeader_GT."No.") then begin
                            Clear(AdviceMgt_LC);
                            AdviceMgt_LC.FinishAdvice(AdviceHeader_GT, false);
                        end;
                    end;
                    CounterSourceDocOK := CounterSourceDocOK + 1;
                    Clear(AdviceMgt_LC);
                end;
            // ... BE-terna Fashion
            else
                OnPostSourceDocument(WhseRcptHeader, WarehouseReceiptLine);
        end;

        OnAfterPostSourceDocument(WarehouseReceiptLine);
    end;

    local procedure PostPurchErrorsNotProcessed(var PurchPost: Codeunit "Purch.-Post")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostPurchErrorsNotProcessed(PurchPost, PurchHeader, CounterSourceDocOK, IsHandled);
        if IsHandled then
            exit;

        // BE-terna Fashion ...
        BETFNShowErrorForWhseSetup();
        PurchPost.SetSuppressCommit(true);
        // ... BE-terna Fashion 

        if PurchPost.Run(PurchHeader) then
            CounterSourceDocOK := CounterSourceDocOK + 1;
    end;

    local procedure PostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostSourcePurchDocument(PurchPost, PurchHeader, CounterSourceDocOK, IsHandled);
        if IsHandled then
            exit;

        // BE-terna Fashion ...
        PurchPost.SetSuppressCommit(true);
        // ... BE-terna Fashion 

        PurchPost.Run(PurchHeader);
        CounterSourceDocOK := CounterSourceDocOK + 1;
    end;

    local procedure PostSalesErrorsNotProcessed(var SalesPost: Codeunit "Sales-Post")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostSalesErrorsNotProcessed(SalesPost, SalesHeader, CounterSourceDocOK, IsHandled);
        if IsHandled then
            exit;

        // BE-terna Fashion ...
        BETFNShowErrorForWhseSetup();
        SalesPost.SetSuppressCommit(true);
        // ... BE-terna Fashion

        if SalesPost.Run(SalesHeader) then
            CounterSourceDocOK := CounterSourceDocOK + 1;
    end;

    local procedure PostSourceSalesDocument(var SalesPost: Codeunit "Sales-Post")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostSourceSalesDocument(SalesPost, SalesHeader, CounterSourceDocOK, IsHandled);
        if IsHandled then
            exit;

        // BE-terna Fashion ...
        SalesPost.SetSuppressCommit(true);
        // ... BE-terna Fashion

        SalesPost.Run(SalesHeader);
        CounterSourceDocOK := CounterSourceDocOK + 1;
    end;

    local procedure PostTransferErrorsNotProcessed(var TransferPostReceipt: Codeunit "TransferOrder-Post Receipt")
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostTransferErrorsNotProcessed(TransferPostReceipt, TransHeader, CounterSourceDocOK, IsHandled);
        if IsHandled then
            exit;

        // BE-terna Fashion ...
        BETFNShowErrorForWhseSetup();
        TransferPostReceipt.SetSuppressCommit(true);
        // ... BE-terna Fashion

        if TransferPostReceipt.Run(TransHeader) then
            CounterSourceDocOK := CounterSourceDocOK + 1;
    end;

    local procedure PostSourceTransferDocument(var TransferPostReceipt: Codeunit "TransferOrder-Post Receipt")
    var
        BETFNTransOrdPostRcptFct: Codeunit "BET FN Trans Ord Post Rcpt Fct";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostSourceTransferDocument(TransferPostReceipt, TransHeader, CounterSourceDocOK, IsHandled);
        if IsHandled then
            exit;

        Clear(BETFNTransOrdPostRcptFct);
        BETFNTransOrdPostRcptFct.CallTransOrdPostReceiptWithSupressedCommit(TransHeader);
        CounterSourceDocOK := CounterSourceDocOK + 1;
    end;

    procedure GetResultMessage()
    var
        MessageText: Text[250];
    begin
        MessageText := NoOfSourceDocsPostedMsg;
        if CounterPutAways > 0 then
            MessageText := MessageText + '\\' + NoOfPutAwayActCreatedMsg;

        OnGetResultMessageOnBeforeMessage(CounterPutAways, MessageText);
        Message(MessageText, CounterSourceDocOK, CounterSourceDocTotal, CounterPutAways);
    end;

    procedure GetFirstPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header") Result: Boolean
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetFirstPutAwayDocument(WhseActivHeader, Result, IsHandled, WhseRcptHeader);
        if IsHandled then
            exit(Result);

        exit(CreatePutAway.GetFirstPutAwayDocument(WhseActivHeader));
    end;

    procedure GetNextPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header") Result: Boolean
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetNextPutAwayDocument(WhseRcptHeader, WhseActivHeader, Result, IsHandled);
        if IsHandled then
            exit(Result);

        exit(CreatePutAway.GetNextPutAwayDocument(WhseActivHeader));
    end;

    local procedure CreatePutAwayDoc(WarehouseShipmentLine: Record "Warehouse Receipt Header")
    var
        PostedWhseRcptLine: Record "Posted Whse. Receipt Line";
        TempPostedWhseRcptLine: Record "Posted Whse. Receipt Line" temporary;
        TempPostedWhseRcptLine2: Record "Posted Whse. Receipt Line" temporary;
        WhseActivHeader: Record "Warehouse Activity Header";
        WhseWkshLine: Record "Whse. Worksheet Line";
        WhseSourceCreateDocument: Report "Whse.-Source - Create Document";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        IsHandled: Boolean;
        RemQtyToHandleBase: Decimal;
    begin
        OnBeforeCreatePutAwayDocProcedure(PostedWhseRcptLine);

        PostedWhseRcptLine.SetRange("No.", WarehouseShipmentLine."Receiving No.");
        if not PostedWhseRcptLine.Find('-') then
            exit;

        repeat
            RemQtyToHandleBase := PostedWhseRcptLine."Qty. (Base)";
            IsHandled := false;
            OnBeforeCreatePutAwayDoc(WarehouseShipmentLine, PostedWhseRcptLine, IsHandled);
            if not IsHandled then begin
                CreatePutAway.SetValues('', "Whse. Activity Sorting Method"::None, false, false);
                CreatePutAway.SetCrossDockValues(true);

                OnCreatePutAwayDocOnBeforeItemTrackingMgtGetWhseItemTrkgSetup(ItemTrackingMgt);
                if ItemTrackingMgt.GetWhseItemTrkgSetup(PostedWhseRcptLine."Item No.") then
                    ItemTrackingMgt.InitItemTrackingForTempWhseWorksheetLine(
                      WhseWkshLine."Whse. Document Type"::Receipt,
                      PostedWhseRcptLine."No.", PostedWhseRcptLine."Line No.",
                      PostedWhseRcptLine."Source Type", PostedWhseRcptLine."Source Subtype",
                      PostedWhseRcptLine."Source No.", PostedWhseRcptLine."Source Line No.", 0);

                ItemTrackingMgt.SplitPostedWhseRcptLine(PostedWhseRcptLine, TempPostedWhseRcptLine);

                TempPostedWhseRcptLine.Reset();
                if TempPostedWhseRcptLine.Find('-') then
                    repeat
                        TempPostedWhseRcptLine2 := TempPostedWhseRcptLine;
                        TempPostedWhseRcptLine2."Line No." := PostedWhseRcptLine."Line No.";
                        WhseSourceCreateDocument.SetQuantity(TempPostedWhseRcptLine2, Database::"Posted Whse. Receipt Line", RemQtyToHandleBase);
                        OnCreatePutAwayDocOnBeforeCreatePutAwayRun(TempPostedWhseRcptLine2, CreatePutAway);
                        CreatePutAway.Run(TempPostedWhseRcptLine2);
                    until TempPostedWhseRcptLine.Next() = 0;
            end;
        until PostedWhseRcptLine.Next() = 0;

        if GetFirstPutAwayDocument(WhseActivHeader) then
            repeat
                CreatePutAway.DeleteBlankBinContent(WhseActivHeader);
                OnAfterCreatePutAwayDeleteBlankBinContent(WhseActivHeader);
                CounterPutAways := CounterPutAways + 1;
            until not GetNextPutAwayDocument(WhseActivHeader);

        OnAfterCreatePutAwayDoc(WarehouseShipmentLine, CounterPutAways);
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode <> Location.Code then
            if not Location.Get(LocationCode) then;
    end;

    procedure SetHideValidationDialog(NewHideValidationDialog: Boolean)
    begin
        HideValidationDialog := NewHideValidationDialog;
    end;

    local procedure GetItemUnitOfMeasure2(ItemNo: Code[20]; UOMCode: Code[10])
    begin
        if (ItemUnitOfMeasure."Item No." <> ItemNo) or
           (ItemUnitOfMeasure.Code <> UOMCode)
        then
            if not ItemUnitOfMeasure.Get(ItemNo, UOMCode) then
                ItemUnitOfMeasure.Init();
    end;

    procedure SetItemEntryRelation(PostedWhseRcptHeader: Record "Posted Whse. Receipt Header"; PostedWhseRcptLine: Record "Posted Whse. Receipt Line"; var ItemEntryRelation: Record "Item Entry Relation")
    begin
        if ItemEntryRelation.Find('-') then begin
            TempWhseItemEntryRelation.DeleteAll();
            repeat
                TempWhseItemEntryRelation.Init();
                TempWhseItemEntryRelation.TransferFields(ItemEntryRelation);
                TempWhseItemEntryRelation.SetSource(
                  Database::"Posted Whse. Receipt Line", 0, PostedWhseRcptHeader."No.", PostedWhseRcptLine."Line No.");
                TempWhseItemEntryRelation.Insert();
            until ItemEntryRelation.Next() = 0;
            ItemEntryRelationCreated := true;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetResultMessageOnBeforeMessage(var CounterPutAways: Integer; var MessageText: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterRun(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRun(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseRcptLine(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseRcptLineForPurchLine(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseRcptLineForSalesLine(var WhseRcptLine: Record "Warehouse Receipt Line"; SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFindWhseRcptLineForTransLine(var WhseRcptLine: Record "Warehouse Receipt Line"; TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostWhseJnlLine(var PostedWhseReceiptHeader: Record "Posted Whse. Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckWhseRcptLines(var WhseRcptHeader: Record "Warehouse Receipt Header"; var WhseRcptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePurchLineModify(var PurchaseLine: Record "Purchase Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineModify(var SalesLine: Record "Sales Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeTransLineModify(var TransferLine: Record "Transfer Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnBeforeWhseRcptHeaderModify(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeader(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeClearPurchLineQtyToShipReceive(var PurchLine: Record "Purchase Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckUnitOfMeasureCode(WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterWhseRcptHeaderModify(WhseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceDocument(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; HideValidationDialog: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterPostSourceDocuments(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostSourceDocument(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterSetPutAwayRequired(WhseRcptHeader: Record "Warehouse Receipt Header"; var PutAwayRequired: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCode(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocument(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeTransHeaderModify(var TransferHeader: Record "Transfer Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeSalesHeaderModify(var SalesHeader: Record "Sales Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforePurchHeaderModify(var PurchaseHeader: Record "Purchase Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforePurchHeaderReopen(var PurchaseHeader: Record "Purchase Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitSourceDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterSourceSalesLineFound(var SalesLine: Record "Sales Line"; WhseRcptLine: Record "Warehouse Receipt Line"; ModifyLine: Boolean; WhseRcptHeader: Record "Warehouse Receipt Header"; OldWhseRcptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterSourceTransLineFound(var TransferLine: Record "Transfer Line"; WhseRcptLine: Record "Warehouse Receipt Line"; ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckUpdateSalesLineBinCode(var SalesLine: Record "Sales Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostPurchErrorsNotProcessed(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnAfterPostPurchaseHeader(PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetFirstPutAwayDocument(var WhseActivHeader: Record "Warehouse Activity Header"; var Result: Boolean; var IsHandled: Boolean; var WhseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetNextPutAwayDocument(var WhseReceiptHeader: Record "Warehouse Receipt Header"; var WhseActivHeader: Record "Warehouse Activity Header"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePutAwayDoc(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePutAwayDocOnBeforeCreatePutAwayRun(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; var CreatePutAway: Codeunit "Create Put-away")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePutAwayDeleteBlankBinContent(var WarehouseActivityHeader: Record "Warehouse Activity Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatePutAwayDoc(var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var CounterPutAways: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterSalesLineModify(var SalesLine: Record "Sales Line"; ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterWhseRcptLineSetFilters(var WarehouseReceiptLine: Record "Warehouse Receipt Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckWhseRqstDocumentStatus(WhseRqst: Record "Warehouse Request"; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; SalesHeader: Record "Sales Header"; PurchHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterGetWhseRcptHeader(var WarehouseReceiptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCodeOnAfterCalcShouldCreatePutAway(WhseRcptHeader: Record "Warehouse Receipt Header"; Location: Record Location; PutAwayRequired: Boolean; SuppressCommit: Boolean; HideValidationDialog: Boolean; var ShouldCreatePutAway: Boolean; var CounterPutAways: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetSourceDocumentOnElseCase(var SourceHeader: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSalesErrorsNotProcessed(var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceSalesDocument(var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostTransferErrorsNotProcessed(var TransferPostReceipt: Codeunit "TransferOrder-Post Receipt"; var TransHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostSourceTransferDocument(var TransferPostReceipt: Codeunit "TransferOrder-Post Receipt"; var TransHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetSourceDocument(SourceHeader: Variant)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterSourcePurchLineFound(var PurchaseLine: Record "Purchase Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; WhseRcptHeader: Record "Warehouse Receipt Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostSourceDocumentOnAfterPostSalesHeader(SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateQtyToReceiveOnTransferLine(var TransferLine: Record "Transfer Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateReturnQtyToReceiveOnSalesLine(var SalesLine: Record "Sales Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeClearSalesLineQtyToShipReceive(var SalesLine: Record "Sales Line"; WhseRcptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterPurchLineModify(var PurchaseLine: Record "Purchase Line"; ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterModifyPurchLines(PurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateQtyToReceiveOnPurchaseLine(var PurchaseLine: Record "Purchase Line"; WarehouseReceiptLine: Record "Warehouse Receipt Line"; var IsHandled: Boolean)
    begin
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePutAwayDocProcedure(var PostedWhseReceiptLine: Record "Posted Whse. Receipt Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePutAwayDocOnBeforeItemTrackingMgtGetWhseItemTrkgSetup(var ItemTrackingMgt: Codeunit "Item Tracking Management")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentOnBeforePurchHeaderInit(var PurchaseHeader: Record "Purchase Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnAfterPurchHeaderModify(var PurchaseHeader: Record "Purchase Header"; WhseReceiptLine: Record "Warehouse Receipt Line"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentOnBeforeSalesHeaderInit(var SalesHeader: Record "Sales Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnAfterSalesHeaderModify(var SalesHeader: Record "Sales Header"; WhseReceiptLine: Record "Warehouse Receipt Line"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterClearTransLineQtyToReceive(var TransferLine: Record "Transfer Line"; var WhseReceiptLine: Record "Warehouse Receipt Line"; var ModifyLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentLinesOnAfterModifySalesLines(SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentOnBeforeTransferHeaderInit(var TransferHeader: Record "Transfer Header"; var WarehouseReceiptHeader: Record "Warehouse Receipt Header"; var WarehouseReceiptLine: Record "Warehouse Receipt Line"; var ModifyHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitSourceDocumentHeaderOnAfterTransHeaderModify(var TransferHeader: Record "Transfer Header"; WhseReceiptLine: Record "Warehouse Receipt Line"; var ModifyHeader: Boolean)
    begin
    end;

    #region BE-terna Fashion

    procedure SetCreateInvoice_FN(CreateInvoice_P: Boolean)
    begin
        CreateInvoice_G := CreateInvoice_P;
    end;

    procedure BETFNCreateInvoiceFromPstdWhseRcpt(PostedWhseRcptHeader_PT: Record "Posted Whse. Receipt Header"; OpenForm_P: Boolean)
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        TempPurchRcptHeader_LTT: Record "Purch. Rcpt. Header" temporary;
        PurchRcptLine_LT: Record "Purch. Rcpt. Line";
        PurchaseHeader_LT: Record "Purchase Header";
        SourcePurchaseHeader_LT: Record "Purchase Header";
        TempPurchaseHeaderCreated_LTT: Record "Purchase Header" temporary;
        PurchGetReceipt_LC: Codeunit "Purch.-Get Receipt";
        PurchaseInvoices_LP: Page "Purchase Invoices";
    begin
        // Einkaufsrechnung erstellen
        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseRcptHeader_PT."No.");
        PostedWhseReceiptLine_LT.SetRange("Posted Source Document", PostedWhseReceiptLine_LT."Posted Source Document"::"Posted Receipt");
        if PostedWhseReceiptLine_LT.Find('-') then
            repeat
                if not TempPurchRcptHeader_LTT.Get(PostedWhseReceiptLine_LT."Posted Source No.") then begin
                    TempPurchRcptHeader_LTT.Init();
                    TempPurchRcptHeader_LTT."No." := PostedWhseReceiptLine_LT."Posted Source No.";
                    TempPurchRcptHeader_LTT.Insert();
                    // WE kann verschiedene Zahlung an Kreditoren haben
                    // WE kann unterschiedliche Zahlungbedingungen haben
                    SourcePurchaseHeader_LT.Get(SourcePurchaseHeader_LT."Document Type"::Order, PostedWhseReceiptLine_LT."Source No.");

                    TempPurchaseHeaderCreated_LTT.Reset();
                    TempPurchaseHeaderCreated_LTT.SetRange("Document Type", TempPurchaseHeaderCreated_LTT."Document Type"::Invoice);
                    TempPurchaseHeaderCreated_LTT.SetRange("Pay-to Vendor No.", SourcePurchaseHeader_LT."Pay-to Vendor No.");
                    TempPurchaseHeaderCreated_LTT.SetRange("Payment Terms Code", SourcePurchaseHeader_LT."Payment Terms Code");
                    TempPurchaseHeaderCreated_LTT.SetRange("Payment Method Code", SourcePurchaseHeader_LT."Payment Method Code");
                    if not TempPurchaseHeaderCreated_LTT.FindFirst() then begin
                        Clear(PurchaseHeader_LT);
                        PurchaseHeader_LT.Init();
                        PurchaseHeader_LT."No." := '';
                        PurchaseHeader_LT."Document Type" := PurchaseHeader_LT."Document Type"::Invoice;
                        PurchaseHeader_LT.Insert(true);

                        PurchaseHeader_LT.TransferFields(SourcePurchaseHeader_LT, false);

                        PurchaseHeader_LT.Status := PurchaseHeader_LT.Status::Open;
                        PurchaseHeader_LT."Document Date" := WorkDate();
                        PurchaseHeader_LT."Posting Date" := WorkDate();
                        PurchaseHeader_LT.Validate("Buy-from Vendor No.", SourcePurchaseHeader_LT."Buy-from Vendor No.");

                        if PurchaseHeader_LT."Pay-to Vendor No." <> SourcePurchaseHeader_LT."Pay-to Vendor No." then
                            PurchaseHeader_LT.Validate("Pay-to Vendor No.", SourcePurchaseHeader_LT."Pay-to Vendor No.");

                        if PurchaseHeader_LT."Currency Code" <> SourcePurchaseHeader_LT."Currency Code" then
                            PurchaseHeader_LT.Validate("Currency Code", SourcePurchaseHeader_LT."Currency Code");

                        PurchaseHeader_LT.Validate("Payment Terms Code", SourcePurchaseHeader_LT."Payment Terms Code");
                        PurchaseHeader_LT.Validate("Payment Method Code", SourcePurchaseHeader_LT."Payment Method Code");

                        PurchaseHeader_LT."Ship-to Code" := SourcePurchaseHeader_LT."Ship-to Code";
                        PurchaseHeader_LT."Ship-to Name" := SourcePurchaseHeader_LT."Ship-to Name";
                        PurchaseHeader_LT."Ship-to Name 2" := SourcePurchaseHeader_LT."Ship-to Name 2";
                        PurchaseHeader_LT."Ship-to Address" := SourcePurchaseHeader_LT."Ship-to Address";
                        PurchaseHeader_LT."Ship-to Address 2" := SourcePurchaseHeader_LT."Ship-to Address 2";
                        PurchaseHeader_LT."Ship-to City" := SourcePurchaseHeader_LT."Ship-to City";
                        PurchaseHeader_LT."Ship-to Contact" := SourcePurchaseHeader_LT."Ship-to Contact";
                        PurchaseHeader_LT."Ship-to Post Code" := SourcePurchaseHeader_LT."Ship-to Post Code";
                        PurchaseHeader_LT."Ship-to County" := SourcePurchaseHeader_LT."Ship-to County";
                        PurchaseHeader_LT."Ship-to Country/Region Code" := SourcePurchaseHeader_LT."Ship-to Country/Region Code";
                        PurchaseHeader_LT."Sell-to Customer No." := SourcePurchaseHeader_LT."Sell-to Customer No.";

                        PurchaseHeader_LT."Pay-to Name" := SourcePurchaseHeader_LT."Pay-to Name";
                        PurchaseHeader_LT."Pay-to Name 2" := SourcePurchaseHeader_LT."Pay-to Name 2";
                        PurchaseHeader_LT."Pay-to Address" := SourcePurchaseHeader_LT."Pay-to Address";
                        PurchaseHeader_LT."Pay-to Address 2" := SourcePurchaseHeader_LT."Pay-to Address 2";
                        PurchaseHeader_LT."Pay-to City" := SourcePurchaseHeader_LT."Pay-to City";
                        PurchaseHeader_LT."Pay-to Contact" := SourcePurchaseHeader_LT."Pay-to Contact";
                        PurchaseHeader_LT."Pay-to Post Code" := SourcePurchaseHeader_LT."Pay-to Post Code";
                        PurchaseHeader_LT."Pay-to County" := SourcePurchaseHeader_LT."Pay-to County";
                        PurchaseHeader_LT."Pay-to Country/Region Code" := SourcePurchaseHeader_LT."Pay-to Country/Region Code";

                        PurchaseHeader_LT."Buy-from Vendor Name" := SourcePurchaseHeader_LT."Buy-from Vendor Name";
                        PurchaseHeader_LT."Buy-from Vendor Name 2" := SourcePurchaseHeader_LT."Buy-from Vendor Name 2";
                        PurchaseHeader_LT."Buy-from Address" := SourcePurchaseHeader_LT."Buy-from Address";
                        PurchaseHeader_LT."Buy-from Address 2" := SourcePurchaseHeader_LT."Buy-from Address 2";
                        PurchaseHeader_LT."Buy-from City" := SourcePurchaseHeader_LT."Buy-from City";
                        PurchaseHeader_LT."Buy-from Contact" := SourcePurchaseHeader_LT."Buy-from Contact";
                        PurchaseHeader_LT."Buy-from Post Code" := SourcePurchaseHeader_LT."Buy-from Post Code";
                        PurchaseHeader_LT."Buy-from County" := SourcePurchaseHeader_LT."Buy-from County";
                        PurchaseHeader_LT."Buy-from Country/Region Code" := SourcePurchaseHeader_LT."Buy-from Country/Region Code";

                        if SourcePurchaseHeader_LT."BET FN Value Date Days" <> 0 then
                            PurchaseHeader_LT.Validate("BET FN Value Date Days", SourcePurchaseHeader_LT."BET FN Value Date Days");

                        PurchaseHeader_LT."BET FN Shipping Agent Code" := SourcePurchaseHeader_LT."BET FN Shipping Agent Code";
                        PurchaseHeader_LT."BET FN Shipping Agt Serv Code" := SourcePurchaseHeader_LT."BET FN Shipping Agt Serv Code";
                        PurchaseHeader_LT."Shipment Method Code" := SourcePurchaseHeader_LT."Shipment Method Code";
                        PurchaseHeader_LT."BET FN Order Season" := SourcePurchaseHeader_LT."BET FN Order Season";
                        PurchaseHeader_LT."BET FN Order Type Variable" := SourcePurchaseHeader_LT."BET FN Order Type Variable";

                        PurchaseHeader_LT."Vendor Invoice No." := PostedWhseRcptHeader_PT."BET FN Vendor Invoice No";
                        PurchaseHeader_LT."BET FN Warehouse Receipt No" := PostedWhseRcptHeader_PT."Whse. Receipt No.";

                        PurchaseHeader_LT.Validate("Shortcut Dimension 1 Code", SourcePurchaseHeader_LT."Shortcut Dimension 1 Code");
                        PurchaseHeader_LT.Validate("Shortcut Dimension 2 Code", SourcePurchaseHeader_LT."Shortcut Dimension 2 Code");
                        PurchaseHeader_LT.Validate("Posting Date", WorkDate());

                        PurchaseHeader_LT.Modify();

                        TempPurchaseHeaderCreated_LTT.Init();
                        TempPurchaseHeaderCreated_LTT.TransferFields(PurchaseHeader_LT);
                        TempPurchaseHeaderCreated_LTT.Insert();
                    end else
                        PurchaseHeader_LT.Get(TempPurchaseHeaderCreated_LTT."Document Type", TempPurchaseHeaderCreated_LTT."No.");

                    PurchRcptLine_LT.Reset();
                    PurchRcptLine_LT.SetRange("Document No.", PostedWhseReceiptLine_LT."Posted Source No.");
                    PurchRcptLine_LT.SetRange("Pay-to Vendor No.", PurchaseHeader_LT."Pay-to Vendor No.");
                    PurchRcptLine_LT.SetRange("BET FN Complete In Invoice", false);
                    PurchRcptLine_LT.SetRange("Currency Code", PurchaseHeader_LT."Currency Code");
                    if not PurchRcptLine_LT.IsEmpty() then begin
                        PurchGetReceipt_LC.SetPurchHeader(PurchaseHeader_LT);
                        PurchGetReceipt_LC.CreateInvLines(PurchRcptLine_LT);
                    end;
                end;
            until PostedWhseReceiptLine_LT.Next() = 0;

        if OpenForm_P then begin
            Clear(PurchaseHeader_LT);
            PurchaseHeader_LT.SetRange("Document Type", PurchaseHeader_LT."Document Type"::Invoice);
            PurchaseHeader_LT.SetRange("BET FN Warehouse Receipt No", PostedWhseRcptHeader_PT."Whse. Receipt No.");
            PurchaseInvoices_LP.SetTableView(PurchaseHeader_LT);
            PurchaseInvoices_LP.Run();
        end;
    end;

    /// <summary>
    /// "Gezählte Menge Anteil QS" muss 0 sein, wenn Avis errichtet werden soll.
    /// [quality-check] [advice]
    /// </summary>
    /// <param name="WhsRecHeader_PT"></param>
    procedure BETFNCheckQty2Quality(WhsRecHeader_PT: Record "Warehouse Receipt Header")
    var
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        MustBeZeroInAllLinesErr: Label '''%1'' must be 0 in all lines if an advice should be created.', Comment = '%1';
    begin
        if not WhsRecHeader_PT."BET FN Create Advice" then
            exit;

        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecHeader_PT."No.");
        WhsRecLine_LT.SetFilter("BET FN Quantity To Rc Part QM", '<>%1', 0);
        if not WhsRecLine_LT.IsEmpty() then
            Error(MustBeZeroInAllLinesErr, WhsRecLine_LT.FieldCaption("BET FN Quantity To Rc Part QM"));
    end;

    /// <summary>
    /// Umlagerung QS für Bestellungen und Avise
    /// [quality-check] [advice]
    /// </summary>
    /// <param name="PostedWhsRecNo_P"></param>
    procedure BETFNTransfer2Quality(PostedWhsRecNo_P: Code[20])
    var
        TempAdviceHeader_LTT: Record "BET FN Advice Header" temporary;
        AdviceLine_LT: Record "BET FN Advice Line";
        TempAdviceLine_LTT: Record "BET FN Advice Line" temporary;
        ItemJnlLine_LT: Record "Item Journal Line";
        PostedWhsRecHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhsRecLine_LT: Record "Posted Whse. Receipt Line";
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        Dialog_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        PostTransferQmLbl: Label 'Post transfer QM/2.Quality @1@@@@@@@@@@@@@';
    begin
        PostedWhsRecHeader_LT.Get(PostedWhsRecNo_P);
        if PostedWhsRecHeader_LT."BET FN Create Advice" then
            exit;

        PostedWhsRecLine_LT.Reset();
        PostedWhsRecLine_LT.SetRange("No.", PostedWhsRecHeader_LT."No.");
        PostedWhsRecLine_LT.SetFilter("BET FN Quantity To Rc Part QM", '>%1', 0);
        PostedWhsRecLine_LT.SetFilter("Source Type", '%1|%2', Database::"Purchase Line", Database::"BET FN Advice Line");
        if PostedWhsRecLine_LT.Find('-') then begin
            Dialog_L.Open(PostTransferQmLbl);
            Count_L := PostedWhsRecLine_LT.Count();
            repeat
                Index_L := Index_L + 1;
                Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                Clear(TempAdviceHeader_LTT);
                Clear(TempAdviceLine_LTT);

                TempAdviceHeader_LTT."Target Location Code" := PostedWhsRecLine_LT."Location Code";

                TempAdviceLine_LTT."Document No." := PostedWhsRecLine_LT."No.";
                TempAdviceLine_LTT."Item No." := PostedWhsRecLine_LT."Item No.";
                TempAdviceLine_LTT."Variant Code" := PostedWhsRecLine_LT."Variant Code";
                TempAdviceLine_LTT."Qty.to Receive Part QM" := PostedWhsRecLine_LT."BET FN Quantity To Rc Part QM";
                TempAdviceLine_LTT."Line No." := PostedWhsRecLine_LT."Line No.";
                TempAdviceLine_LTT."Origin Order No." := PostedWhsRecLine_LT."BET FN Order No";

                Clear(AdviceMgt_LC);
                Clear(ItemJnlLine_LT);
                AdviceMgt_LC.CreateItemJnlLineTransferQM(TempAdviceHeader_LTT,
                                                            TempAdviceLine_LTT,
                                                            ItemJnlLine_LT,
                                                            TempAdviceLine_LTT."Document No.");
                Clear(ItemJnlPostLine_LC);
                ItemJnlPostLine_LC.Run(ItemJnlLine_LT);

                if PostedWhsRecLine_LT."Source Type" = Database::"BET FN Advice Line" then begin
                    AdviceLine_LT.LockTable();
                    if AdviceLine_LT.Get(PostedWhsRecLine_LT."Source No.", PostedWhsRecLine_LT."Source Line No.") then begin
                        AdviceLine_LT."Qty. Received Part QM" := AdviceLine_LT."Qty. Received Part QM" +
                                                                        PostedWhsRecLine_LT."BET FN Quantity To Rc Part QM";
                        AdviceLine_LT."Qty.to Receive Part QM" := 0;
                        AdviceLine_LT.Modify();
                    end;
                end;
            until PostedWhsRecLine_LT.Next() = 0;
            Dialog_L.Close();
        end;
    end;

    /// <summary>
    /// QS-Beleg erstellen
    /// [quality-check]
    /// </summary>
    /// <param name="PostedWhsRecNo_P"></param>
    local procedure BETFNCreateQSDocument(PostedWhsRecNo_P: Code[20])
    var
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
    begin
        if not PostedWhseReceiptHeader_LT.Get(PostedWhsRecNo_P) then
            exit;

        Clear(WhseReceiptQualityMgt_LC);
        WhseReceiptQualityMgt_LC.CreateQualityCheckDocumentFromPostedWhseReceipt(PostedWhseReceiptHeader_LT);
    end;

    /// <summary>
    /// Option wird durch FN nicht unterstützt
    /// </summary>
    local procedure BETFNShowErrorForWhseSetup()
    var
        BETFNWhsePostRcptFuncs: Codeunit "BET FN Whse Post Rcpt Funcs";
    begin
        BETFNWhsePostRcptFuncs.BETFNShowErrorForWhseSetup();
    end;

    /// <summary>
    /// Fashion Prüfungen vor Buchung.
    /// </summary>
    local procedure BETFNFashionChecks()
    var
        BETFNLabelPrintJobMgt: Codeunit "BET FN Label Print Job Mgt";
        CannotBeErr: Label 'cannot be %1', Comment = '%1';
    begin
        // [quality-check] [advice]
        BETFNCheckQty2Quality(WhseRcptHeader);

        if WhseRcptHeader."BET FN Source Type" = Database::"Purchase Line" then  // BEDAV TK 09.07.2015 Ticket 469
            WhseRcptHeader.TestField("Vendor Shipment No.");

        if CreateInvoice_G then
            WhseRcptHeader.TestField("BET FN Vendor Invoice No");

        // [advice]
        if WhseRcptHeader."BET FN Source Type" = Database::"BET FN Advice Line" then begin
            WhseRcptHeader.TestField("BET FN Create Advice", false);
            if CreateInvoice_G then
                WhseRcptHeader.FieldError("BET FN Source Type", StrSubstNo(CannotBeErr, Database::"BET FN Advice Line"));
        end else
            WhseRcptHeader.TestField("BET FN Finish Advice", false);

        if WhseRcptHeader."BET FN Create Advice" then
            WhseRcptHeader.TestField("BET FN Expected Receipt Date");

        // [label-print-job] Prüfen, ob Etikettendruckauftrag erstellt wurde
        BETFNLabelPrintJobMgt.BETFNCheckPrintJobWhsReceipt(WhseRcptHeader);
    end;

    /// <summary>
    /// Fashion Funktionen nach Buchung
    /// </summary>
    local procedure BETFNProcessAfterPosting()
    var
        PostedWhseRcptHeader_LT: Record "Posted Whse. Receipt Header";
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // Nachgelagerte Lagerplatzpostenbuchung
        BETFNRegisterWhseJnlLines();
        if WhseRcptHeader."Receiving No." <> '' then
            PostedWhseRcptHeader_LT.Get(WhseRcptHeader."Receiving No.")
        else
            PostedWhseRcptHeader_LT.Get(WhseRcptHeader."Last Receiving No.");

        // Einkaufsrechnung erstellen
        if CreateInvoice_G then
            BETFNCreateInvoiceFromPstdWhseRcpt(PostedWhseRcptHeader_LT, GuiAllowed());

        // [advice]
        if WhseRcptHeader."BET FN Create Advice" then
            AdviceMgt_LC.CreateAdvDocFromPostedWhseRcpt(PostedWhseRcptHeader_LT."No.");

        // [quality-check] Umlagerung QS für Bestellungen und Avise
        BETFNTransfer2Quality(PostedWhseRcptHeader_LT."No.");
        BETFNCreateQSDocument(PostedWhseRcptHeader_LT."No.");//BEDAV SF 27.05.16

        // [intercompany]
        if WhseRcptHeader."BET FN Crtd Frm ICInbx Transac" then
            ICPostingMgt_LC.CheckIfInvoicesToUnpark(PostedWhseRcptHeader_LT);

        // [advice] Avis automatisch abschließen
        AdviceMgt_LC.FinishAdviceAfterPostingWhsReceipt(PostedWhseRcptHeader_LT);
    end;

    /// <summary>
    /// Nachgelagerte Lagerplatzpostenbuchung: Buffer leeren vor WA Buchung
    /// </summary>
    local procedure BETFNClearWhseJnlBuffer()
    var
        WarehouseJournalLineBuffer_LC: Codeunit "BET FN Warehouse Jnl Ln Buf";
    begin
        WarehouseJournalLineBuffer_LC.ClearBuffer();
    end;

    /// <summary>
    /// Nachgelagerte Lagerplatzpostenbuchung: Whse Jnl Line registrieren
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

    #endregion BE-terna Fashion
}

