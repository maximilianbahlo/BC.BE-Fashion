codeunit 5407835 T_5746_TransReceiptHeader_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T5746


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Header", 'OnAfterCopyFromTransferHeader', '', false, false)]
    local procedure OnAfterCopyFromTransferHeader_FN(var TransferReceiptHeader: Record "Transfer Receipt Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        TransferHeaderFunctions_LC.CopyFromTransHeaderToTransRecHeader(TransferReceiptHeader, TransferHeader);  // beterna USC 01.02.2018
    end;
}

