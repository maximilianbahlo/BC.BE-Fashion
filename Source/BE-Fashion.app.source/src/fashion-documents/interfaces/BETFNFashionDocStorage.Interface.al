/// <summary>
/// Provides fashion document storage implementation details.
/// 
/// Modules: [fashion-documents]
/// </summary>
interface "BET FN Fashion Doc Storage"
{

    /// <summary>
    /// Fetches a media file from a remote destination.
    /// </summary>
    /// <param name="BETFNFashionDocument">the source record</param>
    /// <param name="TempBlob">temp blob that contains the fetched file.</param>
    procedure FetchFileFromRemote(BETFNFashionDocument: Record "BET FN Fashion Document"; var TempBlob: Codeunit "Temp Blob")

    /// <summary>
    /// Opens a file.
    /// </summary>
    /// <param name="BETFNFashionDocument">the source record</param>
    procedure OpenFile(BETFNFashionDocument: Record "BET FN Fashion Document")

    /// <summary>
    /// Uploads a file.
    /// </summary>
    /// <param name="BETFNFashionDocument">the target record</param>
    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document")

    /// <summary>
    /// Uploads a file as base64 string.
    /// </summary>
    /// <param name="BETFNFashionDocument">the target record</param>
    /// <param name="Data">the data as base 64 string</param>
    /// <param name="FileName">the original file name</param>
    procedure UploadBase64(var BETFNFashionDocument: Record "BET FN Fashion Document"; Data: Text; FileName: Text)
}