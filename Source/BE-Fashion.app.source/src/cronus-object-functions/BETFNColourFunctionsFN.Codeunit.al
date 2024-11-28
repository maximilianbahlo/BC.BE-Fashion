/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5407590 "BET FN Colour Functions FN"
{


    /// <summary>
    /// RgbFromNavColorValue.
    /// </summary>
    /// <param name="NavColor_P">Integer.</param>
    /// <param name="Red_P">VAR Integer.</param>
    /// <param name="Green_P">VAR Integer.</param>
    /// <param name="Blue_P">VAR Integer.</param>
    procedure RgbFromNavColorValue(NavColor_P: Integer; var Red_P: Integer; var Green_P: Integer; var Blue_P: Integer)
    var
        IsHandled: Boolean;
    begin
        OnBeforeRgbFromNavColorValue(NavColor_P, Red_P, Green_P, Blue_P, IsHandled);
        if IsHandled then
            exit;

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

    /// <summary>
    /// RgbToNavColorValue.
    /// </summary>
    /// <param name="Red_P">Integer.</param>
    /// <param name="Green_P">Integer.</param>
    /// <param name="Blue_P">Integer.</param>
    /// <returns>Return value of type Integer.</returns>
    procedure RgbToNavColorValue(Red_P: Integer; Green_P: Integer; Blue_P: Integer): Integer
    var
        IsHandled: Boolean;
        RGBValue: Integer;
    begin
        OnBeforeRgbToNavColorValue(Red_P, Green_P, Blue_P, RGBValue, IsHandled);
        if IsHandled then
            exit(RGBValue);

        exit(Red_P + Green_P * 256 + Blue_P * 256 * 256);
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
    begin
        BETFNColoursAssigned.Reset();
        if BETFNColoursAssigned.FindSet() then
            repeat
                BETFNColoursAssigned.Validate("RGB Value");
                BETFNColoursAssigned.Modify();
            until BETFNColoursAssigned.Next() = 0;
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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRgbFromNavColorValue(NavColor_P: Integer; var Red_P: Integer; var Green_P: Integer; var Blue_P: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeRgbToNavColorValue(Red_P: Integer; Green_P: Integer; Blue_P: Integer; var RGBValue: Integer; var IsHandled: Boolean)
    begin
    end;
}