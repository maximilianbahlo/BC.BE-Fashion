/// <summary>
/// Defines available fashion document storage provider.
/// 
/// Modules: [fashion-documents]
/// </summary>
#pragma warning disable AL0432
enum 5079208 "BET FN FN Doc Stg Provider"
{
#pragma warning restore AL0432
    Extensible = true;
    Access = Public;

    ObsoleteState = Pending;
    ObsoleteReason = 'replaced by enum "BET FN FN Doc Stg Provider Ex"';
    ObsoleteTag = '23.0';

    /// <summary>
    /// The default fashion document storage provider (store files in database).
    /// </summary>
    value(0; "Database")
    {
        Caption = 'Database';
    }

    /// <summary>
    /// Store files externally (access via URL).
    /// </summary>
    value(1; URL)
    {
        Caption = 'URL';
    }

    /// <summary>
    /// Store files in Azure Blob Storage.
    /// </summary>
    value(2; "Azure Blob Storage")
    {
        Caption = 'Azure Blob Storage';
    }
}