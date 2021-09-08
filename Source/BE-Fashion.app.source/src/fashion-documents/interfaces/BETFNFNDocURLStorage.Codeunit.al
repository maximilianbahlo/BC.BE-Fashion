/// <summary>
/// Provides the error handling implementation for URL fashion document storage values.
/// 
/// Modules: [fashion-documents]
/// </summary>
codeunit 5079273 "BET FN FN Doc URL Storage" implements "BET FN Fashion Doc Storage"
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
        IsHandled: Boolean;
        Client: HttpClient;
        Response: HttpResponseMessage;
        InStream: InStream;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
        HttpResponseErr: Label 'Http GET Error.', Comment = '%1';
        HttpStatusErr: Label 'Http status: %1.', Comment = '%1';
        OutStream: OutStream;
        ResponseOutStream: OutStream;
        ResponseInStream: InStream;
    begin
        Client.Clear();

#if ONPREM
        if BETFNFashionDocTypAssgd."Basic Auth" then
            if (BETFNFashionDocTypAssgd."HTTP Request User" <> '') and (BETFNFashionDocTypAssgd."HTTP Request Password" <> '') then begin
                TempBlob.CreateInStream(InStream);
                TempBlob.CreateOutStream(OutStream);
                OutStream.WriteText(StrSubstNo(Format1Lbl, BETFNFashionDocTypAssgd."HTTP Request User", BETFNFashionDocTypAssgd."HTTP Request Password"));
                Client.DefaultRequestHeaders().Add('Authorization', StrSubstNo(Format2Lbl, Base64Convert.ToBase64(InStream)));
            end;

        if BETFNFashionDocTypAssgd."Default Windows Auth" then
            Client.UseDefaultNetworkWindowsAuthentication();
#endif

        if BETFNFashionDocTypAssgd.Timeout > 0 then
            Client.Timeout(BETFNFashionDocTypAssgd.Timeout);

        if not Client.Get(BETFNFashionDocument."Storage Pointer", Response) then
            Error(HttpResponseErr);

        if not Response.IsSuccessStatusCode() then
            Error(HttpStatusErr, Response.HttpStatusCode);

        Response.Content().ReadAs(ResponseInStream);

        // copy response to blob
        ResponseTempBlob.CreateOutStream(ResponseOutStream);
        CopyStream(ResponseOutStream, ResponseInStream);
    end;

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")
    var
        CannotUploadMsg: Label 'Files referenced via a URL cannot be uploaded. Please insert a URL in the field %1 instead.', Comment = '%1 storage pointer';
    begin
        Message(CannotUploadMsg, BETFNFashionDocument.FieldCaption("Storage Pointer"));
        exit;
    end;

    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
    var
    begin
    end;

}