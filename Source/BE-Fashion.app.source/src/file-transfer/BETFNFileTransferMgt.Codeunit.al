/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407720 "BET FN File Transfer Mgt"
{
    // beterna StK 12.10.17 - Erstellt
    // beterna KWE 11.07.19 - Beterna.NavAddins isoliert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure InitFileTransferHeader(var FileTransferHeader_PT: Record "BET FN File Transfer Header"; xFileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        FileTransferSetup_LT: Record "BET FN File Transfer Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
    begin
        FileTransferSetup_LT.Get();
        if FileTransferHeader_PT."No." = '' then begin
            FileTransferSetup_LT.TestField("File Transfer Nos.");
            NoSeriesManagement_LC.InitSeries(FileTransferSetup_LT."File Transfer Nos.", xFileTransferHeader_PT."No. Series", WorkDate(), FileTransferHeader_PT."No.", FileTransferHeader_PT."No. Series");
        end else
            if FileTransferHeader_PT."No." <> xFileTransferHeader_PT."No." then begin
                NoSeriesManagement_LC.TestManual(FileTransferSetup_LT."File Transfer Nos.");
                FileTransferHeader_PT."No. Series" := '';
            end;

        FileTransferHeader_PT."Sleep Time Between Files" := FileTransferSetup_LT."Default Sleep Time Betw. Files";
        FileTransferHeader_PT."Max. No. of Filetransfers" := FileTransferSetup_LT."Default Max. No. of Filetrans.";
        FileTransferHeader_PT."Deactivate MD5 Check" := FileTransferSetup_LT."Default Deactivate MD5 Check";
        FileTransferHeader_PT.Sequence := GetLastSequenceNo();
    end;

    [Scope('OnPrem')]
    procedure DeleteFileTransferLines(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        FileTransferLine_LT: Record "BET FN File Transfer Line";
    begin
        FileTransferLine_LT.Reset();
        FileTransferLine_LT.SetRange("Document No.", FileTransferHeader_PT."No.");
        FileTransferLine_LT.LockTable();
        if not FileTransferLine_LT.IsEmpty() then
            FileTransferLine_LT.DeleteAll();
    end;

    [Scope('OnPrem')]
    procedure ShowErrorMessage(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        Message_L: Text;
        NoErrorMessageMsg: Label 'There is no error message.';
    begin
        Message_L := GetLastErrorMessage(FileTransferHeader_PT);
        if Message_L = '' then
            Message_L := NoErrorMessageMsg;
        Message('%1', Message_L);
    end;

    local procedure GetLastErrorMessage(var FileTransferHeader_PT: Record "BET FN File Transfer Header"): Text
    var
        FileTransferJournal_LT: Record "BET FN File Transfer Log Entry";
    begin
        FileTransferJournal_LT.Reset();
        FileTransferJournal_LT.SetCurrentKey("Source No.", "Source Line No.", "Event Date", "Has Error");
        FileTransferJournal_LT.SetRange("Source No.", FileTransferHeader_PT."No.");
        FileTransferJournal_LT.SetRange("Has Error", true);
        FileTransferJournal_LT.Ascending(false);
        if FileTransferJournal_LT.FindSet() then
            exit(FileTransferJournal_LT."Error Text");
    end;

    [Scope('OnPrem')]
    procedure OnHold(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    begin
        SetStatus(FileTransferHeader_PT, FileTransferHeader_PT.Status::"On Hold");
    end;

    [Scope('OnPrem')]
    procedure Restart(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    begin
        SetStatus(FileTransferHeader_PT, FileTransferHeader_PT.Status::"On Hold");
        SetStatus(FileTransferHeader_PT, FileTransferHeader_PT.Status::Ready);
    end;

    local procedure SetStatus(var FileTransferHeader_PT: Record "BET FN File Transfer Header"; NewStatus_P: Integer)
    begin
        if NewStatus_P = FileTransferHeader_PT.Status then
            exit;
        FileTransferHeader_PT.LockTable();
        SetStatusValue(FileTransferHeader_PT, NewStatus_P);
    end;

    local procedure SetStatusValue(var FileTransferHeader_PT: Record "BET FN File Transfer Header"; NewStatus_P: Integer)
    begin
        FileTransferHeader_PT.Status := NewStatus_P;
        FileTransferHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure TestStatusOnHold(FileTransferNo_P: Code[20])
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
    begin
        FileTransferHeader_LT.Get(FileTransferNo_P);
        FileTransferHeader_LT.TestField(Status, FileTransferHeader_LT.Status::"On Hold");
    end;

    [Scope('OnPrem')]
    procedure SetUserModified(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        DateFilterCalc_LC: Codeunit "DateFilter-Calc";
    begin
        FileTransferHeader_PT."Last Modification Date" := Today();
        FileTransferHeader_PT."Last Modification Time" := Time();
        FileTransferHeader_PT."Last DateTime Modified" := DateFilterCalc_LC.ConvertToUtcDateTime(CurrentDateTime());
        FileTransferHeader_PT."Last Modification User ID" := UserId();
    end;

    [Scope('OnPrem')]
    procedure SetUserModifiedLine(var FileTransferLine_PT: Record "BET FN File Transfer Line")
    var
        DateFilterCalc_LC: Codeunit "DateFilter-Calc";
    begin
        FileTransferLine_PT."Last Modification Date" := Today();
        FileTransferLine_PT."Last Modification Time" := Time();
        FileTransferLine_PT."Last DateTime Modified" := DateFilterCalc_LC.ConvertToUtcDateTime(CurrentDateTime());
        FileTransferLine_PT."Last Modification User ID" := UserId();
    end;

    [Scope('OnPrem')]
    procedure CheckFileTransfer(var FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        FileTransferLine_LT: Record "BET FN File Transfer Line";
        XInYNotSupportedErr: Label '%1 in %2 %3 not supported.', Comment = '%1 %2 %3';
    begin
        FileTransferLine_LT.Reset();
        FileTransferLine_LT.SetRange("Document No.", FileTransferHeader_PT."No.");
        if FileTransferLine_LT.FindSet() then
            repeat
                FileTransferLine_LT.TestField("Local Folder");
                FileTransferLine_LT.TestField("Remote Folder");
                FileTransferLine_LT.TestField("File Filter");
            until FileTransferLine_LT.Next() = 0;

        case FileTransferHeader_PT."Transfer Type" of
            FileTransferHeader_PT."Transfer Type"::" ":
                Error(XInYNotSupportedErr, FileTransferHeader_PT.FieldCaption("Transfer Type"), FileTransferHeader_PT.TableCaption(), FileTransferHeader_PT."No.");
            FileTransferHeader_PT."Transfer Type"::"FTPS Transfer", FileTransferHeader_PT."Transfer Type"::"SFTP Transfer", FileTransferHeader_PT."Transfer Type"::"FTP Transfer":
                begin
                    FileTransferHeader_PT.TestField(Server);
                    FileTransferHeader_PT.TestField(Port);
                    FileTransferHeader_PT.TestField(Username);
                    FileTransferHeader_PT.TestField(Password);
                    FileTransferHeader_PT.TestField(Server);
                end;
            else
                Error(XInYNotSupportedErr, FileTransferHeader_PT.FieldCaption("Transfer Type"), FileTransferHeader_PT.TableCaption(), FileTransferHeader_PT."No.");
        end;
    end;

    [Scope('OnPrem')]
    procedure InitFileTransferLine(var FileTransferLine_PT: Record "BET FN File Transfer Line")
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
        FileTransferLine_LT: Record "BET FN File Transfer Line";
    begin
        FileTransferHeader_LT.Get(FileTransferLine_PT."Document No.");
        if FileTransferLine_PT."Line No." = 0 then begin
            FileTransferLine_LT.Reset();
            FileTransferLine_LT.SetRange("Document No.", FileTransferLine_PT."Document No.");
            FileTransferLine_LT.LockTable();
            if FileTransferLine_LT.FindLast() then
                FileTransferLine_PT."Line No." := 10000
            else
                FileTransferLine_PT."Line No." := FileTransferLine_LT."Line No." + 10000;
        end;
        FileTransferLine_PT."Transfer Type" := FileTransferHeader_LT."Transfer Type";
        FileTransferLine_PT.Server := FileTransferHeader_LT.Server;
        FileTransferLine_PT.Port := FileTransferHeader_LT.Port;
        FileTransferLine_PT."COMMIT After Transfer" := FileTransferHeader_LT."COMMIT After Transfer";
        FileTransferLine_PT."COMMIT Before Transfer" := FileTransferHeader_LT."COMMIT Before Transfer";
        FileTransferLine_PT."Deactivate MD5 Check" := FileTransferHeader_LT."Deactivate MD5 Check";
        FileTransferLine_PT."Sleep Time Between Files" := FileTransferHeader_LT."Sleep Time Between Files";
        FileTransferLine_PT."Max. No. of Filetransfers" := FileTransferHeader_LT."Max. No. of Filetransfers";
    end;

    [Scope('OnPrem')]
    procedure UpdateFileTransferLine(var FileTransferHeader_PT: Record "BET FN File Transfer Header"; FieldNo_P: Integer)
    var
        FileTransferLine_LT: Record "BET FN File Transfer Line";
        UpdateLinesQst: Label 'Update Lines?';
        CancelledErr: Label 'Cancelled.';
    begin
        FileTransferLine_LT.Reset();
        FileTransferLine_LT.SetRange("Document No.", FileTransferHeader_PT."No.");
        if FileTransferLine_LT.FindSet(true, false) then
            if (FieldNo_P in [FileTransferHeader_PT.FieldNo("Transfer Type"),
                                FileTransferHeader_PT.FieldNo(Server),
                                FileTransferHeader_PT.FieldNo(Port),
                                FileTransferHeader_PT.FieldNo("COMMIT Before Transfer"),
                                FileTransferHeader_PT.FieldNo("COMMIT After Transfer"),
                                FileTransferHeader_PT.FieldNo("Deactivate MD5 Check"),
                                FileTransferHeader_PT.FieldNo("Sleep Time Between Files"),
                                FileTransferHeader_PT.FieldNo("Max. No. of Filetransfers")]) then begin
                if GuiAllowed() then
                    if not Confirm(UpdateLinesQst, true) then
                        Error(CancelledErr);
                case FieldNo_P of
                    FileTransferHeader_PT.FieldNo("Transfer Type"):
                        FileTransferLine_LT.ModifyAll("Transfer Type", FileTransferHeader_PT."Transfer Type", true);
                    FileTransferHeader_PT.FieldNo(Server):
                        FileTransferLine_LT.ModifyAll(Server, FileTransferHeader_PT.Server, true);
                    FileTransferHeader_PT.FieldNo(Port):
                        FileTransferLine_LT.ModifyAll(Port, FileTransferHeader_PT.Port, true);
                    FileTransferHeader_PT.FieldNo("COMMIT After Transfer"):
                        FileTransferLine_LT.ModifyAll("COMMIT After Transfer", FileTransferHeader_PT."COMMIT After Transfer", true);
                    FileTransferHeader_PT.FieldNo("COMMIT Before Transfer"):
                        FileTransferLine_LT.ModifyAll("COMMIT Before Transfer", FileTransferHeader_PT."COMMIT Before Transfer", true);
                    FileTransferHeader_PT.FieldNo("Deactivate MD5 Check"):
                        FileTransferLine_LT.ModifyAll("Deactivate MD5 Check", FileTransferHeader_PT."Deactivate MD5 Check", true);
                    FileTransferHeader_PT.FieldNo("Sleep Time Between Files"):
                        FileTransferLine_LT.ModifyAll("Sleep Time Between Files", FileTransferHeader_PT."Sleep Time Between Files", true);
                    FileTransferHeader_PT.FieldNo("Max. No. of Filetransfers"):
                        FileTransferLine_LT.ModifyAll("Max. No. of Filetransfers", FileTransferHeader_PT."Max. No. of Filetransfers", true);
                end;
            end;
    end;

    [Scope('OnPrem')]
    procedure GetLastSequenceNo(): Integer
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
    begin
        FileTransferHeader_LT.Reset();
        FileTransferHeader_LT.SetCurrentKey(Sequence);
        FileTransferHeader_LT.LockTable();
        if FileTransferHeader_LT.FindLast() then
            exit(FileTransferHeader_LT.Sequence + 1)
        else
            exit(1);
    end;

    [Scope('OnPrem')]
    procedure ShowOrCreateJobQueueEntryFromFileTransferHeader(FileTransferHeader_PT: Record "BET FN File Transfer Header")
    var
        JobQueueEntry_LT: Record "Job Queue Entry";
        Object_LT: Record "Object";
    begin
        Object_LT.Reset();
        Object_LT.SetCurrentKey(Type, Name);
        Object_LT.SetRange(Type, Object_LT.Type::Codeunit);
        Object_LT.SetRange(Name, 'Batch File Transfer Job Runner');
        Object_LT.FindSet();

        JobQueueEntry_LT.Reset();
        JobQueueEntry_LT.SetRange("Object Type to Run", JobQueueEntry_LT."Object Type to Run"::Codeunit);
        JobQueueEntry_LT.SetRange("Object ID to Run", Object_LT.ID);
        JobQueueEntry_LT.SetRange("Parameter String", Format(FileTransferHeader_PT."Source Table No."));
        JobQueueEntry_LT.LockTable();
        if not JobQueueEntry_LT.FindFirst() then begin
            JobQueueEntry_LT.Init();
            JobQueueEntry_LT.Insert(true);
            JobQueueEntry_LT.Validate("Object Type to Run", JobQueueEntry_LT."Object Type to Run"::Codeunit);
            JobQueueEntry_LT."Object ID to Run" := Object_LT.ID;
            JobQueueEntry_LT."Parameter String" := Format(FileTransferHeader_PT."Source Table No.");
            JobQueueEntry_LT.Status := JobQueueEntry_LT.Status::"On Hold";
            JobQueueEntry_LT.Description := FileTransferHeader_PT.Description;
            JobQueueEntry_LT.Modify();
        end;
        if GuiAllowed() then
            Page.Run(0, JobQueueEntry_LT);
    end;

    [Scope('OnPrem')]
    procedure GetLastEntryNo(): Integer
    var
        FileTransferJournal_LT: Record "BET FN File Transfer Log Entry";
    begin
        FileTransferJournal_LT.Reset();
        FileTransferJournal_LT.LockTable();
        if FileTransferJournal_LT.FindLast() then
            exit(FileTransferJournal_LT."Entry No." + 1)
        else
            exit(1);
    end;

    [Scope('OnPrem')]
    procedure GetLastEventNo(): Integer
    var
        FileTransferJournal_LT: Record "BET FN File Transfer Log Entry";
    begin
        FileTransferJournal_LT.Reset();
        FileTransferJournal_LT.SetCurrentKey("Event No.", "Event Date");
        FileTransferJournal_LT.LockTable();
        if FileTransferJournal_LT.FindLast() then
            exit(FileTransferJournal_LT."Entry No." + 1)
        else
            exit(1);
    end;

    [Scope('OnPrem')]
    procedure InitFileTransferLogEntry(FileTransferDocNo_P: Code[20]; FileTransferLineNo_P: Integer; var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry"; var EventEntryNo_P: Integer; FileName_P: Text[250])
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
        FileTransferLine_LT: Record "BET FN File Transfer Line";
        FileTransferMgt_LC: Codeunit "BET FN File Transfer Mgt";
    begin
        FileTransferHeader_LT.Get(FileTransferDocNo_P);
        FileTransferLine_LT.Get(FileTransferDocNo_P, FileTransferLineNo_P);

        FileTransferLogEntry_PT.Init();
        FileTransferLogEntry_PT."Entry No." := FileTransferMgt_LC.GetLastEntryNo();
        FileTransferLogEntry_PT."Event No." := EventEntryNo_P;
        FileTransferLogEntry_PT."Transfer Type" := FileTransferLine_LT."Transfer Type";
        FileTransferLogEntry_PT."Source No." := FileTransferLine_LT."Document No.";
        FileTransferLogEntry_PT."Source Line No." := FileTransferLine_LT."Line No.";
        FileTransferLogEntry_PT.Server := FileTransferLine_LT.Server;
        FileTransferLogEntry_PT.Port := FileTransferLine_LT.Port;
        FileTransferLogEntry_PT."Local Folder" := FileTransferLine_LT."Local Folder";
        FileTransferLogEntry_PT.Filename := FileName_P;
        FileTransferLogEntry_PT."Remote Folder" := FileTransferLine_LT."Remote Folder";
        FileTransferLogEntry_PT."File Moved" := FileTransferLine_LT."Move Files";
        FileTransferLogEntry_PT."Event Date" := Today();
        FileTransferLogEntry_PT."Event Time" := Time();
        FileTransferLogEntry_PT."Transfered by User ID" := UserId();
        FileTransferLogEntry_PT."Target Type" := FileTransferHeader_LT."Target Type";
        FileTransferLogEntry_PT."Target Subtype" := FileTransferHeader_LT."Target Subtype";
        FileTransferLogEntry_PT."Target No." := FileTransferHeader_LT."Target No.";
        FileTransferLogEntry_PT.Type := FileTransferLine_LT.Type;
        FileTransferLogEntry_PT."Overwrite Allowed" := FileTransferLine_LT."Overwrite Allowed";
        FileTransferLogEntry_PT.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetRemoteServerDirectoryFilesList(var NameValueBuffer_PTT: Record "Name/Value Buffer" temporary; DirectoryPath_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpManagement_LC: Codeunit "BET FN Ftp Mgt";
        DotNet_Regex_LC: Codeunit DotNet_Regex;
        DotNet_Array_LC: Codeunit DotNet_Array;
        I_L: Integer;
        FileName_L: Text;
        ResponseText_L: Text;
    begin
        NameValueBuffer_PTT.Reset();
        NameValueBuffer_PTT.DeleteAll();

        FtpManagement_LC.ListDirectory(ResponseText_L, DirectoryPath_P, '', Username_P, Password_P);
        DotNet_Regex_LC.Split(ResponseText_L, '\r\n', DotNet_Array_LC);
        for I_L := 1 to DotNet_Array_LC.Length() do begin
            NameValueBuffer_PTT.ID := I_L;
            Evaluate(FileName_L, DotNet_Array_LC.GetValueAsText(I_L - 1));
            NameValueBuffer_PTT.Name := FileName_L; // COPYSTR(FileName_L,1,StrLen(DirectoryPath_P) + 1);
                                                    // NameValueBuffer_PTT.Value := COPYSTR(FileManagement_LC.GetFileNameWithoutExtension(NameValueBuffer.Name),1,250);
            NameValueBuffer_PTT.Value := DirectoryPath_P + '/' + FileName_L; // COPYSTR(FileTransfer_PDNET.GetMD5Checksum(DirectoryPath_P + '/' + NameValueBuffer_PTT.Name,TRUE),1,MaxStrLen(NameValueBuffer_PTT.Value()));
            NameValueBuffer_PTT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLocalServerDirectoryFilesList(var NameValueBuffer_PTT: Record "Name/Value Buffer" temporary; DirectoryPath_P: Text)
    var
        DotNet_Array_LC: Codeunit DotNet_Array;
        DotNetDirectory_LDNET: DotNet Directory;
        I_L: Integer;
        FileName_L: Text;
    begin
        NameValueBuffer_PTT.Reset();
        NameValueBuffer_PTT.DeleteAll();

        DotNet_Array_LC.SetArray(DotNetDirectory_LDNET.GetFiles(DirectoryPath_P));
        for I_L := 1 to DotNet_Array_LC.Length() do begin
            NameValueBuffer_PTT.ID := I_L;
            Evaluate(FileName_L, DotNet_Array_LC.GetValueAsText(I_L - 1));
            NameValueBuffer_PTT.Name := CopyStr(FileName_L, StrLen(DirectoryPath_P) + 1, MaxStrLen(NameValueBuffer_PTT.Name));
            NameValueBuffer_PTT.Value := FileName_L;// COPYSTR(GetFileNameWithoutExtension(NameValueBuffer.Name),1,250);
            NameValueBuffer_PTT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure GetLocalServerFileProperties(FullFileName_P: Text; var ModifyDate_P: Date; var ModifyTime_P: Time; var Size_P: BigInteger)
    var
        FileManagement_LC: Codeunit "File Management";
    begin
        FileManagement_LC.GetServerFileProperties(FullFileName_P, ModifyDate_P, ModifyTime_P, Size_P);
    end;

    [Scope('OnPrem')]
    procedure GetRemoteServerFileProperties(Directory_P: Text; Filename_P: Text; var ModifyDate_P: Date; var ModifyTime_P: Time; Username_P: Text; Password_P: Text)
    var
        FtpManagement_LC: Codeunit "BET FN Ftp Mgt";
        ModifyDateTime_L: DateTime;
        ResponseText_L: Text;
    begin
        FtpManagement_LC.GetDateTimestamp(ResponseText_L, Directory_P, Filename_P, Username_P, Password_P);
        Evaluate(ModifyDateTime_L, ResponseText_L);
        ModifyDate_P := DT2Date(ModifyDateTime_L);
        ModifyTime_P := DT2Time(ModifyDateTime_L);
    end;

    [Scope('OnPrem')]
    procedure GetLocalMD5Checksum(var InStream_P: InStream; FullFileName_P: Text[1024]): Text[250]
    var
        FtpManagement_LC: Codeunit "BET FN Ftp Mgt";
        Text_L: Text;
    begin
        Text_L := DelChr(FullFileName_P, ':', '');
        exit(CopyStr(FtpManagement_LC.GetMD5Checksum(InStream_P), 1, 250));
    end;
}

