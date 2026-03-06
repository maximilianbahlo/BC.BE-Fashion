/// <summary>
/// Codeunit contains event subscribers for table 82 "Item Journal Template".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407645 "BET FN T82ItemJournalTmpltEH"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#47125 Pending removal - Use standard page Item Journal (40, Worksheet) (will be removed on version 30.0)';
    ObsoleteTag = '27.1';

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Template", OnAfterValidateType, '', false, false)]
    local procedure OnAfterValidateType(var ItemJournalTemplate: Record "Item Journal Template"; SourceCodeSetup: Record "Source Code Setup")
    var
        ItemJournalTemplateFcts_LC: Codeunit "BET FN Item Jnl Tmplt Funcs";
    begin
        // [cronus-object-functions]
#pragma warning disable AL0432
        ItemJournalTemplateFcts_LC.OnAfterValidateType(ItemJournalTemplate, SourceCodeSetup);
#pragma warning restore AL0432
    end;
}

