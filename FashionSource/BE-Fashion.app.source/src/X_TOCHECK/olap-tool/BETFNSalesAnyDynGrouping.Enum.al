/// <summary>
/// Values for Sorting and Grouping in table 5407614 "BET FN Param Sales Analy Dyn" and
/// report 5407611 "BET FN Sales Analysis Dynamic"
/// </summary>
enum 5079260 "BET FN Sales Any Dyn Grouping"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;

    /// <summary>
    /// Value Number.
    /// </summary>
    value(0; "(no)")
    {
        Caption = '(no)';
    }

    /// <summary>
    /// Value Grouping.
    /// </summary>
    value(1; Article)
    {
        Caption = 'Article';
    }

    /// <summary>
    /// Value Waregroup.
    /// </summary>
    value(2; Waregroup)
    {
        Caption = 'Waregroup';
    }

    /// <summary>
    /// Value Main Waregroup.
    /// </summary>
    value(3; "Main Waregroup")
    {
        Caption = 'Main Waregroup';
    }

    /// <summary>
    /// Value Supplier.
    /// </summary>
    value(4; Supplier)
    {
        Caption = 'Supplier';
    }

    /// <summary>
    /// Value Storage Location.
    /// </summary>
    value(5; "Storage Location")
    {
        Caption = 'Storage Location';
    }

    /// <summary>
    /// Value Brand.
    /// </summary>
    value(6; Brand)
    {
        Caption = 'Brand';
    }

    /// <summary>
    /// Value Debtor.
    /// </summary>
    value(7; Debtor)
    {
        Caption = 'Debtor';
    }

    /// <summary>
    /// Value Representative.
    /// </summary>
    value(8; Representative)
    {
        Caption = 'Representative';
    }
}