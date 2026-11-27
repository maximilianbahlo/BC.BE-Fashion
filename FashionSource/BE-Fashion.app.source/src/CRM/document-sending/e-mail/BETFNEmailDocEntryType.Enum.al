/// <summary>
/// Defines email document entry types to differentiate between email document entries of the same source type.
/// 
/// Modules: [email] [document-sending]
/// </summary>
enum 5079235 "BET FN Email Doc. Entry Type"
{
    Extensible = true;
    Access = Public;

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

    /// <summary>
    /// The document entry type to define email document entries for in-house collections.
    /// </summary>
    value(4; "Inh.Coll.")
    {
        Caption = 'In-house Collection';
    }

    /// <summary>
    /// The document entry type to define email document entries for started item requests.
    /// </summary>
    value(5; "Req.Start")
    {
        Caption = 'Item Request Start';
    }

    /// <summary>
    /// The document entry type to define email document entries for failed item requests.
    /// </summary>
    value(6; "Req.Fail")
    {
        Caption = 'Item Request Fail';
    }

    /// <summary>
    /// The document entry type for commission calculation emails.
    /// </summary>
    value(7; "Commission Calculation")
    {
        Caption = 'Commission Calculation';
        ObsoleteState = Pending;
        ObsoleteReason = 'For manual email use Commission Email Mgt.SendCommissionCalculationByEmail in the BE-terna Fashion Commission app. Historical entries require a separate migration before removal in 31.0.';
        ObsoleteTag = '29.0';
    }
}
