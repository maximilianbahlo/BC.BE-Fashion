/// <summary>
/// Codeunit contains event subscribers for page 7002 "Sales Prices".
/// </summary>
codeunit 5407825 P_7002_SalesPrices_EH
{
    [EventSubscriber(ObjectType::Page, Page::"Sales Prices", 'OnClosePageEvent', '', false, false)]
    local procedure OnClosePageEvent_FN(var Rec: Record "Sales Price")
    begin
        // beterna OST 12.01.18
        WebshopCalculateSingleItem(Rec);
    end;

    local procedure WebshopCalculateSingleItem(var Rec: Record "Sales Price")
    var
        Item_LT: Record Item;
        WebshopDailySalesPriceMgt_LC: Codeunit "Webshop Daily Sales Price Mgt.";
    begin
        // beterna OST 12.01.18
        if Rec.IsTemporary() or (Rec."Item No." = '') then
            exit;

        Clear(WebshopDailySalesPriceMgt_LC);

        if Item_LT.Get(Rec."Item No.") then
            WebshopDailySalesPriceMgt_LC.CalculateSingleItem(Item_LT);
    end;
}

