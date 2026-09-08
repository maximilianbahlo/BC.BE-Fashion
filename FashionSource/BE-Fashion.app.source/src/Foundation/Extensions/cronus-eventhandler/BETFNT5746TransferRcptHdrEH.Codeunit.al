/// <summary>
/// Codeunit contains event subscribers for table 5746 "Transfer Receipt Header".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407835 "BET FN T5746TransferRcptHdrEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Header", OnAfterCopyFromTransferHeader, '', false, false)]
    local procedure TransferReceiptHeader_OnAfterCopyFromTransferHeader(var TransferReceiptHeader: Record "Transfer Receipt Header"; TransferHeader: Record "Transfer Header")
    var
        TransferHeaderFunctions_LC: Codeunit "BET FN Transfer Header Funcs";
    begin
        // [cronus-object-functions]
        TransferHeaderFunctions_LC.CopyFromTransHeaderToTransRecHeader(TransferReceiptHeader, TransferHeader);
    end;
}

