codeunit 5232708 "BET FN P40ItemJournalEH"
{
    Access = Public;

    /// <summary>
    /// Codeunit contains event subscribers for page 40 "Item Journal".
    /// Modules: [cronus-object-functions]
    /// Handles entry type validation on the item journal page.
    /// </summary>
    /// <param name="Rec">Current item journal line after validation.</param>
    /// <param name="xRec">Previous item journal line before validation.</param>
    [EventSubscriber(ObjectType::Page, Page::"Item Journal", OnAfterValidateEvent, EntryType, false, false)]
    local procedure ItemJournal_OnAfterValidateEvent_EntryType(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line")
    var
        ItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        ItemJnlLineFuncs.ValidateShadowStock(Rec, xRec, Rec.FieldNo("Entry Type"));
    end;
}