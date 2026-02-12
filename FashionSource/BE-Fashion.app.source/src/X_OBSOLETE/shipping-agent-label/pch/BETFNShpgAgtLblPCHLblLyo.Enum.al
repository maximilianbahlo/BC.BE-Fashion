/// <summary>
/// Defines the shipping agent label Swiss Post label layout.
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079215 "BET FN Shpg Agt Lbl PCH LblLyo"
{
    Extensible = true;
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = 'Pending removal';
    ObsoleteTag = '23.0';

    /// <summary>
    /// Swiss Post Label Layout A5.
    /// </summary>
    value(0; A5)
    {
        Caption = 'A5';
    }

    /// <summary>
    /// Swiss Post Label Layout A6.
    /// </summary>
    value(1; A6)
    {
        Caption = 'A6';
    }

    /// <summary>
    /// Swiss Post Label Layout A7.
    /// </summary>
    value(2; A7)
    {
        Caption = 'A7';
    }
}
