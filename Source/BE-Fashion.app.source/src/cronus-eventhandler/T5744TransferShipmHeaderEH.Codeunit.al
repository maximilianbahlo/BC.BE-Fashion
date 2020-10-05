/// <summary>
/// Codeunit contains event subscribers for table 5744 "Transfer Shipment Header".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407833 T_5744_TransferShipmHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Header", 'OnAfterCopyFromTransferHeader', '', false, false)]
    local procedure OnAfterCopyFromTransferHeader_FN(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        // [cronus-object-functions] FN Feldübertragungen auf Geb. Umlag.-Ausgang.
        TransferHeaderFunctions_LC.CopyFromTransHeaderToTransShipHeader(TransferShipmentHeader, TransferHeader);
    end;
}

