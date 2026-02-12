/// <summary>
/// Defines available Inventory Valuation Header Status Types.
/// Modules: [inventory-valuation]
/// </summary>
enum 5594081 "BET FN Inventory Val Hd Status"
{
    Access = Public;
    Extensible = true;

    /// <summary>
    /// Open.
    /// </summary>
    value(0; Open)
    {
        Caption = 'Open';
    }

    /// <summary>
    /// Released.
    /// </summary>
    value(1; Released)
    {
        Caption = 'Released';
    }
}