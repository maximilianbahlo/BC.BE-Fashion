codeunit 5407749 C_311_ItemCheckAvail_EH
{
    // beterna CLI 09.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD311 ausgelagert
    // beterna CLI 13.08.19 Funktionsname (alt: OnItemJnlLineAfterItemNetChange_FN), Parameter und Event angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 311, 'OnAfterItemJnlLineShowWarning', '', false, false)]
    local procedure OnAfterItemJnlLineShowWarning_FN(var ItemJournalLine: Record "Item Journal Line"; var ItemNetChange: Decimal; var IsHandled: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "Item Jnl. Line Functions";
    begin
        // beterna CLI 13.08.19...
        // ItemJnlLineFunctions_LC.OnItemJnlLineAfterItemNetChange_FN(ItemJnlLine,ItemNetChange,IsHandled);
        ItemJnlLineFunctions_LC.OnItemJnlLineAfterItemNetChange_FN(ItemJournalLine, ItemNetChange, IsHandled);
        // ...beterna CLI 13.08.19
    end;

    [EventSubscriber(ObjectType::Codeunit, 311, 'OnSalesLineShowWarning_FN', '', false, false)]
    local procedure OnSalesLineShowWarning_FN(var SalesLine: Record "Sales Line"; var OldSalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "Item Jnl. Line Functions";
    begin
        ItemJnlLineFunctions_LC.CheckSalesLineAvailability_FN(SalesLine, OldSalesLine, IsHandled);
    end;
}

