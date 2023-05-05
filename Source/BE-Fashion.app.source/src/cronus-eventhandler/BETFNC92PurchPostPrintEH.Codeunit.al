/// <summary>
/// Codeunit contains event subscribers for codeunit 92 "Purch.-Post + Print".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407765 "BET FN C92PurchPostPrintEH"
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnBeforeSelectPostReturnOrderOption', '', false, false)]
    local procedure OnBeforeSelectPostReturnOrderOption(var PurchaseHeader: Record "Purchase Header"; DefaultOption: Integer; var Result: Boolean; var IsHandled: Boolean)
    var
        BETFNPurchasePostPrtFuncs: Codeunit "BET FN Purchase Post Prt Funcs";
        BETFNReturnOrderScanMgt: Codeunit "BET FN Return Order Scan Mgt";
    begin
        // [cronus-object-functions] set posting flags if purchase order has an ic partner code
        BETFNPurchasePostPrtFuncs.SetPostingFlagsForICPurchaseOrder(PurchaseHeader, IsHandled);

        // [pullback] set posting flags if purchase order is a return order from a pull back scan request
        BETFNReturnOrderScanMgt.SetPostFlagForPurchOrdFromPullBackScanReq(PurchaseHeader, IsHandled, Result)
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnBeforeRunPurchPost', '', false, false)]
    local procedure RunPurchPost(var PurchHeader: Record "Purchase Header"; var IsHandled: Boolean)
    var
        BETFNPurchasePostPrtFuncs: Codeunit "BET FN Purchase Post Prt Funcs";
    begin
        // [cronus-object-functions] Call codeunit 90 withou commits
        BETFNPurchasePostPrtFuncs.RunPurchPostWithSuppressCommit(PurchHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post + Print", 'OnAfterPost', '', false, false)]
    local procedure OnAfterPost(var PurchaseHeader: Record "Purchase Header");
    var
        BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
    begin
        // [pullback] finish pull back scan request
        BETFNPullBackMgt.FinishReturnScan(PurchaseHeader);
    end;
}

