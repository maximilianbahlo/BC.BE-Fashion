/// <summary>
/// Codeunit contains event subscribers for codeunit 7000 "Sales Price Calc. Mgt.".
/// Modules: [cronus-object-functions]
/// </summary>

codeunit 5407639 "BET FN C7000SalesPrCalcMgtEH"
{

    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '19.08.2021 BE-Fashion 18.3';

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnAfterFindSalesLinePrice', '', false, false)]
    local procedure OnAfterFindSalesLinePrice_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var SalesPrice: Record "Sales Price"; var ResourcePrice: Record "Resource Price"; CalledByFieldNo: Integer)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] "Suggested Retail Price" auf Sales Line füllen.
        // Ersetzt durch SetSuggestedRetailPriceV16().
        SalesPriceCalcFunctions_LC.SetSuggestedRetailPriceV15(SalesLine, SalesPrice, CalledByFieldNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeSalesLinePriceExists', '', false, false)]
    local procedure OnBeforeSalesLinePriceExists_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var TempSalesPrice: Record "Sales Price" temporary; Currency: Record Currency; CurrencyFactor: Decimal; StartingDate: Date; Qty: Decimal; QtyPerUOM: Decimal; ShowAll: Boolean; var InHandled: Boolean)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums.
        // Ersetzt durch FindSalesPriceWithShipmentDateV16()
        SalesPriceCalcFunctions_LC.FindSalesPriceWithShipmentDateV15(SalesLine, SalesHeader, TempSalesPrice, Currency, CurrencyFactor, StartingDate, Qty, QtyPerUOM, ShowAll, InHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeSalesLineLineDiscExists', '', false, false)]
    local procedure OnBeforeSalesLineLineDiscExists_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var TempSalesLineDisc: Record "Sales Line Discount" temporary; StartingDate: Date; Qty: Decimal; QtyPerUOM: Decimal; ShowAll: Boolean; var IsHandled: Boolean)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Zeilenrabattfindung im Verkaufsauftrag anhand des Warenausgangsdatums.
        // Ersetzt durch FindSalesPriceWithShipmentDateV16(). Überschreiben des document dates im buffer gilt auch für discounts.
        SalesPriceCalcFunctions_LC.FindSalesLineDiscWithShipmentDate(SalesLine, SalesHeader, TempSalesLineDisc, StartingDate, Qty, QtyPerUOM, ShowAll, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnAfterGetSalesLinePrice', '', false, false)]
    local procedure OnAfterGetSalesLinePrice_FN(var SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var TempSalesPrice: Record "Sales Price" temporary)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Preisauswahl im Verkaufsauftrag anhand des Warenausgangsdatums.
        // Für V16 nicht notwendig. Ist im Cronus-Standard gelöst. #13635
        SalesPriceCalcFunctions_LC.CheckIfPriceIsValidForShipmentDate(SalesHeader, SalesLine, TempSalesPrice);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnAfterGetSalesLineLineDisc', '', false, false)]
    local procedure OnAfterGetSalesLineLineDisc_FN(var SalesLine: Record "Sales Line"; var SalesLineDiscount: Record "Sales Line Discount")
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Rabattauswahl im Verkaufsauftrag anhand des Warenausgangsdatums.
        // Für V16 nicht notwendig. Ist im Cronus-Standard gelöst. #13635
        SalesPriceCalcFunctions_LC.CheckIfDiscountIsValidForShipmentDate(SalesLine, SalesLineDiscount);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeFindSalesLineLineDisc', '', false, false)]
    local procedure OnBeforeFindSalesLineLineDisc_FN(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] Set "whole discount" from header as line discount.
        // Ersetzt durch SetWholeDiscountOnSalesLineV16()
        BETFNSalesPriceCalcFuncs.SetWholeDiscountOnSalesLineV15(SalesLine, SalesHeader, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Price Calc. Mgt.", 'OnBeforeFindItemJnlLinePrice', '', false, false)]
    local procedure OnBeforeFindItemJnlLinePrice_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // [cronus-object-functions] 
        // Ersetzt durch FillGrossSalesPriceWithRetailCustPriceGroup(), FillGrossSalesPriceWithRetailCustPriceGroup() #13192.
        SalesPriceCalcFunctions_LC.FindItemJnlLinePrice_FN(ItemJournalLine, CalledByFieldNo, IsHandled);
    end;

}

