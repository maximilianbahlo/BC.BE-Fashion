enum 5079318 "BET FN EDI Partner Proc. Type"
{
    Caption = 'EDI Partner Process Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Manual")
    {
        Caption = 'Manual';
    }
    value(2; "Automatic")
    {
        Caption = 'Automatic';
    }
    value(3; "Blocked")
    {
        Caption = 'Blocked';
    }
}