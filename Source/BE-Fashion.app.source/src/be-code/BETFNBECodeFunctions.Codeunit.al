codeunit 5079238 "BET FN BE-Code Functions"
{

    trigger OnRun()
    begin
    end;

    #region Rest

    [TryFunction]
    procedure GetRestWebService(var BETFNBECodeRegister: Record "BET FN BE-Code Register")
    var
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
        TempBlob: Codeunit "Temp Blob";
        Uri: Codeunit "Uri";
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        InStream: InStream;
        Url: Text;
        JsonResponse: JsonObject;
        JsonMessage: JsonToken;
        JsonData: JsonToken;
        ErrorMsg: Label 'The web service returned an error message:\\Status code: %1\Description: %2', Comment = '%1: value of status code, %2: description';
    begin
        if not BETFNBECodeSetup.Get() then
            exit;

        Url := BETFNBECodeRegister.Baseurl + BETFNBECodeRegister.Path + BETFNBECodeRegister.Parameters + Uri.EscapeDataString(BETFNBECodeRegister.Content); //+ '?content='

        if BETFNBECodeSetup."Use BasicAuth" then
            if (BETFNBECodeSetup.Username <> '') and (not IsNullGuid(BETFNBECodeSetup.Password)) then
                HttpClient.DefaultRequestHeaders().Add('Authorization', CreateBasicAuthHeader());
        HttpClient.Get(Url, HttpResponseMessage);

        if not HttpResponseMessage.IsSuccessStatusCode() then
            Error(ErrorMsg, HttpResponseMessage.HttpStatusCode(), HttpResponseMessage.ReasonPhrase());

        TempBlob.CreateInStream(InStream);
        HttpResponseMessage.Content.ReadAs(InStream);
        JsonResponse.ReadFrom(InStream);
        JsonResponse.Get('message', JsonMessage);
        JsonResponse.Get('data', JsonData);

        BETFNBECodeRegister."Resp. Message" := CopyStr(JsonMessage.AsValue().AsText(), 1, MaxStrLen(BETFNBECodeRegister."Resp. Message"));
        BETFNBECodeRegister."Request Failed" := not HttpResponseMessage.IsSuccessStatusCode();
        BETFNBECodeRegister."Sent Count" := BETFNBECodeRegister."Sent Count" + 1;
        BETFNBECodeRegister."Request Processed" := true;
        BETFNBECodeRegister."Response Preview" := CopyStr(JsonData.AsValue().AsText(), 1, MaxStrLen(BETFNBECodeRegister."Response Preview"));

        GetMimeTypedData(BETFNBECodeRegister, JsonData.AsValue().AsText());

        BETFNBECodeRegister."Request Processed" := true;
        BETFNBECodeRegister."Date Time" := CurrentDateTime();
        BETFNBECodeRegister."Last Date Sent" := Today();
        BETFNBECodeRegister."Last Time Sent" := Time();
        BETFNBECodeRegister.Modify();
    end;

    procedure CheckRestWebService(): Boolean
    var
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
        HttpClient: HttpClient;
        HttpResponseMessage: HttpResponseMessage;
        Url: Text;
        ErrorMsg: Label 'The web service returned an error message:\\Status code: %1\Description: %2', Comment = '%1: value of status code, %2: description';
    begin
        if not BETFNBECodeSetup.Get() then
            exit;

        Url := BETFNBECodeSetup."Server-API-URL" + 'test';

        if BETFNBECodeSetup."Use BasicAuth" then
            if (BETFNBECodeSetup.Username <> '') and (not IsNullGuid(BETFNBECodeSetup.Password)) then
                HttpClient.DefaultRequestHeaders().Add('Authorization', CreateBasicAuthHeader());
        HttpClient.Get(Url, HttpResponseMessage);

        if not HttpResponseMessage.IsSuccessStatusCode() then
            Error(ErrorMsg, HttpResponseMessage.HttpStatusCode(), HttpResponseMessage.ReasonPhrase());

        SetBECodeSetupConnectionChecked(BETFNBECodeSetup, true);
        BETFNBECodeSetup.Modify();
        exit(true);
    end;

    local procedure CreateBasicAuthHeader(): Text
    var
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        Format1Lbl: Label '%1:%2', Locked = true;
        Format2Lbl: Label 'Basic %1', Locked = true;
    begin
        BETFNBECodeSetup.Get();
        TempBlob.CreateOutStream(OutStream);
        OutStream.WriteText(StrSubstNo(Format1Lbl, BETFNBECodeSetup.Username, DecryptValue(BETFNBECodeSetup.Password)));
        TempBlob.CreateInStream(InStream);
        exit(StrSubstNo(Format2Lbl, Base64Convert.ToBase64(InStream)));
    end;

    #endregion

    #region Helper

    procedure InitBECodeRegister(var BETFNBECodeRegister: Record "BET FN BE-Code Register")
    var
        BETFNBECodeSetup: Record "BET FN BE-Code Setup";
    begin
        if not BETFNBECodeSetup.Get() then
            exit;

        if BETFNBECodeRegister.Baseurl = '' then
            BETFNBECodeRegister.Baseurl := BETFNBECodeSetup."Server-API-URL";

        BETFNBECodeRegister."Last Modification User ID" := CopyStr(UserId(), 1, MaxStrLen(BETFNBECodeRegister."Last Modification User ID"));
        BETFNBECodeRegister."Last Modification Date" := Today();
        BETFNBECodeRegister."Last Modification Time" := Time();
    end;

    procedure SetBECodeSetupConnectionChecked(var BETFNBECodeSetup: Record "BET FN BE-Code Setup"; Successful: Boolean)
    begin
        BETFNBECodeSetup."Connection checked" := Successful;
    end;

    procedure EncryptValue(var ReferenceNo: Guid; Encrypt: Text)
    var
        SetSecretValueErr: Label 'Could not set secret value.';
    begin
        if IsNullGuid(ReferenceNo) or not IsolatedStorage.Contains(ReferenceNo) then
            ReferenceNo := CreateGuid();

        if EncryptionEnabled() then begin
            if not IsolatedStorage.SetEncrypted(ReferenceNo, Encrypt, DataScope::Module) then
                Error(SetSecretValueErr);
        end else
            if not IsolatedStorage.Set(ReferenceNo, Encrypt) then
                Error(SetSecretValueErr);
    end;

    procedure DecryptValue(ReferenceNo: Guid): Text
    var
        DecryptedValue: Text;
        ProcessNotAllowedErr: Label 'Process not allowed.';
        GetSecretValueErr: Label 'Could not get secret value.';
    begin
        if IsNullGuid(ReferenceNo) or not IsolatedStorage.Contains(ReferenceNo) then
            Error(ProcessNotAllowedErr);

        if not IsolatedStorage.Get(ReferenceNo, DecryptedValue) then
            Error(GetSecretValueErr);

        exit(DecryptedValue);
    end;

    local procedure GetMimeTypedData(var BETFNBECodeRegister: Record "BET FN BE-Code Register"; BigTextBuffer: Text)
    var
        Base64Convert: Codeunit "Base64 Convert";
        TextBuffer: Text;
        InStream: InStream;
        OutStream: OutStream;
        MimePos: Integer;
        MimeFound: Boolean;
        MimeType: Text;
        DataPos: Integer;
        DataFound: Boolean;
        EncodingPos: Integer;
        EncodingFound: Boolean;
    begin
        EncodingPos := 0;
        if StrLen(BigTextBuffer) <> 0 then begin
            Clear(OutStream);
            while ((not EncodingFound) and (EncodingPos < StrLen(BigTextBuffer))) do begin
                EncodingPos += 1;
                TextBuffer := CopyStr(BigTextBuffer, EncodingPos, 1);
                case TextBuffer of
                    ',':
                        EncodingFound := true;
                    ':':
                        begin
                            DataFound := true;
                            DataPos := EncodingPos;
                        end;
                    ';':
                        begin
                            MimeFound := true;
                            MimePos := EncodingPos;
                        end;
                end;
            end;

            if DataFound and EncodingFound and MimeFound then begin
                MimeType := CopyStr(BigTextBuffer, DataPos + 1, MimePos - DataPos - 1);
                TextBuffer := CopyStr(BigTextBuffer, EncodingPos + 1, StrLen(BigTextBuffer) - EncodingPos);
            end else
                TextBuffer := CopyStr(BigTextBuffer, 1, StrLen(BigTextBuffer));

            BETFNBECodeRegister.Image.CreateOutStream(OutStream);
            Base64Convert.FromBase64(TextBuffer, OutStream);
            Clear(OutStream);
            BETFNBECodeRegister.Image.CreateInStream(InStream);
            Clear(BETFNBECodeRegister.Picture);
            BETFNBECodeRegister.Picture.ImportStream(InStream, BETFNBECodeRegister.Content, MimeType);
        end;
    end;

    procedure GetFileExtensionFromMediaID(MediaID: Guid): Text
    var
        TenantMedia: Record "Tenant Media";
        TenantMediaSet: Record "Tenant Media Set";
    begin
        Clear(TenantMedia);
        if not IsNullGuid(MediaID) then begin
            TenantMediaSet.SetRange(ID, MediaID);
            if TenantMediaSet.FindFirst() then
                if TenantMedia.Get(TenantMediaSet."Media ID".MediaId) then
                    exit(GetFileExtensionFromMimeType(TenantMedia."Mime Type"));
        end else
            exit('');
    end;

    procedure GetFileExtensionFromMimeType(MimeType: Text): Text
    begin
        case MimeType of
            'image/bmp':
                exit('bmp');
            'image/jpeg':
                exit('jpg');
            'image/gif':
                exit('gif');
            'application/msword':
                exit('doc');
            'application/octet-stream':
                exit('json');
            'application/vnd.openxmlformats-officedocument.wordprocessingml.document':
                exit('docx');
            'application/vnd.ms-excel':
                exit('xls');
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet':
                exit('xlsx');
            'application/vnd.ms-powerpoint':
                exit('ppt');
            'application/vnd.openxmlformats-officedocument.presentationml.presentation':
                exit('pptx');
            'application/pdf':
                exit('pdf');
            'application/xml':
                exit('xml');
            'audio/mpeg':
                exit('mp3');
            'audio/x-wav':
                exit('wav');
            'video/mp4':
                exit('mp4');
            'video/x-msvideo':
                exit('avi');
            'text/html':
                exit('html');
            'text/plain':
                exit('txt');
            else
                exit('txt');
        end;
    end;

    #endregion
}

