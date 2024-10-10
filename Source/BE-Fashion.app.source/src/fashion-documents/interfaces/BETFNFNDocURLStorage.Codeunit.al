/// <summary>
/// Provides the handling implementation for URL fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
#pragma warning disable AL0432
codeunit 5079273 "BET FN FN Doc URL Storage" implements "BET FN Fashion Doc Storage"
#pragma warning restore AL0432
{
    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by codeunit "BET FN FN Doc URL Storage Ex"';
    ObsoleteTag = '23.0';

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        BETFNFashionDocument.TestField("Storage Pointer");
        Hyperlink(BETFNFashionDocument."Storage Pointer");
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var ResponseTempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        Client: HttpClient;
        Response: HttpResponseMessage;
        ResponseInStream: InStream;
        HttpResponseErr: Label 'Http GET Error.', Comment = '%1';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1';
        ResponseOutStream: OutStream;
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