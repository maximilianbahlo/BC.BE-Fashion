enum 5079344 "BET FN EDI File Encoding"
{
    Caption = 'EDI File Encoding';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "MS-DOS")
    {
        Caption = 'MS-DOS';
    }

    value(2; "UTF-8")
    {
        Caption = 'UTF-8';
    }

    value(3; "UTF-16")
    {
        Caption = 'UTF-16';
    }

    value(4; "WINDOWS")
    {
        Caption = 'WINDOWS';
    }
}