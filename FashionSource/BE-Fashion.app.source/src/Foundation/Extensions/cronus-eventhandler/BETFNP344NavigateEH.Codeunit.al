/// <summary>
/// Codeunit contains event subscribers for page 344 "Navigate".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407799 "BET FN P344NavigateEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Page, Page::Navigate, OnAfterNavigateFindRecords, '', false, false)]
    local procedure Navigate_OnAfterNavigateFindRecords(var DocumentEntry: Record "Document Entry"; DocNoFilter: Text; PostingDateFilter: Text)
    var
        NavigateFunctions_LC: Codeunit "BET FN Navigate Functions";
    begin
        // [cronus-object-functions] Find posted logistic correction entries.
        NavigateFunctions_LC.FindPostedLogCorrHeader(DocumentEntry, DocNoFilter, PostingDateFilter);

        // [cronus-object-functions] Find stock value entries.
        NavigateFunctions_LC.FindStockValueEntries(DocumentEntry, DocNoFilter, PostingDateFilter);
    end;

    [EventSubscriber(ObjectType::Page, Page::Navigate, OnAfterShowRecords, '', false, false)]
    local procedure Navigate_OnAfterShowRecords(var DocumentEntry: Record "Document Entry" temporary; DocNoFilter: Text; PostingDateFilter: Text; ItemTrackingSearch: Boolean)
    var
        NavigateFunctions_LC: Codeunit "BET FN Navigate Functions";
    begin
        // [cronus-object-functions] Show posted logistic correction entries, stock value entries.
        NavigateFunctions_LC.ShowFNRecords(DocumentEntry."Table ID", DocNoFilter, PostingDateFilter, ItemTrackingSearch);
    end;
}

