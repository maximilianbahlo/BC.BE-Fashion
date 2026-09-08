/// <summary>
/// Codeunit contains event subscribers for table 5747 "Transfer Receipt Line".
/// Modules: [cronus-object-functions] 
/// </summary>
codeunit 5407836 "BET FN T5747TransferRcptLnEH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Line", OnAfterCopyFromTransferLine, '', false, false)]
    local procedure TransferReceiptLine_OnAfterCopyFromTransferLine(var TransferReceiptLine: Record "Transfer Receipt Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "BET FN Transfer Line Functions";
    begin
        // [cronus-object-functions]
        TransferLineFunctions_LC.CopyFromTransLineToTransReceiptLine(TransferReceiptLine, TransferLine);
    end;
}

