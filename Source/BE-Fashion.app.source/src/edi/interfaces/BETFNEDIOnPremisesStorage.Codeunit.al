#if ONPREM
/// <summary>
/// Provides the default implementation for EDI storage (On-Premises).
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079264 "BET FN EDI On-Premises Storage" implements "BET FN EDI Storage"
{
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNEDISetup: Record "BET FN EDI Setup";
        GotFashionSetup: Boolean;
        GotEDISetup: Boolean;
        DownloadedFileLbl: Label 'Downloaded file %1.', Comment = '%1 = filepath';
        FileNotFoundErr: Label 'Could not find file';
        DownloadFailedErr: Label 'Could not download file';

    /// <summary>
    /// Downloads the given file.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>true if successful, false otherwise.</returns>
    procedure DownloadFile(FullFileName: Text[2048]): Boolean;
    var
        FileManagement: Codeunit "File Management";
    begin
        if not FileManagement.DownloadHandler(FullFileName, '', '', '', FileManagement.GetFileName(FullFileName)) then
            exit(false);
        exit(true);
    end;

    /// <summary>
    /// Checks if a given file path exists.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure FileExists(FullFileName: Text[2048]): Boolean;
    var
        FileManagement: Codeunit "File Management";
    begin
        exit(FileManagement.ServerFileExists(FullFileName));
    end;

    /// <summary>
    /// Checks if a given directory path exists.
    /// </summary>
    /// <param name="Path">The directory path.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure DirectoryExists(Path: Text[2048]): Boolean;
    var
        FileManagement: Codeunit "File Management";
    begin
        exit(FileManagement.ServerDirectoryExists(Path));
    end;

    /// <summary>
    /// Lists the contents of a directory.
    /// </summary>
    /// <param name="Path">The path to the directory.</param>
    /// <returns>The contents of the directory.</returns>
    procedure ReadDirectory(Path: Text[2048]): Record "Name/Value Buffer";
    var
        FileManagement: Codeunit "File Management";
        NameValueBuffer: Record "Name/Value Buffer";
    begin
        FileManagement.GetServerDirectoryFilesList(NameValueBuffer, Path);
        exit(NameValueBuffer);
    end;

    /// <summary>
    /// Reads a file from a specified path.
    /// </summary>
    /// <param name="TempBlob">The TempBlob codeunit containing the file content.</param>
    /// <param name="FullFileName">The path to the file.</param>
    procedure ReadFile(FullFileName: Text[2048]): List of [Text];
    var
        Filemanagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        ImportFileList: List of [Text];
        FileInStream: InStream;
        ReadText: Text;
        FileNotFoundErr: Label 'File %1 not found.', Comment = '%1 = file path';
        FileEmptyErr: Label 'File %1 is empty.', Comment = '%1 = file path';
    begin
        if not FileExists(FullFileName) then
            Error(StrSubstNo(FileNotFoundErr, FullFileName));

        FileManagement.BLOBImportFromServerFile(TempBlob, FullFileName);
        if not TempBlob.HasValue() then
            Error(StrSubstNo(FileEmptyErr, FullFileName));

        GetEDISetup();
        if BETFNEDISetup."Use UTF-8 Files" then
            TempBlob.CreateInStream(FileInStream, TextEncoding::UTF8)
        else
            TempBlob.CreateInStream(FileInStream);

        while not FileInStream.EOS() do begin
            FileInStream.ReadText(ReadText);
            ImportFileList.Add(ReadText);
        end;

        exit(ImportFileList);
    end;

    /// <summary>
    /// Writes an EDI file.
    /// </summary>
    /// <param name="FileContent">The content of the file to write.</param>
    /// <param name="FileName">The name of the file.</param>
    /// <param name="IDReceiver">The id of the receiver.</param>
    /// <param name="ErrorResponse">The error response of the write process.</param>
    /// <returns>true when successful, false otherwise.</returns>
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[2048]; IDReceiver: Text[35]; var ErrorResponse: Text[250]): Boolean;
    var
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileOutStream: OutStream;
        Line: Text;
        LineCount: Integer;
        FileContentEmptyErr: Label 'The file content is empty.';
        ExportPath: Text[250];
    begin
        ExportPath := GetExportPath(IDReceiver, true);

        LineCount := FileContent.Count();
        if LineCount = 0 then begin
            ErrorResponse := FileContentEmptyErr;
            exit(false);
        end;

        TempBlob.CreateOutStream(FileOutStream);
        foreach Line in FileContent do begin
            FileOutStream.WriteText(Line);
        end;
        FileManagement.BLOBExportToServerFile(TempBlob, GetFullFileName(ExportPath, FileName));

        exit(true);
    end;

    /// <summary>
    /// Returns the extracted file name of a full file name (full path)
    /// </summary>
    /// <param name="FullFileName">The full name of the file.</param>
    /// <returns>The name of the file.</returns>
    procedure GetFileName(FullFileName: Text[2048]): Text[255]
    var
        FileManagement: Codeunit "File Management";
    begin
        exit(FileManagement.GetFileName(FullFileName));
    end;

    /// <summary>
    /// Checks if EDI file paths are set up correctly.
    /// </summary>
    /// <returns>true when every file path is valid</returns>
    procedure CheckFilePaths(): Boolean
    var
        PathDoesNotExistErr: Label 'Directory %1 does not exist.', Comment = '%1: The path to the directory';
        DirectoryPath: Text;
    begin
        DirectoryPath := GetEDIExportPath(true);
        if not DirectoryExists(DirectoryPath) then
            Error(StrSubstNo(PathDoesNotExistErr, DirectoryPath));

        DirectoryPath := GetEDIExportArchivePath(true);
        if not DirectoryExists(DirectoryPath) then
            Error(StrSubstNo(PathDoesNotExistErr, DirectoryPath));

        DirectoryPath := GetEDIImportPath(true);
        if not DirectoryExists(DirectoryPath) then
            Error(StrSubstNo(PathDoesNotExistErr, DirectoryPath));

        DirectoryPath := GetEDIImportArchivePath(true);
        if not DirectoryExists(DirectoryPath) then
            Error(StrSubstNo(PathDoesNotExistErr, DirectoryPath));

        exit(true);
    end;

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FullFileName">The path to the import file.</param>
    procedure DownloadImportFile(FullFileName: Text[2048])
    var
        FileManagement: Codeunit "File Management";
        CurrentFilePath, FileName : Text;
        FileNotFoundErr: Label 'Could not find file';
        DownloadFailedErr: Label 'Could not download file';
    begin
        FileName := GetFileName(FullFileName);

        // Find file in import archive directory
        CurrentFilePath := FileManagement.CombinePath(GetEDIImportArchivePath(true), FileName);

        if not FileExists(CurrentFilePath) then
            Error(FileNotFoundErr);

        if not DownloadFile(CurrentFilePath) then
            Error(DownloadFailedErr);
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The path to the export file.</param>
    procedure DownloadExportFile(FullFileName: Text[2048])
    var
        FileManagement: Codeunit "File Management";
        DownloadNotification: Notification;
        AltPath, CurrentFilePath, FileName : Text;
    begin
        FileName := GetFileName(FullFileName);

        if FileExists(FullFileName) then
            CurrentFilePath := FullFileName
        else begin
            // Find file in export directory
            AltPath := FileManagement.CombinePath(GetEDIExportPath(true), FileName);
            if FileExists(AltPath) then
                CurrentFilePath := AltPath
            else begin
                // Find file in export archive directory
                AltPath := FileManagement.CombinePath(GetEDIExportArchivePath(true), FileName);
                if FileExists(AltPath) then
                    CurrentFilePath := AltPath
            end;
        end;

        if CurrentFilePath = '' then
            Error(FileNotFoundErr);

        if not DownloadFile(CurrentFilePath) then
            Error(DownloadFailedErr);

        DownloadNotification.Message := StrSubstNo(DownloadedFileLbl, CurrentFilePath);
        DownloadNotification.Scope := NotificationScope::LocalScope;
        DownloadNotification.Send();
    end;

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FullFileName">The path to the import file.</param>
    /// <param name="ILNReceiver">The iln/gln of the receiver.</param>
    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])
    var
        FileManagement: Codeunit "File Management";
        DownloadNotification: Notification;
        AltPath, CurrentFilePath, FileName : Text;
    begin
        FileName := GetFileName(FullFileName);

        if FileExists(FullFileName) then
            CurrentFilePath := FullFileName
        else begin
            // Find file in export directory
            AltPath := FileManagement.CombinePath(GetExportPath(ILNReceiver, true), FileName);
            if FileExists(AltPath) then
                CurrentFilePath := AltPath
            else begin
                // Find file in export archive directory
                AltPath := FileManagement.CombinePath(GetEDIExportArchivePath(true), FileName);
                if FileExists(AltPath) then
                    CurrentFilePath := AltPath
            end;
        end;

        if CurrentFilePath = '' then
            Error(FileNotFoundErr);

        if not DownloadFile(CurrentFilePath) then
            Error(DownloadFailedErr);

        DownloadNotification.Message := StrSubstNo(DownloadedFileLbl, CurrentFilePath);
        DownloadNotification.Scope := NotificationScope::LocalScope;
        DownloadNotification.Send();
    end;

    /// <summary>
    /// Moves a processed file to the archive directory.
    /// </summary>
    /// <param name="FullFileName">Full path of the file to be archived.</param>
    procedure ArchiveFile(var FullFileName: Text[2048])
    var
        ArchiveDirectoryPath: Text;
        TimeStamp: Text;
        ArchiveFileName: Text[250];
        FullArchiveFileName: Text[2048];
        FileManagement: Codeunit "File Management";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        AppendIndex: Integer;
    begin
        ArchiveDirectoryPath := GetEDIImportArchivePath(true);

        TimeStamp := BETFNEDIMgt.GetTimeStamp();
        ArchiveFileName := TimeStamp + GetFileName(FullFileName);
        ArchiveFileName := FileManagement.GetSafeFileName(ArchiveFileName);

        FullArchiveFileName := FileManagement.CombinePath(ArchiveDirectoryPath, ArchiveFileName);

        // append filename if file existing
        while FileManagement.ServerFileExists(FullArchiveFileName) and (StrLen(ArchiveFileName) <= 250) do begin
            AppendIndex := AppendIndex + 1;
            ArchiveFileName := FileManagement.AppendFileNameWithIndex(ArchiveFileName, AppendIndex);
            FullArchiveFileName := FileManagement.CombinePath(ArchiveDirectoryPath, ArchiveFileName);
        end;

        FileManagement.CopyServerFile(FullFileName, FullArchiveFileName, false);
        FileManagement.DeleteServerFile(FullFileName);
    end;

    /// <summary>
    /// Reads the import directory.
    /// </summary>
    /// <returns>all files in the directory</returns>
    procedure ReadImportDirectory(): Record "Name/Value Buffer"
    var
        NameValueBuffer: Record "Name/Value Buffer";
        ImportPath: Text[250];
    begin
        ImportPath := GetEDIImportPath(true);
        NameValueBuffer := ReadDirectory(ImportPath);
        exit(NameValueBuffer);
    end;

    /// <summary>
    /// Gets the full name (path) of a file.
    /// </summary>
    /// <param name="ExportPath">The path to the export directory.</param>
    /// <param name="FileName">The name of the file to export.</param>
    /// <returns>The full path.</returns>
    local procedure GetFullFileName(ExportPath: Text[250]; FileName: Text[250]): Text[250]
    var
        FileManagement: Codeunit "File Management";
        FullFilePath: Text[250];
        FileAlreadyExistsErr: Label 'File %1 already exists.', Comment = '%1 = file name';
    begin
        FullFilePath := CopyStr(FileManagement.CombinePath(ExportPath, FileName), 1, MaxStrLen(FullFilePath));

        if FileManagement.ServerFileExists(FullFilePath) then
            Error(StrSubstNo(FileAlreadyExistsErr, FileName));

        exit(FullFilePath);
    end;

    /// <summary>
    /// Gets the export path.
    /// </summary>
    /// <param name="ILNReceiver">The ILN receiver code.</param>
    /// <returns>The export path.</returns>
    local procedure GetExportPath(ILNReceiver: Code[13]; ThrowError: Boolean): Text[250]
    var
        BETFNGLN: Record "BET FN GLN";
        ExportPath: Text;
    begin
        GetEDISetup();
        GetFashionSetup();

        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Export Path");
            ExportPath := BETFNEDISetup."EDI Test Export Path";
        end else begin
            ExportPath := BETFNEDISetup."EDI Export Path";
            if ThrowError then
                BETFNEDISetup.TestField("EDI Export Path");
            if ILNReceiver <> '' then begin
                if BETFNGLN.Get(ILNReceiver) then
                    if BETFNGLN."Alternative Export Path" <> '' then
                        ExportPath := BETFNGLN."Alternative Export Path";
            end;
        end;

        exit(ExportPath);
    end;

    /// <summary>
    /// Return EDI Export path.
    /// </summary>
    /// <returns>EDI export path for test/production</returns>
    local procedure GetEDIExportPath(ThrowError: Boolean): Text
    begin
        GetEDISetup();
        GetFashionSetup();

        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Export Path");
            exit(BETFNEDISetup."EDI Test Export Path");
        end else begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Export Path");
            exit(BETFNEDISetup."EDI Export Path");
        end;
    end;

    /// <summary>
    /// Return EDI Export Archive path.
    /// </summary>
    /// <returns>EDI export archive path for test/production</returns>
    local procedure GetEDIExportArchivePath(ThrowError: Boolean): Text
    begin
        GetEDISetup();
        GetFashionSetup();

        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Export Archive Path");
            exit(BETFNEDISetup."EDI Test Export Archive Path");
        end else begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Export Archive Path");
            exit(BETFNEDISetup."EDI Export Archive Path");
        end;
    end;

    /// <summary>
    /// Return EDI Import path.
    /// </summary>
    /// <returns>EDI import path for test/production</returns>
    local procedure GetEDIImportPath(ThrowError: Boolean): Text
    begin
        GetEDISetup();
        GetFashionSetup();

        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Import Path");
            exit(BETFNEDISetup."EDI Test Import Path");
        end else begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Import Path");
            exit(BETFNEDISetup."EDI Import Path");
        end;
    end;

    /// <summary>
    /// Return EDI Import Archive path.
    /// </summary>
    /// <returns>EDI import archive path for test/production</returns>
    local procedure GetEDIImportArchivePath(ThrowError: Boolean): Text
    begin
        GetEDISetup();
        GetFashionSetup();

        if BETFNFashionSetup."Test Database" then begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Test Import Archive Path");
            exit(BETFNEDISetup."EDI Test Import Archive Path");
        end else begin
            if ThrowError then
                BETFNEDISetup.TestField("EDI Import Archive Path");
            exit(BETFNEDISetup."EDI Import Archive Path");
        end;
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
            GotFashionSetup := true;
        end;
    end;

    local procedure GetEDISetup()
    begin
        if not GotEDISetup then begin
            BETFNEDISetup.Get();
            GotEDISetup := true;
        end;
    end;

}
#endif