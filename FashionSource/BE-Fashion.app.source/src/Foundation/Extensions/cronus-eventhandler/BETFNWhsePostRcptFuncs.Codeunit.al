/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079242 "BET FN Whse Post Rcpt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Advice Header" = r,
                      tabledata "BET FN Advice Line" = rm,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Event Subscription" = r,
                      tabledata "Item" = r,
                      tabledata "Warehouse Receipt Header" = r,
                      tabledata "Warehouse Receipt Line" = rd,
                      tabledata "Warehouse Setup" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Transfer Line" = r;

    /// <summary>
    /// // Fill FNfields on warehouse journal line
    /// </summary>
    /// <param name="TempWarehouseJournalLine_PT"></param>
    /// <param name="PostedWhseReceiptLine_PT"></param>
    procedure BETFNFillFNFieldsOnWarehouseJournalLine(var TempWarehouseJournalLine_PT: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    var
        Item_LT: Record Item;
    begin
        TempWarehouseJournalLine_PT."BET FN GTIN" := PostedWhseReceiptLine_PT."BET FN GTIN Code";
        TempWarehouseJournalLine_PT."BET FN Vendor Item No 50" := PostedWhseReceiptLine_PT."BET FN Vendor Item No 50";
        TempWarehouseJournalLine_PT."BET FN Size Run" := PostedWhseReceiptLine_PT."BET FN Size Run";
        TempWarehouseJournalLine_PT."BET FN Size" := PostedWhseReceiptLine_PT."BET FN Size";
        TempWarehouseJournalLine_PT."BET FN Colour" := PostedWhseReceiptLine_PT."BET FN Colour";
        if Item_LT.Get(PostedWhseReceiptLine_PT."Item No.") then begin
            TempWarehouseJournalLine_PT."BET FN Item Category Code" := Item_LT."Item Category Code";
            TempWarehouseJournalLine_PT."BET FN Item No 2" := Item_LT."No. 2";
        end;

        OnAfterBETFNFillFNFieldsOnWarehouseJournalLine(Item_LT, TempWarehouseJournalLine_PT, PostedWhseReceiptLine_PT);
    end;

    /// <summary>
    /// Set DeleteWhseRcptLine
    /// </summary>
    /// <param name="DeleteWhseRcptLine_P"></param>
    procedure BETFNSetDeleteWhseRcptLine(var DeleteWhseRcptLine_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        if DeleteWhseRcptLine_P then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Complete Whse. Receipts" then
            DeleteWhseRcptLine_P := true;
    end;

    /// <summary>
    /// Delete warehouse shipment lines (optional keine WE-Teillieferungen)
    /// </summary>
    /// <param name="WhseReceiptHeader_PT"></param>
    procedure BETFNDeleteWhseRcptLines(var WhseReceiptHeader_PT: Record "Warehouse Receipt Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        WhseRcptLineDelete_LT: Record "Warehouse Receipt Line";
    begin
        FashionSetup_LT.Get();
        WhseRcptLineDelete_LT.Reset();
        WhseRcptLineDelete_LT.SetRange("No.", WhseReceiptHeader_PT."No.");
        WhseRcptLineDelete_LT.SetRange("Source No.", '');
        if not WhseRcptLineDelete_LT.IsEmpty() then
            WhseRcptLineDelete_LT.DeleteAll();

        if FashionSetup_LT."Complete Whse. Receipts" then begin
            WhseRcptLineDelete_LT.SetRange("Source No.");
            WhseRcptLineDelete_LT.SetRange("Qty. to Receive", 0);
            if not WhseRcptLineDelete_LT.IsEmpty() then
                WhseRcptLineDelete_LT.DeleteAll();
        end;
    end;

    /// <summary>
    /// Fill fn fields in COD5760 CreatePostedRcptLine()
    /// </summary>
    /// <param name="PostedWhseReceiptLine_PT"></param>
    /// <param name="WarehouseReceiptLine_PT"></param>
    procedure BETFNFillFNFieldsInPostedWhseRcptLine(var PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line"; WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    begin
        if WarehouseReceiptLine_PT."Source Document" = WarehouseReceiptLine_PT."Source Document"::"BET FN Advice" then
            PostedWhseReceiptLine_PT."Posted Source Document" := PostedWhseReceiptLine_PT."Posted Source Document"::"BET FN Posted Advice";

        PostedWhseReceiptLine_PT."BET FN Amount" := WarehouseReceiptLine_PT."BET FN Amount Quantity To Rc";
        PostedWhseReceiptLine_PT."BET FN Amount LCY" := WarehouseReceiptLine_PT."BET FN Amount LCY Qty To Rc";
    end;

    /// <summary>
    /// Option wird durch FN nicht unterstützt
    /// </summary>
    procedure BETFNShowErrorForWhseSetup()
    var
        WarehouseSetup_LT: Record "Warehouse Setup";
        OptionNotSupportedErr: Label 'Option ''%1'' for ''%2'' in ''%3'' is not supported. Please change the setup to .%4''.', Comment = '%1 %2 %3 %4';
    begin
        // Option wird durch FN nicht unterstützt
        Error(OptionNotSupportedErr, Format(WarehouseSetup_LT."Receipt Posting Policy"::"Posting errors are not processed"),
                        WarehouseSetup_LT.FieldCaption("Receipt Posting Policy"),
                        WarehouseSetup_LT.TableCaption(),
                        Format(WarehouseSetup_LT."Receipt Posting Policy"::"Stop and show the first posting error"));
    end;

    /// <summary>
    /// ShowErrorForWrongPostingCodeunit.
    /// </summary>
    [Obsolete('#39631 Pending removal - only in BETFNFeatureKeyMgt will be checked (27.6)', '27.4')]
    procedure ShowErrorForWrongPostingCodeunit()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WrongCodeunitErr: Label 'Please use the BE-terna Fashion posting codeunit.';
    begin
        if not BETFNFashionSetup.Get() then
            exit;

        if BETFNFashionSetup."Use FN Whse. Posting CODs" then
            Error(WrongCodeunitErr);
    end;

    /// <summary>
    /// LockSourceDocument.
    /// </summary>
    /// <param name="SourceHeader">Variant.</param>
    procedure LockSourceDocument(SourceHeader: Variant)
    var
        RecordRef: RecordRef;
    begin
        if not SourceHeader.IsRecord() then
            exit;

        RecordRef.GetTable(SourceHeader);
        RecordRef.ReadIsolation := RecordRef.ReadIsolation::UpdLock;

        if RecordRef.FindFirst() then;
    end;

    /// <summary>
    /// ShowNoSuppressCommitError.
    /// </summary>
    /// <param name="SuppressCommit">Boolean.</param>
    [Obsolete('#47126 Pending removal - not needed, no references (29.1)', '27.1')]
    procedure ShowNoSuppressCommitError(SuppressCommit: Boolean)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NoSuppressCommitErr: Label 'The warehouse receipt posting codeunit must be called with SuppressCommit set to true.';
    begin
        // [fn-core] Show error if cronus posting codeunit is used without suppress commit.
        BETFNFashionSetup.Get();
        if not BETFNFashionSetup."Suppress Commit" then
            exit;

        if not SuppressCommit then
            Error(NoSuppressCommitErr);
    end;

    /// <summary>
    /// CheckManualFNWhseRcptSubscriberPresent.
    /// </summary>
    procedure CheckManualFNWhseRcptSubscriberPresent()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        EventSubscription: Record "Event Subscription";
        MissingManualEventSubscriberErr: Label 'There must be a manual BE-terna Fashion event subscriber active for the warehouse receipt posting codeunit.';
    begin
        BETFNFashionSetup.Get();
        if BETFNFashionSetup."Skip manual whse event test" then
            exit;

        EventSubscription.Reset();
        EventSubscription.SetRange("Publisher Object Type", EventSubscription."Publisher Object Type"::Codeunit);
        EventSubscription.SetRange("Publisher Object ID", Codeunit::"Whse.-Post Receipt");
        EventSubscription.SetRange("Subscriber Codeunit ID", Codeunit::"BET FN C5760WhsePostRc Man EH");
        EventSubscription.SetRange("Published Function", 'OnBeforeRun');
        EventSubscription.SetRange(Active, true);
        EventSubscription.SetFilter("Active Manual Instances", '<>%1', 0);

        if EventSubscription.IsEmpty() then
            Error(MissingManualEventSubscriberErr);
    end;

    /// <summary>
    /// GetAdditionalSourceDocuments.
    /// </summary>
    /// <param name="WhseReceiptLine">VAR Record "Warehouse Receipt Line".</param>
    procedure GetAdditionalSourceDocuments(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
    begin
        case WhseReceiptLine."Source Type" of
            Database::"BET FN Advice Line":
                begin
                    WhseReceiptLine.TestField("Source No.");

                    BETFNAdviceHeader.ReadIsolation := BETFNAdviceHeader.ReadIsolation::UpdLock;
                    BETFNAdviceHeader.Get(WhseReceiptLine."Source No.");    // must exist
                end;

            else
                ;
        end;
    end;

    /// <summary>
    /// LockPurchaseLine.
    /// </summary>
    /// <param name="WhseRcptLine">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    procedure LockPurchaseLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var PurchaseLine: Record "Purchase Line")
    var
        MoreThanOneXForOneYFoundErr: Label 'More than one %1 for one %2 found.', Comment = '%1 %2';
    begin
        if WhseRcptLine.Find('-') and (WhseRcptLine.Next() = 1) then
            Error(MoreThanOneXForOneYFoundErr, WhseRcptLine.TableCaption(), PurchaseLine.TableCaption());

        PurchaseLine.ReadIsolation := PurchaseLine.ReadIsolation::UpdLock;
        PurchaseLine.Find('='); // must exist
    end;

    /// <summary>
    /// LockSalesLine.
    /// </summary>
    /// <param name="WhseRcptLine">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    procedure LockSalesLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var SalesLine: Record "Sales Line")
    begin
        SalesLine.ReadIsolation := SalesLine.ReadIsolation::UpdLock;
        SalesLine.Find('='); // must exist
    end;

    /// <summary>
    /// LockTransferLine.
    /// </summary>
    /// <param name="WhseRcptLine">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="TransferLine">VAR Record "Transfer Line".</param>
    procedure LockTransferLine(var WhseRcptLine: Record "Warehouse Receipt Line"; var TransferLine: Record "Transfer Line")
    begin
        TransferLine.ReadIsolation := TransferLine.ReadIsolation::UpdLock;
        TransferLine.Find('='); // must exist
    end;

    /// <summary>
    /// HandleAdditionalSourceTypesOnInitDocumentLines.
    /// </summary>
    /// <param name="WhseReceiptLine">VAR Record "Warehouse Receipt Line".</param>
    procedure HandleAdditionalSourceTypesOnInitDocumentLines(var WhseReceiptLine: Record "Warehouse Receipt Line")
    var
        BETFNAdviceLine: Record "BET FN Advice Line";
        ModifyLine: Boolean;
    begin
        case WhseReceiptLine."Source Type" of
            Database::"BET FN Advice Line":
                begin
                    BETFNAdviceLine.Reset();
                    BETFNAdviceLine.SetRange("Document No.", WhseReceiptLine."Source No.");

                    if BETFNAdviceLine.FindSet(true) then
                        repeat
                            WhseReceiptLine.SetRange(WhseReceiptLine."Source Line No.", BETFNAdviceLine."Line No.");

                            if WhseReceiptLine.FindFirst() then begin
                                if BETFNAdviceLine."Qty. to Receive Total" <> WhseReceiptLine."Qty. to Receive" then begin
                                    BETFNAdviceLine.Validate("Qty. to Receive Total", WhseReceiptLine."Qty. to Receive");
                                    ModifyLine := true;
                                end;
                                if BETFNAdviceLine."Qty.to Receive Part QM" <> WhseReceiptLine."BET FN Quantity To Rc Part QM" then begin
                                    BETFNAdviceLine.Validate("Qty.to Receive Part QM", WhseReceiptLine."BET FN Quantity To Rc Part QM");
                                    ModifyLine := true;
                                end;
                            end else begin
                                if BETFNAdviceLine."Qty. to Receive Total" <> 0 then begin
                                    BETFNAdviceLine.Validate("Qty. to Receive Total", 0);
                                    ModifyLine := true;
                                end;
                                if BETFNAdviceLine."Qty.to Receive Part QM" <> 0 then begin
                                    BETFNAdviceLine.Validate("Qty.to Receive Part QM", 0);
                                    ModifyLine := true;
                                end;
                            end;

                            if ModifyLine then
                                BETFNAdviceLine.Modify();

                        until BETFNAdviceLine.Next() = 0;
                end;

            else
                ;
        end;
    end;

    /// <summary>
    /// PostAdditionalSourceDocument.
    /// </summary>
    /// <param name="WhseRcptLine">VAR Record "Warehouse Receipt Line".</param>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="TransferHeader">Record "Transfer Header".</param>
    /// <param name="CounterSourceDocOK">VAR Integer.</param>
    /// <param name="HideValidationDialog">Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure PostAdditionalSourceDocument(var WhseRcptLine: Record "Warehouse Receipt Line"; PurchaseHeader: Record "Purchase Header"; SalesHeader: Record "Sales Header"; TransferHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; HideValidationDialog: Boolean; var IsHandled: Boolean)
    var
        BETFNAdviceHeader: Record "BET FN Advice Header";
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNAdviceMgt: Codeunit "BET FN Advice Mgt";
    begin
        if IsHandled then
            exit;

        case WhseRcptLine."Source Type" of
            Database::"BET FN Advice Line":
                begin
                    WarehouseReceiptHeader.Get(WhseRcptLine."No."); // must exist

                    BETFNAdviceHeader.ReadIsolation := BETFNAdviceHeader.ReadIsolation::UpdLock;
                    BETFNAdviceHeader.Get(WhseRcptLine."Source No.");    // must exist

                    BETFNAdviceMgt.SetWhseReceiptHeader(WarehouseReceiptHeader);
                    BETFNAdviceMgt.PostReceiveTransfer(BETFNAdviceHeader."No.");

                    if WarehouseReceiptHeader."BET FN Finish Advice" then begin
                        BETFNAdviceHeader.ReadIsolation := BETFNAdviceHeader.ReadIsolation::UpdLock;

                        if BETFNAdviceHeader.Get(BETFNAdviceHeader."No.") then begin
                            Clear(BETFNAdviceMgt);
                            BETFNAdviceMgt.FinishAdvice(BETFNAdviceHeader, false);
                        end;
                    end;

                    CounterSourceDocOK := CounterSourceDocOK + 1;
                    Clear(BETFNAdviceMgt);

                    IsHandled := true;
                end;

            else
                ;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterBETFNFillFNFieldsOnWarehouseJournalLine(Item_LT: Record Item; var TempWarehouseJournalLine_PT: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    begin
    end;
}
