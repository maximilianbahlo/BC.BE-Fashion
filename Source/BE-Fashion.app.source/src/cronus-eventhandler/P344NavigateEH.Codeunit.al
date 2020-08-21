/// <summary>
/// Codeunit contains event subscribers for page 344 "Navigate".
/// </summary>
codeunit 5407799 P_344_Navigate_EH
{
    [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnAfterNavigateFindRecords', '', false, false)]
    local procedure OnAfterNavigateFindRecords(var DocumentEntry: Record "Document Entry"; DocNoFilter: Text; PostingDateFilter: Text)
    begin
        // IF NOT DocumentEntry.IsTemporary() THEN BEGIN
        FindPostedLogCorrHeader(DocumentEntry, DocNoFilter, PostingDateFilter);
        FindStockValueEntries(DocumentEntry, DocNoFilter, PostingDateFilter);
        // END;
    end;

    [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnAfterNavigateShowRecords', '', false, false)]
    local procedure OnAfterNavigateShowRecords(TableID: Integer; DocNoFilter: Text; PostingDateFilter: Text; ItemTrackingSearch: Boolean)
    begin
        if not ItemTrackingSearch then
            case TableID of
                Database::"Posted Log. Correction Header":
                    ShowPostedLogCorrHeader(DocNoFilter, PostingDateFilter);

                Database::"Stock Value Entry":
                    ShowStockValueEntries(DocNoFilter, PostingDateFilter);
            end;
    end;

    local procedure FindPostedLogCorrHeader(var DocumentEntry_PT: Record "Document Entry"; DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        PostedLogCorrectionHeader_LT: Record "Posted Log. Correction Header";
    begin
        // Fashion BEDAV AxS 29.10.15...
        if PostedLogCorrectionHeader_LT.ReadPermission() then begin
            PostedLogCorrectionHeader_LT.Reset();
            PostedLogCorrectionHeader_LT.SetFilter("No.", DocNoFilter_P);
            PostedLogCorrectionHeader_LT.SetFilter("Posting Date", PostingDateFilter_P);
            InsertIntoDocEntry(Database::"Posted Log. Correction Header", 0, PostedLogCorrectionHeader_LT.TableCaption(), PostedLogCorrectionHeader_LT.Count(), DocumentEntry_PT);
        end;
        // ...Fashion BEDAV AxS 29.10.15
    end;

    local procedure FindStockValueEntries(var DocumentEntry_PT: Record "Document Entry"; DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        StockValueEntry_LT: Record "Stock Value Entry";
    begin
        if StockValueEntry_LT.ReadPermission() then begin
            StockValueEntry_LT.Reset();
            StockValueEntry_LT.SetCurrentKey("Document No.");
            StockValueEntry_LT.SetFilter("Document No.", DocNoFilter_P);
            StockValueEntry_LT.SetFilter("Posting Date", PostingDateFilter_P);
            InsertIntoDocEntry(
              Database::"Stock Value Entry", 0, StockValueEntry_LT.TableCaption(), StockValueEntry_LT.Count(), DocumentEntry_PT);
        end;
    end;

    local procedure ShowPostedLogCorrHeader(DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        PostedLogCorrectionHeader_LT: Record "Posted Log. Correction Header";
    begin
        PostedLogCorrectionHeader_LT.Reset();
        PostedLogCorrectionHeader_LT.SetCurrentKey("No.");
        PostedLogCorrectionHeader_LT.SetFilter("No.", DocNoFilter_P);
        PostedLogCorrectionHeader_LT.SetFilter("Posting Date", PostingDateFilter_P);
        Page.Run(0, PostedLogCorrectionHeader_LT);
    end;

    local procedure ShowStockValueEntries(DocNoFilter_P: Text; PostingDateFilter_P: Text)
    var
        StockValueEntry_LT: Record "Stock Value Entry";
    begin
        StockValueEntry_LT.Reset();
        StockValueEntry_LT.SetCurrentKey("Document No.");
        StockValueEntry_LT.SetFilter("Document No.", DocNoFilter_P);
        StockValueEntry_LT.SetFilter("Posting Date", PostingDateFilter_P);
        Page.Run(0, StockValueEntry_LT);
    end;

    local procedure InsertIntoDocEntry(DocTableID: Integer; DocType: Option; DocTableName: Text[1024]; DocNoOfRecords: Integer; var DocumentEntry_PT: Record "Document Entry")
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

