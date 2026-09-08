/// <summary>
/// Codeunit contains event subscribers for table 5722 "Item Category".
/// Modules: [cronus-object-functions] [replenishment]
/// </summary>
codeunit 5407851 "BET FN T5722ItemCategoryEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Item Category", OnAfterDeleteEvent, '', false, false)]
    local procedure ItemCategory_OnAfterDeleteEvent(var Rec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "BET FN Item Category Functions";
        ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [cronus-object-functions] Delete "Fashion Default Dimension" for Rec.
            ItemCategoryFunctions_LC.DeleteFashionDefaultDimFromItemCategory(Rec);

            // [cronus-object-functions] Delete assigned data.
            ItemCategoryFunctions_LC.DeleteAssignedData(Rec);

            // [replenishment] Delete nos correction factors.
            ReplenishmentMgt_LC.DeleteNOSCorrectionFactors(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", OnBeforeRenameEvent, '', false, false)]
    local procedure ItemCategory_OnBeforeRenameEvent(var Rec: Record "Item Category"; var xRec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "BET FN Item Category Functions";
    begin
        if RunTrigger then
            // [cronus-object-functions] Forbid rename
            ItemCategoryFunctions_LC.ForbidRename(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Item Category", OnBeforeDeleteEvent, '', false, false)]
    local procedure ItemCategory_OnBeforeDeleteEvent(var Rec: Record "Item Category"; RunTrigger: Boolean)
    var
        ItemCategoryFunctions_LC: Codeunit "BET FN Item Category Functions";
    begin
        // [cronus-object-functions] Check if deletion is allowed.
        if RunTrigger then
            ItemCategoryFunctions_LC.CheckIfDeletionIsAllowed(Rec);
    end;

}

