enum 5079354 "BET FN EDI Allocation Type"
{
    Caption = 'EDI Allocation Type';
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "All Items")
    {
        Caption = 'All Items';
    }
    value(2; "Division")
    {
        Caption = 'Division';
    }
    value(3; "Main Waregroup")
    {
        Caption = 'Main Waregroup';
    }
    value(4; "Item Category")
    {
        Caption = 'Item Category';
    }
    value(5; "Item")
    {
        Caption = 'Item';
    }
}