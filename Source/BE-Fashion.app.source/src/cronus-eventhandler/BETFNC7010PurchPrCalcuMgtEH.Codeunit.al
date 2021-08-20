/// <summary>
/// Codeunit contains event subscribers for codeunit 7010 "Purch. Price Calc. Mgt.".
/// Modules: [cronus-object-functions]
/// SKe 20.08.2021 - set state to obsolete.
/// </summary>
codeunit 5079220 "BET FN C7010PurchPrCalcuMgtEH"
{

    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
    ObsoleteTag = '19.08.2021 BE-Fashion 18.3';


    // Siehe #15230: Funktionalität ist für V16 vorerst ersatzlos entfernt.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Price Calc. Mgt.", 'OnFindItemJnlLinePriceOnBeforeCalcBestDirectUnitCost', '', false, false)]
    local procedure OnFindItemJnlLinePriceOnBeforeCalcBestDirectUnitCost(var ItemJournalLine: Record "Item Journal Line"; var TempPurchasePrice: Record "Purchase Price" temporary)
    var
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        // [cronus-object-functions]
        PurchPriceCalcFunctions_LC.FindPurchPrice_FN(ItemJournalLine, TempPurchasePrice);
    end;
}
