/// <summary>
/// Codeunit contains event subscribers for codeunit 7000 "Sales Price Calc. Mgt.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407639 "BET FN C7000SalesPrCalcMgtEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnAfterFindSalesLinePrice', '', false, false)]
    local procedure OnAfterFindSalesLinePrice_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var SalesPrice: Record "Sales Price"; var ResourcePrice: Record "Resource Price"; CalledByFieldNo: Integer)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] "Suggested Retail Price" auf Sales Line füllen.
        SalesPriceCalcFunctions_LC.SetSuggestedRetailPrice(SalesLine, SalesPrice, CalledByFieldNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeSalesLinePriceExists', '', false, false)]
    local procedure OnBeforeSalesLinePriceExists_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var TempSalesPrice: Record "Sales Price" temporary; Currency: Record Currency; CurrencyFactor: Decimal; StartingDate: Date; Qty: Decimal; QtyPerUOM: Decimal; ShowAll: Boolean; var InHandled: Boolean)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums.
        SalesPriceCalcFunctions_LC.FindSalesPriceWithShipmentDate(SalesLine, SalesHeader, TempSalesPrice, Currency, CurrencyFactor, StartingDate, Qty, QtyPerUOM, ShowAll, InHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeSalesLineLineDiscExists', '', false, false)]
    local procedure OnBeforeSalesLineLineDiscExists_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var TempSalesLineDisc: Record "Sales Line Discount" temporary; StartingDate: Date; Qty: Decimal; QtyPerUOM: Decimal; ShowAll: Boolean; var IsHandled: Boolean)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Zeilenrabattfindung im Verkaufsauftrag anhand des Warenausgangsdatums.
        SalesPriceCalcFunctions_LC.FindSalesLineDiscWithShipmentDate(SalesLine, SalesHeader, TempSalesLineDisc, StartingDate, Qty, QtyPerUOM, ShowAll, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnAfterGetSalesLinePrice', '', false, false)]
    local procedure OnAfterGetSalesLinePrice_FN(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var TempSalesPrice: Record "Sales Price" temporary)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Preisauswahl im Verkaufsauftrag anhand des Warenausgangsdatums.
        SalesPriceCalcFunctions_LC.CheckIfPriceIsValidForShipmentDate(SalesHeader, SalesLine, TempSalesPrice);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnAfterGetSalesLineLineDisc', '', false, false)]
    local procedure OnAfterGetSalesLineLineDisc_FN(var SalesLine: Record "Sales Line"; var SalesLineDiscount: Record "Sales Line Discount")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Rabattauswahl im Verkaufsauftrag anhand des Warenausgangsdatums.
        SalesPriceCalcFunctions_LC.CheckIfDiscountIsValidForShipmentDate(SalesLine, SalesLineDiscount);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeFindSalesLineLineDisc', '', false, false)]
    local procedure OnBeforeFindSalesLineLineDisc_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        SalesLineFunctions_LC: Codeunit "BET FN Sales Line Functions";
    begin
        // [cronus-object-functions] Set "whole discount" from header as line discount.
        SalesLineFunctions_LC.SetWholeDiscountOnSalesLine(SalesLine, SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeFindItemJnlLinePrice', '', false, false)]
    local procedure OnBeforeFindItemJnlLinePrice_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] 
        SalesPriceCalcFunctions_LC.FindItemJnlLinePrice_FN(ItemJournalLine, CalledByFieldNo, IsHandled);
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeFindSalesPrice', '', false, false)]
    // local procedure OnBeforeFindSalesPrice_FN(var ToSalesPrice: Record "Sales Price"; var FromSalesPrice: Record "Sales Price"; var QtyPerUOM: Decimal; var Qty: Decimal; var CustNo: Code[20]; var ContNo: Code[20]; var CustPriceGrCode: Code[10]; var CampaignNo: Code[20]; var ItemNo: Code[20]; var VariantCode: Code[10]; var UOM: Code[10]; var CurrencyCode: Code[10]; var StartingDate: Date; var ShowAll: Boolean)
    // var
    //     SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
    // begin
    // Use FN Retail Price Group as default.
    // SalesPriceCalcFunctions_LC.SetRetailCustPriceGroupAsDefault(CustPriceGrCode);
    // end;
}

