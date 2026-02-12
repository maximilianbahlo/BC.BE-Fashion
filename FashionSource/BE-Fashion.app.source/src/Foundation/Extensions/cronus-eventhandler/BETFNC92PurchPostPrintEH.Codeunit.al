/// <summary>
/// Codeunit contains event subscribers for codeunit 92 "Purch.-Post + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407765 "BET FN C92PurchPostPrintEH"
{
    Access = Public;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", OnBeforeSelectPostReturnOrderOption, '', false, false)]
    local procedure OnBeforeSelectPostReturnOrderOption(var PurchaseHeader: Record "Purchase Header"; DefaultOption: Integer; var Result: Boolean; var IsHandled: Boolean)
    var
        BETFNPurchasePostPrtFuncs: Codeunit "BET FN Purchase Post Prt Funcs";
        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
    begin
        // [scancheck] Check if scan header exists
        BETFNScanCheckMgt.ExistsScanDocumentPostAbout(PurchaseHeader."No.", true);

        // [cronus-object-functions] set posting flags if purchase order has an ic partner code
        BETFNPurchasePostPrtFuncs.SetPostingFlagsForICPurchaseOrder(PurchaseHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", OnBeforeRunPurchPost, '', false, false)]
    local procedure RunPurchPost(var PurchHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        BETFNPurchasePostPrtFuncs: Codeunit "BET FN Purchase Post Prt Funcs";
    begin
        // [cronus-object-functions] Call codeunit 90 without commits
        BETFNPurchasePostPrtFuncs.RunPurchPostWithSuppressCommit(PurchHeader, IsHandled);
    end;
}

