/// <summary>
/// Filter Type Values for report 5407611 "BET FN Sales Analysis Dynamic".
/// </summary>
enum 5079252 "BET FN Filter Types"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;

    /// <summary>
    /// Filter Type Detail.
    /// </summary>
    value(0; Detail)
    {
        Caption = 'Detail', Locked = true;
    }

    /// <summary>
    /// Filter Type Filter.
    /// </summary>
    value(1; Filter1)
    {
        Caption = 'Filter1', Locked = true;
    }

    /// <summary>
    /// Filter Type Filter2.
    /// </summary>
    value(2; Filter2)
    {
        Caption = 'Filter2', Locked = true;
    }
}
