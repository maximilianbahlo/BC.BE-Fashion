/// <summary>
/// Codeunit contains event subscribers for codeunit 311 "Item-Check Avail.".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407749 "BET FN C311ItemCheckAvailEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", 'OnAfterItemJnlLineShowWarning', '', false, false)]
    local procedure OnAfterItemJnlLineShowWarning_FN(var ItemJournalLine: Record "Item Journal Line"; var ItemNetChange: Decimal; var IsHandled: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs 2";
    begin
        // [cronus-object-functions] Check availability after quantity is changed.
        ItemJnlLineFunctions_LC.CheckAvailabilityAfterItemNetChange(ItemJournalLine, ItemNetChange, IsHandled);
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", 'OnBeforeSalesLineShowWarning', '', false, false)]
    // local procedure OnBeforeSalesLineShowWarning_FN(SalesLine: Record "Sales Line"; var IsWarning: Boolean; var IsHandled: Boolean)
    // var
    //     ItemCheckAvailFN_LC: Codeunit "BET FN Item Check Available FN";
    // begin
    //     // [cronus-object-functions] Replaces SalesLineShowWarning() from cod 311 "Item-Check Avail."
    //     ItemCheckAvailFN_LC.SalesLineShowWarning(SalesLine, IsWarning, IsHandled);
    // end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", 'OnSalesLineShowWarningOnBeforeShowWarning', '', false, false)]
    local procedure OnSalesLineShowWarningOnBeforeShowWarning(SalesLine: Record "Sales Line"; var ContextInfo: Dictionary of [Text, Text]; OldSalesLine: Record "Sales Line"; var IsWarning: Boolean; var IsHandled: Boolean; var OldItemNetChange: Decimal)
    var
        FNItemCheckAvailableFN: Codeunit "BET FN Item Check Available FN";
    begin
        // [cronus-object-functions] Replaces SalesLineShowWarning() from cod 311 "Item-Check Avail."
        FNItemCheckAvailableFN.SalesLineShowWarning2(SalesLine, OldSalesLine, IsWarning, IsHandled);
    end;


}

