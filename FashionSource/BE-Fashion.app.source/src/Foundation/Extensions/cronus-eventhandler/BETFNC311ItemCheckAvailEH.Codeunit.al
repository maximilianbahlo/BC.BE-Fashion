/// <summary>
/// Codeunit contains event subscribers for codeunit 311 "Item-Check Avail.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407749 "BET FN C311ItemCheckAvailEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", OnAfterItemJnlLineShowWarning, '', false, false)]
    local procedure ItemCheckAvail_OnAfterItemJnlLineShowWarning(var ItemJournalLine: Record "Item Journal Line"; var ItemNetChange: Decimal; var IsHandled: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        // [cronus-object-functions] Check availability after quantity is changed.
        ItemJnlLineFunctions_LC.CheckAvailabilityAfterItemNetChange(ItemJournalLine, ItemNetChange, IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", OnSalesLineShowWarningOnBeforeShowWarning, '', false, false)]
    local procedure ItemCheckAvail_OnSalesLineShowWarningOnBeforeShowWarning(SalesLine: Record "Sales Line"; OldSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        FNItemCheckAvailableFN: Codeunit "BET FN Item Check Available FN";
    begin
        // [cronus-object-functions] Replaces SalesLineShowWarning() from cod 311 "Item-Check Avail."
        FNItemCheckAvailableFN.SalesLineShowWarning(SalesLine, OldSalesLine, IsHandled);
    end;


}

