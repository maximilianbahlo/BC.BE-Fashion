/// <summary>
/// Codeunit contains event subscribers for table 82 "Item Journal Template".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407645 T_82_ItemJournalTemplate_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Item Journal Template", 'OnAfterValidateType', '', false, false)]
    local procedure OnAfterValidateType(ItemJournalTemplate: Record "Item Journal Template"; SourceCodeSetup: Record "Source Code Setup")
    var
        ItemJournalTemplateFcts_LC: Codeunit "Item Journal Template Fcts.";
    begin
        // [cronus-object-functions]
        ItemJournalTemplateFcts_LC.OnAfterValidateType(ItemJournalTemplate, SourceCodeSetup);
    end;
}

