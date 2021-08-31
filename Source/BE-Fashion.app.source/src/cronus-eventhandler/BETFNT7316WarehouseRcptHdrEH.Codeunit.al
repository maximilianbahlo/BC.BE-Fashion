/// <summary>
/// Codeunit contains event subscribers for table 7316 "Warehouse Receipt Header".
/// Modules: [cronus-object-functions] [edi] [advice]
/// </summary>
codeunit 5407785 "BET FN T7316WarehouseRcptHdrEH"
{

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", 'OnBeforeErrorIfUserIsNotWhseEmployee', '', false, false)]
    local procedure OnBeforeErrorIfUserIsNotWhseEmployee(LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDelete(var Rec: Record "Warehouse Receipt Header"; RunTrigger: Boolean)
    var
        INDESADVMgt_LC: Codeunit "BET FN IN DESADV Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [edi] Clear link to whse receipt header on in desadv.
            INDESADVMgt_LC.ClearAssignedINDESADV(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", 'OnAfterValidateEvent', 'Location Code', false, false)]
    local procedure OnAfterValidateLocationCode(var Rec: Record "Warehouse Receipt Header"; var xRec: Record "Warehouse Receipt Header"; CurrFieldNo: Integer)
    var
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
    begin
        // [advice]
        AdviceMgt_LC.SetCreateAdviceFlagOnValidate(Rec, xRec);
    end;
}

