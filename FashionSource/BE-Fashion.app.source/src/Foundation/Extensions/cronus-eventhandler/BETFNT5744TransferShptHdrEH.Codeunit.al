/// <summary>
/// Codeunit contains event subscribers for table 5744 "Transfer Shipment Header".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407833 "BET FN T5744TransferShptHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Header", OnAfterCopyFromTransferHeader, '', false, false)]
    local procedure TransferShipmentHeader_OnAfterCopyFromTransferHeader(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions] FN Feldübertragungen auf Geb. Umlag.-Ausgang.
        TransferHeaderFunctions_LC.CopyFromTransHeaderToTransShipHeader(TransferShipmentHeader, TransferHeader);
    end;
}

