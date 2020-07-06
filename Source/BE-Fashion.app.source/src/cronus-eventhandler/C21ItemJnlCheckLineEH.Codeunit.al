codeunit 5407737 C_21_ItemJnlCheckLine_EH
{
    // beterna SKe 03.04.2019 #11588 #11587 Objekt angelegt.
    // beterna SKe 15.04.2019 OnBeforeCheckDimensions_FN.


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", 'OnAfterCheckItemJnlLine', '', false, false)]
    local procedure OnAfterCheckItemJnlLine_FN(var ItemJnlLine: Record "Item Journal Line")
    var
        ItemJnlCheckLineFunctions_LC: Codeunit "Item Jnl.-Check Line Functions";
    begin
        // Fashion Prüfungen ausführen
        ItemJnlCheckLineFunctions_LC.CallFashionCheckMgt(ItemJnlLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", 'OnBeforeCheckDimensions', '', false, false)]
    local procedure OnBeforeCheckDimensions_FN(var ItemJournalLine: Record "Item Journal Line"; CalledFromAdjustment: Boolean; var IsHandled: Boolean)
    var
        ItemJnlCheckLineFunctions_LC: Codeunit "Item Jnl.-Check Line Functions";
    begin
        // Fashion Dimensionsprüfung
        ItemJnlCheckLineFunctions_LC.CheckDimensions_FN(ItemJournalLine, CalledFromAdjustment, IsHandled);
    end;
}

