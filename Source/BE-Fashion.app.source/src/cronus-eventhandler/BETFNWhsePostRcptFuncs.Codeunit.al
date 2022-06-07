/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079242 "BET FN Whse Post Rcpt Funcs"
{
    trigger OnRun()
    begin
    end;

    /// <summary>
    /// // Fill FN fields on warehouse journal line
    /// </summary>
    /// <param name="TempWarehouseJournalLine_PT"></param>
    /// <param name="PostedWhseReceiptLine_PT"></param>
    procedure BETFNFillFNFieldsOnWarehouseJournalLine(var TempWarehouseJournalLine_PT: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    var
        Item_LT: Record Item;
    begin
        TempWarehouseJournalLine_PT."BET FN EAN" := PostedWhseReceiptLine_PT."BET FN EAN Code";
        TempWarehouseJournalLine_PT."BET FN Vendor Item No" := PostedWhseReceiptLine_PT."BET FN Vendor Item No";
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
        WhseRcptLineDelete_LT: Record "Warehouse Receipt Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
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

    procedure ShowErrorForWrongPostingCodeunit()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        WrongCodeunitErr: Label 'Please use the BE-Fashion posting codeunit.';
    begin
        if not BETFNFashionSetup.Get() then
            exit;

        if BETFNFashionSetup."Use FN Whse. Posting CODs" then
            Error(WrongCodeunitErr);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterBETFNFillFNFieldsOnWarehouseJournalLine(Item_LT: Record Item; var TempWarehouseJournalLine_PT: Record "Warehouse Journal Line" temporary; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    begin
    end;

}
