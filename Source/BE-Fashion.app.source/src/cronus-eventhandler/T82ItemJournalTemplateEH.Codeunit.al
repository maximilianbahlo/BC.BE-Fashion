codeunit 5407645 T_82_ItemJournalTemplate_EH
{
    // beterna KWE 30.08.2019 - angelegt
    // beterna KWE 06.01.2020 - Event angepasst


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Journal Template", 'OnAfterValidateType', '', false, false)]
    local procedure OnAfterValidateType(ItemJournalTemplate: Record "Item Journal Template"; SourceCodeSetup: Record "Source Code Setup")
    var
        ItemJournalTemplateFcts_LC: Codeunit "Item Journal Template Fcts.";
    begin
        // beterna KWE 30.08.2019
        ItemJournalTemplateFcts_LC.OnAfterValidateType(ItemJournalTemplate, SourceCodeSetup);
    end;
}

