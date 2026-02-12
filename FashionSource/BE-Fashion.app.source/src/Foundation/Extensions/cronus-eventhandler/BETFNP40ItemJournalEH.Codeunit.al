codeunit 5232708 "BET FN P40ItemJournalEH"
{
    Access = Public;

    /// <summary>
    /// Codeunit contains event subscribers for page 40 "Item Journal".
    /// Modules: [cronus-object-functions]
    /// </summary>

    [EventSubscriber(ObjectType::Page, Page::"Item Journal", OnAfterValidateEvent, EntryType, false, false)]
    local procedure OnAfterValidateEventEntryType(var Rec: Record "Item Journal Line"; var xRec: Record "Item Journal Line")
    var
        ItemJnlLineFuncs: Codeunit "BET FN Item Jnl Line Funcs";
    begin
        ItemJnlLineFuncs.ValidateShadowStock(Rec, xRec, Rec.FieldNo("Entry Type"));
    end;
}