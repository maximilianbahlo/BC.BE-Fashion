/// <summary>
/// Defines available EDI storage provider.
/// 
/// Modules: [edi]
/// </summary>
enum 5079221 "BET FN EDI Storage Provider" implements "BET FN EDI Storage"
{
    Access = Public;
    Extensible = true;
    DefaultImplementation = "BET FN EDI Storage" = "BET FN EDI Az Blob Storage";
    UnknownValueImplementation = "BET FN EDI Storage" = "BET FN EDI Unknown Storage";

    value(0; "BET FN Azure Blob Storage")
    {
        Implementation = "BET FN EDI Storage" = "BET FN EDI Az Blob Storage";
        Caption = 'Azure Blob Storage';
    }
}