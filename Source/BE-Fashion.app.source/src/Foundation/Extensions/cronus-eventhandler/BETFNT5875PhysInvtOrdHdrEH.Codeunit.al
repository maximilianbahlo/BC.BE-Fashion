/// <summary>
/// Codeunit contains event subscribers for table 5875 "Phys. Invt. Order Header".
/// Modules: [phys-invt] 
/// </summary>
codeunit 5407779 "BET FN T5875PhysInvtOrdHdrEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Header", OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDelete_FN(var Rec: Record "Phys. Invt. Order Header"; RunTrigger: Boolean)
    var
        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [phys-invt] 
            PhysInventoryMgt_LC.DeletePhysInvtMgtByInvtOrder(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Header", OnAfterInitRecord, '', false, false)]
    local procedure OnAfterInitRecord_FN(var PhysInvtOrderHeader: Record "Phys. Invt. Order Header")
    var
        PhysInventoryMgt_LC: Codeunit "BET FN Physical Inventory Mgt";
    begin
        // [phys-invt] Fill "Gen. Bus. Posting Group" on Phys. Invt. Order Header.
        PhysInventoryMgt_LC.FillGenBusPostingGroup(PhysInvtOrderHeader);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Phys. Invt. Order Header", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure OnAfterValidateLocationCode(var Rec: Record "Phys. Invt. Order Header"; var xRec: Record "Phys. Invt. Order Header"; CurrFieldNo: Integer);
    var
        PhysInvtOrderHeaderFunc_LC: Codeunit "BET FN Phys Invt Ord Hdr Func";
    begin
        // [phys-invt]
        PhysInvtOrderHeaderFunc_LC.FillGenBusPostingGroup(Rec);
    end;

}

