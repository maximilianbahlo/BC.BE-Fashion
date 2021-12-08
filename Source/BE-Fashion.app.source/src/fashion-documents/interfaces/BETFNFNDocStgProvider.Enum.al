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
        Implementation = "BET FN Fashion Doc Storage" = "BET FN FN Doc Database Storage";
    }

    /// <summary>
    /// Store files externally (access via URL).
    /// </summary>
    value(1; URL)
    {
        Caption = 'URL';
        Implementation = "BET FN Fashion Doc Storage" = "BET FN FN Doc URL Storage";
    }

#if ONPREM
    /// <summary>
    /// Store files on local network share.
    /// </summary>
    value(2; "Local Network Share")
    {
        Caption = 'Local Network Share';
        Implementation = "BET FN Fashion Doc Storage" = "BET FN FN Doc LAN Storage";
    }
#endif
}