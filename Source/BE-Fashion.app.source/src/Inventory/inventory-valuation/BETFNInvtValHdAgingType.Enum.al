/// <summary>
/// Defines available Inventory Valuation Header Aging Types.
/// 
/// Modules: [inventory-valuation]
/// </summary>
enum 5594082 "BET FN Invt Val Hd Aging Type"
{
    Extensible = true;
    Access = Public;

    /// <summary>
    /// Season.
    /// </summary>
    value(0; Season)
    {
        Caption = 'Season';
    }

    /// <summary>
    /// Last Receipt Date.
    /// </summary>
    value(1; "Last Receipt Date")
    {
        Caption = 'Last Receipt Date';
    }

    /// <summary>
    /// First Receipt Date.
    /// </summary>
    value(2; "First Receipt Date")
    {
        Caption = 'First Receipt Date';
    }
}