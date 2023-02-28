/// <summary>
/// [barcode]
/// Modules: 
/// </summary>
codeunit 5407858 "BET FN Barcode Mgt"
{
    // beterna KWE 06.08.18 - angelegt
    // beterna KWE 18.06.19 - 2Of5 Checksum hinzugefügt + Eingabelänge erweitert


    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Creates a base64 image string that works for rdlc layouts with removed mime types.
    /// </summary>
    /// <param name="Base64ImageAsString">base64 string</param>
    /// <returns>base64 string without mimetypes</returns>
    procedure CreateBase64ForRDLC(Base64ImageAsString: Text) RDLC64ImageAsString: Text
    begin
        RDLC64ImageAsString := Base64ImageAsString.Replace('data:image/png;base64,', '').Replace('data:image/jpeg;base64,', '');
        exit(RDLC64ImageAsString);
    end;

    /// <summary>
    /// Create 128 Barcode as Base 64 String for Report Layout
    /// </summary>
    /// <param name="Barcode"></param>
    /// <returns>Barcodeimage as base64 stream</returns>
    procedure CreateBarcode128AsBase64(Barcode: Code[50]): Text
    begin
        exit(CreateBarcode128AsBase64(Barcode, 0, 0, false));
    end;

    /// <summary>
    /// Create 128 Barcode as Base 64 String for Report Layout
    /// </summary>
    /// <param name="Barcode">Barcode as Code</param>
    /// <param name="ScaleX">Scale X-Axis as integer</param>
    /// <param name="ScaleY">Scale Y-Axis as integer</param>
    /// <returns>scaled Barcodeimage as base64 stream</returns>
    procedure CreateBarcode128AsBase64(Barcode: Code[50]; ScaleX: Integer; ScaleY: Integer): Text
    begin
        exit(CreateBarcode128AsBase64(Barcode, ScaleX, ScaleY, false));
    end;

    /// <summary>
    /// Create 128 Barcode including Caption as Base 64 String for Report Layout
    /// </summary>
    /// <param name="Barcode">Barcode as Code</param>
    /// <param name="ScaleX">Scale X-Axis as integer</param>
    /// <param name="ScaleY">Scale Y- Axis as integer</param>
    /// <param name="IncludeText">Include Barcode as text in the picture</param>
    /// <returns>Barcodeimage as base64 stream</returns>
    procedure CreateBarcode128AsBase64(Barcode: Code[50]; ScaleX: Integer; ScaleY: Integer; IncludeText: Boolean): Text
    var
        BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
        BETCODFunctions: Codeunit "BET COD Functions";
    begin

        if (ScaleX <> 0) and (ScaleY <> 0) then
            BETCODFunctions.SetScale(ScaleX, ScaleY);

        BETCODFunctions.SetIncludeText(IncludeText);

        exit(BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode128(Barcode)));
    end;

    /// <summary>
    /// Create 39 Barcode as Base 64 String for Report Layout
    /// </summary>
    /// <param name="Barcode">Barcode as Code</param>
    /// <param name="ScaleX">Scale X-Axis as integer</param>
    /// <param name="ScaleY">Scale Y-Axis as integer</param>
    /// <returns>scaled Barcodeimage as base64 stream</returns>
    procedure CreateBarcode39AsBase64(Barcode: Code[50]; ScaleX: Integer; ScaleY: Integer): Text
    begin
        exit(CreateBarcode39AsBase64(Barcode, ScaleX, ScaleY, false));
    end;

    /// <summary>
    /// Create 39 Barcode including Caption as Base 64 String for Report Layout
    /// </summary>
    /// <param name="Barcode">Barcode as Code</param>
    /// <param name="ScaleX">Scale X-Axis as integer</param>
    /// <param name="ScaleY">Scale Y- Axis as integer</param>
    /// <param name="IncludeText">Include Barcode as text in the picture</param>
    /// <returns>Barcodeimage as base64 stream</returns>
    procedure CreateBarcode39AsBase64(Barcode: Code[50]; ScaleX: Integer; ScaleY: Integer; IncludeText: Boolean): Text
    var
        BETFNBarcodeMgt: Codeunit "BET FN Barcode Mgt";
        BETCODFunctions: Codeunit "BET COD Functions";
    begin

        if (ScaleX <> 0) and (ScaleY <> 0) then
            BETCODFunctions.SetScale(ScaleX, ScaleY);

        BETCODFunctions.SetIncludeText(IncludeText);

        exit(BETFNBarcodeMgt.CreateBase64ForRDLC(BETCODFunctions.CreateCode39(Barcode)));
    end;
}

