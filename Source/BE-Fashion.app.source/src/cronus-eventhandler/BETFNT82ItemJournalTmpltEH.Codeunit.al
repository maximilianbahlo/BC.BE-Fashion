/// <summary>
/// Codeunit contains event subscribers for table 82 "Item Journal Template".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407645 "BET FN T82ItemJournalTmpltEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Template", OnAfterValidateType, '', false, false)]
    local procedure OnAfterValidateType(ItemJournalTemplate: Record "Item Journal Template"; SourceCodeSetup: Record "Source Code Setup")
    var
        ItemJournalTemplateFcts_LC: Codeunit "BET FN Item Jnl Tmplt Funcs";
    begin
        // [cronus-object-functions]
        ItemJournalTemplateFcts_LC.OnAfterValidateType(ItemJournalTemplate, SourceCodeSetup);
    end;
}

