codeunit 5407836 T_5747_TransferReceiptLine_EH
{
    // beterna USC 01.02.18 Objekt angelegt
    // beterna USC 01.02.18 Auslagerung aus T5747


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Transfer Receipt Line", 'OnAfterCopyFromTransferLine', '', false, false)]
    local procedure OnAfterCopyFromTransferLine_FN(var TransferReceiptLine: Record "Transfer Receipt Line"; TransferLine: Record "Transfer Line")
    var
        TransferLineFunctions_LC: Codeunit "Transfer Line Functions";
    begin
        TransferLineFunctions_LC.CopyFromTransLineToTransReceiptLine(TransferReceiptLine, TransferLine);  // beterna USC 01.02.2018
    end;
}

