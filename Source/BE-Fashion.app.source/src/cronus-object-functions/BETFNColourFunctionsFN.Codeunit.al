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

    procedure RgbToNavColorValue(Red_P: Integer; Green_P: Integer; Blue_P: Integer): Integer
    begin
        exit(Red_P + Green_P * 256 + Blue_P * 256 * 256);
    end;
}

