enum 5079342 "BET FN EDI Send Package Data"
{
    Caption = 'EDI Send Package Data';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "No Package")
    {
        Caption = 'No Package';
    }
    value(2; "Basic")
    {
        Caption = 'Basic';
    }
    value(3; Detail)
    {
        Caption = 'Detail';
    }
}