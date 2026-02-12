/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079227 "BET FN Navigate Functions"
{
    Access = Public;
    Permissions = tabledata "BET FN Posted Logistic Cor Hdr" = r,
                      tabledata "BET FN Stock Value Entry" = r;

    /// <summary>
    /// FindPostedLogCorrHeader.
    /// </summary>
    /// <param name="DocumentEntry_PT">VAR Record "Document Entry".</param>
    /// <param name="DocNoFilter_P">Text.</param>
    /// <param name="PostingDateFilter_P">Text.</param>
    procedure FindPostedLogCorrHeader(var DocumentEntry_PT: Record "Document Entry"; DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        PostedLogCorrectionHeader_LT: Record "BET FN Posted Logistic Cor Hdr";
    begin
        if PostedLogCorrectionHeader_LT.ReadPermission() then begin
            PostedLogCorrectionHeader_LT.Reset();
            PostedLogCorrectionHeader_LT.SetFilter("No.", DocNoFilter_P);
            PostedLogCorrectionHeader_LT.SetFilter("Posting Date", PostingDateFilter_P);
            InsertIntoDocEntry(Database::"BET FN Posted Logistic Cor Hdr", Enum::"Document Entry Document Type"::Quote, PostedLogCorrectionHeader_LT.TableCaption(), PostedLogCorrectionHeader_LT.Count(), DocumentEntry_PT);
        end;
    end;

    /// <summary>
    /// FindStockValueEntries.
    /// </summary>
    /// <param name="DocumentEntry_PT">VAR Record "Document Entry".</param>
    /// <param name="DocNoFilter_P">Text.</param>
    /// <param name="PostingDateFilter_P">Text.</param>
    procedure FindStockValueEntries(var DocumentEntry_PT: Record "Document Entry"; DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
    begin
        if StockValueEntry_LT.ReadPermission() then begin
            StockValueEntry_LT.Reset();
            StockValueEntry_LT.SetCurrentKey("Document No.");
            StockValueEntry_LT.SetFilter("Document No.", DocNoFilter_P);
            StockValueEntry_LT.SetFilter("Posting Date", PostingDateFilter_P);
            InsertIntoDocEntry(
              Database::"BET FN Stock Value Entry", Enum::"Document Entry Document Type"::Quote, StockValueEntry_LT.TableCaption(), StockValueEntry_LT.Count(), DocumentEntry_PT);
        end;
    end;

    /// <summary>
    /// ShowFNRecords.
    /// </summary>
    /// <param name="TableID_P">Integer.</param>
    /// <param name="DocNoFilter_P">Text.</param>
    /// <param name="PostingDateFilter_P">Text.</param>
    /// <param name="ItemTrackingSearch_P">Boolean.</param>
    procedure ShowFNRecords(TableID_P: Integer; DocNoFilter_P: Text; PostingDateFilter_P: Text; ItemTrackingSearch_P: Boolean)
    begin
        if not ItemTrackingSearch_P then
            case TableID_P of
                Database::"BET FN Posted Logistic Cor Hdr":
                    ShowPostedLogCorrHeader(DocNoFilter_P, PostingDateFilter_P);

                Database::"BET FN Stock Value Entry":
                    ShowStockValueEntries(DocNoFilter_P, PostingDateFilter_P);
            end;
    end;

    local procedure ShowPostedLogCorrHeader(DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        PostedLogCorrectionHeader_LT: Record "BET FN Posted Logistic Cor Hdr";
        PageManagement: Codeunit "Page Management";
    begin
        PostedLogCorrectionHeader_LT.Reset();
        PostedLogCorrectionHeader_LT.SetCurrentKey("No.");
        PostedLogCorrectionHeader_LT.SetFilter("No.", DocNoFilter_P);
        PostedLogCorrectionHeader_LT.SetFilter("Posting Date", PostingDateFilter_P);
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(PostedLogCorrectionHeader_LT), PostedLogCorrectionHeader_LT);
    end;

    local procedure ShowStockValueEntries(DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        StockValueEntry_LT: Record "BET FN Stock Value Entry";
        PageManagement: Codeunit "Page Management";
    begin
        StockValueEntry_LT.Reset();
        StockValueEntry_LT.SetCurrentKey("Document No.");
        StockValueEntry_LT.SetFilter("Document No.", DocNoFilter_P);
        StockValueEntry_LT.SetFilter("Posting Date", PostingDateFilter_P);
        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(StockValueEntry_LT), StockValueEntry_LT);
    end;

    local procedure InsertIntoDocEntry(DocTableID: Integer; DocType: Enum "Document Entry Document Type"; DocTableName: Text; DocNoOfRecords: Integer; var DocumentEntry_PT: Record "Document Entry")
    begin
        if DocNoOfRecords = 0 then
            exit;
        DocumentEntry_PT.Init();
        DocumentEntry_PT."Entry No." := DocumentEntry_PT."Entry No." + 1;
        DocumentEntry_PT."Table ID" := DocTableID;
        DocumentEntry_PT."Document Type" := DocType;
        DocumentEntry_PT."Table Name" := CopyStr(DocTableName, 1, MaxStrLen(DocumentEntry_PT."Table Name"));
        DocumentEntry_PT."No. of Records" := DocNoOfRecords;
        DocumentEntry_PT.Insert();
    end;
}
