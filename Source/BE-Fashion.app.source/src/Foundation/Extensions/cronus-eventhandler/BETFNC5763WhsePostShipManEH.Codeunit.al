/// <summary>
/// Codeunit BET FN C5763WhsePostShipManEH (ID 5079477).
/// </summary>
codeunit 5079477 "BET FN C5763WhsePostShipManEH"
{
    EventSubscriberInstance = Manual;
    Access = Public;
    Permissions = tabledata "Warehouse Shipment Header" = r;

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// SetWarehouseShipmentHeaderNo.
    /// </summary>
    /// <param name="WarehouseShipmentHeaderNo">Code[20].</param>
    procedure SetWarehouseShipmentHeaderNo(WarehouseShipmentHeaderNo: Code[20])
    begin
        Clear(WarehouseShipmentHeader);

        if WarehouseShipmentHeader.Get(WarehouseShipmentHeaderNo) then;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Transfer Whse. Post Shipment", OnBeforePostSourceTransferDocument, '', false, false)]
    local procedure OnBeforePostSourceTransferDocument(var TransferPostShipment: Codeunit "TransferOrder-Post Shipment"; var TransHeader: Record "Transfer Header"; var CounterSourceDocOK: Integer; var IsHandled: Boolean)
    var
        BETFNWhsePostShptFuncs: Codeunit "BET FN Whse Post Shpt Funcs";
    begin
        if IsHandled then
            exit;

        IsHandled := BETFNWhsePostShptFuncs.PostDirectTransfer(WarehouseShipmentHeader, TransHeader, CounterSourceDocOK);
    end;

    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
}