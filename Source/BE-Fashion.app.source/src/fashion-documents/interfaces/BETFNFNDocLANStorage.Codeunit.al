#if ONPREM
/// <summary>
/// Provides the handling implementation for local network share fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079275 "BET FN FN Doc LAN Storage" implements "BET FN Fashion Doc Storage"
{
    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        FileManagement: Codeunit "File Management";
    begin
        BETFNFashionDocument.TestField("Storage Pointer");
        FileManagement.DownloadHandler(BETFNFashionDocument."Storage Pointer", '', '', '', BETFNFashionDocument."File Name");
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")
    var
        FileManagement: Codeunit "File Management";
    begin
        FileManagement.BLOBImportFromServerFile(TempBlob, BETFNFashionDocument."Storage Pointer");
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        FileManagement: Codeunit "File Management";
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ServerFileName: Text;
        SelectFileToImportTxt: Label 'Select file to upload';
        FileExistingErr: Label 'The file cannot be uploaded because a file is already assigned to this external document.';
        TargetFileName: Text;
        TargetDirectory: Text;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        BETFNFashionDocTypAssgd.TestField("Local Network Share Base Path");

        if BETFNFashionDocument."Storage Pointer" <> '' then begin
            Error(FileExistingErr);
        end;

        ServerFileName := FileManagement.UploadFileWithFilter(SelectFileToImportTxt, '', 'All files (*.*)|*.*', '*.*');
        if ServerFileName = '' then
            Error(''); // User cancelled upload

        // create new target directory in base path
        TargetDirectory := NewTargetServerDirectoryName(BETFNFashionDocument, BETFNFashionDocTypAssgd);
        FileManagement.ServerCreateDirectory(TargetDirectory);

        BETFNFashionDocument."Original File Name" := CopyStr(FileManagement.GetFileName(ServerFileName), 1, MaxStrLen(BETFNFashionDocument."File Name"));

        TargetFileName := CreateNewFileName(BETFNFashionDocument);
        BETFNFashionDocument."File Name" := CopyStr(TargetFileName, 1, MaxStrLen(BETFNFashionDocument."File Name"));

        // copy server temp file to new destination
        TargetFileName := FileManagement.CombinePath(TargetDirectory, TargetFileName);

        BETFNFashionDocument."Storage Pointer" := TargetFileName;
        FileManagement.CopyServerFile(ServerFileName, TargetFileName, false);
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        FileOutStream: OutStream;
        TargetDirectory: Text;
        TargetFileName: Text;
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        BETFNFashionDocTypAssgd.TestField("Local Network Share Base Path");

        Clear(BETFNFashionDocument.Media);
        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);

        // create new target directory in base path
        TargetDirectory := NewTargetServerDirectoryName(BETFNFashionDocument, BETFNFashionDocTypAssgd);
        FileManagement.ServerCreateDirectory(TargetDirectory);

        BETFNFashionDocument."Original File Name" := FileName;
        BETFNFashionDocument."File Name" := CopyStr(FileManagement.GetSafeFileName(FileName), 1, MaxStrLen(BETFNFashionDocument."File Name"));
        BETFNFashionDocument.Description := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(BETFNFashionDocument.Description));

        // copy server temp file to new destination
        TargetFileName := FileManagement.CombinePath(TargetDirectory, BETFNFashionDocument."File Name");
        BETFNFashionDocument."Storage Pointer" := CopyStr(TargetFileName, 1, MaxStrLen(BETFNFashionDocument."Storage Pointer"));
        BETFNFashionDocument.Modify(true);

        FileManagement.BLOBExportToServerFile(TempBlob, TargetFileName);

        BETFNFashionDocumentMgt.CreateThumbnail(BETFNFashionDocument);
        BETFNFashionDocument.Modify(true);
    end;

    #region helper

    local procedure CreateTargetPath(var BETFNFashionDocument: Record "BET FN Fashion Document"): Text
    var
        FileManagement: Codeunit "File Management";
        TargetDirectory: Text;
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ServerFileName: Text;
        TargetFileName: Text;
    begin
        // create new target directory in base path
        TargetDirectory := NewTargetServerDirectoryName(BETFNFashionDocument, BETFNFashionDocTypAssgd);
        FileManagement.ServerCreateDirectory(TargetDirectory);

        BETFNFashionDocument."Original File Name" := CopyStr(FileManagement.GetFileName(ServerFileName), 1, 150);

        TargetFileName := CreateNewFileName(BETFNFashionDocument);
        BETFNFashionDocument."File Name" := CopyStr(TargetFileName, 1, 150);

        // copy server temp file to new destination
        TargetFileName := FileManagement.CombinePath(TargetDirectory, TargetFileName);

        exit(TargetFileName);
    end;

    local procedure CreateNewFileName(BETFNFashionDocument: Record "BET FN Fashion Document"): Text
    var
        FileManagement: Codeunit "File Management";
        SafeFileName: Text;
        IsHandled: Boolean;
    begin
        // use this event to define own file names
        IsHandled := false;
        OnBeforeCreateNewFileName(BETFNFashionDocument, SafeFileName, IsHandled);
        if IsHandled then
            exit(SafeFileName);

        SafeFileName := FileManagement.GetSafeFileName(BETFNFashionDocument."Original File Name");

        exit(SafeFileName);
    end;

    local procedure NewTargetServerDirectoryName(BETFNFashionDocument: Record "BET FN Fashion Document"; BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"): Text
    var
        FileManagement: Codeunit "File Management";
        TargetDirectory: Text;
        MyRecordRef: RecordRef;
        PrimaryKeyFriendlyName: Text;
        IsHandled: Boolean;
    begin
        // use this event to define own directory names
        IsHandled := false;
        OnBeforeNewTargetServerDirectoryName(BETFNFashionDocument, BETFNFashionDocTypAssgd, TargetDirectory, IsHandled);
        if IsHandled then
            exit(TargetDirectory);

        PrimaryKeyFriendlyName := GetFullPrimaryKeyFriendlyName(BETFNFashionDocument);

        TargetDirectory := FileManagement.CombinePath(BETFNFashionDocTypAssgd."Local Network Share Base Path", PrimaryKeyFriendlyName);
        exit(TargetDirectory);
    end;

    local procedure GetFullPrimaryKeyFriendlyName(BETFNFashionDocument: Record "BET FN Fashion Document"): Text
    var
        FileManagement: Codeunit "File Management";
        RecRef: RecordRef;
        FriendlyName: Text;
        p: Integer;
    begin
        RecRef.Open(BETFNFashionDocument."Source Table");
        RecRef.GetBySystemId(BETFNFashionDocument."Source SystemId");
        FriendlyName := RecRef.GetPosition(true);
        RecRef.Close();

        // delete "()"
        FriendlyName := DelChr(FriendlyName, '=', '()');

        // delete "CONST"
        p := StrPos(FriendlyName, 'CONST');
        while p > 0 do begin
            FriendlyName := DelStr(FriendlyName, p, 5);
            p := StrPos(FriendlyName, 'CONST');
        end;

        // convert to safe filename
        FriendlyName := FileManagement.GetSafeFileName(FriendlyName);

        exit(FriendlyName);
    end;

    #endregion helper

    #region events

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateNewFileName(BETFNFashionDocument: Record "BET FN Fashion Document"; var SafeFileName: Text; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNewTargetServerDirectoryName(BETFNFashionDocument: Record "BET FN Fashion Document"; BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; var TargetDirectory: Text; var IsHandled: Boolean)
    begin
    end;

    #endregion events
}
#endif