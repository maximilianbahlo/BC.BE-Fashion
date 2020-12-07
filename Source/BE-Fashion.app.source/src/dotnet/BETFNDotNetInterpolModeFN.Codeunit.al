/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407563 "BET FN DotNet Interpol Mode FN"
{
    // beterna KWE 22.03.2019 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetInterpolationMode: DotNet InterpolationMode;

    [Scope('OnPrem')]
    procedure GetInterpolationMode(var DotNetInterpolationMode2: DotNet InterpolationMode)
    begin
        DotNetInterpolationMode2 := DotNetInterpolationMode;
    end;

    [Scope('OnPrem')]
    procedure SetInterpolationMode(InterpolationMode: Integer)
    begin
        DotNetInterpolationMode := InterpolationMode;
    end;

    [Scope('OnPrem')]
    procedure Bicubic(): Integer
    begin
        exit(DotNetInterpolationMode.Bicubic);
    end;

    [Scope('OnPrem')]
    procedure Bilinear(): Integer
    begin
        exit(DotNetInterpolationMode.Bilinear);
    end;

    [Scope('OnPrem')]
    procedure Default(): Integer
    begin
        exit(DotNetInterpolationMode.Default);
    end;

    [Scope('OnPrem')]
    procedure High(): Integer
    begin
        exit(DotNetInterpolationMode.High);
    end;

    [Scope('OnPrem')]
    procedure HighQualityBicubic(): Integer
    begin
        exit(DotNetInterpolationMode.HighQualityBicubic);
    end;

    [Scope('OnPrem')]
    procedure HighQualityBilinear(): Integer
    begin
        exit(DotNetInterpolationMode.HighQualityBilinear);
    end;

    [Scope('OnPrem')]
    procedure Invalid(): Integer
    begin
        exit(DotNetInterpolationMode.Invalid);
    end;

    [Scope('OnPrem')]
    procedure Low(): Integer
    begin
        exit(DotNetInterpolationMode.Low);
    end;

    [Scope('OnPrem')]
    procedure NearestNeighbor(): Integer
    begin
        exit(DotNetInterpolationMode.NearestNeighbor);
    end;
}

