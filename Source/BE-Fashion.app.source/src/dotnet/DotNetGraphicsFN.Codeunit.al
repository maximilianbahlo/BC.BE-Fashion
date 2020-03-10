codeunit 5407562 DotNet_Graphics_FN
{
    // beterna KWE 22.03.19 - angelegt
    // beterna KWE 25.04.19 - weitere Methoden hinzugefügt


    trigger OnRun()
    begin
    end;

    var
        DotNetGraphics: DotNet Graphics;

    [Scope('OnPrem')]
    procedure GetGraphics(var DotNetGraphics2: DotNet Graphics)
    begin
        DotNetGraphics2 := DotNetGraphics;
    end;

    [Scope('OnPrem')]
    procedure SetGraphics(var DotNetGraphics2: DotNet Graphics)
    begin
        DotNetGraphics := DotNetGraphics2;
    end;

    procedure FromImage(DotNet_Image: Codeunit DotNet_Image_FN)
    var
        DotNetImage: DotNet Image;
    begin
        DotNet_Image.GetImage(DotNetImage);
        DotNetGraphics := DotNetGraphics.FromImage(DotNetImage);
    end;

    procedure DrawImage(DotNet_Image: Codeunit DotNet_Image_FN; Width: Integer; Height: Integer)
    var
        DotNetImage: DotNet Image;
    begin
        DotNet_Image.GetImage(DotNetImage);
        DotNetGraphics.DrawImage(DotNetImage, 0, 0, Width, Height);
    end;

    procedure SetInterpolationMode(DotNet_InterpolationMode: Codeunit DotNet_InterpolationMode_FN)
    var
        DotNetInterpolationMode: DotNet InterpolationMode;
    begin
        DotNet_InterpolationMode.GetInterpolationMode(DotNetInterpolationMode);
        DotNetGraphics.InterpolationMode := DotNetInterpolationMode;
    end;

    procedure Dispose()
    begin
        DotNetGraphics.Dispose();
    end;

    procedure Clear(DotNet_Color: Codeunit DotNet_Color_FN)
    var
        DotNetColor: DotNet Color;
    begin
        DotNet_Color.GetColor(DotNetColor);
        DotNetGraphics.Clear(DotNetColor);
    end;
}

