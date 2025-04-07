enum 5581065 "BET FN Whse. Receipt P. Status"
{
    Caption = 'Whse. Receipt Package Status';
    Extensible = true;
    Access = Public;

    value(0; Open)
    {
        Caption = 'Open';
    }

    value(1; Released)
    {
        Caption = 'Released';
    }

    value(2; Finished)
    {
        Caption = 'Finished';
    }
}