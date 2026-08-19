/// <summary>
/// Values for Filtering and Grouping in table 5407616 "BET FN Parameter Brf Info Dyn" and 
/// report 5407612 "BET FN Brief InFormation Dyn".
/// </summary>
enum 5079256 "BET FN Brief Inf Dyn Param"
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
    /// Value Vendor.
    /// </summary>
    value(1; Vendor)
    {
        Caption = 'Vendor';
    }

    /// <summary>
    /// Value Location.
    /// </summary>
    value(2; Location)
    {
        Caption = 'Location';
    }

    /// <summary>
    /// Value Waregroup.
    /// </summary>
    value(3; Waregroup)
    {
        Caption = 'Item Category';
    }

    /// <summary>
    /// Value Main Waregroup.
    /// </summary>
    value(4; "Main Waregroup")
    {
        Caption = 'Main Waregroup';
    }

    /// <summary>
    /// Value Brand.
    /// </summary>
    value(5; Brand)
    {
        Caption = 'Brand';
    }

    /// <summary>
    /// Value Season.
    /// </summary>
    value(6; Season)
    {
        Caption = 'Season';
    }
}
