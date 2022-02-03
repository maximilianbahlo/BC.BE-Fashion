/// <summary>
/// Provides the handling implementation for Azure Blob Storage fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079264 "BET FN FN Doc Az Blob Storage" implements "BET FN Fashion Doc Storage"
{
    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        Response: Codeunit "ABS Operation Response";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        DialogTitleTxt: Label 'Download file';
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        TempBlob.CreateInStream(FileInStream);

        Response := ABSBlobClient.GetBlobAsStream(BETFNFashionDocument."File Name", FileInStream);
        if (Response.IsSuccessful()) then
            DownloadFromStream(FileInStream, DialogTitleTxt, '', '', BETFNFashionDocument."File Name");
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var ResponseTempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        Response: Codeunit "ABS Operation Response";
        FileInStream: InStream;
        FileOutStream: OutStream;
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        Response := ABSBlobClient.GetBlobAsStream(BETFNFashionDocument."File Name", FileInStream);
        if (Response.IsSuccessful()) then begin
            ResponseTempBlob.CreateOutStream(FileOutStream);
            CopyStream(FileOutStream, FileInStream);
        end;
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        OptionalParameters: Codeunit "ABS Optional Parameters";
        Response: Codeunit "ABS Operation Response";
        SourceStream: InStream;
        FriendlyName: Text;
        FullFileName: Text;
        FileName: Text;
        SelectPictureTxt: Label 'Select a file to upload';
        StoragePointerTxt: Label '%1/%2/%3', Locked = true, Comment = '%1: Azure Blob Storage Account, %2: Azure Blob Storage Container, %3: File name';
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        if UploadIntoStream(SelectPictureTxt, '', '', FileName, SourceStream) then begin
            FriendlyName := GetFullPrimaryKeyFriendlyName(BETFNFashionDocument);

            FullFileName := StrSubstNo(StoragePointerTxt, BETFNFashionDocTypAssgd."Storage Directory", FriendlyName, FileName);

            UpdateFields(BETFNFashionDocument, BETFNFashionDocTypAssgd, FullFileName);
            Response := ABSBlobClient.PutBlobBlockBlobStream(FullFilename, SourceStream, OptionalParameters);
            BETFNFashionDocument.Modify(true);
        end;
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        ABSBlobClient: Codeunit "ABS Blob Client";
        Response: Codeunit "ABS Operation Response";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        FileOutStream: OutStream;
        FriendlyName: Text;
        FullFileName: Text;
        StoragePointerTxt: Label '%1/%2/%3', Locked = true, Comment = '%1: Azure Blob Storage Account, %2: Azure Blob Storage Container, %3: File name';
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        InitializeABSClient(BETFNFashionDocTypAssgd, ABSBlobClient);

        TempBlob.CreateOutStream(FileOutStream);
        Base64Convert.FromBase64(Data, FileOutStream);
        TempBlob.CreateInStream(FileInStream);

        FriendlyName := GetFullPrimaryKeyFriendlyName(BETFNFashionDocument);

        FullFileName := StrSubstNo(StoragePointerTxt, BETFNFashionDocTypAssgd."Storage Directory", FriendlyName, FileName);

        Response := ABSBlobClient.PutBlobBlockBlobStream(FullFileName, FileInStream);
        if (Response.IsSuccessful()) then begin
            UpdateFields(BETFNFashionDocument, BETFNFashionDocTypAssgd, FullFileName);
            BETFNFashionDocument.Modify(true);
        end;
    end;

    [NonDebuggable]
    local procedure InitializeABSClient(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; var ABSBlobClient: Codeunit "ABS Blob Client")
    var
        StorageServiceAuthorization: Codeunit "Storage Service Authorization";
        Authorization: Interface "Storage Service Authorization";
    begin
        Authorization := StorageServiceAuthorization.CreateSharedKey(BETFNFashionDocTypAssgd."Shared Key");
        ABSBlobClient.Initialize(BETFNFashionDocTypAssgd."Storage Account", BETFNFashionDocTypAssgd."Storage Container", Authorization);
    end;

    local procedure UpdateFields(var BETFNFashionDocument: Record "BET FN Fashion Document"; BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd"; FileName: Text)
    var
        FileManagement: Codeunit "File Management";
        StoragePointerTxt: Label '%1/%2/%3', Locked = true, Comment = '%1: Azure Blob Storage Account, %2: Azure Blob Storage Container, %3: File name';
    begin
        BETFNFashionDocument."File Name" := FileName;
        BETFNFashionDocument."Original File Name" := FileName;
        if BETFNFashionDocument.Description = '' then
            BETFNFashionDocument.Description := CopyStr(FileManagement.GetFileNameWithoutExtension(FileName), 1, MaxStrLen(BETFNFashionDocument.Description));
        BETFNFashionDocument."Storage Pointer" := StrSubstNo(StoragePointerTxt, BETFNFashionDocTypAssgd."Storage Account", BETFNFashionDocTypAssgd."Storage Container", FileName);
    end;

    local procedure GetFullPrimaryKeyFriendlyName(BETFNFashionDocument: Record "BET FN Fashion Document"): Text
    var
        FileManagement: Codeunit "File Management";
        RecRef: RecordRef;
        FriendlyName: Text;
        P: Integer;
    begin
        RecRef.Open(BETFNFashionDocument."Source Table");
        RecRef.GetBySystemId(BETFNFashionDocument."Source SystemId");
        FriendlyName := RecRef.GetPosition(true);
        RecRef.Close();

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
}