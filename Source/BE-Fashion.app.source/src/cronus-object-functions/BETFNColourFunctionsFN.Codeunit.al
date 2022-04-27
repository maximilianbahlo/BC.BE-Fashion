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

    /// <summary>
    /// CreateColourImage.
    /// </summary>
    /// <param name="Red_V">Integer.</param>
    /// <param name="Green_V">Integer.</param>
    /// <param name="Blue_V">Integer.</param>
    /// <param name="OutStream">VAR OutStream.</param>

    /// <returns>Return value of type OutStream.</returns>
    procedure CreateColourImage(Red_V: Integer; Green_V: Integer; Blue_V: Integer; var OutStream: OutStream)
    var
        Image: Codeunit Image;
        Base64ColourBaseImage: Label 'iVBORw0KGgoAAAANSUhEUgAAAPAAAADwCAIAAACxN37FAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAJcEhZcwAAEnQAABJ0Ad5mH3gAAAJwSURBVHhe7dIBDQAADMOg+ze9+2hAAzcIEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGaFKFJEZoUoUkRmhShSRGakO0BfxGEYV2/BkYAAAAASUVORK5CYII=', Locked = true;
    begin
        //Creating image via Base64-String and use streams to import the picture to the field
        Image.FromBase64(Base64ColourBaseImage);
        Image.Clear(255, Red_V, Green_V, Blue_V);
        Image.Save(OutStream);
    end;

    /// <summary>
    /// ColourImageToList.
    /// </summary>
    /// <param name="Red_V">Integer.</param>
    /// <param name="Green_V">Integer.</param>
    /// <param name="BETFNColour">VAR Record "BET FN Colour".</param>
    /// <param name="Blue_V">Integer.</param>
    procedure ImportColourImageToList(Red_V: Integer; Green_V: Integer; Blue_V: Integer; var BETFNColour: Record "BET FN Colour")
    var
        Tempblob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
    begin
        Tempblob.CreateOutStream(OutStream);
        CreateColourImage(Red_V, Green_V, Blue_V, OutStream);
        Tempblob.CreateInStream(InStream);
        BETFNColour.Picture.ImportStream(InStream, 'Colour Image');
    end;
    /// <summary>
    /// ImportColourImageToColourAssigned.
    /// </summary>
    /// <param name="Red_V">Integer.</param>
    /// <param name="Green_V">Integer.</param>
    /// <param name="Blue_V">Integer.</param>
    /// <param name="BETFNColourAssigned">VAR Record "BET FN Colours Assigned".</param>
    procedure ImportColourImageToColourAssigned(Red_V: Integer; Green_V: Integer; Blue_V: Integer; var BETFNColourAssigned: Record "BET FN Colours Assigned")
    var
        Tempblob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
    begin
        Tempblob.CreateOutStream(OutStream);
        CreateColourImage(Red_V, Green_V, Blue_V, OutStream);
        Tempblob.CreateInStream(InStream);
        BETFNColourAssigned.Picture.ImportStream(InStream, 'Colour Image');
    end;

    /// <summary>
    /// ValidateColour.
    /// </summary>
    procedure ValidateColourPictureINColourList()
    var
        BETFNColour: Record "BET FN Colour";
    begin
        BETFNColour.Reset();
        if BETFNColour.FindSet() then begin
            repeat
                BETFNColour.Validate("RGB Value");
                BETFNColour.Modify();
            until BETFNColour.Next() = 0;
        end;
    end;

    /// <summary>
    /// ValidateColourPictureINColourAssigned.
    /// </summary>
    procedure ValidateColourPictureINColourAssigned()
    var
        BETFNColourAssigned: Record "BET FN Colours Assigned";
    begin
        BETFNColourAssigned.Reset();
        if BETFNColourAssigned.FindSet() then begin
            repeat
                BETFNColourAssigned.Validate("RGB Value");
                BETFNColourAssigned.Modify();
            until BETFNColourAssigned.Next() = 0;
        end;
    end;

}

