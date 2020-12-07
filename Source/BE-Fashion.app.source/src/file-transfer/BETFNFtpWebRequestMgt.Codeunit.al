/// <summary>
/// [file-transfer]
/// Modules: 
/// </summary>
codeunit 5407596 "BET FN Ftp Web Request Mgt"
{
    // beterna KWE 11.07.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        FtpWebRequest: DotNet FtpWebRequest;
        GlobalSkipCheckHttps: Boolean;
        GlobalProgressDialogEnabled: Boolean;
        InvalidUrlErr: Label 'The URL is not valid.';
        NonSecureUrlErr: Label 'The URL is not secure.';

    procedure AddBasicAuthentication(BasicUserId: Text; BasicUserPassword: Text)
    var
        Credential: DotNet NetworkCredential;
    begin
        Credential := Credential.NetworkCredential();
        Credential.UserName := BasicUserId;
        Credential.Password := BasicUserPassword;
        FtpWebRequest.Credentials := Credential;
    end;

    procedure AddBodyAsText(BodyText: Text)
    var
        Encoding: DotNet Encoding;
    begin
        // Assume UTF8
        AddBodyAsTextWithEncoding(BodyText, Encoding.UTF8());
    end;

    procedure AddBodyAsAsciiText(BodyText: Text)
    var
        Encoding: DotNet Encoding;
    begin
        AddBodyAsTextWithEncoding(BodyText, Encoding.ASCII());
    end;

    local procedure AddBodyAsTextWithEncoding(BodyText: Text; Encoding: DotNet Encoding)
    var
        RequestStr: DotNet Stream;
        StreamWriter: DotNet StreamWriter;
    begin
        RequestStr := FtpWebRequest.GetRequestStream();
        StreamWriter := StreamWriter.StreamWriter(RequestStr, Encoding);
        StreamWriter.WriteLine();
        StreamWriter.Write(BodyText);

        StreamWriter.Flush();
        StreamWriter.Close();
        StreamWriter.Dispose();
    end;

    procedure AddBody(BodyFilePath: Text)
    var
        FileStream: DotNet FileStream;
        FileMode: DotNet FileMode;
    begin
        if BodyFilePath = '' then
            exit;

        FileStream := FileStream.FileStream(BodyFilePath, FileMode.Open);
        FileStream.CopyTo(FtpWebRequest.GetRequestStream());
    end;

    procedure AddBodyBlob(var TempBlob: Codeunit "Temp Blob")
    var
        RequestStr: DotNet Stream;
        BlobStr: InStream;
    begin
        if not TempBlob.HasValue() then
            exit;

        RequestStr := FtpWebRequest.GetRequestStream();
        TempBlob.CreateInStream(BlobStr);
        CopyStream(RequestStr, BlobStr);
        RequestStr.Flush();
        RequestStr.Close();
        RequestStr.Dispose();
    end;

    [TryFunction]
    procedure CheckUrl(Url: Text)
    var
        Uri: DotNet Uri;
        UriKind: DotNet UriKind;
    begin
        if not Uri.TryCreate(Url, UriKind.Absolute, Uri) then
            Error(InvalidUrlErr);

        if not GlobalSkipCheckHttps and not (Uri.Scheme() = 'https') then
            Error(NonSecureUrlErr);
    end;

    procedure Create(URL: Text)
    begin
        FtpWebRequest := FtpWebRequest.Create(URL);
        SetDefaults();
    end;

    procedure DisableUI()
    begin
        GlobalProgressDialogEnabled := false;
    end;

    procedure GetContentLength(): BigInteger
    begin
        exit(FtpWebRequest.ContentLength());
    end;

    procedure GetRequestText(var RequestText: Text): Boolean
    var
        FtpWebRequestHelper: Codeunit "BET FN Ftp Web Request Helper";
    begin
        exit(FtpWebRequestHelper.GetFtpWebRequestText(FtpWebRequest, RequestText));
    end;

    [Scope('OnPrem')]
    procedure GetResponse(var ResponseInStream: InStream; var FtpStatusCode: DotNet FtpStatusCode; var ResponseHeaders: DotNet NameValueCollection): Boolean
    var
        FtpWebRequestHelper: Codeunit "BET FN Ftp Web Request Helper";
        FtpWebResponse: DotNet FtpWebResponse;
    begin
        exit(FtpWebRequestHelper.GetFtpWebResponse(FtpWebRequest, FtpWebResponse, ResponseInStream, FtpStatusCode,
            ResponseHeaders, GlobalProgressDialogEnabled));
    end;

    [Scope('OnPrem')]
    procedure GetResponseStream(var ResponseInStream: InStream): Boolean
    var
        FtpWebRequestHelper: Codeunit "BET FN Ftp Web Request Helper";
        FtpWebResponse: DotNet FtpWebResponse;
        FtpStatusCode: DotNet FtpStatusCode;
        ResponseHeaders: DotNet NameValueCollection;
    begin
        exit(FtpWebRequestHelper.GetFtpWebResponse(FtpWebRequest, FtpWebResponse, ResponseInStream, FtpStatusCode,
            ResponseHeaders, GlobalProgressDialogEnabled));
    end;

    procedure GetResponseText(var ResponseText: Text): Boolean
    var
        FtpWebRequestHelper: Codeunit "BET FN Ftp Web Request Helper";
    begin
        exit(FtpWebRequestHelper.GetFtpWebResponseText(FtpWebRequest, ResponseText));
    end;

    procedure GetKeepAlive(): Boolean
    begin
        exit(FtpWebRequest.KeepAlive());
    end;

    procedure GetMethod(): Text
    begin
        exit(FtpWebRequest.Method());
    end;

    procedure GetUrl(): Text
    begin
        exit(FtpWebRequest.RequestUri().AbsoluteUri());
    end;

    procedure GetUri(): Text
    begin
        exit(FtpWebRequest.RequestUri().PathAndQuery());
    end;

    procedure GetUseBinary(): Boolean
    begin
        exit(FtpWebRequest.UseBinary());
    end;

    procedure GetUsePassive(): Boolean
    begin
        exit(FtpWebRequest.UsePassive());
    end;

    procedure GetTimeout(): Integer
    begin
        exit(FtpWebRequest.Timeout());
    end;

    local procedure SetDefaults()
    begin
        FtpWebRequest.KeepAlive := true;
        FtpWebRequest.Timeout := 60000;

        GlobalSkipCheckHttps := true;
        GlobalProgressDialogEnabled := GuiAllowed();
    end;

    procedure SetContentLength(ContentLength: BigInteger)
    begin
        FtpWebRequest.ContentLength := ContentLength;
    end;

    procedure SetContentType(ContentType: Text)
    begin
        FtpWebRequest.ContentType := ContentType;
    end;

    procedure SetKeepAlive(KeepAlive: Boolean)
    begin
        FtpWebRequest.KeepAlive := KeepAlive;
    end;

    procedure SetMethod(Method: Text)
    begin
        FtpWebRequest.Method := Method;
    end;

    procedure SetProxy(ProxyUrl: Text)
    var
        WebProxy: DotNet WebProxy;
    begin
        if ProxyUrl = '' then
            exit;

        WebProxy := WebProxy.WebProxy(ProxyUrl);

        FtpWebRequest.Proxy := WebProxy;
    end;

    procedure SetRenameTo(RenameTo: Text)
    begin
        FtpWebRequest.RenameTo := RenameTo;
    end;

    procedure SetTimeout(Timeout: Integer)
    begin
        FtpWebRequest.Timeout := Timeout;
    end;

    procedure SetUseBinary(UseBinary: Boolean)
    begin
        FtpWebRequest.UseBinary := UseBinary;
    end;

    procedure SetUsePassive(UsePassive: Boolean)
    begin
        FtpWebRequest.UsePassive := UsePassive;
    end;
}

