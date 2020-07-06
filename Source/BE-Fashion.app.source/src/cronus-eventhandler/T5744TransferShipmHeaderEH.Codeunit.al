codeunit 5407833 T_5744_TransferShipmHeader_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T5744


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Shipment Header", 'OnAfterCopyFromTransferHeader', '', false, false)]
    local procedure OnAfterCopyFromTransferHeader_FN(var TransferShipmentHeader: Record "Transfer Shipment Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        TransferHeaderFunctions_LC.CopyFromTransHeaderToTransShipHeader(TransferShipmentHeader, TransferHeader);  // beterna USC 01.02.2018
    end;
}

