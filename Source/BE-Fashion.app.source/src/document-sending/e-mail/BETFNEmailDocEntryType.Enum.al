/// <summary>
/// Defines email document entry types to differentiate between email document entries of the same source type.
/// 
/// Modules: [email] [document-sending]
/// </summary>
enum 5079235 "BET FN Email Doc. Entry Type"
{
    Extensible = true;

    /// <summary>
    /// The default email document entry type.
    /// </summary> 
    value(0; Default)
    {
        Caption = 'Default';
    }

    /// <summary>
    /// The document entry type to define email document entries for invoices.
    /// </summary>
    value(1; Invoice)
    {
        Caption = 'Invoice';
    }

    /// <summary>
    /// The document entry type to define email document entries for credit memos.
    /// </summary>
    value(2; "Cr.Memo")
    {
        Caption = 'Credit Memo';
    }

    /// <summary>
    /// The document entry type to define email document entries for received packages.
    /// </summary>
    value(3; "Rec.Package")
    {
        Caption = 'Received Package';
    }
}
