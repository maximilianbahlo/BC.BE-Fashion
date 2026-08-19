/// <summary>
/// Sort Key Values for table 5407614 "BET FN Param Sales Analy Dyn" and
/// table 5407612 "BET FN Param Sales Analy Item" and
/// report 5407610 "BET FN Sales Analysis Item" and
/// report 5407614 "BET FN Sales Analysis Item Pic"
/// </summary>
enum 5079254 "BET FN Sales Any Dyn Sort Key"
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
    /// Sort Key Value Description.
    /// </summary>
    value(1; Description)
    {
        Caption = 'Description';
    }

    /// <summary>
    /// Sort Key Value Sales Quantity.
    /// </summary>
    value(2; "Sales Quantity")
    {
        Caption = 'Sales Quantity';
    }

    /// <summary>
    /// Sort Key Value Sales Value.
    /// </summary>
    value(3; "Sales Value")
    {
        Caption = 'Sales Value';
    }

    /// <summary>
    /// Sort Key Value Inventory Quantity.
    /// </summary>
    value(4; "Inventory Quantity")
    {
        Caption = 'Inventory Quantity';
    }

    /// <summary>
    /// Sort Key Value Inventory Value.
    /// </summary>
    value(5; "Inventory Value")
    {
        Caption = 'Inventory Value';
    }

    /// <summary>
    /// Sort Key Value Sales Quote.
    /// </summary>
    value(6; "Sales Quote")
    {
        Caption = 'Sales Quote';
    }

    /// <summary>
    /// Sort Key Value Margin.
    /// </summary>
    value(7; Margin)
    {
        Caption = 'Margin';
    }

    /// <summary>
    /// Sort Key Value Inventory Turnover.
    /// </summary>
    value(8; "Inventory Turnover")
    {
        Caption = 'Inventory Turnover';
    }
}
