codeunit 5407851 T_5722_ItemCategory_EH
{
    // beterna CLI 02.11.18 Object created
    // beterna KWE 19.08.2019 - "OnBeforeRename", "OnBeforeDelete", "OnAfterDelete" angelegt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteItemCategory(var Rec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "Item Category Functions";
    begin
        if RunTrigger then
            ItemCategoryFunctions_LC.DeleteFashionDefaultDimFromItemCategory(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", 'OnBeforeRenameEvent', '', false, false)]
    local procedure OnBeforeRename(var Rec: Record "Item Category"; var xRec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "Item Category Functions";
    begin
        // beterna KWE 19.08.2019
        if RunTrigger then
            ItemCategoryFunctions_LC.OnBeforeRename_FN(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "Item Category Functions";
    begin
        // beterna KWE 19.08.2019
        if RunTrigger then
            ItemCategoryFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDelete(var Rec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "Item Category Functions";
    begin
        // beterna KWE 19.08.2019
        if RunTrigger then
            ItemCategoryFunctions_LC.OnAfterDelete_FN(Rec);
    end;
}

