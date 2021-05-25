/// <summary>
/// Defines available audio types.
/// 
/// Modules: [controladdin]
/// </summary>
enum 5079205 "BET FN BET FN AudioType"
{
    Extensible = false;

    /// <summary>
    /// The success sound.
    /// </summary>
    value(0; Success)
    {
        Caption = 'Success';
    }

    /// <summary>
    /// The error sound.
    /// </summary>
    value(1; Error)
    {
        Caption = 'Error';
    }

    /// <summary>
    /// The error scan sound.
    /// </summary>
    value(2; ErrorScan)
    {
        Caption = 'ErrorScan';
    }

    /// <summary>
    /// The hint sound.
    /// </summary>
    value(3; Hint)
    {
        Caption = 'Hint';
    }
}
