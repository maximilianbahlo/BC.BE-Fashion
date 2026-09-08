/// <summary>
/// Codeunit contains event subscribers for codeunit 82 "Sales-Post + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407839 "BET FN C82SalesPostPrintEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post + Print", OnBeforeConfirmPost, '', false, false)]
    local procedure SalesPostPrint_OnBeforeConfirmPost(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var SendReportAsEmail: Boolean; var DefaultOption: Integer)
    var
        SalesPostPrintFN_LC: Codeunit "BET FN Sales Posting Print FN";
    begin
        // [cronus-object-functions] Call codeunit 80 "Sales-post" without commit. Replaces Cronus Codeunit "82 Sales-Post + Print"
        SalesPostPrintFN_LC.Code2(SalesHeader, HideDialog, IsHandled, SendReportAsEmail, DefaultOption);
    end;
}

