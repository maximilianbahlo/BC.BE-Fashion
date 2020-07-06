codeunit 5407749 C_311_ItemCheckAvail_EH
{
    // beterna CLI 09.05.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD311 ausgelagert
    // beterna CLI 13.08.19 Funktionsname (alt: OnItemJnlLineAfterItemNetChange_FN), Parameter und Event angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", 'OnAfterItemJnlLineShowWarning', '', false, false)]
    local procedure OnAfterItemJnlLineShowWarning_FN(var ItemJournalLine: Record "Item Journal Line"; var ItemNetChange: Decimal; var IsHandled: Boolean)
    var
        ItemJnlLineFunctions_LC: Codeunit "Item Jnl. Line Functions";
    begin
        // beterna CLI 13.08.19...
        // ItemJnlLineFunctions_LC.OnItemJnlLineAfterItemNetChange_FN(ItemJnlLine,ItemNetChange,IsHandled);
        ItemJnlLineFunctions_LC.OnItemJnlLineAfterItemNetChange_FN(ItemJournalLine, ItemNetChange, IsHandled);
        // ...beterna CLI 13.08.19
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item-Check Avail.", 'OnBeforeSalesLineShowWarning', '', false, false)]
    local procedure OnBeforeSalesLineShowWarning_FN(SalesLine: Record "Sales Line"; var IsWarning: Boolean; var IsHandled: Boolean)
    var
        ItemCheckAvailFN_LC: Codeunit "Item-Check Avail. FN";
    begin
        ItemCheckAvailFN_LC.SalesLineShowWarning(SalesLine, IsWarning, IsHandled);
    end;
}

