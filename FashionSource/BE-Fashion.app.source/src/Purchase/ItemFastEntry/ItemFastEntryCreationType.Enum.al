namespace BeTerna.Fashion.Inventory.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

enum 5079379 "Item Fast Entry Creation Type" implements "I Item Fast Entry Item Creation"
{
    Access = Public;
    Extensible = true;
    Caption = 'Item Fast Entry Creation Type';

    DefaultImplementation = "I Item Fast Entry Item Creation" = "Item Fast Entry Create Item D";
    UnknownValueImplementation = "I Item Fast Entry Item Creation" = "Item Fast Entry Create Item D";

    value(0; "BE-Fashion")
    {
        Caption = 'BE-Fashion', Locked = true;
        Implementation = "I Item Fast Entry Item Creation" = "Item Fast Entry Create Item D";
    }
}