/// <summary>
/// Provides the default implementation for EDI storage (On-Premises).
/// 
/// Modules: [edi]
/// </summary>
codeunit 5079260 "BET FN EDI On-Premises Storage" implements "BET FN EDI Storage"
{
    trigger OnRun()
    begin

    end;

    [Scope('OnPrem')]
    procedure DownloadFile(FilePath: Text[250]): Boolean;
    begin
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure FileExists(FilePath: Text[250]): Boolean;
    var
        FileManagement: Codeunit "File Management";
    begin
        exit(FileManagement.ServerFileExists(FilePath));
    end;

    [Scope('OnPrem')]
    procedure ReadDirectory(Path: Text[250]): List of [Text];
    begin

    end;

    /// <summary>
    /// Reads a file from a specified path.
    /// </summary>
    /// <param name="TempBlob">The TempBlob codeunit containing the file content.</param>
    /// <param name="FilePath">The path to the file.</param>
    [Scope('OnPrem')]
    procedure ReadFile(FilePath: Text[250]): List of [Text];
    var
        EDISetup_LT: Record "BET FN EDI Setup";
        Filemanagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        ImportFileList: List of [Text];
        FileInStream: InStream;
        ReadText: Text;
        FileNotFoundErr: Label 'File %1 not found.', Comment = '%1 = file path';
        FileEmptyErr: Label 'File %1 is empty.', Comment = '%1 = file path';
    begin
        if not FileExists(FilePath) then
            Error(StrSubstNo(FileNotFoundErr, FilePath));

        FileManagement.BLOBImportFromServerFile(TempBlob, FilePath);
        if not TempBlob.HasValue() then
            Error(StrSubstNo(FileEmptyErr, FilePath));

        EDISetup_LT.Get();
        if EDISetup_LT."Use UTF-8 Files" then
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
    [Scope('OnPrem')]
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[250]; IDReceiver: Text[35]; var ErrorResponse: Text[250]): Boolean;
    var
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileOutStream: OutStream;
        Line: Text;
        LineCount: Integer;
        FileContentEmptyErr: Label 'The File content is empty.';
        ExportPath: Text[250];
    begin
        ExportPath := GetExportPath(IDReceiver);

        LineCount := FileContent.Count();
        if LineCount = 0 then begin
            ErrorResponse := FileContentEmptyErr;
            exit(false);
        end;

        TempBlob.CreateOutStream(FileOutStream);
        foreach Line in FileContent do begin
            FileOutStream.WriteText(Line);
        end;
        FileManagement.BLOBExportToServerFile(TempBlob, GetFullFilePath(ExportPath, FileName));

        exit(true);
    end;

    #region On-Premises procedures

    /// <summary>
    /// Gets the full path of a file.
    /// </summary>
    /// <param name="ExportPath">The path to the export directory.</param>
    /// <param name="FileName">The name of the file to export.</param>
    /// <returns>The full path.</returns>
    [Scope('OnPrem')]
    local procedure GetFullFilePath(ExportPath: Text[250]; FileName: Text[250]): Text[250]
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
    [Scope('OnPrem')]
    local procedure GetExportPath(ILNReceiver: Code[13]): Text[250]
    var
        FashionSetup: Record "BET FN Fashion Setup";
        EDISetup: Record "BET FN EDI Setup";
        GLN: Record "BET FN GLN";
        ExportPath: Text;
    begin
        EDISetup.Get();

        FashionSetup.Get();
        if FashionSetup."Test Database" then begin
            EDISetup.TestField("EDI Test Export Path");
            ExportPath := EDISetup."EDI Test Export Path";
        end else begin
            ExportPath := EDISetup."EDI Export Path";
            EDISetup.TestField("EDI Export Path");
            if ILNReceiver <> '' then begin
                if GLN.Get(ILNReceiver) then
                    if GLN."Alternative Export Path" <> '' then
                        ExportPath := GLN."Alternative Export Path";
            end;
        end;

        exit(ExportPath);
    end;

    #endregion
}