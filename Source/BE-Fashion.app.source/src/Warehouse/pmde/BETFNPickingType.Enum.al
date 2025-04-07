/// <summary>
/// Provides available picking types.
/// 
/// Modules: [pmde]
/// </summary>
enum 5079223 "BET FN Picking Type"
{
    Extensible = true;
    Access = Public;

    /// <summary>
    /// Single Order.
    /// </summary>
    value(0; "Single Order")
    {
        Caption = 'Single Order';
    }

    /// <summary>
    /// Multi Order.
    /// </summary>
    value(1; "Multi Order")
    {
        Caption = 'Multi Order';
    }

    /// <summary>
    /// One Item Order.
    /// </summary>
    value(2; "One Item Order")
    {
        Caption = 'One Item Order';
    }
}