/// <summary>
/// Codeunit contains event subscribers for page 7002 "Sales Prices".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407825 "BET FN P7002SalesPriceEH"
{
    [EventSubscriber(ObjectType::Page, Page::"Sales Prices", 'OnClosePageEvent', '', false, false)]
    local procedure OnClosePageEvent_FN(var Rec: Record "Sales Price")
    var
        WebshopDailySalesPriceMgt_LC: Codeunit "BET FN WS Daily Sales Pr Mgt";
    begin
        // [be-commerce] Ping webshop price.
        if not Rec.IsTemporary() then
            WebshopDailySalesPriceMgt_LC.WebshopCalculateSingleItem(Rec);
    end;

}

