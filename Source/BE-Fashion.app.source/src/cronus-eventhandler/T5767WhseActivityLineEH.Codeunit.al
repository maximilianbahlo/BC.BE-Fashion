codeunit 5232646 T_5767_WhseActivityLine_EH
{
    // beterna KWE 20.08.2019 - angelegt
    // beterna KWE 22.08.2019 - "OnBeforeInsert", "OnBeforeDelete" angelegt
    // beterna KWE 27.08.2019 - "OnValidateItemNoOnAfterValidateUoMCode_FN", "OnValidateBinCodeOnAfterGetBin_FN",
    //                          "OnValidateVariantCodeOnAfterGetItemVariant_FN" angelegt
    // beterna KWE 28.08.2019 - "OnDeleteRelatedWhseActivLinesOnBeforeConfirm_FN", "OnDeleteRelatedWhseActivLinesOnBeforeConfirmDeleteLine_FN"
    //                          "OnDeleteRelatedWhseActivLinesOnBeforeMessage_FN" angelegt
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnBeforeDeleteRelatedWhseActivLines', '', false, false)]
    local procedure OnBeforeDeleteRelatedWhseActivLines(var WhseActivLine: Record "Warehouse Activity Line"; CalledFromHeader: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna KWE 20.08.2019
        WMSManagementFunctions_LC.OnBeforeDeleteRelatedWhseActivLines_FN(WhseActivLine, CalledFromHeader);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert(var Rec: Record "Warehouse Activity Line"; RunTrigger: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            WhseActivLineFunctions_LC.OnBeforeInsert_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Warehouse Activity Line"; RunTrigger: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 22.08.2019
        if RunTrigger then
            WhseActivLineFunctions_LC.OnBeforeDelete_FN(Rec, RunTrigger);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnValidateItemNoOnAfterValidateUoMCode', '', false, false)]
    local procedure OnValidateItemNoOnAfterValidateUoMCode(var WarehouseActivityLine: Record "Warehouse Activity Line"; Item: Record Item; CurrentFieldNo: Integer)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseActivLineFunctions_LC.OnValidateItemNoOnAfterValidateUoMCode_FN(WarehouseActivityLine, Item, CurrentFieldNo);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnValidateBinCodeOnAfterGetBin', '', false, false)]
    local procedure OnValidateBinCodeOnAfterGetBin(var WarehouseActivityLine: Record "Warehouse Activity Line"; Bin: Record Bin)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseActivLineFunctions_LC.OnValidateBinCodeOnAfterGetBin_FN(WarehouseActivityLine, Bin);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnValidateVariantCodeOnAfterGetItemVariant', '', false, false)]
    local procedure OnValidateVariantCodeOnAfterGetItemVariant(var WarehouseActivityLine: Record "Warehouse Activity Line"; ItemVariant: Record "Item Variant"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 27.08.2019
        WhseActivLineFunctions_LC.OnValidateVariantCodeOnAfterGetItemVariant_FN(WarehouseActivityLine, ItemVariant, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnBeforeConfirmWhseActivLinesDeletionRecreate', '', false, false)]
    local procedure OnBeforeConfirmWhseActivLinesDeletionRecreate(WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 28.08.2019
        WhseActivLineFunctions_LC.OnBeforeConfirmWhseActivLinesDeletionRecreate_FN(WarehouseActivityLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnBeforeConfirmWhseActivLinesDeletionOutOfBalance', '', false, false)]
    local procedure OnBeforeConfirmWhseActivLinesDeletionOutOfBalance(WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 28.08.2019
        WhseActivLineFunctions_LC.OnBeforeConfirmWhseActivLinesDeletionOutOfBalance_FN(WarehouseActivityLine, IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, 5767, 'OnBeforeShowDeletedMessage', '', false, false)]
    local procedure OnBeforeShowDeletedMessage(WarehouseActivityLine: Record "Warehouse Activity Line"; var IsHandled: Boolean)
    var
        WhseActivLineFunctions_LC: Codeunit "Whse.Activ.-Line Functions";
    begin
        // beterna KWE 28.08.2019
        WhseActivLineFunctions_LC.OnBeforeShowDeletedMessage_FN(WarehouseActivityLine, IsHandled);
    end;
}

