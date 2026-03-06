/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
enum 5079384 "BET FN MDE Process Type"
{
    Caption = 'MDE Process Type';
    Access = Public;
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ', Locked = true;
    }
    value(1; "Put-away from Receipt")
    {
        Caption = 'Put-away from Receipt';
    }
    value(2; "Free Put-away")
    {
        Caption = 'Free Put-away';
    }
    value(3; "Free Take")
    {
        Caption = 'Free Take';
    }
    value(4; "Picking")
    {
        Caption = 'Picking';
    }
    value(5; "Phys. Inventory")
    {
        Caption = 'Phys. Inventory';
    }
    value(8; "Removal")
    {
        Caption = 'Removal';
    }
    value(10; "Warehouse Correction")
    {
        Caption = 'Warehouse Correction';
    }
    value(12; "Scan Whse. Receipt")
    {
        Caption = 'Scan Whse. Receipt';
    }
    value(13; "Multi Picking")
    {
        Caption = 'Multi Picking';
    }
    value(14; "One Item Picking")
    {
        Caption = 'One Item Picking';
    }
}