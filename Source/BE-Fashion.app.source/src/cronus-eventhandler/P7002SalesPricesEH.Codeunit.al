/// <summary>
/// Codeunit contains event subscribers for page 7002 "Sales Prices".
/// Modules: [be-commerce]
/// </summary>
codeunit 5407825 P_7002_SalesPrices_EH
{
    [EventSubscriber(ObjectType::Page, Page::"Sales Prices", 'OnClosePageEvent', '', false, false)]
    local procedure OnClosePageEvent_FN(var Rec: Record "Sales Price")
    var
        WebshopDailySalesPriceMgt_LC: Codeunit "Webshop Daily Sales Price Mgt.";
    begin
        // [be-commerce] Ping webshop price.
        if not Rec.IsTemporary() then
            WebshopDailySalesPriceMgt_LC.WebshopCalculateSingleItem(Rec);
    end;

}

