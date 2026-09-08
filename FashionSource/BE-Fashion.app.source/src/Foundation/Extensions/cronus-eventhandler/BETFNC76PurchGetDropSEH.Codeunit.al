/// <summary>
/// Codeunit BET FN C76PurchGetDropSEH (ID 5079372).
/// </summary>
codeunit 5079372 "BET FN C76PurchGetDropSEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Drop Shpt.", OnCodeOnBeforeSelectSalesHeader, '', false, false)]
    local procedure PurchGetDropShpt_OnCodeOnBeforeSelectSalesHeader(var PurchaseHeader: Record "Purchase Header"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
    begin
        // [ic-drop-shipping] Set sales header
        BETFNICDSPurchaseMgt.SetSalesHeaderForDropShipmentSelection(PurchaseHeader, SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Drop Shpt.", OnBeforePurchaseLineInsert, '', false, false)]
    local procedure PurchGetDropShpt_OnBeforePurchaseLineInsert(var PurchaseLine: Record "Purchase Line"; SalesLine: Record "Sales Line")
    var
        BETFNICDSPurchaseMgt: Codeunit "BET FN ICDS Purchase Mgt.";
    begin
        // [ic-drop-shipping] Calc. ic drop shipping purchase price
        BETFNICDSPurchaseMgt.CheckPriceCalcOptionsForICDropShipping(PurchaseLine, SalesLine);
    end;
}