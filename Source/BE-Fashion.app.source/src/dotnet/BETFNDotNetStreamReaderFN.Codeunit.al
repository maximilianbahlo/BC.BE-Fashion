/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407565 "BET FN DotNet Stream Reader FN"
{
    // beterna KWE 25.03.2019 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetStreamReader: DotNet StreamReader;

    procedure StreamReader(var InputStream: InStream; DotNet_Encoding: Codeunit "BET FN DotNet Encoding FN")
    var
        DotNetEncoding: DotNet Encoding;
    begin
        DotNet_Encoding.GetEncoding(DotNetEncoding);
        DotNetStreamReader := DotNetStreamReader.StreamReader(InputStream, DotNetEncoding);
    end;

    procedure StreamReaderDetectEncoding(var InputStream: InStream; DetectEncodingFromByteOrderMarks: Boolean)
    begin
        DotNetStreamReader := DotNetStreamReader.StreamReader(InputStream, DetectEncodingFromByteOrderMarks);
    end;

    procedure Close()
    begin
        DotNetStreamReader.Close();
    end;

    procedure Dispose()
    begin
        DotNetStreamReader.Dispose();
    end;

    procedure EndOfStream(): Boolean
    begin
        exit(DotNetStreamReader.EndOfStream());
    end;

    procedure CurrentEncoding(var DotNet_Encoding: Codeunit "BET FN DotNet Encoding FN")
    begin
        DotNet_Encoding.SetEncoding(DotNetStreamReader.CurrentEncoding());
    end;

    procedure ReadLine(): Text
    begin
        exit(DotNetStreamReader.ReadLine());
    end;

    procedure ReadToEnd(): Text
    begin
        exit(DotNetStreamReader.ReadToEnd());
    end;
}

