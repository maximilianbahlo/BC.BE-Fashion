namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

enum 5079367 "Ident Numbers Type"
{
    Extensible = true;
    Access = Public;
    Caption = 'Ident Numbers Type';

    value(0; Default)
    {
        Caption = 'Default';
    }

    value(1; "Single Ident")
    {
        Caption = 'Single Ident';
    }

    value(2; "Group Ident")
    {
        Caption = 'Group Ident';
    }

    value(3; GTIN)
    {
        Caption = 'GTIN', Locked = true;
    }
}
