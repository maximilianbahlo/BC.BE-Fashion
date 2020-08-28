/// <summary>
/// Codeunit contains event subscribers for table 5745 "Transfer Shipment Line".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407834 T_5745_TransferShipmLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Line", 'OnAfterCopyFromTransferLine', '', false, false)]
    local procedure OnAfterCopyFromTransferLine_FN(var TransferShipmentLine: Record "Transfer Shipment Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.CopyFromTransLineToTransShipLine(TransferShipmentLine, TransferLine);
    end;
}

