/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407564 "BET FN DotNet Encoding FN"
{
    // beterna KWE 25.03.2019 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetEncoding: DotNet Encoding;

    procedure ASCII()
    begin
        DotNetEncoding := DotNetEncoding.ASCII();
    end;

    procedure Default()
    begin
        DotNetEncoding := DotNetEncoding.Default();
    end;

    procedure UTF8()
    begin
        DotNetEncoding := DotNetEncoding.UTF8();
    end;

    procedure UTF32()
    begin
        DotNetEncoding := DotNetEncoding.UTF32();
    end;

    procedure Unicode()
    begin
        DotNetEncoding := DotNetEncoding.Unicode();
    end;

    procedure Encoding(codePage: Integer)
    begin
        DotNetEncoding := DotNetEncoding.GetEncoding(codePage);
    end;

    procedure Codepage(): Integer
    begin
        exit(DotNetEncoding.CodePage());
    end;

    procedure GetEncoding(var DotNetEncoding2: DotNet Encoding)
    begin
        DotNetEncoding2 := DotNetEncoding;
    end;

    procedure SetEncoding(DotNetEncoding2: DotNet Encoding)
    begin
        DotNetEncoding := DotNetEncoding2;
    end;

    [Scope('OnPrem')]
    procedure GetBytes(Value: Text; var DotNet_Array: Codeunit DotNet_Array)
    begin
        DotNet_Array.SetArray(DotNetEncoding.GetBytes(Value));
    end;

    procedure IsNull(): Boolean
    begin
        exit(System.IsNull(DotNetEncoding));
    end;

    procedure GetWebName(): Text
    begin
        exit(DotNetEncoding.WebName());
    end;
}

