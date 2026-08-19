/// <summary>
/// Values for Checking Grouping in report 5407612 "BET FN Brief InFormation Dyn."
/// </summary>
enum 5079250 "BET FN Brief Inf Dyn Filt Typ"
{
    Access = Public;
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';

    /// <summary>
    /// Value Detail for Grouping Options.
    /// </summary>
    value(0; Detail)
    {
        Caption = 'Detail', Locked = true;
    }

    /// <summary>
    /// Value Filter1 for Grouping Options.
    /// </summary>
    value(1; Filter1)
    {
        Caption = 'Filter1', Locked = true;
    }

    /// <summary>
    /// Value Filter2 for Grouping Options.
    /// </summary>
    value(2; Filter2)
    {
        Caption = 'Filter2', Locked = true;
    }

    /// <summary>
    /// Value Grouping for Grouping Options.
    /// </summary>
    value(3; Grouping)
    {
        Caption = 'Grouping';
    }
}
