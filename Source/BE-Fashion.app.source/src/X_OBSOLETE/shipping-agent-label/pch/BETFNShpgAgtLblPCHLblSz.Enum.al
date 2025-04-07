/// <summary>
/// Defines the shipping agent label Swiss Post label size.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079214 "BET FN Shpg Agt Lbl PCH Lbl Sz"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// Swiss Post Label Size 200.
    /// </summary>
    value(0; "200")
    {
        Caption = '200';
    }

    /// <summary>
    /// Swiss Post Label Size 300.
    /// </summary>
    value(1; "300")
    {
        Caption = '300';
    }

    /// <summary>
    /// Swiss Post Label Size 600.
    /// </summary>
    value(2; "600")
    {
        Caption = '600';
    }
}
