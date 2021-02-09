/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407597 "BET FN Ftp Web Request Helper"
{
    // beterna KWE 11.07.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        InvalidUriErr: Label 'The URI is not valid.';
        NonSecureUriErr: Label 'The URI is not secure.';
        ProcessingWindowMsg: Label 'Please wait while the server is processing your request.\This may take several minutes.';

    [TryFunction]
    procedure IsValidUriWithoutProtocol(Url: Text)
    var
        Uri: Codeunit Uri;
    begin
        if not Uri.IsValidUri(Url) then
            if not Uri.IsValidUri('http://' + Url) then
                Error(InvalidUriErr);
    end;

    [TryFunction]
    procedure IsSecureHttpUrl(Url: Text)
    var
        Uri: Codeunit Uri;
    begin
        if not Uri.IsValidUri(Url) then
            Error(InvalidUriErr);

        Uri.Init(Url);

        if Uri.GetScheme() <> 'https' then
            Error(NonSecureUriErr);
    end;

    [TryFunction]
    procedure IsHttpUrl(Url: Text)
    var
        Uri: Codeunit Uri;
    begin
        if not Uri.IsValidUri(Url) then
            Error(InvalidUriErr);

        Uri.Init(Url);
        if (Uri.GetScheme() <> 'http') and (Uri.GetScheme() <> 'https') then
            Error(InvalidUriErr);
    end;

    [TryFunction]
    [Scope('OnPrem')]
    procedure GetFtpWebRequestText(var FtpWebRequest: DotNet FtpWebRequest; var RequestText: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        RequestInStream: InStream;
        ChunkText: Text;
    begin
        TempBlob.CreateInStream(RequestInStream);
        FtpWebRequest.GetRequestStream().CopyTo(RequestInStream);

        while not RequestInStream.EOS() do begin
            RequestInStream.ReadText(ChunkText);
            RequestText += ChunkText;
        end;
    end;

    [TryFunction]
    [Scope('OnPrem')]
    procedure GetFtpWebResponse(var FtpWebRequest: DotNet FtpWebRequest; var FtpWebResponse: DotNet FtpWebResponse; var ResponseInStream: InStream; var FtpStatusCode: DotNet FtpStatusCode; var ResponseHeaders: DotNet NameValueCollection; ProgressDialogEnabled: Boolean)
    var
        ProcessingWindow: Dialog;
    begin
        if ProgressDialogEnabled then
            ProcessingWindow.Open(ProcessingWindowMsg);

        ClearLastError();
        FtpWebResponse := FtpWebRequest.GetResponse();
        FtpWebResponse.GetResponseStream().CopyTo(ResponseInStream);
        FtpStatusCode := FtpWebResponse.StatusCode();
        ResponseHeaders := FtpWebResponse.Headers();

        if ProgressDialogEnabled then
            ProcessingWindow.Close();
    end;

    [TryFunction]
    [Scope('OnPrem')]
    procedure GetFtpWebResponseText(var FtpWebRequest: DotNet FtpWebRequest; var ResponseText: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        FtpWebResponse: DotNet FtpWebResponse;
        ResponseInputStream: InStream;
        ChunkText: Text;
        CRLF: Text[2];
    begin
        FtpWebResponse := FtpWebRequest.GetResponse();
        TempBlob.CreateInStream(ResponseInputStream);
        FtpWebResponse.GetResponseStream().CopyTo(ResponseInputStream);

        CRLF := 'xx';
        CRLF[1] := 13;
        CRLF[2] := 10;

        // the READTEXT() function apparently only reads a single line, so we must loop through the stream to get the contents of every line.
        while not ResponseInputStream.EOS() do begin
            ResponseInputStream.ReadText(ChunkText);
            ResponseText += ChunkText + CRLF;
        end;

        ResponseText := CopyStr(ResponseText, 1, StrLen(ResponseText) - 2);

        FtpWebResponse.Close(); // close connection
        FtpWebResponse.Dispose(); // cleanup of IDisposable
    end;

    [Scope('OnPrem')]
    procedure GetHostNameFromUrl(Url: Text): Text
    var
        Uri2: Codeunit Uri;
        Uri: DotNet Uri;
    begin
        if not Uri2.IsValidUri(Url) then
            Error(InvalidUriErr);

        Uri := Uri.Uri(Url);
        exit(Uri.Host());
    end;
}

