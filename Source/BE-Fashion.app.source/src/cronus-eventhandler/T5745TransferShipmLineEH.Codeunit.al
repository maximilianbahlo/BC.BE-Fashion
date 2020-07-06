codeunit 5407834 T_5745_TransferShipmLine_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T5745


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Line", 'OnAfterCopyFromTransferLine', '', false, false)]
    local procedure OnAfterCopyFromTransferLine_FN(var TransferShipmentLine: Record "Transfer Shipment Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        TransferLineFunctions_LC.CopyFromTransLineToTransShipLine(TransferShipmentLine, TransferLine);  // beterna USC 01.02.2018
    end;
}

