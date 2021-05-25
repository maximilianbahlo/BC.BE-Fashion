/// <summary>
/// Defines the shipping agent label XML line types.
/// 
/// Modules: [shipping-agent-label]
/// </summary>
enum 5079212 "BET FN Shipping Agent Label XML Line Type"
{
    Extensible = true;

    /// <summary>
    /// XML declaration.
    /// </summary>
    value(0; Declaration)
    {
        Caption = 'Declaration';
    }

    /// <summary>
    /// XML start.
    /// </summary>
    value(1; Start)
    {
        Caption = 'Start';
    }

    /// <summary>
    /// XML end.
    /// </summary>
    value(2; "End")
    {
        Caption = 'End';
    }

    /// <summary>
    /// XML value.
    /// </summary>
    value(3; Value)
    {
        Caption = 'Value';
    }

    /// <summary>
    /// XML empty.
    /// </summary>
    value(4; Empty)
    {
        Caption = 'Empty';
    }
}
