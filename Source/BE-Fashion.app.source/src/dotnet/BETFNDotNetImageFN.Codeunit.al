/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407560 "BET FN DotNet Image FN"
{
    // beterna KWE 22.03.2019 - angelegt


    trigger OnRun()
    begin
    end;

    var
        DotNetImage: DotNet Image;

    procedure FromStream(InStream: InStream)
    begin
        DotNetImage := DotNetImage.FromStream(InStream);
    end;

    procedure RawFormat(var DotNet_ImageFormat: Codeunit DotNet_ImageFormat)
    begin
        DotNet_ImageFormat.SetImageFormat(DotNetImage.RawFormat());
    end;

    [Scope('OnPrem')]
    procedure GetImage(var DotNetImage2: DotNet Image)
    begin
        DotNetImage2 := DotNetImage;
    end;

    [Scope('OnPrem')]
    procedure SetImage(DotNetImage2: DotNet Image)
    begin
        DotNetImage := DotNetImage2;
    end;

    procedure FromBitmap(Width: Integer; Height: Integer)
    var
        DotNetBitmap: DotNet Bitmap;
    begin
        DotNetBitmap := DotNetBitmap.Bitmap(Width, Height);
        DotNetImage := DotNetBitmap;
    end;

    procedure Save(var OutStream: OutStream; DotNet_ImageFormat: Codeunit DotNet_ImageFormat)
    var
        DotNetImageFormat: DotNet ImageFormat;
    begin
        DotNet_ImageFormat.GetImageFormat(DotNetImageFormat);
        DotNetImage.Save(OutStream, DotNetImageFormat);
    end;

    procedure GetWidth(var Width: Integer)
    begin
        Width := DotNetImage.Width();
    end;

    procedure GetHeight(var Height: Integer)
    begin
        Height := DotNetImage.Height();
    end;

    [Scope('OnPrem')]
    procedure Dispose()
    begin
        DotNetImage.Dispose();
    end;
}

