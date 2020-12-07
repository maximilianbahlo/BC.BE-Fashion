/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407567 "BET FN DotNet SmoothingMode FN"
{
    // beterna KWE 22.07.2020 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetSmoothingMode: DotNet SmoothingMode;

    [Scope('OnPrem')]
    procedure GetSmoothingMode(var DotNetSmoothingMode2: DotNet SmoothingMode)
    begin
        DotNetSmoothingMode2 := DotNetSmoothingMode;
    end;

    [Scope('OnPrem')]
    procedure SetSmoothingMode(SmoothingMode: Integer)
    begin
        DotNetSmoothingMode := SmoothingMode;
    end;

    [Scope('OnPrem')]
    procedure AntiAlias(): Integer
    begin
        exit(DotNetSmoothingMode.AntiAlias);
    end;

    [Scope('OnPrem')]
    procedure Default(): Integer
    begin
        exit(DotNetSmoothingMode.Default);
    end;

    [Scope('OnPrem')]
    procedure HighQuality(): Integer
    begin
        exit(DotNetSmoothingMode.HighQuality);
    end;

    [Scope('OnPrem')]
    procedure HighSpeed(): Integer
    begin
        exit(DotNetSmoothingMode.HighSpeed);
    end;

    [Scope('OnPrem')]
    procedure Invalid(): Integer
    begin
        exit(DotNetSmoothingMode.Invalid);
    end;

    [Scope('OnPrem')]
    procedure None(): Integer
    begin
        exit(DotNetSmoothingMode.None);
    end;
}

