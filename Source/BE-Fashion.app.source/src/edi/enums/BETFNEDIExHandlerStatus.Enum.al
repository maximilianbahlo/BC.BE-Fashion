enum 5079327 "BET FN EDI Ex. Handler Status"
{
    Extensible = true;
    Caption = 'EDI Export Handler Status';
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }

    value(1; Create)
    {
        Caption = 'Create';
    }

    value(2; Export)
    {
        Caption = 'Export';
    }

    value(3; Processed)
    {
        Caption = 'Processed';
    }

    value(4; Canceled)
    {
        Caption = 'Canceled';
    }
}