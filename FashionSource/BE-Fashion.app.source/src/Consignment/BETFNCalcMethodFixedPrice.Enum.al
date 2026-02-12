/// <summary>
/// This enum defines available fixed price calculation methods.
/// Modules: [consignment]
/// </summary>
enum 5079263 "BET FN Calc Method Fixed Price"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Purchase Price on Purchase Date")
    {
        Caption = 'Purchase Price on Purchase Date';
    }

    value(2; "Purchase Price on Sales Date")
    {
        Caption = 'Purchase Price on Sales Date';
    }
}