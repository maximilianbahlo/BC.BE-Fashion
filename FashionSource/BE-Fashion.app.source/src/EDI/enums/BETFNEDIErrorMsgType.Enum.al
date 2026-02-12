enum 5079331 "BET FN EDI Error Msg. Type"
{
    Caption = 'Error Message Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "IN PRICAT")
    {
        Caption = 'IN PRICAT';
    }
    value(2; "IN ORDRSP")
    {
        Caption = 'IN ORDRSP';
    }
    value(3; "IN DESADV")
    {
        Caption = 'IN DESADV';
    }
    value(4; "IN SLSRPT")
    {
        Caption = 'IN SLSRPT';
    }
    value(5; "IN INVRPT")
    {
        Caption = 'IN INVRPT';
    }
    value(6; "IN ORDERS")
    {
        Caption = 'IN ORDERS';
    }
}