enum 5079347 "BET FN EDI Interval"
{
    Caption = 'BET FN EDI Interval';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; Day)
    {
        Caption = 'Day';
    }
    value(2; Week)
    {
        Caption = 'Week';
    }
    value(3; "Monthly First")
    {
        Caption = 'Monthly First';
    }
    value(4; Year)
    {
        Caption = 'Year';
    }
}