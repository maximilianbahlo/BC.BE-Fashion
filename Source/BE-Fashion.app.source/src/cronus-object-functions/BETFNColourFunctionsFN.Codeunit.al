/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5407590 "BET FN Colour Functions FN"
{
    // beterna KWE 25.04.19 - Code-Isolierung: angelegt
    // beterna KWE 22.07.20 - CreateCircleImageFromColor() angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure RgbFromNavColorValue(NavColor_P: Integer; var Red_P: Integer; var Green_P: Integer; var Blue_P: Integer)
    begin
        Red_P := 0;
        Green_P := 0;
        Blue_P := 0;

        if NavColor_P >= 256 * 256 then begin
            Blue_P := NavColor_P div (256 * 256);
            NavColor_P := NavColor_P mod (256 * 256);
        end;
        if NavColor_P >= 256 then begin
            Green_P := NavColor_P div 256;
            Red_P := NavColor_P mod 256;
        end else
            Red_P := NavColor_P;
    end;

    [Scope('OnPrem')]
    procedure RgbToNavColorValue(Red_P: Integer; Green_P: Integer; Blue_P: Integer): Integer
    begin
        exit(Red_P + Green_P * 256 + Blue_P * 256 * 256);
    end;

    [Scope('OnPrem')]
    procedure CreateImageFromColor(NavColor_P: Integer; var Width_P: Integer; var Height_P: Integer; var OutStream_P: OutStream)
    var
        DotNet_Image_LC: Codeunit "BET FN DotNet Image FN";
        DotNet_ImageFormat_LC: Codeunit DotNet_ImageFormat;
        DotNet_Graphics_LC: Codeunit "BET FN DotNet Graphics FN";
        DotNet_Color_LC: Codeunit "BET FN DotNet Colour FN";
        Red_L: Integer;
        Green_L: Integer;
        Blue_L: Integer;
    begin
        if NavColor_P > -1 then begin
            RgbFromNavColorValue(NavColor_P, Red_L, Green_L, Blue_L);

            DotNet_Image_LC.FromBitmap(Width_P, Height_P);
            DotNet_Graphics_LC.FromImage(DotNet_Image_LC);
            DotNet_Color_LC.FromArgb(255, Red_L, Green_L, Blue_L);
            DotNet_Graphics_LC.Clear(DotNet_Color_LC);
            DotNet_ImageFormat_LC.Png();
            DotNet_Image_LC.Save(OutStream_P, DotNet_ImageFormat_LC);
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateCircleImageFromColor(NavColor_P: Integer; var Width_P: Integer; var Height_P: Integer; var OutStream_P: OutStream)
    var
        DotNet_Image_LC: Codeunit "BET FN DotNet Image FN";
        DotNet_ImageFormat_LC: Codeunit DotNet_ImageFormat;
        DotNet_Graphics_LC: Codeunit "BET FN DotNet Graphics FN";
        DotNet_Color_LC: Codeunit "BET FN DotNet Colour FN";
        DotNet_SmoothingMode_LC: Codeunit "BET FN DotNet SmoothingMode FN";
        Red_L: Integer;
        Green_L: Integer;
        Blue_L: Integer;
    begin
        if NavColor_P > -1 then begin
            RgbFromNavColorValue(NavColor_P, Red_L, Green_L, Blue_L);

            DotNet_Image_LC.FromBitmap(Width_P, Height_P);
            DotNet_Graphics_LC.FromImage(DotNet_Image_LC);
            DotNet_SmoothingMode_LC.SetSmoothingMode(DotNet_SmoothingMode_LC.HighQuality());
            DotNet_Graphics_LC.SetSmoothingMode(DotNet_SmoothingMode_LC);

            DotNet_Color_LC.FromArgb(1, 255, 255, 255);
            DotNet_Graphics_LC.FillRectangle(DotNet_Color_LC, DotNet_Image_LC);

            DotNet_Color_LC.FromArgb(255, Red_L, Green_L, Blue_L);
            DotNet_Graphics_LC.FillEllipse(DotNet_Color_LC, DotNet_Image_LC);
            DotNet_ImageFormat_LC.Png();
            DotNet_Image_LC.Save(OutStream_P, DotNet_ImageFormat_LC);
        end;
    end;
}

