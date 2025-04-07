/// <summary>
/// Defines available fashion document storage provider.
/// 
/// Modules: [fashion-documents]
/// </summary>
enum 5079233 "BET FN FN Doc Stg Provider Ex" implements "BET FN Fashion Doc Storage Ex"
{
    Extensible = true;
    Access = Public;
    DefaultImplementation = "BET FN Fashion Doc Storage Ex" = "BET FN FN Doc DB Storage Ex";
    UnknownValueImplementation = "BET FN Fashion Doc Storage Ex" = "BET FN FN Doc Unknown Stor. Ex";

    /// <summary>
    /// The default fashion document storage provider (store files in database).
    /// </summary>
    value(0; "Database")
    {
        Caption = 'Database';
        Implementation = "BET FN Fashion Doc Storage Ex" = "BET FN FN Doc DB Storage Ex";
    }

    /// <summary>
    /// Store files externally (access via URL).
    /// </summary>
    value(1; URL)
    {
        Caption = 'URL';
        Implementation = "BET FN Fashion Doc Storage Ex" = "BET FN FN Doc URL Storage Ex";
    }

    /// <summary>
    /// Store files in Azure Blob Storage.
    /// </summary>
    value(2; "Azure Blob Storage")
    {
        Caption = 'Azure Blob Storage';
        Implementation = "BET FN Fashion Doc Storage Ex" = "BET FN FN Doc Az Blob Stor. Ex";
    }
}