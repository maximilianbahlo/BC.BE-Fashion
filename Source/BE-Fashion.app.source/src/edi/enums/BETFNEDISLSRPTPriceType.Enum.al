enum 5079335 "BET FN EDI SLSRPT Price Type"
{
    Caption = 'BET FN EDI SLSRPT Price Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Customer Price Group")
    {
        Caption = 'Customer Price Group';
    }
    value(2; Calculation)
    {
        Caption = 'Calculation';
    }
}