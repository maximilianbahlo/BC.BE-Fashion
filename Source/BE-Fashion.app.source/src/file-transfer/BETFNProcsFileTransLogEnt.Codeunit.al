#if ONPREM
/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407725 "BET FN Procs FileTrans Log Ent"
{
    // beterna StK 16.10.17 - Erstellt
    // beterna KWE 11.07.19 - Beterna.NavAddins isoliert

    TableNo = "BET FN File Transfer Log Entry";

    trigger OnRun()
    begin
        Code(Rec);
    end;

    local procedure "Code"(var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry")
    begin
        FileTransferLogEntry_PT."Start Time" := CurrentDateTime();

        // Senden od. Empfangen
        if FileTransferLogEntry_PT."Transfer Type" <> FileTransferLogEntry_PT."Transfer Type"::"Local" then
            if FileTransferLogEntry_PT.Type = FileTransferLogEntry_PT.Type::Send then
                SendRemote(FileTransferLogEntry_PT)
            else
                ReceiveRemote(FileTransferLogEntry_PT);
        //TODO: LOCAL

        FileTransferLogEntry_PT."End Time" := CurrentDateTime();
        FileTransferLogEntry_PT.Modify();
    end;

    local procedure SendRemote(var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry")
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FileManagement_LC: Codeunit "File Management";
        FtpManagement_LC: Codeunit "BET FN Ftp Mgt";
        InStream_L: InStream;
        ResponseText_L: Text;
        Username_L: Text;
        Password_L: Text;
    begin
        GetCredentials(FileTransferLogEntry_PT, Username_L, Password_L);
        FileManagement_LC.BLOBImportFromServerFile(TempBlob_LC, FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename);
        TempBlob_LC.CreateInStream(InStream_L); // TempBlob_LTT.Blob.CreateOutStream(OutStream_L);
        FtpManagement_LC.UploadFileFromStream(ResponseText_L, InStream_L, FileTransferLogEntry_PT."Remote Folder", FileTransferLogEntry_PT.Filename, Username_L, Password_L);
    end;

    local procedure ReceiveRemote(var FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry")
    var
        FileManagement_LC: Codeunit "File Management";
        FtpManagement_LC: Codeunit "BET FN Ftp Mgt";
        EnvironmentInformation_LC: Codeunit "Environment Information";
        TempBlob_LC: Codeunit "Temp Blob";
        OutStream_L: OutStream;
        ResponseText_L: Text;
        Username_L: Text;
        Password_L: Text;
        FileNameAlreadyExistsErr: Label 'The file name %1 already exists.', Comment = '%1';
    begin
        GetCredentials(FileTransferLogEntry_PT, Username_L, Password_L);
        // UploadResult := UPLOADINTOSTREAM('Import','','*',Name,InStream_L);
        TempBlob_LC.CreateOutStream(OutStream_L);
        FtpManagement_LC.DownloadFileToStream(ResponseText_L, OutStream_L, FileTransferLogEntry_PT."Remote Folder", FileTransferLogEntry_PT.Filename, Username_L, Password_L);

        if not EnvironmentInformation_LC.IsSaas() then begin
            if (File.Exists(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename)) then
                if (not FileTransferLogEntry_PT."Overwrite Allowed") then
                    Error(FileNameAlreadyExistsErr)
                else
                    File.Erase(FileTransferLogEntry_PT."Local Folder" + FileTransferLogEntry_PT.Filename);
            FileManagement_LC.BLOBExportToServerFile(TempBlob_LC, FileTransferLogEntry_PT."Local Folder" + '\' + FileTransferLogEntry_PT.Filename);
        end;
    end;

    local procedure GetCredentials(FileTransferLogEntry_PT: Record "BET FN File Transfer Log Entry"; var Username_P: Text; var Password_P: Text)
    var
        FileTransferHeader_LT: Record "BET FN File Transfer Header";
    begin
        FileTransferHeader_LT.Get(FileTransferLogEntry_PT."Source No.");
        Username_P := FileTransferHeader_LT.Username;
        Password_P := FileTransferHeader_LT.Password;
    end;
}
#endif