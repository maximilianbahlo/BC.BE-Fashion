#if ONPREM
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

    procedure GetInterpolationMode(var DotNetInterpolationMode2: DotNet InterpolationMode)
    begin
        DotNetInterpolationMode2 := DotNetInterpolationMode;
    end;

    procedure SetInterpolationMode(InterpolationMode: Integer)
    begin
        DotNetInterpolationMode := InterpolationMode;
    end;

    procedure Bicubic(): Integer
    begin
        exit(DotNetInterpolationMode.Bicubic);
    end;

    procedure Bilinear(): Integer
    begin
        exit(DotNetInterpolationMode.Bilinear);
    end;

    procedure Default(): Integer
    begin
        exit(DotNetInterpolationMode.Default);
    end;

    procedure High(): Integer
    begin
        exit(DotNetInterpolationMode.High);
    end;

    procedure HighQualityBicubic(): Integer
    begin
        exit(DotNetInterpolationMode.HighQualityBicubic);
    end;

    procedure HighQualityBilinear(): Integer
    begin
        exit(DotNetInterpolationMode.HighQualityBilinear);
    end;

    procedure Invalid(): Integer
    begin
        exit(DotNetInterpolationMode.Invalid);
    end;

    procedure Low(): Integer
    begin
        exit(DotNetInterpolationMode.Low);
    end;

    procedure NearestNeighbor(): Integer
    begin
        exit(DotNetInterpolationMode.NearestNeighbor);
    end;
}
#endif