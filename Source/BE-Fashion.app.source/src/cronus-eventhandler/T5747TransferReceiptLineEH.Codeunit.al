/// <summary>
/// Codeunit contains event subscribers for table 5747 "Transfer Receipt Line".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407836 T_5747_TransferReceiptLine_EH
{
    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Line", 'OnAfterCopyFromTransferLine', '', false, false)]
    local procedure OnAfterCopyFromTransferLine_FN(var TransferReceiptLine: Record "Transfer Receipt Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.CopyFromTransLineToTransReceiptLine(TransferReceiptLine, TransferLine);
    end;
}

