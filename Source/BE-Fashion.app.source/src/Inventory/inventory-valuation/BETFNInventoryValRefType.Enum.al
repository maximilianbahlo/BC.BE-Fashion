/// <summary>
/// Defines available Inventory Valuation Reference Types.
/// 
/// Modules: [inventory-valuation]
/// </summary>
enum 5594080 "BET FN Inventory Val Ref Type"
{
    Extensible = true;
    Access = Public;

    /// <summary>
    /// Division.
    /// </summary>
    value(0; Division)
    {
        Caption = 'Division';
    }

    /// <summary>
    /// Main Waregroup.
    /// </summary>
    value(1; "Main Waregroup")
    {
        Caption = 'Main Waregroup';
    }

    /// <summary>
    /// Item Category.
    /// </summary>
    value(2; "Item Category")
    {
        Caption = 'Item Category';
    }

    /// <summary>
    /// Item.
    /// </summary>
    value(3; Item)
    {
        Caption = 'Item';
    }

    /// <summary>
    /// Item Colour.
    /// </summary>
    value(4; "Item Colour")
    {
        Caption = 'Item Colour';
    }
}