/// <summary>
/// Codeunit contains event subscribers for table 99000772 "Production BOM Line".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5079219 "BET FN T99000772ProdBOMLineEH"
{
    Access = Public;


    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnBeforeDeleteEvent, '', false, false)]
    local procedure ProductionBOMLine_OnBeforeDeleteEvent(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProductionBOMLineFunctions_LC: Codeunit "BET FN Production BOM Ln Funcs";
    begin
        // [cronus-object-functions]
        if RunTrigger and not Rec.IsTemporary() then
            ProductionBOMLineFunctions_LC.DeleteAssignedData(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnBeforeInsertEvent, '', false, false)]
    local procedure ProductionBOMLine_OnBeforeInsertEvent(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProductionBOMLineFunctions_LC: Codeunit "BET FN Production BOM Ln Funcs";
    begin
        // [cronus-object-functions]
        ProductionBOMLineFunctions_LC.CheckProductionBOMNo(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnAfterInsertEvent, '', false, false)]
    local procedure ProductionBOMLine_OnAfterInsertEvent(var Rec: Record "Production BOM Line"; RunTrigger: Boolean)
    var
        ProductionBOMLineFunctions_LC: Codeunit "BET FN Production BOM Ln Funcs";
    begin
        // [cronus-object-functions]
        ProductionBOMLineFunctions_LC.OnAfterInsert_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnBeforeValidateEvent, "No.", false, false)]
    local procedure ProductionBOMLine_OnBeforeValidateEvent_No(var Rec: Record "Production BOM Line")
    var
        ProductionBOMLineFunctions_LC: Codeunit "BET FN Production BOM Ln Funcs";
    begin
        // [cronus-object-functions]
        ProductionBOMLineFunctions_LC.OnBeforeValidateNo_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Production BOM Line", OnValidateNoOnAfterAssignItemFields, '', false, false)]
    local procedure ProductionBOMLine_OnValidateNoOnAfterAssignItemFields(var ProductionBOMLine: Record "Production BOM Line"; Item: Record Item)
    var
        ProductionBOMLineFunctions_LC: Codeunit "BET FN Production BOM Ln Funcs";
    begin
        // [cronus-object-functions]
        ProductionBOMLineFunctions_LC.OnValidateNoOnAfterAssignItemFields_FN(ProductionBOMLine, Item);
    end;
}
