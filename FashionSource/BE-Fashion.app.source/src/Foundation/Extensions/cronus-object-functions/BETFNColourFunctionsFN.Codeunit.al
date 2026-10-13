/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5407590 "BET FN Colour Functions FN"
{
    Access = Public;
    Permissions = tabledata "BET FN Colour" = rm,
        tabledata "BET FN Colours Assigned" = rm;

    /// <summary>
    /// RgbFromNavColorValue.
    /// </summary>
    /// <param name="NavColor">Integer.</param>
    /// <param name="Red">VAR Integer.</param>
    /// <param name="Green">VAR Integer.</param>
    /// <param name="Blue">VAR Integer.</param>
    var
        NoHexValueErr: Label 'No valid hex value';

    procedure RgbFromNavColorValue(NavColor: Integer; var Red: Integer; var Green: Integer; var Blue: Integer)
    var
        IsHandled: Boolean;
    begin
        OnBeforeRgbFromNavColorValue(NavColor, Red, Green, Blue, IsHandled);
        if IsHandled then
            exit;

        Red := 0;
        Green := 0;
        Blue := 0;

        if NavColor >= 256 * 256 then begin
            Red := NavColor div (256 * 256);
            NavColor := NavColor mod (256 * 256);
        end;
        if NavColor >= 256 then begin
            Green := NavColor div 256;
            Blue := NavColor mod 256;
        end else
            Blue := NavColor;
    end;

    /// <summary>
    /// RgbToNavColorValue.
    /// </summary>
    /// <param name="Red">Integer.</param>
    /// <param name="Green">Integer.</param>
    /// <param name="Blue">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure RgbToNavColorValue(Red: Integer; Green: Integer; Blue: Integer): Integer
    var
        IsHandled: Boolean;
        RGBValue: Integer;
    begin
        OnBeforeRgbToNavColorValue(Red, Green, Blue, RGBValue, IsHandled);
        if IsHandled then
            exit(RGBValue);

        exit(Blue + Green * 256 + Red * 256 * 256);
    end;


    /// <summary>
    /// Saves a new image from the given RGB values to the specified stream.
    /// </summary>
    /// <param name="Red">The red component. Valid values are 0 through 255.</param>
    /// <param name="Green">The green component. Valid values are 0 through 255.</param>
    /// <param name="Blue">The blue component. Valid values are 0 through 255.</param>
    /// <param name="OutStream">A Stream that will store the image data.</param>
    procedure CreateColourImage(Red: Integer; Green: Integer; Blue: Integer; var OutStream: OutStream)
    var
        Image: Codeunit Image;
        Base64ColourBaseImageTok: Label 'iVBORw0KGgoAAAANSUhEUgAAAPAAAADwCAIAAACxN37FAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAEnQAABJ0Ad5mH3gAAAJwSURBVHhe7dIBDQAADMOg+ze9+2hAAzcIEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGakO0BfxGEYV2/BkYAAAAASUVORK5CYII=', Locked = true;
    begin
        // Creating image via Base64-String and use streams to import the picture to the field
        Image.FromBase64(Base64ColourBaseImageTok);
        Image.Clear(255, Red, Green, Blue);
        Image.Save(OutStream);
    end;

    /// <summary>
    /// Saves a new image from the given RGB values to the "BET FN Colour" table.
    /// </summary>
    /// <param name="Red">The red component. Valid values are 0 through 255.</param>
    /// <param name="Green">The green component. Valid values are 0 through 255.</param>
    /// <param name="Blue">The blue component. Valid values are 0 through 255.</param>
    /// <param name="BETFNColour">VAR Record "BET FN Colour".</param>
    procedure ImportColourImageToList(Red: Integer; Green: Integer; Blue: Integer; var BETFNColour: Record "BET FN Colour")
    var
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
    begin
        TempBlob.CreateOutStream(OutStream);
        CreateColourImage(Red, Green, Blue, OutStream);
        TempBlob.CreateInStream(InStream);
        BETFNColour.Picture.ImportStream(InStream, 'Colour Image');
    end;

    /// <summary>
    /// Saves a new image from the given RGB values to the "BET FN Colours Assigned" table.
    /// </summary>
    /// <param name="Red">The red component. Valid values are 0 through 255.</param>
    /// <param name="Green">The green component. Valid values are 0 through 255.</param>
    /// <param name="Blue">The blue component. Valid values are 0 through 255.</param>
    /// <param name="BETFNColoursAssigned">VAR Record "BET FN Colours Assigned".</param>
    procedure ImportColourImageToColourAssigned(Red: Integer; Green: Integer; Blue: Integer; var BETFNColoursAssigned: Record "BET FN Colours Assigned")
    var
        Tempblob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
    begin
        Tempblob.CreateOutStream(OutStream);
        CreateColourImage(Red, Green, Blue, OutStream);
        Tempblob.CreateInStream(InStream);
        BETFNColoursAssigned.Picture.ImportStream(InStream, 'Colour Image');
    end;

    /// <summary>
    /// ValidateColour.
    /// </summary>
    procedure ValidateColourPictureInColourList()
    var
        BETFNColour: Record "BET FN Colour";
    begin
        BETFNColour.Reset();
        if BETFNColour.FindSet() then
            repeat
                BETFNColour.Validate("RGB Value");
                BETFNColour.Modify();
            until BETFNColour.Next() = 0;
    end;

    /// <summary>
    /// ValidateColourPictureINColourAssigned.
    /// </summary>
    procedure ValidateColourPictureInColourAssigned()
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ProcessedCount: Integer;
        ValidatingColourPicturesLbl: Label 'Validating colour pictures';
    begin
        BETFNColoursAssigned.Reset();
        if BETFNColoursAssigned.FindSet(true) then begin
            ProcessedCount := 0;
            BETFNDialogMgt.OpenDialog(BETFNColoursAssigned.Count(), ValidatingColourPicturesLbl);
            repeat
                BETFNColoursAssigned.Validate("RGB Value");
                BETFNColoursAssigned.Modify();

                ProcessedCount += 1;
                BETFNDialogMgt.UpdateDialog(0);

                // commit periodically to avoid locking the whole table for the duration of the run
                if ProcessedCount mod 100 = 0 then
                    Commit();
            until BETFNColoursAssigned.Next() = 0;

            BETFNDialogMgt.CloseDialog();
        end;
    end;

    /// <summary>
    /// Saves a new image from the given RGB values to the "BET FN Status Colours" table.
    /// </summary>
    /// <param name="Red">The red component. Valid values are 0 through 255.</param>
    /// <param name="Green">The green component. Valid values are 0 through 255.</param>
    /// <param name="Blue">The blue component. Valid values are 0 through 255.</param>
    /// <param name="BETFNStatusColours">VAR Record "BET FN Status Colours".</param>
    procedure ImportColourImageToStatusColours(Red: Integer; Green: Integer; Blue: Integer; var BETFNStatusColours: Record "BET FN Status Colours")
    var
        Tempblob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
    begin
        Tempblob.CreateOutStream(OutStream);
        CreateColourImage(Red, Green, Blue, OutStream);
        Tempblob.CreateInStream(InStream);
        BETFNStatusColours."Picture (Media)".ImportStream(InStream, 'Colour Image');
    end;

    #region Convert Functions

    procedure HexToInt(HexValue: Text): Integer
    var
        Math: Codeunit Math;
        IntBuffer: Integer;
        i: Integer;
        HexLenght: Integer;
        IntResult: Integer;
    begin
        IntBuffer := 0;
        IntResult := 0;
        HexLenght := StrLen(HexValue);

        for i := 1 to HexLenght do begin
            case HexValue[i] of
                '0' .. '9':
                    Evaluate(IntBuffer, HexValue[i]);
                'A' .. 'F':
                    IntBuffer := GetIntFromHex(HexValue[i]);
                else
                    Error(NoHexValueErr);

            end;

            IntResult += IntBuffer * Math.Pow(16, HexLenght - i);

        end;
        exit(IntResult);
    end;

    local procedure GetIntFromHex(HexValue: Text[1]): Integer
    begin
        case HexValue of
            'A':
                exit(10);
            'B':
                exit(11);
            'C':
                exit(12);
            'D':
                exit(13);
            'E':
                exit(14);
            'F':
                exit(15);
            else
                Error(NoHexValueErr);

        end;
    end;

    #endregion COnvert Functions

    #region Page Functions
    procedure CorrectRGBValueOnColour(var BETFNColour: Record "BET FN Colour")
    begin
        if BETFNColour.FindSet(true) then
            repeat
                RgbFromNavColorValue(BETFNColour."RGB Value", BETFNColour."RGB Value (Red)", BETFNColour."RGB Value (Green)", BETFNColour."RGB Value (Blue)");

                BETFNColour.Modify();
            until BETFNColour.Next() = 0;
    end;

    procedure CorrectSingleRGBValueOnColour(var BETFNColour: Record "BET FN Colour")
    var
        TypeHelper: Codeunit "Type Helper";
    begin
        if BETFNColour.FindSet(true) then
            repeat
                BETFNColour."RGB Value" := RgbToNavColorValue(BETFNColour."RGB Value (Red)", BETFNColour."RGB Value (Green)", BETFNColour."RGB Value (Blue)");
                BETFNColour."RGB Hex Value" := CopyStr(TypeHelper.IntToHex(BETFNColour."RGB Value"), 1, MaxStrLen(BETFNColour."RGB Hex Value"));
                BETFNColour.Modify();
            until BETFNColour.Next() = 0;
    end;

    procedure CorrectRGBValueOnColourAssigned(var BETFNColoursAssigned: Record "BET FN Colours Assigned")
    begin
        if BETFNColoursAssigned.FindSet(true) then
            repeat
                RgbFromNavColorValue(BETFNColoursAssigned."RGB Value", BETFNColoursAssigned."RGB Value (Red)", BETFNColoursAssigned."RGB Value (Green)", BETFNColoursAssigned."RGB Value (Blue)");
                BETFNColoursAssigned.Modify();
            until BETFNColoursAssigned.Next() = 0;


    end;

    procedure CorrectSingleRGBValueOnColourAssigned(var BETFNColoursAssigned: Record "BET FN Colours Assigned")
    var
        TypeHelper: Codeunit "Type Helper";
    begin
        if BETFNColoursAssigned.FindSet(true) then
            repeat
                BETFNColoursAssigned."RGB Value" := RgbToNavColorValue(BETFNColoursAssigned."RGB Value (Red)", BETFNColoursAssigned."RGB Value (Green)", BETFNColoursAssigned."RGB Value (Blue)");
                BETFNColoursAssigned."RGB Hex Value" := CopyStr(TypeHelper.IntToHex(BETFNColoursAssigned."RGB Value"), 1, MaxStrLen(BETFNColoursAssigned."RGB Hex Value"));
                BETFNColoursAssigned.Modify();
            until BETFNColoursAssigned.Next() = 0;
    end;
    #endregion Page Functions

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRgbFromNavColorValue(NavColor_P: Integer; var Red_P: Integer; var Green_P: Integer; var Blue_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRgbToNavColorValue(Red_P: Integer; Green_P: Integer; Blue_P: Integer; var RGBValue: Integer; var IsHandled: Boolean)
    begin
    end;



}