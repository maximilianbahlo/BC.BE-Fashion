/// <summary>
/// Codeunit contains event subscribers for table 5746 "Transfer Receipt Header".
/// </summary>
codeunit 5407835 T_5746_TransReceiptHeader_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Header", 'OnAfterCopyFromTransferHeader', '', false, false)]
    local procedure OnAfterCopyFromTransferHeader_FN(var TransferReceiptHeader: Record "Transfer Receipt Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "Transfer Header Functions";
    begin
        TransferHeaderFunctions_LC.CopyFromTransHeaderToTransRecHeader(TransferReceiptHeader, TransferHeader);  // beterna USC 01.02.2018
    end;
}

