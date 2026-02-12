namespace BeTerna.Fashion.Inventory.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

enum 5079274 "Item Fast Entry GTIN Type" implements "I Item Fast Entry GTIN Creation"
{
    Extensible = true;
    Access = Public;
    Caption = 'Item Fast Entry GTIN Creation Type';

    DefaultImplementation = "I Item Fast Entry GTIN Creation" = "ItemFastEntry Create GTIN Def";
    UnknownValueImplementation = "I Item Fast Entry GTIN Creation" = "ItemFastEntry Create GTIN Def";

    value(0; "BE-Fashion")
    {
        Implementation = "I Item Fast Entry GTIN Creation" = "ItemFastEntry Create GTIN Def";
        Caption = 'BE-Fashion', Locked = true;
    }
}