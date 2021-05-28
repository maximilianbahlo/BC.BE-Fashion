#if ONPREM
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

    procedure GetSmoothingMode(var DotNetSmoothingMode2: DotNet SmoothingMode)
    begin
        DotNetSmoothingMode2 := DotNetSmoothingMode;
    end;

    procedure SetSmoothingMode(SmoothingMode: Integer)
    begin
        DotNetSmoothingMode := SmoothingMode;
    end;

    procedure AntiAlias(): Integer
    begin
        exit(DotNetSmoothingMode.AntiAlias);
    end;

    procedure Default(): Integer
    begin
        exit(DotNetSmoothingMode.Default);
    end;

    procedure HighQuality(): Integer
    begin
        exit(DotNetSmoothingMode.HighQuality);
    end;

    procedure HighSpeed(): Integer
    begin
        exit(DotNetSmoothingMode.HighSpeed);
    end;

    procedure Invalid(): Integer
    begin
        exit(DotNetSmoothingMode.Invalid);
    end;

    procedure None(): Integer
    begin
        exit(DotNetSmoothingMode.None);
    end;
}
#endif