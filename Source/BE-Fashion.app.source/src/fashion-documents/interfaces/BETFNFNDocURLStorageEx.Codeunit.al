/// <summary>
/// Provides the handling implementation for URL fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079313 "BET FN FN Doc URL Storage Ex" implements "BET FN Fashion Doc Storage Ex"
{
    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        BETFNFashionDocument.TestField("Storage Pointer");
        Hyperlink(BETFNFashionDocument."Storage Pointer");
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var ResponseTempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        BETFNTenantMediaMgt: Codeunit "BET FN Tenant Media Mgt";
        OutStream: OutStream;
        ResponseOutStream: OutStream;
        InStream: InStream;
        ResponseInStream: InStream;
        Client: HttpClient;
        Response: HttpResponseMessage;
        IsHandled: Boolean;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
        HttpResponseErr: Label 'Http GET Error.', Comment = '%1';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1';
    begin
        Client.Clear();

        if BETFNFashionDocTypAssgd.Timeout > 0 then
            Client.Timeout(BETFNFashionDocTypAssgd.Timeout);

        if not Client.Get(BETFNFashionDocument."Storage Pointer", Response) then
            Error(HttpResponseErr);

        if not Response.IsSuccessStatusCode() then
            Error(HttpStatusErr, Response.HttpStatusCode());

        Response.Content().ReadAs(ResponseInStream);

        // copy response to blob
        ResponseTempBlob.CreateOutStream(ResponseOutStream);
        CopyStream(ResponseOutStream, ResponseInStream);
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        CannotUploadMsg: Label 'Files referenced via a URL cannot be uploaded. Please insert a URL in the field %1 instead.', Comment = '%1: Storage pointer';
    begin
        Message(CannotUploadMsg, BETFNFashionDocument.FieldCaption("Storage Pointer"));
        exit;
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
    begin
    end;

    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)
    begin
    end;

    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        CannotDeleteErr: Label 'The file %1 cannot be deleted.', Comment = '%1 = storage pointer';
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        if BETFNFashionDocTypAssgd."Delete Storage File" then
            Error(CannotDeleteErr, BETFNFashionDocument."Storage Pointer");
    end;

    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
        MyNotification: Notification;
        Client: HttpClient;
        Response: HttpResponseMessage;
        HttpResponseErr: Label 'Http GET Error.';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1: HTTP status';
        SucessfulMsg: Label 'Connection successful';
    begin
        if not Client.Get('https://www.be-terna.com', Response) then
            Error(HttpResponseErr);

        if not Response.IsSuccessStatusCode() then
            Error(HttpStatusErr, Response.HttpStatusCode());

        MyNotification.Message(SucessfulMsg);
        MyNotification.Send();
    end;
}