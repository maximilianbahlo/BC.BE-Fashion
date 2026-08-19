/// <summary>
/// Defines Line Type for Field in Table_5407643 "BET FN BI Test Tool Parameter."
/// </summary>
enum 5079253 "BET FN BI Test Tool Par Ln Tps"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;

    /// <summary>
    /// Value Sales for Line Type.
    /// </summary>
    value(0; Sales)
    {
        Caption = 'Sales';
    }

    /// <summary>
    /// Value Purchase for Line Type.
    /// </summary>
    value(1; Purchase)
    {
        Caption = 'Purchase';
    }

    /// <summary>
    /// Value Inventory for Line Type.
    /// </summary>
    value(2; Inventory)
    {
        Caption = 'Inventory';
    }

    /// <summary>
    /// Value Sales Order for Line Type.
    /// </summary>
    value(3; "Sales Order")
    {
        Caption = 'Sales Order';
    }

    /// <summary>
    /// Value Purchase Order for Line Type.
    /// </summary>
    value(4; "Purchase Order")
    {
        Caption = 'Purchase Order';
    }
}