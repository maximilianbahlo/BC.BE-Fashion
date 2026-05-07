/// <summary>
/// Provides fashion document storage implementation details.
/// 
/// Modules: [fashion-documents]
/// </summary>
interface "BET FN Fashion Doc Storage Ex"
{
    Access = Public;

    /// <summary>
    /// Fetches a media file from a remote destination.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source record.</param>
    /// <param name="TempBlob">Temp blob that contains the fetched file.</param>
    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")

    /// <summary>
    /// Opens a file.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source record.</param>
    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")

    /// <summary>
    /// Uploads a file.
    /// </summary>
    /// <param name="BETFNFashionDocument">The target record.</param>
    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")

    /// <summary>
    /// Uploads a file as base64 string.
    /// </summary>
    /// <param name="BETFNFashionDocument">The target record.</param>
    /// <param name="Data">The data as base 64 string.</param>
    /// <param name="FileName">The original file name.</param>
    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)

    /// <summary>
    /// Uploads a file from a stream.
    /// </summary>
    /// <param name="BETFNFashionDocument">The target record.</param>
    /// <param name="DataInStream">The data as InStream.</param>
    /// <param name="FileName">The original file name.</param>
    procedure UploadFromStream(var BETFNFashionDocument: Record "BET FN Fashion Document"; DataInStream: InStream; FileName: Text)

    /// <summary>
    /// Deletes a file.
    /// </summary>
    /// <param name="BETFNFashionDocument">The source record.</param>
    /// <param name="ThrowError">Specifies whether an error should be raised on failure.</param>
    procedure DeleteFile(BETFNFashionDocument: Record "BET FN Fashion Document"; ThrowError: Boolean)

    /// <summary>
    /// Check if connection works
    /// </summary>
    /// <param name="BETFNFashionDocTypAssgd">The document type assignment to validate the connection for.</param>
    procedure CheckConnection(BETFNFashionDocTypAssgd: Record "BET FN Fashion Doc Typ Assgd")
}