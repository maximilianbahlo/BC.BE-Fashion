/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407574 "BET FN DotNet Uri FN"
{
    // beterna KWE 10.04.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetUri: DotNet Uri;

    procedure Init(Url: Text)
    begin
        DotNetUri := DotNetUri.Uri(Url);
    end;

    procedure EscapeDataString(Text: Text): Text
    begin
        exit(DotNetUri.EscapeDataString(Text));
    end;

    procedure UnescapeDataString(Text: Text): Text
    begin
        exit(DotNetUri.UnescapeDataString(Text));
    end;

    procedure Scheme(): Text
    begin
        exit(DotNetUri.Scheme());
    end;

    procedure Segments(var DotNet_Array: Codeunit DotNet_Array)
    begin
        DotNet_Array.SetArray(DotNetUri.Segments());
    end;

    [Scope('OnPrem')]
    procedure GetUri(var DotNetUri2: DotNet Uri)
    begin
        DotNetUri2 := DotNetUri;
    end;

    [Scope('OnPrem')]
    procedure SetUri(DotNetUri2: DotNet Uri)
    begin
        DotNetUri := DotNetUri2;
    end;

    procedure EscapeUriString(Text: Text): Text
    begin
        exit(DotNetUri.EscapeUriString(Text));
    end;
}

