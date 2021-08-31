/// <summary>
/// Provides fashion document storage implementation details.
/// 
/// Modules: [fashion-documents]
/// </summary>
interface "BET FN Fashion Doc Storage"
{
    procedure DownloadFile(BETFNFashionDocument: Record "BET FN Fashion Document"): Boolean

    procedure UploadFile(var BETFNFashionDocument: Record "BET FN Fashion Document"; FilePath: Text[250]): Boolean
}