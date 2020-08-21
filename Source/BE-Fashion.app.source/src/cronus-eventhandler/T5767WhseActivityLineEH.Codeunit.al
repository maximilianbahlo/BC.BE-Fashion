/// <summary>
/// Codeunit contains event subscribers for table 5767 "Warehouse Activity Line".
/// </summary>
codeunit 5232646 T_5767_WhseActivityLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Activity Line"; RunTrigger: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 22.08.2019
        // if RunTrigger then  // beterna THK 11.05.20
        WhseActivLineFunctions_LC.OnBeforeInsert_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", 'OnValidateItemNoOnAfterValidateUoMCode', '', false, false)]
    local procedure OnValidateItemNoOnAfterValidateUoMCode(var WarehouseActivityLine: Record "Warehouse Activity Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseActivLineFunctions_LC.OnValidateItemNoOnAfterValidateUoMCode_FN(WarehouseActivityLine, Item, CurrentFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", 'OnValidateBinCodeOnAfterGetBin', '', false, false)]
    local procedure OnValidateBinCodeOnAfterGetBin(var WarehouseActivityLine: Record "Warehouse Activity Line"; Bin: Record Bin)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseActivLineFunctions_LC.OnValidateBinCodeOnAfterGetBin_FN(WarehouseActivityLine, Bin);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", 'OnValidateVariantCodeOnAfterGetItemVariant', '', false, false)]
    local procedure OnValidateVariantCodeOnAfterGetItemVariant(var WarehouseActivityLine: Record "Warehouse Activity Line"; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseActivLineFunctions_LC.OnValidateVariantCodeOnAfterGetItemVariant_FN(WarehouseActivityLine, ItemVariant, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", 'OnBeforeShowDeletedMessage', '', false, false)]
    local procedure OnBeforeShowDeletedMessage_FN(WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // Hide Message when Warehouse Activity Line has been deleted.
        WhseActivLineFunctions_LC.HideMessage(IsHandled);
    end;
}

