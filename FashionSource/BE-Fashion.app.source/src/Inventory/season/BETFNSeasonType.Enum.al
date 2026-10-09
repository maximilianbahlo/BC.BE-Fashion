enum 5079421 "BET FN Season Type"
{
    Extensible = true;
    Access = Public;
    Caption = 'Season Type';

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "All Year")
    {
        Caption = 'All Year', Comment = 'DEU="Gesamtes Jahr"';
    }
    value(2; Summer)
    {
        Caption = 'Summer', Comment = 'DEU="Sommer"';
    }
    value(3; Winter)
    {
        Caption = 'Winter', Comment = 'DEU="Winter"';
    }
}
