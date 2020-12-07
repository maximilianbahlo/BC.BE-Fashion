/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407575 "BET FN DotNet Colour FN"
{
    // beterna KWE 25.04.19 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetColor: DotNet Color;

    [Scope('OnPrem')]
    procedure GetColor(var DotNetColor2: DotNet Color)
    begin
        DotNetColor2 := DotNetColor;
    end;

    [Scope('OnPrem')]
    procedure SetColor(DotNetColor2: DotNet Color)
    begin
        DotNetColor := DotNetColor2;
    end;

    [Scope('OnPrem')]
    procedure FromArgb(A: Integer; R: Integer; G: Integer; B: Integer)
    begin
        DotNetColor := DotNetColor.FromArgb(A, R, G, B);
    end;
}

