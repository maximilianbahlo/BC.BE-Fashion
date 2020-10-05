/// <summary>
/// Codeunit contains event subscribers for codeunit 7010 "Purch. Price Calc. Mgt.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079220 C_7010_PurchPriceCalcMgt_EH
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Price Calc. Mgt.", 'OnFindItemJnlLinePriceOnBeforeCalcBestDirectUnitCost', '', false, false)]
    local procedure OnFindItemJnlLinePriceOnBeforeCalcBestDirectUnitCost(var ItemJournalLine: Record "Item Journal Line"; var TempPurchasePrice: Record "Purchase Price" temporary)
    var
        PurchPriceCalcFunctions_LC: Codeunit "Purch. Price Calc. Functions";
    begin
        // [cronus-object-functions]
        PurchPriceCalcFunctions_LC.FindPurchPrice_FN(ItemJournalLine, TempPurchasePrice);
    end;
}
