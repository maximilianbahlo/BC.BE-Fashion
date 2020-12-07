/// <summary>
/// [dotnet]
/// Modules: 
/// </summary>
codeunit 5407562 "BET FN DotNet Graphics FN"
{
    // beterna KWE 22.03.19 - angelegt
    // beterna KWE 25.04.19 - weitere Methoden hinzugefügt
    // beterna KWE 22.07.20 - FillEllipse(), FillRectangle(), SetSmoothingMode() angelegt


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

    procedure FromImage(DotNet_Image: Codeunit "BET FN DotNet Image FN")
    var
        DotNetImage: DotNet Image;
    begin
        DotNet_Image.GetImage(DotNetImage);
        DotNetGraphics := DotNetGraphics.FromImage(DotNetImage);
    end;

    procedure DrawImage(DotNet_Image: Codeunit "BET FN DotNet Image FN"; Width: Integer; Height: Integer)
    var
        DotNetImage: DotNet Image;
    begin
        DotNet_Image.GetImage(DotNetImage);
        DotNetGraphics.DrawImage(DotNetImage, 0, 0, Width, Height);
    end;

    procedure SetInterpolationMode(DotNet_InterpolationMode: Codeunit "BET FN DotNet Interpol Mode FN")
    var
        DotNetInterpolationMode: DotNet InterpolationMode;
    begin
        DotNet_InterpolationMode.GetInterpolationMode(DotNetInterpolationMode);
        DotNetGraphics.InterpolationMode := DotNetInterpolationMode;
    end;

    procedure SetSmoothingMode(DotNet_SmoothingMode: Codeunit "BET FN DotNet SmoothingMode FN")
    var
        DotNetSmoothingMode: DotNet SmoothingMode;
    begin
        DotNet_SmoothingMode.GetSmoothingMode(DotNetSmoothingMode);
        DotNetGraphics.SmoothingMode := DotNetSmoothingMode;
    end;

    procedure Dispose()
    begin
        DotNetGraphics.Dispose();
    end;

    procedure Clear(DotNet_Color: Codeunit "BET FN DotNet Colour FN")
    var
        DotNetColor: DotNet Color;
    begin
        DotNet_Color.GetColor(DotNetColor);
        DotNetGraphics.Clear(DotNetColor);
    end;

    procedure FillEllipse(DotNet_Color: Codeunit "BET FN DotNet Colour FN"; DotNet_Image: Codeunit "BET FN DotNet Image FN")
    var
        DotNetColor: DotNet Color;
        DotNetBrush: DotNet SolidBrush;
        Width, Height : Integer;
    begin
        DotNet_Image.GetWidth(Width);
        DotNet_Image.GetHeight(Height);
        DotNet_Color.GetColor(DotNetColor);
        DotNetBrush := DotNetBrush.SolidBrush(DotNetColor);
        DotNetGraphics.FillEllipse(DotNetBrush, 0, 0, Width, Height);
    end;

    procedure FillRectangle(DotNet_Color: Codeunit "BET FN DotNet Colour FN"; DotNet_Image: Codeunit "BET FN DotNet Image FN")
    var
        DotNetColor: DotNet Color;
        DotNetBrush: DotNet SolidBrush;
        Width, Height : Integer;
    begin
        DotNet_Image.GetWidth(Width);
        DotNet_Image.GetHeight(Height);
        DotNet_Color.GetColor(DotNetColor);
        DotNetBrush := DotNetBrush.SolidBrush(DotNetColor);
        DotNetGraphics.FillRectangle(DotNetBrush, 0, 0, Width, Height);
    end;
}

