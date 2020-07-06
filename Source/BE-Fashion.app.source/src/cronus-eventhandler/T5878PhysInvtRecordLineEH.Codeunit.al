codeunit 5232614 T_5878_PhysInvtRecordLine_EH
{
    // beterna CLI 23.08.19 Objekt angelegt, Code-Isolierung: FN-Code aus TAB5878 "Phys. Invt. Record Line" in COD5138721 "Phys. Invt. Record Line Func." ausgelagert
    // beterna KWE 06.01.2020 - Event aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsert_FN(var Rec: Record "Phys. Invt. Record Line"; RunTrigger: Boolean)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        // beterna CLI 23.08.19
        if RunTrigger then
            PhysInvtRecordLineFunc_LC.OnBeforeInsert_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnValidateItemNoOnAfterInitFromTempRecord', '', false, false)]
    local procedure OnValidateItemNoOnAfterInitFromTempRecord(var PhysInvtRecordLine: Record "Phys. Invt. Record Line"; TempPhysInvtRecordLine: Record "Phys. Invt. Record Line" temporary)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        // beterna CLI 23.08.19
        PhysInvtRecordLineFunc_LC.OnValidateItemNoOnAfterInitFromTempRecord_FN(PhysInvtRecordLine, TempPhysInvtRecordLine);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnAfterValidateEvent', 'Item No.', false, false)]
    local procedure OnAfterValidateItemNo_FN(var Rec: Record "Phys. Invt. Record Line"; var xRec: Record "Phys. Invt. Record Line"; CurrFieldNo: Integer)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        // beterna CLI 23.08.19
        PhysInvtRecordLineFunc_LC.OnAfterValidateItemNo_FN(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Line", 'OnAfterValidateEvent', 'Variant Code', false, false)]
    local procedure OnAfterValidateVariantCode_FN(var Rec: Record "Phys. Invt. Record Line"; var xRec: Record "Phys. Invt. Record Line"; CurrFieldNo: Integer)
    var
        PhysInvtRecordLineFunc_LC: Codeunit "Phys. Invt. Record Line Func.";
    begin
        // beterna CLI 23.08.19
        PhysInvtRecordLineFunc_LC.OnAfterValidateVariantCode_FN(Rec);
    end;
}

