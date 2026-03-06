/// <summary>
/// Codeunit contains event subscribers for table 5767 "Warehouse Activity Line".
/// Modules: [cronus-object-functions] [pmde]
/// </summary>
codeunit 5232646 "BET FN T5767WarehouseActivLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", OnBeforeInsertEvent, '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Activity Line"; RunTrigger: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions] Set colour, size run, size.
        WhseActivLineFunctions_LC.VerifyFashionAttributesOnBeforeInsert(Rec);

        if RunTrigger then
            // [cronus-object-functions] 
            WhseActivLineFunctions_LC.SetProcessType(Rec)
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", OnValidateItemNoOnAfterValidateUoMCode, '', false, false)]
    local procedure OnValidateItemNoOnAfterValidateUoMCode(var WarehouseActivityLine: Record "Warehouse Activity Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions] 
        WhseActivLineFunctions_LC.OnValidateItemNoOnAfterValidateUoMCode_FN(WarehouseActivityLine, Item, CurrentFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", OnValidateBinCodeOnAfterGetBin, '', false, false)]
    local procedure OnValidateBinCodeOnAfterGetBin(var WarehouseActivityLine: Record "Warehouse Activity Line"; Bin: Record Bin)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions] 
        WhseActivLineFunctions_LC.FillZoneCode(WarehouseActivityLine, Bin);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", OnValidateVariantCodeOnAfterGetItemVariant, '', false, false)]
    local procedure OnValidateVariantCodeOnAfterGetItemVariant(var WarehouseActivityLine: Record "Warehouse Activity Line"; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseActivLineFunctions_LC.VerifyFashionAttributesOnAfterGetItemVariant(WarehouseActivityLine, ItemVariant, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", OnBeforeShowDeletedMessage, '', false, false)]
    local procedure OnBeforeShowDeletedMessage_FN(var WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [cronus-object-functions] Hide Message when Warehouse Activity Line has been deleted.
        WhseActivLineFunctions_LC.HideMessage(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Activity Line", OnAfterTransferFromPickWkshLine, '', false, false)]
    local procedure OnAfterTransferFromPickWkshLine(var WarehouseActivityLine: Record "Warehouse Activity Line"; WhseWorksheetLine: Record "Whse. Worksheet Line")
    var
        WhseActivLineFunctions_LC: Codeunit "BET FN Whse Activity Ln Funcs";
    begin
        // [pmde]
        WhseActivLineFunctions_LC.FillPickWkshLine(WarehouseActivityLine, WhseWorksheetLine);
    end;
}

