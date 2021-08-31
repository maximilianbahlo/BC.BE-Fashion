/// <summary>
/// Defines available fashion document storage provider.
/// 
/// Modules: [fashion-documents]
/// </summary>
enum 5079208 "BET FN FN Doc Stg Provider" implements "BET FN Fashion Doc Storage"
{
    Extensible = true;
    DefaultImplementation = "BET FN Fashion Doc Storage" = "BET FN FN Doc Database Storage";
    UnknownValueImplementation = "BET FN Fashion Doc Storage" = "BET FN FN Doc Unknown Storage";

    /// <summary>
    /// The default fashion document storage provider (store files in database).
    /// </summary>
    value(0; "Database")
    {
        Caption = 'Database';
    }

    /// <summary>
    /// Store files externally (access via hyperlink).
    /// </summary>
    value(1; Hyperlink)
    {
        Caption = 'Hyperlink';
    }

    /// <summary>
    /// Store files on local network share.
    /// </summary>
    value(2; "Local Network Share")
    {
        Caption = 'Local Network Share';
    }
}