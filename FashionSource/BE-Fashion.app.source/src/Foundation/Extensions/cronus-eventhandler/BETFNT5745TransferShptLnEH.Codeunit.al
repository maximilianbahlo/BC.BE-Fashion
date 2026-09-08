/// <summary>
/// Codeunit contains event subscribers for table 5745 "Transfer Shipment Line".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407834 "BET FN T5745TransferShptLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Line", OnAfterCopyFromTransferLine, '', false, false)]
    local procedure TransferShipmentLine_OnAfterCopyFromTransferLine(var TransferShipmentLine: Record "Transfer Shipment Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.CopyFromTransLineToTransShipLine(TransferShipmentLine, TransferLine);
    end;
}

