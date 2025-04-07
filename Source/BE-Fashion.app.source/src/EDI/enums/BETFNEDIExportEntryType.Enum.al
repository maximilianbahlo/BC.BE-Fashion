enum 5079268 "BET FN EDI Export Entry Type"
{
    Caption = 'Export Entry Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "OUT SLSRPT")
    {
        Caption = 'OUT SLSRPT';
    }
    value(2; "OUT INVRPT")
    {
        Caption = 'OUT INVRPT';
    }
}
