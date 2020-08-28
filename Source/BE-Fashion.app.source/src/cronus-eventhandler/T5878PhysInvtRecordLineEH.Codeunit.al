/// <summary>
/// Codeunit contains event subscribers for table 5878 "Phys. Invt. Record Line".
/// Modules: [cronus-object-functions] [consignment]
/// </summary>
codeunit 5232614 T_5878_PhysInvtRecordLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert_FN(var Rec: Record "Phys. Invt. Record Line"; RunTrigger: Boolean)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        if RunTrigger then
            // [cronus-object-functions]
            PhysInvtRecordLineFunc_LC.FillFNFielsOnPhysInvtRecordLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnValidateItemNoOnAfterInitFromTempRecord', '', false, false)]
    local procedure OnValidateItemNoOnAfterInitFromTempRecord(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; TempPhysInvtRecordLine: Record "Phys. Invt. Record Line" temporary)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        // [cronus-object-functions] Copy values from TempPhysInvtRecordLine.
        PhysInvtRecordLineFunc_LC.FillFNFielsOnPhysInvtRecordLineFromTempRec(PhysInvtRecordLine, TempPhysInvtRecordLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo_FN(var Rec: Record "Phys. Invt. Record Line"; var xRec: Record "Phys. Invt. Record Line"; CurrFieldNo: Integer)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
        ConsignmentMgt_LC: Codeunit "Consignment Mgt.";
    begin
        // [cronus-object-functions]
        PhysInvtRecordLineFunc_LC.OnAfterValidateItemNo_FN(Rec);

        // [consignment] Konsignationstyp & ggf. abweichende Buchungsgruppen holen.
        ConsignmentMgt_LC.SetConsignmentValuesOnPhyInventoryRecordingOrderLine(Rec, Rec.FieldNo("Item No."));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode_FN(var Rec: Record "Phys. Invt. Record Line"; var xRec: Record "Phys. Invt. Record Line"; CurrFieldNo: Integer)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        // [cronus-object-functions] Fill colour, size run, size, ean.
        PhysInvtRecordLineFunc_LC.OnAfterValidateVariantCode_FN(Rec);
    end;
}

