/// <summary>
/// Codeunit contains event subscribers for codeunit 7022 "Item Journal Line - Price".
/// Modules: [fn-core] [price-calculation]
/// </summary>
codeunit 5079268 "BET FN C7022ItemJnlLnPrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Journal Line - Price", OnAfterFillBuffer, '', false, false)]
    local procedure ItemJournalLinePrice_OnAfterFillBuffer(var PriceCalculationBuffer: Record "Price Calculation Buffer"; ItemJournalLine: Record "Item Journal Line")
    var
        BETFNItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        BETFNItemJnlLineFuncs.UseVendorCurrency(PriceCalculationBuffer, ItemJournalLine);
    end;

}
