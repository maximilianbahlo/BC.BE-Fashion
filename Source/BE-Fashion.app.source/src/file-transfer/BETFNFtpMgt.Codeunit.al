/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407595 "BET FN Ftp Mgt"
{
    // beterna KWE 11.07.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DirectoryNameMustNotBeEmptyErr: Label 'The directory name must not be empty.';
        FilenameMustNotBeEmptyErr: Label 'The filename must not be empty.';
        FileuploadFailedErr: Label 'Fileupload failed.';

    [Scope('OnPrem')]
    procedure AppendFile(var ResponseText_P: Text; WorkingDirectory_P: Text; Filename_P: Text; Text_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('APPE');
        FtpWebRequestMgt_LC.SetUseBinary(true);
        FtpWebRequestMgt_LC.AddBodyAsText(Text_P);
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure DeleteFile(var ResponseText_P: Text; WorkingDirectory_P: Text; Filename_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('DELE');
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure DownloadFile(var ResponseText_P: Text; WorkingDirectory_P: Text; Filename_P: Text; DownloadDirectory_P: Text; Username_P: Text; Password_P: Text)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        InStream_L: InStream;
        Uri_L: Text;
        DialogTitle_L: Text;
        ToFolder_L: Text;
        ToFilter_L: Text;
        ToFile_L: Text;
    begin
        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('RETR');
        FtpWebRequestMgt_LC.SetUseBinary(true);
        FtpWebRequestMgt_LC.SetKeepAlive(true);
        TempBlob_LC.CreateInStream(InStream_L);
        FtpWebRequestMgt_LC.GetResponseStream(InStream_L);

        Filename_P := DownloadDirectory_P + Filename_P;
        ToFile_L := Filename_P;
        DownloadFromStream(InStream_L, DialogTitle_L, ToFolder_L, ToFilter_L, ToFile_L);
    end;

    [Scope('OnPrem')]
    procedure DownloadFileToStream(var ResponseText_P: Text; var OutStream_P: OutStream; Directory_P: Text; Filename_P: Text; Username_P: Text; Password_P: Text)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        InStream_L: InStream;
        Uri_L: Text;
    begin
        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        if Directory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := Directory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('RETR');
        FtpWebRequestMgt_LC.SetUseBinary(true);
        FtpWebRequestMgt_LC.SetKeepAlive(true);
        TempBlob_LC.CreateInStream(InStream_L);
        FtpWebRequestMgt_LC.GetResponseStream(InStream_L);
        CopyStream(OutStream_P, InStream_L);
    end;

    [Scope('OnPrem')]
    procedure GetDateTimestamp(var ResponseText_P: Text; Directory_P: Text; Filename_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        if Directory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := Directory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('MDTM');
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure GetFileSize(var ResponseText_P: Text; Directory_P: Text; Filename_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        if Directory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := Directory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('SIZE');
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure ListDirectory(var ResponseText_P: Text; WorkingDirectory_P: Text; Directory_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Directory_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('NLST');
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure ListDirectoryDetails(var ResponseText_P: Text; WorkingDirectory_P: Text; Directory_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Directory_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('LIST');
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure MakeDirectory(var ResponseText_P: Text; WorkingDirectory_P: Text; Directory_P: Text; Username_P: Text; Password_P: Text)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        InStream_L: InStream;
        Uri_L: Text;
    begin
        if (Directory_P = '') or (WorkingDirectory_P = '') then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Directory_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('MKD');
        TempBlob_LC.CreateInStream(InStream_L);
        FtpWebRequestMgt_LC.GetResponseStream(InStream_L);
    end;

    [Scope('OnPrem')]
    procedure RemoveDirectory(var ResponseText_P: Text; WorkingDirectory_P: Text; Directory_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if (Directory_P = '') or (WorkingDirectory_P = '') then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + Directory_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('RMD');
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure RenameFile(var ResponseText_P: Text; WorkingDirectory_P: Text; OldFilename_P: Text; NewFilename_P: Text; Username_P: Text; Password_P: Text)
    var
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        Uri_L: Text;
    begin
        if (OldFilename_P = '') or (NewFilename_P = '') then
            Error(FilenameMustNotBeEmptyErr);

        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + OldFilename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('RENAME');
        FtpWebRequestMgt_LC.SetUseBinary(true);
        FtpWebRequestMgt_LC.SetUsePassive(true);
        FtpWebRequestMgt_LC.SetRenameTo(NewFilename_P);
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure UploadFile(var ResponseText_P: Text; WorkingDirectory_P: Text; UploadDirectory_P: Text; UploadFile_P: Text; Username_P: Text; Password_P: Text)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        InStream_L: InStream;
        OutStream_L: OutStream;
        Uri_L: Text;
    begin
        if WorkingDirectory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        Uri_L := WorkingDirectory_P + UploadFile_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('STOR');
        FtpWebRequestMgt_LC.SetKeepAlive(true);
        FtpWebRequestMgt_LC.SetUseBinary(true);
        FtpWebRequestMgt_LC.SetUsePassive(true);
        TempBlob_LC.CreateOutStream(OutStream_L);
        CopyStream(OutStream_L, InStream_L);

        FtpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    [Scope('OnPrem')]
    procedure UploadFileDialog(var ResponseText_P: Text; WorkingDirectory_P: Text; UploadDirectory_P: Text; UploadFile_P: Text; Username_P: Text; Password_P: Text)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        InStream_L: InStream;
        OutStream_L: OutStream;
        Uri_L: Text;
        DialogTitle_L: Text;
        FromFolder_L: Text;
        FromFilter_L: Text;
        FromFile_L: Text;
    begin
        // DialogTitle_L not supported in WebClient
        DialogTitle_L := 'Import';
        // FromFolder_L not supported in WebClient
        FromFolder_L := '';
        // FromFile_L not supported in WebClient
        FromFilter_L := ' All Files (*.*)|*.*';

        // not supported in iOS
        if UploadIntoStream(DialogTitle_L, FromFolder_L, FromFilter_L, FromFile_L, InStream_L) then begin
            FromFile_L := GetFileName(FromFile_L);
            Uri_L := WorkingDirectory_P + FromFile_L;
            FtpWebRequestMgt_LC.Create(Uri_L);
            FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
            FtpWebRequestMgt_LC.SetMethod('STOR');
            FtpWebRequestMgt_LC.SetKeepAlive(true);
            FtpWebRequestMgt_LC.SetUseBinary(true);
            FtpWebRequestMgt_LC.SetUsePassive(true);
            TempBlob_LC.CreateOutStream(OutStream_L);
            CopyStream(OutStream_L, InStream_L);
            FtpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
            FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
        end else
            Error(FileuploadFailedErr);
    end;

    [Scope('OnPrem')]
    procedure UploadFileFromStream(var ResponseText_P: Text; InStream_P: InStream; Directory_P: Text; Filename_P: Text; Username_P: Text; Password_P: Text)
    var
        TempBlob_LC: Codeunit "Temp Blob";
        FtpWebRequestMgt_LC: Codeunit "BET FN Ftp Web Request Mgt";
        OutStream_L: OutStream;
        Uri_L: Text;
    begin
        if Directory_P = '' then
            Error(DirectoryNameMustNotBeEmptyErr);

        if Filename_P = '' then
            Error(FilenameMustNotBeEmptyErr);

        Uri_L := Directory_P + Filename_P;
        FtpWebRequestMgt_LC.Create(Uri_L);
        FtpWebRequestMgt_LC.AddBasicAuthentication(Username_P, Password_P);
        FtpWebRequestMgt_LC.SetMethod('STOR');
        FtpWebRequestMgt_LC.SetKeepAlive(true);
        FtpWebRequestMgt_LC.SetUseBinary(true);
        FtpWebRequestMgt_LC.SetUsePassive(true);
        TempBlob_LC.CreateOutStream(OutStream_L);
        CopyStream(OutStream_L, InStream_P);

        FtpWebRequestMgt_LC.AddBodyBlob(TempBlob_LC);
        FtpWebRequestMgt_LC.GetResponseText(ResponseText_P);
    end;

    local procedure GetFileName(PathAndFileTxt: Text): Text
    var
        FileTxt: Text;
    begin
        FileTxt := PathAndFileTxt;
        while StrPos(FileTxt, '\') <> 0 do
            FileTxt := CopyStr(FileTxt, 1 + StrPos(FileTxt, '\'));
        exit(FileTxt);
    end;

    [Scope('OnPrem')]
    procedure GetMD5Checksum(var InStream_P: InStream): Text
    var
        CryptographyManagement_LC: Codeunit "Cryptography Management";
        HashAlgorithmType: Option MD5,SHA1,SHA256,SHA384,SHA512;
    begin
        exit(CryptographyManagement_LC.GenerateHash(InStream_P, HashAlgorithmType::MD5));
    end;
}

