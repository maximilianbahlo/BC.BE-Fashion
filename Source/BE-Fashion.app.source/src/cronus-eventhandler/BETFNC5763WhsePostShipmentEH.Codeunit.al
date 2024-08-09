/// <summary>
/// Codeunit contains event subscribers for codeunit 5763 "Whse.-Post Shipment".
/// Modules: [warehouse-shipment] [fashion-documents] [value-added-services]
/// </summary>
codeunit 5407868 "BET FN C5763WhsePostShipmentEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostWhseJnlLine, '', false, false)]
    local procedure OnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; var IsHandled: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // Handler that decides if the whse entries will be posted.
        BETFNWhsePostShptFuncs.CheckIfPostWhseJnlLine(PostedWhseShipmentLine, TempTrackingSpecification, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforeDeleteUpdateWhseShptLine, '', false, false)]
    local procedure OnBeforeDeleteUpdateWhseShptLine_FN(WhseShptLine: Record "Warehouse Shipment Line"; var DeleteWhseShptLine: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Delete warehouse shipment line after posting.
        BETFNWhsePostShptFuncs.SetDeleteWhseShptLine(WhseShptLine, DeleteWhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostUpdateWhseShptLineModify, '', false, false)]
    local procedure OnBeforePostUpdateWhseShptLineModify_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields from sales line.
        BETFNWhsePostShptFuncs.FillWhseShpmtLineFields(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader, '', false, false)]
    local procedure OnPostUpdateWhseDocumentsOnBeforeUpdateWhseShptHeader_FN(var WhseShptHeaderParam: Record "Warehouse Shipment Header")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Delete warehouse shipment lines (optional keine WE-Teillieferungen).
        BETFNWhsePostShptFuncs.DeleteWhseShptLines(WhseShptHeaderParam);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert, '', false, false)]
    local procedure OnCreatePostedShptLineOnBeforePostedWhseShptLineInsert_FN(var PostedWhseShptLine: Record "Posted Whse. Shipment Line"; WhseShptLine: Record "Warehouse Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields.
        BETFNWhsePostShptFuncs.FillFNFieldsInPostedWhseShptLine(PostedWhseShptLine, WhseShptLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnCreatePostedShptLineOnBeforePostWhseJnlLine, '', false, false)]
    local procedure OnCreatePostedShptLineOnBeforePostWhseJnlLine_FN(var PostedWhseShipmentLine: Record "Posted Whse. Shipment Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary; WarehouseShipmentLine: Record "Warehouse Shipment Line")
    var
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt_LC.VASWhseShptLine2PostedWhseShptLine(WarehouseShipmentLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterCreateWhseJnlLine, '', false, false)]
    local procedure OnAfterCreateWhseJnlLine_FN(var WarehouseJournalLine: Record "Warehouse Journal Line"; PostedWhseShipmentLine: Record "Posted Whse. Shipment Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [warehouse-shipment] Fill FN fields.
        BETFNWhsePostShptFuncs.FillFNFieldsOnWarehouseJournalLine(WarehouseJournalLine, PostedWhseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostedWhseShptHeaderInsert, '', false, false)]
    local procedure OnBeforePostedWhseShptHeaderInsert_FN(var PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        // [cronus-object-functions]Fill fashion fields inPosted Whse. Ship. Header CreatePostedShptHeader()
        BETFNWhsePostShptFuncs.FillFNFieldsInCreatePostedShptHeader(PostedWhseShipmentHeader, WarehouseShipmentHeader);

        // [fashion-documents] Externe Dokumente kopieren.
        BETFNFashionDocumentMgt.CopyDocumentsEx(Database::"Warehouse Shipment Header",
            WarehouseShipmentHeader.SystemId,
            Database::"Posted Whse. Shipment Header",
            PostedWhseShipmentHeader.SystemId,
            false
        );
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterCreatePostedShptHeader, '', false, false)]
    local procedure OnAfterCreatePostedShptHeader_FN(var PostedWhseShptHeader: Record "Posted Whse. Shipment Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header");
    var
        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
        BETFNValueAddedServMgt_LC: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        // [value-added-services]
        BETFNValueAddedServMgt_LC.VASWhseShptHeader2PostedWhseShptHeader(WarehouseShipmentHeader, PostedWhseShptHeader);

        // [multi-channel]
        BETFNMultiChannelMgt.SendMailInhouseCollection(PostedWhseShptHeader, false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforeRun, '', false, false)]
    local procedure OnBeforeRun_FN(var WarehouseShipmentLine: Record "Warehouse Shipment Line");
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNWarehouseJnlLnBuf: Codeunit "BET FN Warehouse Jnl Ln Buf";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            // [fn-core] Show error if cronus posting codeunit is used.
            BETFNWhsePostShptFuncs.ShowErrorForWrongPostingCodeunit()
        else begin
            // check manual event handler for posting transfers with BE-Fashion is present
            BETFNWhsePostShptFuncs.CheckManualFNWhseShpmtSubscriberPresent();

            // [general-whs] Warehouse Journal Bin Posting: Clear buffer before whse shipment posting.
            BETFNWarehouseJnlLnBuf.ClearBuffer();

            // [cronus-object-functions] Fashion checks before warehouse shipment posting.
            BETFNWhsePostShptFuncs.CheckBeforePosting(WarehouseShipmentLine);

            // [cronus-object-functions] initialize qty. to ship, calculate freight costs.
            BETFNWhsePostShptFuncs.PreparePosting_FN(WarehouseShipmentLine);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterPostWhseShipment, '', false, false)]
    local procedure OnAfterPostWhseShipment(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; SuppressCommit: Boolean; var IsHandled: Boolean);
    var
        BETFNWarehouseFrtCstMgt: Codeunit "BET FN Warehouse Frt Cst Mgt";
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        // [freight-costs] posted warehouse shipment handle additional costs.
        BETFNWarehouseFrtCstMgt.CreatePostedWhseAdditionalCosts(WarehouseShipmentHeader."No.", WarehouseShipmentHeader."Shipping No.");

        // Create Sales Invoice
        BETFNWhsePostShptFuncs.CreateSalesInvoice(WarehouseShipmentHeader."Shipping No.");

        // Warehouse Journal Bin Posting
        BETFNWhsePostShptFuncs.RegisterWhseJnlLines();

        // Post Sales Invoice
        BETFNWhsePostShptFuncs.PostSalesInvoice();

        // [cronus-object-functions] fashion functionality after warehouse shipment posting.
        BETFNWhsePostShptFuncs.AfterPostWhseShipment_FN(WarehouseShipmentHeader);

        // Print Posted Warehouse Shipment and Posted Sales Invoice - contains commit
        BETFNWhsePostShptFuncs.PrintDocuments(WarehouseShipmentHeader."Shipping No.");

        IsHandled := true; // skip PrintDocuments();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnPostSourceDocumentOnBeforeSalesPost, '', false, false)]
    local procedure OnPostSourceDocumentOnBeforeSalesPost(var CounterSourceDocOK: Integer; var SalesPost: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean);
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFuncs.BETFNShowErrorForWhseSetup();
        BETFNSalesPostingFunctions.SetSupressCommitSalesPost(SalesPost);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostSourceSalesDocument, '', false, false)]
    local procedure OnBeforePostSourceSalesDocument(var SalesPost: Codeunit "Sales-Post");
    var
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNSalesPostingFunctions.SetSupressCommitSalesPost(SalesPost);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforeTryPostSourcePurchDocument, '', false, false)]
    local procedure OnBeforeTryPostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header"; var IsHandled: Boolean);
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFuncs.BETFNShowErrorForWhseSetup();
        BETFNPurchasePostingFuncs.SetSupressCommitPurchPost(PurchPost);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterSetCurrentKeyForWhseShptLine, '', false, false)]
    local procedure OnAfterSetCurrentKeyForWhseShptLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line");
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFlags.DeletePostedBuffers();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnPostSourceDocumentOnBeforePrintSalesShipment, '', false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintSalesShipment(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean; var SalesShptHeader: Record "Sales Shipment Header"; WhseShptHeader: Record "Warehouse Shipment Header");
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFlags.SetPostedWhseShipmentHeader(WhseShptHeader."Shipping No.");
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnPostSourceDocumentOnBeforePrintSalesInvoice, '', false, false)]
    local procedure OnPostSourceDocumentOnBeforePrintSalesInvoice(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean; var WhseShptLine: Record "Warehouse Shipment Line");
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFlags.SetSalesInvoiceHeader(SalesHeader."Last Shipping No.");
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostSourcePurchDocument, '', false, false)]
    local procedure OnBeforePostSourcePurchDocument(var PurchPost: Codeunit "Purch.-Post"; var PurchHeader: Record "Purchase Header");
    var
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNPurchasePostingFuncs.SetSupressCommitPurchPost(PurchPost);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforeTryPostSourceTransferDocument, '', false, false)]
    local procedure OnBeforeTryPostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header"; var IsHandled: Boolean);
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFuncs.BETFNShowErrorForWhseSetup();
        BETFNTransOrdPostShptFct.SetSupressCommitTransferShipment(TransferPostShipment);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforePostSourceTransferDocument, '', false, false)]
    local procedure OnBeforePostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean);
    var
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNTransOrdPostShptFct.SetSupressCommitTransferShipment(TransferPostShipment);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnInitSourceDocumentHeaderOnBeforeValidatePostingDate, '', false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeValidatePostingDate(var SalesHeader: Record "Sales Header"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var ValidatePostingDate: Boolean; var IsHandled: Boolean; var ModifyHeader: Boolean);
    var
        BETFNWhsePostShptFlags: Codeunit "BET FN Whse Post Shpt Flags";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFlags.SetExternalDocumentNo(SalesHeader."External Document No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnInitSourceDocumentHeaderOnBeforeSalesHeaderModify, '', false, false)]
    local procedure OnInitSourceDocumentHeaderOnBeforeSalesHeaderModify(var SalesHeader: Record "Sales Header"; var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var ModifyHeader: Boolean; Invoice: Boolean; var WarehouseShipmentLine: Record "Warehouse Shipment Line");
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        // Revert External Document No. on Sales Header to its original value if "Overwrite ExtDocNo on SlsHdr" flag is not activated
        BETFNWhsePostShptFuncs.OverwriteExternalDocNo(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnHandleSalesLineOnBeforeSalesLineFind, '', false, false)]
    local procedure OnHandleSalesLineOnBeforeSalesLineFind(var SalesLine: Record "Sales Line");
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        SalesLine.LockTable();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnAfterFindWhseShptLineForSalesLine, '', false, false)]
    local procedure OnAfterFindWhseShptLineForSalesLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var SalesLine: Record "Sales Line")
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        BETFNWhsePostShptFuncs.CheckNumberOfWhseShipmentLines(WarehouseShipmentLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforeHandlePurchaseLine, '', false, false)]
    local procedure OnBeforeHandlePurchaseLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var PurchLine: Record "Purchase Line"; WhseShptHeader: Record "Warehouse Shipment Header"; var ModifyLine: Boolean; var IsHandled: Boolean)
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        PurchLine.LockTable();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Whse.-Post Shipment", OnBeforeHandleTransferLine, '', false, false)]
    local procedure OnBeforeHandleTransferLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var TransLine: Record "Transfer Line"; WhseShptHeader: Record "Warehouse Shipment Header"; var ModifyLine: Boolean; var IsHandled: Boolean)
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        if not BETFNFeatureKeyMgt.IsCronusWhseShipmentPostingEnabled() then
            exit;

        TransLine.LockTable();
    end;
}

