/// <summary>
/// Provides the handling implementation for Azure Blob Storage fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079312 "BET FN FN Doc Az Blob Stor. Ex" implements "BET FN Fashion Doc Storage Ex"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r,
                  tabledata "BET FN Fashion Document" = rm;

    var
        BlobStorageBaseUrlLbl: Label 'https://%1.blob.core.windows.net', Comment = '%1 = Storage Account Name', Locked = true;
        BETFNFashionDocTypAssgdNotFoundErr: Label 'Fashion document type assignment not found for source table %1 and attachment type %2.', Comment = '%1: Source Table, %2: Attachment Type';

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        DialogTitleTxt: Label 'Download file';
        FileName: Text;
        ErrorInfo: ErrorInfo;
    begin
        if not BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type") then begin
            ErrorInfo.ErrorType(ErrorType::Client);
            ErrorInfo.Verbosity(Verbosity::Error);
            ErrorInfo.Message(StrSubstNo(this.BETFNFashionDocTypAssgdNotFoundErr, BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type"));
            Error(ErrorInfo);
        end;
        this.InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        TempBlob.CreateInStream(FileInStream);

        ABSOperationResponse := ABSBlobClient.GetBlobAsStream(BETFNFashionDocument."File Name", FileInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            FileName := BETFNFashionDocument."File Name";
            OnBeforeDownloadFromStream(FileName, BETFNFashionDocument);
            DownloadFromStream(FileInStream, DialogTitleTxt, '', '', FileName);
        end else begin
            ErrorInfo.Message(ABSOperationResponse.GetError());
            Error(ErrorInfo);
        end;
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var ResponseTempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FileInStream: InStream;
        FileOutStream: OutStream;
        ErrorInfo: ErrorInfo;
    begin
        if not BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type") then begin
            ErrorInfo.ErrorType(ErrorType::Client);
            ErrorInfo.Verbosity(Verbosity::Error);
            ErrorInfo.Message(StrSubstNo(this.BETFNFashionDocTypAssgdNotFoundErr, BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type"));
            Error(ErrorInfo);
        end;
        this.InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        ABSOperationResponse := ABSBlobClient.GetBlobAsStream(BETFNFashionDocument."File Name", FileInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            ResponseTempBlob.CreateOutStream(FileOutStream);
            CopyStream(FileOutStream, FileInStream);
        end else begin
            ErrorInfo.Message(ABSOperationResponse.GetError());
            Error(ErrorInfo);
        end;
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
        ErrorInfo: ErrorInfo;
    begin
        this.ThrowErrorIfStoragePointerNotEmpty(BETFNFashionDocument);
        if not BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type") then begin
            ErrorInfo.ErrorType(ErrorType::Client);
            ErrorInfo.Verbosity(Verbosity::Error);
            ErrorInfo.Message(StrSubstNo(this.BETFNFashionDocTypAssgdNotFoundErr, BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type"));
            Error(ErrorInfo);
        end;
        this.InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        if UploadIntoStream(SelectPictureTxt, '', '', FileName, SourceInStream) then begin
            FullBlobName := this.GetSubDirectoryForBlob(BETFNFashionDocTypAssgd) + this.GetFullPrimaryKeyFriendlyName(BETFNFashionDocument) + '/' + FileName;
            ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FullBlobName, SourceInStream, ABSOptionalParameters);
            this.UpdateFields(BETFNFashionDocument, BETFNFashionDocTypAssgd, FullBlobName, FileName);
            if (ABSOperationResponse.IsSuccessful()) then
                BETFNFashionDocument.Modify(true)
            else begin
                ErrorInfo.Message(ABSOperationResponse.GetError());
                Error(ErrorInfo);
            end;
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

        this.UploadFromStream(BETFNFashionDocument, FileInStream, FileName);
    end;

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        FullBlobName: Text;
        ErrorInfo: ErrorInfo;
    begin
        this.ThrowErrorIfStoragePointerNotEmpty(BETFNFashionDocument);
        if not BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type") then begin
            ErrorInfo.ErrorType(ErrorType::Client);
            ErrorInfo.Verbosity(Verbosity::Error);
            ErrorInfo.Message(StrSubstNo(this.BETFNFashionDocTypAssgdNotFoundErr, BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type"));
            Error(ErrorInfo);
        end;
        this.InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        FullBlobName := this.GetSubDirectoryForBlob(BETFNFashionDocTypAssgd) + this.GetFullPrimaryKeyFriendlyName(BETFNFashionDocument) + '/' + FileName;

        ABSOperationResponse := ABSBlobClient.PutBlobBlockBlobStream(FullBlobName, DataInStream);
        if (ABSOperationResponse.IsSuccessful()) then begin
            this.UpdateFields(BETFNFashionDocument, BETFNFashionDocTypAssgd, FullBlobName, FileName);
            BETFNFashionDocument.Modify(true);
        end else begin
            ErrorInfo.Message(ABSOperationResponse.GetError());
            Error(ErrorInfo);
        end;
    end;

    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        ABSOperationResponse: Codeunit "ABS Operation Response";
        MyNotification: Notification;
        ErrorInfo: ErrorInfo;
    begin
        if not BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type") then begin
            ErrorInfo.ErrorType(ErrorType::Client);
            ErrorInfo.Verbosity(Verbosity::Error);
            ErrorInfo.Message(StrSubstNo(this.BETFNFashionDocTypAssgdNotFoundErr, BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type"));
            Error(ErrorInfo);
        end;
        if not BETFNFashionDocTypAssgd."Delete Storage File" then
            exit;
        if BETFNFashionDocument."File Name" = '' then
            exit;
        this.InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);
        ABSOperationResponse := ABSBlobClient.DeleteBlob(BETFNFashionDocument."File Name");
        if not ABSOperationResponse.IsSuccessful() then
            if ThrowError then begin
                ErrorInfo.Message(ABSOperationResponse.GetError());
                Error(ErrorInfo);
            end else begin
                MyNotification.Message := ABSOperationResponse.GetError().Replace('\\', ' ');
                MyNotification.Scope := NotificationScope::LocalScope;
                MyNotification.Send();
            end;
    end;

    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
        ABSBlobClient: Codeunit "ABS Blob Client";
    begin
        this.InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);
        this.CheckStorageContainerAccessableThrowNotification(ABSBlobClient, BETFNFashionDocTypAssgd."Az Storage Container");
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
        AzSharedAccessSignatureTok: Label 'Az Shared Access Signature', Locked = true;
        AzSharedKeyTok: Label 'Az Shared Key', Locked = true;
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

        if (BETFNFashionDocTypAssgd.GetAzSharedAccessSignatureSecret().IsEmpty()) and (BETFNFashionDocTypAssgd.GetAzSharedKeySecretText().IsEmpty()) then
            Error(MissingKeysErr, AzSharedAccessSignatureTok, AzSharedKeyTok);

        if (not BETFNFashionDocTypAssgd.GetAzSharedAccessSignatureSecret().IsEmpty()) and (not BETFNFashionDocTypAssgd.GetAzSharedKeySecretText().IsEmpty()) then
            Error(DoubleKeysErr, AzSharedAccessSignatureTok, AzSharedKeyTok);

        if BETFNFashionDocTypAssgd.GetAzSharedAccessSignatureSecret().IsEmpty() then
            Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNFashionDocTypAssgd.GetAzSharedKeySecretText())
        else
            Authorization := StorageServiceAuthorization.UseReadySAS(BETFNFashionDocTypAssgd.GetAzSharedAccessSignatureSecret());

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
        BETFNFashionDocument."Storage Pointer" := CopyStr(this.CreateURI(BETFNFashionDocTypAssgd."Az Storage Account", BETFNFashionDocTypAssgd."Az Storage Container", FullBlobName), 1, MaxStrLen(BETFNFashionDocument."Storage Pointer"));
    end;

    internal procedure GetFullPrimaryKeyFriendlyName(BETFNFashionDocument: Record "BET FN Fashion Document"): Text
    var
        FeatureKeyFacade: Codeunit "Feature Key Facade";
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

        // Extrahiere alle Werte in Klammern nach dem Muster Name=Const(Value) in eigene Funktion
        if FeatureKeyFacade.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Use Primary Key Values As Name") then
            FriendlyName := ExtractPrimaryKeyValuesAsName(FriendlyName);

        exit(FriendlyName);
    end;

    /// <summary>
    /// Extracts only the values from a comma-separated primary key string in the format Name=Const(Value) or Name=Value.
    /// Returns the values in order, joined by underscores, as a file name safe string.
    /// Example:
    ///   Input:  'Belegart=Const(Order), Nr.=Const(106001)'
    ///   Output: 'Order_106001'
    ///   Input:  'Belegart=Order, Nr.=106001'
    ///   Output: 'Order_106001'
    /// </summary>
    /// <param name="FriendlyName">The primary key string, e.g. 'Belegart=Const(Order), Nr.=Const(106001)'</param>
    /// <returns>File name safe string with extracted values</returns>
    local procedure ExtractPrimaryKeyValuesAsName(FriendlyName: Text): Text
    var
        FileManagement: Codeunit "File Management";
        Parts: List of [Text];
        Result: Text;
        I: Integer;
        Value: Text;
        EqPos: Integer;
        OpenPar: Integer;
        ClosePar: Integer;
    begin
        Parts := FriendlyName.Split(',');
        Result := '';
        for I := 1 to Parts.Count() do begin
            Value := Parts.Get(I);
            EqPos := StrPos(Value, '=');
            if EqPos > 0 then begin
                Value := DelStr(Value, 1, EqPos); // Remove everything up to and including =
                Value := DelChr(Value, ' ', ''); // Remove spaces
                // If Const(Value) or other parenthesis expression
                OpenPar := StrPos(Value, '(');
                ClosePar := StrPos(Value, ')');
                if (OpenPar > 0) and (ClosePar > OpenPar) then
                    Value := CopyStr(Value, OpenPar + 1, ClosePar - OpenPar - 1);
            end else
                Value := DelChr(Value, ' ', '');
            if Result = '' then
                Result := Value
            else
                Result := Result + '_' + Value;
        end;
        exit(FileManagement.GetSafeFileName(Result));
    end;


    internal procedure CreateURI(StorageAccount: Text; StorageContainer: Text; Blob: Text): Text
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

    internal procedure GetSubDirectoryForBlob(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"): Text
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
        if this.CheckStorageContainerIsAccessable(ABSBlobClient, ErrorMessage) then
            CreateConnectionSuccesfullNotification(StorageContainerName)
        else
            this.CreateConnectionErrorNotification(StorageContainerName, ErrorMessage);
    end;

    local procedure CreateConnectionErrorNotification(FieldCaption: Text; ErrorText: Text)
    var
        SPNotification: Notification;
        ContainerNotFoundMsg: Label 'Connection to az container %1 not successful. %2', Comment = '%1: name of container, %2: error message';
    begin
        SPNotification.Message := StrSubstNo(ContainerNotFoundMsg, FieldCaption, ErrorText).Replace('\\', ' ');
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDownloadFromStream(var FileName: Text; BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
    end;
}