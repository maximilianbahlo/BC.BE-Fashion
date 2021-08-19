/// <summary>
/// Codeunit contains event subscribers for page 7002 "Sales Prices".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407825 "BET FN P7002SalesPriceEH"
{

    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '19.08.2021 BE-Fashion 18.3';

    [EventSubscriber(ObjectType::Page, Page::"Sales Prices", 'OnClosePageEvent', '', false, false)]
    local procedure OnClosePageEvent_FN(var Rec: Record "Sales Price")
    var
        WebshopDailySalesPriceMgt_LC: Codeunit "BET FN WS Daily Sales Pr Mgt";
    begin
        // [be-commerce] Ping webshop price.
        if not Rec.IsTemporary() then
            WebshopDailySalesPriceMgt_LC.WebshopCalculateSingleItemV15(Rec);
    end;

}

