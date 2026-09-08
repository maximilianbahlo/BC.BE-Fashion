/// <summary>
/// Codeunit contains event subscribers for table 5877 "Phys. Invt. Record Header".
/// Modules: [cronus-object-functions]
/// </summary>
codeunit 5407778 "BET FN T5877PhysInvtRecHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Record Header", OnBeforeInsertEvent, '', false, false)]
    local procedure PhysInvtRecordHeader_OnBeforeInsertEvent(var Rec: Record "Phys. Invt. Record Header"; RunTrigger: Boolean)
    var
        PhysInvtRecordHeaderFunc_LC: Codeunit "BET FN Phys Invt Rec Hdr Func";
    begin
        if RunTrigger then
            // [cronus-object-functions]
            PhysInvtRecordHeaderFunc_LC.FillFNFieldsOnPhysInvtRecordHeader(Rec);
    end;
}

