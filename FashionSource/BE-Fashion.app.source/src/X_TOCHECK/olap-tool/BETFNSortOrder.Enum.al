/// <summary>
/// Values for Sorting Order of Elements.
/// </summary>
enum 5079261 "BET FN Sort Order"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Extensible = true;
    Access = Public;

    /// <summary>
    /// Sets the Sorting Order from least to highest.
    /// </summary>
    value(0; Ascending)
    {
        Caption = 'Ascending';
    }

    /// <summary>
    /// Sets the Sorting Order from highest to least.
    /// </summary>
    value(1; Descending)
    {
        Caption = 'Descending';
    }
}