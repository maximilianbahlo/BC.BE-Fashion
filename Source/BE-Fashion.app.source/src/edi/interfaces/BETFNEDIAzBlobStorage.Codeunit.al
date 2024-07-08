codeunit 5079239 "BET FN EDI Az Blob Storage" implements "BET FN EDI Storage"
{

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
    begin
        TimeStamp := BETFNEDIMgt.GetTimeStamp();
        ArchiveFileName := TimeStamp + GetFileName(FullFileName);
        ArchiveFileName := FileManagement.GetSafeFileName(ArchiveFileName);
        ABSBlobClient := GetImportArchiveStorageContainerClient();
        OnArchiveFileOnBeforeCopyBlob(ArchiveFileName, FullFileName);
        ABSOperationResponse := ABSBlobClient.CopyBlob(ArchiveFileName, FullFileName);

        if not ABSOperationResponse.IsSuccessful() then
            Error(ABSOperationResponse.GetError());
        // delete import file
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSBlobClient2 := GetImportStorageContainerClient();
        ABSOperationResponse2 := ABSBlobClient2.DeleteBlob(Blob);
        if not ABSOperationResponse2.IsSuccessful() then
            Error(ABSOperationResponse2.GetError());
    end;

    /// <summary>
    /// Moves a processed file to the archive storage container.
    /// </summary>
    /// <param name="FullFileName">Full uri of the file to be archived.</param>
    /// <param name="ArchivedFileName">Name of the archived file.</param>
    /// <param name="ImportedFileName">Name of the file to be archived.</param>
    [Obsolete('#27475 Procedure will be removed.', '22.5')]
    procedure ArchiveFile(FullFileName: Text[2048]; var ArchivedFileName: Text; var ImportedFileName: Text)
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
    begin
        TimeStamp := BETFNEDIMgt.GetTimeStamp();
        ArchiveFileName := TimeStamp + GetFileName(FullFileName);
        ArchiveFileName := FileManagement.GetSafeFileName(ArchiveFileName);
        ArchivedFileName := ArchiveFileName;

        ABSBlobClient := GetImportArchiveStorageContainerClient();
        OnArchiveFileOnBeforeCopyBlob(ArchiveFileName, FullFileName);
        ABSOperationResponse := ABSBlobClient.CopyBlob(ArchiveFileName, FullFileName);

        if not ABSOperationResponse.IsSuccessful() then
            Error(ABSOperationResponse.GetError());
        // delete import file
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSBlobClient2 := GetImportStorageContainerClient();
        ABSOperationResponse2 := ABSBlobClient2.DeleteBlob(Blob);
        ImportedFileName := Blob;
    end;

    /// <summary>
    /// Checks if connection to the az blob storage is succesfull.
    /// </summary>
    /// <returns>true when connection works.</returns>
    procedure CheckStorageConnection(): Boolean
    begin
        CheckDefaultAzContainersAccessable();
    end;

    /// <summary>
    /// Checks if a given storage container exists.
    /// </summary>
    /// <param name="Path">The storage container name.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure DirectoryExists(Path: Text[2048]): Boolean
    begin
        Error('not implemented');
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The uri of the export file.</param>
    procedure DownloadExportFile(FullFileName: Text[2048])
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSBlobClient2: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOperationResponse2: Codeunit "ABS Operation Response";
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        ABSBlobClient := GetExportStorageContainerClient();
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        // download from archive if file does not exist
        if not ABSOperationResponse.IsSuccessful() then begin
            ABSBlobClient2 := GetExportArchiveStorageContainerClient();
            ABSOperationResponse2 := ABSBlobClient2.GetBlobAsFile(Blob);
            if not ABSOperationResponse2.IsSuccessful() then
                Error(ABSOperationResponse2.GetError());
        end
    end;

    /// <summary>
    /// Downloads the specified export file.
    /// </summary>
    /// <param name="FilePath">The uri of the export file.</param>
    procedure DownloadExportFile(FullFileName: Text[2048]; ILNReceiver: Code[13])
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSBlobClient2: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOperationResponse2: Codeunit "ABS Operation Response";
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // get blob name
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);

        // get az client
        if ILNReceiver <> '' then begin
            GetExportStorageContainerForILN(ILNReceiver, StorageAccount, StorageContainer);
            ABSBlobClient := GetStorageContainerClient(StorageAccount, StorageContainer);
        end else
            ABSBlobClient := GetExportStorageContainerClient();

        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        // download from archive if file does not exist
        if not ABSOperationResponse.IsSuccessful() then begin
            ABSBlobClient2 := GetExportArchiveStorageContainerClient();
            ABSOperationResponse2 := ABSBlobClient2.GetBlobAsFile(Blob);
            if not ABSOperationResponse2.IsSuccessful() then
                Error(ABSOperationResponse2.GetError());
        end
    end;

    /// <summary>
    /// Downloads the given file.
    /// </summary>
    /// <param name="FilePath">The uri of the file.</param>
    /// <returns>true if successful, false otherwise.</returns>
    procedure DownloadFile(FullFileName: Text[2048]): Boolean
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSBlobClient := GetStorageContainerClient(StorageAccount, StorageContainer);
        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        if ABSOperationResponse.IsSuccessful() then
            exit(true);
        exit(false);
    end;

    /// <summary>
    /// Downloads the specified import file.
    /// </summary>
    /// <param name="FullFileName">The uri of the import file.</param>
    procedure DownloadImportFile(FullFileName: Text[2048])
    var
        ABSContainerContent: Record "ABS Container Content";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FileNotFoundMsg: Label 'File not found.';
        Blob: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        ABSBlobClient := GetImportStorageContainerClient();
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        ABSOperationResponse := ABSBlobClient.GetBlobAsFile(Blob);
        // download from archive if file does not exist
        if not ABSOperationResponse.IsSuccessful() then begin
            ABSBlobClient := GetImportArchiveStorageContainerClient();
            ABSOperationResponse := ABSBlobClient.ListBlobs(ABSContainerContent);
            if not ABSOperationResponse.IsSuccessful() then
                Error(ABSOperationResponse.GetError());
            DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
            ABSContainerContent.Reset();
            ABSContainerContent.SetFilter("Full Name", '*' + '_' + Blob);
            if ABSContainerContent.FindFirst() then
                ABSOperationResponse := ABSBlobClient.GetBlobAsFile(ABSContainerContent."Full Name")
            else
                Message(FileNotFoundMsg);
        end;
    end;

    /// <summary>
    /// Checks if a given file path exists.
    /// </summary>
    /// <param name="FilePath">The path to the file.</param>
    /// <returns>true if exists, false otherwise.</returns>
    procedure FileExists(FullFileName: Text[2048]): Boolean
    begin
        Error('not implemented');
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
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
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
        DeconstructURI(Path, StorageAccount, StorageContainer);
        ABSBlobClient := GetStorageContainerClient(StorageAccount, StorageContainer);
        StorageBaseURL := CreateURI(StorageAccount, StorageContainer, '');
        ListBlobs(ABSBlobClient, StorageBaseURL, NameValueBuffer);
    end;

    /// <summary>
    /// Reads a file from a specified uri.
    /// </summary>
    /// <param name="FilePath">The uri of the file.</param>
    /// <returns>The file content</returns>
    procedure ReadFile(FullFileName: Text[2048]): List of [Text]
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        FileInstream: InStream;
        Authorization: Interface "Storage Service Authorization";
        ImportFileList: List of [Text];
        TempBlobOutStream: OutStream;
        Blob: Text;
        ReadText: Text;
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        DeconstructURI(FullFileName, StorageAccount, StorageContainer, Blob);
        Authorization := GetAuth();
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, Authorization);
        ABSOperationResponse := ABSBlobClient.GetBlobAsStream(Blob, FileInstream);
        if not ABSOperationResponse.IsSuccessful() then
            Error(ABSOperationResponse.GetError());

        // stream to blob again to handle encoding settings
        TempBlob.CreateOutStream(TempBlobOutStream);
        CopyStream(TempBlobOutStream, FileInstream);
        Clear(FileInstream);

        case BETFNEDISetup."Import File Encoding" of
            BETFNEDISetup."Import File Encoding"::"MS-DOS":
                TempBlob.CreateInStream(FileInstream, TextEncoding::MSDos);
            BETFNEDISetup."Import File Encoding"::"UTF-8":
                TempBlob.CreateInStream(FileInstream, TextEncoding::UTF8);
            BETFNEDISetup."Import File Encoding"::"UTF-16":
                TempBlob.CreateInStream(FileInstream, TextEncoding::UTF16);
            BETFNEDISetup."Import File Encoding"::WINDOWS:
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
        StorageAccount: Text;
        StorageBaseURL: Text;
        StorageContainer: Text;
    begin
        ABSBlobClient := GetImportStorageContainerClient();
        GetImportStorageContainer(StorageAccount, StorageContainer);
        StorageBaseURL := CreateURI(StorageAccount, StorageContainer, '');
        ListBlobs(ABSBlobClient, StorageBaseURL, NameValueBuffer);
    end;

    /// <summary>
    /// Writes content to a file.
    /// </summary>
    /// <param name="FileContent">The contents to write.</param>
    /// <param name="FileName">The path to the file.</param>
    /// <param name="IDReceiver">The ID of the EDI receiver.</param>
    /// <param name="ErrorResponse">The error codes.</param>
    /// <returns>true if file write was successful, false otherwise.</returns>
    procedure WriteFile(FileContent: List of [Text]; FileName: Text[2048]; IDReceiver: Text[35]; var ErrorResponse: Text[250]; var FullFileName: Text[2048]): Boolean
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        LineCount: Integer;
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        FileContentEmptyErr: Label 'The file content is empty.';
        FileOutStream: OutStream;
        Line: Text;
        StorageAccount: Text;
        StorageContainer: Text;
        CRLF: Text[2];
    begin
        GetExportStorageContainerForILN(CopyStr(IDReceiver, 1, 13), StorageAccount, StorageContainer);

        LineCount := FileContent.Count();
        if LineCount = 0 then begin
            ErrorResponse := FileContentEmptyErr;
            exit(false);
        end;

        case BETFNEDISetup."Export File Encoding" of
            BETFNEDISetup."Export File Encoding"::"MS-DOS":
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::MSDos);
            BETFNEDISetup."Export File Encoding"::"UTF-8":
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::UTF8);
            BETFNEDISetup."Export File Encoding"::"UTF-16":
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::UTF16);
            BETFNEDISetup."Export File Encoding"::WINDOWS:
                TempBlob.CreateOutStream(FileOutStream, TextEncoding::Windows);
        end;

        // add line break
        CRLF := '';
        case BETFNEDISetup."Export File Line Break" of
            BETFNEDISetup."Export File Line Break"::Windows:
                begin
                    CRLF[1] := 13;
                    CRLF[2] := 10;
                end;
            BETFNEDISetup."Export File Line Break"::Unix:
                CRLF[1] := 10;
        end;

        foreach Line in FileContent do begin
            Line := Line + CRLF;
            FileOutStream.WriteText(Line);
        end;
        TempBlob.CreateInStream(FileInStream);

        // upload to az
        StorageServiceAuthorization := GetAuth();
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FileName, FileInStream);
        if ABSOperationResponse.IsSuccessful() then begin
            FullFileName := CopyStr(CreateURI(StorageAccount, StorageContainer, FileName), 1, 2048);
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
        ABSBlobClient := GetImportStorageContainerClient();
        CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ImportCntLbl);

        // ABS Storage Container Import Archive
        ABSBlobClient := GetImportArchiveStorageContainerClient();
        CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ImportArchiveCntLbl);

        // ABS Storage Container Export
        ABSBlobClient := GetExportStorageContainerClient();
        CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ExportCntLbl);

        // ABS Storage Container Export Archive
        ABSBlobClient := GetExportArchiveStorageContainerClient();
        CheckStorageContainerAccessableThrowNotification(ABSBlobClient, ExportArchiveCntLbl);
    end;

    local procedure CheckStorageContainerAccessableThrowNotification(ABSBlobClient: Codeunit "ABS Blob Client"; StorageContainerName: Text)
    var
        ErrorMessage: Text;
    begin
        if CheckStorageContainerIsAccessable(ABSBlobClient, ErrorMessage) then
            CreateConnectionSuccesfullNotification(StorageContainerName)
        else
            CreateConnectionErrorNotification(StorageContainerName, ErrorMessage);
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
        TempFileName := FileManagement.GetSafeFileName(StrSubstNo(ConnectionTestLbl, Format(CurrentDateTime)));
        FileContent := Format(CurrentDateTime);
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
        SPNotification.Message := StrSubstNo(ContainerNotFoundMsg, FieldCaption, ErrorText);
        SPNotification.Send();
    end;

    local procedure CreateConnectionSuccesfullNotification(FieldCaption: Text)
    var
        SPNotification: Notification;
        ContainerFoundMsg: Label 'Connection to az container %1 successful.', Comment = '%1: name of container';
    begin
        SPNotification.Message := StrSubstNo(ContainerFoundMsg, FieldCaption);
        SPNotification.Send();
    end;

    local procedure CreateURI(StorageAccount: Text; StorageContainer: Text; Blob: Text): Text
    var
        URI: Text;
    begin
        // https://myaccount.blob.core.windows.net/mycontainer/myblob
        URI := StrSubstNo(BlobStorageBaseUrlLbl, StorageAccount);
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
        DeconstructURI(URI, StorageAccount, StorageContainer, Blob);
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
        GetEDISetup();
        GetFashionSetup();

        ListOfServices.Add(Enum::"SAS Service Type"::Blob);
        ListOfResources.Add(Enum::"SAS Resource Type"::Object);
        ListOfPermissions.Add(Enum::"SAS Permission"::Read);
        ListOfPermissions.Add(Enum::"SAS Permission"::Add);
        ListOfPermissions.Add(Enum::"SAS Permission"::Create);
        ListOfPermissions.Add(Enum::"SAS Permission"::Write);
        ListOfPermissions.Add(Enum::"SAS Permission"::Delete);
        ListOfPermissions.Add(Enum::"SAS Permission"::List);

        if BETFNFashionSetup."Test Database" then begin
            // Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup."ABS Shared Key Test");
            if BETFNEDISetup.GetABSSAStokenTest() = '' then
                Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup.GetABSSharedKeyImportTestSecretText())
            else
                Authorization := StorageServiceAuthorization.CreateAccountSAS(BETFNEDISetup.GetABSSAStokenTest(), Enum::"Storage Service API Version"::"2022-11-02", ListOfServices, ListOfResources, ListOfPermissions, BETFNEDISetup."ABS SAS Expiry Date Test");
        end else
            // Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup."ABS Shared Key");
            if BETFNEDISetup.GetABSSAStoken() = '' then
                Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNEDISetup.GetABSSharedKeyImportSecretText())
            else
                Authorization := StorageServiceAuthorization.CreateAccountSAS(BETFNEDISetup.GetABSSAStoken(), Enum::"Storage Service API Version"::"2022-11-02", ListOfServices, ListOfResources, ListOfPermissions, BETFNEDISetup."ABS SAS Expiry Date");
        exit(Authorization);
    end;

    local procedure GetEDISetup()
    begin
        if not GotEDISetup then begin
            BETFNEDISetup.Get();
            GotEDISetup := true;
        end;
    end;

    local procedure GetExportArchiveStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        GetEDISetup();
        GetFashionSetup();
        if BETFNFashionSetup."Test Database" then begin
            StorageAccount := BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Exp. Archive Test";
        end else begin
            StorageAccount := BETFNEDISetup."ABS StgAcc.";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Export Archive";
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
        StorageServiceAuthorization := GetAuth();
        GetExportArchiveStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetExportStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        GetEDISetup();
        GetFashionSetup();
        if BETFNFashionSetup."Test Database" then begin
            StorageAccount := BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Export Test";
        end else begin
            StorageAccount := BETFNEDISetup."ABS StgAcc.";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Export";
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
        StorageServiceAuthorization := GetAuth();
        GetExportStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    /// <summary>
    /// Gets the export path.
    /// </summary>
    /// <param name="ILNReceiver">The ILN receiver code.</param>
    /// <returns>The export path.</returns>
    local procedure GetExportStorageContainerForILN(ILNReceiver: Code[13]; var StorageAccount: Text; var StorageContainer: Text)
    var
        BETFNGLN: Record "BET FN GLN";
    begin
        GetFashionSetup();
        GetExportStorageContainer(StorageAccount, StorageContainer);
        if ILNReceiver <> '' then
            if BETFNGLN.Get(ILNReceiver) then
                if BETFNGLN."Alt. Export Az Strg. Container" <> '' then
                    StorageContainer := BETFNGLN."Alt. Export Az Strg. Container";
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

    local procedure GetImportArchiveStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        GetEDISetup();
        GetFashionSetup();
        if BETFNFashionSetup."Test Database" then begin
            StorageAccount := BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Imp. Archive Test";
        end else begin
            StorageAccount := BETFNEDISetup."ABS StgAcc.";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Import Archive";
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
        StorageServiceAuthorization := GetAuth();
        GetImportArchiveStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetImportStorageContainer(var StorageAccount: Text; var StorageContainer: Text)
    begin
        GetEDISetup();
        GetFashionSetup();
        if BETFNFashionSetup."Test Database" then begin
            StorageAccount := BETFNEDISetup."ABS StgAcc. Test";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Import Test";
        end else begin
            StorageAccount := BETFNEDISetup."ABS StgAcc.";
            StorageContainer := BETFNEDISetup."ABS StgCnt. Import";
        end;
    end;

    local procedure GetImportStorageContainerClient(): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
        StorageAccount: Text;
        StorageContainer: Text;
    begin
        // ABS Storage Container Import
        StorageServiceAuthorization := GetAuth();
        GetImportStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure GetStorageContainerClient(StorageAccount: Text; StorageContainer: Text): Codeunit "ABS Blob Client"
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
        StorageServiceAuthorization: Interface "Storage Service Authorization";
    begin
        // ABS Storage Container Export Archive
        StorageServiceAuthorization := GetAuth();
        GetExportArchiveStorageContainer(StorageAccount, StorageContainer);
        ABSBlobClient.Initialize(StorageAccount, StorageContainer, StorageServiceAuthorization);
        exit(ABSBlobClient);
    end;

    local procedure ListBlobs(ABSBlobClient: Codeunit "ABS Blob Client"; StorageBaseURL: Text; var NameValueBuffer: Record "Name/Value Buffer" temporary)
    var
        TempContainerContent: Record "ABS Container Content" temporary;
        ABSOperationResponse: Codeunit "ABS Operation Response";
        i: Integer;
    begin
        ABSOperationResponse := ABSBlobClient.ListBlobs(TempContainerContent);
        if (not ABSOperationResponse.IsSuccessful()) then
            Error(ABSOperationResponse.GetError());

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
    /// Creates an account SAS (Shared Access Signature) for authorizing HTTP request to Azure Storage Services.
    /// </summary>
    /// <param name="URL">The URL to connect a ABS via SAS</param>
    /// <returns>An account SAS authorization.</returns>
    [Obsolete('Procedure will be replaced with CreateAccountSAS from codeunit "Storage Service Authorization"')]
    procedure CreateAccountSAS(URL: Text): Interface "Storage Service Authorization"
    var
    // StorageServiceAuth: Codeunit "BET FN Stor Serv Auth SAS URL";
    // List: List of [Text];
    // Query: Text;
    begin
        // // Get Query
        // List := URL.Split('?');
        // Query := List.Get(2);

        // StorageServiceAuth.SetQuery(Query);
        // exit(StorageServiceAuth);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnArchiveFileOnBeforeCopyBlob(var ArchiveFileName: Text; FullFileName: Text[2048])
    begin
    end;

}
