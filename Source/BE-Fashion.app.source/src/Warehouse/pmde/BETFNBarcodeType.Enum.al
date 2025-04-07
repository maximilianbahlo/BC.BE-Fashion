/// <summary>
/// Defines available Barcode Types.
/// 
/// Modules: [pmde]
/// </summary>
enum 5079225 "BET FN Barcode Type"
{
    Extensible = true;
    Access = Public;

    /// <summary>
    /// No Barcode.
    /// </summary>
    value(0; None)
    {
        Caption = ' ', Locked = true;
    }

    /// <summary>
    /// EAN.
    /// </summary>
    value(1; EAN)
    {
        Caption = 'EAN';
    }

    /// <summary>
    /// Barcode item reference.
    /// </summary>
    value(2; "Barcode Item Reference")
    {
        Caption = 'Barcode Item Reference';
    }
}