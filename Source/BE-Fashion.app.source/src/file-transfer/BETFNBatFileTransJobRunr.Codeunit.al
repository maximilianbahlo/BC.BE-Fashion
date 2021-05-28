#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407723 "BET FN Bat File Trans Job Runr"
{
    // beterna StK 13.10.17 - Erstellt

    TableNo = "Job Queue Entry";

    trigger OnRun()
    begin
        RunWithCheck(Rec);
    end;

    local procedure RunWithCheck(var JobQueueEntry_PT: Record "Job Queue Entry")
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
        FileTransferHeader2_LT: Record "BET FN File Transfer Header";
        TableNo_L: Integer;
    begin
        FileTransferHeader_LT.Reset();
        FileTransferHeader_LT.SetCurrentKey(Sequence, "Source Table No.", Status);
        if JobQueueEntry_PT."Parameter String" <> '' then begin
            Evaluate(TableNo_L, JobQueueEntry_PT."Parameter String");
            FileTransferHeader_LT.SetRange("Source Table No.", TableNo_L);
        end;
        FileTransferHeader_LT.SetRange(Status, FileTransferHeader_LT.Status::Ready);
        if FileTransferHeader_LT.FindSet() then begin
            repeat
                FileTransferHeader2_LT.LockTable();
                FileTransferHeader2_LT.Get(FileTransferHeader_LT."No.");
                Code(FileTransferHeader2_LT);
            until FileTransferHeader_LT.Next() = 0;
        end;

        // Set Ready
        FileTransferHeader_LT.Reset();
        FileTransferHeader_LT.SetCurrentKey(Sequence, "Source Table No.", Status);
        if JobQueueEntry_PT."Parameter String" <> '' then begin
            Evaluate(TableNo_L, JobQueueEntry_PT."Parameter String");
            FileTransferHeader_LT.SetRange("Source Table No.", TableNo_L);
        end;
        FileTransferHeader_LT.SetRange(Status, FileTransferHeader_LT.Status::Finished);
        FileTransferHeader_LT.LockTable();
        if not FileTransferHeader_LT.IsEmpty() then
            FileTransferHeader_LT.ModifyAll(Status, FileTransferHeader_LT.Status::Ready);
    end;

    local procedure "Code"(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
        ProcessFileTransfer_LC: Codeunit "BET FN Process File Transfer";
    begin
        Clear(ProcessFileTransfer_LC);

        FileTransferHeader_LT.Get(FileTransferHeader_PT."No.");
        FileTransferHeader_LT.Status := FileTransferHeader_LT.Status::"In Process";
        FileTransferHeader_LT.Modify();
        Commit();
        if not ProcessFileTransfer_LC.Run(FileTransferHeader_PT) then begin
            FileTransferHeader_LT.Get(FileTransferHeader_PT."No.");
            FileTransferHeader_LT.Status := FileTransferHeader_LT.Status::Error;
            FileTransferHeader_LT.Modify();
        end else begin
            FileTransferHeader_LT.Get(FileTransferHeader_PT."No.");
            FileTransferHeader_LT.Status := FileTransferHeader_LT.Status::Finished;
            FileTransferHeader_LT.Modify();
        end;
    end;
}
#endif