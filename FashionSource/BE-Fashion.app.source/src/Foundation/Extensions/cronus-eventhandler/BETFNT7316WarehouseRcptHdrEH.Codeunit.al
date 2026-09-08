/// <summary>
/// Codeunit contains event subscribers for table 7316 "Warehouse Receipt Header".
/// Modules: [cronus-object-functions] [edi] [advice]
/// </summary>

codeunit 5407785 "BET FN T7316WarehouseRcptHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Warehouse Receipt Header", OnAfterValidateEvent, "Location Code", false, false)]
    local procedure WarehouseReceiptHeader_OnAfterValidateEvent_LocationCode(var Rec: Record "Warehouse Receipt Header"; var xRec: Record "Warehouse Receipt Header")
    var
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
    begin
        // [advice]
        AdviceMgt_LC.SetCreateAdviceFlagOnValidate(Rec, xRec);
    end;
}

