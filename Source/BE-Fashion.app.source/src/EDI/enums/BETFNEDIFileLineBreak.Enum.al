enum 5079345 "BET FN EDI File Line Break"
{
    Caption = 'EDI File Line Break';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Windows")
    {
        Caption = 'Windows (CR LF)';
    }
    value(2; "Unix")
    {
        Caption = 'Unix/Linux/Android (LF)';
    }
}