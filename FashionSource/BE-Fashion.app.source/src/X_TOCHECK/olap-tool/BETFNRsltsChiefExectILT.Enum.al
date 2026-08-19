/// <summary>
/// Line Type Values for table. 5407648 "BET FN Rslts Chief Exectv Info"
/// </summary>
enum 5079248 "BET FN Rslts Chief ExectI LT"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;

    /// <summary>
    /// Line Type Value Sales.
    /// </summary>
    value(0; Sales)
    {
        Caption = 'Sales';
    }

    /// <summary>
    /// Line Type Value Purchase.
    /// </summary>
    value(1; Purchase)
    {
        Caption = 'Purchase';
    }

    /// <summary>
    /// Line Type Value Inventory.
    /// </summary>
    value(2; Inventory)
    {
        Caption = 'Inventory';
    }

    /// <summary>
    /// Line Type Value Order.
    /// </summary>
    value(3; Order)
    {
        Caption = 'Order';
    }

    /// <summary>
    /// Line Type Value Profitability.
    /// </summary>
    value(4; Profitability)
    {
        Caption = 'Profitability';
    }
}
