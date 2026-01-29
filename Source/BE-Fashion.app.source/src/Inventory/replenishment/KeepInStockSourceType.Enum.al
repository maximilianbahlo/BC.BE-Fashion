namespace BeTerna.Fashion.Inventory.Replenishment;

enum 5079395 "Keep In Stock Source Type"
{
    Extensible = true;
    Access = Public;

    value(0; " ")
    {
        Caption = '', Locked = true;
    }
    value(1; "NOS Proposal")
    {
        Caption = 'NOS Proposal';
    }
    value(2; "Inventory Matrix")
    {
        Caption = 'Inventory Matrix';
    }
    value(3; "Purchase Order")
    {
        Caption = 'Purchase Order';
    }
    value(4; "Sales Order")
    {
        Caption = 'Sales Order';
    }
    value(5; "Purchase Distribution")
    {
        Caption = 'Purchase Distribution';
    }
}