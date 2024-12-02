/// <summary>
/// Provides the handling implementation for Azure Blob Storage fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079312 "BET FN FN Doc Az Blob Stor. Ex" implements "BET FN Fashion Doc Storage Ex"
{
    var
        BlobStorageBaseUrlLbl: Label 'https://%1.blob.core.windows.net', Comment = '%1 = Storage Account Name', Locked = true;

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        DialogTitleTxt: Label 'Download file';
        FileName: Text;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        TempBlob.CreateInStream(FileInStream);

        ABSOperationResponse := ABSBlobClient.GetBlobAsStream(BETFNFashionDocument."File Name", FileInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            FileName := BETFNFashionDocument."File Name";
            DownloadFromStream(FileInStream, DialogTitleTxt, '', '', FileName);
            BETFNFashionDocument."File Name" := CopyStr(FileName, 1, MaxStrLen(BETFNFashionDocument."File Name"));
        end else
            Error(ABSOperationResponse.GetError());
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var ResponseTempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FileInStream: InStream;
        FileOutStream: OutStream;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        ABSOperationResponse := ABSBlobClient.GetBlobAsStream(BETFNFashionDocument."File Name", FileInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            ResponseTempBlob.CreateOutStream(FileOutStream);
            CopyStream(FileOutStream, FileInStream);
        end else
            Error(ABSOperationResponse.GetError());
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        ABSOptionalParameters: Codeunit "ABS Optional Parameters";
        SourceInStream: InStream;
        SelectPictureTxt: Label 'Select a file to upload';
        FileName: Text;
        FullBlobName: Text;
    begin
        ThrowErrorIfStoragePointerNotEmpty(BETFNFashionDocument);
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        if UploadIntoStream(SelectPictureTxt, '', '', FileName, SourceInStream) then begin
            FullBlobName := GetSubDirectoryForBlob(BETFNFashionDocTypAssgd) + GetFullPrimaryKeyFriendlyName(BETFNFashionDocument) + '/' + FileName;
            ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FullBlobName, SourceInStream, ABSOptionalParameters);
            UpdateFields(BETFNFashionDocument, BETFNFashionDocTypAssgd, FullBlobName, FileName);
            if (ABSOperationResponse.IsSuccessful()) then
                BETFNFashionDocument.Modify(true)
            else
                Error(ABSOperationResponse.GetError());
        end;
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        FileOutStream: OutStream;
    begin

        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);
        TempBlob.CreateInStream(FileInStream);

        UploadFromStream(BETFNFashionDocument, FileInStream, FileName);
    end;

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FullBlobName: Text;
    begin
        ThrowErrorIfStoragePointerNotEmpty(BETFNFashionDocument);
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        FullBlobName := GetSubDirectoryForBlob(BETFNFashionDocTypAssgd) + GetFullPrimaryKeyFriendlyName(BETFNFashionDocument) + '/' + FileName;

        ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FullBlobName, DataInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            UpdateFields(BETFNFashionDocument, BETFNFashionDocTypAssgd, FullBlobName, FileName);
            BETFNFashionDocument.Modify(true);
        end else
            Error(ABSOperationResponse.GetError());
    end;

    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        MyNotification: Notification;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        if not BETFNFashionDocTypAssgd."Delete Storage File" then
            exit;

        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);
        ABSOperationResponse := ABSBlobClient.DeleteBlob(BETFNFashionDocument."File Name");
        if not ABSOperationResponse.IsSuccessful() then
            if ThrowError then
                Error(ABSOperationResponse.GetError())
            else begin
                MyNotification.Message := ABSOperationResponse.GetError();
                MyNotification.Scope := NotificationScope::LocalScope;
                MyNotification.Send();
            end;
    end;

    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
    begin
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);
        CheckStorageContainerAccessableThrowNotification(ABSBlobClient, BETFNFashionDocTypAssgd."Az Storage Container");
    end;

    [NonDebuggable]
    local procedure InitializeABSClient(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; var ABSBlobClient: Codeunit "ABS Blob Client")
    var
        StorageServiceAuthorization: Codeunit "Storage Service Authorization";
        Authorization: Interface "Storage Service Authorization";
        ListOfServices: List of [Enum "SAS Service Type"];
        ListOfResources: List of [Enum "SAS Resource Type"];
        ListOfPermissions: List of [Enum "SAS Permission"];
        DoubleKeysErr: Label 'Please use either ''%1'' or ''%2'' in External Document Setup', Comment = '%1: Az Shared Access Signature, %2: Az Shared Key';
        MissingKeysErr: Label 'Missing ''%1'' or ''%2'' in External Document Setup.', Comment = '%1: Az Shared Access Signature, %2: Az Shared Key';
    begin
        BETFNFashionDocTypAssgd.TestField("Az Storage Account");
        BETFNFashionDocTypAssgd.TestField("Az Storage Container");

        ListOfServices.Add(Enum::"SAS Service Type"::Blob);
        ListOfResources.Add(Enum::"SAS Resource Type"::Object);
        ListOfPermissions.Add(Enum::"SAS Permission"::Read);
        ListOfPermissions.Add(Enum::"SAS Permission"::Add);
        ListOfPermissions.Add(Enum::"SAS Permission"::Create);
        ListOfPermissions.Add(Enum::"SAS Permission"::Write);
        ListOfPermissions.Add(Enum::"SAS Permission"::Delete);
        ListOfPermissions.Add(Enum::"SAS Permission"::List);

        if (BETFNFashionDocTypAssgd.GetAzSharedAccessSignature() = '') and (BETFNFashionDocTypAssgd.GetAzSharedKey() = '') then
            Error(MissingKeysErr, 'Az Shared Access Signature', 'Az Shared Key');

        if (BETFNFashionDocTypAssgd.GetAzSharedAccessSignature() <> '') and (BETFNFashionDocTypAssgd.GetAzSharedKey() <> '') then
            Error(DoubleKeysErr);

        if BETFNFashionDocTypAssgd.GetAzSharedAccessSignature() = '' then
            Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNFashionDocTypAssgd.GetAzSharedKeySecretText())
        else
            Authorization := StorageServiceAuthorization.CreateAccountSAS(BETFNFashionDocTypAssgd.GetAzSharedAccessSignature(), Enum::"Storage Service API Version"::"2022-11-02", ListOfServices, ListOfResources, ListOfPermissions, BETFNFashionDocTypAssgd."SAS Expiry Date");

        ABSBlobClient.Initialize(BETFNFashionDocTypAssgd."Az Storage Account", BETFNFashionDocTypAssgd."Az Storage Container", Authorization);
    end;

    local procedure UpdateFields(var BETFNFashionDocument: Record "BET FN Fashion Document"; BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; FullBlobName: Text; FileName: Text)
    var
        FileManagement: Codeunit "File Management";
    begin
        BETFNFashionDocument."File Name" := CopyStr(FullBlobName, 1, MaxStrLen(BETFNFashionDocument."File Name"));
        BETFNFashionDocument."Original File Name" := CopyStr(FileName, 1, MaxStrLen(BETFNFashionDocument."Original File Name"));
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(BETFNFashionDocument.Description));
        BETFNFashionDocument."Storage Pointer" := CopyStr(CreateURI(BETFNFashionDocTypAssgd."Az Storage Account", BETFNFashionDocTypAssgd."Az Storage Container", FullBlobName), 1, MaxStrLen(BETFNFashionDocument."Storage Pointer"));
    end;

    local procedure GetFullPrimaryKeyFriendlyName(BETFNFashionDocument: Record "BET FN Fashion Document"): Text
    var
        FileManagement: Codeunit "File Management";
        RecordRef: RecordRef;
        P: Integer;
        FriendlyName: Text;
    begin
        RecordRef.Open(BETFNFashionDocument."Source Table");
        RecordRef.GetBySystemId(BETFNFashionDocument."Source SystemId");
        FriendlyName := RecordRef.GetPosition(true);
        RecordRef.Close();

        // delete "()"
        FriendlyName := DelChr(FriendlyName, '=', '()');

        // delete "CONST"
        P := StrPos(FriendlyName, 'CONST');
        while P > 0 do begin
            FriendlyName := DelStr(FriendlyName, P, 5);
            P := StrPos(FriendlyName, 'CONST');
        end;

        // convert to safe filename
        FriendlyName := FileManagement.GetSafeFileName(FriendlyName);
        exit(FriendlyName);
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

    local procedure GetSubDirectoryForBlob(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"): Text
    begin
        if BETFNFashionDocTypAssgd."Az Storage Directory" = '' then
            exit('');

        if not (BETFNFashionDocTypAssgd."Az Storage Directory".EndsWith('/')) then
            exit(BETFNFashionDocTypAssgd."Az Storage Directory" + '/')
        else
            exit(BETFNFashionDocTypAssgd."Az Storage Directory")
    end;

    local procedure ThrowErrorIfStoragePointerNotEmpty(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        PointerNotEmptyErr: Label 'A document is already assigned. A new document cannot be uploaded.';
    begin
        if BETFNFashionDocument."Storage Pointer" <> '' then
            Error(PointerNotEmptyErr);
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

    local procedure CheckStorageContainerIsAccessable(var ABSBlobClient: Codeunit "ABS Blob Client"; var ErrorMessage: Text): Boolean
    var
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        FileNameLbl: Label 'connection_test_%1.txt', Locked = true;
        FileOutStream: OutStream;
        FileContent: Text;
        TempFileName: Text;
    begin
        Clear(TempBlob);
        TempFileName := FileManagement.GetSafeFileName(StrSubstNo(FileNameLbl, Format(CurrentDateTime())));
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

    /// <summary>
    /// Creates an account SAS (Shared Access Signature) for authorizing HTTP request to Azure Storage Services.
    /// </summary>
    /// <param name="URL">The URL to connect a ABS via SAS</param>
    /// <returns>An account SAS authorization.</returns>
    [Obsolete('Procedure will be replaced with CreateAccountSAS from Codeunit "Storage Service Authorization"')]
    procedure CreateAccountSAS(URL: Text): Interface "Storage Service Authorization"
    var
    // BETFNStorServAuthSASURL: Codeunit "BET FN Stor Serv Auth SAS URL";
    // List: List of [Text];
    // Query: Text;
    begin
        // Get Query
        // List := URL.Split('?');
        // Query := List.Get(2);

        // BETFNStorServAuthSASURL.SetQuery(Query);
        // exit(BETFNStorServAuthSASURL);
    end;
}