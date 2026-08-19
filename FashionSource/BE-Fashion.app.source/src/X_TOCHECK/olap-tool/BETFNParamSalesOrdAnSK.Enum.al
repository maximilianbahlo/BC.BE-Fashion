/// <summary>
/// Sort Key Values for table 5407645 "BET FN Param Sales Ord Analy" and
/// report 5407615 "BET FN Sales Order Analysis".
/// </summary>
enum 5079251 "BET FN Param Sales Ord An SK"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;

    /// <summary>
    /// Sort Key Value Item Number.
    /// </summary>
    value(0; "Item No.")
    {
        Caption = 'Item No.';
    }

    /// <summary>
    /// Sort Key Value Document Number.
    /// </summary>
    value(1; "Document No.")
    {
        Caption = 'Document No.';
    }

    /// <summary>
    /// Sort Key Value Customer Number.
    /// </summary>
    value(2; "Customer No.")
    {
        Caption = 'Customer No.';
    }

    /// <summary>
    /// Sort Key Value Agent.
    /// </summary>
    value(3; Agent)
    {
        Caption = 'Agent';
    }

    /// <summary>
    /// Sort Key Value Shipment Date.
    /// </summary>
    value(4; "Shipment Date")
    {
        Caption = 'Shipment Date';
    }

    /// <summary>
    /// Sort Key Value Brand.
    /// </summary>
    value(5; Brand)
    {
        Caption = 'Brand';
    }

    /// <summary>
    /// Sort Key Value Item Category.
    /// </summary>
    value(6; "Item Category")
    {
        Caption = 'Item Category';
    }

    /// <summary>
    /// Sort Key Value Main Waregroup.
    /// </summary>
    value(7; "Main Waregroup")
    {
        Caption = 'Main Waregroup';
    }
}
