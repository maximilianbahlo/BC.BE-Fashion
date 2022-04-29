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
}

