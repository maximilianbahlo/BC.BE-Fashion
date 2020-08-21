/// <summary>
/// Codeunit contains event subscribers for table 5745 "Transfer Shipment Line".
/// </summary>
codeunit 5407834 T_5745_TransferShipmLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Line", 'OnAfterCopyFromTransferLine', '', false, false)]
    local procedure OnAfterCopyFromTransferLine_FN(var TransferShipmentLine: Record "Transfer Shipment Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        TransferLineFunctions_LC.CopyFromTransLineToTransShipLine(TransferShipmentLine, TransferLine);  // beterna USC 01.02.2018
    end;
}

