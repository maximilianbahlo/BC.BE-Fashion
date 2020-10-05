/// <summary>
/// Codeunit contains event subscribers for table 5877 "Phys. Invt. Record Header".
/// Modules: [cronus-object-functions]
/// </summary>
Codeunit 5407778 T_5877_PhysInvtRecordHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Header", 'OnBeforeInsertEvent', '', false, false)]
    local procedure OnBeforeInsertEvent_FN(var Rec: Record "Phys. Invt. Record Header"; RunTrigger: Boolean)
    var
        PhysInvtRecordHeaderFunc_LC: Codeunit "Phys. Invt. Record Header Func";
    begin
        if RunTrigger then
            // [cronus-object-functions]
            PhysInvtRecordHeaderFunc_LC.FillFNFieldsOnPhysInvtRecordHeader(Rec);
    end;
}

