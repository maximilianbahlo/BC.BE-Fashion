/// <summary>
/// Provides the handling implementation for URL fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079313 "BET FN FN Doc URL Storage Ex" implements "BET FN Fashion Doc Storage Ex"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Doc Typ Assgd" = r;

    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")
    begin
        BETFNFashionDocument.TestField("Storage Pointer");
        Hyperlink(BETFNFashionDocument."Storage Pointer");
    end;

    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var ResponseTempBlob: Codeunit "Temp Blob")
    var
        BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd";
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        ResponseInStream: InStream;
        HttpResponseErr: Label 'Http GET Error.';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1: HTTP status';
        ResponseOutStream: OutStream;
    begin
        HttpClient.Clear();

        if BETFNFashionDocTypAssgd.Timeout > 0 then
            HttpClient.Timeout(BETFNFashionDocTypAssgd.Timeout);

        if not HttpClient.Get(BETFNFashionDocument."Storage Pointer", HttpResponseMessage) then
            Error(HttpResponseErr);

        if not HttpResponseMessage.IsSuccessStatusCode() then
            Error(HttpStatusErr, HttpResponseMessage.HttpStatusCode());

        HttpResponseMessage.Content().ReadAs(ResponseInStream);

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
        CannotDeleteErr: Label 'The file in %1 cannot be deleted. Please change the setting in the "%2" field of the %3 table.', Comment = '%1 = Storage Type Ex,%2 = "Delete Storage File" field, %3 = "BET FN Fashion Doc Typ Assgd" table';
    begin
        BETFNFashionDocTypAssgd.Get(BETFNFashionDocument."Source Table", BETFNFashionDocument."Attachment Type");
        if BETFNFashionDocTypAssgd."Delete Storage File" then
            Error(CannotDeleteErr, BETFNFashionDocument."Storage Type Ex", BETFNFashionDocTypAssgd.FieldCaption("Delete Storage File"), BETFNFashionDocTypAssgd.TableCaption());
    end;

    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
    var
        MyNotification: Notification;
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        HttpResponseErr: Label 'Http GET Error.';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1: HTTP status';
        SucessfulMsg: Label 'Connection successful';
    begin
        if not HttpClient.Get('https://www.be-terna.com', HttpResponseMessage) then
            Error(HttpResponseErr);

        if not HttpResponseMessage.IsSuccessStatusCode() then
            Error(HttpStatusErr, HttpResponseMessage.HttpStatusCode());

        MyNotification.Message(SucessfulMsg);
        MyNotification.Send();
    end;
}