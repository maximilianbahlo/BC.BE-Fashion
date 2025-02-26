/// <summary>
/// Step Values used in Setup Wizard.
/// </summary>
enum 5079247 "BET FN OLAP Setup Steps"
{
    Access = Public;

    /// <summary>
    /// Value Start for Start Window.
    /// </summary>
    value(0; Start)
    {
        Caption = 'Start', Locked = true;
    }

    /// <summary>
    /// Value Step 1 for first Instruction Window.
    /// </summary>
    value(1; Step1)
    {
        Caption = 'Step1', Locked = true;
    }

    /// <summary>
    /// Value Final for last Window, to approve the settings.
    /// </summary>
    value(2; Final)
    {
        Caption = 'Final', Locked = true;
    }
}
