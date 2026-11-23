codeunit 5079239 "BET FN EDI Az Blob Storage" implements "BET FN EDI Storage"
{
    Access = Public;
    Permissions = tabledata "ABS Container Content" = r,
        tabledata "BET FN EDI Setup" = r,
        tabledata "BET FN GLN" = r;

    var
        BETFNEDISetup: Record "BET FN EDI Setup";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        GotEDISetup: Boolean;
        GotFashionSetup: Boolean;
        BlobStorageBaseUrlLbl: Label 'https://%1.blob.core.windows.net', Comment = '%1 = Storage Account Name', Locked = true;

    /// <summary>
    /// Moves a processed file to the archive storage container.
    /// </summary>
    /// <param name="FullFileName">Full uri of the file to be archived.</param>
#pragma warning disable AA0150
    procedure ArchiveFile(var FullFileName: Text[2048])
#pragma warning restore AA0150
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSBlobClient2: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOperationResponse2: Codeunit "ABS Operation Response";
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        FileManagement: Codeunit "File Management";
        ArchiveFileName: Text;
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
        TimeStamp: Text;
        FullFileNameForCopyBLOB: Text[2048];
    begin
        TimeStamp := BETFNEDIMgt.GetTimeStamp();
        ArchiveFileName := TimeStamp + this.GetFileName(FullFileName);
        ArchiveFileName := FileManagement.GetSafeFileName(ArchiveFileName);
        ABSBlobClient := this.GetImportArchiveStorageContainerClient();
        this.OnArchiveFileOnBeforeCopyBlob(ArchiveFileName, FullFileName);

        //TODO Needed better solution to handle umlauts in file names
        // In ArchiveFilename Umlauts are no problem, maybe because ABSBlobClient points to the Archive Location.
        FullFileNameForCopyBLOB := this.ConvertUmlautsForURL(ABSBlobClient, FullFileName);
        ABSOperationResponse := ABSBlobClient.CopyBlob(ArchiveFileName, FullFileNameForCopyBLOB);

        if not ABSOperationResponse.IsSuccessful() then
            Error(ErrorInfo.Create(ABSOperationResponse.GetError(), true))
        // delete import file
        else begin
            // Datei nicht löschen, wenn nicht archiviert werden konnte
            this.DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
            ABSBlobClient2 := this.GetImportStorageContainerClient();
            ABSOperationResponse2 := ABSBlobClient2.DeleteBlob(Blob);
            if not ABSOperationResponse2.IsSuccessful() then
                Error(ErrorInfo.Create(ABSOperationResponse.GetError(), true));

            this.GetImportArchiveStorageContainer(StorageAccount, StorageContainer);
            FullFileName := CopyStr(CreateURI(StorageAccount, StorageContainer, ArchiveFileName), 1, MaxStrLen(FullFileName));
        end;
    end;

    /// <summary>
    /// Checks if connection to the az blob storage is succesfull.
    /// </summary>
    /// <returns>true when connection works.</returns>
    procedure CheckStorageConnection(): Boolean
    begin
        this.CheckDefaultAzContainersAccessable();
    end;

    /// <summary>
    /// Checks if a given storage container exists.
    /// </summary>
    /// <param name="Path">The storage container name.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure DirectoryExists(Path: Text[2048]): Boolean
    var
        NotImplementedErr: Label 'not implemented';
    begin
        Error(NotImplementedErr);
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FullFileName">The uri of the export file.</param>
    procedure DownloadExportFile(FullFileName: Text[2048])
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSBlobClient2: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOperationResponse2: Codeunit "ABS Operation Response";
        ErrorInfo: ErrorInfo;
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        ABSBlobClient := this.GetExportStorageContainerClient();
        this.DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        // download from archive if file does not exist
        if not ABSOperationResponse.IsSuccessful() then begin
            ABSBlobClient2 := this.GetExportArchiveStorageContainerClient();
            ABSOperationResponse2 := ABSBlobClient2.GetBlobAsFile(Blob);
            if not ABSOperationResponse2.IsSuccessful() then begin
                ErrorInfo.Message(ABSOperationResponse2.GetError());
                Error(ErrorInfo);
            end;
        end
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FullFileName">The uri of the export file.</param>
    /// <param name="ILNReceiver">The ILN of the EDI receiver.</param>
    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSBlobClient2: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOperationResponse2: Codeunit "ABS Operation Response";
        ErrorInfo: ErrorInfo;
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // get blob name
        this.DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);

        // get az client
        if ILNReceiver <> '' then begin
            this.GetExportStorageContainerForILN(ILNReceiver, StorageAccount, StorageContainer);
            ABSBlobClient := this.GetStorageContainerClient(StorageAccount, StorageContainer);
        end else
            ABSBlobClient := this.GetExportStorageContainerClient();

        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        // download from archive if file does not exist
        if not ABSOperationResponse.IsSuccessful() then begin
            ABSBlobClient2 := this.GetExportArchiveStorageContainerClient();
            ABSOperationResponse2 := ABSBlobClient2.GetBlobAsFile(Blob);
            if not ABSOperationResponse2.IsSuccessful() then begin
                ErrorInfo.Message(ABSOperationResponse2.GetError());
                Error(ErrorInfo);
            end;
        end
    end;

    /// <summary>
    /// Downloads the given file.
    /// </summary>
    /// <param name="FullFileName">The uri of the file.</param>
    /// <returns>true if successful, false otherwise.</returns>
    procedure DownloadFile(FullFileName: Text[2048]): Boolean
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        this.DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSBlobClient := this.GetStorageContainerClient(StorageAccount, StorageContainer);
        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        if ABSOperationResponse.IsSuccessful() then
            exit(true);
        exit(false);
    end;

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FileName">The uri of the import file.</param>
    procedure DownloadImportFile(FileName: Text[2048])
    var
        TempABSContainerContent: Record "ABS Container Content" temporary;
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ErrorInfo: ErrorInfo;
        FileNotFoundMsg: Label 'File not found.';
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        this.DeconstructURI(FileName, StorageAccount, StorageContainer, Blob);
        ABSBlobClient := this.GetImportArchiveStorageContainerClient();
        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        if not ABSOperationResponse.IsSuccessful() then begin
            ABSBlobClient := this.GetImportArchiveStorageContainerClient();
            ABSOperationResponse := ABSBlobClient.ListBlobs(TempABSContainerContent);
            if not ABSOperationResponse.IsSuccessful() then begin
                ErrorInfo.Message(ABSOperationResponse.GetError());
                Error(ErrorInfo);
            end;
            this.DeconstructURI(FileName, StorageAccount, StorageContainer, Blob);
            TempABSContainerContent.Reset();
            TempABSContainerContent.SetFilter("Full Name", '*' + '_' + Blob);
            if TempABSContainerContent.FindFirst() then
                ABSOperationResponse := ABSBlobClient.GetBlobAsFile(TempABSContainerContent."Full Name")
            else
                Message(FileNotFoundMsg);
        end;
    end;

    /// <summary>
    /// Checks if a given file path exists.
    /// </summary>
    /// <param name="FullFileName">The path to the file.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure FileExists(FullFileName: Text[2048]): Boolean
    var
        NotImplementedErr: Label 'not implemented';
    begin
        Error(NotImplementedErr);
    end;

    /// <summary>
    /// Returns the extracted file name of a full file name (full path)
    /// </summary>
    /// <param name="FullFileName">The full name of the file.</param>
    /// <returns>The name of the file.</returns>
    procedure GetFileName(FullFileName: Text[2048]): Text[255]
    var
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        this.DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        exit(CopyStr(Blob, 1, 255));
    end;

    /// <summary>
    /// Lists the contents of a storage container.
    /// </summary>
    /// <param name="Path">The uri of the storage container.</param>
    /// <param name="NameValueBuffer">all files in the storage container</param>
    procedure ReadDirectory(Path: Text[2048]; var NameValueBuffer: Record "Name/Value Buffer" temporary)
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageAccount: Text;
        StorageBaseURL: Text;
        StorageContainer: Text;
    begin
        this.DeconstructURI(Path, StorageAccount, StorageContainer);
        ABSBlobClient := this.GetStorageContainerClient(StorageAccount, StorageContainer);
        StorageBaseURL := this.CreateURI(StorageAccount, StorageContainer, '');
        this.ListBlobs(ABSBlobClient, StorageBaseURL, '', NameValueBuffer);
    end;

    /// <summary>
    /// Reads a file from a specified uri.
    /// </summary>
    /// <param name="FullFileName">The uri of the file.</param>
    /// <returns>The file content</returns>
    procedure ReadFile(FullFileName: Text[2048]): List of [Text]
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        ErrorInfo: ErrorInfo;
        FileInstream: InStream;
        Authorization: Interface "Storage Service Authorization";
        ImportFileList: List of [Text];
        TempBlobOutStream: OutStream;
        Blob: Text;
        ReadText: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        this.DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        Authorization := this.GetAuth();
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, Authorization);
        ABSOperationResponse := ABSBlobClient.GetBlobAsStream(Blob, FileInstream);
        if not ABSOperationResponse.IsSuccessful() then begin
            ErrorInfo.Message(ABSOperationResponse.GetError());
            Error(ErrorInfo);
        end;

        // stream to blob again to handle encoding settings
        TempBlob.CreateOutStream(TempBlobOutStream);
        CopyStream(TempBlobOutStream, FileInstream);
        Clear(FileInstream);

        case this.BETFNEDISetup."ImportFileEncoding" of
            this.BETFNEDISetup."ImportFileEncoding"::"MS-DOS":
                TempBlob.CreateInStream(FileInstream, TextEncoding::MSDos);
            this.BETFNEDISetup."ImportFileEncoding"::"UTF-8":
                TempBlob.CreateInStream(FileInstream, TextEncoding::UTF8);
            this.BETFNEDISetup."ImportFileEncoding"::"UTF-16":
                TempBlob.CreateInStream(FileInstream, TextEncoding::UTF16);
            this.BETFNEDISetup."ImportFileEncoding"::WINDOWS:
                TempBlob.CreateInStream(FileInstream, TextEncoding::Windows);
        end;

        while not FileInstream.EOS() do begin
            FileInstream.ReadText(ReadText);
            ImportFileList.Add(ReadText);
        end;

        exit(ImportFileList);
    end;

    /// <summary>
    /// Reads the import storage container.
    /// </summary>
    /// <param name="NameValueBuffer">all files in the storage container</param>
    procedure ReadImportDirectory(var NameValueBuffer: Record "Name/Value Buffer" temporary)
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        BlobPrefix: Text;
        StorageAccount: Text;
        StorageBaseURL: Text;
        StorageContainer: Text;
    begin
        ABSBlobClient := this.GetImportStorageContainerClient();
        this.GetImportStorageContainer(StorageAccount, StorageContainer, BlobPrefix);
        StorageBaseURL := this.CreateURI(StorageAccount, StorageContainer, '');
        this.ListBlobs(ABSBlobClient, StorageBaseURL, BlobPrefix, NameValueBuffer);
    end;

    /// <summary>
    /// Writes content to a file.
    /// </summary>
    /// <param name="FileContent">The contents to write.</param>
    /// <param name="FileName">The path to the file.</param>
    /// <param name="IDReceiver">The ID of the EDI receiver.</param>
    /// <param name="ErrorResponse">The error codes.</param>
    /// <param name="FullFileName">The full name of the file.</param>
    /// <returns>true if file write was successful, false otherwise.</returns>
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[2048]; IDReceiver: Text[35]; var ErrorResponse: Text[250]; var FullFileName: Text[2048]): Boolean
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        TypeHelper: Codeunit "Type Helper";
        FileInStream: InStream;
        LineCount: Integer;
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        FileContentEmptyErr: Label 'The file content is empty.', MaxLength = 250;
        FileOutStream: OutStream;
        Line: Text;
        StorageAccount: Text;
        StorageContainer: Text;
        CRLF: Text[2];
    begin
        this.GetExportStorageContainerForILN(CopyStr(IDReceiver, 1, 13), StorageAccount, StorageContainer);

        LineCount := FileContent.Count();
        if LineCount = 0 then begin
            ErrorResponse := FileContentEmptyErr;
            exit(false);
        end;

        case this.BETFNEDISetup."ExportFileEncoding" of
            this.BETFNEDISetup."ExportFileEncoding"::"MS-DOS":
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::MSDos);
            this.BETFNEDISetup."ExportFileEncoding"::"UTF-8":
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::UTF8);
            this.BETFNEDISetup."ExportFileEncoding"::"UTF-16":
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::UTF16);
            this.BETFNEDISetup."ExportFileEncoding"::WINDOWS:
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::Windows);
        end;

        // add line break
        CRLF := '';
        case this.BETFNEDISetup."ExportFileLineBreak" of
            this.BETFNEDISetup."ExportFileLineBreak"::Windows:
                CRLF := TypeHelper.CRLFSeparator();
            this.BETFNEDISetup."ExportFileLineBreak"::Unix:
                CRLF := TypeHelper.LFSeparator();
        end;

        foreach Line in FileContent do begin
            Line := Line + CRLF;
            FileOutStream.WriteText(Line);
        end;

        case this.BETFNEDISetup."ExportFileEncoding" of
            this.BETFNEDISetup."ExportFileEncoding"::"MS-DOS":
                TempBlob.CreateInStream(FileInStream, TextEncoding::MSDos);
            this.BETFNEDISetup."ExportFileEncoding"::"UTF-8":
                TempBlob.CreateInStream(FileInStream, TextEncoding::UTF8);
            this.BETFNEDISetup."ExportFileEncoding"::"UTF-16":
                TempBlob.CreateInStream(FileInStream, TextEncoding::UTF16);
            this.BETFNEDISetup."ExportFileEncoding"::WINDOWS:
                TempBlob.CreateInStream(FileInStream, TextEncoding::Windows);
        end;

        // upload to az
        StorageServiceAuthorization := this.GetAuth();
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FileName, FileInStream);
        if ABSOperationResponse.IsSuccessful() then begin
            FullFileName := CopyStr(this.CreateURI(StorageAccount, StorageContainer, FileName), 1, 2048);
            exit(true)
        end else
            exit(false);
    end;

    local procedure CheckDefaultAzContainersAccessable()
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ExportArchiveCntLbl: Label 'Export Archive';
        ExportCntLbl: Label 'Export';
        ImportArchiveCntLbl: Label 'Import Archive';
        ImportCntLbl: Label 'Import';
    begin
        // ABS Storage Container Import
        ABSBlobClient := this.GetImportStorageContainerClient();
        this.CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ImportCntLbl);

        // ABS Storage Container Import Archive
        ABSBlobClient := this.GetImportArchiveStorageContainerClient();
        this.CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ImportArchiveCntLbl);

        // ABS Storage Container Export
        ABSBlobClient := this.GetExportStorageContainerClient();
        this.CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ExportCntLbl);

        // ABS Storage Container Export Archive
        ABSBlobClient := this.GetExportArchiveStorageContainerClient();
        this.CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ExportArchiveCntLbl);
    end;

    local procedure CheckStorageContainerAccessableThrowNotification(ABSBlobClient: Codeunit "ABS Blob Client"; StorageContainerName: Text)
    var
        ErrorMessage: Text;
    begin
        if this.CheckStorageContainerIsAccessable(ABSBlobClient, ErrorMessage) then
            CreateConnectionSuccesfullNotification(StorageContainerName)
        else
            this.CreateConnectionErrorNotification(StorageContainerName, ErrorMessage);
    end;

    local procedure CheckStorageContainerIsAccessable(var ABSBlobClient: Codeunit "ABS Blob Client"; var ErrorMessage: Text): Boolean
    var
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        FileOutStream: OutStream;
        FileContent: Text;
        TempFileName: Text;
        ConnectionTestLbl: Label 'connection_test_%1.txt', Comment = '%1: timestamp';
    begin
        Clear(TempBlob);
        TempFileName := FileManagement.GetSafeFileName(StrSubstNo(ConnectionTestLbl, Format(CurrentDateTime())));
        FileContent := Format(CurrentDateTime());
        TempBlob.CreateOutStream(FileOutStream, TextEncoding::UTF8);
        FileOutStream.WriteText(FileContent);
        TempBlob.CreateInStream(FileInStream);
        ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(TempFileName, FileInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            ABSBlobClient.DeleteBlob(TempFileName);
            exit(true);
        end else begin
            ErrorMessage := ABSOperationResponse.GetError();
            exit(false);
        end;
    end;

    local procedure CreateConnectionErrorNotification(FieldCaption: Text; ErrorText: Text)
    var
        SPNotification: Notification;
        ContainerNotFoundMsg: Label 'Connection to az container %1 not successful. %2', Comment = '%1: name of container, %2: error message';
    begin
        SPNotification.Message(StrSubstNo(ContainerNotFoundMsg, FieldCaption, ErrorText).Replace('\\', ' '));
        SPNotification.Send();
    end;

    local procedure CreateConnectionSuccesfullNotification(FieldCaption: Text)
    var
        SPNotification: Notification;
        ContainerFoundMsg: Label 'Connection to az container %1 successful.', Comment = '%1: name of container';
    begin
        SPNotification.Message(StrSubstNo(ContainerFoundMsg, FieldCaption));
        SPNotification.Send();
    end;

    local procedure CreateURI(StorageAccount: Text; StorageContainer: Text; Blob: Text): Text
    var
        URI: Text;
    begin
        // https://myaccount.blob.core.windows.net/mycontainer/myblob
        URI := StrSubstNo(this.BlobStorageBaseUrlLbl, StorageAccount);
        if StorageContainer <> '' then
            URI := URI + '/' + StorageContainer;
        if Blob <> '' then
            URI := URI + '/' + Blob;
        exit(URI)
    end;

    local procedure DeconstructURI(URI: Text; var StorageAccount: Text; var StorageContainer: Text)
    var
        Blob: Text;
    begin
        this.DeconstructURI(URI, StorageAccount, StorageContainer, Blob);
    end;

    local procedure DeconstructURI(URI: Text; var StorageAccount: Text; var StorageContainer: Text; var Blob: Text)
    var
        TempGroups: Record Groups temporary;
        TempMatches: Record Matches temporary;
        Regex: Codeunit Regex;
        BlobRegex: Text;
        BlobUriRegex: Text;
        ContainerRegex: Text;
        StorageAccountRegex: Text;
    begin
        // example: https://myaccount.blob.core.windows.net/mycontainer/myblob
        StorageAccountRegex := '[a-z0-9]{3,24}';
        ContainerRegex := '[a-z0-9](?!.*--)[a-z0-9-]{1,61}[a-z0-9]';
        BlobRegex := '.{1,1024}';
        BlobUriRegex := '^http[s]?:\/\/(' + StorageAccountRegex + ')\.blob.core.windows.net\/(?:(\$root|(?:' + ContainerRegex + '))\/)?(' + BlobRegex + ')$';
        // an encoded path separator (%2f) hides the container from the regex and ends up in the blob name
        URI := Regex.Replace(URI, '(?i)%2f', '/');
        Regex.Match(URI, BlobUriRegex, 0, TempMatches);
        Regex.Groups(TempMatches, TempGroups);
        if TempGroups.Get(1) then
            StorageAccount := TempGroups.ReadValue();
        if TempGroups.Get(2) then
            StorageContainer := TempGroups.ReadValue();
        if TempGroups.Get(3) then
            Blob := TempGroups.ReadValue();
    end;

    [NonDebuggable]
    local procedure GetAuth(): Interface "Storage Service Authorization"
    var
        StorageServiceAuthorization: Codeunit "Storage Service Authorization";
        Authorization: Interface "Storage Service Authorization";
        ListOfServices: List of [Enum "SAS Service Type"];
        ListOfResources: List of [Enum "SAS Resource Type"];
        ListOfPermissions: List of [Enum "SAS Permission"];
    begin
        this.GetEDISetup();
        this.GetFashionSetup();

        ListOfServices.Add(Enum::"SAS Service Type"::Blob);
        ListOfResources.Add(Enum::"SAS Resource Type"::Object);
        ListOfPermissions.Add(Enum::"SAS Permission"::Read);
        ListOfPermissions.Add(Enum::"SAS Permission"::Add);
        ListOfPermissions.Add(Enum::"SAS Permission"::Create);
        ListOfPermissions.Add(Enum::"SAS Permission"::Write);
        ListOfPermissions.Add(Enum::"SAS Permission"::Delete);
        ListOfPermissions.Add(Enum::"SAS Permission"::List);

        if this.BETFNFashionSetup."Test Database" then begin
            if this.BETFNEDISetup.GetABSSAStokenTestSecret().IsEmpty() then
                Authorization := StorageServiceAuthorization.CreateSharedKey(this.BETFNEDISetup.GetABSSharedKeyImportTestSecretText())
            else
                Authorization := StorageServiceAuthorization.UseReadySAS(this.BETFNEDISetup.GetABSSAStokenTestSecret());
        end else
            if this.BETFNEDISetup.GetABSSAStokenSecret().IsEmpty() then
                Authorization := StorageServiceAuthorization.CreateSharedKey(this.BETFNEDISetup.GetABSSharedKeyImportSecretText())
            else
                Authorization := StorageServiceAuthorization.UseReadySAS(this.BETFNEDISetup.GetABSSAStokenSecret());
        exit(Authorization);
    end;

    procedure DeleteABSStorageConnection()
    begin
        this.GetEDISetup();
        this.GetFashionSetup();

        if this.BETFNFashionSetup."Test Database" then
            if this.BETFNEDISetup.DeleteABSSAStokenTestSecret() and this.BETFNEDISetup.DeleteABSSharedKeyImportTestSecretText() then
                this.CreateConnectionDeletedNotification(this.BETFNEDISetup."ABS StgAcc. Test", true)
            else
                this.CreateConnectionDeletedNotification(this.BETFNEDISetup."ABS StgAcc. Test", false)
        else
            if this.BETFNEDISetup.DeleteABSSAStokenSecret() and this.BETFNEDISetup.DeleteABSSharedKeyImportSecretText() then
                this.CreateConnectionDeletedNotification(this.BETFNEDISetup."ABS StgAcc.", true)
            else
                this.CreateConnectionDeletedNotification(this.BETFNEDISetup."ABS StgAcc.", false);
    end;

    local procedure CreateConnectionDeletedNotification(FieldCaption: Text; Successful: Boolean)
    var
        SPNotification: Notification;
        SuccessMsg: Label 'Connection to az container %1 deleted.', Comment = '%1: name of container';
        ErrorMsg: Label 'Connection to az container %1 not deleted.', Comment = '%1: name of container';
    begin
        if Successful then
            SPNotification.Message(StrSubstNo(SuccessMsg, FieldCaption).Replace('\\', ' ')) else
            SPNotification.Message(StrSubstNo(ErrorMsg, FieldCaption).Replace('\\', ' '));
        SPNotification.Send();
    end;

    local procedure GetEDISetup()
    begin
        if not this.GotEDISetup then begin
            this.BETFNEDISetup.Get();
            this.GotEDISetup := true;
        end;
    end;

    local procedure GetExportArchiveStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        this.GetEDISetup();
        this.GetFashionSetup();
        if this.BETFNFashionSetup."Test Database" then begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Exp. Archive Test";
        end else begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc.";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Export Archive";
        end;
    end;

    local procedure GetExportArchiveStorageContainerClient(): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // ABS Storage Container Export Archive
        StorageServiceAuthorization := this.GetAuth();
        this.GetExportArchiveStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetExportStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        this.GetEDISetup();
        this.GetFashionSetup();
        if this.BETFNFashionSetup."Test Database" then begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Export Test";
        end else begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc.";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Export";
        end;
    end;

    local procedure GetExportStorageContainerClient(): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // ABS Storage Container Export
        StorageServiceAuthorization := this.GetAuth();
        this.GetExportStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    /// <summary>
    /// Gets the export path.
    /// </summary>
    /// <param name="ILNReceiver">The ILN receiver code.</param>
    /// <param name="StorageAccount">The storage account.</param>
    /// <param name="StorageContainer">The storage container.</param>
    local procedure GetExportStorageContainerForILN(ILNReceiver: Code[13]; var StorageAccount: Text; var StorageContainer: Text)
    var
        BETFNGLN: Record "BET FN GLN";
    begin
        this.GetFashionSetup();
        this.GetExportStorageContainer(StorageAccount, StorageContainer);
        if ILNReceiver <> '' then
            if BETFNGLN.Get(ILNReceiver) then
                if BETFNGLN."Alt. Export Az Strg. Container" <> '' then
                    StorageContainer := BETFNGLN."Alt. Export Az Strg. Container";
    end;

    local procedure GetFashionSetup()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if not this.GotFashionSetup then begin
            BETFNHelpersSetup.GetFashionSetup(this.BETFNFashionSetup);
            this.GotFashionSetup := true;
        end;
    end;

    local procedure GetImportArchiveStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        this.GetEDISetup();
        this.GetFashionSetup();
        if this.BETFNFashionSetup."Test Database" then begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Imp. Archive Test";
        end else begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc.";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Import Archive";
        end;
    end;

    local procedure GetImportArchiveStorageContainerClient(): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // ABS Storage Container Import Archive
        StorageServiceAuthorization := this.GetAuth();
        this.GetImportArchiveStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetImportStorageContainer(var StorageAccount: Text; var StorageContainer: Text; var BlobPrefix: Text)
    var
        SeparatorPosition: Integer;
    begin
        this.GetEDISetup();
        this.GetFashionSetup();
        if this.BETFNFashionSetup."Test Database" then begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Import Test";
        end else begin
            StorageAccount := this.BETFNEDISetup."ABS StgAcc.";
            StorageContainer := this.BETFNEDISetup."ABS StgCnt. Import";
        end;

        SeparatorPosition := StrPos(StorageContainer, '/');
        if SeparatorPosition = 0 then
            exit;

        BlobPrefix := CopyStr(StorageContainer, SeparatorPosition + 1);
        StorageContainer := CopyStr(StorageContainer, 1, SeparatorPosition - 1);
        if not BlobPrefix.EndsWith('/') then
            BlobPrefix += '/';
    end;

    local procedure GetImportStorageContainerClient(): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        BlobPrefix: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // ABS Storage Container Import
        StorageServiceAuthorization := this.GetAuth();
        this.GetImportStorageContainer(StorageAccount, StorageContainer, BlobPrefix);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetStorageContainerClient(StorageAccount: Text; StorageContainer: Text): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
    begin
        // ABS Storage Container Export Archive
        StorageServiceAuthorization := this.GetAuth();
        this.GetExportArchiveStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure ListBlobs(ABSBlobClient: Codeunit "ABS Blob Client"; StorageBaseURL: Text; BlobPrefix: Text; var NameValueBuffer: Record "Name/Value Buffer" temporary)
    var
        TempContainerContent: Record "ABS Container Content" temporary;
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOptionalParameters: Codeunit "ABS Optional Parameters";
        ErrorInfo: ErrorInfo;
        i: Integer;
    begin
        if BlobPrefix = '' then
            ABSOperationResponse := ABSBlobClient.ListBlobs(TempContainerContent)
        else begin
            ABSOptionalParameters.Prefix(BlobPrefix);
            ABSOperationResponse := ABSBlobClient.ListBlobs(TempContainerContent, ABSOptionalParameters);
        end;
        if (not ABSOperationResponse.IsSuccessful()) then begin
            ErrorInfo.Message(ABSOperationResponse.GetError());
            Error(ErrorInfo);
        end;

        TempContainerContent.Reset();
        if TempContainerContent.FindSet() then begin
            i := 1;
            repeat
                NameValueBuffer.Init();
                NameValueBuffer.ID := i;
                NameValueBuffer.Name := CopyStr(TempContainerContent.Name, 1, 250);
                NameValueBuffer."Value Long" := StorageBaseURL + '/' + TempContainerContent."Full Name";
                NameValueBuffer.Insert();
                i := i + 1;
            until TempContainerContent.Next() = 0;
        end;
    end;

    /// <summary>
    /// Converts Umlauts in Filenames to prevent errors in Method CopyBLOB 
    /// </summary>
    /// <param name="ABSBlobClient">ABS Blob Client from the Archive File. Destination where file is copied to.</param>
    /// <param name="FullFileName">ABS Blob Client from the Archive File. Destination where file is copied to.</param>
    /// <returns>New File Name from the SourceFile without Umlauts (Destination File can have Umlauts, don't know why.).</returns>
    local procedure ConvertUmlautsForURL(var ABSBlobClient: Codeunit "ABS Blob Client"; FullFileName: Text[2048]): Text[2048]
    var
        TypeHelper: Codeunit "Type Helper";
        NewFullFileName: Text[2048];
        IsHandled: Boolean;
    begin
        NewFullFileName := FullFileName;

        OnBeforeConvertCharsForURL(ABSBlobClient, FullFileName, NewFullFileName, IsHandled);
        if IsHandled then
            exit(FullFileName);

        NewFullFileName := CopyStr(NewFullFileName.Replace('ä', TypeHelper.UriEscapeDataString('ä')), 1, MaxStrLen(NewFullFileName));
        NewFullFileName := CopyStr(NewFullFileName.Replace('Ä', TypeHelper.UriEscapeDataString('Ä')), 1, MaxStrLen(NewFullFileName));
        NewFullFileName := CopyStr(NewFullFileName.Replace('ö', TypeHelper.UriEscapeDataString('ö')), 1, MaxStrLen(NewFullFileName));
        NewFullFileName := CopyStr(NewFullFileName.Replace('Ö', TypeHelper.UriEscapeDataString('Ö')), 1, MaxStrLen(NewFullFileName));
        NewFullFileName := CopyStr(NewFullFileName.Replace('ü', TypeHelper.UriEscapeDataString('ü')), 1, MaxStrLen(NewFullFileName));
        NewFullFileName := CopyStr(NewFullFileName.Replace('Ü', TypeHelper.UriEscapeDataString('Ü')), 1, MaxStrLen(NewFullFileName));
        NewFullFileName := CopyStr(NewFullFileName.Replace('ß', TypeHelper.UriEscapeDataString('ß')), 1, MaxStrLen(NewFullFileName));

        OnAfterConvertCharsForURL(ABSBlobClient, FullFileName, NewFullFileName);

        exit(NewFullFileName);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnArchiveFileOnBeforeCopyBlob(var ArchiveFileName: Text; FullFileName: Text[2048])
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnBeforeConvertCharsForURL(var ABSBlobClient: Codeunit System.Azure.Storage."ABS Blob Client"; FullFileName: Text[2048]; var NewFullFileName: Text[2048]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    internal procedure OnAfterConvertCharsForURL(var ABSBlobClient: Codeunit System.Azure.Storage."ABS Blob Client"; FullFileName: Text[2048]; var NewFullFileName: Text[2048])
    begin
    end;

}
