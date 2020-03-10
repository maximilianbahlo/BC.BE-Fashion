codeunit 5407561 DotNet_ImageFormat_FN
{
    // beterna KWE 22.03.2019 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetImageFormat: DotNet ImageFormat;

    [Scope('OnPrem')]
    procedure GetImageFormat(var DotNetImageFormat2: DotNet ImageFormat)
    begin
        DotNetImageFormat2 := DotNetImageFormat;
    end;

    [Scope('OnPrem')]
    procedure SetImageFormat(DotNetImageFormat2: DotNet ImageFormat)
    begin
        DotNetImageFormat := DotNetImageFormat2;
    end;

    procedure Bmp()
    begin
        SetImageFormat(DotNetImageFormat.Bmp());
    end;

    procedure Emf()
    begin
        SetImageFormat(DotNetImageFormat.Emf());
    end;

    procedure Exif()
    begin
        SetImageFormat(DotNetImageFormat.Exif());
    end;

    procedure Gif()
    begin
        SetImageFormat(DotNetImageFormat.Gif());
    end;

    procedure Icon()
    begin
        SetImageFormat(DotNetImageFormat.Icon());
    end;

    procedure Jpeg()
    begin
        SetImageFormat(DotNetImageFormat.Jpeg());
    end;

    procedure Png()
    begin
        SetImageFormat(DotNetImageFormat.Png());
    end;

    procedure Tiff()
    begin
        SetImageFormat(DotNetImageFormat.Tiff());
    end;

    procedure Wmf()
    begin
        SetImageFormat(DotNetImageFormat.Wmf());
    end;
}

